#!/usr/bin/env python3
import argparse
import os

_parser = argparse.ArgumentParser(description="Generate compile-time stubs for BiliRoamingX ext-src")
_parser.add_argument("--work", default=".", help="Build workspace directory (writes <work>/ext-stubs)")
_parser.add_argument("--apk", default="", help="(Unused, accepted for build.sh compatibility)")
_args = _parser.parse_args()
ROOT = os.path.join(_args.work, "ext-stubs")

FILES = {
    "androidx/fragment/app/Fragment.java": """package androidx.fragment.app;
import android.content.Context;
import android.os.Bundle;
import android.view.View;
public class Fragment {
    public Context getContext() { return null; }
    public Context requireContext() { return null; }
    public View getView() { return null; }
    public Bundle getArguments() { return null; }
}
""",
    "androidx/preference/Preference.java": """package androidx.preference;
import android.content.Context;
import android.content.SharedPreferences;
import android.util.AttributeSet;
public class Preference implements Comparable<Preference> {
    public Preference(Context context) {}
    public Preference(Context context, AttributeSet attrs) {}
    public Preference(Context context, AttributeSet attrs, int defStyleAttr) {}
    public Context getContext() { return null; }
    public void setKey(String key) {}
    public String getKey() { return null; }
    public void setTitle(CharSequence title) {}
    public CharSequence getTitle() { return null; }
    public void setSummary(CharSequence summary) {}
    public CharSequence getSummary() { return null; }
    public void setDefaultValue(Object defaultValue) {}
    public void setDependency(String dependencyKey) {}
    public void setFragment(String fragment) {}
    public String getFragment() { return null; }
    public void setOrder(int order) {}
    public int getOrder() { return 0; }
    public void setPersistent(boolean persistent) {}
    public void setEnabled(boolean enabled) {}
    public void setVisible(boolean visible) {}
    public void setLayoutResource(int layoutResId) {}
    public void setIconSpaceReserved(boolean iconSpaceReserved) {}
    public SharedPreferences getSharedPreferences() { return null; }
    @Override public int compareTo(Preference other) { return 0; }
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
    "androidx/preference/SwitchPreferenceCompat.java": """package androidx.preference;
import android.content.Context;
import android.util.AttributeSet;
public class SwitchPreferenceCompat extends TwoStatePreference {
    public SwitchPreferenceCompat(Context context) { super(context); }
    public SwitchPreferenceCompat(Context context, AttributeSet attrs) { super(context, attrs); }
    public SwitchPreferenceCompat(Context context, AttributeSet attrs, int defStyleAttr) { super(context, attrs, defStyleAttr); }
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
    "androidx/preference/PreferenceFragmentCompat.java": """package androidx.preference;
import androidx.fragment.app.Fragment;
import android.os.Bundle;
public abstract class PreferenceFragmentCompat extends Fragment {
    public Preference findPreference(CharSequence key) { return null; }
    public PreferenceScreen getPreferenceScreen() { return null; }
    public abstract void onCreatePreferences(Bundle savedInstanceState, String rootKey);
}
""",
    "com/bilibili/lib/ui/BasePreferenceFragment.java": """package com.bilibili.lib.ui;
import androidx.preference.PreferenceFragmentCompat;
public abstract class BasePreferenceFragment extends PreferenceFragmentCompat {}
""",
    "tv/danmaku/bili/widget/RadioButtonPreference.java": """package tv.danmaku.bili.widget;
import android.content.Context;
import androidx.preference.CheckBoxPreference;
public class RadioButtonPreference extends CheckBoxPreference {
    public String c;
    public RadioButtonPreference(Context context) { super(context); }
}
""",
    "tv/danmaku/bili/widget/RadioGroupPreference.java": """package tv.danmaku.bili.widget;
import android.content.Context;
import android.util.AttributeSet;
import androidx.preference.PreferenceCategory;
public class RadioGroupPreference extends PreferenceCategory {
    public RadioGroupPreference(Context context, AttributeSet attrs) { super(context, attrs); }
    public RadioButtonPreference findPreferenceByRadioValue(String val) { return null; }
    public String getRadioValue() { return null; }
    public boolean setRadioValue(String val) { return false; }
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
    public static int BTn(String name, String type) { return 0; }
    public static String zIf(String name) { return ""; }
    public static String moL(String name, Object... args) { return ""; }
    public static void JQF(Runnable r) {}
    public static void iHvb(long delayMs, Runnable r) {}
    public static void XrF(Runnable r) {}
    public static void knfb(long delayMs, Runnable r) {}
    public static boolean AhW() { return true; }
}
""",
    "app/revanced/bilibili/utils/Toasts.java": """package app.revanced.bilibili.utils;
import android.content.Context;
public class Toasts {
    public static void show(String msg, int duration, int gravity) {}
    public static void show(Context ctx, String msg, int duration, int gravity) {}
    public static void BTn(String resName, Object[] args, int gravity) {}
}
""",
    "kofua/oKf.java": """package kofua;
public interface oKf {
    Object bitb(Object obj);
}
""",
    "kofua/CEI.java": """package kofua;
import android.content.SharedPreferences;
public abstract class CEI implements SharedPreferences {}
""",
    "kofua/aud.java": """package kofua;
public abstract class aud {
    public static final CEI evr = null;
    public Object iHvb() { return null; }
    public void bitb(Object v) {}
}
""",
    "kofua/xmu.java": """package kofua;
public final class xmu extends aud {}
""",
    "kofua/huw.java": """package kofua;
public final class huw extends aud {}
""",
    "kofua/pyS.java": """package kofua;
public final class pyS {
    public static final huw iHvb = null;
    public static final xmu KHF = null;
    public static final xmu moL = null;
    public static final xmu Qsbb = null;
}
""",
    "kofua/joS.java": """package kofua;
public final class joS {
    public static void hLrb(String msg) {}
    public static void YHab(String msg) {}
}
""",
    "kofua/FGqb.java": """package kofua;
import android.app.Dialog;
import androidx.preference.Preference;
public final class FGqb {
    public static void kDp(Preference pref, oKf listener) {}
    public static void bitb(Dialog dialog, int height) {}
    public static int moL(int dp) { return dp; }
}
""",
    "kofua/PLkb.java": """package kofua;
import com.bilibili.lib.ui.BasePreferenceFragment;
public abstract class PLkb extends BasePreferenceFragment {}
""",
    "kofua/VIO.java": """package kofua;
import android.app.Activity;
public abstract class VIO {
    public static Activity bitb() { return null; }
}
""",
    "kofua/Vlw.java": """package kofua;
public final class Vlw {
    public final Object iHvb;
    public final Object JQF;
    public Vlw(Object a, Object b) { this.iHvb = a; this.JQF = b; }
}
""",
    "kofua/NYib.java": """package kofua;
public abstract class NYib {
    public static String JQF() { return null; }
    public static Vlw iHvb() { return null; }
}
""",
    "kofua/saX.java": """package kofua;
public final class saX {
    public static long bBjb() { return 0L; }
    public static String bitb() { return ""; }
    public static String zIf() { return ""; }
    public static String BTn() { return ""; }
    public static boolean evr() { return false; }
}
""",
    "kofua/kxob.java": """package kofua;
public enum kxob {
    JQF, KHF, bitb, BTn
}
""",
    "kofua/Jhj.java": """package kofua;
public enum Jhj {
    JQF, KHF, bitb, BTn
}
""",
    "kofua/tNV.java": """package kofua;
public final class tNV {
    public final Jhj iHvb;
    public final String JQF;
    public final String KHF;
    public final String bitb;
    public final kxob BTn;
    public tNV(Jhj a, String b, String c, String d, kxob e) {
        this.iHvb = a; this.JQF = b; this.KHF = c; this.bitb = d; this.BTn = e;
    }
}
""",
    "kofua/Lhv.java": """package kofua;
public final class Lhv {
    public static tNV iHvb() { return null; }
}
""",
    "kofua/Uyu.java": """package kofua;
public final class Uyu {
    public final String iHvb = "";
    public final Jhj JQF = null;
    public final String KHF = "";
    public final String bitb = "";
    public final String BTn = "";
    public final String zIf = "";
    public final kxob moL = null;
}
""",
    "kofua/fTeb.java": """package kofua;
import java.util.List;
public final class fTeb {
    public final int iHvb = 1;
    public final String JQF = "";
    public final List<Uyu> KHF = null;
}
""",
    "kofua/Zbrb.java": """package kofua;
public final class Zbrb {
    public final fTeb iHvb = null;
    public final boolean JQF = false;
}
""",
    "kofua/wro.java": """package kofua;
public abstract class wro {
    public static Zbrb iHvb(String s) { return null; }
}
""",
    "kofua/UdY.java": """package kofua;
import com.bapis.bilibili.playershared.DashVideo;
import com.bapis.bilibili.playershared.Stream;
import java.util.List;
public final class UdY {
    public static List<DashVideo> moL(Stream stream) { return null; }
}
""",
    "com/bapis/bilibili/playershared/DashVideo.java": """package com.bapis.bilibili.playershared;
import java.util.List;
public final class DashVideo {
    public String getBaseUrl() { return ""; }
    public void setBaseUrl(String url) {}
    public List<String> getBackupUrlList() { return null; }
    public void clearBackupUrl() {}
    public void addAllBackupUrl(Iterable<String> urls) {}
}
""",
    "com/bapis/bilibili/playershared/DashItem.java": """package com.bapis.bilibili.playershared;
import java.util.List;
public final class DashItem {
    public String getBaseUrl() { return ""; }
    public void setBaseUrl(String url) {}
    public List<String> getBackupUrlList() { return null; }
    public void clearBackupUrl() {}
    public void addAllBackupUrl(Iterable<String> urls) {}
    public int getBandwidth() { return 0; }
}
""",
    "com/bapis/bilibili/playershared/ResponseUrl.java": """package com.bapis.bilibili.playershared;
import java.util.List;
public final class ResponseUrl {
    public String getUrl() { return ""; }
    public void setUrl(String url) {}
    public List<String> getBackupUrlList() { return null; }
    public void clearBackupUrl() {}
    public void addAllBackupUrl(Iterable<String> urls) {}
}
""",
    "com/bapis/bilibili/playershared/SegmentVideo.java": """package com.bapis.bilibili.playershared;
import java.util.List;
public final class SegmentVideo {
    public List<ResponseUrl> getSegmentList() { return null; }
}
""",
    "com/bapis/bilibili/playershared/Stream.java": """package com.bapis.bilibili.playershared;
public final class Stream {
    public boolean hasDashVideo() { return false; }
    public DashVideo getDashVideo() { return null; }
    public boolean hasSegmentVideo() { return false; }
    public SegmentVideo getSegmentVideo() { return null; }
}
""",
    "com/bapis/bilibili/playershared/VodInfo.java": """package com.bapis.bilibili.playershared;
import java.util.List;
public final class VodInfo {
    public List<Stream> getStreamListList() { return null; }
    public List<DashItem> getDashAudioList() { return null; }
}
""",
    "com/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply.java": """package com.bapis.bilibili.app.playerunite.v1;
import com.bapis.bilibili.playershared.VodInfo;
public final class PlayViewUniteReply {
    public boolean hasVodInfo() { return false; }
    public VodInfo getVodInfo() { return null; }
}
""",
    "com/bapis/bilibili/app/playurl/v1/DashVideo.java": """package com.bapis.bilibili.app.playurl.v1;
import java.util.List;
public final class DashVideo {
    public String getBaseUrl() { return ""; }
    public void setBaseUrl(String url) {}
    public List<String> getBackupUrlList() { return null; }
    public void clearBackupUrl() {}
    public void addAllBackupUrl(Iterable<String> urls) {}
    public int getBandwidth() { return 0; }
}
""",
    "com/bapis/bilibili/app/playurl/v1/DashItem.java": """package com.bapis.bilibili.app.playurl.v1;
import java.util.List;
public final class DashItem {
    public String getBaseUrl() { return ""; }
    public void setBaseUrl(String url) {}
    public List<String> getBackupUrlList() { return null; }
    public void clearBackupUrl() {}
    public void addAllBackupUrl(Iterable<String> urls) {}
    public int getBandwidth() { return 0; }
}
""",
    "com/bapis/bilibili/app/playurl/v1/ResponseUrl.java": """package com.bapis.bilibili.app.playurl.v1;
import java.util.List;
public final class ResponseUrl {
    public String getUrl() { return ""; }
    public void setUrl(String url) {}
    public List<String> getBackupUrlList() { return null; }
    public void clearBackupUrl() {}
    public void addAllBackupUrl(Iterable<String> urls) {}
}
""",
    "com/bapis/bilibili/app/playurl/v1/SegmentVideo.java": """package com.bapis.bilibili.app.playurl.v1;
import java.util.List;
public final class SegmentVideo {
    public List<ResponseUrl> getSegmentList() { return null; }
}
""",
    "com/bapis/bilibili/app/playurl/v1/Stream.java": """package com.bapis.bilibili.app.playurl.v1;
public final class Stream {
    public boolean hasDashVideo() { return false; }
    public DashVideo getDashVideo() { return null; }
    public boolean hasSegmentVideo() { return false; }
    public SegmentVideo getSegmentVideo() { return null; }
}
""",
    "com/bapis/bilibili/app/playurl/v1/VideoInfo.java": """package com.bapis.bilibili.app.playurl.v1;
import java.util.List;
public final class VideoInfo {
    public List<Stream> getStreamListList() { return null; }
    public List<DashItem> getDashAudioList() { return null; }
}
""",
    "com/bapis/bilibili/app/playurl/v1/PlayViewReply.java": """package com.bapis.bilibili.app.playurl.v1;
public final class PlayViewReply {
    public boolean hasVideoInfo() { return false; }
    public VideoInfo getVideoInfo() { return null; }
}
""",
    "com/bapis/bilibili/subtitle/SubtitleItem.java": """package com.bapis.bilibili.subtitle;
public final class SubtitleItem {
    public long getId() { return 0L; }
    public String getLan() { return ""; }
    public String getLanDoc() { return ""; }
    public String getSubtitleUrl() { return ""; }
    public void setId(long id) {}
    public void setIdStr(String idStr) {}
    public void setLan(String lan) {}
    public void setLanDoc(String lanDoc) {}
    public void setLanDocBrief(String lanDocBrief) {}
    public void setSubtitleUrl(String url) {}
}
""",
}

for rel, content in FILES.items():
    p = os.path.join(ROOT, rel)
    os.makedirs(os.path.dirname(p), exist_ok=True)
    with open(p, "w", encoding="utf-8") as f:
        f.write(content)
print(f"Wrote {len(FILES)} stub files.")
