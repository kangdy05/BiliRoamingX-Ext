.class public abstract Lkofua/DBu;
.super Landroid/app/Application;
.source ""


# static fields
.field public static final BN:Ljava/util/ArrayDeque;

.field public static final eZX:Ljava/util/HashMap;

.field public static final jAJ:Landroid/graphics/Point;

.field public static kycb:Z

.field public static final vuD:Landroid/os/Parcelable$Creator;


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
    sput-object v0, Lkofua/DBu;->BN:Ljava/util/ArrayDeque;

    .line 8
    .line 9
    new-instance v0, Landroid/graphics/Point;

    .line 10
    .line 11
    .line 12
    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 13
    .line 14
    sput-object v0, Lkofua/DBu;->jAJ:Landroid/graphics/Point;

    .line 15
    .line 16
    new-instance v0, Ljava/util/HashMap;

    .line 17
    .line 18
    .line 19
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 20
    .line 21
    sput-object v0, Lkofua/DBu;->eZX:Ljava/util/HashMap;

    .line 22
    .line 23
    sget-object v0, Landroid/content/pm/PackageInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 24
    .line 25
    sput-object v0, Lkofua/DBu;->vuD:Landroid/os/Parcelable$Creator;

    .line 26
    const/4 v0, 0x0

    .line 27
    .line 28
    sput-boolean v0, Lkofua/DBu;->kycb:Z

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
    invoke-static {v3, v1}, Lkofua/KqH;->uckb(Ljava/lang/String;C)Ljava/lang/StringBuilder;

    .line 43
    move-result-object v3

    .line 44
    .line 45
    .line 46
    invoke-static {v2}, Lkofua/QjK;->uckb(Ljava/lang/Throwable;)Ljava/lang/String;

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
    invoke-static {v2}, Lkofua/KqH;->Nygb(Ljava/lang/String;)V

    .line 58
    .line 59
    :goto_39
    sget-object v2, Lapp/revanced/bilibili/utils/Utils;->BN:Landroid/app/Application;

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
    new-instance v4, Lkofua/TbO;

    .line 81
    .line 82
    .line 83
    invoke-direct {v4, v2}, Lkofua/TbO;-><init>([Landroid/util/Pair;)V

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
    invoke-static {v2, v5}, Lkofua/heZ;->vuD(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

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
    invoke-static {v4, v1}, Lkofua/KqH;->uckb(Ljava/lang/String;C)Ljava/lang/StringBuilder;

    .line 118
    move-result-object v4

    .line 119
    .line 120
    .line 121
    invoke-static {v2}, Lkofua/QjK;->uckb(Ljava/lang/Throwable;)Ljava/lang/String;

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
    invoke-static {v2}, Lkofua/KqH;->Nygb(Ljava/lang/String;)V

    .line 133
    .line 134
    :goto_84
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 135
    .line 136
    const/16 v4, 0x1c

    .line 137
    .line 138
    if-lt v2, v4, :cond_97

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
    .line 151
    invoke-static {v2}, Lkofua/mXf;->BN([Ljava/lang/String;)V

    .line 152
    .line 153
    :cond_97
    :try_start_97
    const-class v2, Landroid/content/pm/PackageManager;

    .line 154
    .line 155
    const-string v4, "sPackageInfoCache"

    .line 156
    .line 157
    .line 158
    invoke-static {v2, v4}, Lkofua/heZ;->UfJ(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    .line 159
    move-result-object v2

    .line 160
    .line 161
    const-string v4, "clear"

    .line 162
    .line 163
    new-array v0, v0, [Ljava/lang/Object;

    .line 164
    .line 165
    .line 166
    invoke-static {v2, v4, v0}, Lkofua/heZ;->BN(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_97 .. :try_end_a6} :catch_bc
    .catchall {:try_start_97 .. :try_end_a6} :catchall_a7

    .line 167
    goto :goto_bc

    .line 168
    :catchall_a7
    move-exception v0

    .line 169
    .line 170
    const-string v2, "Failed to clear PackageManager.sPackageInfoCache"

    .line 171
    .line 172
    .line 173
    invoke-static {v2, v1}, Lkofua/KqH;->uckb(Ljava/lang/String;C)Ljava/lang/StringBuilder;

    .line 174
    move-result-object v2

    .line 175
    .line 176
    .line 177
    invoke-static {v0}, Lkofua/QjK;->uckb(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 178
    move-result-object v0

    .line 179
    .line 180
    .line 181
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 182
    .line 183
    .line 184
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 185
    move-result-object v0

    .line 186
    .line 187
    .line 188
    invoke-static {v0}, Lkofua/KqH;->Nygb(Ljava/lang/String;)V

    .line 189
    .line 190
    :catch_bc
    :goto_bc
    :try_start_bc
    const-string v0, "mCreators"

    .line 191
    .line 192
    .line 193
    invoke-static {v3, v0}, Lkofua/heZ;->UfJ(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    .line 194
    move-result-object v0

    .line 195
    .line 196
    check-cast v0, Ljava/util/Map;

    .line 197
    .line 198
    .line 199
    invoke-interface {v0}, Ljava/util/Map;->clear()V
    :try_end_c7
    .catch Ljava/lang/NoSuchFieldError; {:try_start_bc .. :try_end_c7} :catch_dd
    .catchall {:try_start_bc .. :try_end_c7} :catchall_c8

    .line 200
    goto :goto_dd

    .line 201
    :catchall_c8
    move-exception v0

    .line 202
    .line 203
    const-string v2, "Failed to clear Parcel.mCreators"

    .line 204
    .line 205
    .line 206
    invoke-static {v2, v1}, Lkofua/KqH;->uckb(Ljava/lang/String;C)Ljava/lang/StringBuilder;

    .line 207
    move-result-object v2

    .line 208
    .line 209
    .line 210
    invoke-static {v0}, Lkofua/QjK;->uckb(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 211
    move-result-object v0

    .line 212
    .line 213
    .line 214
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 215
    .line 216
    .line 217
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 218
    move-result-object v0

    .line 219
    .line 220
    .line 221
    invoke-static {v0}, Lkofua/KqH;->Nygb(Ljava/lang/String;)V

    .line 222
    .line 223
    :catch_dd
    :goto_dd
    :try_start_dd
    const-string v0, "sPairedCreators"

    .line 224
    .line 225
    .line 226
    invoke-static {v3, v0}, Lkofua/heZ;->UfJ(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    .line 227
    move-result-object v0

    .line 228
    .line 229
    check-cast v0, Ljava/util/Map;

    .line 230
    .line 231
    .line 232
    invoke-interface {v0}, Ljava/util/Map;->clear()V
    :try_end_e8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_dd .. :try_end_e8} :catch_fe
    .catchall {:try_start_dd .. :try_end_e8} :catchall_e9

    .line 233
    goto :goto_fe

    .line 234
    :catchall_e9
    move-exception v0

    .line 235
    .line 236
    const-string v2, "Failed to clear Parcel.sPairedCreators"

    .line 237
    .line 238
    .line 239
    invoke-static {v2, v1}, Lkofua/KqH;->uckb(Ljava/lang/String;C)Ljava/lang/StringBuilder;

    .line 240
    move-result-object v1

    .line 241
    .line 242
    .line 243
    invoke-static {v0}, Lkofua/QjK;->uckb(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 244
    move-result-object v0

    .line 245
    .line 246
    .line 247
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 248
    .line 249
    .line 250
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 251
    move-result-object v0

    .line 252
    .line 253
    .line 254
    invoke-static {v0}, Lkofua/KqH;->Nygb(Ljava/lang/String;)V

    .line 255
    :catch_fe
    :goto_fe
    return-void
.end method

.method private static BN()Landroid/util/Pair;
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
    sget-object v4, Lkofua/DBu;->jAJ:Landroid/graphics/Point;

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
    sget v5, Lkofua/bdr;->BN:F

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

.method public static FWH()V
    .registers 3

    .line 1
    .line 2
    sget v0, Lkofua/bdr;->BN:F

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
    invoke-static {v1, v2, v0}, Lkofua/heZ;->jAJ(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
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
    invoke-static {v2, v1}, Lkofua/KqH;->uckb(Ljava/lang/String;C)Ljava/lang/StringBuilder;

    .line 47
    move-result-object v1

    .line 48
    .line 49
    .line 50
    invoke-static {v0}, Lkofua/QjK;->uckb(Ljava/lang/Throwable;)Ljava/lang/String;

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
    invoke-static {v0}, Lkofua/KqH;->Nygb(Ljava/lang/String;)V

    .line 62
    :cond_3d
    return-void
.end method

.method public static NNp(Landroid/app/Activity;Landroid/content/res/Configuration;)V
    .registers 5

    .line 1
    .line 2
    const-string v0, "onActivityPreConfigurationChanged"

    .line 3
    const/4 v1, 0x0

    .line 4
    .line 5
    .line 6
    invoke-static {p0, v0, v1}, Lkofua/Umn;->BN(Landroid/app/Activity;Ljava/lang/String;Z)V

    .line 7
    .line 8
    .line 9
    invoke-static {}, Lkofua/DBu;->eZX()I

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
    invoke-static {}, Lkofua/DBu;->BN()Landroid/util/Pair;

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

.method public static eZX()I
    .registers 2

    .line 1
    .line 2
    sget v0, Lkofua/bdr;->BN:F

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

.method public static jAJ()Landroid/content/res/Resources;
    .registers 1

    .line 1
    .line 2
    sget-boolean v0, Lkofua/DBu;->kycb:Z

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

.method public static kycb(Landroid/app/Activity;Landroid/content/Context;)Landroid/content/Context;
    .registers 4

    .line 1
    .line 2
    const-string v0, "onActivityPreAttachBaseContext"

    .line 3
    const/4 v1, 0x0

    .line 4
    .line 5
    .line 6
    invoke-static {p0, v0, v1}, Lkofua/Umn;->BN(Landroid/app/Activity;Ljava/lang/String;Z)V

    .line 7
    .line 8
    .line 9
    invoke-static {}, Lkofua/DBu;->eZX()I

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
    invoke-static {}, Lkofua/DBu;->BN()Landroid/util/Pair;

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

.method public static declared-synchronized vuD()Landroid/app/Activity;
    .registers 2

    .line 1
    .line 2
    const-class v0, Lkofua/DBu;

    .line 3
    monitor-enter v0

    .line 4
    .line 5
    :try_start_3
    sget-object v1, Lkofua/DBu;->BN:Ljava/util/ArrayDeque;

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


# virtual methods
.method public attachBaseContext(Landroid/content/Context;)V
    .registers 5

    .line 1
    .line 2
    sput-object p0, Lapp/revanced/bilibili/utils/Utils;->BN:Landroid/app/Application;

    .line 3
    .line 4
    .line 5
    invoke-super {p0, p1}, Landroid/content/ContextWrapper;->attachBaseContext(Landroid/content/Context;)V

    .line 6
    .line 7
    sget-object p1, Lkofua/uNh;->NNp:Landroid/content/Context;

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 11
    move-result-object p0

    .line 12
    .line 13
    sput-object p0, Lkofua/uNh;->NNp:Landroid/content/Context;

    .line 14
    .line 15
    .line 16
    invoke-static {}, Lapp/revanced/bilibili/utils/Utils;->AFdb()Z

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
    sget p0, Lkofua/Vrub;->eZX:I

    .line 24
    .line 25
    sget-object p0, Lkofua/uNh;->NNp:Landroid/content/Context;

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
    new-instance p0, Lkofua/Vrub;

    .line 32
    .line 33
    .line 34
    invoke-direct {p0, p1}, Lkofua/Vrub;-><init>(I)V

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
    invoke-static {v0, p0, v1}, Lkofua/QjK;->pnd(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    .line 45
    goto :goto_45

    .line 46
    .line 47
    :cond_2d
    sget p0, Lkofua/Vrub;->eZX:I

    .line 48
    .line 49
    sget-object p0, Lkofua/uNh;->NNp:Landroid/content/Context;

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
    new-instance p0, Lkofua/Vrub;

    .line 56
    const/4 v1, 0x0

    .line 57
    .line 58
    .line 59
    invoke-direct {p0, v1}, Lkofua/Vrub;-><init>(I)V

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
    invoke-static {v0, p0, v1}, Lkofua/QjK;->pnd(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    .line 70
    .line 71
    :goto_45
    sput-boolean p1, Lkofua/DBu;->kycb:Z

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
    sget-boolean v0, Lkofua/DBu;->kycb:Z

    .line 7
    .line 8
    if-nez v0, :cond_9

    .line 9
    goto :goto_3b

    .line 10
    .line 11
    .line 12
    :cond_9
    invoke-static {}, Lkofua/DBu;->eZX()I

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
    invoke-static {}, Lkofua/DBu;->BN()Landroid/util/Pair;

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
    const-string v2, "Disabled ColorOS automatic View Seamless transitions"

    .line 10
    .line 11
    sget-object v3, Lkofua/jnjb;->Fjfb:Lkofua/dnab;

    .line 12
    .line 13
    .line 14
    invoke-virtual {v3}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 15
    move-result-object v3

    .line 16
    .line 17
    check-cast v3, Ljava/lang/Boolean;

    .line 18
    .line 19
    .line 20
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    .line 21
    move-result v3

    .line 22
    const/4 v4, 0x0

    .line 23
    const/4 v5, 0x1

    .line 24
    .line 25
    if-nez v3, :cond_1a

    .line 26
    goto :goto_71

    .line 27
    .line 28
    :cond_1a
    :try_start_1a
    const-string v3, "android.app.viewseamless.OplusViewSeamlessRemoteManager"

    .line 29
    .line 30
    .line 31
    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 32
    move-result-object v3

    .line 33
    .line 34
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 35
    .line 36
    const/16 v7, 0x1c

    .line 37
    .line 38
    if-lt v6, v7, :cond_36

    .line 39
    .line 40
    new-array v6, v5, [Ljava/lang/String;

    .line 41
    .line 42
    const-string v7, "Landroid/app/viewseamless/OplusViewSeamlessRemoteManager;"

    .line 43
    .line 44
    aput-object v7, v6, v4

    .line 45
    .line 46
    .line 47
    invoke-static {v6}, Lkofua/mXf;->BN([Ljava/lang/String;)V

    .line 48
    goto :goto_36

    .line 49
    :catch_30
    move-exception v2

    .line 50
    goto :goto_64

    .line 51
    :catch_32
    move-exception v2

    .line 52
    goto :goto_64

    .line 53
    :catch_34
    move-exception v2

    .line 54
    goto :goto_64

    .line 55
    .line 56
    :cond_36
    :goto_36
    const-string v6, "getInstance"

    .line 57
    const/4 v7, 0x0

    .line 58
    .line 59
    .line 60
    invoke-virtual {v3, v6, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 61
    move-result-object v6

    .line 62
    .line 63
    .line 64
    invoke-virtual {v6, v7, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    move-result-object v6

    .line 66
    .line 67
    const-string v8, "mSeamlessThirdParty"

    .line 68
    .line 69
    .line 70
    invoke-virtual {v3, v8}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 71
    move-result-object v3

    .line 72
    .line 73
    .line 74
    invoke-virtual {v3, v5}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 75
    .line 76
    .line 77
    invoke-virtual {v3, v6, v7}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 78
    .line 79
    sget-object v3, Lkofua/jnjb;->BN:Lkofua/dnab;

    .line 80
    .line 81
    .line 82
    invoke-virtual {v3}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 83
    move-result-object v3

    .line 84
    .line 85
    check-cast v3, Ljava/lang/Boolean;

    .line 86
    .line 87
    .line 88
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    .line 89
    move-result v3

    .line 90
    .line 91
    if-eqz v3, :cond_71

    .line 92
    .line 93
    new-instance v3, Lkofua/FKjb;

    .line 94
    .line 95
    .line 96
    invoke-direct {v3, v4}, Lkofua/FKjb;-><init>(I)V

    .line 97
    .line 98
    .line 99
    invoke-static {v2, v3}, Lkofua/JbZ;->eZX(Ljava/lang/String;Ljava/util/function/Consumer;)V
    :try_end_63
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1a .. :try_end_63} :catch_71
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1a .. :try_end_63} :catch_34
    .catch Ljava/lang/RuntimeException; {:try_start_1a .. :try_end_63} :catch_32
    .catch Ljava/lang/LinkageError; {:try_start_1a .. :try_end_63} :catch_30

    .line 100
    goto :goto_71

    .line 101
    .line 102
    .line 103
    :goto_64
    invoke-static {v2}, Lkofua/QjK;->uckb(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 104
    move-result-object v2

    .line 105
    .line 106
    const-string v3, "Failed to disable ColorOS automatic View Seamless transitions\n"

    .line 107
    .line 108
    .line 109
    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 110
    move-result-object v2

    .line 111
    .line 112
    .line 113
    invoke-static {v2}, Lkofua/KqH;->Nygb(Ljava/lang/String;)V

    .line 114
    .line 115
    :catch_71
    :cond_71
    :goto_71
    new-instance v2, Lkofua/Umn;

    .line 116
    .line 117
    .line 118
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 119
    .line 120
    iput-boolean v5, v2, Lkofua/Umn;->BN:Z

    .line 121
    .line 122
    .line 123
    invoke-super {p0, v2}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 124
    .line 125
    new-instance v2, Lkofua/BJrb;

    .line 126
    .line 127
    .line 128
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 129
    .line 130
    .line 131
    invoke-super {p0, v2}, Landroid/app/Application;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    .line 132
    .line 133
    .line 134
    invoke-static {}, Lkofua/DBu;->FWH()V

    .line 135
    .line 136
    sget p0, Lkofua/Vrub;->eZX:I

    .line 137
    .line 138
    .line 139
    invoke-static {}, Lapp/revanced/bilibili/utils/Utils;->getContext()Landroid/content/Context;

    .line 140
    move-result-object p0

    .line 141
    .line 142
    new-instance v2, Lkofua/Vrub;

    .line 143
    const/4 v3, 0x2

    .line 144
    .line 145
    .line 146
    invoke-direct {v2, v3}, Lkofua/Vrub;-><init>(I)V

    .line 147
    .line 148
    new-instance v6, Landroid/content/IntentFilter;

    .line 149
    .line 150
    const-string v7, "com.bilibili.passport.ACTION_MSG"

    .line 151
    .line 152
    .line 153
    invoke-direct {v6, v7}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 154
    .line 155
    .line 156
    invoke-static {p0, v2, v6}, Lkofua/QjK;->pnd(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    .line 157
    .line 158
    .line 159
    invoke-static {}, Lkofua/cHo;->kycb()V

    .line 160
    .line 161
    .line 162
    invoke-static {}, Lapp/revanced/bilibili/utils/Utils;->AFdb()Z

    .line 163
    move-result p0

    .line 164
    .line 165
    if-eqz p0, :cond_1a1

    .line 166
    .line 167
    const-string p0, "bilix_account_info"

    .line 168
    .line 169
    .line 170
    invoke-static {p0, v5}, Lapp/revanced/bilibili/utils/Utils;->blkvPrefsByName(Ljava/lang/String;Z)Landroid/content/SharedPreferences;

    .line 171
    move-result-object p0

    .line 172
    .line 173
    const-string v2, "migrated"

    .line 174
    .line 175
    .line 176
    invoke-interface {p0, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 177
    move-result v2

    .line 178
    .line 179
    if-eqz v2, :cond_109

    .line 180
    .line 181
    .line 182
    invoke-static {}, Lapp/revanced/bilibili/utils/Utils;->getContext()Landroid/content/Context;

    .line 183
    move-result-object v2

    .line 184
    .line 185
    const-string v5, "bili.passport.auth"

    .line 186
    .line 187
    .line 188
    invoke-virtual {v2, v5, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 189
    move-result-object v2

    .line 190
    .line 191
    .line 192
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 193
    move-result-object v2

    .line 194
    .line 195
    .line 196
    invoke-interface {p0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    .line 197
    move-result-object v5

    .line 198
    .line 199
    .line 200
    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 201
    move-result-object v5

    .line 202
    .line 203
    .line 204
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 205
    move-result-object v5

    .line 206
    .line 207
    .line 208
    :cond_cd
    :goto_cd
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 209
    move-result v6

    .line 210
    .line 211
    if-eqz v6, :cond_fc

    .line 212
    .line 213
    .line 214
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 215
    move-result-object v6

    .line 216
    .line 217
    check-cast v6, Ljava/util/Map$Entry;

    .line 218
    .line 219
    .line 220
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 221
    move-result-object v7

    .line 222
    .line 223
    check-cast v7, Ljava/lang/String;

    .line 224
    .line 225
    .line 226
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 227
    move-result-object v6

    .line 228
    .line 229
    instance-of v8, v6, Ljava/lang/String;

    .line 230
    .line 231
    if-eqz v8, :cond_cd

    .line 232
    .line 233
    check-cast v6, Ljava/lang/String;

    .line 234
    .line 235
    .line 236
    invoke-static {v6, v4}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 237
    move-result-object v6

    .line 238
    .line 239
    .line 240
    invoke-static {v6}, Lkofua/QjK;->jAJ([B)[B

    .line 241
    move-result-object v6

    .line 242
    .line 243
    sget-object v8, Lkofua/HLv;->BN:Ljava/nio/charset/Charset;

    .line 244
    .line 245
    new-instance v9, Ljava/lang/String;

    .line 246
    .line 247
    .line 248
    invoke-direct {v9, v6, v8}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 249
    .line 250
    .line 251
    invoke-interface {v2, v7, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 252
    goto :goto_cd

    .line 253
    .line 254
    .line 255
    :cond_fc
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 256
    .line 257
    .line 258
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 259
    move-result-object p0

    .line 260
    .line 261
    .line 262
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    .line 263
    .line 264
    .line 265
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 266
    .line 267
    :cond_109
    sget-object p0, Lkofua/jnjb;->BN:Lkofua/dnab;

    .line 268
    .line 269
    .line 270
    invoke-virtual {p0}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 271
    move-result-object p0

    .line 272
    .line 273
    check-cast p0, Ljava/lang/Boolean;

    .line 274
    .line 275
    .line 276
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 277
    move-result p0

    .line 278
    .line 279
    if-nez p0, :cond_118

    .line 280
    goto :goto_13c

    .line 281
    .line 282
    .line 283
    :cond_118
    :try_start_118
    invoke-static {}, Lkofua/QjK;->Nygb()Ljava/io/File;

    .line 284
    move-result-object p0

    .line 285
    .line 286
    sget-object v2, Lkofua/QjK;->kycb:Lkofua/Hcq;

    .line 287
    .line 288
    .line 289
    invoke-virtual {v2}, Lkofua/Hcq;->getValue()Ljava/lang/Object;

    .line 290
    move-result-object v2

    .line 291
    .line 292
    check-cast v2, Ljava/io/File;

    .line 293
    .line 294
    .line 295
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    .line 296
    move-result v4

    .line 297
    .line 298
    if-eqz v4, :cond_136

    .line 299
    .line 300
    .line 301
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    .line 302
    move-result v4

    .line 303
    .line 304
    if-eqz v4, :cond_133

    .line 305
    .line 306
    .line 307
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 308
    .line 309
    .line 310
    :cond_133
    invoke-virtual {p0, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 311
    .line 312
    .line 313
    :cond_136
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 314
    .line 315
    .line 316
    invoke-virtual {p0}, Ljava/io/File;->createNewFile()Z
    :try_end_13c
    .catchall {:try_start_118 .. :try_end_13c} :catchall_13c

    .line 317
    .line 318
    .line 319
    :catchall_13c
    :goto_13c
    invoke-static {}, Lkofua/QjK;->BN()V

    .line 320
    .line 321
    sget-object p0, Lkofua/jsd;->BN:Ljava/io/File;

    .line 322
    .line 323
    new-instance p0, Lkofua/YFdb;

    .line 324
    .line 325
    const/16 v2, 0xb

    .line 326
    .line 327
    .line 328
    invoke-direct {p0, v2}, Lkofua/YFdb;-><init>(I)V

    .line 329
    .line 330
    const-wide/16 v4, 0x0

    .line 331
    .line 332
    .line 333
    invoke-static {v4, v5, p0}, Lapp/revanced/bilibili/utils/Utils;->BN(JLjava/lang/Runnable;)V

    .line 334
    .line 335
    sget-object p0, Lkofua/IZQ;->uckb:Lkofua/Hcq;

    .line 336
    .line 337
    .line 338
    invoke-static {}, Lkofua/VLC;->kycb()Lkofua/IZQ;

    .line 339
    move-result-object p0

    .line 340
    .line 341
    new-instance v2, Lkofua/RLv;

    .line 342
    const/4 v4, 0x5

    .line 343
    .line 344
    .line 345
    invoke-direct {v2, v4}, Lkofua/RLv;-><init>(I)V

    .line 346
    .line 347
    .line 348
    invoke-virtual {p0, v2}, Lkofua/IZQ;->BN(Lkofua/MgP;)V

    .line 349
    .line 350
    .line 351
    invoke-static {}, Lapp/revanced/bilibili/utils/Utils;->getContext()Landroid/content/Context;

    .line 352
    move-result-object p0

    .line 353
    .line 354
    new-instance v2, Lkofua/Vrub;

    .line 355
    const/4 v4, 0x3

    .line 356
    .line 357
    .line 358
    invoke-direct {v2, v4}, Lkofua/Vrub;-><init>(I)V

    .line 359
    .line 360
    new-instance v5, Landroid/content/IntentFilter;

    .line 361
    .line 362
    .line 363
    invoke-static {}, Lapp/revanced/bilibili/utils/Utils;->getContext()Landroid/content/Context;

    .line 364
    move-result-object v6

    .line 365
    .line 366
    .line 367
    invoke-virtual {v6}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 368
    move-result-object v6

    .line 369
    .line 370
    new-instance v7, Ljava/lang/StringBuilder;

    .line 371
    .line 372
    .line 373
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 374
    .line 375
    .line 376
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 377
    .line 378
    const-string v6, ".garb.GARB_CHANGE"

    .line 379
    .line 380
    .line 381
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 382
    .line 383
    .line 384
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 385
    move-result-object v6

    .line 386
    .line 387
    .line 388
    invoke-direct {v5, v6}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 389
    .line 390
    const/16 v6, -0x64

    .line 391
    .line 392
    .line 393
    invoke-virtual {v5, v6}, Landroid/content/IntentFilter;->setPriority(I)V

    .line 394
    .line 395
    .line 396
    invoke-static {p0, v2, v5}, Lkofua/QjK;->pnd(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    .line 397
    .line 398
    new-instance p0, Lkofua/YFdb;

    .line 399
    .line 400
    .line 401
    invoke-direct {p0, v3}, Lkofua/YFdb;-><init>(I)V

    .line 402
    .line 403
    const-wide/16 v2, 0x1f4

    .line 404
    .line 405
    .line 406
    invoke-static {v2, v3, p0}, Lapp/revanced/bilibili/utils/Utils;->BN(JLjava/lang/Runnable;)V

    .line 407
    .line 408
    new-instance p0, Lkofua/YFdb;

    .line 409
    .line 410
    .line 411
    invoke-direct {p0, v4}, Lkofua/YFdb;-><init>(I)V

    .line 412
    .line 413
    const-wide/16 v2, 0x7d0

    .line 414
    .line 415
    .line 416
    invoke-static {v2, v3, p0}, Lapp/revanced/bilibili/utils/Utils;->BN(JLjava/lang/Runnable;)V

    invoke-static {}, Lapp/revanced/bilibili/ext/AutoChargeManager;->scheduleOnAppStart()V

    .line 417
    goto :goto_1b0

    .line 418
    .line 419
    .line 420
    :cond_1a1
    invoke-static {}, Lapp/revanced/bilibili/utils/Utils;->eZX()Ljava/lang/String;

    .line 421
    move-result-object p0

    .line 422
    .line 423
    const-string v2, ":web"

    .line 424
    .line 425
    .line 426
    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 427
    move-result p0

    .line 428
    .line 429
    if-eqz p0, :cond_1b0

    .line 430
    .line 431
    .line 432
    invoke-static {}, Lkofua/QjK;->BN()V

    .line 433
    .line 434
    .line 435
    :cond_1b0
    :goto_1b0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 436
    move-result-wide v2

    .line 437
    .line 438
    sget-object p0, Lkofua/jnjb;->BN:Lkofua/dnab;

    .line 439
    .line 440
    .line 441
    invoke-virtual {p0}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 442
    move-result-object p0

    .line 443
    .line 444
    check-cast p0, Ljava/lang/Boolean;

    .line 445
    .line 446
    .line 447
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 448
    move-result p0

    .line 449
    .line 450
    if-eqz p0, :cond_1e5

    .line 451
    .line 452
    .line 453
    invoke-static {}, Lapp/revanced/bilibili/utils/Utils;->eZX()Ljava/lang/String;

    .line 454
    move-result-object p0

    .line 455
    sub-long/2addr v2, v0

    .line 456
    .line 457
    new-instance v0, Ljava/lang/StringBuilder;

    .line 458
    .line 459
    const-string v1, "Initializing BiliRoamingX on process "

    .line 460
    .line 461
    .line 462
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 463
    .line 464
    .line 465
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 466
    .line 467
    const-string p0, " cost "

    .line 468
    .line 469
    .line 470
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 471
    .line 472
    .line 473
    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 474
    .line 475
    const-string p0, " ms"

    .line 476
    .line 477
    .line 478
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 479
    .line 480
    .line 481
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 482
    move-result-object p0

    .line 483
    .line 484
    .line 485
    invoke-static {p0}, Lkofua/KqH;->trK(Ljava/lang/String;)V

    .line 486
    :cond_1e5
    return-void
.end method
