.class public final Lapp/revanced/bilibili/settings/fragments/CustomizePlayerFragment;
.super Lkofua/PLkb;
.source ""


# annotations
.annotation runtime Lkofua/OsB;
    prefsXmlName = "biliroaming_setting_customize_player"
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

    invoke-static {p0}, Lapp/revanced/bilibili/ext/SettingsUiInjector;->onCustomizePlayer(Lkofua/PLkb;)V

    .line 2
    .line 3
    .line 4
    const-string p1, "test_upos"

    .line 5
    .line 6
    invoke-virtual {p0, p1}, Lcom/bilibili/lib/ui/BasePreferenceFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    const/4 p2, 0x0

    .line 11
    if-eqz p1, :cond_14

    .line 12
    .line 13
    new-instance v0, Lkofua/oIn;

    .line 14
    .line 15
    invoke-direct {v0, p0, p2}, Lkofua/oIn;-><init>(Lapp/revanced/bilibili/settings/fragments/CustomizePlayerFragment;I)V

    .line 16
    .line 17
    .line 18
    invoke-static {p1, v0}, Lkofua/FGqb;->kDp(Landroidx/preference/Preference;Lkofua/oKf;)V

    .line 19
    .line 20
    .line 21
    :cond_14
    const-string p1, "default_speed"

    .line 22
    .line 23
    invoke-virtual {p0, p1}, Lcom/bilibili/lib/ui/BasePreferenceFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    if-eqz p1, :cond_25

    .line 28
    .line 29
    new-instance v0, Lkofua/oIn;

    .line 30
    .line 31
    const/4 v1, 0x1

    .line 32
    invoke-direct {v0, p0, v1}, Lkofua/oIn;-><init>(Lapp/revanced/bilibili/settings/fragments/CustomizePlayerFragment;I)V

    .line 33
    .line 34
    .line 35
    invoke-static {p1, v0}, Lkofua/FGqb;->kDp(Landroidx/preference/Preference;Lkofua/oKf;)V

    .line 36
    .line 37
    .line 38
    :cond_25
    const-string p1, "long_press_speed"

    .line 39
    .line 40
    invoke-virtual {p0, p1}, Lcom/bilibili/lib/ui/BasePreferenceFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    if-eqz p1, :cond_36

    .line 45
    .line 46
    new-instance v0, Lkofua/oIn;

    .line 47
    .line 48
    const/4 v1, 0x2

    .line 49
    invoke-direct {v0, p0, v1}, Lkofua/oIn;-><init>(Lapp/revanced/bilibili/settings/fragments/CustomizePlayerFragment;I)V

    .line 50
    .line 51
    .line 52
    invoke-static {p1, v0}, Lkofua/FGqb;->kDp(Landroidx/preference/Preference;Lkofua/oKf;)V

    .line 53
    .line 54
    .line 55
    :cond_36
    const-string p1, "override_speed"

    .line 56
    .line 57
    invoke-virtual {p0, p1}, Lcom/bilibili/lib/ui/BasePreferenceFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    .line 58
    .line 59
    .line 60
    move-result-object p1

    .line 61
    if-eqz p1, :cond_47

    .line 62
    .line 63
    new-instance v0, Lkofua/oIn;

    .line 64
    .line 65
    const/4 v1, 0x3

    .line 66
    invoke-direct {v0, p0, v1}, Lkofua/oIn;-><init>(Lapp/revanced/bilibili/settings/fragments/CustomizePlayerFragment;I)V

    .line 67
    .line 68
    .line 69
    invoke-static {p1, v0}, Lkofua/FGqb;->kDp(Landroidx/preference/Preference;Lkofua/oKf;)V

    .line 70
    .line 71
    .line 72
    :cond_47
    const-string p1, "custom_access_key"

    .line 73
    .line 74
    invoke-virtual {p0, p1}, Lcom/bilibili/lib/ui/BasePreferenceFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    .line 75
    .line 76
    .line 77
    move-result-object p1

    .line 78
    if-eqz p1, :cond_58

    .line 79
    .line 80
    new-instance v0, Lkofua/oIn;

    .line 81
    .line 82
    const/4 v1, 0x4

    .line 83
    invoke-direct {v0, p0, v1}, Lkofua/oIn;-><init>(Lapp/revanced/bilibili/settings/fragments/CustomizePlayerFragment;I)V

    .line 84
    .line 85
    .line 86
    invoke-static {p1, v0}, Lkofua/FGqb;->kDp(Landroidx/preference/Preference;Lkofua/oKf;)V

    .line 87
    .line 88
    .line 89
    :cond_58
    const-string p1, "category_unstable"

    .line 90
    .line 91
    invoke-virtual {p0, p1}, Lcom/bilibili/lib/ui/BasePreferenceFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    .line 92
    .line 93
    .line 94
    move-result-object p1

    .line 95
    if-eqz p1, :cond_63

    .line 96
    .line 97
    invoke-virtual {p1, p2}, Landroidx/preference/Preference;->setVisible(Z)V

    .line 98
    .line 99
    .line 100
    :cond_63
    sget-object p1, Lkofua/pyS;->DXL:Lkofua/huw;

    .line 101
    .line 102
    iget-object p1, p1, Lkofua/aud;->iHvb:Ljava/lang/String;

    .line 103
    .line 104
    sget-object p2, Lkofua/vldb;->JQF:Lkofua/vldb;

    .line 105
    .line 106
    new-instance v0, Lkofua/YJM;

    .line 107
    .line 108
    const/16 v1, 0xd

    .line 109
    .line 110
    invoke-direct {v0, v1}, Lkofua/YJM;-><init>(I)V

    .line 111
    .line 112
    .line 113
    invoke-virtual {p0, p1, p2, v0}, Lkofua/PLkb;->JQF(Ljava/lang/String;Lkofua/vldb;Lkofua/oKf;)V

    .line 114
    .line 115
    .line 116
    return-void
.end method

.method public final zyob(Z)V
    .registers 6

    .line 1
    if-eqz p1, :cond_5

    .line 2
    .line 3
    const-string v0, "biliroaming_long_press_speed_title"

    .line 4
    .line 5
    goto :goto_7

    .line 6
    :cond_5
    const-string v0, "biliroaming_default_speed_title"

    .line 7
    .line 8
    :goto_7
    if-eqz p1, :cond_c

    .line 9
    .line 10
    sget-object p1, Lkofua/pyS;->kDp:Lkofua/Iivb;

    .line 11
    .line 12
    goto :goto_e

    .line 13
    :cond_c
    sget-object p1, Lkofua/pyS;->XrF:Lkofua/Iivb;

    .line 14
    .line 15
    :goto_e
    new-instance v1, Landroid/widget/EditText;

    .line 16
    .line 17
    invoke-virtual {p0}, Lcom/bilibili/lib/ui/BasePreferenceFragment;->getContext()Landroid/content/Context;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    invoke-direct {v1, v2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 22
    .line 23
    .line 24
    const-string v2, "biliroaming_default_speed_hint"

    .line 25
    .line 26
    invoke-static {v2}, Lapp/revanced/bilibili/utils/Utils;->zIf(Ljava/lang/String;)Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v2

    .line 30
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    .line 31
    .line 32
    .line 33
    iget-object v2, p1, Lkofua/aud;->zIf:Ljava/lang/Object;

    .line 34
    .line 35
    iget-object v3, p1, Lkofua/aud;->JQF:Ljava/lang/Object;

    .line 36
    .line 37
    invoke-static {v2, v3}, Lkofua/IvH;->EtB(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    move-result v2

    .line 41
    const/4 v3, 0x0

    .line 42
    if-nez v2, :cond_2d

    .line 43
    .line 44
    move-object v2, p1

    .line 45
    goto :goto_2e

    .line 46
    :cond_2d
    move-object v2, v3

    .line 47
    :goto_2e
    if-eqz v2, :cond_3f

    .line 48
    .line 49
    invoke-virtual {v2}, Lkofua/aud;->iHvb()Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object v2

    .line 53
    check-cast v2, Ljava/lang/Number;

    .line 54
    .line 55
    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    .line 56
    .line 57
    .line 58
    move-result v2

    .line 59
    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v2

    .line 63
    goto :goto_40

    .line 64
    :cond_3f
    move-object v2, v3

    .line 65
    :goto_40
    if-nez v2, :cond_44

    .line 66
    .line 67
    const-string v2, ""

    .line 68
    .line 69
    :cond_44
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 70
    .line 71
    .line 72
    const/16 v2, 0x2002

    .line 73
    .line 74
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setInputType(I)V

    .line 75
    .line 76
    .line 77
    new-instance v2, Landroid/app/AlertDialog$Builder;

    .line 78
    .line 79
    invoke-virtual {p0}, Lcom/bilibili/lib/ui/BasePreferenceFragment;->getContext()Landroid/content/Context;

    .line 80
    .line 81
    .line 82
    move-result-object p0

    .line 83
    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 84
    .line 85
    .line 86
    invoke-static {v0}, Lapp/revanced/bilibili/utils/Utils;->zIf(Ljava/lang/String;)Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object p0

    .line 90
    invoke-virtual {v2, p0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 91
    .line 92
    .line 93
    move-result-object p0

    .line 94
    invoke-virtual {p0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 95
    .line 96
    .line 97
    move-result-object p0

    .line 98
    const v0, 0x104000a

    .line 99
    .line 100
    .line 101
    invoke-virtual {p0, v0, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 102
    .line 103
    .line 104
    move-result-object p0

    .line 105
    const/high16 v0, 0x1040000

    .line 106
    .line 107
    invoke-virtual {p0, v0, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 108
    .line 109
    .line 110
    move-result-object p0

    .line 111
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    .line 112
    .line 113
    .line 114
    move-result-object p0

    .line 115
    invoke-static {p0}, Lkofua/FGqb;->BTn(Landroid/app/AlertDialog;)V

    .line 116
    .line 117
    .line 118
    new-instance v0, Lkofua/Mfg;

    .line 119
    .line 120
    const/4 v2, 0x0

    .line 121
    invoke-direct {v0, p0, v1, p1, v2}, Lkofua/Mfg;-><init>(Landroid/app/AlertDialog;Landroid/widget/EditText;Ljava/lang/Object;I)V

    .line 122
    .line 123
    .line 124
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 125
    .line 126
    .line 127
    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    .line 128
    .line 129
    .line 130
    return-void
.end method
