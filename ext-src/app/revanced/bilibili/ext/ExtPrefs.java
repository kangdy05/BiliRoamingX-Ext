package app.revanced.bilibili.ext;

import android.content.SharedPreferences;
import android.util.Log;
import android.view.Gravity;
import android.widget.Toast;
import app.revanced.bilibili.utils.Toasts;
import app.revanced.bilibili.utils.Utils;
import kofua.KqH;
import kofua.nNob;

public final class ExtPrefs {
    public static final String TAG = "BiliRoamingX-Ext";

    // Feature 1: Multi-threaded streaming
    public static final String KEY_MT_ENABLED = "ext_mt_stream_enabled";
    public static final String KEY_MT_THREADS = "ext_mt_stream_threads";
    public static final String KEY_MT_CHUNK_KB = "ext_mt_stream_chunk_kb";

    // Feature 2: External downloader (Seal etc.)
    public static final String KEY_EXT_DL_ENABLED = "external_downloader";
    public static final String KEY_EXT_DL_PKG = "external_downloader_name";
    public static final String KEY_EXT_DL_DIRECT = "external_downloader_direct";
    public static final String DEFAULT_EXT_DL_PKG = "com.junkfood.seal";

    // Feature 4: Monthly 5 B-coin auto charge
    public static final String KEY_AUTO_CHARGE_ENABLED = "ext_auto_charge_5b_enabled";
    public static final String KEY_AUTO_CHARGE_UID = "ext_auto_charge_5b_uid";
    public static final String KEY_AUTO_CHARGE_UNAME = "ext_auto_charge_5b_uname";
    public static final String KEY_AUTO_CHARGE_LAST_LOG = "ext_auto_charge_5b_last_log";

    // Feature 5: AI SponsorBlock local subtitle fallback
    public static final String KEY_AI_SB_MODE = "ext_ai_sb_mode"; // "off" | "fallback" | "always"
    public static final String KEY_AI_SB_CATEGORIES = "ext_ai_sb_categories";
    public static final String KEY_AI_SB_TOAST = "ext_ai_sb_toast";
    public static final String MODE_AI_SB_OFF = "off";
    public static final String MODE_AI_SB_FALLBACK = "fallback";
    public static final String MODE_AI_SB_ALWAYS = "always";
    public static final String DEFAULT_AI_SB_CATEGORIES = "sponsor,selfpromo,interaction";

    private ExtPrefs() {}

    public static SharedPreferences prefs() {
        return nNob.Xxo;
    }

    public static boolean isMtStreamEnabled() {
        SharedPreferences p = prefs();
        return p == null || p.getBoolean(KEY_MT_ENABLED, true);
    }

    public static int getMtStreamThreads() {
        SharedPreferences p = prefs();
        if (p == null) return 6;
        try {
            String raw = p.getString(KEY_MT_THREADS, "6");
            int n = Integer.parseInt(raw.trim());
            if (n < 2) return 2;
            if (n > 16) return 16;
            return n;
        } catch (Throwable t) {
            return 6;
        }
    }

    public static int getMtStreamChunkKb() {
        SharedPreferences p = prefs();
        if (p == null) return 512;
        try {
            String raw = p.getString(KEY_MT_CHUNK_KB, "512");
            int kb = Integer.parseInt(raw.trim());
            if (kb < 128) return 128;
            if (kb > 2048) return 2048;
            return kb;
        } catch (Throwable t) {
            return 512;
        }
    }

    public static boolean isExternalDownloaderEnabled() {
        SharedPreferences p = prefs();
        return p != null && p.getBoolean(KEY_EXT_DL_ENABLED, true);
    }

    public static String getExternalDownloaderPackage() {
        SharedPreferences p = prefs();
        if (p == null) return DEFAULT_EXT_DL_PKG;
        String pkg = p.getString(KEY_EXT_DL_PKG, DEFAULT_EXT_DL_PKG);
        if (pkg == null) return DEFAULT_EXT_DL_PKG;
        pkg = pkg.trim();
        return pkg.isEmpty() ? DEFAULT_EXT_DL_PKG : pkg;
    }

    public static boolean isExternalDownloaderDirect() {
        SharedPreferences p = prefs();
        return p != null && p.getBoolean(KEY_EXT_DL_DIRECT, false);
    }

    public static boolean isAutoChargeEnabled() {
        SharedPreferences p = prefs();
        return p != null && p.getBoolean(KEY_AUTO_CHARGE_ENABLED, false);
    }

    public static long getAutoChargeUid() {
        SharedPreferences p = prefs();
        if (p == null) return 0L;
        String s = p.getString(KEY_AUTO_CHARGE_UID, "");
        if (s == null) return 0L;
        s = s.trim();
        if (s.isEmpty()) return 0L;
        try {
            return Long.parseLong(s);
        } catch (Throwable t) {
            return 0L;
        }
    }

    public static String getAutoChargeUname() {
        SharedPreferences p = prefs();
        if (p == null) return "";
        String s = p.getString(KEY_AUTO_CHARGE_UNAME, "");
        return s == null ? "" : s;
    }

    public static String getAutoChargeLastLog() {
        SharedPreferences p = prefs();
        if (p == null) return "暂无记录";
        String s = p.getString(KEY_AUTO_CHARGE_LAST_LOG, "");
        return (s == null || s.isEmpty()) ? "暂无记录" : s;
    }

    public static String getAiSbMode() {
        SharedPreferences p = prefs();
        if (p == null) return MODE_AI_SB_FALLBACK;
        String mode = p.getString(KEY_AI_SB_MODE, MODE_AI_SB_FALLBACK);
        if (MODE_AI_SB_OFF.equals(mode) || MODE_AI_SB_ALWAYS.equals(mode) || MODE_AI_SB_FALLBACK.equals(mode)) {
            return mode;
        }
        return MODE_AI_SB_FALLBACK;
    }

    public static String getAiSbCategories() {
        SharedPreferences p = prefs();
        if (p == null) return DEFAULT_AI_SB_CATEGORIES;
        String s = p.getString(KEY_AI_SB_CATEGORIES, DEFAULT_AI_SB_CATEGORIES);
        if (s == null || s.trim().isEmpty()) return DEFAULT_AI_SB_CATEGORIES;
        return s.trim();
    }

    public static boolean isAiSbToastEnabled() {
        SharedPreferences p = prefs();
        return p == null || p.getBoolean(KEY_AI_SB_TOAST, true);
    }

    public static void putString(String key, String value) {
        SharedPreferences p = prefs();
        if (p != null) {
            p.edit().putString(key, value == null ? "" : value).apply();
        }
    }

    public static void putBoolean(String key, boolean value) {
        SharedPreferences p = prefs();
        if (p != null) {
            p.edit().putBoolean(key, value).apply();
        }
    }

    public static void logI(String msg) {
        try {
            Log.i(TAG, msg);
            KqH.trK("[Ext] " + msg);
        } catch (Throwable ignored) {}
    }

    public static void logE(String msg, Throwable t) {
        try {
            Log.e(TAG, msg, t);
            KqH.Nygb("[Ext] " + msg + (t != null ? ("\n" + Log.getStackTraceString(t)) : ""));
        } catch (Throwable ignored) {}
    }

    public static void toastLong(final String msg) {
        try {
            Utils.strb(new Runnable() {
                @Override
                public void run() {
                    try {
                        Toasts.show(msg, Toast.LENGTH_LONG, Gravity.CENTER);
                    } catch (Throwable t) {
                        try {
                            Toast.makeText(Utils.getContext(), msg, Toast.LENGTH_LONG).show();
                        } catch (Throwable ignored) {}
                    }
                }
            });
        } catch (Throwable ignored) {}
    }

    public static void toastShort(final String msg) {
        try {
            Utils.strb(new Runnable() {
                @Override
                public void run() {
                    try {
                        Toasts.show(msg, Toast.LENGTH_SHORT, Gravity.CENTER);
                    } catch (Throwable t) {
                        try {
                            Toast.makeText(Utils.getContext(), msg, Toast.LENGTH_SHORT).show();
                        } catch (Throwable ignored) {}
                    }
                }
            });
        } catch (Throwable ignored) {}
    }
}
