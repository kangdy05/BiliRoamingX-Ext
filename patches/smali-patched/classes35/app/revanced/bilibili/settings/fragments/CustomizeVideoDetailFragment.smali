.class public final Lapp/revanced/bilibili/settings/fragments/CustomizeVideoDetailFragment;
.super Lkofua/MFY;
.source ""


# annotations
.annotation runtime Lkofua/BUsb;
    prefsXmlName = "biliroaming_setting_customize_video_detail"
.end annotation


# static fields
.field public static final synthetic trK:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Lkofua/MFY;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public final onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V
    .registers 5

    .line 1
    invoke-super {p0, p1, p2}, Lkofua/MFY;->onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    sget-object p1, Lkofua/jnjb;->uGdb:Lkofua/dnab;

    .line 5
    .line 6
    iget-object p1, p1, Lkofua/nNob;->BN:Ljava/lang/String;

    .line 7
    .line 8
    sget-object p2, Lkofua/XSo;->vuD:Lkofua/XSo;

    .line 9
    .line 10
    new-instance v0, Lkofua/lDT;

    .line 11
    .line 12
    const/16 v1, 0xc

    .line 13
    .line 14
    invoke-direct {v0, v1}, Lkofua/lDT;-><init>(I)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0, p1, p2, v0}, Lkofua/MFY;->jAJ(Ljava/lang/String;Lkofua/XSo;Lkofua/VAx;)V

    invoke-static {p0}, Lapp/revanced/bilibili/ext/SettingsUiInjector;->onCustomizeVideoDetail(Lkofua/MFY;)V

    .line 18
    .line 19
    .line 20
    return-void
.end method
