.class public final Lapp/revanced/bilibili/settings/fragments/CustomizeVideoDetailFragment;
.super Lkofua/PLkb;
.source ""


# annotations
.annotation runtime Lkofua/OsB;
    prefsXmlName = "biliroaming_setting_customize_video_detail"
.end annotation


# static fields
.field public static final synthetic YHab:I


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
    .registers 5

    .line 1
    invoke-super {p0, p1, p2}, Lkofua/PLkb;->onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V

    invoke-static {p0}, Lapp/revanced/bilibili/ext/SettingsUiInjector;->onCustomizeVideoDetail(Lkofua/PLkb;)V

    .line 2
    .line 3
    .line 4
    sget-object p1, Lkofua/pyS;->lRs:Lkofua/huw;

    .line 5
    .line 6
    iget-object p1, p1, Lkofua/aud;->iHvb:Ljava/lang/String;

    .line 7
    .line 8
    sget-object p2, Lkofua/vldb;->bitb:Lkofua/vldb;

    .line 9
    .line 10
    new-instance v0, Lkofua/YJM;

    .line 11
    .line 12
    const/16 v1, 0x10

    .line 13
    .line 14
    invoke-direct {v0, v1}, Lkofua/YJM;-><init>(I)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0, p1, p2, v0}, Lkofua/PLkb;->JQF(Ljava/lang/String;Lkofua/vldb;Lkofua/oKf;)V

    .line 18
    .line 19
    .line 20
    return-void
.end method
