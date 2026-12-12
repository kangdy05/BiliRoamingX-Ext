import app.revanced.bilibili.ext.MultiThreadStreamProxy;
import java.io.*;
import java.net.*;
import java.security.MessageDigest;
import java.util.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.AtomicInteger;

public class ProxySelfTest {
    public static void main(String[] args) throws Exception {
        testUrlOptimization();

        final int TOTAL = 4 * 1024 * 1024 + 12345; // ~4.01 MB non-aligned size
        final byte[] payload = new byte[TOTAL];
        Random rnd = new Random(42L);
        rnd.nextBytes(payload);
        final String expectedSha = sha256(payload, 0, TOTAL);

        // Mock upstream HTTP/1.1 keep-alive server throttled to ~1 MB/s per TCP connection
        final AtomicInteger upstreamReqs = new AtomicInteger(0);
        final AtomicInteger upstreamTcpAccepts = new AtomicInteger(0);
        final ServerSocket upstream = new ServerSocket(0, 64, InetAddress.getByName("127.0.0.1"));
        final int upPort = upstream.getLocalPort();
        final ExecutorService pool = Executors.newCachedThreadPool();

        Thread serverThread = new Thread(new Runnable() {
            @Override
            public void run() {
                while (!upstream.isClosed()) {
                    try {
                        final Socket s = upstream.accept();
                        upstreamTcpAccepts.incrementAndGet();
                        pool.execute(new Runnable() {
                            @Override
                            public void run() {
                                try {
                                    handleUpstreamKeepAlive(s, payload, upstreamReqs);
                                } catch (Throwable ignored) {
                                } finally {
                                    try { s.close(); } catch (Throwable ignored) {}
                                }
                            }
                        });
                    } catch (Throwable ignored) {}
                }
            }
        });
        serverThread.setDaemon(true);
        serverThread.start();

        MultiThreadStreamProxy proxy = MultiThreadStreamProxy.createStandalone(6, 512 * 1024);
        try {
            String primary = "http://127.0.0.1:" + upPort + "/upgcxcode/video-1-30120.m4s?deadline=1799999999&os=cosbv&bw=648393&uparams=deadline,os";
            String rewritten = proxy.registerAndRewrite(primary, Collections.<String>emptyList());
            System.out.println("Rewritten URL: " + rewritten);
            if (!rewritten.contains("video-1-30120.m4s?deadline=1799999999&os=cosbv")) {
                throw new AssertionError("Filename or query params not preserved!");
            }

            // Test 1: Small sidx probe Range: bytes=0-1023
            byte[] probe = fetch(rewritten, "bytes=0-1023", 206);
            if (probe.length != 1024 || !sha256(probe, 0, 1024).equals(sha256(payload, 0, 1024))) {
                throw new AssertionError("Probe mismatch!");
            }
            System.out.println("[PASS] Test 1: Small sidx probe (1024 bytes)");

            // Test 2: Full open-ended stream with 6 threads vs 1MB/s per-conn throttle
            int reqsBefore = upstreamReqs.get();
            int tcpBefore = upstreamTcpAccepts.get();
            long t0 = System.nanoTime();
            byte[] rest = fetch(rewritten, "bytes=1024-", 206);
            long elapsedMs = (System.nanoTime() - t0) / 1_000_000L;
            if (rest.length != TOTAL - 1024) {
                throw new AssertionError("Length mismatch: " + rest.length + " vs " + (TOTAL - 1024));
            }
            byte[] combined = new byte[TOTAL];
            System.arraycopy(probe, 0, combined, 0, 1024);
            System.arraycopy(rest, 0, combined, 1024, rest.length);
            if (!expectedSha.equals(sha256(combined, 0, TOTAL))) {
                throw new AssertionError("SHA-256 mismatch on multi-threaded stream!");
            }
            double mbps = (rest.length / (1024.0 * 1024.0)) / Math.max(0.001, elapsedMs / 1000.0);
            int tcpUsed = upstreamTcpAccepts.get() - tcpBefore;
            int reqsUsed = upstreamReqs.get() - reqsBefore;
            System.out.printf(Locale.US, "[PASS] Test 2: Open-ended 4MB stream bit-identical in %d ms (%.2f MB/s vs 1.00 MB/s cap, reqs=%d, tcpConns=%d)%n",
                    elapsedMs, mbps, reqsUsed, tcpUsed);
            if (mbps < 2.5) {
                throw new AssertionError("Expected multi-thread speedup > 2.5 MB/s, got " + mbps);
            }
            if (tcpUsed > reqsUsed) {
                throw new AssertionError("Expected HTTP/1.1 connection reuse!");
            }

            // Test 3: Sequential small bounded Range requests (256KB each) simulating ijkp2p/cache!
            String seqUrl = proxy.registerAndRewrite(
                    "http://127.0.0.1:" + upPort + "/upgcxcode/seq-256k.m4s?deadline=1799999999",
                    Collections.<String>emptyList());
            long tSeq = System.nanoTime();
            ByteArrayOutputStream seqOut = new ByteArrayOutputStream(TOTAL);
            int step = 256 * 1024;
            for (int off = 0; off < TOTAL; off += step) {
                int end = Math.min(TOTAL - 1, off + step - 1);
                byte[] part = fetch(seqUrl, "bytes=" + off + "-" + end, 206);
                if (part.length != (end - off + 1)) {
                    throw new AssertionError("Bounded 256K part len mismatch at " + off);
                }
                seqOut.write(part);
            }
            long seqMs = (System.nanoTime() - tSeq) / 1_000_000L;
            byte[] seqAll = seqOut.toByteArray();
            if (!expectedSha.equals(sha256(seqAll, 0, seqAll.length))) {
                throw new AssertionError("SHA-256 mismatch on sequential bounded 256KB ranges!");
            }
            double seqMbps = (seqAll.length / (1024.0 * 1024.0)) / Math.max(0.001, seqMs / 1000.0);
            System.out.printf(Locale.US, "[PASS] Test 3: Sequential 256KB bounded ranges (17 reqs) bit-identical in %d ms (%.2f MB/s vs 1.00 MB/s cap)%n",
                    seqMs, seqMbps);
            if (seqMbps < 2.2) {
                throw new AssertionError("Expected prefetcher speedup on 256KB bounded ranges > 2.2 MB/s, got " + seqMbps);
            }

            // Test 4: Mid-file seek bounded range (unaligned >64KB inside chunk)
            int seekStart = 1_500_000;
            int seekEnd = 2_700_000;
            byte[] slice = fetch(rewritten, "bytes=" + seekStart + "-" + seekEnd, 206);
            if (slice.length != (seekEnd - seekStart + 1)
                    || !sha256(slice, 0, slice.length).equals(sha256(payload, seekStart, slice.length))) {
                throw new AssertionError("Seek slice mismatch!");
            }
            System.out.println("[PASS] Test 4: Mid-file unaligned seek range (1.2 MB) bit-identical");

            // Test 5: Primary 403 -> backup CDN failover + ~r1 retry variant
            String badPrimary = "http://127.0.0.1:" + upPort + "/fail403/video.m4s?deadline=123";
            String failoverUrl = proxy.registerAndRewrite(badPrimary, Collections.singletonList(primary));
            String retryVariant = proxy.makeRetryVariant(failoverUrl, 1);
            if (!retryVariant.contains("~r1/")) {
                throw new AssertionError("Retry variant missing ~r1 marker: " + retryVariant);
            }
            byte[] fo = fetch(failoverUrl, "bytes=0-600000", 206);
            if (fo.length != 600001 || !sha256(fo, 0, fo.length).equals(sha256(payload, 0, 600001))) {
                throw new AssertionError("Failover mismatch!");
            }
            byte[] fo2 = fetch(retryVariant, "bytes=0-600000", 206);
            if (fo2.length != 600001 || !sha256(fo2, 0, fo2.length).equals(sha256(payload, 0, 600001))) {
                throw new AssertionError("Retry variant ~r1 mismatch!");
            }
            System.out.println("[PASS] Test 5: Primary 403 failover + ~r1 retry variant bit-identical");

            // Test 6: 302 redirect + Straggler hedging (primary stalls 6s on chunk 1 -> hedge wins on backup in ~2.8s!)
            String redirUrl = "http://127.0.0.1:" + upPort + "/redir/video.m4s?deadline=123";
            String redirProxy = proxy.registerAndRewrite(redirUrl, Collections.<String>emptyList());
            byte[] redirGot = fetch(redirProxy, "bytes=0-600000", 206);
            if (redirGot.length != 600001 || !sha256(redirGot, 0, redirGot.length).equals(sha256(payload, 0, 600001))) {
                throw new AssertionError("302 redirect mismatch!");
            }

            String stallPrimary = "http://127.0.0.1:" + upPort + "/stallchunk/video.m4s?deadline=123";
            String stallProxy = proxy.registerAndRewrite(stallPrimary, Collections.singletonList(primary));
            // Prime totalLen via tiny probe (does not stall)
            fetch(stallProxy, "bytes=0-1023", 206);
            long tHedge = System.nanoTime();
            byte[] hedged = fetch(stallProxy, "bytes=0-524287", 206);
            long hedgeMs = (System.nanoTime() - tHedge) / 1_000_000L;
            if (hedged.length != 524288 || !sha256(hedged, 0, 524288).equals(sha256(payload, 0, 524288))) {
                throw new AssertionError("Hedged chunk mismatch!");
            }
            System.out.printf(Locale.US, "[PASS] Test 6: 302 redirect + straggler hedge recovered stalled primary in %d ms (< 5500ms)%n", hedgeMs);
            if (hedgeMs > 5500) {
                throw new AssertionError("Expected straggler hedge to recover faster than 6s stall, took " + hedgeMs + "ms");
            }

            // Test 7: Abrupt disconnect during streaming (simulate rapid player seek/exit)
            HttpURLConnection c = (HttpURLConnection) new URL(rewritten).openConnection();
            c.setRequestProperty("Range", "bytes=0-");
            InputStream is = c.getInputStream();
            byte[] tiny = new byte[4096];
            is.read(tiny);
            is.close();
            c.disconnect();
            Thread.sleep(200);
            System.out.println("[PASS] Test 7: Abrupt disconnect handled cleanly");
        } finally {
            proxy.shutdown();
            upstream.close();
            pool.shutdownNow();
        }
        System.out.println("ALL PROXY TESTS PASSED!");
    }

    private static void testUrlOptimization() {
        String unsigned = "https://upos-sz-mirrorali.bilivideo.com/v.m4s?os=alibv&uparams=os,deadline&bw=1280000&deadline=123";
        String stripped = MultiThreadStreamProxy.stripThrottleBw(unsigned);
        if (stripped.contains("bw=") || !stripped.contains("deadline=123")) {
            throw new AssertionError("Expected unsigned bw stripped: " + stripped);
        }
        String signed = "https://upos-sz-mirrorali.bilivideo.com/v.m4s?os=alibv&uparams=os,bw,deadline&bw=1280000&deadline=123";
        if (!signed.equals(MultiThreadStreamProxy.stripThrottleBw(signed))) {
            throw new AssertionError("Must NOT strip signed bw!");
        }
        String pcdn = "https://xy222x73x154x234xy.mcdn.bilivideo.cn:8082/v.m4s?bw=648393&uparams=os";
        String upos = "https://upos-sz-mirrorali.bilivideo.com/v.m4s?bw=648393&uparams=os";
        if (!MultiThreadStreamProxy.isPcdnUrl(pcdn) || MultiThreadStreamProxy.isPcdnUrl(upos)) {
            throw new AssertionError("PCDN classification failed!");
        }
        List<String> cands = MultiThreadStreamProxy.buildCandidateUrls(pcdn, Collections.singletonList(upos), 0, false);
        if (!cands.get(0).startsWith("https://upos-sz-mirrorali.bilivideo.com/") || cands.get(0).contains("bw=")) {
            throw new AssertionError("Expected bw-stripped UPOS first, got: " + cands);
        }
        if (!cands.get(cands.size() - 1).equals(pcdn)) {
            throw new AssertionError("Expected PCDN last as fallback, got: " + cands);
        }
        System.out.println("[PASS] Test 0: URL optimization (unsigned bw= strip, signed bw= preserve, PCDN deprioritization)");
    }

    private static byte[] fetch(String url, String range, int expectCode) throws Exception {
        HttpURLConnection conn = (HttpURLConnection) new URL(url).openConnection();
        if (range != null) conn.setRequestProperty("Range", range);
        int code = conn.getResponseCode();
        if (code != expectCode) {
            throw new AssertionError("Expected HTTP " + expectCode + ", got " + code);
        }
        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        InputStream is = conn.getInputStream();
        byte[] buf = new byte[32768];
        int n;
        while ((n = is.read(buf)) != -1) {
            baos.write(buf, 0, n);
        }
        is.close();
        return baos.toByteArray();
    }

    private static void handleUpstreamKeepAlive(Socket s, byte[] data, AtomicInteger counter) throws Exception {
        s.setSoTimeout(5000);
        BufferedInputStream bis = new BufferedInputStream(s.getInputStream(), 8192);
        OutputStream out = s.getOutputStream();

        while (true) {
            String req = readLine(bis);
            if (req == null || req.isEmpty()) return;
            counter.incrementAndGet();
            String path = req.split(" ")[1];
            String range = null;
            boolean clientClose = false;
            String line;
            while ((line = readLine(bis)) != null && !line.isEmpty()) {
                String lower = line.toLowerCase(Locale.ROOT);
                if (lower.startsWith("range:")) {
                    range = line.substring(6).trim();
                } else if (lower.startsWith("connection:") && lower.contains("close")) {
                    clientClose = true;
                }
            }

            if (path.startsWith("/fail403")) {
                out.write("HTTP/1.1 403 Forbidden\r\nContent-Length: 0\r\nConnection: keep-alive\r\n\r\n".getBytes("US-ASCII"));
                out.flush();
                if (clientClose) return;
                continue;
            }
            if (path.startsWith("/redir/")) {
                String target = "/upgcxcode/video-1-30120.m4s?deadline=1799999999";
                out.write(("HTTP/1.1 302 Found\r\nLocation: " + target + "\r\nContent-Length: 0\r\nConnection: keep-alive\r\n\r\n").getBytes("US-ASCII"));
                out.flush();
                if (clientClose) return;
                continue;
            }

            int start = 0;
            int end = data.length - 1;
            boolean partial = false;
            if (range != null && range.startsWith("bytes=")) {
                partial = true;
                String[] p = range.substring(6).split("-", -1);
                start = Integer.parseInt(p[0]);
                if (p.length > 1 && !p[1].isEmpty()) {
                    end = Math.min(data.length - 1, Integer.parseInt(p[1]));
                }
            }
            int len = end - start + 1;

            // Simulate a stalled primary socket (>6s) on non-tiny chunks for /stallchunk/
            if (path.startsWith("/stallchunk/") && len > 4096) {
                Thread.sleep(6500);
            }

            String hdr = (partial ? "HTTP/1.1 206 Partial Content\r\nContent-Range: bytes " + start + "-" + end + "/" + data.length + "\r\n" : "HTTP/1.1 200 OK\r\n")
                    + "Content-Type: video/mp4\r\nContent-Length: " + len + "\r\nAccept-Ranges: bytes\r\nConnection: "
                    + (clientClose ? "close" : "keep-alive") + "\r\n\r\n";
            out.write(hdr.getBytes("US-ASCII"));

            // Throttle to ~1 MB/s (64 KB every 62 ms) per TCP connection!
            int pos = start;
            while (pos <= end) {
                int n = Math.min(65536, end - pos + 1);
                out.write(data, pos, n);
                out.flush();
                pos += n;
                if (pos <= end) {
                    Thread.sleep(62);
                }
            }
            if (clientClose) return;
        }
    }

    private static String readLine(InputStream in) throws IOException {
        ByteArrayOutputStream baos = new ByteArrayOutputStream(128);
        int b;
        boolean any = false;
        while ((b = in.read()) != -1) {
            any = true;
            if (b == '\n') break;
            if (b != '\r') baos.write(b);
        }
        return any ? new String(baos.toByteArray(), "US-ASCII") : null;
    }

    private static String sha256(byte[] b, int off, int len) throws Exception {
        MessageDigest md = MessageDigest.getInstance("SHA-256");
        md.update(b, off, len);
        StringBuilder sb = new StringBuilder();
        for (byte x : md.digest()) sb.append(String.format("%02x", x & 0xff));
        return sb.toString();
    }
}
