import app.revanced.bilibili.ext.AiSponsorBlockHook;
import app.revanced.bilibili.ext.AiSubtitleHook;
import app.revanced.bilibili.ext.AutoChargeManager;
import com.sun.net.httpserver.HttpExchange;
import com.sun.net.httpserver.HttpHandler;
import com.sun.net.httpserver.HttpServer;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.InetSocketAddress;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.concurrent.Executors;
import java.util.concurrent.atomic.AtomicInteger;
import kofua.Dzs;
import org.json.JSONArray;
import org.json.JSONObject;

public class ExtFeaturesSelfTest {
    public static void main(String[] args) throws Exception {
        testAiParserEdgeCases();
        testAiParallelBatchAndFallback();
        testAutoChargeSafetyInvariants();
        testAiSponsorBlockPipeline();
        System.out.println("ALL EXT FEATURE TESTS PASSED (INCLUDING AI SPONSORBLOCK)!");
    }

    private static void testAiParserEdgeCases() {
        List<String> orig = Arrays.asList("Hello", "World", "How are you?");
        String r1 = "<think>Let me translate carefully...</think>\n```json\n{\"translations\":[{\"id\":0,\"text\":\"你好\"},{\"id\":1,\"text\":\"世界\"},{\"id\":2,\"text\":\"你好吗\"}]}\n```";
        List<String> p1 = AiSubtitleHook.parseTranslations(r1, orig);
        assertEq("parse <think>+fence", Arrays.asList("你好", "世界", "你好吗"), p1);

        String r2 = "Here is the translation: [\"嗨\", \"地球\", \"最近好吗\"]";
        List<String> p2 = AiSubtitleHook.parseTranslations(r2, orig);
        assertEq("parse bare array", Arrays.asList("嗨", "地球", "最近好吗"), p2);

        String r3 = "{\"translations\":[{\"id\":0,\"text\":\"你好\"},{\"id\":2,\"text\":\"你好吗\"}]}";
        List<String> p3 = AiSubtitleHook.parseTranslations(r3, orig);
        assertEq("parse partial id fallback", Arrays.asList("你好", "World", "你好吗"), p3);

        System.out.println("[PASS] AI JSON parser edge cases (think/fence/array/fallback)");
    }

    private static void testAiParallelBatchAndFallback() throws Exception {
        final AtomicInteger callCount = new AtomicInteger(0);
        HttpServer server = HttpServer.create(new InetSocketAddress("127.0.0.1", 0), 0);
        server.createContext("/v1/chat/completions", new HttpHandler() {
            @Override
            public void handle(HttpExchange ex) throws IOException {
                callCount.incrementAndGet();
                String reqBody = readAll(ex.getRequestBody());
                JSONObject req = new JSONObject(reqBody);
                if (req.has("response_format")) {
                    byte[] err = "{\"error\":\"response_format unsupported\"}".getBytes(StandardCharsets.UTF_8);
                    ex.sendResponseHeaders(400, err.length);
                    OutputStream os = ex.getResponseBody();
                    os.write(err);
                    os.close();
                    return;
                }
                JSONArray msgs = req.getJSONArray("messages");
                String userContent = msgs.getJSONObject(1).getString("content");
                int idx = userContent.indexOf("subtitles_json:\n");
                JSONObject subJson = new JSONObject(userContent.substring(idx + "subtitles_json:\n".length()));
                JSONArray items = subJson.getJSONArray("subtitles");
                JSONArray out = new JSONArray();
                for (int i = 0; i < items.length(); i++) {
                    JSONObject it = items.getJSONObject(i);
                    JSONObject tr = new JSONObject();
                    tr.put("id", it.getInt("id"));
                    tr.put("text", "译:" + it.getString("text"));
                    out.put(tr);
                }
                JSONObject contentObj = new JSONObject();
                contentObj.put("translations", out);
                JSONObject msg = new JSONObject();
                msg.put("role", "assistant");
                msg.put("content", "<think>ok</think>\n" + contentObj.toString());
                JSONObject choice = new JSONObject();
                choice.put("message", msg);
                JSONObject resp = new JSONObject();
                resp.put("choices", new JSONArray().put(choice));
                byte[] bytes = resp.toString().getBytes(StandardCharsets.UTF_8);
                ex.getResponseHeaders().add("Content-Type", "application/json");
                ex.sendResponseHeaders(200, bytes.length);
                OutputStream os = ex.getResponseBody();
                os.write(bytes);
                os.close();
            }
        });
        java.util.concurrent.ExecutorService srvExec = Executors.newFixedThreadPool(4);
        server.setExecutor(srvExec);
        server.start();
        try {
            String endpoint = "http://127.0.0.1:" + server.getAddress().getPort() + "/v1/chat/completions";
            List<String> lines = new ArrayList<String>();
            for (int i = 0; i < 120; i++) lines.add("Line " + i);
            List<String> translated = AiSubtitleHook.translateAllBatches(
                    endpoint, "test-key", "test-model", Dzs.jAJ, "", "Test Video", "", lines);
            assertEq("translated size", 120, translated.size());
            assertEq("first line", "译:Line 0", translated.get(0));
            assertEq("last line", "译:Line 119", translated.get(119));
            System.out.println("[PASS] AI parallel 3-batch translation (120 lines) + HTTP 400 fallback (calls=" + callCount.get() + ")");
        } finally {
            server.stop(0);
            srvExec.shutdownNow();
        }
    }

    private static void testAutoChargeSafetyInvariants() {
        assertEq("normal valid", true, AutoChargeManager.shouldExecuteCharge(true, 12345L, 1, 5.0, false));
        assertEq("coupon < 5 must NEVER charge", false, AutoChargeManager.shouldExecuteCharge(true, 12345L, 1, 4.9, false));
        assertEq("coupon == 0 must NEVER charge", false, AutoChargeManager.shouldExecuteCharge(true, 12345L, 1, 0.0, false));
        assertEq("non-VIP must NEVER charge", false, AutoChargeManager.shouldExecuteCharge(true, 12345L, 0, 5.0, false));
        assertEq("already done must NEVER double-charge", false, AutoChargeManager.shouldExecuteCharge(true, 12345L, 1, 5.0, true));
        assertEq("disabled must NEVER charge", false, AutoChargeManager.shouldExecuteCharge(false, 12345L, 1, 5.0, false));
        assertEq("missing uid must NEVER charge", false, AutoChargeManager.shouldExecuteCharge(true, 0L, 1, 5.0, false));
        System.out.println("[PASS] AutoChargeManager safety invariants verified");
    }

    private static void testAiSponsorBlockPipeline() throws Exception {
        // 1. BV/av URL parser
        assertEq("parse BV link", "bvid=BV1GJ411x7h7", AiSponsorBlockHook.buildViewQueryFromInput("https://www.bilibili.com/video/BV1GJ411x7h7/?spm=123"));
        assertEq("parse av", "aid=170001", AiSponsorBlockHook.buildViewQueryFromInput("av170001"));
        assertEq("parse invalid", null, AiSponsorBlockHook.buildViewQueryFromInput("hello world"));

        // 2. Subtitle track priority
        List<AiSponsorBlockHook.SubTrack> tracks = Arrays.asList(
                new AiSponsorBlockHook.SubTrack("en-US", "https://example.com/en.json"),
                new AiSponsorBlockHook.SubTrack("ai-zh", "https://example.com/ai-zh.json"),
                new AiSponsorBlockHook.SubTrack("zh-Hant", "https://example.com/zh-hant.json")
        );
        AiSponsorBlockHook.SubTrack best = AiSponsorBlockHook.pickBestSubtitleTrack(tracks);
        assertEq("prefer ai-zh over en/hant", "ai-zh", best.lan);

        // 3. Parser + anti-false-positive guards
        Set<String> allowed = new HashSet<String>(Arrays.asList("sponsor", "selfpromo", "interaction"));
        String aiResp = "<think>checking ad</think>\n```json\n{\"segments\":["
                + "{\"category\":\"sponsor\",\"start\":120.0,\"end\":165.0,\"confidence\":0.94,\"reason\":\"某品牌剃须刀恰饭口播\"},"
                + "{\"category\":\"sponsor\",\"start\":166.0,\"end\":185.0,\"confidence\":0.91,\"reason\":\"评论区置顶领券链接\"},"
                + "{\"category\":\"sponsor\",\"start\":200.0,\"end\":201.5,\"confidence\":0.95,\"reason\":\"too short\"},"
                + "{\"category\":\"sponsor\",\"start\":210.0,\"end\":250.0,\"confidence\":0.40,\"reason\":\"low confidence\"},"
                + "{\"category\":\"outro\",\"start\":500.0,\"end\":530.0,\"confidence\":0.99,\"reason\":\"disallowed category\"},"
                + "{\"category\":\"interaction\",\"start\":\"08:10\",\"end\":\"08:25\",\"confidence\":0.88,\"reason\":\"求一键三连\"}"
                + "]}\n```";
        List<AiSponsorBlockHook.DetectedSegment> segs = AiSponsorBlockHook.parseAndValidateSegments(aiResp, 600.0, allowed, 3.0);
        assertEq("validated + merged count", 2, segs.size());
        assertEq("merged sponsor start", 120.0, segs.get(0).startSec);
        assertEq("merged sponsor end", 185.0, segs.get(0).endSec);
        assertEq("mm:ss interaction start", 490.0, segs.get(1).startSec);
        assertEq("mm:ss interaction end", 505.0, segs.get(1).endSec);

        // 4. Hallucination ratio guard (>45% single segment rejected)
        String badResp = "{\"segments\":[{\"category\":\"sponsor\",\"start\":0,\"end\":500,\"confidence\":0.99,\"reason\":\"whole video\"}]}";
        List<AiSponsorBlockHook.DetectedSegment> badSegs = AiSponsorBlockHook.parseAndValidateSegments(badResp, 600.0, allowed, 3.0);
        assertEq("reject >45% hallucination", 0, badSegs.size());

        // 5. End-to-end mock AI HTTP test with transcript compaction + 400 fallback
        HttpServer server = HttpServer.create(new InetSocketAddress("127.0.0.1", 0), 0);
        server.createContext("/v1/chat/completions", new HttpHandler() {
            @Override
            public void handle(HttpExchange ex) throws IOException {
                String reqBody = readAll(ex.getRequestBody());
                JSONObject req = new JSONObject(reqBody);
                if (req.has("response_format")) {
                    byte[] err = "{\"error\":\"no rf\"}".getBytes(StandardCharsets.UTF_8);
                    ex.sendResponseHeaders(400, err.length);
                    ex.getResponseBody().write(err);
                    ex.getResponseBody().close();
                    return;
                }
                String payload = "{\"choices\":[{\"message\":{\"role\":\"assistant\",\"content\":"
                        + "\"{\\\"segments\\\":[{\\\"category\\\":\\\"sponsor\\\",\\\"start\\\":60.0,\\\"end\\\":115.0,\\\"confidence\\\":0.95,\\\"reason\\\":\\\"拼多多百亿补贴恰饭\\\"}]}\"}}]}";
                byte[] bytes = payload.getBytes(StandardCharsets.UTF_8);
                ex.getResponseHeaders().add("Content-Type", "application/json");
                ex.sendResponseHeaders(200, bytes.length);
                ex.getResponseBody().write(bytes);
                ex.getResponseBody().close();
            }
        });
        server.start();
        try {
            List<AiSponsorBlockHook.SubtitleLine> subLines = new ArrayList<AiSponsorBlockHook.SubtitleLine>();
            for (int i = 0; i < 60; i++) {
                double f = i * 5.0;
                String txt = (f >= 60.0 && f < 115.0)
                        ? "本期视频由拼多多百亿补贴赞助，点击评论区置顶链接领券立减"
                        : "今天我们继续评测这款手机的屏幕素质和续航表现第" + i + "部分";
                subLines.add(new AiSponsorBlockHook.SubtitleLine(f, f + 4.5, txt));
            }
            List<String> windows = AiSponsorBlockHook.buildTranscriptWindows(subLines, 10000, 45.0, 3);
            assertEq("compacted into 1 window", 1, windows.size());
            String endpoint = "http://127.0.0.1:" + server.getAddress().getPort() + "/v1/chat/completions";
            List<AiSponsorBlockHook.DetectedSegment> det = AiSponsorBlockHook.detectSegmentsFromSubtitles(
                    endpoint, "k", "m", "json_object", "某手机深度评测", 300.0, allowed, 3.0, subLines);
            assertEq("E2E AI SB detected 1 sponsor", 1, det.size());
            assertEq("E2E sponsor start", 60.0, det.get(0).startSec);
            assertEq("E2E sponsor end", 115.0, det.get(0).endSec);
        } finally {
            server.stop(0);
        }
        System.out.println("[PASS] AI SponsorBlock pipeline (compaction, parser, guards, E2E mock HTTP)");
    }

    private static String readAll(InputStream is) throws IOException {
        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        byte[] buf = new byte[4096];
        int n;
        while ((n = is.read(buf)) != -1) baos.write(buf, 0, n);
        return new String(baos.toByteArray(), StandardCharsets.UTF_8);
    }

    private static void assertEq(String name, Object expected, Object actual) {
        if ((expected == null && actual != null) || (expected != null && !expected.equals(actual))) {
            throw new AssertionError(name + " failed: expected " + expected + ", got " + actual);
        }
    }
}
