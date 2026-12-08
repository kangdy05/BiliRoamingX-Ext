.class public final Lapp/revanced/bilibili/settings/fragments/BiliRoamingSettingsFragment;
.super Lkofua/PLkb;
.source ""


# annotations
.annotation runtime Lkofua/OsB;
    prefsXmlName = "biliroaming_settings"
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
.method public final onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 1
    invoke-super {p0, p1}, Lkofua/PLkb;->onCreate(Landroid/os/Bundle;)V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lkofua/PLkb;->bBjb()Z

    .line 5
    .line 6
    .line 7
    move-result p1

    .line 8
    if-nez p1, :cond_1a

    .line 9
    .line 10
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    check-cast p0, Landroid/app/Activity;

    .line 15
    .line 16
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    if-eqz p0, :cond_1a

    .line 21
    .line 22
    const/16 p1, 0x2000

    .line 23
    .line 24
    invoke-virtual {p0, p1}, Landroid/view/Window;->addFlags(I)V

    .line 25
    .line 26
    .line 27
    :cond_1a
    return-void
.end method

.method public final onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V
    .registers 4

    .line 1
    invoke-super {p0, p1, p2}, Lkofua/PLkb;->onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V

    invoke-static {p0}, Lapp/revanced/bilibili/ext/SettingsUiInjector;->onBiliRoamingSettings(Lkofua/PLkb;)V

    .line 2
    .line 3
    .line 4
    const-string p1, "reboot"

    .line 5
    .line 6
    invoke-virtual {p0, p1}, Lcom/bilibili/lib/ui/BasePreferenceFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    if-eqz p1, :cond_15

    .line 11
    .line 12
    new-instance p2, Lkofua/rim;

    .line 13
    .line 14
    const/16 v0, 0x16

    .line 15
    .line 16
    invoke-direct {p2, v0}, Lkofua/rim;-><init>(I)V

    .line 17
    .line 18
    .line 19
    invoke-static {p1, p2}, Lkofua/FGqb;->kDp(Landroidx/preference/Preference;Lkofua/oKf;)V

    .line 20
    .line 21
    .line 22
    :cond_15
    const-string p1, "hidden_features_group"

    .line 23
    .line 24
    invoke-virtual {p0, p1}, Lcom/bilibili/lib/ui/BasePreferenceFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    if-eqz p0, :cond_21

    .line 29
    .line 30
    const/4 p1, 0x0

    .line 31
    invoke-virtual {p0, p1}, Landroidx/preference/Preference;->setVisible(Z)V

    .line 32
    .line 33
    .line 34
    :cond_21
    return-void
.end method

.method public final onDestroy()V
    .registers 2

    .line 1
    sget-object v0, Lkofua/BsC;->iHvb:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 4
    .line 5
    .line 6
    invoke-super {p0}, Lkofua/PLkb;->onDestroy()V

    .line 7
    .line 8
    .line 9
    return-void
.end method
