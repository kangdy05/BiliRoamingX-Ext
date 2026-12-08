.class public final Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;
.super Lkofua/MFY;
.source ""


# annotations
.annotation runtime Lkofua/BUsb;
    prefsXmlName = "biliroaming_setting_sponsor"
.end annotation


# static fields
.field public static final synthetic GMY:I


# instance fields
.field public CVm:I

.field public trK:Landroidx/preference/PreferenceCategory;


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

.method public static final CVm(Landroidx/preference/Preference;Ljava/util/ArrayList;)V
    .registers 4

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 3
    .line 4
    .line 5
    move-result-object v0

    .line 6
    const/4 v1, 0x1

    .line 7
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    filled-new-array {v0, p1}, [Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    const/4 v0, 0x2

    .line 16
    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    const-string v0, "biliroaming_sb_server_status_summary"

    .line 21
    .line 22
    invoke-static {v0, p1}, Lapp/revanced/bilibili/utils/Utils;->FWH(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    const/16 v0, 0x3f

    .line 27
    .line 28
    invoke-static {p1, v0}, Landroid/text/Html;->fromHtml(Ljava/lang/String;I)Landroid/text/Spanned;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    invoke-virtual {p0, p1}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 33
    .line 34
    .line 35
    return-void
.end method

.method public static Nygb(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;Ljava/lang/String;Ljava/lang/String;Lkofua/nNob;I)Landroidx/preference/PreferenceCategory;
    .registers 6

    .line 1
    and-int/lit8 v0, p4, 0x2

    .line 2
    .line 3
    if-eqz v0, :cond_6

    .line 4
    .line 5
    const-string p2, ""

    .line 6
    .line 7
    :cond_6
    and-int/lit8 p4, p4, 0x8

    .line 8
    .line 9
    if-eqz p4, :cond_b

    .line 10
    .line 11
    const/4 p3, 0x0

    .line 12
    :cond_b
    new-instance p4, Landroidx/preference/PreferenceCategory;

    .line 13
    .line 14
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-direct {p4, v0}, Landroidx/preference/PreferenceCategory;-><init>(Landroid/content/Context;)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {p4, p1}, Landroidx/preference/PreferenceCategory;->setKey(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    .line 25
    .line 26
    .line 27
    move-result p1

    .line 28
    if-lez p1, :cond_2f

    .line 29
    .line 30
    invoke-static {p2}, Lapp/revanced/bilibili/utils/Utils;->NNp(Ljava/lang/String;)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    invoke-virtual {p4, p1}, Landroidx/preference/PreferenceCategory;->setTitle(Ljava/lang/CharSequence;)V

    .line 35
    .line 36
    .line 37
    const-string p1, "layout"

    .line 38
    .line 39
    const-string p2, "bili_app_layout_preference_category_title"

    .line 40
    .line 41
    invoke-static {p2, p1}, Lapp/revanced/bilibili/utils/Utils;->kycb(Ljava/lang/String;Ljava/lang/String;)I

    .line 42
    .line 43
    .line 44
    move-result p1

    .line 45
    invoke-virtual {p4, p1}, Landroidx/preference/PreferenceCategory;->setLayoutResource(I)V

    .line 46
    .line 47
    .line 48
    :cond_2f
    invoke-virtual {p0}, Lcom/bilibili/lib/ui/BasePreferenceFragment;->getPreferenceScreen()Landroidx/preference/PreferenceScreen;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    invoke-virtual {p0, p4}, Landroidx/preference/PreferenceScreen;->addPreference(Landroidx/preference/Preference;)Z

    .line 53
    .line 54
    .line 55
    if-eqz p3, :cond_3d

    .line 56
    .line 57
    iget-object p0, p3, Lkofua/nNob;->BN:Ljava/lang/String;

    .line 58
    .line 59
    invoke-virtual {p4, p0}, Landroidx/preference/PreferenceCategory;->setDependency(Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    :cond_3d
    return-object p4
.end method

.method public static Zed(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;Lkofua/nNob;Ljava/lang/String;Ljava/lang/String;)Landroidx/preference/SwitchPreferenceCompat;
    .registers 5

    .line 1
    new-instance v0, Landroidx/preference/SwitchPreferenceCompat;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-direct {v0, p0}, Landroidx/preference/SwitchPreferenceCompat;-><init>(Landroid/content/Context;)V

    .line 8
    .line 9
    .line 10
    iget-object p0, p1, Lkofua/nNob;->BN:Ljava/lang/String;

    .line 11
    .line 12
    invoke-virtual {v0, p0}, Landroidx/preference/SwitchPreferenceCompat;->setKey(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    invoke-static {p2}, Lapp/revanced/bilibili/utils/Utils;->NNp(Ljava/lang/String;)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    invoke-virtual {v0, p0}, Landroidx/preference/SwitchPreferenceCompat;->setTitle(Ljava/lang/CharSequence;)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    .line 23
    .line 24
    .line 25
    move-result p0

    .line 26
    if-lez p0, :cond_22

    .line 27
    .line 28
    invoke-static {p3}, Lapp/revanced/bilibili/utils/Utils;->NNp(Ljava/lang/String;)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    invoke-virtual {v0, p0}, Landroidx/preference/SwitchPreferenceCompat;->setSummary(Ljava/lang/CharSequence;)V

    .line 33
    .line 34
    .line 35
    :cond_22
    iget-object p0, p1, Lkofua/nNob;->jAJ:Ljava/lang/Object;

    .line 36
    .line 37
    invoke-virtual {v0, p0}, Landroidx/preference/SwitchPreferenceCompat;->setDefaultValue(Ljava/lang/Object;)V

    .line 38
    .line 39
    .line 40
    return-object v0
.end method

.method public static final vOX(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;Z)Landroidx/preference/Preference;
    .registers 7

    .line 1
    if-eqz p1, :cond_5

    .line 2
    .line 3
    sget-object v0, Lkofua/jnjb;->oFe:Lkofua/kCI;

    .line 4
    .line 5
    goto :goto_7

    .line 6
    :cond_5
    sget-object v0, Lkofua/jnjb;->udd:Lkofua/kCI;

    .line 7
    .line 8
    :goto_7
    if-eqz p1, :cond_c

    .line 9
    .line 10
    const-string v1, "biliroaming_sb_backup_server"

    .line 11
    .line 12
    goto :goto_e

    .line 13
    :cond_c
    const-string v1, "biliroaming_sb_server"

    .line 14
    .line 15
    :goto_e
    iget-object v2, v0, Lkofua/nNob;->BN:Ljava/lang/String;

    .line 16
    .line 17
    new-instance v3, Ljava/lang/StringBuilder;

    .line 18
    .line 19
    const-string v4, "pref_"

    .line 20
    .line 21
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    const-string v3, "_title"

    .line 32
    .line 33
    invoke-virtual {v1, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v3

    .line 37
    const-string v4, "_summary"

    .line 38
    .line 39
    invoke-virtual {v1, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v1

    .line 43
    new-instance v4, Lkofua/qLU;

    .line 44
    .line 45
    invoke-direct {v4, p0, v0, p1}, Lkofua/qLU;-><init>(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;Lkofua/kCI;Z)V

    .line 46
    .line 47
    .line 48
    invoke-static {p0, v2, v3, v1, v4}, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->zHq(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkofua/VAx;)Landroidx/preference/Preference;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    return-object p0
.end method

.method public static zHq(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkofua/VAx;)Landroidx/preference/Preference;
    .registers 6

    .line 1
    new-instance v0, Landroidx/preference/Preference;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-direct {v0, p0}, Landroidx/preference/Preference;-><init>(Landroid/content/Context;)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0, p1}, Landroidx/preference/Preference;->setKey(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    invoke-static {p2}, Lapp/revanced/bilibili/utils/Utils;->NNp(Ljava/lang/String;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    invoke-virtual {v0, p0}, Landroidx/preference/Preference;->setTitle(Ljava/lang/CharSequence;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    .line 21
    .line 22
    .line 23
    move-result p0

    .line 24
    if-lez p0, :cond_20

    .line 25
    .line 26
    invoke-static {p3}, Lapp/revanced/bilibili/utils/Utils;->NNp(Ljava/lang/String;)Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    invoke-virtual {v0, p0}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 31
    .line 32
    .line 33
    :cond_20
    invoke-static {v0, p4}, Lkofua/QjK;->kwj(Landroidx/preference/Preference;Lkofua/VAx;)V

    .line 34
    .line 35
    .line 36
    return-object v0
.end method


# virtual methods
.method public final GMY()Ljava/lang/Object;
    .registers 4

    .line 1
    :try_start_0
    iget-object v0, p0, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->trK:Landroidx/preference/PreferenceCategory;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-nez v0, :cond_6

    .line 5
    .line 6
    move-object v0, v1

    .line 7
    :cond_6
    invoke-virtual {v0}, Landroidx/preference/PreferenceCategory;->removeAll()V

    .line 8
    .line 9
    .line 10
    new-instance v0, Landroidx/preference/Preference;

    .line 11
    .line 12
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    .line 13
    .line 14
    .line 15
    move-result-object v2

    .line 16
    invoke-direct {v0, v2}, Landroidx/preference/Preference;-><init>(Landroid/content/Context;)V

    .line 17
    .line 18
    .line 19
    const/4 v2, 0x0

    .line 20
    invoke-virtual {v0, v2}, Landroidx/preference/Preference;->setEnabled(Z)V

    .line 21
    .line 22
    .line 23
    iget-object v2, p0, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->trK:Landroidx/preference/PreferenceCategory;

    .line 24
    .line 25
    if-nez v2, :cond_1b

    .line 26
    .line 27
    goto :goto_1c

    .line 28
    :cond_1b
    move-object v1, v2

    .line 29
    :goto_1c
    invoke-virtual {v1, v0}, Landroidx/preference/PreferenceCategory;->addPreference(Landroidx/preference/Preference;)Z

    .line 30
    .line 31
    .line 32
    sget-object v1, Lkofua/jnjb;->CdL:Lkofua/dnab;

    .line 33
    .line 34
    invoke-virtual {v1}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v1

    .line 38
    check-cast v1, Ljava/lang/Boolean;

    .line 39
    .line 40
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 41
    .line 42
    .line 43
    move-result v1

    .line 44
    if-eqz v1, :cond_40

    .line 45
    .line 46
    const-string v1, "biliroaming_sb_stats_loading"

    .line 47
    .line 48
    invoke-static {v1}, Lapp/revanced/bilibili/utils/Utils;->NNp(Ljava/lang/String;)Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v1

    .line 52
    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setTitle(Ljava/lang/CharSequence;)V

    .line 53
    .line 54
    .line 55
    new-instance v1, Lkofua/Osib;

    .line 56
    .line 57
    const/4 v2, 0x5

    .line 58
    invoke-direct {v1, v2, p0, v0}, Lkofua/Osib;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 59
    .line 60
    .line 61
    invoke-static {v1}, Lapp/revanced/bilibili/utils/Utils;->jAJ(Ljava/lang/Runnable;)V

    .line 62
    .line 63
    .line 64
    goto :goto_49

    .line 65
    :cond_40
    const-string p0, "biliroaming_sb_stats_sb_disabled"

    .line 66
    .line 67
    invoke-static {p0}, Lapp/revanced/bilibili/utils/Utils;->NNp(Ljava/lang/String;)Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    invoke-virtual {v0, p0}, Landroidx/preference/Preference;->setTitle(Ljava/lang/CharSequence;)V

    .line 72
    .line 73
    .line 74
    :goto_49
    sget-object p0, Lkofua/yvW;->BN:Lkofua/yvW;
    :try_end_4b
    .catchall {:try_start_0 .. :try_end_4b} :catchall_4c

    .line 75
    .line 76
    goto :goto_53

    .line 77
    :catchall_4c
    move-exception p0

    .line 78
    new-instance v0, Lkofua/AyZ;

    .line 79
    .line 80
    invoke-direct {v0, p0}, Lkofua/AyZ;-><init>(Ljava/lang/Throwable;)V

    .line 81
    .line 82
    .line 83
    move-object p0, v0

    .line 84
    :goto_53
    invoke-static {p0}, Lkofua/URY;->BN(Ljava/lang/Object;)Ljava/lang/Throwable;

    .line 85
    .line 86
    .line 87
    move-result-object v0

    .line 88
    if-eqz v0, :cond_66

    .line 89
    .line 90
    invoke-static {v0}, Lkofua/QjK;->uckb(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object v0

    .line 94
    const-string v1, "Failed to fetchAndDisplayStats\n"

    .line 95
    .line 96
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object v0

    .line 100
    invoke-static {v0}, Lkofua/KqH;->Nygb(Ljava/lang/String;)V

    .line 101
    .line 102
    .line 103
    :cond_66
    return-object p0
.end method

.method public final onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V
    .registers 15

    .line 1
    invoke-super {p0, p1, p2}, Lkofua/MFY;->onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    const/4 p1, 0x0

    .line 5
    const/16 p2, 0xe

    .line 6
    .line 7
    const-string v0, "category_sb_enabled"

    .line 8
    .line 9
    invoke-static {p0, v0, p1, p1, p2}, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->Nygb(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;Ljava/lang/String;Ljava/lang/String;Lkofua/nNob;I)Landroidx/preference/PreferenceCategory;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    sget-object p2, Lkofua/jnjb;->CdL:Lkofua/dnab;

    .line 14
    .line 15
    const-string v0, "biliroaming_sb_enabled_title"

    .line 16
    .line 17
    const-string v1, "biliroaming_sb_enabled_summary"

    .line 18
    .line 19
    invoke-static {p0, p2, v0, v1}, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->Zed(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;Lkofua/nNob;Ljava/lang/String;Ljava/lang/String;)Landroidx/preference/SwitchPreferenceCompat;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    sget-object v1, Lkofua/jnjb;->MEsb:Lkofua/dnab;

    .line 24
    .line 25
    const-string v2, "biliroaming_sb_disable_for_pgc_title"

    .line 26
    .line 27
    const-string v3, "biliroaming_sb_disable_for_pgc_summary"

    .line 28
    .line 29
    invoke-static {p0, v1, v2, v3}, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->Zed(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;Lkofua/nNob;Ljava/lang/String;Ljava/lang/String;)Landroidx/preference/SwitchPreferenceCompat;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    invoke-virtual {p1, v0}, Landroidx/preference/PreferenceCategory;->addPreference(Landroidx/preference/Preference;)Z

    .line 34
    .line 35
    .line 36
    invoke-virtual {p1, v1}, Landroidx/preference/PreferenceCategory;->addPreference(Landroidx/preference/Preference;)Z

    .line 37
    .line 38
    .line 39
    iget-object p1, p2, Lkofua/nNob;->BN:Ljava/lang/String;

    .line 40
    .line 41
    invoke-virtual {v1, p1}, Landroidx/preference/SwitchPreferenceCompat;->setDependency(Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    const-string p1, "category_sb_style"

    .line 45
    .line 46
    const-string v1, "biliroaming_sb_category_style_title"

    .line 47
    .line 48
    const/4 v2, 0x4

    .line 49
    invoke-static {p0, p1, v1, p2, v2}, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->Nygb(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;Ljava/lang/String;Ljava/lang/String;Lkofua/nNob;I)Landroidx/preference/PreferenceCategory;

    .line 50
    .line 51
    .line 52
    move-result-object p1

    .line 53
    sget-object v1, Lkofua/jnjb;->Obnb:Lkofua/dnab;

    .line 54
    .line 55
    const-string v3, "biliroaming_sb_show_vote_button_title"

    .line 56
    .line 57
    const-string v4, "biliroaming_sb_show_vote_button_summary"

    .line 58
    .line 59
    invoke-static {p0, v1, v3, v4}, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->Zed(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;Lkofua/nNob;Ljava/lang/String;Ljava/lang/String;)Landroidx/preference/SwitchPreferenceCompat;

    .line 60
    .line 61
    .line 62
    move-result-object v1

    .line 63
    sget-object v3, Lkofua/jnjb;->bqsb:Lkofua/dnab;

    .line 64
    .line 65
    const-string v4, "biliroaming_sb_hide_skip_button_title"

    .line 66
    .line 67
    const-string v5, "biliroaming_sb_hide_skip_button_summary"

    .line 68
    .line 69
    invoke-static {p0, v3, v4, v5}, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->Zed(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;Lkofua/nNob;Ljava/lang/String;Ljava/lang/String;)Landroidx/preference/SwitchPreferenceCompat;

    .line 70
    .line 71
    .line 72
    move-result-object v3

    .line 73
    sget-object v4, Lkofua/jnjb;->nTi:Lkofua/dnab;

    .line 74
    .line 75
    const-string v5, "biliroaming_sb_auto_skip_notice_title"

    .line 76
    .line 77
    const-string v6, "biliroaming_sb_auto_skip_notice_summary"

    .line 78
    .line 79
    invoke-static {p0, v4, v5, v6}, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->Zed(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;Lkofua/nNob;Ljava/lang/String;Ljava/lang/String;)Landroidx/preference/SwitchPreferenceCompat;

    .line 80
    .line 81
    .line 82
    move-result-object v4

    .line 83
    sget-object v5, Lkofua/jnjb;->Owib:Lkofua/dnab;

    .line 84
    .line 85
    const-string v6, "biliroaming_sb_length_without_segments_title"

    .line 86
    .line 87
    const-string v7, "biliroaming_sb_length_without_segments_summary"

    .line 88
    .line 89
    invoke-static {p0, v5, v6, v7}, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->Zed(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;Lkofua/nNob;Ljava/lang/String;Ljava/lang/String;)Landroidx/preference/SwitchPreferenceCompat;

    .line 90
    .line 91
    .line 92
    move-result-object v5

    .line 93
    sget-object v6, Lkofua/jnjb;->Vpz:Lkofua/dnab;

    .line 94
    .line 95
    const-string v7, "biliroaming_sb_hide_listen_button_title"

    .line 96
    .line 97
    const-string v8, "biliroaming_sb_hide_listen_button_summary"

    .line 98
    .line 99
    invoke-static {p0, v6, v7, v8}, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->Zed(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;Lkofua/nNob;Ljava/lang/String;Ljava/lang/String;)Landroidx/preference/SwitchPreferenceCompat;

    .line 100
    .line 101
    .line 102
    move-result-object v6

    .line 103
    invoke-virtual {p1, v1}, Landroidx/preference/PreferenceCategory;->addPreference(Landroidx/preference/Preference;)Z

    .line 104
    .line 105
    .line 106
    invoke-virtual {p1, v3}, Landroidx/preference/PreferenceCategory;->addPreference(Landroidx/preference/Preference;)Z

    .line 107
    .line 108
    .line 109
    invoke-virtual {p1, v4}, Landroidx/preference/PreferenceCategory;->addPreference(Landroidx/preference/Preference;)Z

    .line 110
    .line 111
    .line 112
    invoke-virtual {p1, v5}, Landroidx/preference/PreferenceCategory;->addPreference(Landroidx/preference/Preference;)Z

    .line 113
    .line 114
    .line 115
    invoke-virtual {p1, v6}, Landroidx/preference/PreferenceCategory;->addPreference(Landroidx/preference/Preference;)Z

    .line 116
    .line 117
    .line 118
    const-string p1, "category_sb_behavior"

    .line 119
    .line 120
    const-string v1, "biliroaming_sb_category_behavior_title"

    .line 121
    .line 122
    invoke-static {p0, p1, v1, p2, v2}, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->Nygb(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;Ljava/lang/String;Ljava/lang/String;Lkofua/nNob;I)Landroidx/preference/PreferenceCategory;

    .line 123
    .line 124
    .line 125
    move-result-object p1

    .line 126
    sget-object p2, Lkofua/lpg;->Companion:Lkofua/wgob;

    .line 127
    .line 128
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 129
    .line 130
    .line 131
    sget-object p2, Lkofua/lpg;->GMY:[Lkofua/lpg;

    .line 132
    .line 133
    array-length v1, p2

    .line 134
    const/4 v3, 0x0

    .line 135
    move v4, v3

    .line 136
    :goto_87
    if-ge v4, v1, :cond_9a

    .line 137
    .line 138
    aget-object v5, p2, v4

    .line 139
    .line 140
    new-instance v6, Lkofua/GZfb;

    .line 141
    .line 142
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    .line 143
    .line 144
    .line 145
    move-result-object v7

    .line 146
    invoke-direct {v6, v7, v5}, Lkofua/GZfb;-><init>(Landroid/content/Context;Lkofua/lpg;)V

    .line 147
    .line 148
    .line 149
    invoke-virtual {p1, v6}, Landroidx/preference/PreferenceCategory;->addPreference(Landroidx/preference/Preference;)Z

    .line 150
    .line 151
    .line 152
    add-int/lit8 v4, v4, 0x1

    .line 153
    .line 154
    goto :goto_87

    .line 155
    :cond_9a
    sget-object p1, Lkofua/jnjb;->CdL:Lkofua/dnab;

    .line 156
    .line 157
    const-string p2, "category_sb_create"

    .line 158
    .line 159
    const-string v1, "biliroaming_sb_category_create_segment_title"

    .line 160
    .line 161
    invoke-static {p0, p2, v1, p1, v2}, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->Nygb(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;Ljava/lang/String;Ljava/lang/String;Lkofua/nNob;I)Landroidx/preference/PreferenceCategory;

    .line 162
    .line 163
    .line 164
    move-result-object p2

    .line 165
    sget-object v1, Lkofua/jnjb;->QyX:Lkofua/dnab;

    .line 166
    .line 167
    const-string v4, "biliroaming_sb_create_new_segment_title"

    .line 168
    .line 169
    const-string v5, "biliroaming_sb_create_new_segment_summary"

    .line 170
    .line 171
    invoke-static {p0, v1, v4, v5}, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->Zed(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;Lkofua/nNob;Ljava/lang/String;Ljava/lang/String;)Landroidx/preference/SwitchPreferenceCompat;

    .line 172
    .line 173
    .line 174
    move-result-object v1

    .line 175
    new-instance v4, Lkofua/AJM;

    .line 176
    .line 177
    const/4 v5, 0x1

    .line 178
    invoke-direct {v4, p0, v5}, Lkofua/AJM;-><init>(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;I)V

    .line 179
    .line 180
    .line 181
    const-string v6, "pref_sb_adjusting"

    .line 182
    .line 183
    const-string v7, "biliroaming_sb_adjusting_title"

    .line 184
    .line 185
    const-string v8, "biliroaming_sb_adjusting_summary"

    .line 186
    .line 187
    invoke-static {p0, v6, v7, v8, v4}, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->zHq(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkofua/VAx;)Landroidx/preference/Preference;

    .line 188
    .line 189
    .line 190
    move-result-object v4

    .line 191
    new-instance v6, Lkofua/AJM;

    .line 192
    .line 193
    const/4 v7, 0x2

    .line 194
    invoke-direct {v6, p0, v7}, Lkofua/AJM;-><init>(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;I)V

    .line 195
    .line 196
    .line 197
    const-string v7, "pref_sb_guideline"

    .line 198
    .line 199
    const-string v8, "biliroaming_sb_guideline_title"

    .line 200
    .line 201
    const-string v9, "biliroaming_sb_guideline_summary"

    .line 202
    .line 203
    invoke-static {p0, v7, v8, v9, v6}, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->zHq(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkofua/VAx;)Landroidx/preference/Preference;

    .line 204
    .line 205
    .line 206
    move-result-object v6

    .line 207
    invoke-virtual {p2, v1}, Landroidx/preference/PreferenceCategory;->addPreference(Landroidx/preference/Preference;)Z

    .line 208
    .line 209
    .line 210
    invoke-virtual {p2, v4}, Landroidx/preference/PreferenceCategory;->addPreference(Landroidx/preference/Preference;)Z

    .line 211
    .line 212
    .line 213
    invoke-virtual {p2, v6}, Landroidx/preference/PreferenceCategory;->addPreference(Landroidx/preference/Preference;)Z

    .line 214
    .line 215
    .line 216
    const-string p2, "category_sb_general"

    .line 217
    .line 218
    const-string v1, "biliroaming_sb_category_general_title"

    .line 219
    .line 220
    invoke-static {p0, p2, v1, p1, v2}, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->Nygb(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;Ljava/lang/String;Ljava/lang/String;Lkofua/nNob;I)Landroidx/preference/PreferenceCategory;

    .line 221
    .line 222
    .line 223
    move-result-object p2

    .line 224
    sget-object v1, Lkofua/jnjb;->qLU:Lkofua/dnab;

    .line 225
    .line 226
    const-string v4, "biliroaming_sb_error_toast_title"

    .line 227
    .line 228
    const-string v6, ""

    .line 229
    .line 230
    invoke-static {p0, v1, v4, v6}, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->Zed(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;Lkofua/nNob;Ljava/lang/String;Ljava/lang/String;)Landroidx/preference/SwitchPreferenceCompat;

    .line 231
    .line 232
    .line 233
    move-result-object v1

    .line 234
    sget-object v4, Lkofua/jnjb;->pVp:Lkofua/dnab;

    .line 235
    .line 236
    const-string v7, "biliroaming_sb_track_skip_count_title"

    .line 237
    .line 238
    const-string v8, "biliroaming_sb_track_skip_count_summary"

    .line 239
    .line 240
    invoke-static {p0, v4, v7, v8}, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->Zed(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;Lkofua/nNob;Ljava/lang/String;Ljava/lang/String;)Landroidx/preference/SwitchPreferenceCompat;

    .line 241
    .line 242
    .line 243
    move-result-object v4

    .line 244
    new-instance v7, Lkofua/AJM;

    .line 245
    .line 246
    const/4 v8, 0x3

    .line 247
    invoke-direct {v7, p0, v8}, Lkofua/AJM;-><init>(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;I)V

    .line 248
    .line 249
    .line 250
    const-string v8, "pref_sb_segment_min_duration"

    .line 251
    .line 252
    const-string v9, "biliroaming_sb_min_segment_duration_title"

    .line 253
    .line 254
    const-string v10, "biliroaming_sb_min_segment_duration_summary"

    .line 255
    .line 256
    invoke-static {p0, v8, v9, v10, v7}, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->zHq(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkofua/VAx;)Landroidx/preference/Preference;

    .line 257
    .line 258
    .line 259
    move-result-object v7

    .line 260
    new-instance v8, Lkofua/AJM;

    .line 261
    .line 262
    invoke-direct {v8, p0, v2}, Lkofua/AJM;-><init>(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;I)V

    .line 263
    .line 264
    .line 265
    const-string v9, "pref_sb_private_uid"

    .line 266
    .line 267
    const-string v10, "biliroaming_sb_private_uid_title"

    .line 268
    .line 269
    const-string v11, "biliroaming_sb_private_uid_summary"

    .line 270
    .line 271
    invoke-static {p0, v9, v10, v11, v8}, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->zHq(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkofua/VAx;)Landroidx/preference/Preference;

    .line 272
    .line 273
    .line 274
    move-result-object v8

    .line 275
    invoke-virtual {p2, v1}, Landroidx/preference/PreferenceCategory;->addPreference(Landroidx/preference/Preference;)Z

    .line 276
    .line 277
    .line 278
    invoke-virtual {p2, v4}, Landroidx/preference/PreferenceCategory;->addPreference(Landroidx/preference/Preference;)Z

    .line 279
    .line 280
    .line 281
    invoke-virtual {p2, v7}, Landroidx/preference/PreferenceCategory;->addPreference(Landroidx/preference/Preference;)Z

    .line 282
    .line 283
    .line 284
    invoke-virtual {p2, v8}, Landroidx/preference/PreferenceCategory;->addPreference(Landroidx/preference/Preference;)Z

    .line 285
    .line 286
    .line 287
    invoke-static {p0, v3}, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->vOX(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;Z)Landroidx/preference/Preference;

    .line 288
    .line 289
    .line 290
    move-result-object v1

    .line 291
    invoke-virtual {p2, v1}, Landroidx/preference/PreferenceCategory;->addPreference(Landroidx/preference/Preference;)Z

    .line 292
    .line 293
    .line 294
    invoke-static {p0, v5}, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->vOX(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;Z)Landroidx/preference/Preference;

    .line 295
    .line 296
    .line 297
    move-result-object v1

    .line 298
    invoke-virtual {p2, v1}, Landroidx/preference/PreferenceCategory;->addPreference(Landroidx/preference/Preference;)Z

    .line 299
    .line 300
    .line 301
    new-instance v1, Lkofua/AJM;

    .line 302
    .line 303
    const/4 v4, 0x5

    .line 304
    invoke-direct {v1, p0, v4}, Lkofua/AJM;-><init>(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;I)V

    .line 305
    .line 306
    .line 307
    const-string v4, "pref_sb_server_status"

    .line 308
    .line 309
    const-string v5, "biliroaming_sb_server_status_title"

    .line 310
    .line 311
    invoke-static {p0, v4, v5, v6, v1}, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->zHq(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkofua/VAx;)Landroidx/preference/Preference;

    .line 312
    .line 313
    .line 314
    move-result-object v1

    .line 315
    invoke-virtual {p2, v1}, Landroidx/preference/PreferenceCategory;->addPreference(Landroidx/preference/Preference;)Z

    .line 316
    .line 317
    .line 318
    const-string p2, "category_sb_stats"

    .line 319
    .line 320
    const-string v1, "biliroaming_sb_category_stats_title"

    .line 321
    .line 322
    invoke-static {p0, p2, v1, p1, v2}, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->Nygb(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;Ljava/lang/String;Ljava/lang/String;Lkofua/nNob;I)Landroidx/preference/PreferenceCategory;

    .line 323
    .line 324
    .line 325
    move-result-object p2

    .line 326
    iput-object p2, p0, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->trK:Landroidx/preference/PreferenceCategory;

    .line 327
    .line 328
    const-string p2, "category_sb_about"

    .line 329
    .line 330
    const-string v1, "biliroaming_sb_category_about_title"

    .line 331
    .line 332
    invoke-static {p0, p2, v1, p1, v2}, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->Nygb(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;Ljava/lang/String;Ljava/lang/String;Lkofua/nNob;I)Landroidx/preference/PreferenceCategory;

    .line 333
    .line 334
    .line 335
    move-result-object p1

    .line 336
    new-instance p2, Lkofua/AJM;

    .line 337
    .line 338
    invoke-direct {p2, p0, v3}, Lkofua/AJM;-><init>(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;I)V

    .line 339
    .line 340
    .line 341
    const-string v1, "pref_sb_about_url"

    .line 342
    .line 343
    const-string v2, "biliroaming_sb_about_url_title"

    .line 344
    .line 345
    const-string v4, "biliroaming_sb_about_url_summary"

    .line 346
    .line 347
    invoke-static {p0, v1, v2, v4, p2}, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->zHq(Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkofua/VAx;)Landroidx/preference/Preference;

    .line 348
    .line 349
    .line 350
    move-result-object p2

    .line 351
    invoke-virtual {p1, p2}, Landroidx/preference/PreferenceCategory;->addPreference(Landroidx/preference/Preference;)Z

    .line 352
    .line 353
    .line 354
    invoke-virtual {v0}, Landroidx/preference/SwitchPreferenceCompat;->getKey()Ljava/lang/String;

    .line 355
    .line 356
    .line 357
    move-result-object p1

    .line 358
    sget-object p2, Lkofua/XSo;->jAJ:Lkofua/XSo;

    .line 359
    .line 360
    new-instance v0, Lkofua/kLmb;

    .line 361
    .line 362
    invoke-direct {v0, v3}, Lkofua/kLmb;-><init>(I)V

    .line 363
    .line 364
    .line 365
    new-instance v1, Lkofua/Jcmb;

    .line 366
    .line 367
    invoke-direct {v1, p2, v0}, Lkofua/Jcmb;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 368
    .line 369
    .line 370
    filled-new-array {v1}, [Lkofua/Jcmb;

    .line 371
    .line 372
    .line 373
    move-result-object p2

    .line 374
    invoke-virtual {p0, p1, p2}, Lkofua/MFY;->vuD(Ljava/lang/String;[Lkofua/Jcmb;)V

    .line 375
    .line 376
    .line 377
    invoke-virtual {p0}, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->GMY()Ljava/lang/Object;

    invoke-static {p0}, Lapp/revanced/bilibili/ext/SettingsUiInjector;->onSponsorBlock(Lkofua/MFY;)V

    .line 378
    .line 379
    .line 380
    return-void
.end method

.method public final onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .registers 3

    .line 1
    invoke-super {p0, p1, p2}, Lkofua/MFY;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->trK()V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method public final trK()V
    .registers 11

    .line 1
    invoke-virtual {p0}, Lcom/bilibili/lib/ui/BasePreferenceFragment;->getView()Landroid/view/View;

    .line 2
    .line 3
    .line 4
    move-result-object v3

    .line 5
    if-nez v3, :cond_8

    .line 6
    .line 7
    goto/16 :goto_99

    .line 8
    .line 9
    :cond_8
    const-string v0, "pref_sb_server_status"

    .line 10
    .line 11
    invoke-virtual {p0, v0}, Lcom/bilibili/lib/ui/BasePreferenceFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    .line 12
    .line 13
    .line 14
    move-result-object v7

    .line 15
    if-nez v7, :cond_12

    .line 16
    .line 17
    goto/16 :goto_99

    .line 18
    .line 19
    :cond_12
    iget v0, p0, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->CVm:I

    .line 20
    .line 21
    const/4 v1, 0x1

    .line 22
    add-int/lit8 v4, v0, 0x1

    .line 23
    .line 24
    iput v4, p0, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->CVm:I

    .line 25
    .line 26
    const/4 v0, 0x2

    .line 27
    new-array v0, v0, [Ljava/lang/String;

    .line 28
    .line 29
    sget-object v2, Lkofua/jnjb;->udd:Lkofua/kCI;

    .line 30
    .line 31
    invoke-virtual {v2}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v2

    .line 35
    const/4 v5, 0x0

    .line 36
    aput-object v2, v0, v5

    .line 37
    .line 38
    sget-object v2, Lkofua/jnjb;->oFe:Lkofua/kCI;

    .line 39
    .line 40
    invoke-virtual {v2}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object v2

    .line 44
    aput-object v2, v0, v1

    .line 45
    .line 46
    invoke-static {v0}, Lkofua/paE;->vOX([Ljava/lang/Object;)Ljava/util/List;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    new-instance v1, Ljava/util/ArrayList;

    .line 51
    .line 52
    const/16 v2, 0xa

    .line 53
    .line 54
    invoke-static {v0, v2}, Lkofua/TOpb;->PxV(Ljava/lang/Iterable;I)I

    .line 55
    .line 56
    .line 57
    move-result v2

    .line 58
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 59
    .line 60
    .line 61
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 62
    .line 63
    .line 64
    move-result-object v2

    .line 65
    :goto_40
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 66
    .line 67
    .line 68
    move-result v6

    .line 69
    if-eqz v6, :cond_5f

    .line 70
    .line 71
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    move-result-object v6

    .line 75
    check-cast v6, Ljava/lang/String;

    .line 76
    .line 77
    invoke-static {v6}, Lkofua/NFk;->jnl(Ljava/lang/CharSequence;)Z

    .line 78
    .line 79
    .line 80
    move-result v6

    .line 81
    if-eqz v6, :cond_55

    .line 82
    .line 83
    const-string v6, "biliroaming_sb_server_disabled"

    .line 84
    .line 85
    goto :goto_57

    .line 86
    :cond_55
    const-string v6, "biliroaming_sb_server_checking"

    .line 87
    .line 88
    :goto_57
    invoke-static {v6}, Lapp/revanced/bilibili/utils/Utils;->NNp(Ljava/lang/String;)Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v6

    .line 92
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 93
    .line 94
    .line 95
    goto :goto_40

    .line 96
    :cond_5f
    new-instance v2, Ljava/util/ArrayList;

    .line 97
    .line 98
    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 99
    .line 100
    .line 101
    invoke-static {v7, v2}, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->CVm(Landroidx/preference/Preference;Ljava/util/ArrayList;)V

    .line 102
    .line 103
    .line 104
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 105
    .line 106
    .line 107
    move-result-object v8

    .line 108
    move v6, v5

    .line 109
    :goto_6c
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    .line 110
    .line 111
    .line 112
    move-result v0

    .line 113
    if-eqz v0, :cond_99

    .line 114
    .line 115
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 116
    .line 117
    .line 118
    move-result-object v0

    .line 119
    add-int/lit8 v9, v6, 0x1

    .line 120
    .line 121
    if-ltz v6, :cond_94

    .line 122
    .line 123
    move-object v1, v0

    .line 124
    check-cast v1, Ljava/lang/String;

    .line 125
    .line 126
    invoke-static {v1}, Lkofua/NFk;->jnl(Ljava/lang/CharSequence;)Z

    .line 127
    .line 128
    .line 129
    move-result v0

    .line 130
    if-nez v0, :cond_8e

    .line 131
    .line 132
    new-instance v0, Lkofua/HFib;

    .line 133
    .line 134
    move-object v5, v2

    .line 135
    move-object v2, p0

    .line 136
    invoke-direct/range {v0 .. v7}, Lkofua/HFib;-><init>(Ljava/lang/String;Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;Landroid/view/View;ILjava/util/ArrayList;ILandroidx/preference/Preference;)V

    .line 137
    .line 138
    .line 139
    invoke-static {v0}, Lapp/revanced/bilibili/utils/Utils;->jAJ(Ljava/lang/Runnable;)V

    .line 140
    .line 141
    .line 142
    goto :goto_90

    .line 143
    :cond_8e
    move-object v5, v2

    .line 144
    move-object v2, p0

    .line 145
    :goto_90
    move-object p0, v2

    .line 146
    move-object v2, v5

    .line 147
    move v6, v9

    .line 148
    goto :goto_6c

    .line 149
    :cond_94
    invoke-static {}, Lkofua/paE;->strb()V

    .line 150
    .line 151
    .line 152
    const/4 p0, 0x0

    .line 153
    throw p0

    .line 154
    :cond_99
    :goto_99
    return-void
.end method

.method public final uckb(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .registers 3

    .line 1
    invoke-super {p0, p1, p2}, Lkofua/MFY;->uckb(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    sget-object p1, Lkofua/jnjb;->CdL:Lkofua/dnab;

    .line 5
    .line 6
    iget-object p1, p1, Lkofua/nNob;->BN:Ljava/lang/String;

    .line 7
    .line 8
    invoke-static {p2, p1}, Lkofua/dfA;->kycb(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 9
    .line 10
    .line 11
    move-result p1

    .line 12
    if-eqz p1, :cond_10

    .line 13
    .line 14
    invoke-virtual {p0}, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->GMY()Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    :cond_10
    sget-object p1, Lkofua/jnjb;->udd:Lkofua/kCI;

    .line 18
    .line 19
    iget-object p1, p1, Lkofua/nNob;->BN:Ljava/lang/String;

    .line 20
    .line 21
    invoke-static {p2, p1}, Lkofua/dfA;->kycb(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result p1

    .line 25
    if-nez p1, :cond_26

    .line 26
    .line 27
    sget-object p1, Lkofua/jnjb;->oFe:Lkofua/kCI;

    .line 28
    .line 29
    iget-object p1, p1, Lkofua/nNob;->BN:Ljava/lang/String;

    .line 30
    .line 31
    invoke-static {p2, p1}, Lkofua/dfA;->kycb(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 32
    .line 33
    .line 34
    move-result p1

    .line 35
    if-eqz p1, :cond_25

    .line 36
    .line 37
    goto :goto_26

    .line 38
    :cond_25
    return-void

    .line 39
    :cond_26
    :goto_26
    invoke-virtual {p0}, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->trK()V

    .line 40
    .line 41
    .line 42
    return-void
.end method
