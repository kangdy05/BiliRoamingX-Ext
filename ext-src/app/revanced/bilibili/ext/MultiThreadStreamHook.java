package app.revanced.bilibili.ext;

import com.bapis.bilibili.app.playerunite.v1.PlayViewUniteReply;
import com.bapis.bilibili.app.playurl.v1.PlayViewReply;
import com.bapis.bilibili.playershared.DashItem;
import com.bapis.bilibili.playershared.DashVideo;
import com.bapis.bilibili.playershared.ResponseUrl;
import com.bapis.bilibili.playershared.Stream;
import com.bapis.bilibili.playershared.VodInfo;
import java.util.ArrayList;
import java.util.List;
import kofua.UdY;

/**
 * Hooks PlayViewUniteReply and legacy PlayViewReply to rewrite video stream URLs
 * through the local MultiThreadStreamProxy (streaming only, download == 0).
 */
public final class MultiThreadStreamHook {
    private static final int HIGH_BITRATE_AUDIO_THRESHOLD = 500000;

    private MultiThreadStreamHook() {}

    public static void onPlayViewUnite(PlayViewUniteReply reply, int download) {
        if (reply == null || download > 0) return;
        if (!ExtPrefs.isMtStreamEnabled()) return;
        try {
            if (!reply.hasVodInfo()) return;
            VodInfo vod = reply.getVodInfo();
            if (vod == null) return;
            MultiThreadStreamProxy proxy = MultiThreadStreamProxy.getInstance();
            if (proxy == null) return;

            int rewritten = 0;
            List<Stream> streams = vod.getStreamListList();
            if (streams != null) {
                for (Stream s : streams) {
                    if (s == null) continue;
                    List<DashVideo> dashVideos = UdY.moL(s);
                    if (dashVideos != null) {
                        for (DashVideo dv : dashVideos) {
                            if (dv == null) continue;
                            String base = dv.getBaseUrl();
                            if (base != null && !base.isEmpty()) {
                                List<String> backups = copyList(dv.getBackupUrlList());
                                String proxyUrl = proxy.registerAndRewrite(base, backups);
                                if (!proxyUrl.equals(base)) {
                                    dv.setBaseUrl(proxyUrl);
                                    dv.clearBackupUrl();
                                    // Keep original direct URLs as ultimate fallback
                                    List<String> fallback = new ArrayList<String>();
                                    fallback.add(base);
                                    for (String b : backups) {
                                        if (b != null && !b.isEmpty() && !b.equals(base)) {
                                            fallback.add(b);
                                        }
                                    }
                                    dv.addAllBackupUrl(fallback);
                                    rewritten++;
                                }
                            }
                        }
                    }
                    if (s.hasSegmentVideo() && s.getSegmentVideo() != null) {
                        List<ResponseUrl> segs = s.getSegmentVideo().getSegmentList();
                        if (segs != null) {
                            for (ResponseUrl seg : segs) {
                                if (seg == null) continue;
                                String url = seg.getUrl();
                                if (url != null && !url.isEmpty()) {
                                    List<String> backups = copyList(seg.getBackupUrlList());
                                    String proxyUrl = proxy.registerAndRewrite(url, backups);
                                    if (!proxyUrl.equals(url)) {
                                        seg.setUrl(proxyUrl);
                                        seg.clearBackupUrl();
                                        List<String> fallback = new ArrayList<String>();
                                        fallback.add(url);
                                        fallback.addAll(backups);
                                        seg.addAllBackupUrl(fallback);
                                        rewritten++;
                                    }
                                }
                            }
                        }
                    }
                }
            }

            // Also proxy high-bitrate Hi-Res/Dolby audio if present
            List<DashItem> audios = vod.getDashAudioList();
            if (audios != null) {
                for (DashItem audio : audios) {
                    if (audio == null || audio.getBandwidth() < HIGH_BITRATE_AUDIO_THRESHOLD) continue;
                    String base = audio.getBaseUrl();
                    if (base != null && !base.isEmpty()) {
                        List<String> backups = copyList(audio.getBackupUrlList());
                        String proxyUrl = proxy.registerAndRewrite(base, backups);
                        if (!proxyUrl.equals(base)) {
                            audio.setBaseUrl(proxyUrl);
                            audio.clearBackupUrl();
                            List<String> fallback = new ArrayList<String>();
                            fallback.add(base);
                            fallback.addAll(backups);
                            audio.addAllBackupUrl(fallback);
                            rewritten++;
                        }
                    }
                }
            }
            if (rewritten > 0) {
                ExtPrefs.logI("PlayViewUnite proxied " + rewritten + " streams (" + ExtPrefs.getMtStreamThreads() + " threads)");
            }
        } catch (Throwable t) {
            ExtPrefs.logE("onPlayViewUnite proxy hook error", t);
        }
    }

    public static void onPlayViewUgc(PlayViewReply reply, int download) {
        if (reply == null || download > 0) return;
        if (!ExtPrefs.isMtStreamEnabled()) return;
        try {
            if (!reply.hasVideoInfo()) return;
            com.bapis.bilibili.app.playurl.v1.VideoInfo vi = reply.getVideoInfo();
            if (vi == null) return;
            MultiThreadStreamProxy proxy = MultiThreadStreamProxy.getInstance();
            if (proxy == null) return;

            int rewritten = 0;
            List<com.bapis.bilibili.app.playurl.v1.Stream> streams = vi.getStreamListList();
            if (streams != null) {
                for (com.bapis.bilibili.app.playurl.v1.Stream s : streams) {
                    if (s == null) continue;
                    if (s.hasDashVideo() && s.getDashVideo() != null) {
                        com.bapis.bilibili.app.playurl.v1.DashVideo dv = s.getDashVideo();
                        String base = dv.getBaseUrl();
                        if (base != null && !base.isEmpty()) {
                            List<String> backups = copyList(dv.getBackupUrlList());
                            String proxyUrl = proxy.registerAndRewrite(base, backups);
                            if (!proxyUrl.equals(base)) {
                                dv.setBaseUrl(proxyUrl);
                                dv.clearBackupUrl();
                                List<String> fallback = new ArrayList<String>();
                                fallback.add(base);
                                fallback.addAll(backups);
                                dv.addAllBackupUrl(fallback);
                                rewritten++;
                            }
                        }
                    }
                    if (s.hasSegmentVideo() && s.getSegmentVideo() != null) {
                        List<com.bapis.bilibili.app.playurl.v1.ResponseUrl> segs = s.getSegmentVideo().getSegmentList();
                        if (segs != null) {
                            for (com.bapis.bilibili.app.playurl.v1.ResponseUrl seg : segs) {
                                if (seg == null) continue;
                                String url = seg.getUrl();
                                if (url != null && !url.isEmpty()) {
                                    List<String> backups = copyList(seg.getBackupUrlList());
                                    String proxyUrl = proxy.registerAndRewrite(url, backups);
                                    if (!proxyUrl.equals(url)) {
                                        seg.setUrl(proxyUrl);
                                        seg.clearBackupUrl();
                                        List<String> fallback = new ArrayList<String>();
                                        fallback.add(url);
                                        fallback.addAll(backups);
                                        seg.addAllBackupUrl(fallback);
                                        rewritten++;
                                    }
                                }
                            }
                        }
                    }
                }
            }
            if (rewritten > 0) {
                ExtPrefs.logI("PlayViewUgc proxied " + rewritten + " streams");
            }
        } catch (Throwable t) {
            ExtPrefs.logE("onPlayViewUgc proxy hook error", t);
        }
    }

    private static List<String> copyList(List<String> src) {
        List<String> out = new ArrayList<String>();
        if (src != null) {
            for (String s : src) {
                if (s != null && !s.isEmpty()) {
                    out.add(s);
                }
            }
        }
        return out;
    }
}
