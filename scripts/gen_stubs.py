#!/usr/bin/env python3
"""
Generates minimal compile-time Java stubs matching Bilibili 9.22.0 + BiliRoamingX 1.28.7.
Stubs are ONLY on javac -classpath and are NOT packaged into classes41.dex.
"""
import os
import sys

ROOT = sys.argv[1] if len(sys.argv) > 1 else "/root/workspace/biliroamingx-922/ext-stubs"

FILES = {
    "androidx/fragment/app/Fragment.java": """package androidx.fragment.app;
import android.content.Context;
import android.os.Bundle;
import android.view.View;
public class Fragment {
    public Context getContext() { return null; }
    public View getView() { return null; }
}
""",
    "androidx/preference/Preference.java": """package androidx.preference;
import android.content.Context;
import android.util.AttributeSet;
public class Preference {
    public Preference(Context context) {}
    public Preference(Context context, AttributeSet attrs) {}
    public Preference(Context context, AttributeSet attrs, int defStyleAttr) {}
    public void setKey(String key) {}
    public String getKey() { return null; }
    public void setTitle(CharSequence title) {}
    public void setSummary(CharSequence summary) {}
    public void setOrder(int order) {}
    public void setDefaultValue(Object defaultValue) {}
    public void setPersistent(boolean persistent) {}
    public void setVisible(boolean visible) {}
    public void setEnabled(boolean enabled) {}
    public void setFragment(String fragment) {}
    public void setLayoutResource(int layoutResId) {}
    public Context getContext() { return null; }
}
""",
    "androidx/preference/PreferenceGroup.java": """package androidx.preference;
import android.content.Context;
import android.util.AttributeSet;
public abstract class PreferenceGroup extends Preference {
    public PreferenceGroup(Context context) { super(context); }
    public PreferenceGroup(Context context, AttributeSet attrs) { super(context, attrs); }
    public PreferenceGroup(Context context, AttributeSet attrs, int defStyleAttr) { super(context, attrs, defStyleAttr); }
    public boolean addPreference(Preference preference) { return true; }
    public boolean removePreference(Preference preference) { return true; }
    public Preference findPreference(CharSequence key) { return null; }
    public int getPreferenceCount() { return 0; }
    public Preference getPreference(int index) { return null; }
}
""",
    "androidx/preference/PreferenceCategory.java": """package androidx.preference;
import android.content.Context;
import android.util.AttributeSet;
public class PreferenceCategory extends PreferenceGroup {
    public PreferenceCategory(Context context) { super(context); }
    public PreferenceCategory(Context context, AttributeSet attrs) { super(context, attrs); }
    public PreferenceCategory(Context context, AttributeSet attrs, int defStyleAttr) { super(context, attrs, defStyleAttr); }
}
""",
    "androidx/preference/PreferenceScreen.java": """package androidx.preference;
import android.content.Context;
import android.util.AttributeSet;
public final class PreferenceScreen extends PreferenceGroup {
    public PreferenceScreen(Context context, AttributeSet attrs) { super(context, attrs); }
}
""",
    "androidx/preference/TwoStatePreference.java": """package androidx.preference;
import android.content.Context;
import android.util.AttributeSet;
public abstract class TwoStatePreference extends Preference {
    public TwoStatePreference(Context context) { super(context); }
    public TwoStatePreference(Context context, AttributeSet attrs) { super(context, attrs); }
    public TwoStatePreference(Context context, AttributeSet attrs, int defStyleAttr) { super(context, attrs, defStyleAttr); }
    public void setChecked(boolean checked) {}
    public boolean isChecked() { return false; }
}
""",
    "androidx/preference/CheckBoxPreference.java": """package androidx.preference;
import android.content.Context;
import android.util.AttributeSet;
public class CheckBoxPreference extends TwoStatePreference {
    public CheckBoxPreference(Context context) { super(context); }
    public CheckBoxPreference(Context context, AttributeSet attrs) { super(context, attrs); }
}
""",
    "androidx/preference/SwitchPreferenceCompat.java": """package androidx.preference;
import android.content.Context;
import android.util.AttributeSet;
public class SwitchPreferenceCompat extends TwoStatePreference {
    public SwitchPreferenceCompat(Context context) { super(context); }
    public SwitchPreferenceCompat(Context context, AttributeSet attrs) { super(context, attrs); }
}
""",
    "androidx/preference/PreferenceFragmentCompat.java": """package androidx.preference;
import android.os.Bundle;
import androidx.fragment.app.Fragment;
public abstract class PreferenceFragmentCompat extends Fragment {
    public void onCreatePreferences(Bundle savedInstanceState, String rootKey) {}
    public PreferenceScreen getPreferenceScreen() { return null; }
    public <T extends Preference> T findPreference(CharSequence key) { return null; }
}
""",
    "com/bilibili/lib/ui/BasePreferenceFragment.java": """package com.bilibili.lib.ui;
import androidx.preference.PreferenceFragmentCompat;
public abstract class BasePreferenceFragment extends PreferenceFragmentCompat {}
""",
    "tv/danmaku/bili/widget/RadioButtonPreference.java": """package tv.danmaku.bili.widget;
import android.content.Context;
import android.util.AttributeSet;
import androidx.preference.CheckBoxPreference;
public class RadioButtonPreference extends CheckBoxPreference {
    public String b;
    public RadioButtonPreference(Context context) { super(context); }
    public RadioButtonPreference(Context context, AttributeSet attrs) { super(context, attrs); }
}
""",
    "tv/danmaku/bili/widget/RadioGroupPreference.java": """package tv.danmaku.bili.widget;
import android.content.Context;
import android.util.AttributeSet;
import androidx.preference.PreferenceCategory;
public class RadioGroupPreference extends PreferenceCategory {
    public RadioGroupPreference(Context context, AttributeSet attrs) { super(context, attrs); }
    public RadioButtonPreference findPreferenceByRadioValue(String value) { return null; }
    public boolean setRadioValue(String value) { return true; }
    public String getRadioValue() { return null; }
}
""",
    "tv/danmaku/bili/widget/preference/BLPreference.java": """package tv.danmaku.bili.widget.preference;
import android.content.Context;
import android.util.AttributeSet;
import androidx.preference.Preference;
public class BLPreference extends Preference {
    public BLPreference(Context context, AttributeSet attrs) { super(context, attrs); }
}
""",
    "tv/danmaku/bili/widget/preference/BLRadioGroupEntrancePreference.java": """package tv.danmaku.bili.widget.preference;
import android.content.Context;
import android.util.AttributeSet;
import java.util.Map;
public class BLRadioGroupEntrancePreference extends BLPreference {
    public BLRadioGroupEntrancePreference(Context context, AttributeSet attrs) { super(context, attrs); }
    public void setRadioEntryMap(Map<CharSequence, CharSequence> map) {}
    public void refresh() {}
}
""",
    "com/bilibili/app/comm/supermenu/core/IMenuItem.java": """package com.bilibili.app.comm.supermenu.core;
public interface IMenuItem {
    String getItemId();
}
""",
    "app/revanced/bilibili/utils/Utils.java": """package app.revanced.bilibili.utils;
import android.content.Context;
public class Utils {
    public static Context getContext() { return null; }
    public static boolean AFdb() { return true; }
    public static void BN(long delay, Runnable r) {}
    public static void strb(Runnable r) {}
    public static void jAJ(Runnable r) {}
    public static int kycb(String name, String type) { return 0; }
    public static String NNp(String name) { return ""; }
}
""",
    "app/revanced/bilibili/utils/Toasts.java": """package app.revanced.bilibili.utils;
public final class Toasts {
    public static final void show(String msg, int duration, int gravity) {}
}
""",
    "kofua/uNh.java": """package kofua;
import android.content.SharedPreferences;
import java.util.Map;
import java.util.Set;
public final class uNh implements SharedPreferences {
    public Map<String, ?> getAll() { return null; }
    public String getString(String k, String d) { return d; }
    public Set<String> getStringSet(String k, Set<String> d) { return d; }
    public int getInt(String k, int d) { return d; }
    public long getLong(String k, long d) { return d; }
    public float getFloat(String k, float d) { return d; }
    public boolean getBoolean(String k, boolean d) { return d; }
    public boolean contains(String k) { return false; }
    public Editor edit() { return null; }
    public void registerOnSharedPreferenceChangeListener(OnSharedPreferenceChangeListener l) {}
    public void unregisterOnSharedPreferenceChangeListener(OnSharedPreferenceChangeListener l) {}
}
""",
    "kofua/nNob.java": """package kofua;
public abstract class nNob {
    public static uNh Xxo;
    public final Object BN() { return null; }
}
""",
    "kofua/kCI.java": """package kofua;
public final class kCI extends nNob {}
""",
    "kofua/UXF.java": """package kofua;
public final class UXF extends nNob {}
""",
    "kofua/dnab.java": """package kofua;
public final class dnab extends nNob {}
""",
    "kofua/jnjb.java": """package kofua;
public final class jnjb {
    public static kCI eZX;
    public static kCI FWH;
    public static kCI DKw;
    public static UXF PJH;
}
""",
    "kofua/KqH.java": """package kofua;
public final class KqH {
    public static void trK(String msg) {}
    public static void Nygb(String msg) {}
}
""",
    "kofua/VAx.java": """package kofua;
public interface VAx {
    Object vuD(Object obj);
}
""",
    "kofua/QjK.java": """package kofua;
import android.app.Dialog;
import androidx.preference.Preference;
public final class QjK {
    public static final void vuD(Dialog d, int maxHeight) {}
    public static final void kwj(Preference p, VAx listener) {}
    public static final int FWH(int dp) { return dp; }
}
""",
    "kofua/MFY.java": """package kofua;
import com.bilibili.lib.ui.BasePreferenceFragment;
public abstract class MFY extends BasePreferenceFragment {}
""",
    "kofua/DBu.java": """package kofua;
import android.app.Activity;
import android.app.Application;
public abstract class DBu extends Application {
    public static synchronized Activity vuD() { return null; }
}
""",
    "kofua/Jcmb.java": """package kofua;
public final class Jcmb {
    public final Object BN;
    public final Object jAJ;
    public Jcmb(Object a, Object b) { this.BN = a; this.jAJ = b; }
}
""",
    "kofua/dHH.java": """package kofua;
public abstract class dHH {
    public static final Jcmb BN() { return null; }
    public static final String jAJ() { return null; }
}
""",
    "kofua/xEab.java": """package kofua;
public final class xEab {
    public static final long uckb() { return 0L; }
    public static final String NNp() { return ""; }
    public static final String kycb() { return ""; }
}
""",
    "kofua/bqQ.java": """package kofua;
import java.util.Map;
public final class bqQ {
    public static final bqQ uckb = new bqQ();
    public Map Zed(Map map) { return map; }
}
""",
    "kofua/VLC.java": """package kofua;
import com.bapis.bilibili.playershared.DashVideo;
import com.bapis.bilibili.playershared.Stream;
import java.util.List;
public final class VLC {
    public static final List<DashVideo> eZX(Stream s) { return null; }
}
""",
    "kofua/DGi.java": """package kofua;
public enum DGi {
    jAJ, eZX, vuD, kycb
}
""",
    "kofua/Dzs.java": """package kofua;
public enum Dzs {
    jAJ, eZX, vuD, kycb
}
""",
    "kofua/eJT.java": """package kofua;
public final class eJT {
    public String BN;
    public DGi jAJ;
    public String eZX;
    public String vuD;
    public String kycb;
    public String NNp;
    public Dzs FWH;
}
""",
    "kofua/fdqb.java": """package kofua;
import java.util.List;
public final class fdqb {
    public int BN;
    public String jAJ;
    public List<eJT> eZX;
}
""",
    "kofua/xbr.java": """package kofua;
public final class xbr {
    public fdqb BN;
    public boolean jAJ;
}
""",
    "kofua/xjlb.java": """package kofua;
public abstract class xjlb {
    public static xbr BN(String raw) { return null; }
}
""",
    "kofua/KRd.java": """package kofua;
public enum KRd {
    eZX, vuD, kycb, NNp, FWH
}
""",
    "kofua/lpg.java": """package kofua;
public enum lpg {
    vOX("sponsor"),
    SelfPromo("selfpromo"),
    Interaction("interaction"),
    strb("poi_highlight"),
    Intro("intro"),
    Outro("outro"),
    Preview("preview"),
    Padding("padding"),
    Filler("filler"),
    MusicOffTopic("music_offtopic"),
    PxV("unsubmitted");
    public final String BN;
    lpg(String key) { this.BN = key; }
    public final KRd BN() { return KRd.eZX; }
}
""",
    "kofua/aFeb.java": """package kofua;
public final class aFeb {
    public final int BN;
    public final int jAJ;
    public aFeb(int startMs, int endMs) { this.BN = startMs; this.jAJ = endMs; }
}
""",
    "kofua/bOg.java": """package kofua;
public final class bOg implements Comparable<bOg> {
    public final lpg BN;
    public final String jAJ;
    public final aFeb eZX;
    public final String vuD;
    public final double kycb;
    public final boolean NNp;
    public final long FWH;
    public final String uckb;
    public bOg(lpg cat, String actionType, aFeb seg, String uuid, double videoDur, boolean locked, long votes, String desc) {
        this.BN = cat; this.jAJ = actionType; this.eZX = seg; this.vuD = uuid;
        this.kycb = videoDur; this.NNp = locked; this.FWH = votes; this.uckb = desc;
    }
    @Override public int compareTo(bOg o) { return 0; }
}
""",
    "kofua/IQl.java": """package kofua;
import java.util.List;
public final class IQl {
    public final long BN;
    public final long jAJ;
    public volatile int eZX;
    public final List vuD;
    public IQl(long aid, long cid, int dur, List list) {
        this.BN = aid; this.jAJ = cid; this.eZX = dur; this.vuD = list;
    }
}
""",
    "com/bapis/bilibili/playershared/DashVideo.java": """package com.bapis.bilibili.playershared;
import java.util.List;
public class DashVideo {
    public String getBaseUrl() { return ""; }
    public void setBaseUrl(String s) {}
    public List<String> getBackupUrlList() { return null; }
    public void clearBackupUrl() {}
    public void addAllBackupUrl(Iterable<String> it) {}
}
""",
    "com/bapis/bilibili/playershared/ResponseUrl.java": """package com.bapis.bilibili.playershared;
import java.util.List;
public class ResponseUrl {
    public String getUrl() { return ""; }
    public void setUrl(String s) {}
    public List<String> getBackupUrlList() { return null; }
    public void clearBackupUrl() {}
    public void addAllBackupUrl(Iterable<String> it) {}
}
""",
    "com/bapis/bilibili/playershared/SegmentVideo.java": """package com.bapis.bilibili.playershared;
import java.util.List;
public class SegmentVideo {
    public List<ResponseUrl> getSegmentList() { return null; }
}
""",
    "com/bapis/bilibili/playershared/Stream.java": """package com.bapis.bilibili.playershared;
public class Stream {
    public boolean hasDashVideo() { return false; }
    public DashVideo getDashVideo() { return null; }
    public boolean hasSegmentVideo() { return false; }
    public SegmentVideo getSegmentVideo() { return null; }
}
""",
    "com/bapis/bilibili/playershared/DashItem.java": """package com.bapis.bilibili.playershared;
import java.util.List;
public class DashItem {
    public int getBandwidth() { return 0; }
    public String getBaseUrl() { return ""; }
    public void setBaseUrl(String s) {}
    public List<String> getBackupUrlList() { return null; }
    public void clearBackupUrl() {}
    public void addAllBackupUrl(Iterable<String> it) {}
}
""",
    "com/bapis/bilibili/playershared/StreamSolution.java": """package com.bapis.bilibili.playershared;
import java.util.List;
public class StreamSolution {
    public List<Stream> getStreamListList() { return null; }
}
""",
    "com/bapis/bilibili/playershared/DolbyItem.java": """package com.bapis.bilibili.playershared;
import java.util.List;
public class DolbyItem {
    public List<DashItem> getAudioList() { return null; }
}
""",
    "com/bapis/bilibili/playershared/LossLessItem.java": """package com.bapis.bilibili.playershared;
public class LossLessItem {
    public boolean hasAudio() { return false; }
    public DashItem getAudio() { return null; }
}
""",
    "com/bapis/bilibili/playershared/AIAudioItem.java": """package com.bapis.bilibili.playershared;
import java.util.List;
public class AIAudioItem {
    public List<DashItem> getAudioInfoList() { return null; }
}
""",
    "com/bapis/bilibili/playershared/AIAudio.java": """package com.bapis.bilibili.playershared;
import java.util.List;
public class AIAudio {
    public List<AIAudioItem> getAiAudioItemsList() { return null; }
}
""",
    "com/bapis/bilibili/playershared/VodInfo.java": """package com.bapis.bilibili.playershared;
import java.util.List;
import java.util.Map;
public class VodInfo {
    public List<Stream> getStreamListList() { return null; }
    public Map<String, StreamSolution> getSolutionMap() { return null; }
    public List<DashItem> getDashAudioList() { return null; }
    public boolean hasDolby() { return false; }
    public DolbyItem getDolby() { return null; }
    public boolean hasLossLessItem() { return false; }
    public LossLessItem getLossLessItem() { return null; }
    public boolean hasAiAudio() { return false; }
    public AIAudio getAiAudio() { return null; }
}
""",
    "com/bapis/bilibili/playershared/FragmentVideoInfo.java": """package com.bapis.bilibili.playershared;
public class FragmentVideoInfo {
    public boolean hasVodInfo() { return false; }
    public VodInfo getVodInfo() { return null; }
}
""",
    "com/bapis/bilibili/playershared/FragmentVideo.java": """package com.bapis.bilibili.playershared;
import java.util.List;
public class FragmentVideo {
    public List<FragmentVideoInfo> getVideosList() { return null; }
}
""",
    "com/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply.java": """package com.bapis.bilibili.app.playerunite.v1;
import com.bapis.bilibili.playershared.FragmentVideo;
import com.bapis.bilibili.playershared.VodInfo;
public class PlayViewUniteReply {
    public boolean hasVodInfo() { return false; }
    public VodInfo getVodInfo() { return null; }
    public boolean hasFragmentVideo() { return false; }
    public FragmentVideo getFragmentVideo() { return null; }
}
""",
    "com/bapis/bilibili/app/playurl/v1/DashVideo.java": """package com.bapis.bilibili.app.playurl.v1;
import java.util.List;
public class DashVideo {
    public String getBaseUrl() { return ""; }
    public void setBaseUrl(String s) {}
    public List<String> getBackupUrlList() { return null; }
    public void clearBackupUrl() {}
    public void addAllBackupUrl(Iterable<String> it) {}
}
""",
    "com/bapis/bilibili/app/playurl/v1/ResponseUrl.java": """package com.bapis.bilibili.app.playurl.v1;
import java.util.List;
public class ResponseUrl {
    public String getUrl() { return ""; }
    public void setUrl(String s) {}
    public List<String> getBackupUrlList() { return null; }
    public void clearBackupUrl() {}
    public void addAllBackupUrl(Iterable<String> it) {}
}
""",
    "com/bapis/bilibili/app/playurl/v1/SegmentVideo.java": """package com.bapis.bilibili.app.playurl.v1;
import java.util.List;
public class SegmentVideo {
    public List<ResponseUrl> getSegmentList() { return null; }
}
""",
    "com/bapis/bilibili/app/playurl/v1/Stream.java": """package com.bapis.bilibili.app.playurl.v1;
public class Stream {
    public boolean hasDashVideo() { return false; }
    public DashVideo getDashVideo() { return null; }
    public boolean hasSegmentVideo() { return false; }
    public SegmentVideo getSegmentVideo() { return null; }
}
""",
    "com/bapis/bilibili/app/playurl/v1/DashItem.java": """package com.bapis.bilibili.app.playurl.v1;
import java.util.List;
public class DashItem {
    public int getBandwidth() { return 0; }
    public String getBaseUrl() { return ""; }
    public void setBaseUrl(String s) {}
    public List<String> getBackupUrlList() { return null; }
    public void clearBackupUrl() {}
    public void addAllBackupUrl(Iterable<String> it) {}
}
""",
    "com/bapis/bilibili/app/playurl/v1/VideoInfo.java": """package com.bapis.bilibili.app.playurl.v1;
import java.util.List;
public class VideoInfo {
    public List<Stream> getStreamListList() { return null; }
    public List<DashItem> getDashAudioList() { return null; }
}
""",
    "com/bapis/bilibili/app/playurl/v1/PlayViewReply.java": """package com.bapis.bilibili.app.playurl.v1;
public class PlayViewReply {
    public boolean hasVideoInfo() { return false; }
    public VideoInfo getVideoInfo() { return null; }
}
""",
    "com/bapis/bilibili/subtitle/SubtitleItem.java": """package com.bapis.bilibili.subtitle;
public class SubtitleItem {
    public String getLan() { return ""; }
    public String getSubtitleUrl() { return ""; }
}
""",
    "com/bapis/bilibili/subtitle/VideoSubtitle.java": """package com.bapis.bilibili.subtitle;
import java.util.List;
public class VideoSubtitle {
    public List<SubtitleItem> getSubtitlesList() { return null; }
}
""",
    "com/bapis/bilibili/subtitle/SubtitleViewReply.java": """package com.bapis.bilibili.subtitle;
public class SubtitleViewReply {
    public boolean hasSubtitle() { return false; }
    public VideoSubtitle getSubtitle() { return null; }
}
""",
}

for rel, content in FILES.items():
    p = os.path.join(ROOT, rel)
    os.makedirs(os.path.dirname(p), exist_ok=True)
    with open(p, "w", encoding="utf-8") as f:
        f.write(content)
print(f"Wrote {len(FILES)} stub files to {ROOT}")
