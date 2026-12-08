.class public abstract Lkofua/VIO;
.super Landroid/app/Application;
.source ""


# static fields
.field public static BTn:Z

.field public static final JQF:Landroid/graphics/Point;

.field public static final KHF:Ljava/util/HashMap;

.field public static final bitb:Landroid/os/Parcelable$Creator;

.field public static final iHvb:Ljava/util/ArrayDeque;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 1
    .line 2
    new-instance v0, Ljava/util/ArrayDeque;

    .line 3
    .line 4
    .line 5
    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    .line 6
    .line 7
    sput-object v0, Lkofua/VIO;->iHvb:Ljava/util/ArrayDeque;

    .line 8
    .line 9
    new-instance v0, Landroid/graphics/Point;

    .line 10
    .line 11
    .line 12
    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 13
    .line 14
    sput-object v0, Lkofua/VIO;->JQF:Landroid/graphics/Point;

    .line 15
    .line 16
    new-instance v0, Ljava/util/HashMap;

    .line 17
    .line 18
    .line 19
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 20
    .line 21
    sput-object v0, Lkofua/VIO;->KHF:Ljava/util/HashMap;

    .line 22
    .line 23
    sget-object v0, Landroid/content/pm/PackageInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 24
    .line 25
    sput-object v0, Lkofua/VIO;->bitb:Landroid/os/Parcelable$Creator;

    .line 26
    const/4 v0, 0x0

    .line 27
    .line 28
    sput-boolean v0, Lkofua/VIO;->BTn:Z

    .line 29
    .line 30
    const/16 v1, 0xa

    .line 31
    .line 32
    :try_start_1e
    const-string v2, "biliroamingx"

    .line 33
    .line 34
    .line 35
    invoke-static {v2}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_23
    .catchall {:try_start_1e .. :try_end_23} :catchall_24

    .line 36
    goto :goto_39

    .line 37
    :catchall_24
    move-exception v2

    .line 38
    .line 39
    const-string v3, "Failed to load biliroamingx library"

    .line 40
    .line 41
    .line 42
    invoke-static {v3, v1}, Lkofua/joS;->bBjb(Ljava/lang/String;C)Ljava/lang/StringBuilder;

    .line 43
    move-result-object v3

    .line 44
    .line 45
    .line 46
    invoke-static {v2}, Lkofua/FGqb;->bBjb(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 47
    move-result-object v2

    .line 48
    .line 49
    .line 50
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 51
    .line 52
    .line 53
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 54
    move-result-object v2

    .line 55
    .line 56
    .line 57
    invoke-static {v2}, Lkofua/joS;->YHab(Ljava/lang/String;)V

    .line 58
    .line 59
    :goto_39
    sget-object v2, Lapp/revanced/bilibili/utils/Utils;->iHvb:Landroid/app/Application;

    .line 60
    .line 61
    .line 62
    :try_start_3b
    invoke-static {}, Landroid/app/ActivityThread;->currentPackageName()Ljava/lang/String;

    .line 63
    move-result-object v2
    :try_end_3f
    .catchall {:try_start_3b .. :try_end_3f} :catchall_40

    .line 64
    goto :goto_42

    .line 65
    .line 66
    :catchall_40
    const-string v2, ""

    .line 67
    .line 68
    :goto_42
    const-string v3, "MIICVzCCAcCgAwIBAgIETzuw7DANBgkqhkiG9w0BAQUFADBvMQswCQYDVQQGEwJDTjESMBAGA1UECBMJR3Vhbmdkb25nMQ8wDQYDVQQHEwZaaHVoYWkxEzARBgNVBAoTCmRhbm1ha3UudHYxEzARBgNVBAsTCmRhbm1ha3UudHYxETAPBgNVBAMTCEJiY2FsbGVuMCAXDTEyMDIxNTEzMTk0MFoYDzIwNjYxMTE4MTMxOTQwWjBvMQswCQYDVQQGEwJDTjESMBAGA1UECBMJR3Vhbmdkb25nMQ8wDQYDVQQHEwZaaHVoYWkxEzARBgNVBAoTCmRhbm1ha3UudHYxEzARBgNVBAsTCmRhbm1ha3UudHYxETAPBgNVBAMTCEJiY2FsbGVuMIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQC/yXoLdjq+kkrwvAanfPzULANSIYvflMMGnuAEbXOazIDymmNXaUPTEL3Jn9+Ssxiyvrgqpu18HaK4MJtzaj1ajUU3BMXdtCL83POUW37sFWhOiYbKW+K87VYq/utk+ZIplrXtWKB4P3Ll1sUNsfsxQmrR9kpVWkhUMUNgH2wcEQIDAQABMA0GCSqGSIb3DQEBBQUAA4GBAAC3ZtZ7Mw69jZSmcEH8TNxjM36q5V9rsntK+o92nW1wIKoSoQRMN4SfJumqqrou4T4aAcRDMkKNeYMiE+GCOJQMy5WnhvpMhgLkmajgBo4tTIQnNzqeDUt429HxpcpBBpjM+YrYdGhKb+xUd4lzvJFPRKp7DmPt6c5SwM6ZtiB/"

    .line 69
    .line 70
    .line 71
    invoke-static {v2, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 72
    move-result-object v2

    .line 73
    .line 74
    .line 75
    filled-new-array {v2}, [Landroid/util/Pair;

    .line 76
    move-result-object v2

    .line 77
    .line 78
    const-class v3, Landroid/os/Parcel;

    .line 79
    .line 80
    new-instance v4, Lkofua/MFN;

    .line 81
    .line 82
    .line 83
    invoke-direct {v4, v2}, Lkofua/MFN;-><init>([Landroid/util/Pair;)V

    .line 84
    .line 85
    :try_start_53
    const-class v2, Landroid/content/pm/PackageInfo;

    .line 86
    .line 87
    const-string v5, "CREATOR"
    :try_end_57
    .catchall {:try_start_53 .. :try_end_57} :catchall_6f

    .line 88
    .line 89
    .line 90
    :try_start_57
    invoke-static {v2, v5}, Lkofua/CjI;->bitb(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 91
    move-result-object v2

    .line 92
    const/4 v5, 0x0

    .line 93
    .line 94
    .line 95
    invoke-virtual {v2, v5, v4}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_5f
    .catch Ljava/lang/IllegalAccessException; {:try_start_57 .. :try_end_5f} :catch_62
    .catch Ljava/lang/IllegalArgumentException; {:try_start_57 .. :try_end_5f} :catch_60
    .catchall {:try_start_57 .. :try_end_5f} :catchall_6f

    .line 96
    goto :goto_84

    .line 97
    :catch_60
    move-exception v2

    .line 98
    goto :goto_64

    .line 99
    :catch_62
    move-exception v2

    .line 100
    goto :goto_65

    .line 101
    :goto_64
    :try_start_64
    throw v2

    .line 102
    .line 103
    :goto_65
    new-instance v4, Ljava/lang/IllegalAccessError;

    .line 104
    .line 105
    .line 106
    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 107
    move-result-object v2

    .line 108
    .line 109
    .line 110
    invoke-direct {v4, v2}, Ljava/lang/IllegalAccessError;-><init>(Ljava/lang/String;)V

    .line 111
    throw v4
    :try_end_6f
    .catchall {:try_start_64 .. :try_end_6f} :catchall_6f

    .line 112
    :catchall_6f
    move-exception v2

    .line 113
    .line 114
    const-string v4, "Failed to set PackageInfo.CREATOR"

    .line 115
    .line 116
    .line 117
    invoke-static {v4, v1}, Lkofua/joS;->bBjb(Ljava/lang/String;C)Ljava/lang/StringBuilder;

    .line 118
    move-result-object v4

    .line 119
    .line 120
    .line 121
    invoke-static {v2}, Lkofua/FGqb;->bBjb(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 122
    move-result-object v2

    .line 123
    .line 124
    .line 125
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 126
    .line 127
    .line 128
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 129
    move-result-object v2

    .line 130
    .line 131
    .line 132
    invoke-static {v2}, Lkofua/joS;->YHab(Ljava/lang/String;)V

    .line 133
    .line 134
    :goto_84
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 135
    .line 136
    const/16 v4, 0x1c

    .line 137
    .line 138
    if-lt v2, v4, :cond_ab

    .line 139
    .line 140
    const-string v2, "Landroid/content/pm/PackageManager;"

    .line 141
    .line 142
    const-string v4, "Landroid/app/PropertyInvalidatedCache;"

    .line 143
    .line 144
    const-string v5, "Landroid/os/Parcel;"

    .line 145
    .line 146
    .line 147
    filled-new-array {v5, v2, v4}, [Ljava/lang/String;

    .line 148
    move-result-object v2

    .line 149
    .line 150
    sget-object v4, Lkofua/ZAW;->iHvb:Lsun/misc/Unsafe;

    .line 151
    .line 152
    sget-object v4, Lkofua/HeK;->iHvb:Ljava/util/HashSet;

    .line 153
    .line 154
    .line 155
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 156
    move-result-object v2

    .line 157
    .line 158
    .line 159
    invoke-interface {v4, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 160
    .line 161
    .line 162
    invoke-virtual {v4}, Ljava/util/HashSet;->size()I

    .line 163
    move-result v2

    .line 164
    .line 165
    new-array v2, v2, [Ljava/lang/String;

    .line 166
    .line 167
    .line 168
    invoke-virtual {v4, v2}, Ljava/util/HashSet;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 169
    .line 170
    .line 171
    invoke-static {v2}, Lkofua/ZAW;->JQF([Ljava/lang/String;)Z

    .line 172
    .line 173
    :cond_ab
    :try_start_ab
    const-class v2, Landroid/content/pm/PackageManager;

    .line 174
    .line 175
    const-string v4, "sPackageInfoCache"

    .line 176
    .line 177
    .line 178
    invoke-static {v2, v4}, Lkofua/CjI;->NFK(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    .line 179
    move-result-object v2

    .line 180
    .line 181
    const-string v4, "clear"

    .line 182
    .line 183
    new-array v0, v0, [Ljava/lang/Object;

    .line 184
    .line 185
    .line 186
    invoke-static {v2, v4, v0}, Lkofua/CjI;->iHvb(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_ba
    .catch Ljava/lang/NoSuchFieldError; {:try_start_ab .. :try_end_ba} :catch_d0
    .catchall {:try_start_ab .. :try_end_ba} :catchall_bb

    .line 187
    goto :goto_d0

    .line 188
    :catchall_bb
    move-exception v0

    .line 189
    .line 190
    const-string v2, "Failed to clear PackageManager.sPackageInfoCache"

    .line 191
    .line 192
    .line 193
    invoke-static {v2, v1}, Lkofua/joS;->bBjb(Ljava/lang/String;C)Ljava/lang/StringBuilder;

    .line 194
    move-result-object v2

    .line 195
    .line 196
    .line 197
    invoke-static {v0}, Lkofua/FGqb;->bBjb(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 198
    move-result-object v0

    .line 199
    .line 200
    .line 201
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 202
    .line 203
    .line 204
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 205
    move-result-object v0

    .line 206
    .line 207
    .line 208
    invoke-static {v0}, Lkofua/joS;->YHab(Ljava/lang/String;)V

    .line 209
    .line 210
    :catch_d0
    :goto_d0
    :try_start_d0
    const-string v0, "mCreators"

    .line 211
    .line 212
    .line 213
    invoke-static {v3, v0}, Lkofua/CjI;->NFK(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    .line 214
    move-result-object v0

    .line 215
    .line 216
    check-cast v0, Ljava/util/Map;

    .line 217
    .line 218
    .line 219
    invoke-interface {v0}, Ljava/util/Map;->clear()V
    :try_end_db
    .catch Ljava/lang/NoSuchFieldError; {:try_start_d0 .. :try_end_db} :catch_f1
    .catchall {:try_start_d0 .. :try_end_db} :catchall_dc

    .line 220
    goto :goto_f1

    .line 221
    :catchall_dc
    move-exception v0

    .line 222
    .line 223
    const-string v2, "Failed to clear Parcel.mCreators"

    .line 224
    .line 225
    .line 226
    invoke-static {v2, v1}, Lkofua/joS;->bBjb(Ljava/lang/String;C)Ljava/lang/StringBuilder;

    .line 227
    move-result-object v2

    .line 228
    .line 229
    .line 230
    invoke-static {v0}, Lkofua/FGqb;->bBjb(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 231
    move-result-object v0

    .line 232
    .line 233
    .line 234
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 235
    .line 236
    .line 237
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 238
    move-result-object v0

    .line 239
    .line 240
    .line 241
    invoke-static {v0}, Lkofua/joS;->YHab(Ljava/lang/String;)V

    .line 242
    .line 243
    :catch_f1
    :goto_f1
    :try_start_f1
    const-string v0, "sPairedCreators"

    .line 244
    .line 245
    .line 246
    invoke-static {v3, v0}, Lkofua/CjI;->NFK(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    .line 247
    move-result-object v0

    .line 248
    .line 249
    check-cast v0, Ljava/util/Map;

    .line 250
    .line 251
    .line 252
    invoke-interface {v0}, Ljava/util/Map;->clear()V
    :try_end_fc
    .catch Ljava/lang/NoSuchFieldError; {:try_start_f1 .. :try_end_fc} :catch_112
    .catchall {:try_start_f1 .. :try_end_fc} :catchall_fd

    .line 253
    goto :goto_112

    .line 254
    :catchall_fd
    move-exception v0

    .line 255
    .line 256
    const-string v2, "Failed to clear Parcel.sPairedCreators"

    .line 257
    .line 258
    .line 259
    invoke-static {v2, v1}, Lkofua/joS;->bBjb(Ljava/lang/String;C)Ljava/lang/StringBuilder;

    .line 260
    move-result-object v1

    .line 261
    .line 262
    .line 263
    invoke-static {v0}, Lkofua/FGqb;->bBjb(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 264
    move-result-object v0

    .line 265
    .line 266
    .line 267
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 268
    .line 269
    .line 270
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 271
    move-result-object v0

    .line 272
    .line 273
    .line 274
    invoke-static {v0}, Lkofua/joS;->YHab(Ljava/lang/String;)V

    .line 275
    :catch_112
    :goto_112
    return-void
.end method

.method public static BTn(Landroid/app/Activity;Landroid/content/Context;)Landroid/content/Context;
    .registers 4

    .line 1
    .line 2
    const-string v0, "onActivityPreAttachBaseContext"

    .line 3
    const/4 v1, 0x0

    .line 4
    .line 5
    .line 6
    invoke-static {p0, v0, v1}, Lkofua/Yerb;->iHvb(Landroid/app/Activity;Ljava/lang/String;Z)V

    .line 7
    .line 8
    .line 9
    invoke-static {}, Lkofua/VIO;->KHF()I

    .line 10
    move-result p0

    .line 11
    .line 12
    if-nez p0, :cond_d

    .line 13
    return-object p1

    .line 14
    .line 15
    .line 16
    :cond_d
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 17
    move-result-object v0

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 21
    move-result-object v0

    .line 22
    .line 23
    iput p0, v0, Landroid/content/res/Configuration;->densityDpi:I

    .line 24
    .line 25
    .line 26
    invoke-static {}, Lkofua/VIO;->iHvb()Landroid/util/Pair;

    .line 27
    move-result-object p0

    .line 28
    .line 29
    iget-object v1, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 30
    .line 31
    check-cast v1, Ljava/lang/Integer;

    .line 32
    .line 33
    .line 34
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 35
    move-result v1

    .line 36
    .line 37
    iput v1, v0, Landroid/content/res/Configuration;->screenWidthDp:I

    .line 38
    .line 39
    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 40
    .line 41
    check-cast p0, Ljava/lang/Integer;

    .line 42
    .line 43
    .line 44
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 45
    move-result p0

    .line 46
    .line 47
    iput p0, v0, Landroid/content/res/Configuration;->screenHeightDp:I

    .line 48
    .line 49
    .line 50
    invoke-virtual {p1, v0}, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    .line 51
    move-result-object p0

    .line 52
    return-object p0
.end method

.method public static JQF()Landroid/content/res/Resources;
    .registers 1

    .line 1
    .line 2
    sget-boolean v0, Lkofua/VIO;->BTn:Z

    .line 3
    .line 4
    if-nez v0, :cond_9

    .line 5
    .line 6
    .line 7
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    .line 8
    move-result-object v0

    .line 9
    return-object v0

    .line 10
    .line 11
    .line 12
    :cond_9
    invoke-static {}, Lapp/revanced/bilibili/utils/Utils;->getContext()Landroid/content/Context;

    .line 13
    move-result-object v0

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 17
    move-result-object v0

    .line 18
    return-object v0
.end method

.method public static KHF()I
    .registers 2

    .line 1
    .line 2
    sget v0, Lkofua/DKO;->iHvb:F

    .line 3
    const/4 v1, 0x0

    .line 4
    .line 5
    cmpl-float v1, v0, v1

    .line 6
    .line 7
    if-nez v1, :cond_9

    .line 8
    const/4 v0, 0x0

    .line 9
    return v0

    .line 10
    .line 11
    .line 12
    :cond_9
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    .line 13
    move-result-object v1

    .line 14
    .line 15
    .line 16
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 17
    move-result-object v1

    .line 18
    .line 19
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 20
    add-float/2addr v1, v0

    .line 21
    .line 22
    const/high16 v0, 0x43200000    # 160.0f

    .line 23
    mul-float/2addr v1, v0

    .line 24
    float-to-int v0, v1

    .line 25
    return v0
.end method

.method public static declared-synchronized bitb()Landroid/app/Activity;
    .registers 2

    .line 1
    .line 2
    const-class v0, Lkofua/VIO;

    .line 3
    monitor-enter v0

    .line 4
    .line 5
    :try_start_3
    sget-object v1, Lkofua/VIO;->iHvb:Ljava/util/ArrayDeque;

    .line 6
    .line 7
    .line 8
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    .line 9
    move-result-object v1

    .line 10
    .line 11
    check-cast v1, Ljava/lang/ref/WeakReference;

    .line 12
    .line 13
    if-eqz v1, :cond_17

    .line 14
    .line 15
    .line 16
    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 17
    move-result-object v1

    .line 18
    .line 19
    check-cast v1, Landroid/app/Activity;
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_15

    .line 20
    monitor-exit v0

    .line 21
    return-object v1

    .line 22
    :catchall_15
    move-exception v1

    .line 23
    goto :goto_1a

    .line 24
    :cond_17
    monitor-exit v0

    .line 25
    const/4 v0, 0x0

    .line 26
    return-object v0

    .line 27
    :goto_1a
    :try_start_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_1a .. :try_end_1b} :catchall_15

    .line 28
    throw v1
.end method

.method private static iHvb()Landroid/util/Pair;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1
    .line 2
    .line 3
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    .line 4
    move-result-object v0

    .line 5
    .line 6
    .line 7
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 8
    move-result-object v1

    .line 9
    .line 10
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 14
    move-result-object v2

    .line 15
    .line 16
    iget v2, v2, Landroid/content/res/Configuration;->screenWidthDp:I

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 20
    move-result-object v0

    .line 21
    .line 22
    iget v0, v0, Landroid/content/res/Configuration;->screenHeightDp:I

    .line 23
    .line 24
    .line 25
    invoke-static {}, Lapp/revanced/bilibili/utils/Utils;->getContext()Landroid/content/Context;

    .line 26
    move-result-object v3

    .line 27
    .line 28
    const-string v4, "window"

    .line 29
    .line 30
    .line 31
    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 32
    move-result-object v3

    .line 33
    .line 34
    check-cast v3, Landroid/view/WindowManager;

    .line 35
    .line 36
    .line 37
    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    .line 38
    move-result-object v3

    .line 39
    .line 40
    sget-object v4, Lkofua/VIO;->JQF:Landroid/graphics/Point;

    .line 41
    .line 42
    .line 43
    invoke-virtual {v3, v4}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 44
    .line 45
    iget v3, v4, Landroid/graphics/Point;->x:I

    .line 46
    .line 47
    iget v4, v4, Landroid/graphics/Point;->y:I

    .line 48
    int-to-float v2, v2

    .line 49
    mul-float/2addr v2, v1

    .line 50
    float-to-int v2, v2

    .line 51
    .line 52
    sub-int v2, v3, v2

    .line 53
    const/4 v5, 0x0

    .line 54
    .line 55
    .line 56
    invoke-static {v5, v2}, Ljava/lang/Math;->max(II)I

    .line 57
    move-result v2

    .line 58
    int-to-float v0, v0

    .line 59
    mul-float/2addr v0, v1

    .line 60
    float-to-int v0, v0

    .line 61
    .line 62
    sub-int v0, v4, v0

    .line 63
    .line 64
    .line 65
    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    .line 66
    move-result v0

    .line 67
    .line 68
    sget v5, Lkofua/DKO;->iHvb:F

    .line 69
    add-float/2addr v5, v1

    .line 70
    sub-int/2addr v3, v2

    .line 71
    int-to-float v1, v3

    .line 72
    div-float/2addr v1, v5

    .line 73
    float-to-int v1, v1

    .line 74
    sub-int/2addr v4, v0

    .line 75
    int-to-float v0, v4

    .line 76
    div-float/2addr v0, v5

    .line 77
    float-to-int v0, v0

    .line 78
    .line 79
    .line 80
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 81
    move-result-object v1

    .line 82
    .line 83
    .line 84
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 85
    move-result-object v0

    .line 86
    .line 87
    .line 88
    invoke-static {v1, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 89
    move-result-object v0

    .line 90
    return-object v0
.end method

.method public static moL()V
    .registers 3

    .line 1
    .line 2
    sget v0, Lkofua/DKO;->iHvb:F

    .line 3
    const/4 v1, 0x0

    .line 4
    .line 5
    cmpl-float v1, v0, v1

    .line 6
    .line 7
    if-eqz v1, :cond_3d

    .line 8
    .line 9
    .line 10
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    .line 11
    move-result-object v1

    .line 12
    .line 13
    .line 14
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 15
    move-result-object v1

    .line 16
    .line 17
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 18
    add-float/2addr v1, v0

    .line 19
    .line 20
    const/high16 v0, 0x43200000    # 160.0f

    .line 21
    mul-float/2addr v1, v0

    .line 22
    float-to-int v0, v1

    .line 23
    .line 24
    :try_start_16
    const-class v1, Landroid/graphics/Bitmap;

    .line 25
    .line 26
    const-string v2, "setDefaultDensity"

    .line 27
    .line 28
    .line 29
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 30
    move-result-object v0

    .line 31
    .line 32
    .line 33
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 34
    move-result-object v0

    .line 35
    .line 36
    .line 37
    invoke-static {v1, v2, v0}, Lkofua/CjI;->JQF(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_25
    .catchall {:try_start_16 .. :try_end_25} :catchall_26

    .line 38
    return-void

    .line 39
    :catchall_26
    move-exception v0

    .line 40
    .line 41
    const/16 v1, 0xa

    .line 42
    .line 43
    const-string v2, "Failed to update bitmap default density"

    .line 44
    .line 45
    .line 46
    invoke-static {v2, v1}, Lkofua/joS;->bBjb(Ljava/lang/String;C)Ljava/lang/StringBuilder;

    .line 47
    move-result-object v1

    .line 48
    .line 49
    .line 50
    invoke-static {v0}, Lkofua/FGqb;->bBjb(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 51
    move-result-object v0

    .line 52
    .line 53
    .line 54
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    .line 56
    .line 57
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 58
    move-result-object v0

    .line 59
    .line 60
    .line 61
    invoke-static {v0}, Lkofua/joS;->YHab(Ljava/lang/String;)V

    .line 62
    :cond_3d
    return-void
.end method

.method public static zIf(Landroid/app/Activity;Landroid/content/res/Configuration;)V
    .registers 5

    .line 1
    .line 2
    const-string v0, "onActivityPreConfigurationChanged"

    .line 3
    const/4 v1, 0x0

    .line 4
    .line 5
    .line 6
    invoke-static {p0, v0, v1}, Lkofua/Yerb;->iHvb(Landroid/app/Activity;Ljava/lang/String;Z)V

    .line 7
    .line 8
    .line 9
    invoke-static {}, Lkofua/VIO;->KHF()I

    .line 10
    move-result v0

    .line 11
    .line 12
    if-eqz v0, :cond_38

    .line 13
    .line 14
    iput v0, p1, Landroid/content/res/Configuration;->densityDpi:I

    .line 15
    .line 16
    .line 17
    invoke-static {}, Lkofua/VIO;->iHvb()Landroid/util/Pair;

    .line 18
    move-result-object v1

    .line 19
    .line 20
    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 21
    .line 22
    check-cast v2, Ljava/lang/Integer;

    .line 23
    .line 24
    .line 25
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 26
    move-result v2

    .line 27
    .line 28
    iput v2, p1, Landroid/content/res/Configuration;->screenWidthDp:I

    .line 29
    .line 30
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 31
    .line 32
    check-cast v1, Ljava/lang/Integer;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 36
    move-result v1

    .line 37
    .line 38
    iput v1, p1, Landroid/content/res/Configuration;->screenHeightDp:I

    .line 39
    .line 40
    .line 41
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 42
    move-result-object p0

    .line 43
    .line 44
    .line 45
    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 46
    move-result-object p0

    .line 47
    int-to-float p1, v0

    .line 48
    .line 49
    const/high16 v1, 0x43200000    # 160.0f

    .line 50
    div-float/2addr p1, v1

    .line 51
    .line 52
    iput v0, p0, Landroid/util/DisplayMetrics;->densityDpi:I

    .line 53
    .line 54
    iput p1, p0, Landroid/util/DisplayMetrics;->density:F

    .line 55
    .line 56
    iput p1, p0, Landroid/util/DisplayMetrics;->scaledDensity:F

    .line 57
    :cond_38
    return-void
.end method


# virtual methods
.method public attachBaseContext(Landroid/content/Context;)V
    .registers 5

    .line 1
    .line 2
    sput-object p0, Lapp/revanced/bilibili/utils/Utils;->iHvb:Landroid/app/Application;

    .line 3
    .line 4
    .line 5
    invoke-super {p0, p1}, Landroid/content/ContextWrapper;->attachBaseContext(Landroid/content/Context;)V

    .line 6
    .line 7
    sget-object p1, Lkofua/CEI;->zIf:Landroid/content/Context;

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 11
    move-result-object p0

    .line 12
    .line 13
    sput-object p0, Lkofua/CEI;->zIf:Landroid/content/Context;

    .line 14
    .line 15
    .line 16
    invoke-static {}, Lapp/revanced/bilibili/utils/Utils;->AhW()Z

    .line 17
    move-result p0

    .line 18
    const/4 p1, 0x1

    .line 19
    const/4 v0, 0x0

    .line 20
    .line 21
    if-eqz p0, :cond_2d

    .line 22
    .line 23
    sget p0, Lkofua/Qmh;->KHF:I

    .line 24
    .line 25
    sget-object p0, Lkofua/CEI;->zIf:Landroid/content/Context;

    .line 26
    .line 27
    if-nez p0, :cond_1c

    .line 28
    goto :goto_1d

    .line 29
    :cond_1c
    move-object v0, p0

    .line 30
    .line 31
    :goto_1d
    new-instance p0, Lkofua/Qmh;

    .line 32
    .line 33
    .line 34
    invoke-direct {p0, p1}, Lkofua/Qmh;-><init>(I)V

    .line 35
    .line 36
    new-instance v1, Landroid/content/IntentFilter;

    .line 37
    .line 38
    const-string v2, "biliroamingx.action.preferences.update"

    .line 39
    .line 40
    .line 41
    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    invoke-static {v0, p0, v1}, Lkofua/FGqb;->sOab(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    .line 45
    goto :goto_45

    .line 46
    .line 47
    :cond_2d
    sget p0, Lkofua/Qmh;->KHF:I

    .line 48
    .line 49
    sget-object p0, Lkofua/CEI;->zIf:Landroid/content/Context;

    .line 50
    .line 51
    if-nez p0, :cond_34

    .line 52
    goto :goto_35

    .line 53
    :cond_34
    move-object v0, p0

    .line 54
    .line 55
    :goto_35
    new-instance p0, Lkofua/Qmh;

    .line 56
    const/4 v1, 0x0

    .line 57
    .line 58
    .line 59
    invoke-direct {p0, v1}, Lkofua/Qmh;-><init>(I)V

    .line 60
    .line 61
    new-instance v1, Landroid/content/IntentFilter;

    .line 62
    .line 63
    const-string v2, "biliroamingx.action.preferences.sync"

    .line 64
    .line 65
    .line 66
    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 67
    .line 68
    .line 69
    invoke-static {v0, p0, v1}, Lkofua/FGqb;->sOab(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    .line 70
    .line 71
    :goto_45
    sput-boolean p1, Lkofua/VIO;->BTn:Z

    .line 72
    return-void
.end method

.method public getResources()Landroid/content/res/Resources;
    .registers 5

    .line 1
    .line 2
    .line 3
    invoke-super {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 4
    move-result-object p0

    .line 5
    .line 6
    sget-boolean v0, Lkofua/VIO;->BTn:Z

    .line 7
    .line 8
    if-nez v0, :cond_9

    .line 9
    goto :goto_3b

    .line 10
    .line 11
    .line 12
    :cond_9
    invoke-static {}, Lkofua/VIO;->KHF()I

    .line 13
    move-result v0

    .line 14
    .line 15
    if-eqz v0, :cond_3b

    .line 16
    .line 17
    .line 18
    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 19
    move-result-object v1

    .line 20
    int-to-float v2, v0

    .line 21
    .line 22
    const/high16 v3, 0x43200000    # 160.0f

    .line 23
    div-float/2addr v2, v3

    .line 24
    .line 25
    iput v0, v1, Landroid/util/DisplayMetrics;->densityDpi:I

    .line 26
    .line 27
    iput v2, v1, Landroid/util/DisplayMetrics;->density:F

    .line 28
    .line 29
    iput v2, v1, Landroid/util/DisplayMetrics;->scaledDensity:F

    .line 30
    .line 31
    .line 32
    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 33
    move-result-object v1

    .line 34
    .line 35
    iput v0, v1, Landroid/content/res/Configuration;->densityDpi:I

    .line 36
    .line 37
    .line 38
    invoke-static {}, Lkofua/VIO;->iHvb()Landroid/util/Pair;

    .line 39
    move-result-object v0

    .line 40
    .line 41
    iget-object v2, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 42
    .line 43
    check-cast v2, Ljava/lang/Integer;

    .line 44
    .line 45
    .line 46
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 47
    move-result v2

    .line 48
    .line 49
    iput v2, v1, Landroid/content/res/Configuration;->screenWidthDp:I

    .line 50
    .line 51
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 52
    .line 53
    check-cast v0, Ljava/lang/Integer;

    .line 54
    .line 55
    .line 56
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 57
    move-result v0

    .line 58
    .line 59
    iput v0, v1, Landroid/content/res/Configuration;->screenHeightDp:I

    .line 60
    :cond_3b
    :goto_3b
    return-object p0
.end method

.method public onCreate()V
    .registers 11

    .line 1
    .line 2
    .line 3
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 4
    .line 5
    .line 6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 7
    move-result-wide v0

    .line 8
    .line 9
    new-instance v2, Lkofua/Yerb;

    .line 10
    .line 11
    .line 12
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 13
    const/4 v3, 0x1

    .line 14
    .line 15
    iput-boolean v3, v2, Lkofua/Yerb;->iHvb:Z

    .line 16
    .line 17
    .line 18
    invoke-super {p0, v2}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 19
    .line 20
    new-instance v2, Lkofua/fBob;

    .line 21
    .line 22
    .line 23
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 24
    .line 25
    .line 26
    invoke-super {p0, v2}, Landroid/app/Application;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    .line 27
    .line 28
    .line 29
    invoke-static {}, Lkofua/VIO;->moL()V

    .line 30
    .line 31
    sget p0, Lkofua/Qmh;->KHF:I

    .line 32
    .line 33
    .line 34
    invoke-static {}, Lapp/revanced/bilibili/utils/Utils;->getContext()Landroid/content/Context;

    .line 35
    move-result-object p0

    .line 36
    .line 37
    new-instance v2, Lkofua/Qmh;

    .line 38
    const/4 v4, 0x2

    .line 39
    .line 40
    .line 41
    invoke-direct {v2, v4}, Lkofua/Qmh;-><init>(I)V

    .line 42
    .line 43
    new-instance v5, Landroid/content/IntentFilter;

    .line 44
    .line 45
    const-string v6, "com.bilibili.passport.ACTION_MSG"

    .line 46
    .line 47
    .line 48
    invoke-direct {v5, v6}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    invoke-static {p0, v2, v5}, Lkofua/FGqb;->sOab(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    .line 52
    .line 53
    .line 54
    invoke-static {}, Lkofua/Hhkb;->BTn()V

    .line 55
    .line 56
    .line 57
    invoke-static {}, Lapp/revanced/bilibili/utils/Utils;->AhW()Z

    .line 58
    move-result p0

    .line 59
    .line 60
    if-eqz p0, :cond_139

    .line 61
    .line 62
    const-string p0, "bilix_account_info"

    .line 63
    .line 64
    .line 65
    invoke-static {p0, v3}, Lapp/revanced/bilibili/utils/Utils;->blkvPrefsByName(Ljava/lang/String;Z)Landroid/content/SharedPreferences;

    .line 66
    move-result-object p0

    .line 67
    .line 68
    const-string v2, "migrated"

    .line 69
    const/4 v3, 0x0

    .line 70
    .line 71
    .line 72
    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 73
    move-result v2

    .line 74
    .line 75
    if-eqz v2, :cond_a1

    .line 76
    .line 77
    .line 78
    invoke-static {}, Lapp/revanced/bilibili/utils/Utils;->getContext()Landroid/content/Context;

    .line 79
    move-result-object v2

    .line 80
    .line 81
    const-string v5, "bili.passport.auth"

    .line 82
    .line 83
    .line 84
    invoke-virtual {v2, v5, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 85
    move-result-object v2

    .line 86
    .line 87
    .line 88
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 89
    move-result-object v2

    .line 90
    .line 91
    .line 92
    invoke-interface {p0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    .line 93
    move-result-object v5

    .line 94
    .line 95
    .line 96
    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 97
    move-result-object v5

    .line 98
    .line 99
    .line 100
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 101
    move-result-object v5

    .line 102
    .line 103
    .line 104
    :cond_65
    :goto_65
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 105
    move-result v6

    .line 106
    .line 107
    if-eqz v6, :cond_94

    .line 108
    .line 109
    .line 110
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 111
    move-result-object v6

    .line 112
    .line 113
    check-cast v6, Ljava/util/Map$Entry;

    .line 114
    .line 115
    .line 116
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 117
    move-result-object v7

    .line 118
    .line 119
    check-cast v7, Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 123
    move-result-object v6

    .line 124
    .line 125
    instance-of v8, v6, Ljava/lang/String;

    .line 126
    .line 127
    if-eqz v8, :cond_65

    .line 128
    .line 129
    check-cast v6, Ljava/lang/String;

    .line 130
    .line 131
    .line 132
    invoke-static {v6, v3}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 133
    move-result-object v6

    .line 134
    .line 135
    .line 136
    invoke-static {v6}, Lkofua/FGqb;->JQF([B)[B

    .line 137
    move-result-object v6

    .line 138
    .line 139
    sget-object v8, Lkofua/Qmlb;->iHvb:Ljava/nio/charset/Charset;

    .line 140
    .line 141
    new-instance v9, Ljava/lang/String;

    .line 142
    .line 143
    .line 144
    invoke-direct {v9, v6, v8}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 145
    .line 146
    .line 147
    invoke-interface {v2, v7, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 148
    goto :goto_65

    .line 149
    .line 150
    .line 151
    :cond_94
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 152
    .line 153
    .line 154
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 155
    move-result-object p0

    .line 156
    .line 157
    .line 158
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    .line 159
    .line 160
    .line 161
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 162
    .line 163
    :cond_a1
    sget-object p0, Lkofua/pyS;->iHvb:Lkofua/huw;

    .line 164
    .line 165
    .line 166
    invoke-virtual {p0}, Lkofua/aud;->iHvb()Ljava/lang/Object;

    .line 167
    move-result-object p0

    .line 168
    .line 169
    check-cast p0, Ljava/lang/Boolean;

    .line 170
    .line 171
    .line 172
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 173
    move-result p0

    .line 174
    .line 175
    if-nez p0, :cond_b0

    .line 176
    goto :goto_d4

    .line 177
    .line 178
    .line 179
    :cond_b0
    :try_start_b0
    invoke-static {}, Lkofua/FGqb;->YHab()Ljava/io/File;

    .line 180
    move-result-object p0

    .line 181
    .line 182
    sget-object v2, Lkofua/FGqb;->zIf:Lkofua/hQX;

    .line 183
    .line 184
    .line 185
    invoke-virtual {v2}, Lkofua/hQX;->getValue()Ljava/lang/Object;

    .line 186
    move-result-object v2

    .line 187
    .line 188
    check-cast v2, Ljava/io/File;

    .line 189
    .line 190
    .line 191
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    .line 192
    move-result v3

    .line 193
    .line 194
    if-eqz v3, :cond_ce

    .line 195
    .line 196
    .line 197
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    .line 198
    move-result v3

    .line 199
    .line 200
    if-eqz v3, :cond_cb

    .line 201
    .line 202
    .line 203
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 204
    .line 205
    .line 206
    :cond_cb
    invoke-virtual {p0, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 207
    .line 208
    .line 209
    :cond_ce
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 210
    .line 211
    .line 212
    invoke-virtual {p0}, Ljava/io/File;->createNewFile()Z
    :try_end_d4
    .catchall {:try_start_b0 .. :try_end_d4} :catchall_d4

    .line 213
    .line 214
    .line 215
    :catchall_d4
    :goto_d4
    invoke-static {}, Lkofua/FGqb;->iHvb()V

    .line 216
    .line 217
    sget-object p0, Lkofua/lIQ;->iHvb:Ljava/io/File;

    .line 218
    .line 219
    new-instance p0, Lkofua/Tskb;

    .line 220
    .line 221
    const/16 v2, 0xb

    .line 222
    .line 223
    .line 224
    invoke-direct {p0, v2}, Lkofua/Tskb;-><init>(I)V

    .line 225
    .line 226
    const-wide/16 v2, 0x0

    .line 227
    .line 228
    .line 229
    invoke-static {v2, v3, p0}, Lapp/revanced/bilibili/utils/Utils;->iHvb(JLjava/lang/Runnable;)V

    .line 230
    .line 231
    sget-object p0, Lkofua/UFL;->bBjb:Lkofua/hQX;

    .line 232
    .line 233
    .line 234
    invoke-static {}, Lkofua/UdY;->HGbb()Lkofua/UFL;

    .line 235
    move-result-object p0

    .line 236
    .line 237
    new-instance v2, Lkofua/OIab;

    .line 238
    const/4 v3, 0x7

    .line 239
    .line 240
    .line 241
    invoke-direct {v2, v3}, Lkofua/OIab;-><init>(I)V

    .line 242
    .line 243
    .line 244
    invoke-virtual {p0, v2}, Lkofua/UFL;->iHvb(Lkofua/Jwhb;)V

    .line 245
    .line 246
    .line 247
    invoke-static {}, Lapp/revanced/bilibili/utils/Utils;->getContext()Landroid/content/Context;

    .line 248
    move-result-object p0

    .line 249
    .line 250
    new-instance v2, Lkofua/Qmh;

    .line 251
    const/4 v3, 0x3

    .line 252
    .line 253
    .line 254
    invoke-direct {v2, v3}, Lkofua/Qmh;-><init>(I)V

    .line 255
    .line 256
    new-instance v5, Landroid/content/IntentFilter;

    .line 257
    .line 258
    .line 259
    invoke-static {}, Lapp/revanced/bilibili/utils/Utils;->getContext()Landroid/content/Context;

    .line 260
    move-result-object v6

    .line 261
    .line 262
    .line 263
    invoke-virtual {v6}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 264
    move-result-object v6

    .line 265
    .line 266
    new-instance v7, Ljava/lang/StringBuilder;

    .line 267
    .line 268
    .line 269
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 270
    .line 271
    .line 272
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 273
    .line 274
    const-string v6, ".garb.GARB_CHANGE"

    .line 275
    .line 276
    .line 277
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 278
    .line 279
    .line 280
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 281
    move-result-object v6

    .line 282
    .line 283
    .line 284
    invoke-direct {v5, v6}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 285
    .line 286
    const/16 v6, -0x64

    .line 287
    .line 288
    .line 289
    invoke-virtual {v5, v6}, Landroid/content/IntentFilter;->setPriority(I)V

    .line 290
    .line 291
    .line 292
    invoke-static {p0, v2, v5}, Lkofua/FGqb;->sOab(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    .line 293
    .line 294
    new-instance p0, Lkofua/Tskb;

    .line 295
    .line 296
    .line 297
    invoke-direct {p0, v4}, Lkofua/Tskb;-><init>(I)V

    .line 298
    .line 299
    const-wide/16 v4, 0x1f4

    .line 300
    .line 301
    .line 302
    invoke-static {v4, v5, p0}, Lapp/revanced/bilibili/utils/Utils;->iHvb(JLjava/lang/Runnable;)V

    .line 303
    .line 304
    new-instance p0, Lkofua/Tskb;

    .line 305
    .line 306
    .line 307
    invoke-direct {p0, v3}, Lkofua/Tskb;-><init>(I)V

    .line 308
    .line 309
    const-wide/16 v2, 0x7d0

    .line 310
    .line 311
    .line 312
    invoke-static {v2, v3, p0}, Lapp/revanced/bilibili/utils/Utils;->iHvb(JLjava/lang/Runnable;)V

    invoke-static {}, Lapp/revanced/bilibili/ext/AutoChargeManager;->scheduleOnAppStart()V

    .line 313
    goto :goto_148

    .line 314
    .line 315
    .line 316
    :cond_139
    invoke-static {}, Lapp/revanced/bilibili/utils/Utils;->KHF()Ljava/lang/String;

    .line 317
    move-result-object p0

    .line 318
    .line 319
    const-string v2, ":web"

    .line 320
    .line 321
    .line 322
    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 323
    move-result p0

    .line 324
    .line 325
    if-eqz p0, :cond_148

    .line 326
    .line 327
    .line 328
    invoke-static {}, Lkofua/FGqb;->iHvb()V

    .line 329
    .line 330
    .line 331
    :cond_148
    :goto_148
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 332
    move-result-wide v2

    .line 333
    .line 334
    sget-object p0, Lkofua/pyS;->iHvb:Lkofua/huw;

    .line 335
    .line 336
    .line 337
    invoke-virtual {p0}, Lkofua/aud;->iHvb()Ljava/lang/Object;

    .line 338
    move-result-object p0

    .line 339
    .line 340
    check-cast p0, Ljava/lang/Boolean;

    .line 341
    .line 342
    .line 343
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 344
    move-result p0

    .line 345
    .line 346
    if-eqz p0, :cond_17d

    .line 347
    .line 348
    .line 349
    invoke-static {}, Lapp/revanced/bilibili/utils/Utils;->KHF()Ljava/lang/String;

    .line 350
    move-result-object p0

    .line 351
    sub-long/2addr v2, v0

    .line 352
    .line 353
    new-instance v0, Ljava/lang/StringBuilder;

    .line 354
    .line 355
    const-string v1, "Initializing BiliRoamingX on process "

    .line 356
    .line 357
    .line 358
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 359
    .line 360
    .line 361
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 362
    .line 363
    const-string p0, " cost "

    .line 364
    .line 365
    .line 366
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 367
    .line 368
    .line 369
    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 370
    .line 371
    const-string p0, " ms"

    .line 372
    .line 373
    .line 374
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 375
    .line 376
    .line 377
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 378
    move-result-object p0

    .line 379
    .line 380
    .line 381
    invoke-static {p0}, Lkofua/joS;->hLrb(Ljava/lang/String;)V

    .line 382
    :cond_17d
    return-void
.end method
