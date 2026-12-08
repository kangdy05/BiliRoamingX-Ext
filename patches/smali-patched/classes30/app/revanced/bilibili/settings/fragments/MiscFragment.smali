.class public final Lapp/revanced/bilibili/settings/fragments/MiscFragment;
.super Lkofua/PLkb;
.source ""


# annotations
.annotation runtime Lkofua/OsB;
    prefsXmlName = "biliroaming_setting_misc"
.end annotation


# static fields
.field public static final synthetic zyob:I


# instance fields
.field public YHab:Landroid/widget/EditText;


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
.method public final evr(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .registers 5

    .line 1
    invoke-super {p0, p1, p2}, Lkofua/PLkb;->evr(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    iget-boolean p1, p0, Lkofua/PLkb;->JQF:Z

    .line 5
    .line 6
    if-eqz p1, :cond_29

    .line 7
    .line 8
    sget-object p1, Lkofua/pyS;->TGib:Lkofua/huw;

    .line 9
    .line 10
    iget-object v0, p1, Lkofua/aud;->iHvb:Ljava/lang/String;

    .line 11
    .line 12
    invoke-static {p2, v0}, Lkofua/IvH;->EtB(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    if-eqz v0, :cond_29

    .line 17
    .line 18
    invoke-virtual {p1}, Lkofua/aud;->iHvb()Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    check-cast p1, Ljava/lang/Boolean;

    .line 23
    .line 24
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 25
    .line 26
    .line 27
    move-result p1

    .line 28
    new-instance v0, Lkofua/LjK;

    .line 29
    .line 30
    const/4 v1, 0x0

    .line 31
    invoke-direct {v0, v1}, Lkofua/LjK;-><init>(I)V

    .line 32
    .line 33
    .line 34
    new-instance v1, Lkofua/xvJ;

    .line 35
    .line 36
    invoke-direct {v1, p1, p0, v0}, Lkofua/xvJ;-><init>(ZLapp/revanced/bilibili/settings/fragments/MiscFragment;Lkofua/LjK;)V

    .line 37
    .line 38
    .line 39
    invoke-static {v1}, Lapp/revanced/bilibili/utils/Utils;->JQF(Ljava/lang/Runnable;)V

    .line 40
    .line 41
    .line 42
    :cond_29
    iget-boolean p1, p0, Lkofua/PLkb;->JQF:Z

    .line 43
    .line 44
    if-eqz p1, :cond_46

    .line 45
    .line 46
    sget-object p1, Lkofua/pyS;->huw:Lkofua/huw;

    .line 47
    .line 48
    iget-object v0, p1, Lkofua/aud;->iHvb:Ljava/lang/String;

    .line 49
    .line 50
    invoke-static {p2, v0}, Lkofua/IvH;->EtB(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 51
    .line 52
    .line 53
    move-result p2

    .line 54
    if-eqz p2, :cond_46

    .line 55
    .line 56
    invoke-virtual {p1}, Lkofua/aud;->iHvb()Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    move-result-object p1

    .line 60
    check-cast p1, Ljava/lang/Boolean;

    .line 61
    .line 62
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 63
    .line 64
    .line 65
    move-result p1

    .line 66
    if-eqz p1, :cond_46

    .line 67
    .line 68
    invoke-virtual {p0}, Lkofua/PLkb;->HGbb()V

    .line 69
    .line 70
    .line 71
    :cond_46
    return-void
.end method

.method public final onActivityResult(IILandroid/content/Intent;)V
    .registers 8

    .line 1
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/Fragment;->onActivityResult(IILandroid/content/Intent;)V

    .line 2
    .line 3
    .line 4
    if-eqz p3, :cond_a

    .line 5
    .line 6
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    .line 7
    .line 8
    .line 9
    move-result-object p3

    .line 10
    goto :goto_b

    .line 11
    :cond_a
    const/4 p3, 0x0

    .line 12
    :goto_b
    const/16 v0, 0xde

    .line 13
    .line 14
    if-eq p1, v0, :cond_14

    .line 15
    .line 16
    const/16 v1, 0xdf

    .line 17
    .line 18
    if-eq p1, v1, :cond_14

    .line 19
    .line 20
    goto :goto_6c

    .line 21
    :cond_14
    new-instance v1, Ljava/io/File;

    .line 22
    .line 23
    invoke-static {}, Lapp/revanced/bilibili/utils/Utils;->getContext()Landroid/content/Context;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    if-ne p1, v0, :cond_23

    .line 32
    .line 33
    const-string v0, "biliroaming_splash"

    .line 34
    .line 35
    goto :goto_25

    .line 36
    :cond_23
    const-string v0, "biliroaming_logo"

    .line 37
    .line 38
    :goto_25
    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    if-eqz p2, :cond_69

    .line 42
    .line 43
    if-nez p3, :cond_2d

    .line 44
    .line 45
    goto :goto_69

    .line 46
    :cond_2d
    :try_start_2d
    invoke-static {}, Lapp/revanced/bilibili/utils/Utils;->getContext()Landroid/content/Context;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 51
    .line 52
    .line 53
    move-result-object v0

    .line 54
    invoke-virtual {v0, p3}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    .line 55
    .line 56
    .line 57
    move-result-object v0
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_39} :catch_4a

    .line 58
    if-eqz v0, :cond_6c

    .line 59
    .line 60
    :try_start_3b
    new-instance v2, Ljava/io/FileOutputStream;

    .line 61
    .line 62
    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_40
    .catchall {:try_start_3b .. :try_end_40} :catchall_4c

    .line 63
    .line 64
    .line 65
    :try_start_40
    invoke-static {v0, v2}, Lkofua/APR;->zIf(Ljava/io/InputStream;Ljava/io/OutputStream;)J
    :try_end_43
    .catchall {:try_start_40 .. :try_end_43} :catchall_4e

    .line 66
    .line 67
    .line 68
    :try_start_43
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_46
    .catchall {:try_start_43 .. :try_end_46} :catchall_4c

    .line 69
    .line 70
    .line 71
    :try_start_46
    invoke-interface {v0}, Ljava/io/Closeable;->close()V
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_46 .. :try_end_49} :catch_4a

    .line 72
    .line 73
    .line 74
    goto :goto_6c

    .line 75
    :catch_4a
    move-exception v0

    .line 76
    goto :goto_5b

    .line 77
    :catchall_4c
    move-exception v1

    .line 78
    goto :goto_55

    .line 79
    :catchall_4e
    move-exception v1

    .line 80
    :try_start_4f
    throw v1
    :try_end_50
    .catchall {:try_start_4f .. :try_end_50} :catchall_50

    .line 81
    :catchall_50
    move-exception v3

    .line 82
    :try_start_51
    invoke-static {v2, v1}, Lkofua/Zdbb;->KHF(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 83
    .line 84
    .line 85
    throw v3
    :try_end_55
    .catchall {:try_start_51 .. :try_end_55} :catchall_4c

    .line 86
    :goto_55
    :try_start_55
    throw v1
    :try_end_56
    .catchall {:try_start_55 .. :try_end_56} :catchall_56

    .line 87
    :catchall_56
    move-exception v2

    .line 88
    :try_start_57
    invoke-static {v0, v1}, Lkofua/Zdbb;->KHF(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 89
    .line 90
    .line 91
    throw v2
    :try_end_5b
    .catch Ljava/lang/Exception; {:try_start_57 .. :try_end_5b} :catch_4a

    .line 92
    :goto_5b
    invoke-static {v0}, Lkofua/FGqb;->bBjb(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object v0

    .line 96
    const-string v1, "failed to apply splash image\n"

    .line 97
    .line 98
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object v0

    .line 102
    invoke-static {v0}, Lkofua/joS;->YHab(Ljava/lang/String;)V

    .line 103
    .line 104
    .line 105
    goto :goto_6c

    .line 106
    :cond_69
    :goto_69
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 107
    .line 108
    .line 109
    :cond_6c
    :goto_6c
    const/4 v0, -0x1

    .line 110
    if-ne p2, v0, :cond_c0

    .line 111
    .line 112
    if-nez p3, :cond_72

    .line 113
    .line 114
    goto :goto_c0

    .line 115
    :cond_72
    const/16 p2, 0x920

    .line 116
    .line 117
    if-ne p1, p2, :cond_c0

    .line 118
    .line 119
    :try_start_76
    invoke-static {}, Lapp/revanced/bilibili/utils/Utils;->getContext()Landroid/content/Context;

    .line 120
    .line 121
    .line 122
    move-result-object p1

    .line 123
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 124
    .line 125
    .line 126
    move-result-object p1

    .line 127
    invoke-virtual {p1, p3}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    .line 128
    .line 129
    .line 130
    move-result-object p1
    :try_end_82
    .catch Ljava/lang/Exception; {:try_start_76 .. :try_end_82} :catch_b2

    .line 131
    if-eqz p1, :cond_c0

    .line 132
    .line 133
    :try_start_84
    iget-object p0, p0, Lapp/revanced/bilibili/settings/fragments/MiscFragment;->YHab:Landroid/widget/EditText;

    .line 134
    .line 135
    if-eqz p0, :cond_a8

    .line 136
    .line 137
    sget-object p2, Lkofua/Qmlb;->iHvb:Ljava/nio/charset/Charset;

    .line 138
    .line 139
    new-instance p3, Ljava/io/InputStreamReader;

    .line 140
    .line 141
    invoke-direct {p3, p1, p2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    .line 142
    .line 143
    .line 144
    new-instance p2, Ljava/io/BufferedReader;

    .line 145
    .line 146
    const/16 v0, 0x2000

    .line 147
    .line 148
    invoke-direct {p2, p3, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 149
    .line 150
    .line 151
    invoke-static {p2}, Lkofua/pwg;->kDp(Ljava/io/Reader;)Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object p2

    .line 155
    invoke-static {p2}, Lkofua/AxM;->rVqb(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 156
    .line 157
    .line 158
    move-result-object p2

    .line 159
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 160
    .line 161
    .line 162
    move-result-object p2

    .line 163
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_a5
    .catchall {:try_start_84 .. :try_end_a5} :catchall_a6

    .line 164
    .line 165
    .line 166
    goto :goto_a8

    .line 167
    :catchall_a6
    move-exception p0

    .line 168
    goto :goto_ac

    .line 169
    :cond_a8
    :goto_a8
    :try_start_a8
    invoke-interface {p1}, Ljava/io/Closeable;->close()V
    :try_end_ab
    .catch Ljava/lang/Exception; {:try_start_a8 .. :try_end_ab} :catch_b2

    .line 170
    .line 171
    .line 172
    goto :goto_c0

    .line 173
    :goto_ac
    :try_start_ac
    throw p0
    :try_end_ad
    .catchall {:try_start_ac .. :try_end_ad} :catchall_ad

    .line 174
    :catchall_ad
    move-exception p2

    .line 175
    :try_start_ae
    invoke-static {p1, p0}, Lkofua/Zdbb;->KHF(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 176
    .line 177
    .line 178
    throw p2
    :try_end_b2
    .catch Ljava/lang/Exception; {:try_start_ae .. :try_end_b2} :catch_b2

    .line 179
    :catch_b2
    move-exception p0

    .line 180
    invoke-static {p0}, Lkofua/FGqb;->bBjb(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 181
    .line 182
    .line 183
    move-result-object p0

    .line 184
    const-string p1, "failed to import skin\n"

    .line 185
    .line 186
    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 187
    .line 188
    .line 189
    move-result-object p0

    .line 190
    invoke-static {p0}, Lkofua/joS;->YHab(Ljava/lang/String;)V

    .line 191
    .line 192
    .line 193
    :cond_c0
    :goto_c0
    return-void
.end method

.method public final onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V
    .registers 6

    .line 1
    invoke-super {p0, p1, p2}, Lkofua/PLkb;->onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V

    invoke-static {p0}, Lapp/revanced/bilibili/ext/SettingsUiInjector;->onMisc(Lkofua/PLkb;)V

    .line 2
    .line 3
    .line 4
    const-string p1, "skin_json_pref"

    .line 5
    .line 6
    invoke-virtual {p0, p1}, Lcom/bilibili/lib/ui/BasePreferenceFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    if-eqz p1, :cond_14

    .line 11
    .line 12
    new-instance p2, Lkofua/EtB;

    .line 13
    .line 14
    const/4 v0, 0x6

    .line 15
    invoke-direct {p2, v0, p0}, Lkofua/EtB;-><init>(ILjava/lang/Object;)V

    .line 16
    .line 17
    .line 18
    invoke-static {p1, p2}, Lkofua/FGqb;->kDp(Landroidx/preference/Preference;Lkofua/oKf;)V

    .line 19
    .line 20
    .line 21
    :cond_14
    sget-object p1, Lkofua/pyS;->PLkb:Lkofua/huw;

    .line 22
    .line 23
    iget-object p1, p1, Lkofua/aud;->iHvb:Ljava/lang/String;

    .line 24
    .line 25
    invoke-virtual {p0, p1}, Lcom/bilibili/lib/ui/BasePreferenceFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    if-eqz p1, :cond_27

    .line 30
    .line 31
    new-instance p2, Lkofua/Ekw;

    .line 32
    .line 33
    const/4 v0, 0x0

    .line 34
    invoke-direct {p2, p0, v0}, Lkofua/Ekw;-><init>(Lapp/revanced/bilibili/settings/fragments/MiscFragment;I)V

    .line 35
    .line 36
    .line 37
    invoke-static {p1, p2}, Lkofua/FGqb;->XrF(Landroidx/preference/Preference;Lkofua/gEt;)V

    .line 38
    .line 39
    .line 40
    :cond_27
    sget-object p1, Lkofua/pyS;->pDdb:Lkofua/huw;

    .line 41
    .line 42
    iget-object p1, p1, Lkofua/aud;->iHvb:Ljava/lang/String;

    .line 43
    .line 44
    invoke-virtual {p0, p1}, Lcom/bilibili/lib/ui/BasePreferenceFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    .line 45
    .line 46
    .line 47
    move-result-object p1

    .line 48
    if-eqz p1, :cond_3a

    .line 49
    .line 50
    new-instance p2, Lkofua/Ekw;

    .line 51
    .line 52
    const/4 v0, 0x1

    .line 53
    invoke-direct {p2, p0, v0}, Lkofua/Ekw;-><init>(Lapp/revanced/bilibili/settings/fragments/MiscFragment;I)V

    .line 54
    .line 55
    .line 56
    invoke-static {p1, p2}, Lkofua/FGqb;->XrF(Landroidx/preference/Preference;Lkofua/gEt;)V

    .line 57
    .line 58
    .line 59
    :cond_3a
    sget-object p1, Lkofua/pyS;->ih:Lkofua/huw;

    .line 60
    .line 61
    iget-object p1, p1, Lkofua/aud;->iHvb:Ljava/lang/String;

    .line 62
    .line 63
    new-instance p2, Lkofua/OIab;

    .line 64
    .line 65
    const/16 v0, 0x1c

    .line 66
    .line 67
    invoke-direct {p2, v0}, Lkofua/OIab;-><init>(I)V

    .line 68
    .line 69
    .line 70
    new-instance v0, Lkofua/jgJ;

    .line 71
    .line 72
    const/16 v1, 0xf

    .line 73
    .line 74
    invoke-direct {v0, v1}, Lkofua/jgJ;-><init>(I)V

    .line 75
    .line 76
    .line 77
    new-instance v1, Lkofua/Vlw;

    .line 78
    .line 79
    invoke-direct {v1, p2, v0}, Lkofua/Vlw;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 80
    .line 81
    .line 82
    new-instance p2, Lkofua/OIab;

    .line 83
    .line 84
    const/16 v0, 0x1d

    .line 85
    .line 86
    invoke-direct {p2, v0}, Lkofua/OIab;-><init>(I)V

    .line 87
    .line 88
    .line 89
    new-instance v0, Lkofua/jgJ;

    .line 90
    .line 91
    const/16 v2, 0x10

    .line 92
    .line 93
    invoke-direct {v0, v2}, Lkofua/jgJ;-><init>(I)V

    .line 94
    .line 95
    .line 96
    new-instance v2, Lkofua/Vlw;

    .line 97
    .line 98
    invoke-direct {v2, p2, v0}, Lkofua/Vlw;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 99
    .line 100
    .line 101
    filled-new-array {v1, v2}, [Lkofua/Vlw;

    .line 102
    .line 103
    .line 104
    move-result-object p2

    .line 105
    invoke-virtual {p0, p1, p2}, Lkofua/PLkb;->KHF(Ljava/lang/String;[Lkofua/Vlw;)V

    .line 106
    .line 107
    .line 108
    sget-object p1, Lkofua/pyS;->TGib:Lkofua/huw;

    .line 109
    .line 110
    iget-object p1, p1, Lkofua/aud;->iHvb:Ljava/lang/String;

    .line 111
    .line 112
    sget-object p2, Lkofua/vldb;->iHvb:Lkofua/vldb;

    .line 113
    .line 114
    new-instance v0, Lkofua/jgJ;

    .line 115
    .line 116
    const/16 v1, 0x11

    .line 117
    .line 118
    invoke-direct {v0, v1}, Lkofua/jgJ;-><init>(I)V

    .line 119
    .line 120
    .line 121
    invoke-virtual {p0, p1, p2, v0}, Lkofua/PLkb;->JQF(Ljava/lang/String;Lkofua/vldb;Lkofua/oKf;)V

    .line 122
    .line 123
    .line 124
    return-void
.end method

.method public final zyob(I)V
    .registers 4

    .line 1
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v1, "android.intent.action.GET_CONTENT"

    .line 7
    .line 8
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 9
    .line 10
    .line 11
    const-string v1, "image/*"

    .line 12
    .line 13
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 14
    .line 15
    .line 16
    const-string v1, "android.intent.category.OPENABLE"

    .line 17
    .line 18
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 19
    .line 20
    .line 21
    const-string v1, "biliroaming_choose_image"

    .line 22
    .line 23
    invoke-static {v1}, Lapp/revanced/bilibili/utils/Utils;->zIf(Ljava/lang/String;)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    invoke-static {v0, v1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    invoke-virtual {p0, v0, p1}, Lcom/bilibili/lib/ui/BasePreferenceFragment;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_21
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_21} :catch_22

    .line 32
    .line 33
    .line 34
    return-void

    .line 35
    :catch_22
    const-string p0, "biliroaming_pls_install_file_manager"

    .line 36
    .line 37
    const/4 p1, 0x0

    .line 38
    new-array p1, p1, [Ljava/lang/Object;

    .line 39
    .line 40
    invoke-static {p0, p1}, Lapp/revanced/bilibili/utils/Toasts;->zIf(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 41
    .line 42
    .line 43
    return-void
.end method
