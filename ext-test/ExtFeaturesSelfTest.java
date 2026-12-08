import app.revanced.bilibili.ext.AiSubtitleHook;
import app.revanced.bilibili.ext.AutoChargeManager;
import java.io.*;
import java.net.*;
import java.nio.charset.StandardCharsets;
import java.util.*;
import java.util.concurrent.atomic.AtomicInteger;
import kofua.kxob;
import org.json.*;

public class ExtFeaturesSelfTest {
    public static void main(String[] args) throws Exception {
        // 1. Test AI JSON parsing edge cases (normal, <think>, markdown fence, missing id)
        List<String> src = Arrays.asList("Hello", "World", "How are you?");
        List<String> r1 = AiSubtitleHook.parseTranslations(
                "<think>Let me translate carefully...</think>\n```json\n{\"translations\":[{\"id\":0,\"text\":\"你好\"},{\"id\":1,\"text\":\"世界\"},{\"id\":2,\"text\":\"你好吗\"}]}\n```",
                src);
        assertEq("parse <think>+fence", Arrays.asList("你好", "世界", "你好吗"), r1);

        List<String> r2 = AiSubtitleHook.parseTranslations("[\"你好\", \"世界\", \"你好吗\"]", src);
        assertEq("parse plain array", Arrays.asList("你好", "世界", "你好吗"), r2);

        List<String> r3 = AiSubtitleHook.parseTranslations(
                "{\"translations\":[{\"id\":0,\"text\":\"你好\"},{\"id\":2,\"text\":\"你好吗\"}]}",
                src);
        assertEq("parse partial id fallback", Arrays.asList("你好", "World", "你好吗"), r3);
        System.out.println("[PASS] AI JSON parser edge cases (think/fence/array/fallback)");

        // 2. Test AI parallel batching (120 lines -> 3 batches) + HTTP 400 json_object fallback!
        final AtomicInteger calls = new AtomicInteger(0);
        final ServerSocket mockAi = new ServerSocket(0, 16, InetAddress.getByName("127.0.0.1"));
        final int port = mockAi.getLocalPort();
        Thread t = new Thread(new Runnable() {
            @Override
            public void run() {
                while (!mockAi.isClosed()) {
                    try {
                        final Socket s = mockAi.accept();
                        new Thread(new Runnable() {
                            @Override
                            public void run() {
                                try { handleMockAi(s, calls); } catch (Throwable ignored) {}
                                finally { try { s.close(); } catch (Throwable ignored) {} }
                            }
                        }).start();
                    } catch (Throwable ignored) {}
                }
            }
        });
        t.setDaemon(true);
        t.start();

        try {
            List<String> big = new ArrayList<String>();
            for (int i = 0; i < 120; i++) big.add("Line " + i);
            List<String> translated = AiSubtitleHook.translateAllBatches(
                    "http://127.0.0.1:" + port + "/v1/chat/completions",
                    "sk-test-key", "test-model", kxob.JQF, "翻译为简中", "Test Video", "P1", big);
            if (translated.size() != 120) {
                throw new AssertionError("Expected 120 translated lines, got " + translated.size());
            }
            for (int i = 0; i < 120; i++) {
                if (!("译:" + "Line " + i).equals(translated.get(i))) {
                    throw new AssertionError("Mismatch at " + i + ": " + translated.get(i));
                }
            }
            System.out.println("[PASS] AI parallel 3-batch translation (120 lines) + HTTP 400 response_format fallback (calls=" + calls.get() + ")");
        } finally {
            mockAi.close();
        }

        // 3. Test AutoChargeManager safety invariants
        if (AutoChargeManager.shouldExecuteCharge(false, 12345L, 1, 5.0, false)) throw new AssertionError("Must not run when disabled");
        if (AutoChargeManager.shouldExecuteCharge(true, 0L, 1, 5.0, false)) throw new AssertionError("Must not run with uid=0");
        if (AutoChargeManager.shouldExecuteCharge(true, 12345L, 0, 5.0, false)) throw new AssertionError("Must not run if not active VIP");
        if (AutoChargeManager.shouldExecuteCharge(true, 12345L, 1, 4.9, false)) throw new AssertionError("Must NEVER run if coupon_balance < 5");
        if (AutoChargeManager.shouldExecuteCharge(true, 12345L, 1, 5.0, true)) throw new AssertionError("Must NEVER double-charge in same cycle");
        if (!AutoChargeManager.shouldExecuteCharge(true, 12345L, 1, 5.0, false)) throw new AssertionError("Should run when all guards satisfied");
        System.out.println("[PASS] AutoChargeManager safety invariants verified");
        System.out.println("ALL EXT FEATURE TESTS PASSED!");
    }

    private static void handleMockAi(Socket s, AtomicInteger calls) throws Exception {
        InputStream is = s.getInputStream();
        ByteArrayOutputStream hdrBuf = new ByteArrayOutputStream();
        int prev = 0, cur;
        int crlfCount = 0;
        while ((cur = is.read()) != -1) {
            hdrBuf.write(cur);
            if (cur == '\n' && prev == '\r') {
                crlfCount++;
                if (crlfCount == 2) break;
            } else if (cur != '\r') {
                crlfCount = 0;
            }
            prev = cur;
        }
        String hdrStr = new String(hdrBuf.toByteArray(), StandardCharsets.US_ASCII);
        int contentLen = 0;
        for (String line : hdrStr.split("\r\n")) {
            if (line.toLowerCase(Locale.ROOT).startsWith("content-length:")) {
                contentLen = Integer.parseInt(line.substring(15).trim());
            }
        }
        byte[] bodyBytes = new byte[contentLen];
        int off = 0;
        while (off < contentLen) {
            int n = is.read(bodyBytes, off, contentLen - off);
            if (n < 0) break;
            off += n;
        }
        String reqBody = new String(bodyBytes, StandardCharsets.UTF_8);
        int callNo = calls.incrementAndGet();
        OutputStream out = s.getOutputStream();

        // Simulate strict server rejecting response_format with HTTP 400 on first attempt!
        if (reqBody.contains("\"response_format\"")) {
            String err = "{\"error\":\"response_format not supported\"}";
            String resp = "HTTP/1.1 400 Bad Request\r\nContent-Type: application/json\r\nContent-Length: "
                    + err.getBytes(StandardCharsets.UTF_8).length + "\r\nConnection: close\r\n\r\n" + err;
            out.write(resp.getBytes(StandardCharsets.UTF_8));
            out.flush();
            return;
        }

        JSONObject req = new JSONObject(reqBody);
        String userContent = req.getJSONArray("messages").getJSONObject(1).getString("content");
        int idx = userContent.indexOf("subtitles_json:\n");
        JSONObject subObj = new JSONObject(userContent.substring(idx + "subtitles_json:\n".length()));
        JSONArray subs = subObj.getJSONArray("subtitles");
        JSONArray tr = new JSONArray();
        for (int i = 0; i < subs.length(); i++) {
            JSONObject it = subs.getJSONObject(i);
            JSONObject o = new JSONObject();
            o.put("id", it.getInt("id"));
            o.put("text", "译:" + it.getString("text"));
            tr.put(o);
        }
        JSONObject inner = new JSONObject();
        inner.put("translations", tr);
        JSONObject msg = new JSONObject();
        msg.put("content", "<think>ok</think>\n" + inner.toString());
        JSONObject choice = new JSONObject();
        choice.put("message", msg);
        JSONArray choices = new JSONArray();
        choices.put(choice);
        JSONObject respObj = new JSONObject();
        respObj.put("choices", choices);
        byte[] respBytes = respObj.toString().getBytes(StandardCharsets.UTF_8);
        String hdr = "HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nContent-Length: "
                + respBytes.length + "\r\nConnection: close\r\n\r\n";
        out.write(hdr.getBytes(StandardCharsets.US_ASCII));
        out.write(respBytes);
        out.flush();
    }

    private static void assertEq(String label, List<String> exp, List<String> act) {
        if (!exp.equals(act)) {
            throw new AssertionError(label + " failed: expected " + exp + ", got " + act);
        }
    }
}
