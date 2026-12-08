package app.revanced.bilibili.ext;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.text.InputType;
import android.widget.EditText;
import android.widget.FrameLayout;
import androidx.preference.Preference;
import androidx.preference.PreferenceCategory;
import androidx.preference.PreferenceScreen;
import androidx.preference.SwitchPreferenceCompat;
import app.revanced.bilibili.utils.Utils;
import java.util.LinkedHashMap;
import java.util.Map;
import kofua.MFY;
import kofua.QjK;
import kofua.VAx;
import kofua.xEab;
import tv.danmaku.bili.widget.RadioButtonPreference;
import tv.danmaku.bili.widget.RadioGroupPreference;
import tv.danmaku.bili.widget.preference.BLRadioGroupEntrancePreference;

/**
 * Programmatically injects settings UI for all 5 extension features into BiliRoamingX 1.28.7's
 * existing PreferenceFragments without touching resources.arsc.
 */
public final class SettingsUiInjector {
    private static final String AI_SETTINGS_FRAGMENT = "app.revanced.bilibili.settings.fragments.AISettingsFragment";

    private SettingsUiInjector() {}

    /** Hook for BiliRoamingSettingsFragment.onCreatePreferences */
    public static void onBiliRoamingSettings(final MFY fragment) {
        try {
            PreferenceScreen screen = fragment.getPreferenceScreen();
            final Context ctx = fragment.getContext();
            if (screen == null || ctx == null) return;

            PreferenceCategory cat = createCategory(ctx, "ext_category_main", "扩展增强功能（多线程 / AI 翻译与空降 / 自动充电）");
            cat.setOrder(15);
            screen.addPreference(cat);

            // Direct entry to built-in AISettingsFragment
            Preference aiPref = new Preference(ctx);
            aiPref.setKey("ext_ai_settings_entry");
            aiPref.setTitle("AI API 配置（字幕翻译 / AI 空降共用）");
            aiPref.setSummary(AiSubtitleHook.getCurrentAiProviderSummary());
            aiPref.setFragment(AI_SETTINGS_FRAGMENT);
            cat.addPreference(aiPref);

            // Quick status entry for AI SponsorBlock fallback (Feature 5)
            final Preference aiSbQuick = new Preference(ctx);
            aiSbQuick.setKey("ext_ai_sb_quick");
            aiSbQuick.setTitle("AI 字幕本地空降（防停服兜底）");
            aiSbQuick.setSummary(formatAiSbSummary());
            QjK.kwj(aiSbQuick, new VAx() {
                @Override
                public Object vuD(Object obj) {
                    showAiSbModeDialog(ctx, new Runnable() {
                        @Override
                        public void run() {
                            aiSbQuick.setSummary(formatAiSbSummary());
                        }
                    });
                    return Boolean.TRUE;
                }
            });
            cat.addPreference(aiSbQuick);

            // Quick status entry for Multi-threaded streaming
            final Preference mtQuick = new Preference(ctx);
            mtQuick.setKey("ext_mt_quick");
            mtQuick.setTitle("视频流多线程加速");
            mtQuick.setSummary(formatMtSummary());
            QjK.kwj(mtQuick, new VAx() {
                @Override
                public Object vuD(Object obj) {
                    showMtThreadsDialog(ctx, new Runnable() {
                        @Override
                        public void run() {
                            mtQuick.setSummary(formatMtSummary());
                        }
                    });
                    return Boolean.TRUE;
                }
            });
            cat.addPreference(mtQuick);

            // Quick entry for External Downloader (Seal)
            final Preference dlQuick = new Preference(ctx);
            dlQuick.setKey("ext_dl_quick");
            dlQuick.setTitle("外部视频下载器（Seal 等）");
            dlQuick.setSummary(formatExtDlSummary());
            QjK.kwj(dlQuick, new VAx() {
                @Override
                public Object vuD(Object obj) {
                    showExternalDownloaderPkgDialog(ctx, new Runnable() {
                        @Override
                        public void run() {
                            dlQuick.setSummary(formatExtDlSummary());
                        }
                    });
                    return Boolean.TRUE;
                }
            });
            cat.addPreference(dlQuick);

            // Quick entry for Auto 5 B-coin charge
            final Preference chargeQuick = new Preference(ctx);
            chargeQuick.setKey("ext_charge_quick");
            chargeQuick.setTitle("大会员每月 5B 币自动充电");
            chargeQuick.setSummary(formatAutoChargeSummary());
            QjK.kwj(chargeQuick, new VAx() {
                @Override
                public Object vuD(Object obj) {
                    showAutoChargeUidDialog(ctx, new Runnable() {
                        @Override
                        public void run() {
                            chargeQuick.setSummary(formatAutoChargeSummary());
                        }
                    });
                    return Boolean.TRUE;
                }
            });
            cat.addPreference(chargeQuick);
        } catch (Throwable t) {
            ExtPrefs.logE("onBiliRoamingSettings inject error", t);
        }
    }

    /** Hook for SponsorBlockFragment.onCreatePreferences (Feature 5 UI) */
    public static void onSponsorBlock(final MFY fragment) {
        try {
            PreferenceScreen screen = fragment.getPreferenceScreen();
            final Context ctx = fragment.getContext();
            if (screen == null || ctx == null) return;

            PreferenceCategory cat = createCategory(ctx, "ext_category_ai_sb", "AI 字幕本地识别兜底（去中心化防停服）");
            cat.setOrder(2);
            screen.addPreference(cat);

            final Preference modePref = new Preference(ctx);
            modePref.setKey("ext_ai_sb_mode_picker");
            modePref.setTitle("AI 恰饭识别工作模式");
            modePref.setSummary(formatAiSbModeLabel(ExtPrefs.getAiSbMode()));
            QjK.kwj(modePref, new VAx() {
                @Override
                public Object vuD(Object obj) {
                    showAiSbModeDialog(ctx, new Runnable() {
                        @Override
                        public void run() {
                            modePref.setSummary(formatAiSbModeLabel(ExtPrefs.getAiSbMode()));
                        }
                    });
                    return Boolean.TRUE;
                }
            });
            cat.addPreference(modePref);

            final Preference catPref = new Preference(ctx);
            catPref.setKey("ext_ai_sb_cat_picker");
            catPref.setTitle("AI 识别片段类型范围");
            catPref.setSummary(formatAiSbCategoriesLabel(ExtPrefs.getAiSbCategories()));
            QjK.kwj(catPref, new VAx() {
                @Override
                public Object vuD(Object obj) {
                    showAiSbCategoriesDialog(ctx, new Runnable() {
                        @Override
                        public void run() {
                            catPref.setSummary(formatAiSbCategoriesLabel(ExtPrefs.getAiSbCategories()));
                        }
                    });
                    return Boolean.TRUE;
                }
            });
            cat.addPreference(catPref);

            SwitchPreferenceCompat toastPref = new SwitchPreferenceCompat(ctx);
            toastPref.setKey(ExtPrefs.KEY_AI_SB_TOAST);
            toastPref.setTitle("AI 识别命中时弹出提示");
            toastPref.setSummary("本地 AI 识别到恰饭/推广片段并注入空降条时短暂提示");
            toastPref.setDefaultValue(Boolean.TRUE);
            cat.addPreference(toastPref);

            Preference aiCfgPref = new Preference(ctx);
            aiCfgPref.setKey("ext_sb_ai_api_cfg");
            aiCfgPref.setTitle("AI API 密钥与模型配置");
            aiCfgPref.setSummary(AiSubtitleHook.getCurrentAiProviderSummary());
            aiCfgPref.setFragment(AI_SETTINGS_FRAGMENT);
            cat.addPreference(aiCfgPref);

            Preference testPref = new Preference(ctx);
            testPref.setKey("ext_ai_sb_test_bv");
            testPref.setTitle("输入 BV 号测试 AI 恰饭识别");
            testPref.setSummary("读取指定视频字幕并调用 AI 实时验证识别效果与时间戳");
            QjK.kwj(testPref, new VAx() {
                @Override
                public Object vuD(Object obj) {
                    showAiSbTestDialog(ctx);
                    return Boolean.TRUE;
                }
            });
            cat.addPreference(testPref);

            final Preference clearPref = new Preference(ctx);
            clearPref.setKey("ext_ai_sb_clear_cache");
            clearPref.setTitle("清空 AI 识别结果缓存");
            clearPref.setSummary("当前已缓存 " + AiSponsorBlockHook.getCacheSize() + " 个视频的本地识别结果");
            QjK.kwj(clearPref, new VAx() {
                @Override
                public Object vuD(Object obj) {
                    AiSponsorBlockHook.clearCache();
                    clearPref.setSummary("当前已缓存 0 个视频的本地识别结果");
                    ExtPrefs.toastShort("已清空 AI 识别缓存");
                    return Boolean.TRUE;
                }
            });
            cat.addPreference(clearPref);
        } catch (Throwable t) {
            ExtPrefs.logE("onSponsorBlock inject error", t);
        }
    }

    /** Hook for CustomizePlayerFragment.onCreatePreferences */
    public static void onCustomizePlayer(final MFY fragment) {
        try {
            PreferenceScreen screen = fragment.getPreferenceScreen();
            final Context ctx = fragment.getContext();
            if (screen == null || ctx == null) return;

            Preference subServerPref = fragment.findPreference("subtitle_translate_server");
            if (subServerPref instanceof BLRadioGroupEntrancePreference) {
                Map<CharSequence, CharSequence> map = new LinkedHashMap<CharSequence, CharSequence>();
                map.put("微软", "microsoft");
                map.put("谷歌", "google");
                map.put("AI API", "ai");
                BLRadioGroupEntrancePreference entrance = (BLRadioGroupEntrancePreference) subServerPref;
                entrance.setRadioEntryMap(map);
                entrance.refresh();
            }

            Preference subCatObj = fragment.findPreference("category_subtitle");
            if (subCatObj instanceof PreferenceCategory) {
                Preference aiConfigPref = new Preference(ctx);
                aiConfigPref.setKey("ext_player_ai_config");
                aiConfigPref.setTitle("AI 字幕翻译 API 配置");
                aiConfigPref.setSummary(AiSubtitleHook.getCurrentAiProviderSummary());
                aiConfigPref.setFragment(AI_SETTINGS_FRAGMENT);
                ((PreferenceCategory) subCatObj).addPreference(aiConfigPref);
            }

            PreferenceCategory mtCat = createCategory(ctx, "ext_category_mt_stream", "视频流多线程加速");
            mtCat.setOrder(1);
            screen.addPreference(mtCat);

            SwitchPreferenceCompat mtEnable = new SwitchPreferenceCompat(ctx);
            mtEnable.setKey(ExtPrefs.KEY_MT_ENABLED);
            mtEnable.setTitle("启用视频流多线程传输");
            mtEnable.setSummary("通过本地多连接并发 Range 代理突破单线程 1MB/s 限流，流畅播放 4K 视频");
            mtEnable.setDefaultValue(Boolean.TRUE);
            mtCat.addPreference(mtEnable);

            final Preference mtThreads = new Preference(ctx);
            mtThreads.setKey("ext_mt_threads_picker");
            mtThreads.setTitle("并发线程数");
            mtThreads.setSummary("当前：" + ExtPrefs.getMtStreamThreads() + " 线程（推荐 6-8 线程）");
            QjK.kwj(mtThreads, new VAx() {
                @Override
                public Object vuD(Object obj) {
                    showMtThreadsDialog(ctx, new Runnable() {
                        @Override
                        public void run() {
                            mtThreads.setSummary("当前：" + ExtPrefs.getMtStreamThreads() + " 线程（推荐 6-8 线程）");
                        }
                    });
                    return Boolean.TRUE;
                }
            });
            mtCat.addPreference(mtThreads);

            final Preference mtChunk = new Preference(ctx);
            mtChunk.setKey("ext_mt_chunk_picker");
            mtChunk.setTitle("单分片大小");
            mtChunk.setSummary("当前：" + ExtPrefs.getMtStreamChunkKb() + " KB（默认 512 KB）");
            QjK.kwj(mtChunk, new VAx() {
                @Override
                public Object vuD(Object obj) {
                    showMtChunkDialog(ctx, new Runnable() {
                        @Override
                        public void run() {
                            mtChunk.setSummary("当前：" + ExtPrefs.getMtStreamChunkKb() + " KB（默认 512 KB）");
                        }
                    });
                    return Boolean.TRUE;
                }
            });
            mtCat.addPreference(mtChunk);
        } catch (Throwable t) {
            ExtPrefs.logE("onCustomizePlayer inject error", t);
        }
    }

    /** Hook for SubtitleTranslateServerFragment.onCreatePreferences */
    public static void onSubtitleTranslateServer(final MFY fragment) {
        try {
            PreferenceScreen screen = fragment.getPreferenceScreen();
            Context ctx = fragment.getContext();
            if (screen == null || ctx == null) return;

            Preference groupObj = fragment.findPreference("subtitle_translate_server");
            if (groupObj instanceof RadioGroupPreference) {
                RadioGroupPreference rg = (RadioGroupPreference) groupObj;
                if (rg.findPreferenceByRadioValue("ai") == null) {
                    RadioButtonPreference aiRadio = new RadioButtonPreference(ctx);
                    aiRadio.setTitle("AI API");
                    aiRadio.setSummary("调用 DeepSeek / OpenAI / Gemini 或自定义 OpenAI 兼容接口分批翻译字幕");
                    aiRadio.setPersistent(false);
                    aiRadio.b = "ai";
                    rg.addPreference(aiRadio);
                }
                if ("ai".equals(AiSubtitleHook.getCurrentTranslateServer())) {
                    rg.setRadioValue("ai");
                }
            }

            PreferenceCategory cat = createCategory(ctx, "ext_category_ai_sub_cfg", "AI 翻译配置");
            screen.addPreference(cat);

            Preference aiCfg = new Preference(ctx);
            aiCfg.setKey("ext_sub_ai_config");
            aiCfg.setTitle("配置 AI API 密钥、模型与提示词");
            aiCfg.setSummary(AiSubtitleHook.getCurrentAiProviderSummary());
            aiCfg.setFragment(AI_SETTINGS_FRAGMENT);
            cat.addPreference(aiCfg);
        } catch (Throwable t) {
            ExtPrefs.logE("onSubtitleTranslateServer inject error", t);
        }
    }

    /** Hook for CustomizeVideoDetailFragment.onCreatePreferences */
    public static void onCustomizeVideoDetail(final MFY fragment) {
        try {
            PreferenceScreen screen = fragment.getPreferenceScreen();
            final Context ctx = fragment.getContext();
            if (screen == null || ctx == null) return;

            PreferenceCategory dlCat = createCategory(ctx, "ext_category_external_downloader", "外部视频下载器");
            dlCat.setOrder(1);
            screen.addPreference(dlCat);

            SwitchPreferenceCompat enableDl = new SwitchPreferenceCompat(ctx);
            enableDl.setKey(ExtPrefs.KEY_EXT_DL_ENABLED);
            enableDl.setTitle("启用外部视频下载器");
            enableDl.setSummary("点击缓存按钮时调用外部下载器（如 Seal）保存视频");
            enableDl.setDefaultValue(Boolean.TRUE);
            dlCat.addPreference(enableDl);

            final Preference pkgPref = new Preference(ctx);
            pkgPref.setKey("ext_external_downloader_pkg_picker");
            pkgPref.setTitle("下载器包名");
            pkgPref.setSummary("当前：" + ExtPrefs.getExternalDownloaderPackage() + "（推荐 Seal）");
            QjK.kwj(pkgPref, new VAx() {
                @Override
                public Object vuD(Object obj) {
                    showExternalDownloaderPkgDialog(ctx, new Runnable() {
                        @Override
                        public void run() {
                            pkgPref.setSummary("当前：" + ExtPrefs.getExternalDownloaderPackage() + "（推荐 Seal）");
                        }
                    });
                    return Boolean.TRUE;
                }
            });
            dlCat.addPreference(pkgPref);

            SwitchPreferenceCompat directDl = new SwitchPreferenceCompat(ctx);
            directDl.setKey(ExtPrefs.KEY_EXT_DL_DIRECT);
            directDl.setTitle("跳过确认弹窗直接调用");
            directDl.setSummary("开启后点击缓存直接拉起外部下载器，关闭则每次弹窗选择原版缓存或外部下载器");
            directDl.setDefaultValue(Boolean.FALSE);
            dlCat.addPreference(directDl);
        } catch (Throwable t) {
            ExtPrefs.logE("onCustomizeVideoDetail inject error", t);
        }
    }

    /** Hook for MiscFragment.onCreatePreferences */
    public static void onMisc(final MFY fragment) {
        try {
            PreferenceScreen screen = fragment.getPreferenceScreen();
            final Context ctx = fragment.getContext();
            if (screen == null || ctx == null) return;

            PreferenceCategory cat = createCategory(ctx, "ext_category_auto_charge", "大会员每月 5B 币自动充电");
            cat.setOrder(1);
            screen.addPreference(cat);

            SwitchPreferenceCompat enable = new SwitchPreferenceCompat(ctx);
            enable.setKey(ExtPrefs.KEY_AUTO_CHARGE_ENABLED);
            enable.setTitle("每月 5B 币到账自动充电");
            enable.setSummary("仅在大会员每月 5B 币券到账（coupon_balance ≥ 5）时自动向指定 UID 充电 5B 币，绝不消耗普通 B 币");
            enable.setDefaultValue(Boolean.FALSE);
            cat.addPreference(enable);

            final Preference uidPref = new Preference(ctx);
            uidPref.setKey("ext_auto_charge_uid_picker");
            uidPref.setTitle("指定充电用户 UID");
            uidPref.setSummary(formatAutoChargeUidText());
            QjK.kwj(uidPref, new VAx() {
                @Override
                public Object vuD(Object obj) {
                    showAutoChargeUidDialog(ctx, new Runnable() {
                        @Override
                        public void run() {
                            uidPref.setSummary(formatAutoChargeUidText());
                        }
                    });
                    return Boolean.TRUE;
                }
            });
            cat.addPreference(uidPref);

            final Preference testPref = new Preference(ctx);
            testPref.setKey("ext_auto_charge_run_now");
            testPref.setTitle("立即检测 B 币券并执行充电");
            testPref.setSummary("上次记录：" + ExtPrefs.getAutoChargeLastLog());
            QjK.kwj(testPref, new VAx() {
                @Override
                public Object vuD(Object obj) {
                    testPref.setSummary("正在查询大会员权益与 B 币券余额...");
                    AutoChargeManager.triggerCheckAsync(true, new AutoChargeManager.StatusCallback() {
                        @Override
                        public void onResult(String message) {
                            testPref.setSummary("上次记录：" + ExtPrefs.getAutoChargeLastLog());
                        }
                    });
                    return Boolean.TRUE;
                }
            });
            cat.addPreference(testPref);
        } catch (Throwable t) {
            ExtPrefs.logE("onMisc inject error", t);
        }
    }

    private static PreferenceCategory createCategory(Context ctx, String key, String title) {
        PreferenceCategory cat = new PreferenceCategory(ctx);
        cat.setKey(key);
        cat.setTitle(title);
        int layoutId = Utils.kycb("bili_app_layout_preference_category_title", "layout");
        if (layoutId != 0) {
            cat.setLayoutResource(layoutId);
        }
        return cat;
    }

    private static void showAiSbModeDialog(Context ctx, final Runnable onSaved) {
        final String[] labels = new String[]{
                "关闭 AI 本地识别",
                "服务器无结果或故障时自动兜底（推荐）",
                "始终使用 AI 本地识别（跳过远程服务器）"
        };
        final String[] values = new String[]{
                ExtPrefs.MODE_AI_SB_OFF,
                ExtPrefs.MODE_AI_SB_FALLBACK,
                ExtPrefs.MODE_AI_SB_ALWAYS
        };
        String current = ExtPrefs.getAiSbMode();
        int checked = 1;
        for (int i = 0; i < values.length; i++) {
            if (values[i].equals(current)) {
                checked = i;
                break;
            }
        }
        AlertDialog dialog = new AlertDialog.Builder(ctx)
                .setTitle("AI 字幕本地空降模式")
                .setSingleChoiceItems(labels, checked, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int which) {
                        ExtPrefs.putString(ExtPrefs.KEY_AI_SB_MODE, values[which]);
                        d.dismiss();
                        if (onSaved != null) onSaved.run();
                        ExtPrefs.toastShort("已切换为：" + labels[which]);
                    }
                })
                .setNegativeButton("取消", null)
                .create();
        QjK.vuD(dialog, -1);
        dialog.show();
    }

    private static void showAiSbCategoriesDialog(Context ctx, final Runnable onSaved) {
        final String[] labels = new String[]{
                "仅商业赞助/恰饭（最保守，零误伤）",
                "恰饭 + 无偿推广 + 三连提醒（推荐）",
                "全部：恰饭 + 推广 + 三连 + 片头 + 片尾"
        };
        final String[] values = new String[]{
                "sponsor",
                "sponsor,selfpromo,interaction",
                "sponsor,selfpromo,interaction,intro,outro"
        };
        String current = ExtPrefs.getAiSbCategories();
        int checked = 1;
        for (int i = 0; i < values.length; i++) {
            if (values[i].equals(current)) {
                checked = i;
                break;
            }
        }
        AlertDialog dialog = new AlertDialog.Builder(ctx)
                .setTitle("AI 识别片段类型")
                .setSingleChoiceItems(labels, checked, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int which) {
                        ExtPrefs.putString(ExtPrefs.KEY_AI_SB_CATEGORIES, values[which]);
                        AiSponsorBlockHook.clearCache();
                        d.dismiss();
                        if (onSaved != null) onSaved.run();
                        ExtPrefs.toastShort("已更新 AI 识别类型并刷新缓存");
                    }
                })
                .setNegativeButton("取消", null)
                .create();
        QjK.vuD(dialog, -1);
        dialog.show();
    }

    private static void showAiSbTestDialog(final Context ctx) {
        final EditText input = new EditText(ctx);
        input.setSingleLine(true);
        input.setHint("输入 BV 号（如 BV1xx411c7mD）或 B 站视频链接");
        FrameLayout box = wrapEditText(ctx, input);

        AlertDialog dialog = new AlertDialog.Builder(ctx)
                .setTitle("测试 AI 字幕恰饭识别")
                .setMessage("将拉取该视频的 CC/AI 字幕并调用当前 AI API 识别推广片段。")
                .setView(box)
                .setNegativeButton("取消", null)
                .setPositiveButton("开始识别", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int w) {
                        String raw = input.getText().toString().trim();
                        if (raw.isEmpty()) {
                            ExtPrefs.toastShort("请输入 BV 号或链接");
                            return;
                        }
                        ExtPrefs.toastShort("正在拉取字幕并调用 AI 识别，请稍候...");
                        AiSponsorBlockHook.testDetectByBvidAsync(raw, new AiSponsorBlockHook.TestCallback() {
                            @Override
                            public void onComplete(String title, String report) {
                                try {
                                    AlertDialog resDlg = new AlertDialog.Builder(ctx)
                                            .setTitle(title)
                                            .setMessage(report)
                                            .setPositiveButton("知道了", null)
                                            .create();
                                    QjK.vuD(resDlg, -1);
                                    resDlg.show();
                                } catch (Throwable t) {
                                    ExtPrefs.toastLong(report);
                                }
                            }
                        });
                    }
                })
                .create();
        QjK.vuD(dialog, -1);
        dialog.show();
    }

    private static void showMtThreadsDialog(Context ctx, final Runnable onSaved) {
        final String[] labels = new String[]{"2 线程", "4 线程", "6 线程（推荐）", "8 线程（4K 推荐）", "12 线程"};
        final String[] values = new String[]{"2", "4", "6", "8", "12"};
        int current = ExtPrefs.getMtStreamThreads();
        int checked = 2;
        for (int i = 0; i < values.length; i++) {
            if (Integer.parseInt(values[i]) == current) {
                checked = i;
                break;
            }
        }
        AlertDialog dialog = new AlertDialog.Builder(ctx)
                .setTitle("视频流多线程并发数")
                .setSingleChoiceItems(labels, checked, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int which) {
                        ExtPrefs.putString(ExtPrefs.KEY_MT_THREADS, values[which]);
                        ExtPrefs.putBoolean(ExtPrefs.KEY_MT_ENABLED, true);
                        d.dismiss();
                        if (onSaved != null) onSaved.run();
                        ExtPrefs.toastShort("已设置为 " + values[which] + " 线程并发流式传输");
                    }
                })
                .setNegativeButton("取消", null)
                .create();
        QjK.vuD(dialog, -1);
        dialog.show();
    }

    private static void showMtChunkDialog(Context ctx, final Runnable onSaved) {
        final String[] labels = new String[]{"256 KB（起播最快）", "512 KB（推荐）", "1024 KB（大带宽高吞吐）"};
        final String[] values = new String[]{"256", "512", "1024"};
        int current = ExtPrefs.getMtStreamChunkKb();
        int checked = 1;
        for (int i = 0; i < values.length; i++) {
            if (Integer.parseInt(values[i]) == current) {
                checked = i;
                break;
            }
        }
        AlertDialog dialog = new AlertDialog.Builder(ctx)
                .setTitle("流式分片大小")
                .setSingleChoiceItems(labels, checked, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int which) {
                        ExtPrefs.putString(ExtPrefs.KEY_MT_CHUNK_KB, values[which]);
                        d.dismiss();
                        if (onSaved != null) onSaved.run();
                        ExtPrefs.toastShort("分片大小已设为 " + values[which] + " KB");
                    }
                })
                .setNegativeButton("取消", null)
                .create();
        QjK.vuD(dialog, -1);
        dialog.show();
    }

    private static void showExternalDownloaderPkgDialog(final Context ctx, final Runnable onSaved) {
        final EditText input = new EditText(ctx);
        input.setSingleLine(true);
        input.setHint("com.junkfood.seal");
        input.setText(ExtPrefs.getExternalDownloaderPackage());
        FrameLayout box = wrapEditText(ctx, input);

        AlertDialog dialog = new AlertDialog.Builder(ctx)
                .setTitle("设置外部下载器包名")
                .setMessage("常用包名：\n• Seal: com.junkfood.seal\n• YTDLnis: com.deniscerri.ytdl")
                .setView(box)
                .setNeutralButton("恢复 Seal", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int w) {
                        ExtPrefs.putString(ExtPrefs.KEY_EXT_DL_PKG, ExtPrefs.DEFAULT_EXT_DL_PKG);
                        ExtPrefs.putBoolean(ExtPrefs.KEY_EXT_DL_ENABLED, true);
                        if (onSaved != null) onSaved.run();
                        ExtPrefs.toastShort("已恢复默认 Seal (com.junkfood.seal)");
                    }
                })
                .setNegativeButton("取消", null)
                .setPositiveButton("保存", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int w) {
                        String pkg = input.getText().toString().trim();
                        if (pkg.isEmpty()) pkg = ExtPrefs.DEFAULT_EXT_DL_PKG;
                        ExtPrefs.putString(ExtPrefs.KEY_EXT_DL_PKG, pkg);
                        if (onSaved != null) onSaved.run();
                        ExtPrefs.toastShort("已保存外部下载器：" + pkg);
                    }
                })
                .create();
        QjK.vuD(dialog, -1);
        dialog.show();
    }

    private static void showAutoChargeUidDialog(final Context ctx, final Runnable onSaved) {
        final EditText input = new EditText(ctx);
        input.setSingleLine(true);
        input.setInputType(InputType.TYPE_CLASS_NUMBER);
        input.setHint("输入目标 UP 主 UID（纯数字）");
        long cur = ExtPrefs.getAutoChargeUid();
        if (cur > 0L) {
            input.setText(String.valueOf(cur));
        }
        FrameLayout box = wrapEditText(ctx, input);

        AlertDialog.Builder b = new AlertDialog.Builder(ctx)
                .setTitle("设置每月 5B 币自动充电目标 UID")
                .setMessage("输入接收充电的用户 UID；每月大会员 5B 币券到账后将自动为其充电 5B 币。")
                .setView(box)
                .setNegativeButton("取消", null)
                .setPositiveButton("保存并启用", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int w) {
                        String raw = input.getText().toString().trim();
                        if (raw.isEmpty()) {
                            ExtPrefs.putString(ExtPrefs.KEY_AUTO_CHARGE_UID, "");
                            ExtPrefs.putString(ExtPrefs.KEY_AUTO_CHARGE_UNAME, "");
                            ExtPrefs.putBoolean(ExtPrefs.KEY_AUTO_CHARGE_ENABLED, false);
                            if (onSaved != null) onSaved.run();
                            ExtPrefs.toastShort("已清空目标 UID 并关闭自动充电");
                            return;
                        }
                        try {
                            final long uid = Long.parseLong(raw);
                            if (uid <= 0L) throw new NumberFormatException();
                            ExtPrefs.putString(ExtPrefs.KEY_AUTO_CHARGE_UID, String.valueOf(uid));
                            ExtPrefs.putString(ExtPrefs.KEY_AUTO_CHARGE_UNAME, "");
                            ExtPrefs.putBoolean(ExtPrefs.KEY_AUTO_CHARGE_ENABLED, true);
                            if (onSaved != null) onSaved.run();
                            ExtPrefs.toastShort("已保存充电目标 UID:" + uid + "，正在查询昵称...");
                            AutoChargeManager.fetchUserNameAsync(uid, new AutoChargeManager.StatusCallback() {
                                @Override
                                public void onResult(String name) {
                                    if (name != null && !name.isEmpty()) {
                                        ExtPrefs.putString(ExtPrefs.KEY_AUTO_CHARGE_UNAME, name);
                                        if (onSaved != null) onSaved.run();
                                        ExtPrefs.toastShort("已确认充电目标：" + name + " (UID:" + uid + ")");
                                    }
                                }
                            });
                        } catch (Throwable t) {
                            ExtPrefs.toastShort("UID 格式无效，请输入正整数");
                        }
                    }
                });

        final long myUid = xEab.uckb();
        if (myUid > 0L) {
            b.setNeutralButton("充给自己(" + myUid + ")", new DialogInterface.OnClickListener() {
                @Override
                public void onClick(DialogInterface d, int w) {
                    ExtPrefs.putString(ExtPrefs.KEY_AUTO_CHARGE_UID, String.valueOf(myUid));
                    ExtPrefs.putString(ExtPrefs.KEY_AUTO_CHARGE_UNAME, "自己");
                    ExtPrefs.putBoolean(ExtPrefs.KEY_AUTO_CHARGE_ENABLED, true);
                    if (onSaved != null) onSaved.run();
                    ExtPrefs.toastShort("已设置每月 5B 币自动充给自己 (UID:" + myUid + ")");
                }
            });
        }
        AlertDialog dialog = b.create();
        QjK.vuD(dialog, -1);
        dialog.show();
    }

    private static FrameLayout wrapEditText(Context ctx, EditText editText) {
        FrameLayout box = new FrameLayout(ctx);
        int padH = QjK.FWH(20);
        int padV = QjK.FWH(8);
        box.setPadding(padH, padV, padH, 0);
        box.addView(editText, new FrameLayout.LayoutParams(-1, -2));
        return box;
    }

    private static String formatAiSbModeLabel(String mode) {
        if (ExtPrefs.MODE_AI_SB_OFF.equals(mode)) return "当前：已关闭";
        if (ExtPrefs.MODE_AI_SB_ALWAYS.equals(mode)) return "当前：始终使用 AI 本地识别（跳过远程服务器）";
        return "当前：服务器无结果或故障时自动启用 AI 兜底";
    }

    private static String formatAiSbCategoriesLabel(String cats) {
        if ("sponsor".equals(cats)) return "仅商业赞助/恰饭 (sponsor)";
        if ("sponsor,selfpromo,interaction,intro,outro".equals(cats)) return "恰饭 + 推广 + 三连 + 片头 + 片尾";
        return "恰饭 + 无偿推广 + 三连提醒（推荐）";
    }

    private static String formatAiSbSummary() {
        return formatAiSbModeLabel(ExtPrefs.getAiSbMode()) + "（更多配置与 BV 测试在「空降助手」）";
    }

    private static String formatMtSummary() {
        return (ExtPrefs.isMtStreamEnabled() ? "已开启" : "已关闭")
                + " · " + ExtPrefs.getMtStreamThreads() + " 线程 · "
                + ExtPrefs.getMtStreamChunkKb() + " KB 分片（详细开关在「播放器定制」）";
    }

    private static String formatExtDlSummary() {
        return (ExtPrefs.isExternalDownloaderEnabled() ? "已开启" : "已关闭")
                + " · " + ExtPrefs.getExternalDownloaderPackage()
                + "（详细开关在「视频详情页定制」）";
    }

    private static String formatAutoChargeSummary() {
        return (ExtPrefs.isAutoChargeEnabled() ? "已开启" : "未开启")
                + " · " + formatAutoChargeUidText() + "（详细开关在「杂项」）";
    }

    private static String formatAutoChargeUidText() {
        long uid = ExtPrefs.getAutoChargeUid();
        if (uid <= 0L) return "未设置（点击输入目标 UP 主 UID）";
        String uname = ExtPrefs.getAutoChargeUname();
        return (uname != null && !uname.isEmpty()) ? (uname + " (UID: " + uid + ")") : ("UID: " + uid);
    }
}
