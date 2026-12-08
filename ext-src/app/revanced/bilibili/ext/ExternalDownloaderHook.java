package app.revanced.bilibili.ext;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.net.Uri;
import android.view.View;
import app.revanced.bilibili.utils.Utils;
import com.bilibili.app.comm.supermenu.core.IMenuItem;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import kofua.FGqb;
import kofua.NYib;
import kofua.VIO;

/**
 * Restores BiliRoamingX's external downloader integration (e.g., Seal / YTDLnis)
 * across SuperMenu, Unite video detail menu, OGV/Bangumi download button, and Story menu.
 */
public final class ExternalDownloaderHook {
    private ExternalDownloaderHook() {}

    /**
     * Hook for com.bilibili.app.comm.supermenu.core.b$c.onClick(View)
     * Returns true if intercepted (caller must return immediately).
     */
    public static boolean onSuperMenuClick(final View menuView, final Object viewHolder) {
        if (!ExtPrefs.isExternalDownloaderEnabled()) return false;
        if (menuView == null) return false;
        try {
            Object tag = menuView.getTag();
            if (!(tag instanceof IMenuItem)) return false;
            String itemId = ((IMenuItem) tag).getItemId();
            if (!"VIDEO_DOWNLOAD".equals(itemId) && !"menu_download".equals(itemId)) {
                return false;
            }
            final String videoUrl = NYib.JQF();
            if (videoUrl == null || videoUrl.isEmpty()) return false;
            final String pkg = ExtPrefs.getExternalDownloaderPackage();
            if (pkg.isEmpty()) return false;

            dismissSuperMenuDialog(viewHolder);
            Context ctx = resolveUiContext(menuView.getContext());
            if (ctx == null) return false;

            handleOrPrompt(ctx, videoUrl, pkg, new Runnable() {
                @Override
                public void run() {
                    invokeMethodSafe(viewHolder, "onClick_Origin", new Class<?>[]{View.class}, new Object[]{menuView});
                }
            });
            return true;
        } catch (Throwable t) {
            ExtPrefs.logE("onSuperMenuClick error", t);
            return false;
        }
    }

    /**
     * Hook for Cj1.L.invoke() case 3 (MenuService "click download").
     * Returns true if intercepted.
     */
    public static boolean onUniteDownloadClick(final Object lambdaL) {
        if (!ExtPrefs.isExternalDownloaderEnabled()) return false;
        try {
            final String videoUrl = NYib.JQF();
            if (videoUrl == null || videoUrl.isEmpty()) return false;
            final String pkg = ExtPrefs.getExternalDownloaderPackage();
            if (pkg.isEmpty()) return false;
            Context ctx = resolveUiContext(null);
            if (ctx == null) return false;

            handleOrPrompt(ctx, videoUrl, pkg, new Runnable() {
                @Override
                public void run() {
                    invokeMethodSafe(lambdaL, "invoke_download_origin", new Class<?>[0], new Object[0]);
                }
            });
            return true;
        } catch (Throwable t) {
            ExtPrefs.logE("onUniteDownloadClick error", t);
            return false;
        }
    }

    /**
     * Hook for com.bilibili.ship.theseus.ogv.intro.download.service.OgvDownloadService.c(Context).
     * Returns true if intercepted.
     */
    public static boolean onOgvDownloadClick(final Object ogvService, final Context context) {
        if (!ExtPrefs.isExternalDownloaderEnabled()) return false;
        try {
            String videoUrl = NYib.JQF();
            if (videoUrl == null || videoUrl.isEmpty()) {
                videoUrl = tryExtractOgvEpUrl(ogvService);
            }
            if (videoUrl == null || videoUrl.isEmpty()) return false;
            final String pkg = ExtPrefs.getExternalDownloaderPackage();
            if (pkg.isEmpty()) return false;
            Context ctx = resolveUiContext(context);
            if (ctx == null) return false;

            handleOrPrompt(ctx, videoUrl, pkg, new Runnable() {
                @Override
                public void run() {
                    invokeMethodSafe(ogvService, "c_Origin", new Class<?>[]{Context.class}, new Object[]{context});
                }
            });
            return true;
        } catch (Throwable t) {
            ExtPrefs.logE("onOgvDownloadClick error", t);
            return false;
        }
    }

    /**
     * Hook for com.bilibili.video.story.setting.B.invoke() ("StoryMenuService click download").
     * Returns true if intercepted.
     */
    public static boolean onStoryDownloadClick(final Object storyLambda) {
        if (!ExtPrefs.isExternalDownloaderEnabled()) return false;
        try {
            final String videoUrl = NYib.JQF();
            if (videoUrl == null || videoUrl.isEmpty()) return false;
            final String pkg = ExtPrefs.getExternalDownloaderPackage();
            if (pkg.isEmpty()) return false;
            Context ctx = resolveUiContext(null);
            if (ctx == null) return false;

            handleOrPrompt(ctx, videoUrl, pkg, new Runnable() {
                @Override
                public void run() {
                    invokeMethodSafe(storyLambda, "invoke_Origin", new Class<?>[0], new Object[0]);
                }
            });
            return true;
        } catch (Throwable t) {
            ExtPrefs.logE("onStoryDownloadClick error", t);
            return false;
        }
    }

    private static void handleOrPrompt(final Context ctx, final String videoUrl, final String pkg, final Runnable onFallback) {
        if (ExtPrefs.isExternalDownloaderDirect()) {
            launchExternalDownloader(ctx, videoUrl, pkg);
            return;
        }
        Utils.XrF(new Runnable() {
            @Override
            public void run() {
                try {
                    int themeId = Utils.BTn("AppTheme.Dialog.Alert", "style");
                    AlertDialog.Builder builder = themeId != 0
                            ? new AlertDialog.Builder(ctx, themeId)
                            : new AlertDialog.Builder(ctx);
                    AlertDialog dialog = builder
                            .setTitle("外部视频下载器")
                            .setMessage("是否使用外部下载器 (" + pkg + ") 下载当前视频？\n" + videoUrl)
                            .setNegativeButton("使用原版缓存", new DialogInterface.OnClickListener() {
                                @Override
                                public void onClick(DialogInterface d, int w) {
                                    if (onFallback != null) onFallback.run();
                                }
                            })
                            .setPositiveButton("调用外部下载器", new DialogInterface.OnClickListener() {
                                @Override
                                public void onClick(DialogInterface d, int w) {
                                    launchExternalDownloader(ctx, videoUrl, pkg);
                                }
                            })
                            .create();
                    FGqb.bitb(dialog, -1);
                    dialog.show();
                } catch (Throwable t) {
                    ExtPrefs.logE("Failed to show external downloader dialog", t);
                    launchExternalDownloader(ctx, videoUrl, pkg);
                }
            }
        });
    }

    public static void launchExternalDownloader(Context ctx, String videoUrl, String packageName) {
        try {
            Context appCtx = Utils.getContext();
            boolean enabled = false;
            try {
                ApplicationInfo ai = appCtx.getPackageManager().getApplicationInfo(packageName, 0);
                enabled = ai != null && ai.enabled;
            } catch (Throwable ignored) {}
            if (!enabled) {
                ExtPrefs.toastLong("外部下载器未安装或未启用：" + packageName);
                return;
            }
            Intent intent = new Intent(Intent.ACTION_SEND);
            intent.setPackage(packageName);
            intent.setType("text/plain");
            intent.putExtra(Intent.EXTRA_TEXT, videoUrl);
            if (!(ctx instanceof Activity)) {
                intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            }
            try {
                ctx.startActivity(intent);
            } catch (Throwable firstErr) {
                Intent viewIntent = new Intent(Intent.ACTION_VIEW, Uri.parse(videoUrl));
                viewIntent.setPackage(packageName);
                if (!(ctx instanceof Activity)) {
                    viewIntent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                }
                ctx.startActivity(viewIntent);
            }
        } catch (Throwable t) {
            ExtPrefs.logE("External downloader launch failed: " + packageName, t);
            ExtPrefs.toastLong("启动外部下载器失败：" + t.getMessage());
        }
    }

    private static Context resolveUiContext(Context candidate) {
        if (candidate instanceof Activity) {
            Activity a = (Activity) candidate;
            if (!a.isFinishing()) return a;
        }
        Activity top = VIO.bitb();
        if (top != null && !top.isFinishing()) return top;
        return candidate != null ? candidate : Utils.getContext();
    }

    private static void dismissSuperMenuDialog(Object viewHolder) {
        if (viewHolder == null) return;
        try {
            Field[] fields = viewHolder.getClass().getDeclaredFields();
            for (Field f : fields) {
                if (f.getType().isInterface()) {
                    f.setAccessible(true);
                    Object listener = f.get(viewHolder);
                    if (listener != null) {
                        for (Field lf : listener.getClass().getDeclaredFields()) {
                            lf.setAccessible(true);
                            Object val = lf.get(listener);
                            if (val instanceof Dialog) {
                                ((Dialog) val).dismiss();
                                return;
                            }
                        }
                    }
                }
            }
        } catch (Throwable ignored) {}
    }

    private static String tryExtractOgvEpUrl(Object ogvService) {
        if (ogvService == null) return null;
        try {
            Field gField = ogvService.getClass().getDeclaredField("g");
            gField.setAccessible(true);
            Object repo = gField.get(ogvService);
            if (repo == null) return null;
            Method aMethod = repo.getClass().getMethod("a");
            Object ep = aMethod.invoke(repo);
            if (ep == null) return null;
            for (Field ef : ep.getClass().getDeclaredFields()) {
                if (ef.getType() == long.class || ef.getType() == int.class) {
                    String n = ef.getName().toLowerCase();
                    if (n.equals("a") || n.contains("epid") || n.equals("id")) {
                        ef.setAccessible(true);
                        long id = ((Number) ef.get(ep)).longValue();
                        if (id > 0) {
                            return "https://www.bilibili.com/bangumi/play/ep" + id;
                        }
                    }
                }
            }
        } catch (Throwable ignored) {}
        return null;
    }

    private static void invokeMethodSafe(Object target, String name, Class<?>[] paramTypes, Object[] args) {
        if (target == null) return;
        try {
            Method m = target.getClass().getDeclaredMethod(name, paramTypes);
            m.setAccessible(true);
            m.invoke(target, args);
        } catch (Throwable t) {
            ExtPrefs.logE("invokeMethodSafe failed: " + name, t);
        }
    }
}
