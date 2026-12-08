import app.revanced.bilibili.ext.MultiThreadStreamProxy;
import java.io.*;
import java.net.*;
import java.security.MessageDigest;
import java.util.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.AtomicInteger;

public class ProxySelfTest {
    public static void main(String[] args) throws Exception {
        final int TOTAL = 4 * 1024 * 1024 + 12345; // ~4.01 MB non-aligned size
        final byte[] payload = new byte[TOTAL];
        Random rnd = new Random(42L);
        rnd.nextBytes(payload);
        final String expectedSha = sha256(payload, 0, TOTAL);

        // Start a mock throttled upstream server (throttled to ~1 MB/s per TCP connection!)
        final AtomicInteger upstreamReqs = new AtomicInteger(0);
        final ServerSocket upstream = new ServerSocket(0, 64, InetAddress.getByName("127.0.0.1"));
        final int upPort = upstream.getLocalPort();
        final ExecutorService pool = Executors.newCachedThreadPool();

        Thread serverThread = new Thread(new Runnable() {
            @Override
            public void run() {
                while (!upstream.isClosed()) {
                    try {
                        final Socket s = upstream.accept();
                        pool.execute(new Runnable() {
                            @Override
                            public void run() {
                                try {
                                    handleUpstream(s, payload, upstreamReqs);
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
            String primary = "http://127.0.0.1:" + upPort + "/upgcxcode/video-1-30120.m4s?deadline=1799999999&os=cosbv";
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
            System.out.printf(Locale.US, "[PASS] Test 2: Full 4MB stream bit-identical in %d ms (%.2f MB/s vs 1.00 MB/s single-thread limit, upstreamReqs=%d)%n",
                    elapsedMs, mbps, upstreamReqs.get());
            if (mbps < 2.2) {
                throw new AssertionError("Expected multi-thread speedup > 2.2 MB/s, got " + mbps);
            }

            // Test 3: Mid-file seek bounded range
            int seekStart = 1_500_000;
            int seekEnd = 2_700_000;
            byte[] slice = fetch(rewritten, "bytes=" + seekStart + "-" + seekEnd, 206);
            if (slice.length != (seekEnd - seekStart + 1)
                    || !sha256(slice, 0, slice.length).equals(sha256(payload, seekStart, slice.length))) {
                throw new AssertionError("Seek slice mismatch!");
            }
            System.out.println("[PASS] Test 3: Mid-file seek range (1.2 MB) bit-identical");

            // Test 4: Failover when primary returns 403 -> backup succeeds
            String badPrimary = "http://127.0.0.1:" + upPort + "/fail403/video.m4s?deadline=123";
            String failoverUrl = proxy.registerAndRewrite(badPrimary, Collections.singletonList(primary));
            byte[] fo = fetch(failoverUrl, "bytes=0-600000", 206);
            if (fo.length != 600001 || !sha256(fo, 0, fo.length).equals(sha256(payload, 0, 600001))) {
                throw new AssertionError("Failover mismatch!");
            }
            System.out.println("[PASS] Test 4: Primary 403 -> backup CDN failover bit-identical");

            // Test 5: Abrupt disconnect during streaming (simulate rapid player seek)
            HttpURLConnection c = (HttpURLConnection) new URL(rewritten).openConnection();
            c.setRequestProperty("Range", "bytes=0-");
            InputStream is = c.getInputStream();
            byte[] tiny = new byte[4096];
            is.read(tiny);
            is.close();
            c.disconnect();
            Thread.sleep(200);
            System.out.println("[PASS] Test 5: Abrupt disconnect handled cleanly");
        } finally {
            proxy.shutdown();
            upstream.close();
            pool.shutdownNow();
        }
        System.out.println("ALL PROXY TESTS PASSED!");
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
        conn.disconnect();
        return baos.toByteArray();
    }

    private static void handleUpstream(Socket s, byte[] data, AtomicInteger counter) throws Exception {
        counter.incrementAndGet();
        BufferedReader br = new BufferedReader(new InputStreamReader(s.getInputStream(), "US-ASCII"));
        String req = br.readLine();
        if (req == null) return;
        String path = req.split(" ")[1];
        String range = null;
        String line;
        while ((line = br.readLine()) != null && !line.isEmpty()) {
            if (line.toLowerCase(Locale.ROOT).startsWith("range:")) {
                range = line.substring(6).trim();
            }
        }
        OutputStream out = s.getOutputStream();
        if (path.startsWith("/fail403")) {
            out.write("HTTP/1.1 403 Forbidden\r\nContent-Length: 0\r\nConnection: close\r\n\r\n".getBytes("US-ASCII"));
            out.flush();
            return;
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
        String hdr = (partial ? "HTTP/1.1 206 Partial Content\r\nContent-Range: bytes " + start + "-" + end + "/" + data.length + "\r\n" : "HTTP/1.1 200 OK\r\n")
                + "Content-Type: video/mp4\r\nContent-Length: " + len + "\r\nAccept-Ranges: bytes\r\nConnection: close\r\n\r\n";
        out.write(hdr.getBytes("US-ASCII"));

        // Throttle to ~1 MB/s (64 KB every 64 ms) per TCP connection!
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
    }

    private static String sha256(byte[] b, int off, int len) throws Exception {
        MessageDigest md = MessageDigest.getInstance("SHA-256");
        md.update(b, off, len);
        StringBuilder sb = new StringBuilder();
        for (byte x : md.digest()) sb.append(String.format("%02x", x & 0xff));
        return sb.toString();
    }
}
