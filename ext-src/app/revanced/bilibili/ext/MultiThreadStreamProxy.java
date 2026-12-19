package app.revanced.bilibili.ext;

import java.io.BufferedInputStream;
import java.io.ByteArrayOutputStream;
import java.io.EOFException;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.Proxy;
import java.net.ServerSocket;
import java.net.Socket;
import java.net.URI;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.security.SecureRandom;
import java.security.cert.X509Certificate;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicLong;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLException;
import javax.net.ssl.SSLParameters;
import javax.net.ssl.SSLSocket;
import javax.net.ssl.SSLSocketFactory;
import javax.net.ssl.TrustManager;
import javax.net.ssl.X509TrustManager;

/**
 * Localhost HTTP/1.1 multi-threaded streaming proxy for Bilibili video playback.
 *
 * Key design properties:
 * 1. Pure HTTP/1.1 persistent socket pool (Http11Pool) over raw Socket/SSLSocket:
 *    completely avoids Android OkHttp/HttpURLConnection HTTP/2 (h2) multiplexing
 *    all workers onto a single TCP connection, while reusing TCP+TLS sockets across chunks.
 * 2. Per-stream aligned sliding-window prefetcher (StreamPrefetcher):
 *    accelerates BOTH open-ended streaming (Range: bytes=0-) AND sequential bounded
 *    Range requests (e.g. 128KB/256KB/512KB DASH/cache segments) with bounded RAM.
 * 3. Straggler hedging: if the head chunk stalls > HEDGE_WAIT_MS, launches a parallel
 *    hedge request on a fresh socket / alternate CDN and cancels the slower twin.
 * 4. URL optimization: deprioritizes slow PCDN/MCDN hosts behind real UPOS CDNs,
 *    safely strips unsigned bw= server throttle parameters (preserving original URL
 *    as fallback), and supports ~rN proxy retry variants so player failover stays proxied.
 */
public final class MultiThreadStreamProxy {
    private static final String DEFAULT_UA = "Bilibili Freedoooooom/MarkII";
    private static final String DEFAULT_REFERER = "https://www.bilibili.com/";
    private static final int MAX_ENTRIES = 512;
    private static final int MAX_ACTIVE_PREFETCHERS = 3;
    private static final long PREFETCHER_IDLE_EVICT_MS = 20000L;
    private static final int TINY_PROBE_LIMIT = 32 * 1024;
    private static final int INITIAL_PROBE_CHUNK = 128 * 1024;
    private static final int MAX_PREFETCH_BYTES_PER_STREAM = 12 * 1024 * 1024;
    private static final int CONNECT_TIMEOUT_MS = 4500;
    private static final int READ_TIMEOUT_MS = 8000;
    private static final long HEDGE_WAIT_MS = 1200L;
    private static final long CHUNK_TOTAL_WAIT_MS = 18000L;
    private static final int MAX_REDIRECTS = 5;
    private static final int MAX_RETRIES_PER_CHUNK = 3;
    private static final int MAX_IDLE_PER_HOST = 24;
    private static final int MAX_IDLE_TOTAL = 64;
    private static final long IDLE_CONN_TTL_MS = 40000L;
    private static final long REDIRECT_CACHE_TTL_MS = 120000L;
    private static final int MAX_REDIRECT_CACHE = 256;
    private static final long HOST_COOLDOWN_MS = 15000L;
    private static final int MAX_PERMISSIVE_TLS_HOSTS = 128;
    private static final String[] FALLBACK_UPOS_HOSTS = new String[]{
            "upos-sz-mirrorali.bilivideo.com",
            "upos-sz-mirrorcos.bilivideo.com",
            "upos-sz-mirrorcoso1.bilivideo.com"
    };

    private static final Pattern RANGE_PATTERN = Pattern.compile("bytes=(\\d*)-(\\d*)");
    private static final Pattern CONTENT_RANGE_PATTERN = Pattern.compile("bytes\\s+(\\d+)-(\\d+)/(\\d+|\\*)");
    private static final Pattern IPV4_PATTERN = Pattern.compile("^\\d{1,3}\\.\\d{1,3}\\.\\d{1,3}\\.\\d{1,3}$");

    private static volatile MultiThreadStreamProxy sInstance;
    private static volatile SSLSocketFactory sPermissiveSslFactory;

    private final int mPort;
    private final ServerSocket mServerSocket;
    private final AtomicBoolean mRunning = new AtomicBoolean(true);
    private final AtomicLong mTokenSeq = new AtomicLong(1L);
    private final Map<String, StreamEntry> mEntries;
    private final LinkedHashMap<String, StreamPrefetcher> mActivePrefetchers =
            new LinkedHashMap<String, StreamPrefetcher>(8, 0.75f, true);
    private final ThreadPoolExecutor mAcceptExecutor;
    private final ThreadPoolExecutor mWorkerExecutor;
    private final Http11Pool mHttpPool = new Http11Pool();
    private final ConcurrentHashMap<String, CachedRedirect> mRedirectCache = new ConcurrentHashMap<String, CachedRedirect>();
    private final ConcurrentHashMap<String, HostStats> mHostStats = new ConcurrentHashMap<String, HostStats>();
    private final Set<String> mPermissiveTlsHosts = Collections.newSetFromMap(new ConcurrentHashMap<String, Boolean>());

    private volatile int mDefaultThreads = 6;
    private volatile int mDefaultChunkBytes = 512 * 1024;
    private volatile boolean mStandaloneMode = false;

    private static final class CachedRedirect {
        final String targetUrl;
        final long expiresAtMs;

        CachedRedirect(String targetUrl, long expiresAtMs) {
            this.targetUrl = targetUrl;
            this.expiresAtMs = expiresAtMs;
        }
    }

    private static final class HostStats {
        final AtomicInteger consecutiveFails = new AtomicInteger(0);
        volatile long cooldownUntilMs = 0L;
        volatile double ewmaBps = -1.0;

        void recordSuccess(long bytes, long elapsedMs) {
            consecutiveFails.set(0);
            cooldownUntilMs = 0L;
            if (bytes >= 65536L && elapsedMs > 0L) {
                double bps = (bytes * 1000.0) / elapsedMs;
                double prev = ewmaBps;
                ewmaBps = (prev < 0.0) ? bps : (0.7 * prev + 0.3 * bps);
            }
        }

        void recordFailure() {
            if (consecutiveFails.incrementAndGet() >= 2) {
                cooldownUntilMs = System.currentTimeMillis() + HOST_COOLDOWN_MS;
            }
        }

        boolean isCooledDown(long now) {
            return now < cooldownUntilMs;
        }
    }

    private static final class UrlParts {
        final String scheme;
        final String host;
        final int port;
        final String target;
        final String hostHeader;

        UrlParts(String scheme, String host, int port, String target, String hostHeader) {
            this.scheme = scheme;
            this.host = host;
            this.port = port;
            this.target = target;
            this.hostHeader = hostHeader;
        }
    }

    public static final class StreamEntry {
        static final int REF_AUTO = 0;
        static final int REF_NONE = 1;
        static final int REF_BILI = 2;

        public final String token;
        public final List<String> urls;
        public volatile long contentLength = -1L;
        public volatile String contentType = "video/mp4";
        public volatile boolean rangeUnsupported = false;
        volatile int refererMode = REF_AUTO;
        final AtomicInteger preferredIdx = new AtomicInteger(0);
        final AtomicBoolean loggedReq = new AtomicBoolean(false);
        final AtomicBoolean loggedOpen = new AtomicBoolean(false);
        volatile StreamPrefetcher prefetcher;

        public StreamEntry(String token, List<String> urls) {
            this.token = token;
            this.urls = urls;
        }

        void rotatePreferred(int shift) {
            int n = urls.size();
            if (n <= 1 || shift <= 0) return;
            int cur = preferredIdx.get();
            preferredIdx.compareAndSet(cur, (cur + shift) % n);
        }

        /** Returns an index offset pointing to a healthy, distinct non-PCDN host if available, else 1. */
        int nextDistinctHostOffset(ConcurrentHashMap<String, HostStats> hostStats) {
            int n = urls.size();
            if (n <= 1) return 0;
            int cur = preferredIdx.get() % n;
            String curHost = safeHost(urls.get(cur));
            long now = System.currentTimeMillis();
            int bestOff = -1;
            double bestScore = -2.0;
            for (int off = 1; off < n; off++) {
                String cand = urls.get((cur + off) % n);
                String candHost = safeHost(cand);
                if (isPcdnUrl(cand) || curHost.equalsIgnoreCase(candHost)) continue;
                HostStats st = hostStats != null ? hostStats.get(candHost.toLowerCase(Locale.ROOT)) : null;
                if (st != null && st.isCooledDown(now)) continue;
                // Prefer untested hosts (score=1e9) or fastest measured host
                double score = (st == null || st.ewmaBps < 0.0) ? 1e9 : st.ewmaBps;
                if (score > bestScore) {
                    bestScore = score;
                    bestOff = off;
                }
            }
            if (bestOff > 0) return bestOff;
            for (int off = 1; off < n; off++) {
                String cand = urls.get((cur + off) % n);
                if (!curHost.equalsIgnoreCase(safeHost(cand))) {
                    return off;
                }
            }
            return 1;
        }
    }

    /** Tracks sockets owned by a single client request or chunk download so cancellation unblocks I/O immediately. */
    private interface ConnTracker {
        boolean isCancelled();
        void register(PooledConn conn);
        void unregister(PooledConn conn);
    }

    private static final class ClientSession implements ConnTracker {
        final AtomicBoolean cancelled = new AtomicBoolean(false);
        final Set<PooledConn> activeConns = Collections.newSetFromMap(new ConcurrentHashMap<PooledConn, Boolean>());

        @Override
        public boolean isCancelled() {
            return cancelled.get();
        }

        @Override
        public void register(PooledConn conn) {
            if (conn == null) return;
            if (cancelled.get()) {
                conn.close();
                return;
            }
            activeConns.add(conn);
            if (cancelled.get()) {
                activeConns.remove(conn);
                conn.close();
            }
        }

        @Override
        public void unregister(PooledConn conn) {
            if (conn != null) activeConns.remove(conn);
        }

        void cancel() {
            if (cancelled.compareAndSet(false, true)) {
                for (PooledConn c : activeConns) {
                    c.close();
                }
                activeConns.clear();
            }
        }
    }

    private static final class PooledConn {
        final String poolKey;
        final Socket socket;
        final BufferedInputStream in;
        final OutputStream out;
        final AtomicBoolean closed = new AtomicBoolean(false);
        volatile long lastUsedMs;
        boolean fromPool;

        PooledConn(String poolKey, Socket socket) throws IOException {
            this.poolKey = poolKey;
            this.socket = socket;
            this.in = new BufferedInputStream(socket.getInputStream(), 65536);
            this.out = socket.getOutputStream();
            this.lastUsedMs = System.currentTimeMillis();
            this.fromPool = false;
        }

        boolean isClosed() {
            return closed.get() || socket.isClosed();
        }

        void close() {
            if (closed.compareAndSet(false, true)) {
                try { socket.close(); } catch (Throwable ignored) {}
            }
        }
    }

    private final class Http11Pool {
        private final Map<String, ArrayDeque<PooledConn>> mIdle = new HashMap<String, ArrayDeque<PooledConn>>();
        private int mTotalIdle = 0;

        PooledConn borrow(String scheme, String host, int port, boolean forceFresh) throws IOException {
            String key = scheme + "://" + host.toLowerCase(Locale.ROOT) + ":" + port;
            if (!forceFresh) {
                long now = System.currentTimeMillis();
                PooledConn candidate = null;
                synchronized (mIdle) {
                    ArrayDeque<PooledConn> q = mIdle.get(key);
                    if (q != null) {
                        while (!q.isEmpty()) {
                            PooledConn c = q.pollFirst();
                            mTotalIdle--;
                            if (c == null) continue;
                            if (!c.isClosed() && (now - c.lastUsedMs) < IDLE_CONN_TTL_MS) {
                                candidate = c;
                                break;
                            }
                            c.close();
                        }
                        if (q.isEmpty()) {
                            mIdle.remove(key);
                        }
                    }
                }
                if (candidate != null) {
                    candidate.fromPool = true;
                    try {
                        candidate.socket.setSoTimeout(READ_TIMEOUT_MS);
                        return candidate;
                    } catch (Throwable t) {
                        candidate.close();
                    }
                }
            }
            return createFresh(key, scheme, host, port);
        }

        private PooledConn createFresh(String key, String scheme, String host, int port) throws IOException {
            String hostLower = host.toLowerCase(Locale.ROOT);
            boolean usePermissive = "https".equals(scheme) && mPermissiveTlsHosts.contains(hostLower);
            try {
                return openRawOrTls(key, scheme, host, port, usePermissive);
            } catch (SSLException sslErr) {
                if ("https".equals(scheme) && !usePermissive) {
                    if (mPermissiveTlsHosts.size() >= MAX_PERMISSIVE_TLS_HOSTS) {
                        mPermissiveTlsHosts.clear();
                    }
                    if (mPermissiveTlsHosts.add(hostLower) && !mStandaloneMode) {
                        ExtPrefs.logI("MT TLS strict verify failed for " + host + " (" + sslErr.getClass().getSimpleName()
                                + ": " + sslErr.getMessage() + "), retrying permissive TLS");
                    }
                    return openRawOrTls(key, scheme, host, port, true);
                }
                throw sslErr;
            }
        }

        private PooledConn openRawOrTls(String key, String scheme, String host, int port, boolean permissiveTls) throws IOException {
            Socket raw = new Socket(Proxy.NO_PROXY);
            try {
                raw.setTcpNoDelay(true);
                try { raw.setReceiveBufferSize(256 * 1024); } catch (Throwable ignored) {}
                raw.connect(new InetSocketAddress(host, port), CONNECT_TIMEOUT_MS);
                raw.setSoTimeout(READ_TIMEOUT_MS);

                if ("https".equals(scheme)) {
                    SSLSocketFactory factory = permissiveTls
                            ? getPermissiveSslSocketFactory()
                            : (SSLSocketFactory) SSLSocketFactory.getDefault();
                    // Passing host enables TLS SNI while keeping pure HTTP/1.1 (no h2 ALPN multiplexing!)
                    SSLSocket ssl = (SSLSocket) factory.createSocket(raw, host, port, true);
                    ssl.setUseClientMode(true);
                    ssl.setSoTimeout(READ_TIMEOUT_MS);
                    if (!permissiveTls) {
                        try {
                            SSLParameters params = ssl.getSSLParameters();
                            params.setEndpointIdentificationAlgorithm("HTTPS");
                            ssl.setSSLParameters(params);
                        } catch (Throwable ignored) {}
                    }
                    ssl.startHandshake();
                    return new PooledConn(key, ssl);
                }
                return new PooledConn(key, raw);
            } catch (IOException e) {
                try { raw.close(); } catch (Throwable ignored) {}
                throw e;
            } catch (Throwable t) {
                try { raw.close(); } catch (Throwable ignored) {}
                throw new IOException("Connect failed to " + host + ":" + port + ": " + t.getMessage(), t);
            }
        }

        void release(PooledConn conn) {
            if (conn == null) return;
            if (!mRunning.get() || conn.isClosed()) {
                conn.close();
                return;
            }
            conn.lastUsedMs = System.currentTimeMillis();
            PooledConn evicted = null;
            synchronized (mIdle) {
                ArrayDeque<PooledConn> q = mIdle.get(conn.poolKey);
                if (q == null) {
                    q = new ArrayDeque<PooledConn>();
                    mIdle.put(conn.poolKey, q);
                }
                if (q.size() >= MAX_IDLE_PER_HOST) {
                    evicted = q.pollLast();
                    if (evicted != null) mTotalIdle--;
                }
                q.addFirst(conn);
                mTotalIdle++;
                if (mTotalIdle > MAX_IDLE_TOTAL) {
                    evictOldestLocked();
                }
            }
            if (evicted != null) {
                evicted.close();
            }
        }

        private void evictOldestLocked() {
            String oldestKey = null;
            PooledConn oldestConn = null;
            for (Map.Entry<String, ArrayDeque<PooledConn>> e : mIdle.entrySet()) {
                PooledConn tail = e.getValue().peekLast();
                if (tail != null && (oldestConn == null || tail.lastUsedMs < oldestConn.lastUsedMs)) {
                    oldestConn = tail;
                    oldestKey = e.getKey();
                }
            }
            if (oldestKey != null) {
                ArrayDeque<PooledConn> q = mIdle.get(oldestKey);
                if (q != null) {
                    PooledConn removed = q.pollLast();
                    if (removed != null) {
                        mTotalIdle--;
                        removed.close();
                    }
                    if (q.isEmpty()) mIdle.remove(oldestKey);
                }
            }
        }

        void closeAll() {
            List<PooledConn> all = new ArrayList<PooledConn>();
            synchronized (mIdle) {
                for (ArrayDeque<PooledConn> q : mIdle.values()) {
                    all.addAll(q);
                }
                mIdle.clear();
                mTotalIdle = 0;
            }
            for (PooledConn c : all) {
                c.close();
            }
        }
    }

    private final class HttpResponse {
        final int code;
        final Map<String, String> headers;
        final long contentLength;
        final boolean chunked;
        final boolean serverClose;
        final PooledConn conn;
        final ConnTracker tracker;

        HttpResponse(int code, Map<String, String> headers, long contentLength,
                     boolean chunked, boolean serverClose, PooledConn conn, ConnTracker tracker) {
            this.code = code;
            this.headers = headers;
            this.contentLength = contentLength;
            this.chunked = chunked;
            this.serverClose = serverClose;
            this.conn = conn;
            this.tracker = tracker;
        }

        String header(String lowerKey) {
            return headers.get(lowerKey);
        }

        void finishReusable() {
            if (tracker != null) tracker.unregister(conn);
            if (!serverClose && !conn.isClosed() && (tracker == null || !tracker.isCancelled())) {
                mHttpPool.release(conn);
            } else {
                conn.close();
            }
        }

        void abort() {
            if (tracker != null) tracker.unregister(conn);
            conn.close();
        }
    }

    private static final class ChunkSlot implements ConnTracker {
        final long chunkIdx;
        final long start;
        final long end;
        final int expectedLen;
        final AtomicBoolean cancelled = new AtomicBoolean(false);
        final Set<PooledConn> activeConns = Collections.newSetFromMap(new ConcurrentHashMap<PooledConn, Boolean>());

        // Guarded by 'this'
        byte[] data;
        IOException error;
        boolean done;
        boolean hedged;
        int runningWorkers;

        ChunkSlot(long chunkIdx, long start, long end) {
            this.chunkIdx = chunkIdx;
            this.start = start;
            this.end = end;
            this.expectedLen = (int) (end - start + 1L);
            this.runningWorkers = 1;
        }

        @Override
        public boolean isCancelled() {
            return cancelled.get() || done;
        }

        @Override
        public void register(PooledConn conn) {
            if (conn == null) return;
            if (cancelled.get() || done) {
                conn.close();
                return;
            }
            activeConns.add(conn);
            if (cancelled.get() || done) {
                activeConns.remove(conn);
                conn.close();
            }
        }

        @Override
        public void unregister(PooledConn conn) {
            if (conn != null) activeConns.remove(conn);
        }

        /** Called AFTER the winning worker has already unregistered & released its reusable socket. */
        void complete(byte[] bytes) {
            boolean won = false;
            synchronized (this) {
                if (!done && !cancelled.get()) {
                    this.data = bytes;
                    this.done = true;
                    won = true;
                    this.notifyAll();
                }
            }
            if (won) {
                closeActiveConns();
            }
        }

        void workerFailed(IOException err) {
            synchronized (this) {
                runningWorkers--;
                if (!done && runningWorkers <= 0) {
                    this.error = err;
                    this.done = true;
                    this.notifyAll();
                }
            }
        }

        void cancel() {
            if (cancelled.compareAndSet(false, true)) {
                synchronized (this) {
                    if (!done) {
                        this.error = new IOException("Chunk cancelled");
                        this.done = true;
                        this.notifyAll();
                    }
                }
                closeActiveConns();
            }
        }

        private void closeActiveConns() {
            for (PooledConn c : activeConns) {
                c.close();
            }
            activeConns.clear();
        }
    }

    private final class StreamPrefetcher {
        final StreamEntry entry;
        final int chunkSize;
        final Map<Long, ChunkSlot> slots = new HashMap<Long, ChunkSlot>();
        final AtomicInteger activeReaders = new AtomicInteger(0);
        final AtomicLong bytesServed = new AtomicLong(0L);
        final AtomicInteger hedgesTriggered = new AtomicInteger(0);
        volatile long lastAccessMs = System.currentTimeMillis();
        long lastRequestedChunk = -1L;

        StreamPrefetcher(StreamEntry entry, int chunkSize) {
            this.entry = entry;
            this.chunkSize = chunkSize;
        }

        ChunkSlot ensureWindowAndGet(long targetChunk, long totalLen, int threads,
                                     Map<String, String> headers) {
            final int maxWindowByRam = Math.max(2, MAX_PREFETCH_BYTES_PER_STREAM / chunkSize);
            final int window = Math.max(2, Math.min(threads, maxWindowByRam));
            final long maxChunkIdx = (totalLen - 1L) / chunkSize;

            List<ChunkSlot> toCancel = null;
            List<ChunkSlot> toSubmit = null;
            ChunkSlot targetSlot;

            synchronized (this) {
                lastAccessMs = System.currentTimeMillis();
                boolean isJump = lastRequestedChunk >= 0
                        && (targetChunk < lastRequestedChunk - 1 || targetChunk > lastRequestedChunk + window + 2);

                if (isJump) {
                    Iterator<Map.Entry<Long, ChunkSlot>> it = slots.entrySet().iterator();
                    while (it.hasNext()) {
                        Map.Entry<Long, ChunkSlot> e = it.next();
                        long idx = e.getKey().longValue();
                        if (idx < targetChunk || idx >= targetChunk + window) {
                            if (toCancel == null) toCancel = new ArrayList<ChunkSlot>();
                            toCancel.add(e.getValue());
                            it.remove();
                        }
                    }
                } else {
                    // Evict chunks strictly behind current read position (keep 1 behind if small)
                    long evictBefore = (activeReaders.get() <= 1) ? targetChunk : (targetChunk - 2);
                    Iterator<Map.Entry<Long, ChunkSlot>> it = slots.entrySet().iterator();
                    while (it.hasNext()) {
                        Map.Entry<Long, ChunkSlot> e = it.next();
                        if (e.getKey().longValue() < evictBefore) {
                            if (toCancel == null) toCancel = new ArrayList<ChunkSlot>();
                            toCancel.add(e.getValue());
                            it.remove();
                        }
                    }
                }

                // Schedule aligned sliding window [targetChunk .. targetChunk + window - 1]
                long endChunk = Math.min(maxChunkIdx, targetChunk + window - 1L);
                for (long idx = targetChunk; idx <= endChunk; idx++) {
                    ChunkSlot existing = slots.get(Long.valueOf(idx));
                    if (existing != null) {
                        boolean dead;
                        synchronized (existing) {
                            dead = existing.cancelled.get() || (existing.done && existing.data == null);
                        }
                        if (!dead) continue;
                        slots.remove(Long.valueOf(idx));
                    }
                    long cStart = idx * (long) chunkSize;
                    long cEnd = Math.min(totalLen - 1L, cStart + chunkSize - 1L);
                    ChunkSlot created = new ChunkSlot(idx, cStart, cEnd);
                    slots.put(Long.valueOf(idx), created);
                    if (toSubmit == null) toSubmit = new ArrayList<ChunkSlot>();
                    toSubmit.add(created);
                }

                // Hard cap on retained slots
                int hardCap = window + 2;
                while (slots.size() > hardCap) {
                    Long farthestKey = null;
                    long farthestDist = -1L;
                    for (Long k : slots.keySet()) {
                        long kv = k.longValue();
                        if (kv == targetChunk) continue;
                        long dist = Math.abs(kv - targetChunk);
                        if (dist > farthestDist) {
                            farthestDist = dist;
                            farthestKey = k;
                        }
                    }
                    if (farthestKey == null) break;
                    ChunkSlot rem = slots.remove(farthestKey);
                    if (rem != null) {
                        if (toCancel == null) toCancel = new ArrayList<ChunkSlot>();
                        toCancel.add(rem);
                    }
                }

                lastRequestedChunk = targetChunk;
                targetSlot = slots.get(Long.valueOf(targetChunk));
            }

            if (toCancel != null) {
                for (ChunkSlot s : toCancel) {
                    s.cancel();
                }
            }
            if (toSubmit != null) {
                for (ChunkSlot s : toSubmit) {
                    submitChunkWorker(s, headers, 0, false);
                }
            }
            return targetSlot;
        }

        byte[] readChunk(long chunkIdx, long totalLen, int threads,
                         Map<String, String> headers, ClientSession session) throws IOException {
            ChunkSlot slot = ensureWindowAndGet(chunkIdx, totalLen, threads, headers);
            if (slot == null) {
                throw new IOException("Failed to allocate chunk slot " + chunkIdx);
            }
            byte[] bytes = awaitSlotWithHedge(slot, headers, session);
            if (bytes != null) {
                bytesServed.addAndGet(bytes.length);
            }
            return bytes;
        }

        /** Check if an aligned chunk is already present (cached or in-flight). */
        boolean hasChunk(long chunkIdx) {
            synchronized (this) {
                ChunkSlot s = slots.get(Long.valueOf(chunkIdx));
                if (s == null) return false;
                synchronized (s) {
                    return !s.cancelled.get() && (!s.done || s.data != null);
                }
            }
        }

        byte[] awaitSlotWithHedge(final ChunkSlot slot, final Map<String, String> headers,
                                  final ClientSession session) throws IOException {
            long startMs = System.currentTimeMillis();
            boolean hedgeLaunched = false;

            while (true) {
                if (session.isCancelled()) {
                    throw new IOException("Client cancelled");
                }
                boolean shouldLaunchHedge = false;
                synchronized (slot) {
                    if (slot.done) {
                        if (slot.data != null) {
                            return slot.data;
                        }
                        throw slot.error != null ? slot.error : new IOException("Chunk failed");
                    }
                    long elapsed = System.currentTimeMillis() - startMs;
                    if (elapsed >= CHUNK_TOTAL_WAIT_MS) {
                        throw new IOException("Chunk wait timeout after " + elapsed + "ms");
                    }
                    if (!hedgeLaunched && !slot.hedged && elapsed >= HEDGE_WAIT_MS) {
                        slot.hedged = true;
                        slot.runningWorkers++;
                        hedgeLaunched = true;
                        shouldLaunchHedge = true;
                    } else {
                        long waitMs = Math.min(250L, CHUNK_TOTAL_WAIT_MS - elapsed);
                        if (!hedgeLaunched && !slot.hedged && elapsed < HEDGE_WAIT_MS) {
                            waitMs = Math.min(waitMs, HEDGE_WAIT_MS - elapsed);
                        }
                        if (waitMs > 0) {
                            try {
                                slot.wait(waitMs);
                            } catch (InterruptedException ie) {
                                Thread.currentThread().interrupt();
                                throw new IOException("Interrupted waiting for chunk", ie);
                            }
                        }
                    }
                }
                if (shouldLaunchHedge) {
                    hedgesTriggered.incrementAndGet();
                    int hedgeOff = entry.nextDistinctHostOffset(mHostStats);
                    submitChunkWorker(slot, headers, hedgeOff, true);
                }
            }
        }

        void submitChunkWorker(final ChunkSlot slot, final Map<String, String> headers,
                               final int attemptOffset, final boolean forceFresh) {
            try {
                mWorkerExecutor.execute(new Runnable() {
                    @Override
                    public void run() {
                        if (slot.isCancelled()) {
                            slot.workerFailed(new IOException("Cancelled before start"));
                            return;
                        }
                        try {
                            byte[] data = fetchRangeBytes(entry, headers, slot.start, slot.end, slot, attemptOffset, forceFresh);
                            slot.complete(data);
                        } catch (IOException e) {
                            slot.workerFailed(e);
                        } catch (Throwable t) {
                            slot.workerFailed(new IOException("Worker error: " + t.getMessage(), t));
                        }
                    }
                });
            } catch (Throwable rejected) {
                slot.workerFailed(new IOException("Worker pool rejected: " + rejected.getMessage()));
            }
        }

        void cancelInFlight() {
            List<ChunkSlot> toCancel = new ArrayList<ChunkSlot>();
            synchronized (this) {
                Iterator<Map.Entry<Long, ChunkSlot>> it = slots.entrySet().iterator();
                while (it.hasNext()) {
                    ChunkSlot s = it.next().getValue();
                    boolean inFlight;
                    synchronized (s) {
                        inFlight = !s.done;
                    }
                    if (inFlight) {
                        toCancel.add(s);
                        it.remove();
                    }
                }
            }
            for (ChunkSlot s : toCancel) {
                s.cancel();
            }
        }

        void clearAll() {
            List<ChunkSlot> all;
            synchronized (this) {
                all = new ArrayList<ChunkSlot>(slots.values());
                slots.clear();
            }
            for (ChunkSlot s : all) {
                s.cancel();
            }
        }
    }

    public static MultiThreadStreamProxy getInstance() {
        MultiThreadStreamProxy inst = sInstance;
        if (inst != null && inst.mRunning.get()) {
            return inst;
        }
        synchronized (MultiThreadStreamProxy.class) {
            inst = sInstance;
            if (inst == null || !inst.mRunning.get()) {
                try {
                    inst = new MultiThreadStreamProxy(false);
                    sInstance = inst;
                } catch (Throwable t) {
                    ExtPrefs.logE("Failed to start MultiThreadStreamProxy", t);
                    return null;
                }
            }
            return inst;
        }
    }

    /** Standalone factory for JVM unit testing without Android dependencies. */
    public static MultiThreadStreamProxy createStandalone(int threads, int chunkBytes) throws IOException {
        MultiThreadStreamProxy p = new MultiThreadStreamProxy(true);
        p.mDefaultThreads = threads;
        p.mDefaultChunkBytes = chunkBytes;
        return p;
    }

    private MultiThreadStreamProxy(boolean standalone) throws IOException {
        this.mStandaloneMode = standalone;

        this.mEntries = Collections.synchronizedMap(new LinkedHashMap<String, StreamEntry>(128, 0.75f, true) {
            @Override
            protected boolean removeEldestEntry(Map.Entry<String, StreamEntry> eldest) {
                return size() > MAX_ENTRIES;
            }
        });

        this.mServerSocket = new ServerSocket(0, 64, InetAddress.getByAddress(new byte[]{127, 0, 0, 1}));
        this.mPort = this.mServerSocket.getLocalPort();

        this.mAcceptExecutor = new ThreadPoolExecutor(
                4, 32, 30L, TimeUnit.SECONDS,
                new LinkedBlockingQueue<Runnable>(64),
                new NamedThreadFactory("BiliMT-Client-"));
        this.mAcceptExecutor.allowCoreThreadTimeOut(true);

        // High corePoolSize with allowCoreThreadTimeOut so parallel workers spin up immediately
        // without queuing behind LinkedBlockingQueue, yet shrink to 0 threads when idle!
        this.mWorkerExecutor = new ThreadPoolExecutor(
                32, 64, 25L, TimeUnit.SECONDS,
                new LinkedBlockingQueue<Runnable>(256),
                new NamedThreadFactory("BiliMT-Worker-"));
        this.mWorkerExecutor.allowCoreThreadTimeOut(true);

        Thread acceptThread = new Thread(new Runnable() {
            @Override
            public void run() {
                acceptLoop();
            }
        }, "BiliMT-Accept");
        acceptThread.setDaemon(true);
        acceptThread.start();

        if (!standalone) {
            ExtPrefs.logI("MultiThreadStreamProxy (HTTP/1.1 Pool + Prefetch) listening on 127.0.0.1:" + mPort);
        }
    }

    public int getPort() {
        return mPort;
    }

    public void shutdown() {
        mRunning.set(false);
        try { mServerSocket.close(); } catch (Throwable ignored) {}
        List<StreamPrefetcher> pfs;
        synchronized (mActivePrefetchers) {
            pfs = new ArrayList<StreamPrefetcher>(mActivePrefetchers.values());
            mActivePrefetchers.clear();
        }
        for (StreamPrefetcher pf : pfs) {
            pf.clearAll();
        }
        mHttpPool.closeAll();
        mAcceptExecutor.shutdownNow();
        mWorkerExecutor.shutdownNow();
    }

    public String registerAndRewrite(String primaryUrl, List<String> backupUrls) {
        if (primaryUrl == null || primaryUrl.isEmpty()) return primaryUrl;
        String lower = primaryUrl.toLowerCase(Locale.ROOT);
        if (!lower.startsWith("http://") && !lower.startsWith("https://")) {
            return primaryUrl;
        }
        if (lower.startsWith("http://127.0.0.1:" + mPort + "/mt/")) {
            return primaryUrl;
        }
        if (!mStandaloneMode && (lower.startsWith("http://127.0.0.1") || lower.startsWith("http://localhost"))) {
            return primaryUrl;
        }

        List<String> candidates = buildCandidateUrls(primaryUrl, backupUrls, mPort, mStandaloneMode);
        if (candidates.isEmpty()) {
            return primaryUrl;
        }

        String token = Long.toHexString(mTokenSeq.getAndIncrement()) + "_" + Integer.toHexString(primaryUrl.hashCode());
        mEntries.put(token, new StreamEntry(token, candidates));

        // Preserve filename extension (.m4s/.mp4/.flv) and query params (deadline=, etc.)
        String fileName = "stream.m4s";
        String rawQuery = null;
        try {
            URI uri = URI.create(primaryUrl);
            String path = uri.getRawPath();
            if (path != null && !path.isEmpty()) {
                int slash = path.lastIndexOf('/');
                String tail = slash >= 0 ? path.substring(slash + 1) : path;
                if (!tail.isEmpty() && tail.length() <= 128) {
                    fileName = tail;
                }
            }
            rawQuery = uri.getRawQuery();
        } catch (Throwable ignored) {}

        StringBuilder sb = new StringBuilder(128);
        sb.append("http://127.0.0.1:").append(mPort).append("/mt/").append(token).append('/').append(fileName);
        if (rawQuery != null && !rawQuery.isEmpty()) {
            sb.append('?').append(rawQuery);
        }
        return sb.toString();
    }

    /** Creates a proxy retry URL variant (/mt/<token>~r1/...) for backup_url0 so player retry stays multi-threaded. */
    public String makeRetryVariant(String proxyUrl, int retryIndex) {
        if (proxyUrl == null || retryIndex <= 0) return proxyUrl;
        String prefix = "http://127.0.0.1:" + mPort + "/mt/";
        if (!proxyUrl.startsWith(prefix)) return proxyUrl;
        int tokenStart = prefix.length();
        int slash = proxyUrl.indexOf('/', tokenStart);
        if (slash <= tokenStart) return proxyUrl;
        String tok = proxyUrl.substring(tokenStart, slash);
        int tilde = tok.indexOf('~');
        if (tilde > 0) tok = tok.substring(0, tilde);
        return prefix + tok + "~r" + retryIndex + proxyUrl.substring(slash);
    }

    public static List<String> buildCandidateUrls(String primaryUrl, List<String> backupUrls,
                                                  int selfPort, boolean standalone) {
        List<String> raw = new ArrayList<String>();
        addIfValid(raw, primaryUrl, selfPort, standalone);
        if (backupUrls != null) {
            for (String b : backupUrls) {
                addIfValid(raw, b, selfPort, standalone);
            }
        }
        List<String> cdnOrig = new ArrayList<String>();
        List<String> pcdnOrig = new ArrayList<String>();
        for (String u : raw) {
            if (isPcdnUrl(u)) {
                pcdnOrig.add(u);
            } else {
                cdnOrig.add(u);
            }
        }
        // Order: preserve non-PCDN CDN priority (with unsigned bw= stripped first),
        // then original unmodified CDNs, then safe /upgcxcode/ UPOS mirror fallbacks, then PCDN/BCache fallbacks
        List<String> ordered = new ArrayList<String>();
        Set<String> seen = new HashSet<String>();
        Set<String> cdnHosts = new HashSet<String>();
        for (String u : cdnOrig) {
            String h = safeHost(u).toLowerCase(Locale.ROOT);
            if (!"?".equals(h)) cdnHosts.add(h);
            String fast = stripThrottleBw(u);
            if (seen.add(fast)) {
                ordered.add(fast);
            }
        }
        for (String u : cdnOrig) {
            if (seen.add(u)) {
                ordered.add(u);
            }
        }
        // Synthesize safe UPOS mirror fallbacks for /upgcxcode/ Bilibili media URLs when:
        // - all returned URLs are PCDN/BCache (cdnOrig empty -> UPOS mirrors go FIRST!), or
        // - fewer than 2 distinct non-PCDN hosts exist (or Ali mirror missing as provider diversity)
        if (!standalone) {
            String mirrorTemplate = null;
            for (String u : cdnOrig) {
                if (isUpgcxcodeBiliUrl(u)) {
                    mirrorTemplate = u;
                    break;
                }
            }
            if (mirrorTemplate == null) {
                for (String u : pcdnOrig) {
                    if (isUpgcxcodeBiliUrl(u)) {
                        mirrorTemplate = u;
                        break;
                    }
                }
            }
            if (mirrorTemplate != null) {
                boolean needAllMirrors = cdnHosts.size() < 2;
                for (String mirrorHost : FALLBACK_UPOS_HOSTS) {
                    if (!needAllMirrors && !mirrorHost.contains("mirrorali")) {
                        continue;
                    }
                    if (cdnHosts.contains(mirrorHost)) continue;
                    String swapped = swapHostPreservingScheme(mirrorTemplate, mirrorHost);
                    if (swapped != null) {
                        String fastSwapped = stripThrottleBw(swapped);
                        if (seen.add(fastSwapped)) {
                            ordered.add(fastSwapped);
                        }
                    }
                }
            }
        }
        for (String u : pcdnOrig) {
            if (seen.add(u)) {
                ordered.add(u);
            }
        }
        return ordered;
    }

    private static boolean isUpgcxcodeBiliUrl(String url) {
        if (url == null) return false;
        String lower = url.toLowerCase(Locale.ROOT);
        if (!lower.contains("/upgcxcode/")) return false;
        String host = safeHost(url).toLowerCase(Locale.ROOT);
        return host.endsWith(".bilivideo.com")
                || host.endsWith(".bilivideo.cn")
                || host.endsWith(".szbdyd.com")
                || host.contains("mountaintoys.cn");
    }

    private static String swapHostPreservingScheme(String url, String newHost) {
        if (url == null || newHost == null || newHost.isEmpty()) return null;
        int schemeEnd = url.indexOf("://");
        if (schemeEnd < 0) return null;
        int pathStart = url.indexOf('/', schemeEnd + 3);
        if (pathStart < 0) return null;
        String scheme = url.substring(0, schemeEnd).toLowerCase(Locale.ROOT);
        if (!"http".equals(scheme) && !"https".equals(scheme)) {
            scheme = "https";
        }
        return scheme + "://" + newHost + url.substring(pathStart);
    }

    private static void addIfValid(List<String> dst, String u, int selfPort, boolean standalone) {
        if (u == null || u.isEmpty()) return;
        String l = u.toLowerCase(Locale.ROOT);
        if (!l.startsWith("http://") && !l.startsWith("https://")) return;
        if (selfPort > 0 && l.startsWith("http://127.0.0.1:" + selfPort + "/mt/")) return;
        if (!standalone && (l.startsWith("http://127.0.0.1") || l.startsWith("http://localhost"))) return;
        if (!dst.contains(u)) dst.add(u);
    }

    public static boolean isPcdnUrl(String url) {
        if (url == null) return false;
        String lower = url.toLowerCase(Locale.ROOT);
        if (lower.contains(".mcdn.bilivideo") || lower.contains("szbdyd.com") || lower.contains("edge.mountaintoys.cn")) {
            return true;
        }
        String host = safeHost(url).toLowerCase(Locale.ROOT);
        if (host.startsWith("cn-") && host.contains(".bilivideo.")) {
            return true; // Regional BCache node (matches BiliRoamingX ^https?://cn-.*\.bilivideo)
        }
        if ((host.contains("302ppio") || host.contains("302bcache") || host.contains("302mcdn"))
                && host.contains(".bilivideo.")) {
            return true; // 302 PCDN/BCache redirector -> keep as fallback behind direct UPOS mirrors
        }
        if (IPV4_PATTERN.matcher(host).matches() && !"127.0.0.1".equals(host)) {
            return true;
        }
        return false;
    }

    /**
     * Safely strips the Bilibili CDN bw= bandwidth cap query parameter ONLY when bw is NOT
     * listed in uparams= (i.e., not covered by upsig HMAC). Never re-encodes other params.
     */
    public static String stripThrottleBw(String url) {
        if (url == null) return null;
        int qIdx = url.indexOf('?');
        if (qIdx < 0) return url;
        int hIdx = url.indexOf('#', qIdx + 1);
        String query = (hIdx >= 0) ? url.substring(qIdx + 1, hIdx) : url.substring(qIdx + 1);
        if (query.isEmpty() || (!query.contains("bw=") && !query.contains("BW="))) {
            return url;
        }
        String[] pairs = query.split("&", -1);
        boolean hasBw = false;
        for (String pair : pairs) {
            int eq = pair.indexOf('=');
            String k = eq >= 0 ? pair.substring(0, eq) : pair;
            if ("uparams".equalsIgnoreCase(k) && eq >= 0) {
                String val = pair.substring(eq + 1).replace("%2C", ",").replace("%2c", ",");
                for (String signedKey : val.split(",")) {
                    if ("bw".equalsIgnoreCase(signedKey.trim())) {
                        return url; // bw is signed -> do not touch!
                    }
                }
            } else if ("bw".equalsIgnoreCase(k)) {
                hasBw = true;
            }
        }
        if (!hasBw) return url;

        StringBuilder sb = new StringBuilder(url.length());
        sb.append(url, 0, qIdx + 1);
        boolean first = true;
        for (String pair : pairs) {
            int eq = pair.indexOf('=');
            String k = eq >= 0 ? pair.substring(0, eq) : pair;
            if ("bw".equalsIgnoreCase(k)) continue;
            if (!first) sb.append('&');
            sb.append(pair);
            first = false;
        }
        if (hIdx >= 0) {
            sb.append(url, hIdx, url.length());
        }
        return sb.toString();
    }

    private int getThreads() {
        return mStandaloneMode ? mDefaultThreads : ExtPrefs.getMtStreamThreads();
    }

    private int getChunkBytes() {
        return mStandaloneMode ? mDefaultChunkBytes : (ExtPrefs.getMtStreamChunkKb() * 1024);
    }

    private StreamPrefetcher getOrCreatePrefetcher(StreamEntry entry) {
        StreamPrefetcher pf = entry.prefetcher;
        if (pf != null) {
            synchronized (mActivePrefetchers) {
                mActivePrefetchers.get(entry.token); // touch LRU
            }
            return pf;
        }
        List<StreamPrefetcher> evicted = null;
        synchronized (mActivePrefetchers) {
            pf = entry.prefetcher;
            if (pf == null) {
                pf = new StreamPrefetcher(entry, getChunkBytes());
                entry.prefetcher = pf;
            }
            mActivePrefetchers.put(entry.token, pf);

            long now = System.currentTimeMillis();
            Iterator<Map.Entry<String, StreamPrefetcher>> it = mActivePrefetchers.entrySet().iterator();
            while (it.hasNext()) {
                Map.Entry<String, StreamPrefetcher> e = it.next();
                StreamPrefetcher p = e.getValue();
                if (p == pf) continue;
                boolean idleExpired = p.activeReaders.get() == 0 && (now - p.lastAccessMs) > PREFETCHER_IDLE_EVICT_MS;
                boolean overCap = mActivePrefetchers.size() > MAX_ACTIVE_PREFETCHERS && p.activeReaders.get() == 0;
                if (idleExpired || overCap) {
                    if (evicted == null) evicted = new ArrayList<StreamPrefetcher>();
                    evicted.add(p);
                    p.entry.prefetcher = null;
                    it.remove();
                }
            }
        }
        if (evicted != null) {
            for (StreamPrefetcher p : evicted) {
                p.clearAll();
            }
        }
        return pf;
    }

    private void acceptLoop() {
        while (mRunning.get()) {
            try {
                final Socket client = mServerSocket.accept();
                try {
                    client.setTcpNoDelay(true);
                    client.setSoTimeout(30000);
                    client.setSendBufferSize(256 * 1024);
                } catch (Throwable ignored) {}
                mAcceptExecutor.execute(new Runnable() {
                    @Override
                    public void run() {
                        handleClient(client);
                    }
                });
            } catch (IOException e) {
                if (!mRunning.get()) break;
            } catch (Throwable ignored) {}
        }
    }

    private void handleClient(Socket client) {
        try {
            InputStream in = new BufferedInputStream(client.getInputStream(), 8192);
            OutputStream out = client.getOutputStream();

            // Support HTTP/1.1 persistent connections (keep-alive) on 127.0.0.1!
            while (mRunning.get() && !client.isClosed()) {
                try {
                    client.setSoTimeout(15000);
                } catch (Throwable ignored) {}

                String requestLine;
                try {
                    requestLine = readLine(in);
                } catch (IOException e) {
                    break; // Idle keep-alive timeout or client closed cleanly
                }
                if (requestLine == null || requestLine.isEmpty()) {
                    break;
                }

                try {
                    client.setSoTimeout(30000);
                } catch (Throwable ignored) {}

                String[] parts = requestLine.split(" ");
                if (parts.length < 2) {
                    sendError(out, 400, "Bad Request");
                    break;
                }
                String method = parts[0].toUpperCase(Locale.ROOT);
                String rawPath = parts[1];
                String httpVer = parts.length >= 3 ? parts[2] : "HTTP/1.1";

                Map<String, String> reqHeaders = new HashMap<String, String>();
                String line;
                while ((line = readLine(in)) != null && !line.isEmpty()) {
                    int colon = line.indexOf(':');
                    if (colon > 0) {
                        String k = line.substring(0, colon).trim().toLowerCase(Locale.ROOT);
                        String v = line.substring(colon + 1).trim();
                        reqHeaders.put(k, v);
                    }
                }

                boolean keepAlive = "HTTP/1.1".equalsIgnoreCase(httpVer)
                        && !"close".equalsIgnoreCase(reqHeaders.get("connection"));

                String token = extractToken(rawPath);
                int retryShift = extractRetryShift(rawPath);
                StreamEntry entry = token != null ? mEntries.get(token) : null;
                if (entry == null) {
                    if (!mStandaloneMode) {
                        ExtPrefs.logI("MT 404 unknown token: rawPath=" + (rawPath.length() > 80 ? rawPath.substring(0, 80) : rawPath));
                    }
                    sendError(out, 404, "Not Found");
                    break;
                }
                if (retryShift > 0) {
                    entry.rotatePreferred(retryShift);
                }

                Map<String, String> upstreamHeaders = buildUpstreamHeaders(reqHeaders);
                String rangeHeader = reqHeaders.get("range");
                if (!mStandaloneMode && entry.loggedReq.compareAndSet(false, true)) {
                    ExtPrefs.logI("MT req: token=" + token
                            + (retryShift > 0 ? ("~r" + retryShift) : "")
                            + " " + method + " range=" + (rangeHeader != null ? rangeHeader : "none")
                            + " ua=" + upstreamHeaders.get("User-Agent")
                            + " ref=" + (upstreamHeaders.containsKey("Referer") ? upstreamHeaders.get("Referer") : "none")
                            + " hosts=" + summarizeHosts(entry.urls));
                }

                ClientSession session = new ClientSession();
                boolean[] headersSent = new boolean[]{false};
                try {
                    if ("HEAD".equals(method)) {
                        boolean ok = handleHead(entry, upstreamHeaders, session, out, keepAlive, headersSent);
                        if (!ok || !keepAlive) break;
                        continue;
                    }
                    if (!"GET".equals(method)) {
                        sendError(out, 405, "Method Not Allowed");
                        break;
                    }

                    boolean hasRange = false;
                    long reqStart = 0L;
                    long reqEnd = -1L;

                    if (rangeHeader != null && !rangeHeader.isEmpty()) {
                        Matcher m = RANGE_PATTERN.matcher(rangeHeader);
                        if (m.find()) {
                            String sStart = m.group(1);
                            String sEnd = m.group(2);
                            if (!sStart.isEmpty()) {
                                hasRange = true;
                                reqStart = Long.parseLong(sStart);
                                if (!sEnd.isEmpty()) {
                                    reqEnd = Long.parseLong(sEnd);
                                }
                            } else if (!sEnd.isEmpty()) {
                                boolean ok = handleSinglePassThrough(entry, upstreamHeaders, rangeHeader, session, out, keepAlive, headersSent);
                                if (!ok || !keepAlive) break;
                                continue;
                            }
                        }
                    }

                    // Tiny header probes (ftyp/moov/sidx <= 32KB at offset 0): single fast pooled request
                    boolean isTinyHeaderProbe = hasRange && reqStart == 0L && reqEnd >= 0L
                            && (reqEnd - reqStart + 1L) <= TINY_PROBE_LIMIT;
                    if (entry.rangeUnsupported || isTinyHeaderProbe) {
                        boolean ok = handleSinglePassThrough(entry, upstreamHeaders, rangeHeader, session, out, keepAlive, headersSent);
                        if (!ok || !keepAlive) break;
                        continue;
                    }

                    boolean ok = handleMultiThreadedGet(entry, upstreamHeaders, hasRange, reqStart, reqEnd, session, out, keepAlive, headersSent);
                    if (!ok || !keepAlive) break;
                } catch (IOException ioe) {
                    session.cancel();
                    if (!headersSent[0]) {
                        if (!mStandaloneMode) {
                            ExtPrefs.logE("MT proxy IO failed before headers: token=" + token
                                    + " range=" + (rangeHeader != null ? rangeHeader : "none")
                                    + " err=" + ioe.getClass().getSimpleName() + ": " + ioe.getMessage(), ioe);
                        }
                        sendError(out, 502, "Bad Gateway");
                    }
                    break;
                } catch (Throwable t) {
                    session.cancel();
                    if (!mStandaloneMode) {
                        ExtPrefs.logE("MT proxy request error: " + token, t);
                    }
                    if (!headersSent[0]) {
                        sendError(out, 502, "Bad Gateway");
                    }
                    break;
                } finally {
                    session.cancel();
                }
            }
        } catch (Throwable ignored) {
        } finally {
            try { client.close(); } catch (Throwable ignored) {}
        }
    }

    private boolean handleHead(StreamEntry entry, Map<String, String> headers,
                               ClientSession session, OutputStream out, boolean keepAlive,
                               boolean[] headersSent) throws IOException {
        if (entry.contentLength <= 0) {
            HttpResponse resp = openWithFailover(entry, headers, "bytes=0-0", session, 0, false);
            String ct = resp.header("content-type");
            if (ct != null && !ct.isEmpty()) entry.contentType = ct;
            long total = parseTotalLength(resp);
            if (total > 0) entry.contentLength = total;
            drainSmallAndFinish(resp);
        }
        StringBuilder sb = new StringBuilder(192);
        sb.append("HTTP/1.1 200 OK\r\n");
        sb.append("Content-Type: ").append(entry.contentType).append("\r\n");
        if (entry.contentLength > 0) {
            sb.append("Content-Length: ").append(entry.contentLength).append("\r\n");
        }
        sb.append("Accept-Ranges: bytes\r\n");
        sb.append("Connection: ").append(keepAlive ? "keep-alive" : "close").append("\r\n\r\n");
        headersSent[0] = true;
        out.write(sb.toString().getBytes(StandardCharsets.US_ASCII));
        out.flush();
        return true;
    }

    private boolean handleSinglePassThrough(StreamEntry entry, Map<String, String> headers, String rangeHeader,
                                            ClientSession session, OutputStream out, boolean keepAlive,
                                            boolean[] headersSent) throws IOException {
        HttpResponse resp = openWithFailover(entry, headers, rangeHeader, session, 0, false);
        boolean canKeepAlive = false;
        try {
            int code = resp.code;
            String ct = resp.header("content-type");
            if (ct != null && !ct.isEmpty()) entry.contentType = ct;
            long total = parseTotalLength(resp);
            if (total > 0) entry.contentLength = total;
            if (code == 200 && rangeHeader != null) {
                entry.rangeUnsupported = true;
            }

            long cl = resp.contentLength;
            String contentRange = resp.header("content-range");
            String statusText = (code == 206) ? "Partial Content" : (code == 200 ? "OK" : "Error");
            canKeepAlive = keepAlive && cl >= 0;

            StringBuilder sb = new StringBuilder(256);
            sb.append("HTTP/1.1 ").append(code).append(' ').append(statusText).append("\r\n");
            sb.append("Content-Type: ").append(entry.contentType).append("\r\n");
            sb.append("Accept-Ranges: bytes\r\n");
            if (contentRange != null && !contentRange.isEmpty()) {
                sb.append("Content-Range: ").append(contentRange).append("\r\n");
            }
            if (cl >= 0) {
                sb.append("Content-Length: ").append(cl).append("\r\n");
            }
            sb.append("Connection: ").append(canKeepAlive ? "keep-alive" : "close").append("\r\n\r\n");
            headersSent[0] = true;
            out.write(sb.toString().getBytes(StandardCharsets.US_ASCII));

            boolean upstreamClean = copyUpstreamBodyToClient(resp, out, session);
            out.flush();
            if (upstreamClean) {
                resp.finishReusable();
            } else {
                resp.abort();
            }
            return canKeepAlive;
        } catch (IOException e) {
            resp.abort();
            throw e;
        }
    }

    private boolean handleMultiThreadedGet(final StreamEntry entry, final Map<String, String> headers,
                                           boolean hasRange, long reqStart, long reqEnd,
                                           final ClientSession session, OutputStream out,
                                           boolean keepAlive, boolean[] headersSent) throws IOException {
        final int threads = getThreads();
        final int chunkSize = getChunkBytes();

        long totalLen = entry.contentLength;
        byte[] initialProbe = null;
        long cursor = reqStart;

        // If totalLength isn't known yet, grab a fast 128KB probe to learn totalLength & feed first frame!
        if (totalLen <= 0) {
            long probeEnd = (reqEnd >= reqStart)
                    ? Math.min(reqEnd, reqStart + INITIAL_PROBE_CHUNK - 1L)
                    : (reqStart + INITIAL_PROBE_CHUNK - 1L);
            String rangeVal = "bytes=" + reqStart + "-" + probeEnd;
            HttpResponse resp = openWithFailover(entry, headers, rangeVal, session, 0, false);
            try {
                String ct = resp.header("content-type");
                if (ct != null && !ct.isEmpty()) entry.contentType = ct;
                if (resp.code == 200) {
                    // Upstream ignored Range -> stream full 200 response directly
                    entry.rangeUnsupported = true;
                    boolean canKeep = keepAlive && resp.contentLength >= 0;
                    StringBuilder sb = new StringBuilder(256);
                    sb.append("HTTP/1.1 200 OK\r\n");
                    sb.append("Content-Type: ").append(entry.contentType).append("\r\n");
                    if (resp.contentLength >= 0) {
                        sb.append("Content-Length: ").append(resp.contentLength).append("\r\n");
                    }
                    sb.append("Connection: ").append(canKeep ? "keep-alive" : "close").append("\r\n\r\n");
                    headersSent[0] = true;
                    out.write(sb.toString().getBytes(StandardCharsets.US_ASCII));
                    boolean clean = copyUpstreamBodyToClient(resp, out, session);
                    out.flush();
                    if (clean) resp.finishReusable(); else resp.abort();
                    return canKeep;
                }
                if (resp.code != 206) {
                    resp.abort();
                    throw new IOException("Unexpected HTTP " + resp.code + " on initial probe");
                }
                totalLen = parseTotalLength(resp);
                if (totalLen > 0) entry.contentLength = totalLen;
                initialProbe = readResponseBodyBytes(resp, session);
                resp.finishReusable();
            } catch (IOException e) {
                resp.abort();
                throw e;
            }
        }

        if (totalLen <= 0) {
            return handleSinglePassThrough(entry, headers, hasRange ? ("bytes=" + reqStart + "-") : null, session, out, keepAlive, headersSent);
        }

        if (reqStart >= totalLen) {
            String resp = "HTTP/1.1 416 Range Not Satisfiable\r\n"
                    + "Content-Range: bytes */" + totalLen + "\r\n"
                    + "Content-Length: 0\r\n"
                    + "Connection: " + (keepAlive ? "keep-alive" : "close") + "\r\n\r\n";
            headersSent[0] = true;
            out.write(resp.getBytes(StandardCharsets.US_ASCII));
            out.flush();
            return keepAlive;
        }

        final long finalEnd = (reqEnd >= reqStart && reqEnd < totalLen) ? reqEnd : (totalLen - 1L);
        final long respLen = finalEnd - reqStart + 1L;
        final boolean isOpenEnded = (reqEnd < 0);

        if (!mStandaloneMode && entry.loggedOpen.compareAndSet(false, true)) {
            String host = safeHost(entry.urls.get(entry.preferredIdx.get() % entry.urls.size()));
            ExtPrefs.logI("MT stream active: token=" + entry.token + " host=" + host
                    + " len=" + (totalLen / 1024) + "KB range=" + reqStart + "-" + (isOpenEnded ? "" : String.valueOf(finalEnd))
                    + " threads=" + threads + " chunk=" + (chunkSize / 1024) + "KB urls=" + entry.urls.size());
        }

        // Send HTTP headers immediately
        StringBuilder hdr = new StringBuilder(256);
        if (hasRange) {
            hdr.append("HTTP/1.1 206 Partial Content\r\n");
            hdr.append("Content-Range: bytes ").append(reqStart).append('-').append(finalEnd).append('/').append(totalLen).append("\r\n");
        } else {
            hdr.append("HTTP/1.1 200 OK\r\n");
        }
        hdr.append("Content-Type: ").append(entry.contentType).append("\r\n");
        hdr.append("Content-Length: ").append(respLen).append("\r\n");
        hdr.append("Accept-Ranges: bytes\r\n");
        hdr.append("Connection: ").append(keepAlive ? "keep-alive" : "close").append("\r\n\r\n");
        headersSent[0] = true;
        out.write(hdr.toString().getBytes(StandardCharsets.US_ASCII));

        long t0 = System.nanoTime();
        long sentBytes = 0L;

        // Write initial probe bytes immediately if fetched
        if (initialProbe != null && initialProbe.length > 0) {
            int toWrite = (int) Math.min(initialProbe.length, respLen);
            out.write(initialProbe, 0, toWrite);
            out.flush();
            cursor += toWrite;
            sentBytes += toWrite;
            if (cursor > finalEnd) {
                return keepAlive;
            }
        }

        StreamPrefetcher prefetcher = getOrCreatePrefetcher(entry);
        prefetcher.activeReaders.incrementAndGet();
        boolean clientWriteFailed = false;
        try {
            // If cursor starts well inside an uncached chunk (>64KB into it), fetch just the
            // remaining partial tail in parallel with the aligned chunks ahead so seeks waste 0 bytes!
            long firstChunkIdx = cursor / prefetcher.chunkSize;
            int firstOffsetInChunk = (int) (cursor % prefetcher.chunkSize);
            if (firstOffsetInChunk > 65536 && !prefetcher.hasChunk(firstChunkIdx)) {
                long tailEnd = Math.min(finalEnd, (firstChunkIdx + 1L) * prefetcher.chunkSize - 1L);
                final ChunkSlot tailSlot = new ChunkSlot(-1L, cursor, tailEnd);
                prefetcher.submitChunkWorker(tailSlot, headers, 0, false);
                // Immediately warm the aligned window starting at firstChunkIdx + 1 in parallel!
                if (tailEnd + 1L < totalLen) {
                    prefetcher.ensureWindowAndGet(firstChunkIdx + 1L, totalLen, Math.max(2, threads - 1), headers);
                }
                byte[] tailData = prefetcher.awaitSlotWithHedge(tailSlot, headers, session);
                try {
                    out.write(tailData);
                    out.flush();
                } catch (IOException writeErr) {
                    clientWriteFailed = true;
                    tailSlot.cancel();
                    throw writeErr;
                }
                cursor += tailData.length;
                sentBytes += tailData.length;
            }

            // Stream aligned chunks from the shared sliding-window prefetcher
            while (cursor <= finalEnd && !session.isCancelled()) {
                long chunkIdx = cursor / prefetcher.chunkSize;
                long chunkBase = chunkIdx * (long) prefetcher.chunkSize;
                byte[] chunkData = prefetcher.readChunk(chunkIdx, totalLen, threads, headers, session);

                int off = (int) (cursor - chunkBase);
                int avail = chunkData.length - off;
                if (avail <= 0) {
                    throw new IOException("Empty slice at offset " + cursor);
                }
                int toWrite = (int) Math.min(avail, finalEnd - cursor + 1L);
                try {
                    out.write(chunkData, off, toWrite);
                    out.flush();
                } catch (IOException writeErr) {
                    clientWriteFailed = true;
                    throw writeErr;
                }
                cursor += toWrite;
                sentBytes += toWrite;
            }

            return keepAlive;
        } finally {
            if (!mStandaloneMode && sentBytes >= 1024 * 1024) {
                long ms = Math.max(1L, (System.nanoTime() - t0) / 1000000L);
                double mbps = (sentBytes / (1024.0 * 1024.0)) / (ms / 1000.0);
                ExtPrefs.logI(String.format(Locale.US,
                        "MT stream %s: token=%s served=%.2fMB in %dms (%.2f MB/s, hedges=%d)",
                        clientWriteFailed ? "stop" : "done",
                        entry.token, sentBytes / (1024.0 * 1024.0), ms, mbps, prefetcher.hedgesTriggered.get()));
            }
            int rem = prefetcher.activeReaders.decrementAndGet();
            if (clientWriteFailed && isOpenEnded && rem <= 0) {
                // Player aborted an open-ended stream (seek/pause/exit): cancel in-flight workers promptly
                prefetcher.cancelInFlight();
            }
        }
    }

    private HostStats getHostStats(String host) {
        if (host == null || host.isEmpty() || "?".equals(host)) return null;
        String key = host.toLowerCase(Locale.ROOT);
        HostStats st = mHostStats.get(key);
        if (st == null) {
            if (mHostStats.size() > 256) {
                mHostStats.clear();
            }
            HostStats created = new HostStats();
            HostStats prev = mHostStats.putIfAbsent(key, created);
            st = prev != null ? prev : created;
        }
        return st;
    }

    /** Orders candidate indices starting from (baseIdx + startOffset) with healthy hosts ahead of cooled-down hosts. */
    private int[] buildCandidateOrder(List<String> urls, int baseIdx, int startOffset) {
        int n = urls.size();
        int[] order = new int[n];
        long now = System.currentTimeMillis();
        int w = 0;
        int[] cooled = new int[n];
        int c = 0;
        for (int i = 0; i < n; i++) {
            int idx = (baseIdx + startOffset + i) % n;
            String host = safeHost(urls.get(idx)).toLowerCase(Locale.ROOT);
            HostStats st = mHostStats.get(host);
            if (st != null && st.isCooledDown(now)) {
                cooled[c++] = idx;
            } else {
                order[w++] = idx;
            }
        }
        for (int i = 0; i < c; i++) {
            order[w++] = cooled[i];
        }
        return order;
    }

    private byte[] fetchRangeBytes(StreamEntry entry, Map<String, String> headers,
                                   long start, long end, ConnTracker tracker,
                                   int attemptOffset, boolean forceFreshFirst) throws IOException {
        final int expected = (int) (end - start + 1L);
        final String rangeVal = "bytes=" + start + "-" + end;
        IOException lastErr = null;
        List<String> urls = entry.urls;
        int urlCount = urls.size();
        int maxAttempts = Math.max(MAX_RETRIES_PER_CHUNK, Math.min(urlCount, 5));
        int baseIdx = entry.preferredIdx.get();
        int[] order = buildCandidateOrder(urls, baseIdx, attemptOffset);

        for (int attempt = 0; attempt < maxAttempts; attempt++) {
            if (tracker != null && tracker.isCancelled()) {
                throw new IOException("Chunk cancelled");
            }
            int urlIdx = order[attempt % urlCount];
            String url = urls.get(urlIdx);
            String host = safeHost(url);
            HostStats stats = getHostStats(host);
            boolean forceFresh = (attempt == 0 && forceFreshFirst) || attempt > 0;
            HttpResponse resp = null;
            long reqStartMs = System.currentTimeMillis();
            try {
                resp = openHttp11WithRefererFallback(entry, url, headers, rangeVal, tracker, forceFresh);
                if (resp.code == 206) {
                    byte[] data = readExactOrEof(resp, expected, tracker);
                    if (data.length == expected) {
                        resp.finishReusable();
                        if (stats != null) {
                            stats.recordSuccess(data.length, Math.max(1L, System.currentTimeMillis() - reqStartMs));
                        }
                        if (urlIdx != baseIdx && (attemptOffset > 0 || attempt > 0)) {
                            entry.preferredIdx.compareAndSet(baseIdx, urlIdx);
                        }
                        return data;
                    }
                    resp.abort();
                    if (stats != null) stats.recordFailure();
                    lastErr = new IOException("Short read " + data.length + "/" + expected + " on " + host);
                } else {
                    int code = resp.code;
                    resp.abort();
                    if (stats != null) stats.recordFailure();
                    lastErr = new IOException("HTTP " + code + " for " + rangeVal + " on " + host);
                }
            } catch (IOException e) {
                if (resp != null) resp.abort();
                if (tracker == null || !tracker.isCancelled()) {
                    if (stats != null) stats.recordFailure();
                }
                lastErr = e;
            }
        }
        throw lastErr != null ? lastErr : new IOException("Chunk fetch failed for " + rangeVal);
    }

    private HttpResponse openWithFailover(StreamEntry entry, Map<String, String> headers,
                                          String rangeHeader, ConnTracker tracker,
                                          int startOffset, boolean forceFresh) throws IOException {
        IOException lastErr = null;
        List<String> urls = entry.urls;
        int n = urls.size();
        int baseIdx = entry.preferredIdx.get();
        int[] order = buildCandidateOrder(urls, baseIdx, startOffset);
        StringBuilder errSummary = !mStandaloneMode ? new StringBuilder() : null;

        for (int i = 0; i < n; i++) {
            if (tracker != null && tracker.isCancelled()) {
                throw new IOException("Session cancelled");
            }
            int idx = order[i];
            String url = urls.get(idx);
            String host = safeHost(url);
            HostStats stats = getHostStats(host);
            HttpResponse resp = null;
            try {
                resp = openHttp11WithRefererFallback(entry, url, headers, rangeHeader, tracker, forceFresh || i > 0);
                if (resp.code == 200 || resp.code == 206) {
                    if (stats != null) stats.recordSuccess(0L, 1L);
                    if (idx != baseIdx) {
                        entry.preferredIdx.compareAndSet(baseIdx, idx);
                    }
                    return resp;
                }
                int code = resp.code;
                resp.abort();
                if (stats != null) stats.recordFailure();
                lastErr = new IOException("Upstream HTTP " + code + " on " + host);
                if (errSummary != null) {
                    if (errSummary.length() > 0) errSummary.append("; ");
                    errSummary.append(host).append(":HTTP").append(code);
                }
            } catch (IOException e) {
                if (resp != null) resp.abort();
                if (tracker == null || !tracker.isCancelled()) {
                    if (stats != null) stats.recordFailure();
                }
                lastErr = e;
                if (errSummary != null) {
                    if (errSummary.length() > 0) errSummary.append("; ");
                    errSummary.append(host).append(':').append(e.getClass().getSimpleName());
                    if (e.getMessage() != null && !e.getMessage().isEmpty()) {
                        String msg = e.getMessage();
                        errSummary.append('(').append(msg.length() > 60 ? msg.substring(0, 60) : msg).append(')');
                    }
                }
            }
        }
        if (errSummary != null && errSummary.length() > 0) {
            ExtPrefs.logE("MT upstream all failed: token=" + entry.token + " range=" + rangeHeader + " -> " + errSummary.toString(), null);
        }
        throw lastErr != null ? lastErr : new IOException("All upstream URLs failed");
    }

    private HttpResponse openHttp11WithRefererFallback(StreamEntry entry, String urlStr,
                                                       Map<String, String> baseHeaders,
                                                       String rangeHeader, ConnTracker tracker,
                                                       boolean forceFresh) throws IOException {
        Map<String, String> effective = resolveHeadersForUpstream(entry, urlStr, baseHeaders);
        HttpResponse resp = openHttp11(urlStr, effective, rangeHeader, tracker, forceFresh);
        if (resp.code == 403 && entry.refererMode == StreamEntry.REF_AUTO) {
            boolean hadRef = effective.containsKey("Referer");
            drainSmallAndFinish(resp);
            Map<String, String> flipped = new HashMap<String, String>(effective);
            if (hadRef) {
                flipped.remove("Referer");
            } else {
                flipped.put("Referer", DEFAULT_REFERER);
            }
            HttpResponse retryResp = openHttp11(urlStr, flipped, rangeHeader, tracker, false);
            if (retryResp.code == 200 || retryResp.code == 206) {
                entry.refererMode = hadRef ? StreamEntry.REF_NONE : StreamEntry.REF_BILI;
                if (!mStandaloneMode) {
                    ExtPrefs.logI("MT 403 auto-healed (" + (hadRef ? "removed Referer" : "added Referer")
                            + ") on " + safeHost(urlStr));
                }
                return retryResp;
            }
            return retryResp;
        }
        return resp;
    }

    private static Map<String, String> resolveHeadersForUpstream(StreamEntry entry, String urlStr,
                                                                 Map<String, String> baseHeaders) {
        int mode = entry.refererMode;
        boolean hasRef = baseHeaders.containsKey("Referer");
        if (mode == StreamEntry.REF_NONE) {
            if (!hasRef) return baseHeaders;
            Map<String, String> out = new HashMap<String, String>(baseHeaders);
            out.remove("Referer");
            return out;
        }
        if (mode == StreamEntry.REF_BILI) {
            if (hasRef) return baseHeaders;
            Map<String, String> out = new HashMap<String, String>(baseHeaders);
            out.put("Referer", DEFAULT_REFERER);
            return out;
        }
        // REF_AUTO: respect client's Referer if explicitly sent; otherwise ONLY inject Web Referer
        // for platform=pc/html5 URLs! Android PlayViewUnite/PlayView URLs (platform=android) must
        // NOT send Referer: https://www.bilibili.com/ or Bilibili UPOS returns HTTP 403 (x-error=5).
        if (!hasRef && urlNeedsWebReferer(urlStr)) {
            Map<String, String> out = new HashMap<String, String>(baseHeaders);
            out.put("Referer", DEFAULT_REFERER);
            return out;
        }
        return baseHeaders;
    }

    public static boolean urlNeedsWebReferer(String url) {
        if (url == null) return false;
        int qIdx = url.indexOf('?');
        if (qIdx < 0) return false;
        int hIdx = url.indexOf('#', qIdx + 1);
        String query = (hIdx >= 0) ? url.substring(qIdx + 1, hIdx) : url.substring(qIdx + 1);
        if (query.isEmpty()) return false;
        String[] pairs = query.split("&", -1);
        for (String pair : pairs) {
            int eq = pair.indexOf('=');
            if (eq <= 0) continue;
            if ("platform".equalsIgnoreCase(pair.substring(0, eq))) {
                String val = pair.substring(eq + 1).toLowerCase(Locale.ROOT);
                return "pc".equals(val) || "html5".equals(val);
            }
        }
        return false;
    }

    private HttpResponse openHttp11(String urlStr, Map<String, String> headers,
                                    String rangeHeader, ConnTracker tracker,
                                    boolean forceFresh) throws IOException {
        // Fast path: reuse cached 302 redirect destination (avoids 1 extra RTT per chunk!)
        CachedRedirect cached = mRedirectCache.get(urlStr);
        if (cached != null) {
            if (System.currentTimeMillis() < cached.expiresAtMs) {
                HttpResponse cachedResp = null;
                try {
                    cachedResp = executeSingleHttp11(cached.targetUrl, headers, rangeHeader, tracker, forceFresh);
                    if (cachedResp.code == 200 || cachedResp.code == 206) {
                        return cachedResp;
                    }
                    cachedResp.abort();
                    mRedirectCache.remove(urlStr, cached);
                } catch (IOException e) {
                    if (cachedResp != null) cachedResp.abort();
                    mRedirectCache.remove(urlStr, cached);
                    if (tracker != null && tracker.isCancelled()) {
                        throw e;
                    }
                }
            } else {
                mRedirectCache.remove(urlStr, cached);
            }
        }

        String current = urlStr;
        boolean redirected = false;
        for (int redirect = 0; redirect <= MAX_REDIRECTS; redirect++) {
            if (tracker != null && tracker.isCancelled()) {
                throw new IOException("Session cancelled");
            }
            HttpResponse resp = executeSingleHttp11(current, headers, rangeHeader, tracker, forceFresh);
            int code = resp.code;
            if (code == 301 || code == 302 || code == 303 || code == 307 || code == 308) {
                String loc = resp.header("location");
                drainSmallAndFinish(resp);
                if (loc == null || loc.isEmpty()) {
                    throw new IOException("Redirect without Location header");
                }
                current = new URL(new URL(current), loc).toString();
                redirected = true;
                forceFresh = false; // Allow pooling on redirect destination too
                continue;
            }
            if (redirected && (code == 200 || code == 206)) {
                if (mRedirectCache.size() >= MAX_REDIRECT_CACHE) {
                    mRedirectCache.clear();
                }
                mRedirectCache.put(urlStr, new CachedRedirect(current, System.currentTimeMillis() + REDIRECT_CACHE_TTL_MS));
            }
            return resp;
        }
        throw new IOException("Too many redirects");
    }

    private HttpResponse executeSingleHttp11(String urlStr, Map<String, String> headers,
                                             String rangeHeader, ConnTracker tracker,
                                             boolean forceFresh) throws IOException {
        UrlParts parts = parseUrlParts(urlStr);
        String scheme = parts.scheme;
        String host = parts.host;
        int port = parts.port;
        String target = parts.target;
        String hostHeader = parts.hostHeader;

        // Allow 1 transparent retry if a pooled idle keep-alive socket was closed remotely by the CDN
        for (int tryIdx = 0; tryIdx < 2; tryIdx++) {
            if (tracker != null && tracker.isCancelled()) {
                throw new IOException("Session cancelled");
            }
            PooledConn conn = mHttpPool.borrow(scheme, host, port, forceFresh || tryIdx > 0);
            if (tracker != null) tracker.register(conn);
            try {
                StringBuilder req = new StringBuilder(384);
                req.append("GET ").append(target).append(" HTTP/1.1\r\n");
                req.append("Host: ").append(hostHeader).append("\r\n");
                req.append("Connection: keep-alive\r\n");
                req.append("Accept-Encoding: identity\r\n");
                for (Map.Entry<String, String> h : headers.entrySet()) {
                    req.append(h.getKey()).append(": ").append(h.getValue()).append("\r\n");
                }
                if (rangeHeader != null && !rangeHeader.isEmpty()) {
                    req.append("Range: ").append(rangeHeader).append("\r\n");
                }
                req.append("\r\n");

                conn.out.write(req.toString().getBytes(StandardCharsets.ISO_8859_1));
                conn.out.flush();

                // Read status line (skip 100 Continue if present)
                String statusLine;
                int code;
                while (true) {
                    statusLine = readLine(conn.in);
                    if (statusLine == null || statusLine.isEmpty()) {
                        throw new EOFException("EOF reading HTTP status line");
                    }
                    String[] sp = statusLine.split(" ");
                    if (sp.length < 2) {
                        throw new IOException("Malformed HTTP status: " + statusLine);
                    }
                    code = Integer.parseInt(sp[1]);
                    if (code == 100) {
                        String skip;
                        while ((skip = readLine(conn.in)) != null && !skip.isEmpty()) {}
                        continue;
                    }
                    break;
                }

                Map<String, String> respHeaders = new HashMap<String, String>();
                String hline;
                while ((hline = readLine(conn.in)) != null && !hline.isEmpty()) {
                    int colon = hline.indexOf(':');
                    if (colon > 0) {
                        String k = hline.substring(0, colon).trim().toLowerCase(Locale.ROOT);
                        String v = hline.substring(colon + 1).trim();
                        respHeaders.put(k, v);
                    }
                }

                long cl = -1L;
                String clStr = respHeaders.get("content-length");
                if (clStr != null && !clStr.isEmpty()) {
                    try { cl = Long.parseLong(clStr); } catch (Throwable ignored) {}
                }
                String te = respHeaders.get("transfer-encoding");
                boolean chunked = te != null && te.toLowerCase(Locale.ROOT).contains("chunked");
                String connHdr = respHeaders.get("connection");
                boolean serverClose = (connHdr != null && connHdr.toLowerCase(Locale.ROOT).contains("close"))
                        || (statusLine.startsWith("HTTP/1.0") && (connHdr == null || !connHdr.toLowerCase(Locale.ROOT).contains("keep-alive")));

                return new HttpResponse(code, respHeaders, cl, chunked, serverClose, conn, tracker);
            } catch (IOException e) {
                if (tracker != null) tracker.unregister(conn);
                conn.close();
                if (conn.fromPool && tryIdx == 0 && (tracker == null || !tracker.isCancelled())) {
                    continue; // Stale pooled keep-alive socket -> silently retry on a fresh socket
                }
                throw e;
            }
        }
        throw new IOException("Failed to execute HTTP/1.1 request");
    }

    private static void drainSmallAndFinish(HttpResponse resp) {
        try {
            if (!resp.serverClose && !resp.chunked && resp.contentLength >= 0 && resp.contentLength <= 65536) {
                long rem = resp.contentLength;
                byte[] skipBuf = new byte[4096];
                while (rem > 0) {
                    int n = resp.conn.in.read(skipBuf, 0, (int) Math.min(skipBuf.length, rem));
                    if (n < 0) {
                        resp.abort();
                        return;
                    }
                    rem -= n;
                }
                resp.finishReusable();
                return;
            }
        } catch (Throwable ignored) {}
        resp.abort();
    }

    private static byte[] readExactOrEof(HttpResponse resp, int expected, ConnTracker tracker) throws IOException {
        if (resp.chunked) {
            return readChunkedBody(resp.conn.in, Math.max(4096, expected), tracker);
        }
        long target = resp.contentLength >= 0 ? Math.min(resp.contentLength, expected) : expected;
        if (resp.contentLength >= 0 && resp.contentLength != expected) {
            // Unexpected length -> still read exact contentLength so socket isn't misaligned, or abort
            target = resp.contentLength;
        }
        if (target >= 0 && target <= 8 * 1024 * 1024) {
            int len = (int) target;
            byte[] buf = new byte[len];
            int off = 0;
            while (off < len && (tracker == null || !tracker.isCancelled())) {
                int n = resp.conn.in.read(buf, off, len - off);
                if (n < 0) break;
                off += n;
            }
            if (off == len) return buf;
            byte[] trimmed = new byte[off];
            System.arraycopy(buf, 0, trimmed, 0, off);
            return trimmed;
        }
        ByteArrayOutputStream baos = new ByteArrayOutputStream(Math.max(4096, expected));
        byte[] tmp = new byte[32768];
        int n;
        while ((tracker == null || !tracker.isCancelled()) && (n = resp.conn.in.read(tmp)) != -1) {
            baos.write(tmp, 0, n);
        }
        return baos.toByteArray();
    }

    private static byte[] readResponseBodyBytes(HttpResponse resp, ConnTracker tracker) throws IOException {
        if (resp.chunked) {
            return readChunkedBody(resp.conn.in, 32768, tracker);
        }
        if (resp.contentLength >= 0 && resp.contentLength <= 8 * 1024 * 1024) {
            int len = (int) resp.contentLength;
            byte[] buf = new byte[len];
            int off = 0;
            while (off < len && (tracker == null || !tracker.isCancelled())) {
                int n = resp.conn.in.read(buf, off, len - off);
                if (n < 0) break;
                off += n;
            }
            if (off == len) return buf;
            byte[] trimmed = new byte[off];
            System.arraycopy(buf, 0, trimmed, 0, off);
            return trimmed;
        }
        ByteArrayOutputStream baos = new ByteArrayOutputStream(32768);
        byte[] tmp = new byte[32768];
        int n;
        while ((tracker == null || !tracker.isCancelled()) && (n = resp.conn.in.read(tmp)) != -1) {
            baos.write(tmp, 0, n);
        }
        return baos.toByteArray();
    }

    private static byte[] readChunkedBody(InputStream in, int initCap, ConnTracker tracker) throws IOException {
        ByteArrayOutputStream baos = new ByteArrayOutputStream(initCap);
        byte[] tmp = new byte[16384];
        while (tracker == null || !tracker.isCancelled()) {
            String sizeLine = readLine(in);
            if (sizeLine == null) throw new EOFException("Unexpected EOF in chunked body");
            int semi = sizeLine.indexOf(';');
            String hex = (semi >= 0 ? sizeLine.substring(0, semi) : sizeLine).trim();
            if (hex.isEmpty()) continue;
            int chunkLen = Integer.parseInt(hex, 16);
            if (chunkLen == 0) {
                // Consume trailer headers until empty line
                String tr;
                while ((tr = readLine(in)) != null && !tr.isEmpty()) {}
                break;
            }
            int rem = chunkLen;
            while (rem > 0 && (tracker == null || !tracker.isCancelled())) {
                int n = in.read(tmp, 0, Math.min(tmp.length, rem));
                if (n < 0) throw new EOFException("Truncated chunked data");
                baos.write(tmp, 0, n);
                rem -= n;
            }
            readLine(in); // Trailing CRLF after chunk
        }
        return baos.toByteArray();
    }

    /** Copies upstream body to client OutputStream. Returns true iff upstream stream ended cleanly (reusable). */
    private static boolean copyUpstreamBodyToClient(HttpResponse resp, OutputStream out, ConnTracker tracker) throws IOException {
        byte[] buf = new byte[32768];
        if (resp.chunked) {
            while (tracker == null || !tracker.isCancelled()) {
                String sizeLine = readLine(resp.conn.in);
                if (sizeLine == null) return false;
                int semi = sizeLine.indexOf(';');
                String hex = (semi >= 0 ? sizeLine.substring(0, semi) : sizeLine).trim();
                if (hex.isEmpty()) continue;
                int chunkLen = Integer.parseInt(hex, 16);
                if (chunkLen == 0) {
                    String tr;
                    while ((tr = readLine(resp.conn.in)) != null && !tr.isEmpty()) {}
                    return true;
                }
                int rem = chunkLen;
                while (rem > 0 && (tracker == null || !tracker.isCancelled())) {
                    int n = resp.conn.in.read(buf, 0, Math.min(buf.length, rem));
                    if (n < 0) return false;
                    out.write(buf, 0, n);
                    rem -= n;
                }
                readLine(resp.conn.in);
            }
            return false;
        }
        if (resp.contentLength >= 0) {
            long rem = resp.contentLength;
            while (rem > 0 && (tracker == null || !tracker.isCancelled())) {
                int n = resp.conn.in.read(buf, 0, (int) Math.min(buf.length, rem));
                if (n < 0) return false;
                out.write(buf, 0, n);
                rem -= n;
            }
            return rem == 0;
        }
        int n;
        while ((tracker == null || !tracker.isCancelled()) && (n = resp.conn.in.read(buf)) != -1) {
            out.write(buf, 0, n);
        }
        return false; // EOF-delimited -> not reusable
    }

    private static long parseTotalLength(HttpResponse resp) {
        if (resp.code == 206) {
            String cr = resp.header("content-range");
            if (cr != null) {
                Matcher m = CONTENT_RANGE_PATTERN.matcher(cr);
                if (m.find() && !"*".equals(m.group(3))) {
                    try {
                        return Long.parseLong(m.group(3));
                    } catch (Throwable ignored) {}
                }
            }
        } else if (resp.code == 200) {
            return resp.contentLength;
        }
        return -1L;
    }

    private static Map<String, String> buildUpstreamHeaders(Map<String, String> reqHeaders) {
        Map<String, String> out = new HashMap<String, String>();
        String ua = reqHeaders.get("user-agent");
        out.put("User-Agent", (ua != null && !ua.isEmpty()) ? ua : DEFAULT_UA);
        // Only forward Referer if the player actually sent one; never unconditionally fabricate
        // a web Referer because Bilibili UPOS rejects platform=android URLs with web Referer (403 x-error=5).
        String ref = reqHeaders.get("referer");
        if (ref != null && !ref.isEmpty()) {
            out.put("Referer", ref);
        }
        String cookie = reqHeaders.get("cookie");
        if (cookie != null && !cookie.isEmpty()) {
            out.put("Cookie", cookie);
        }
        String origin = reqHeaders.get("origin");
        if (origin != null && !origin.isEmpty()) {
            out.put("Origin", origin);
        }
        return out;
    }

    private static String normalizeRequestPath(String rawPath) {
        if (rawPath == null) return null;
        String p = rawPath;
        // Support absolute-form request-target (e.g. "http://127.0.0.1:port/mt/...")
        if (p.startsWith("http://") || p.startsWith("https://")) {
            int schemeEnd = p.indexOf("://");
            int slash = p.indexOf('/', schemeEnd + 3);
            if (slash < 0) return null;
            p = p.substring(slash);
        }
        int q = p.indexOf('?');
        return q >= 0 ? p.substring(0, q) : p;
    }

    private static String extractToken(String rawPath) {
        String path = normalizeRequestPath(rawPath);
        if (path == null || !path.startsWith("/mt/")) return null;
        int restStart = 4;
        int slash = path.indexOf('/', restStart);
        String seg = slash > restStart ? path.substring(restStart, slash) : path.substring(restStart);
        int tilde = seg.indexOf('~');
        return tilde > 0 ? seg.substring(0, tilde) : seg;
    }

    private static int extractRetryShift(String rawPath) {
        String path = normalizeRequestPath(rawPath);
        if (path == null || !path.startsWith("/mt/")) return 0;
        int restStart = 4;
        int slash = path.indexOf('/', restStart);
        String seg = slash > restStart ? path.substring(restStart, slash) : path.substring(restStart);
        int tilde = seg.indexOf("~r");
        if (tilde <= 0) return 0;
        try {
            return Integer.parseInt(seg.substring(tilde + 2));
        } catch (Throwable t) {
            return 0;
        }
    }

    private static UrlParts parseUrlParts(String urlStr) throws IOException {
        try {
            URI uri = URI.create(urlStr);
            String host = uri.getHost();
            if (host != null && !host.isEmpty()) {
                String scheme = uri.getScheme() != null ? uri.getScheme().toLowerCase(Locale.ROOT) : "http";
                int port = uri.getPort();
                if (port <= 0) port = "https".equals(scheme) ? 443 : 80;
                String rawPath = uri.getRawPath();
                if (rawPath == null || rawPath.isEmpty()) rawPath = "/";
                String rawQuery = uri.getRawQuery();
                String target = (rawQuery != null && !rawQuery.isEmpty()) ? (rawPath + "?" + rawQuery) : rawPath;
                boolean defaultPort = ("https".equals(scheme) && port == 443) || ("http".equals(scheme) && port == 80);
                String hostHeader = defaultPort ? host : (host + ":" + port);
                return new UrlParts(scheme, host, port, target, hostHeader);
            }
        } catch (Throwable ignored) {}
        // Lenient fallback via java.net.URL for unescaped query characters (e.g., '|', '{', '}')
        try {
            URL u = new URL(urlStr);
            String scheme = u.getProtocol() != null ? u.getProtocol().toLowerCase(Locale.ROOT) : "http";
            String host = u.getHost();
            if (host == null || host.isEmpty()) {
                throw new IOException("URL missing host: " + urlStr);
            }
            int port = u.getPort();
            if (port <= 0) port = "https".equals(scheme) ? 443 : 80;
            String file = u.getFile();
            if (file == null || file.isEmpty()) file = "/";
            if (!file.startsWith("/")) file = "/" + file;
            boolean defaultPort = ("https".equals(scheme) && port == 443) || ("http".equals(scheme) && port == 80);
            String hostHeader = defaultPort ? host : (host + ":" + port);
            return new UrlParts(scheme, host, port, file, hostHeader);
        } catch (IOException ioe) {
            throw ioe;
        } catch (Throwable t) {
            throw new IOException("Invalid URL: " + urlStr, t);
        }
    }

    private static SSLSocketFactory getPermissiveSslSocketFactory() throws IOException {
        SSLSocketFactory f = sPermissiveSslFactory;
        if (f != null) return f;
        synchronized (MultiThreadStreamProxy.class) {
            if (sPermissiveSslFactory != null) return sPermissiveSslFactory;
            try {
                TrustManager[] trustAll = new TrustManager[]{
                        new X509TrustManager() {
                            @Override
                            public void checkClientTrusted(X509Certificate[] chain, String authType) {}
                            @Override
                            public void checkServerTrusted(X509Certificate[] chain, String authType) {}
                            @Override
                            public X509Certificate[] getAcceptedIssuers() {
                                return new X509Certificate[0];
                            }
                        }
                };
                SSLContext ctx = SSLContext.getInstance("TLS");
                ctx.init(null, trustAll, new SecureRandom());
                sPermissiveSslFactory = ctx.getSocketFactory();
                return sPermissiveSslFactory;
            } catch (Throwable t) {
                throw new IOException("Failed to init permissive SSLContext: " + t.getMessage(), t);
            }
        }
    }

    private static String summarizeHosts(List<String> urls) {
        if (urls == null || urls.isEmpty()) return "[]";
        StringBuilder sb = new StringBuilder("[");
        Set<String> shown = new HashSet<String>();
        for (String u : urls) {
            String h = safeHost(u);
            if (shown.add(h)) {
                if (shown.size() > 1) sb.append(',');
                sb.append(h);
                if (shown.size() >= 6) break;
            }
        }
        sb.append("](").append(urls.size()).append(')');
        return sb.toString();
    }

    private static String safeHost(String url) {
        if (url == null) return "?";
        try {
            String h = URI.create(url).getHost();
            if (h != null && !h.isEmpty()) return h;
        } catch (Throwable ignored) {}
        try {
            String h = new URL(url).getHost();
            if (h != null && !h.isEmpty()) return h;
        } catch (Throwable ignored) {}
        return "?";
    }

    private static String readLine(InputStream in) throws IOException {
        ByteArrayOutputStream baos = new ByteArrayOutputStream(128);
        int b;
        boolean gotAny = false;
        while ((b = in.read()) != -1) {
            gotAny = true;
            if (b == '\n') break;
            if (b != '\r') baos.write(b);
            if (baos.size() > 8192) break;
        }
        if (!gotAny) return null;
        return new String(baos.toByteArray(), StandardCharsets.ISO_8859_1);
    }

    private static void sendError(OutputStream out, int code, String msg) {
        try {
            String resp = "HTTP/1.1 " + code + " " + msg + "\r\nContent-Length: 0\r\nConnection: close\r\n\r\n";
            out.write(resp.getBytes(StandardCharsets.US_ASCII));
            out.flush();
        } catch (Throwable ignored) {}
    }

    private static final class NamedThreadFactory implements ThreadFactory {
        private final String prefix;
        private final AtomicInteger seq = new AtomicInteger(1);

        NamedThreadFactory(String prefix) {
            this.prefix = prefix;
        }

        @Override
        public Thread newThread(Runnable r) {
            Thread t = new Thread(r, prefix + seq.getAndIncrement());
            t.setDaemon(true);
            return t;
        }
    }
}
