package app.revanced.bilibili.ext;

import java.io.BufferedInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.InetAddress;
import java.net.ServerSocket;
import java.net.Socket;
import java.net.URI;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.Callable;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.Future;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicLong;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Localhost HTTP/1.1 multi-threaded streaming proxy for Bilibili video playback.
 * Uses parallel HTTP/1.1 Range requests over independent TCP connections to bypass
 * single-connection CDN throttling (~1 MB/s) while keeping RAM usage bounded.
 */
public final class MultiThreadStreamProxy {
    private static final String DEFAULT_UA = "Bilibili Freedoooooom/MarkII";
    private static final String DEFAULT_REFERER = "https://www.bilibili.com/";
    private static final int MAX_ENTRIES = 512;
    private static final int SMALL_PROBE_LIMIT = 256 * 1024;
    private static final int FIRST_CHUNK_CAP = 256 * 1024;
    private static final int CONNECT_TIMEOUT_MS = 10000;
    private static final int READ_TIMEOUT_MS = 15000;
    private static final int MAX_REDIRECTS = 5;
    private static final int MAX_RETRIES_PER_CHUNK = 3;

    private static final Pattern RANGE_PATTERN = Pattern.compile("bytes=(\\d*)-(\\d*)");
    private static final Pattern CONTENT_RANGE_PATTERN = Pattern.compile("bytes\\s+(\\d+)-(\\d+)/(\\d+|\\*)");

    private static volatile MultiThreadStreamProxy sInstance;

    private final int mPort;
    private final ServerSocket mServerSocket;
    private final AtomicBoolean mRunning = new AtomicBoolean(true);
    private final AtomicLong mTokenSeq = new AtomicLong(1L);
    private final Map<String, StreamEntry> mEntries;
    private final ThreadPoolExecutor mAcceptExecutor;
    private final ThreadPoolExecutor mWorkerExecutor;

    private volatile int mDefaultThreads = 6;
    private volatile int mDefaultChunkBytes = 512 * 1024;
    private volatile boolean mStandaloneMode = false;

    public static final class StreamEntry {
        public final List<String> urls;
        public volatile long contentLength = -1L;
        public volatile String contentType = "video/mp4";
        public volatile boolean rangeUnsupported = false;

        public StreamEntry(List<String> urls) {
            this.urls = urls;
        }
    }

    private static final class ChunkResult {
        final byte[] data;
        final long totalLength;
        final String contentType;
        final boolean isFull200;
        final HttpURLConnection passthroughConn;
        final InputStream passthroughStream;

        ChunkResult(byte[] data, long totalLength, String contentType) {
            this.data = data;
            this.totalLength = totalLength;
            this.contentType = contentType;
            this.isFull200 = false;
            this.passthroughConn = null;
            this.passthroughStream = null;
        }

        ChunkResult(HttpURLConnection conn, InputStream stream, long totalLength, String contentType) {
            this.data = null;
            this.totalLength = totalLength;
            this.contentType = contentType;
            this.isFull200 = true;
            this.passthroughConn = conn;
            this.passthroughStream = stream;
        }
    }

    private static final class Session {
        final AtomicBoolean cancelled = new AtomicBoolean(false);
        final Set<HttpURLConnection> activeConns = Collections.newSetFromMap(new ConcurrentHashMap<HttpURLConnection, Boolean>());

        void register(HttpURLConnection conn) {
            if (cancelled.get()) {
                safeDisconnect(conn);
                return;
            }
            activeConns.add(conn);
            if (cancelled.get()) {
                activeConns.remove(conn);
                safeDisconnect(conn);
            }
        }

        void unregister(HttpURLConnection conn) {
            activeConns.remove(conn);
        }

        void cancel() {
            if (cancelled.compareAndSet(false, true)) {
                for (HttpURLConnection c : activeConns) {
                    safeDisconnect(c);
                }
                activeConns.clear();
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
        try {
            System.setProperty("http.keepAlive", "true");
            System.setProperty("http.maxConnections", "32");
        } catch (Throwable ignored) {}

        this.mEntries = Collections.synchronizedMap(new LinkedHashMap<String, StreamEntry>(128, 0.75f, true) {
            @Override
            protected boolean removeEldestEntry(Map.Entry<String, StreamEntry> eldest) {
                return size() > MAX_ENTRIES;
            }
        });

        this.mServerSocket = new ServerSocket(0, 32, InetAddress.getByAddress(new byte[]{127, 0, 0, 1}));
        this.mPort = this.mServerSocket.getLocalPort();

        this.mAcceptExecutor = new ThreadPoolExecutor(
                2, 24, 30L, TimeUnit.SECONDS,
                new LinkedBlockingQueue<Runnable>(64),
                new NamedThreadFactory("BiliMT-Client-"));
        this.mAcceptExecutor.allowCoreThreadTimeOut(true);

        this.mWorkerExecutor = new ThreadPoolExecutor(
                16, 48, 30L, TimeUnit.SECONDS,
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
            ExtPrefs.logI("MultiThreadStreamProxy listening on 127.0.0.1:" + mPort);
        }
    }

    public int getPort() {
        return mPort;
    }

    public void shutdown() {
        mRunning.set(false);
        try {
            mServerSocket.close();
        } catch (Throwable ignored) {}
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

        List<String> candidates = new ArrayList<String>();
        candidates.add(primaryUrl);
        if (backupUrls != null) {
            for (String b : backupUrls) {
                if (b != null && !b.isEmpty() && !b.equals(primaryUrl)) {
                    String bl = b.toLowerCase(Locale.ROOT);
                    if ((bl.startsWith("http://") || bl.startsWith("https://"))
                            && !bl.startsWith("http://127.0.0.1:" + mPort + "/mt/")
                            && (mStandaloneMode || (!bl.startsWith("http://127.0.0.1") && !bl.startsWith("http://localhost")))) {
                        candidates.add(b);
                    }
                }
            }
        }

        String token = Long.toHexString(mTokenSeq.getAndIncrement()) + "_" + Integer.toHexString(primaryUrl.hashCode());
        mEntries.put(token, new StreamEntry(candidates));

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

    private int getThreads() {
        return mStandaloneMode ? mDefaultThreads : ExtPrefs.getMtStreamThreads();
    }

    private int getChunkBytes() {
        return mStandaloneMode ? mDefaultChunkBytes : (ExtPrefs.getMtStreamChunkKb() * 1024);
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
        Session session = new Session();
        try {
            InputStream in = new BufferedInputStream(client.getInputStream(), 8192);
            OutputStream out = client.getOutputStream();

            String requestLine = readLine(in);
            if (requestLine == null || requestLine.isEmpty()) {
                return;
            }
            String[] parts = requestLine.split(" ");
            if (parts.length < 2) {
                sendError(out, 400, "Bad Request");
                return;
            }
            String method = parts[0].toUpperCase(Locale.ROOT);
            String rawPath = parts[1];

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

            String token = extractToken(rawPath);
            StreamEntry entry = token != null ? mEntries.get(token) : null;
            if (entry == null) {
                sendError(out, 404, "Not Found");
                return;
            }

            Map<String, String> upstreamHeaders = buildUpstreamHeaders(reqHeaders);

            if ("HEAD".equals(method)) {
                handleHead(entry, upstreamHeaders, session, out);
                return;
            }
            if (!"GET".equals(method)) {
                sendError(out, 405, "Method Not Allowed");
                return;
            }

            String rangeHeader = reqHeaders.get("range");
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
                        // Suffix range bytes=-N: pass through single request
                        handleSinglePassThrough(entry, upstreamHeaders, rangeHeader, session, out);
                        return;
                    }
                }
            }

            // Small bounded range probes (ftyp/moov/sidx): single fast pass-through (also learns totalLength!)
            if (entry.rangeUnsupported || (hasRange && reqEnd >= reqStart && (reqEnd - reqStart + 1L) <= SMALL_PROBE_LIMIT)) {
                handleSinglePassThrough(entry, upstreamHeaders, rangeHeader, session, out);
                return;
            }

            handleMultiThreadedGet(entry, upstreamHeaders, hasRange, reqStart, reqEnd, session, out);
        } catch (Throwable ignored) {
            // Client closed socket (normal during player seek/pause/exit)
        } finally {
            session.cancel();
            try {
                client.close();
            } catch (Throwable ignored) {}
        }
    }

    private void handleHead(StreamEntry entry, Map<String, String> headers, Session session, OutputStream out) throws IOException {
        if (entry.contentLength > 0) {
            String resp = "HTTP/1.1 200 OK\r\n"
                    + "Content-Type: " + entry.contentType + "\r\n"
                    + "Content-Length: " + entry.contentLength + "\r\n"
                    + "Accept-Ranges: bytes\r\n"
                    + "Connection: close\r\n\r\n";
            out.write(resp.getBytes(StandardCharsets.US_ASCII));
            out.flush();
            return;
        }
        HttpURLConnection conn = openWithFailover(entry, headers, "bytes=0-0", session);
        try {
            int code = conn.getResponseCode();
            String ct = conn.getContentType();
            if (ct != null && !ct.isEmpty()) entry.contentType = ct;
            long total = parseTotalLength(conn, code);
            if (total > 0) entry.contentLength = total;

            StringBuilder sb = new StringBuilder();
            sb.append("HTTP/1.1 200 OK\r\n");
            sb.append("Content-Type: ").append(entry.contentType).append("\r\n");
            if (entry.contentLength > 0) {
                sb.append("Content-Length: ").append(entry.contentLength).append("\r\n");
            }
            sb.append("Accept-Ranges: bytes\r\nConnection: close\r\n\r\n");
            out.write(sb.toString().getBytes(StandardCharsets.US_ASCII));
            out.flush();
        } finally {
            session.unregister(conn);
            safeDisconnect(conn);
        }
    }

    private void handleSinglePassThrough(StreamEntry entry, Map<String, String> headers, String rangeHeader,
                                         Session session, OutputStream out) throws IOException {
        HttpURLConnection conn = openWithFailover(entry, headers, rangeHeader, session);
        try {
            int code = conn.getResponseCode();
            String ct = conn.getContentType();
            if (ct != null && !ct.isEmpty()) entry.contentType = ct;
            long total = parseTotalLength(conn, code);
            if (total > 0) entry.contentLength = total;
            if (code == 200 && rangeHeader != null) {
                entry.rangeUnsupported = true;
            }

            long cl = conn.getContentLengthLong();
            String contentRange = conn.getHeaderField("Content-Range");
            String statusText = (code == 206) ? "Partial Content" : (code == 200 ? "OK" : "Error");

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
            sb.append("Connection: close\r\n\r\n");
            out.write(sb.toString().getBytes(StandardCharsets.US_ASCII));

            InputStream is = (code >= 400) ? conn.getErrorStream() : conn.getInputStream();
            if (is != null) {
                byte[] buf = new byte[32768];
                int n;
                while (!session.cancelled.get() && (n = is.read(buf)) != -1) {
                    out.write(buf, 0, n);
                }
                is.close();
            }
            out.flush();
        } finally {
            session.unregister(conn);
            safeDisconnect(conn);
        }
    }

    private void handleMultiThreadedGet(final StreamEntry entry, final Map<String, String> headers,
                                        boolean hasRange, long reqStart, long reqEnd,
                                        final Session session, OutputStream out) throws IOException {
        final int threads = getThreads();
        final int chunkSize = getChunkBytes();
        final int firstChunkSize = Math.min(FIRST_CHUNK_CAP, chunkSize);

        long totalLen = entry.contentLength;
        byte[] initialChunk = null;
        long nextPos = reqStart;

        // If we don't yet know totalLength, fetch first chunk (256KB) to learn totalLength & stream immediately!
        if (totalLen <= 0) {
            long probeEnd = (reqEnd >= reqStart) ? Math.min(reqEnd, reqStart + firstChunkSize - 1L) : (reqStart + firstChunkSize - 1L);
            ChunkResult first = fetchFirstOrPassthrough(entry, headers, reqStart, probeEnd, session);
            if (first.isFull200) {
                // Upstream ignored Range -> stream directly without double fetch
                entry.rangeUnsupported = true;
                try {
                    StringBuilder sb = new StringBuilder(256);
                    sb.append("HTTP/1.1 200 OK\r\n");
                    sb.append("Content-Type: ").append(first.contentType).append("\r\n");
                    if (first.totalLength >= 0) {
                        sb.append("Content-Length: ").append(first.totalLength).append("\r\n");
                    }
                    sb.append("Connection: close\r\n\r\n");
                    out.write(sb.toString().getBytes(StandardCharsets.US_ASCII));
                    byte[] buf = new byte[32768];
                    int n;
                    while (!session.cancelled.get() && (n = first.passthroughStream.read(buf)) != -1) {
                        out.write(buf, 0, n);
                    }
                    out.flush();
                } finally {
                    try { first.passthroughStream.close(); } catch (Throwable ignored) {}
                    session.unregister(first.passthroughConn);
                    safeDisconnect(first.passthroughConn);
                }
                return;
            }
            totalLen = first.totalLength;
            if (totalLen > 0) {
                entry.contentLength = totalLen;
            }
            if (first.contentType != null && !first.contentType.isEmpty()) {
                entry.contentType = first.contentType;
            }
            initialChunk = first.data;
            nextPos = reqStart + initialChunk.length;
        }

        if (totalLen <= 0) {
            handleSinglePassThrough(entry, headers, hasRange ? ("bytes=" + reqStart + "-") : null, session, out);
            return;
        }

        if (reqStart >= totalLen) {
            String resp = "HTTP/1.1 416 Range Not Satisfiable\r\n"
                    + "Content-Range: bytes */" + totalLen + "\r\n"
                    + "Connection: close\r\n\r\n";
            out.write(resp.getBytes(StandardCharsets.US_ASCII));
            out.flush();
            return;
        }

        final long finalEnd = (reqEnd >= reqStart && reqEnd < totalLen) ? reqEnd : (totalLen - 1L);
        final long respLen = finalEnd - reqStart + 1L;

        // Send HTTP response headers immediately!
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
        hdr.append("Connection: close\r\n\r\n");
        out.write(hdr.toString().getBytes(StandardCharsets.US_ASCII));

        // Write initial chunk if already fetched
        if (initialChunk != null && initialChunk.length > 0) {
            int toWrite = (int) Math.min(initialChunk.length, respLen);
            out.write(initialChunk, 0, toWrite);
            out.flush();
            if (reqStart + toWrite > finalEnd) {
                return;
            }
        }

        // Bounded sliding window matching user-configured concurrency
        final int windowSize = Math.max(threads, 2);
        final ArrayDeque<Future<byte[]>> queue = new ArrayDeque<Future<byte[]>>(windowSize);
        long scheduledPos = nextPos;
        boolean firstScheduled = (initialChunk == null);

        try {
            while (scheduledPos <= finalEnd || !queue.isEmpty()) {
                if (session.cancelled.get()) {
                    break;
                }
                // Fill window up to windowSize concurrent chunk downloads
                while (scheduledPos <= finalEnd && queue.size() < windowSize) {
                    int thisChunk = firstScheduled ? firstChunkSize : chunkSize;
                    firstScheduled = false;
                    final long cStart = scheduledPos;
                    final long cEnd = Math.min(finalEnd, cStart + thisChunk - 1L);
                    scheduledPos = cEnd + 1L;

                    Future<byte[]> fut = mWorkerExecutor.submit(new Callable<byte[]>() {
                        @Override
                        public byte[] call() throws Exception {
                            return fetchRangeBytes(entry, headers, cStart, cEnd, session);
                        }
                    });
                    queue.addLast(fut);
                }

                // Wait for the head chunk in-order and flush directly to player
                Future<byte[]> head = queue.pollFirst();
                if (head == null) break;
                byte[] chunkData = head.get();
                if (session.cancelled.get()) break;
                out.write(chunkData);
                out.flush();
            }
        } catch (Throwable t) {
            session.cancel();
            for (Future<byte[]> f : queue) {
                f.cancel(true);
            }
            if (t instanceof IOException) {
                throw (IOException) t;
            }
            throw new IOException("Multi-thread stream interrupted: " + t.getMessage(), t);
        }
    }

    private ChunkResult fetchFirstOrPassthrough(StreamEntry entry, Map<String, String> headers,
                                                long start, long end, Session session) throws IOException {
        String rangeVal = "bytes=" + start + "-" + end;
        HttpURLConnection conn = openWithFailover(entry, headers, rangeVal, session);
        int code = conn.getResponseCode();
        String ct = conn.getContentType();
        if (ct == null || ct.isEmpty()) ct = "video/mp4";

        if (code == 200) {
            long cl = conn.getContentLengthLong();
            return new ChunkResult(conn, conn.getInputStream(), cl, ct);
        }

        try {
            if (code != 206) {
                throw new IOException("Unexpected status " + code + " for range " + rangeVal);
            }
            long total = parseTotalLength(conn, code);
            int expected = (int) (end - start + 1L);
            if (total > 0 && end >= total) {
                expected = (int) Math.max(0L, total - start);
            }
            byte[] data = readExactOrEof(conn.getInputStream(), expected, session);
            return new ChunkResult(data, total, ct);
        } finally {
            session.unregister(conn);
            safeDisconnect(conn);
        }
    }

    private byte[] fetchRangeBytes(StreamEntry entry, Map<String, String> headers,
                                   long start, long end, Session session) throws IOException {
        final int expected = (int) (end - start + 1L);
        final String rangeVal = "bytes=" + start + "-" + end;
        IOException lastErr = null;
        List<String> urls = entry.urls;
        int urlCount = urls.size();

        for (int attempt = 0; attempt < MAX_RETRIES_PER_CHUNK; attempt++) {
            if (session.cancelled.get()) {
                throw new IOException("Session cancelled");
            }
            String url = urls.get(attempt % urlCount);
            HttpURLConnection conn = null;
            try {
                conn = openSingle(url, headers, rangeVal, session);
                int code = conn.getResponseCode();
                if (code == 206) {
                    byte[] data = readExactOrEof(conn.getInputStream(), expected, session);
                    if (data.length == expected) {
                        return data;
                    }
                    lastErr = new IOException("Short read " + data.length + "/" + expected);
                } else {
                    lastErr = new IOException("HTTP " + code + " for " + rangeVal);
                }
            } catch (IOException e) {
                lastErr = e;
            } finally {
                if (conn != null) {
                    session.unregister(conn);
                    safeDisconnect(conn);
                }
            }
        }
        throw lastErr != null ? lastErr : new IOException("Chunk fetch failed for " + rangeVal);
    }

    private HttpURLConnection openWithFailover(StreamEntry entry, Map<String, String> headers,
                                               String rangeHeader, Session session) throws IOException {
        IOException lastErr = null;
        for (String url : entry.urls) {
            if (session.cancelled.get()) {
                throw new IOException("Session cancelled");
            }
            HttpURLConnection conn = null;
            try {
                conn = openSingle(url, headers, rangeHeader, session);
                int code = conn.getResponseCode();
                if (code == 200 || code == 206) {
                    return conn;
                }
                lastErr = new IOException("Upstream HTTP " + code);
                session.unregister(conn);
                safeDisconnect(conn);
                conn = null;
            } catch (IOException e) {
                lastErr = e;
                if (conn != null) {
                    session.unregister(conn);
                    safeDisconnect(conn);
                }
            }
        }
        throw lastErr != null ? lastErr : new IOException("All upstream URLs failed");
    }

    private HttpURLConnection openSingle(String urlStr, Map<String, String> headers,
                                         String rangeHeader, Session session) throws IOException {
        String current = urlStr;
        for (int redirect = 0; redirect <= MAX_REDIRECTS; redirect++) {
            if (session.cancelled.get()) {
                throw new IOException("Session cancelled");
            }
            HttpURLConnection conn = (HttpURLConnection) new URL(current).openConnection();
            conn.setInstanceFollowRedirects(false);
            conn.setConnectTimeout(CONNECT_TIMEOUT_MS);
            conn.setReadTimeout(READ_TIMEOUT_MS);
            conn.setRequestMethod("GET");
            conn.setRequestProperty("Connection", "keep-alive");
            conn.setRequestProperty("Accept-Encoding", "identity");
            for (Map.Entry<String, String> h : headers.entrySet()) {
                conn.setRequestProperty(h.getKey(), h.getValue());
            }
            if (rangeHeader != null && !rangeHeader.isEmpty()) {
                conn.setRequestProperty("Range", rangeHeader);
            }
            session.register(conn);
            int code = conn.getResponseCode();
            if (code == 301 || code == 302 || code == 303 || code == 307 || code == 308) {
                String loc = conn.getHeaderField("Location");
                session.unregister(conn);
                safeDisconnect(conn);
                if (loc == null || loc.isEmpty()) {
                    throw new IOException("Redirect without Location header");
                }
                current = new URL(new URL(current), loc).toString();
                continue;
            }
            return conn;
        }
        throw new IOException("Too many redirects");
    }

    private static byte[] readExactOrEof(InputStream is, int expected, Session session) throws IOException {
        try {
            if (expected > 0 && expected <= 4 * 1024 * 1024) {
                byte[] buf = new byte[expected];
                int off = 0;
                while (off < expected && !session.cancelled.get()) {
                    int n = is.read(buf, off, expected - off);
                    if (n < 0) break;
                    off += n;
                }
                if (off == expected) {
                    return buf;
                }
                byte[] trimmed = new byte[off];
                System.arraycopy(buf, 0, trimmed, 0, off);
                return trimmed;
            }
            ByteArrayOutputStream baos = new ByteArrayOutputStream(Math.max(4096, expected));
            byte[] tmp = new byte[16384];
            int n;
            while (!session.cancelled.get() && (n = is.read(tmp)) != -1) {
                baos.write(tmp, 0, n);
            }
            return baos.toByteArray();
        } finally {
            try { is.close(); } catch (Throwable ignored) {}
        }
    }

    private static long parseTotalLength(HttpURLConnection conn, int code) {
        if (code == 206) {
            String cr = conn.getHeaderField("Content-Range");
            if (cr != null) {
                Matcher m = CONTENT_RANGE_PATTERN.matcher(cr);
                if (m.find() && !"*".equals(m.group(3))) {
                    try {
                        return Long.parseLong(m.group(3));
                    } catch (Throwable ignored) {}
                }
            }
        } else if (code == 200) {
            return conn.getContentLengthLong();
        }
        return -1L;
    }

    private static Map<String, String> buildUpstreamHeaders(Map<String, String> reqHeaders) {
        Map<String, String> out = new HashMap<String, String>();
        String ua = reqHeaders.get("user-agent");
        out.put("User-Agent", (ua != null && !ua.isEmpty()) ? ua : DEFAULT_UA);
        String ref = reqHeaders.get("referer");
        out.put("Referer", (ref != null && !ref.isEmpty()) ? ref : DEFAULT_REFERER);
        String cookie = reqHeaders.get("cookie");
        if (cookie != null && !cookie.isEmpty()) {
            out.put("Cookie", cookie);
        }
        return out;
    }

    private static String extractToken(String rawPath) {
        if (rawPath == null) return null;
        int q = rawPath.indexOf('?');
        String path = q >= 0 ? rawPath.substring(0, q) : rawPath;
        if (!path.startsWith("/mt/")) return null;
        int restStart = 4;
        int slash = path.indexOf('/', restStart);
        return slash > restStart ? path.substring(restStart, slash) : path.substring(restStart);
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
        return new String(baos.toByteArray(), StandardCharsets.US_ASCII);
    }

    private static void sendError(OutputStream out, int code, String msg) {
        try {
            String resp = "HTTP/1.1 " + code + " " + msg + "\r\nContent-Length: 0\r\nConnection: close\r\n\r\n";
            out.write(resp.getBytes(StandardCharsets.US_ASCII));
            out.flush();
        } catch (Throwable ignored) {}
    }

    private static void safeDisconnect(HttpURLConnection conn) {
        if (conn != null) {
            try {
                conn.disconnect();
            } catch (Throwable ignored) {}
        }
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
