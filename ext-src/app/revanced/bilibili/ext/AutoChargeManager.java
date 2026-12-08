package app.revanced.bilibili.ext;

import android.content.SharedPreferences;
import app.revanced.bilibili.utils.Utils;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import java.util.concurrent.atomic.AtomicBoolean;
import kofua.saX;
import org.json.JSONArray;
import org.json.JSONObject;

/**
 * Automatically checks for Big VIP monthly 5 B-coin coupon arrival and charges
 * 5 B-coins to a user-specified creator UID (strictly using coupon_balance >= 5
 * so real paid B-coins are NEVER spent).
 */
public final class AutoChargeManager {
    private static final String UA = "Mozilla/5.0 (Linux; Android 14; Mobile) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Mobile Safari/537.36";
    private static final String URL_PRIVILEGE_MY = "https://api.bilibili.com/x/vip/privilege/my";
    private static final String URL_PRIVILEGE_RECEIVE = "https://api.bilibili.com/x/vip/privilege/receive";
    private static final String URL_NAV = "https://api.bilibili.com/x/web-interface/nav";
    private static final String URL_ELEC_QUICK = "https://api.bilibili.com/x/ugcpay/web/v2/trade/elec/pay/quick";
    private static final String URL_USER_CARD = "https://api.bilibili.com/x/web-interface/card?mid=";

    private static final int TIMEOUT_MS = 12000;
    private static final AtomicBoolean sRunning = new AtomicBoolean(false);

    public interface StatusCallback {
        void onResult(String message);
    }

    private AutoChargeManager() {}

    /**
     * Called from VIO.onCreate() on main process startup.
     * Schedules a delayed background check (6s after launch, after CouponAutoReceiver).
     */
    public static void scheduleOnAppStart() {
        try {
            if (!Utils.AhW()) return;
            Utils.iHvb(6000L, new Runnable() {
                @Override
                public void run() {
                    try {
                        if (!ExtPrefs.isAutoChargeEnabled()) return;
                        if (ExtPrefs.getAutoChargeUid() <= 0L) return;
                        triggerCheckAsync(false, null);
                    } catch (Throwable t) {
                        ExtPrefs.logE("scheduleOnAppStart run error", t);
                    }
                }
            });
        } catch (Throwable t) {
            ExtPrefs.logE("scheduleOnAppStart error", t);
        }
    }

    public static void triggerCheckAsync(final boolean manual, final StatusCallback callback) {
        if (!sRunning.compareAndSet(false, true)) {
            if (manual) {
                notifyResult("正在检测中，请稍候...", true, callback);
            }
            return;
        }
        Utils.JQF(new Runnable() {
            @Override
            public void run() {
                try {
                    String msg = checkAndChargeInternal(manual);
                    notifyResult(msg, manual, callback);
                } catch (Throwable t) {
                    ExtPrefs.logE("AutoCharge check error", t);
                    String err = "自动充电检测异常：" + t.getMessage();
                    saveLog(err);
                    notifyResult(err, manual, callback);
                } finally {
                    sRunning.set(false);
                }
            }
        });
    }

    public static void fetchUserNameAsync(final long uid, final StatusCallback callback) {
        Utils.JQF(new Runnable() {
            @Override
            public void run() {
                String name = "";
                try {
                    String resp = httpGet(URL_USER_CARD + uid, null, "https://space.bilibili.com/" + uid);
                    JSONObject root = new JSONObject(resp);
                    if (root.optInt("code", -1) == 0) {
                        JSONObject data = root.optJSONObject("data");
                        if (data != null) {
                            JSONObject card = data.optJSONObject("card");
                            if (card != null) {
                                name = card.optString("name", "");
                            }
                        }
                    }
                } catch (Throwable ignored) {}
                final String finalName = name;
                if (callback != null) {
                    Utils.XrF(new Runnable() {
                        @Override
                        public void run() {
                            callback.onResult(finalName);
                        }
                    });
                }
            }
        });
    }

    private static String checkAndChargeInternal(boolean manual) throws Exception {
        if (!manual && !ExtPrefs.isAutoChargeEnabled()) {
            return "自动充电未启用";
        }
        long targetUid = ExtPrefs.getAutoChargeUid();
        if (targetUid <= 0L) {
            return "未设置目标充电用户 UID";
        }

        long myUid = saX.bBjb();
        String sessdata = saX.zIf();
        String csrf = saX.BTn();
        if (myUid <= 0L || sessdata == null || sessdata.isEmpty() || csrf == null || csrf.isEmpty()) {
            return "未登录或无法读取 Cookie (SESSDATA/bili_jct)";
        }

        String cookie = "SESSDATA=" + sessdata + "; bili_jct=" + csrf + "; DedeUserID=" + myUid;

        // Step 1: Query VIP privileges (type == 1 is monthly 5 B-coin coupon)
        String cycleKey = buildDefaultMonthKey(myUid);
        int bcoinState = -1;
        boolean justClaimed = false;
        try {
            String privResp = httpGet(URL_PRIVILEGE_MY, cookie, "https://account.bilibili.com/account/big/myPackage");
            JSONObject privRoot = new JSONObject(privResp);
            if (privRoot.optInt("code", -1) == 0) {
                JSONObject data = privRoot.optJSONObject("data");
                if (data != null) {
                    JSONArray list = data.optJSONArray("list");
                    if (list != null) {
                        for (int i = 0; i < list.length(); i++) {
                            JSONObject item = list.optJSONObject(i);
                            if (item != null && item.optInt("type", -1) == 1) {
                                bcoinState = item.optInt("state", -1);
                                long periodEnd = item.optLong("period_end_unix", 0L);
                                if (periodEnd <= 0L) {
                                    periodEnd = item.optLong("expire_time", 0L);
                                }
                                if (periodEnd > 0L) {
                                    cycleKey = myUid + "_p" + periodEnd;
                                }
                                break;
                            }
                        }
                    }
                }
            }
        } catch (Throwable t) {
            ExtPrefs.logE("privilege/my query failed", t);
        }

        String donePrefKey = "ext_auto_charge_done_" + cycleKey;
        SharedPreferences prefs = ExtPrefs.prefs();
        if (!manual && prefs != null && prefs.getBoolean(donePrefKey, false)) {
            return "本周期已自动充电，跳过重复执行";
        }

        // Step 2: If monthly 5 B-coin coupon is ready to claim (state == 0), claim it first!
        if (bcoinState == 0) {
            try {
                String form = "type=1&csrf=" + URLEncoder.encode(csrf, "UTF-8");
                String recResp = httpPostForm(URL_PRIVILEGE_RECEIVE, form, cookie, "https://account.bilibili.com/account/big/myPackage");
                JSONObject recRoot = new JSONObject(recResp);
                int recCode = recRoot.optInt("code", -1);
                ExtPrefs.logI("AutoCharge privilege/receive type=1 code=" + recCode + " msg=" + recRoot.optString("message"));
                if (recCode == 0) {
                    justClaimed = true;
                    try { Thread.sleep(1500L); } catch (InterruptedException ignored) {}
                }
            } catch (Throwable t) {
                ExtPrefs.logE("privilege/receive failed", t);
            }
        }

        // Step 3: Check nav API for active VIP and exact coupon_balance (STRICT GUARD: only spend coupon_balance!)
        String navResp = httpGet(URL_NAV, cookie, "https://www.bilibili.com/");
        JSONObject navRoot = new JSONObject(navResp);
        if (navRoot.optInt("code", -1) != 0) {
            String msg = "账号信息查询失败 (code=" + navRoot.optInt("code", -1) + ")";
            saveLog(msg);
            return msg;
        }
        JSONObject navData = navRoot.optJSONObject("data");
        if (navData == null || !navData.optBoolean("isLogin", false)) {
            String msg = "登录态失效，跳过自动充电";
            saveLog(msg);
            return msg;
        }

        int vipStatus = navData.optInt("vipStatus", 0);
        int vipType = navData.optInt("vipType", 0);
        JSONObject wallet = navData.optJSONObject("wallet");
        double couponBalance = wallet != null ? wallet.optDouble("coupon_balance", 0.0) : 0.0;

        if (vipStatus != 1) {
            String msg = "当前非有效大会员 (vipType=" + vipType + ", vipStatus=" + vipStatus + ")";
            if (manual) saveLog(msg);
            return msg;
        }
        if (couponBalance < 5.0) {
            String msg = String.format(Locale.US, "当前每月B币券余额 %.1f (< 5)，未触发充电（不会消耗普通B币）", couponBalance);
            if (manual || justClaimed) saveLog(msg);
            return msg;
        }

        // Double check cycle idempotency (even on manual trigger, if already charged AND coupon < 5 it stopped above;
        // if coupon >= 5 user explicitly tapped manual check or new cycle arrived -> safe to proceed!)
        if (!manual && prefs != null && prefs.getBoolean(donePrefKey, false)) {
            return "本周期已自动充电，跳过重复执行";
        }

        // Step 4: Execute 5 B-coin charge using B-coin coupon priority
        String form = "bp_num=5"
                + "&is_bp_remains_prior=true"
                + "&up_mid=" + targetUid
                + "&otype=up"
                + "&oid=" + targetUid
                + "&csrf=" + URLEncoder.encode(csrf, "UTF-8");
        String chargeResp = httpPostForm(URL_ELEC_QUICK, form, cookie, "https://space.bilibili.com/" + targetUid);
        JSONObject chargeRoot = new JSONObject(chargeResp);
        int code = chargeRoot.optInt("code", -1);
        JSONObject chargeData = chargeRoot.optJSONObject("data");
        int status = chargeData != null ? chargeData.optInt("status", -1) : -1;

        String targetLabel = formatTargetLabel(targetUid);
        if (code == 0 && status == 4) {
            if (prefs != null) {
                prefs.edit().putBoolean(donePrefKey, true).apply();
            }
            String orderNo = chargeData != null ? chargeData.optString("order_no", "") : "";
            String okMsg = "成功使用5B币券为 " + targetLabel + " 充电！" + (orderNo.isEmpty() ? "" : (" 单号:" + orderNo));
            saveLog(okMsg);
            ExtPrefs.logI("AutoCharge SUCCESS: " + okMsg);
            ExtPrefs.toastLong(okMsg);
            return okMsg;
        } else {
            String apiMsg = chargeData != null && !chargeData.optString("msg", "").isEmpty()
                    ? chargeData.optString("msg")
                    : chargeRoot.optString("message", "未知错误");
            String failMsg = "为 " + targetLabel + " 充电失败 (code=" + code + ", status=" + status + "): " + apiMsg;
            saveLog(failMsg);
            ExtPrefs.logI("AutoCharge FAILED: " + failMsg);
            return failMsg;
        }
    }

    /** Pure logic validation helper for unit testing safety invariants. */
    public static boolean shouldExecuteCharge(boolean enabled, long targetUid, int vipStatus, double couponBalance, boolean alreadyDoneThisCycle) {
        return enabled && targetUid > 0L && vipStatus == 1 && couponBalance >= 5.0 && !alreadyDoneThisCycle;
    }

    private static String formatTargetLabel(long uid) {
        String uname = ExtPrefs.getAutoChargeUname();
        if (uname != null && !uname.isEmpty()) {
            return uname + " (UID:" + uid + ")";
        }
        return "UID:" + uid;
    }

    private static String buildDefaultMonthKey(long myUid) {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM", Locale.US);
        return myUid + "_m" + sdf.format(new Date());
    }

    private static void saveLog(String msg) {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm", Locale.US);
        ExtPrefs.putString(ExtPrefs.KEY_AUTO_CHARGE_LAST_LOG, "[" + sdf.format(new Date()) + "] " + msg);
    }

    private static void notifyResult(final String msg, boolean showToast, final StatusCallback cb) {
        if (showToast && msg != null && !msg.isEmpty()) {
            ExtPrefs.toastLong(msg);
        }
        if (cb != null) {
            Utils.XrF(new Runnable() {
                @Override
                public void run() {
                    cb.onResult(msg);
                }
            });
        }
    }

    private static String httpGet(String urlStr, String cookie, String referer) throws IOException {
        HttpURLConnection conn = (HttpURLConnection) new URL(urlStr).openConnection();
        try {
            conn.setRequestMethod("GET");
            conn.setConnectTimeout(TIMEOUT_MS);
            conn.setReadTimeout(TIMEOUT_MS);
            conn.setRequestProperty("User-Agent", UA);
            if (referer != null) conn.setRequestProperty("Referer", referer);
            if (cookie != null) conn.setRequestProperty("Cookie", cookie);
            int code = conn.getResponseCode();
            InputStream is = (code >= 400) ? conn.getErrorStream() : conn.getInputStream();
            return readAll(is);
        } finally {
            conn.disconnect();
        }
    }

    private static String httpPostForm(String urlStr, String formBody, String cookie, String referer) throws IOException {
        HttpURLConnection conn = (HttpURLConnection) new URL(urlStr).openConnection();
        try {
            conn.setRequestMethod("POST");
            conn.setDoOutput(true);
            conn.setConnectTimeout(TIMEOUT_MS);
            conn.setReadTimeout(TIMEOUT_MS);
            conn.setRequestProperty("User-Agent", UA);
            conn.setRequestProperty("Content-Type", "application/x-www-form-urlencoded; charset=UTF-8");
            conn.setRequestProperty("Origin", "https://space.bilibili.com");
            if (referer != null) conn.setRequestProperty("Referer", referer);
            if (cookie != null) conn.setRequestProperty("Cookie", cookie);
            byte[] bytes = formBody.getBytes(StandardCharsets.UTF_8);
            OutputStream os = conn.getOutputStream();
            os.write(bytes);
            os.flush();
            os.close();
            int code = conn.getResponseCode();
            InputStream is = (code >= 400) ? conn.getErrorStream() : conn.getInputStream();
            return readAll(is);
        } finally {
            conn.disconnect();
        }
    }

    private static String readAll(InputStream is) throws IOException {
        if (is == null) return "";
        try {
            ByteArrayOutputStream baos = new ByteArrayOutputStream(2048);
            byte[] buf = new byte[4096];
            int n;
            while ((n = is.read(buf)) != -1) {
                baos.write(buf, 0, n);
            }
            return new String(baos.toByteArray(), StandardCharsets.UTF_8);
        } finally {
            try { is.close(); } catch (Throwable ignored) {}
        }
    }
}
