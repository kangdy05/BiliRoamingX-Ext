.class public final Lapp/revanced/bilibili/settings/fragments/SubtitleTranslateServerFragment;
.super Lkofua/PLkb;
.source ""


# annotations
.annotation runtime Lkofua/OsB;
    prefsXmlName = "biliroaming_setting_subtitle_translate_server"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Lkofua/PLkb;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public final onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V
    .registers 3

    invoke-super {p0, p1, p2}, Lkofua/PLkb;->onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V

    invoke-static {p0}, Lapp/revanced/bilibili/ext/SettingsUiInjector;->onSubtitleTranslateServer(Lkofua/PLkb;)V

    return-void
.end method
