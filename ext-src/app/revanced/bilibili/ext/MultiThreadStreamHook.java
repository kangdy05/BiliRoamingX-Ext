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
import kofua.VLC;

/**
 * Hooks PlayViewUniteReply, legacy PlayViewReply, and AB-test P2P download flags
 * so video streams route reliably through the local MultiThreadStreamProxy
 * (streaming only, download == 0) without being hijacked by ijkp2p / P2PV3 CDN racing.
 */
public final class MultiThreadStreamHook {
    private static final int HIGH_BITRATE_AUDIO_THRESHOLD = 500000;

    private MultiThreadStreamHook() {}

    /**
     * Hooked into kofua.abN.BN(String, Boolean, Boolean).
     * When multi-threaded streaming is enabled, disables ijkplayer VOD P2P download
     * (P2PV3DownloadPolicy) which otherwise races backup_url0 against 127.0.0.1 and
     * switches away to single-threaded direct CDN, or chops streams into tiny subsegments.
     */
    public static Boolean overrideAbBoolean(String key) {
        if (key == null) return null;
        if (("ijkplayer.p2p_download".equals(key) || "ijkplayer.story_p2p_download".equals(key))
                && ExtPrefs.isMtStreamEnabled()) {
            return Boolean.FALSE;
        }
        return null;
    }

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
                    List<DashVideo> dashVideos = VLC.eZX(s);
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
                                    dv.addAllBackupUrl(buildBackupList(proxy, proxyUrl, base, backups));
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
                                        seg.addAllBackupUrl(buildBackupList(proxy, proxyUrl, url, backups));
                                        rewritten++;
                                    }
                                }
                            }
                        }
                    }
                }
            }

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
                            audio.addAllBackupUrl(buildBackupList(proxy, proxyUrl, base, backups));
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
                                dv.addAllBackupUrl(buildBackupList(proxy, proxyUrl, base, backups));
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
                                        seg.addAllBackupUrl(buildBackupList(proxy, proxyUrl, url, backups));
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

    /**
     * backup_url0 stays on the multi-threaded proxy with ~r1 (rotates upstream CDN),
     * while backup_url1 keeps the best direct CDN URL purely as a disaster fallback.
     */
    private static List<String> buildBackupList(MultiThreadStreamProxy proxy, String proxyUrl,
                                                String origBase, List<String> origBackups) {
        List<String> fallback = new ArrayList<String>();
        String retryProxy = proxy.makeRetryVariant(proxyUrl, 1);
        if (retryProxy != null && !retryProxy.isEmpty()) {
            fallback.add(retryProxy);
        }
        // Pick a non-PCDN direct URL as ultimate fallback if available
        String directFallback = origBase;
        if (MultiThreadStreamProxy.isPcdnUrl(origBase) && origBackups != null) {
            for (String b : origBackups) {
                if (b != null && !b.isEmpty() && !MultiThreadStreamProxy.isPcdnUrl(b)) {
                    directFallback = b;
                    break;
                }
            }
        }
        if (directFallback != null && !directFallback.isEmpty()) {
            fallback.add(directFallback);
        }
        return fallback;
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
