package app.revanced.bilibili.ext;

import com.bapis.bilibili.app.playerunite.v1.PlayViewUniteReply;
import com.bapis.bilibili.app.playurl.v1.PlayViewReply;
import com.bapis.bilibili.playershared.AIAudio;
import com.bapis.bilibili.playershared.AIAudioItem;
import com.bapis.bilibili.playershared.DashItem;
import com.bapis.bilibili.playershared.DashVideo;
import com.bapis.bilibili.playershared.DolbyItem;
import com.bapis.bilibili.playershared.FragmentVideo;
import com.bapis.bilibili.playershared.FragmentVideoInfo;
import com.bapis.bilibili.playershared.LossLessItem;
import com.bapis.bilibili.playershared.ResponseUrl;
import com.bapis.bilibili.playershared.Stream;
import com.bapis.bilibili.playershared.StreamSolution;
import com.bapis.bilibili.playershared.VodInfo;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import kofua.VLC;

/**
 * Hooks PlayViewUniteReply, legacy PlayViewReply, and AB-test P2P download flags
 * so ALL video and audio streams (including VodInfo.solution screen-ratio streams,
 * Dolby, Hi-Res Lossless, AI Audio, and FragmentVideo) route reliably through the
 * local MultiThreadStreamProxy (streaming only, download == 0).
 */
public final class MultiThreadStreamHook {

    private MultiThreadStreamHook() {}

    /**
     * Hooked into kofua.abN.BN(String, Boolean, Boolean).
     * When multi-threaded streaming is enabled, disables ijkplayer VOD P2P download
     * (P2PV3DownloadPolicy) which otherwise races backup_url0 against 127.0.0.1 and
     * switches away to single-threaded direct CDN, or chops streams into tiny subsegments.
     */
    public static Boolean overrideAbBoolean(String key) {
        if (key == null) return null;
        if (("ijkplayer.p2p_download".equals(key)
                || "ijkplayer.story_p2p_download".equals(key)
                || "ijkplayer.p2p_hot_push".equals(key))
                && ExtPrefs.isMtStreamEnabled()) {
            return Boolean.FALSE;
        }
        return null;
    }

    public static void onPlayViewUnite(PlayViewUniteReply reply, int download) {
        if (reply == null || download > 0) return;
        if (!ExtPrefs.isMtStreamEnabled()) return;
        try {
            MultiThreadStreamProxy proxy = MultiThreadStreamProxy.getInstance();
            if (proxy == null) return;

            int[] counts = new int[4]; // [0]=streamList, [1]=solutionStreams, [2]=audio, [3]=fragments
            if (reply.hasVodInfo()) {
                VodInfo vod = reply.getVodInfo();
                if (vod != null) {
                    rewriteVodInfo(proxy, vod, counts);
                }
            }
            if (reply.hasFragmentVideo()) {
                FragmentVideo fv = reply.getFragmentVideo();
                if (fv != null) {
                    List<FragmentVideoInfo> videos = fv.getVideosList();
                    if (videos != null) {
                        for (FragmentVideoInfo fvi : videos) {
                            if (fvi != null && fvi.hasVodInfo()) {
                                VodInfo fvod = fvi.getVodInfo();
                                if (fvod != null) {
                                    int before = counts[0] + counts[1] + counts[2];
                                    rewriteVodInfo(proxy, fvod, counts);
                                    counts[3] += (counts[0] + counts[1] + counts[2]) - before;
                                }
                            }
                        }
                    }
                }
            }
            int total = counts[0] + counts[1] + counts[2];
            if (total > 0) {
                ExtPrefs.logI("PlayViewUnite proxied " + total + " streams (base=" + counts[0]
                        + " sol=" + counts[1] + " audio=" + counts[2]
                        + (counts[3] > 0 ? (" frag=" + counts[3]) : "")
                        + ", " + ExtPrefs.getMtStreamThreads() + " threads)");
            }
        } catch (Throwable t) {
            ExtPrefs.logE("onPlayViewUnite proxy hook error", t);
        }
    }

    private static void rewriteVodInfo(MultiThreadStreamProxy proxy, VodInfo vod, int[] counts) {
        counts[0] += rewritePlayerSharedStreams(proxy, vod.getStreamListList());

        // Bilibili 9.22.0 Theseus2 screen-ratio solutions (low_ratio / high_ratio) replace streamList!
        Map<String, StreamSolution> solMap = vod.getSolutionMap();
        if (solMap != null && !solMap.isEmpty()) {
            for (StreamSolution sol : solMap.values()) {
                if (sol != null) {
                    counts[1] += rewritePlayerSharedStreams(proxy, sol.getStreamListList());
                }
            }
        }

        // Proxy ALL audio tracks so slow PCDN audio never stalls A/V sync
        counts[2] += rewriteDashItems(proxy, vod.getDashAudioList());

        if (vod.hasDolby()) {
            DolbyItem dolby = vod.getDolby();
            if (dolby != null) {
                counts[2] += rewriteDashItems(proxy, dolby.getAudioList());
            }
        }
        if (vod.hasLossLessItem()) {
            LossLessItem ll = vod.getLossLessItem();
            if (ll != null && ll.hasAudio()) {
                counts[2] += rewriteDashItem(proxy, ll.getAudio());
            }
        }
        if (vod.hasAiAudio()) {
            AIAudio ai = vod.getAiAudio();
            if (ai != null) {
                List<AIAudioItem> items = ai.getAiAudioItemsList();
                if (items != null) {
                    for (AIAudioItem item : items) {
                        if (item != null) {
                            counts[2] += rewriteDashItems(proxy, item.getAudioInfoList());
                        }
                    }
                }
            }
        }
    }

    private static int rewritePlayerSharedStreams(MultiThreadStreamProxy proxy, List<Stream> streams) {
        if (streams == null || streams.isEmpty()) return 0;
        int rewritten = 0;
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
        return rewritten;
    }

    private static int rewriteDashItems(MultiThreadStreamProxy proxy, List<DashItem> items) {
        if (items == null || items.isEmpty()) return 0;
        int rewritten = 0;
        for (DashItem item : items) {
            rewritten += rewriteDashItem(proxy, item);
        }
        return rewritten;
    }

    private static int rewriteDashItem(MultiThreadStreamProxy proxy, DashItem item) {
        if (item == null) return 0;
        String base = item.getBaseUrl();
        if (base == null || base.isEmpty()) return 0;
        List<String> backups = copyList(item.getBackupUrlList());
        String proxyUrl = proxy.registerAndRewrite(base, backups);
        if (!proxyUrl.equals(base)) {
            item.setBaseUrl(proxyUrl);
            item.clearBackupUrl();
            item.addAllBackupUrl(buildBackupList(proxy, proxyUrl, base, backups));
            return 1;
        }
        return 0;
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
            List<com.bapis.bilibili.app.playurl.v1.DashItem> audios = vi.getDashAudioList();
            if (audios != null) {
                for (com.bapis.bilibili.app.playurl.v1.DashItem audio : audios) {
                    if (audio == null) continue;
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
