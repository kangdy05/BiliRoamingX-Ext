.class public final Lkofua/Aob;
.super Lkofua/abC;
.source ""


# static fields
.field public static final eZX:Lkofua/Aob;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Lkofua/Aob;

    .line 2
    .line 3
    invoke-direct {v0}, Lkofua/abC;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lkofua/Aob;->eZX:Lkofua/Aob;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final BN()Lkofua/Jcmb;
    .registers 3

    .line 1
    new-instance p0, Lkofua/Jcmb;

    .line 2
    .line 3
    const-class v0, Lcom/bapis/bilibili/app/playurl/v1/PlayViewReq;

    .line 4
    .line 5
    const-class v1, Lcom/bapis/bilibili/app/playurl/v1/PlayViewReply;

    .line 6
    .line 7
    invoke-direct {p0, v0, v1}, Lkofua/Jcmb;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public final FWH(Lcom/google/protobuf/GeneratedMessageLite;)Z
    .registers 2

    .line 1
    instance-of p0, p1, Lcom/bapis/bilibili/app/playurl/v1/PlayViewReq;

    .line 2
    .line 3
    return p0
.end method

.method public final kycb(Lcom/google/protobuf/GeneratedMessageLite;)Ljava/lang/Object;
    .registers 3

    .line 1
    check-cast p1, Lcom/bapis/bilibili/app/playurl/v1/PlayViewReq;

    .line 2
    .line 3
    invoke-static {}, Lkofua/HXsb;->vuD()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    invoke-static {}, Lkofua/HXsb;->BN()I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-nez p0, :cond_e

    .line 12
    .line 13
    if-eqz v0, :cond_18

    .line 14
    .line 15
    :cond_e
    const p0, 0x14fd4

    .line 16
    .line 17
    .line 18
    invoke-virtual {p1, p0}, Lcom/bapis/bilibili/app/playurl/v1/PlayViewReq;->setFnval(I)V

    .line 19
    .line 20
    .line 21
    const/4 p0, 0x1

    .line 22
    invoke-virtual {p1, p0}, Lcom/bapis/bilibili/app/playurl/v1/PlayViewReq;->setFourk(Z)V

    .line 23
    .line 24
    .line 25
    :cond_18
    const/4 p0, 0x0

    .line 26
    return-object p0
.end method

.method public final vuD(Ljava/lang/String;Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/GeneratedMessageLite;Lcom/bilibili/lib/moss/api/MossException;)Lcom/google/protobuf/GeneratedMessageLite;
    .registers 8

    .line 1
    check-cast p2, Lcom/bapis/bilibili/app/playurl/v1/PlayViewReq;

    .line 2
    .line 3
    check-cast p3, Lcom/bapis/bilibili/app/playurl/v1/PlayViewReply;

    .line 4
    .line 5
    if-eqz p3, :cond_101

    .line 6
    .line 7
    invoke-virtual {p2}, Lcom/bapis/bilibili/app/playurl/v1/PlayViewReq;->getDownload()I

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    if-nez p0, :cond_15

    .line 12
    .line 13
    new-instance p0, Lkofua/jnl;

    .line 14
    .line 15
    const/4 p1, 0x6

    .line 16
    invoke-direct {p0, p1, p2}, Lkofua/jnl;-><init>(ILjava/lang/Object;)V

    .line 17
    .line 18
    .line 19
    invoke-static {p0}, Lkofua/dHH;->vuD(Lkofua/VAx;)V

    .line 20
    .line 21
    .line 22
    :cond_15
    sget-object p0, Lkofua/jnjb;->strb:Lkofua/dnab;

    .line 23
    .line 24
    invoke-virtual {p0}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    check-cast p0, Ljava/lang/Boolean;

    .line 29
    .line 30
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 31
    .line 32
    .line 33
    move-result p0

    .line 34
    const/4 p1, 0x0

    .line 35
    if-eqz p0, :cond_49

    .line 36
    .line 37
    invoke-virtual {p3}, Lcom/bapis/bilibili/app/playurl/v1/PlayViewReply;->getPlayConf()Lcom/bapis/bilibili/app/playurl/v1/PlayAbilityConf;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    invoke-virtual {p0}, Lcom/bapis/bilibili/app/playurl/v1/PlayAbilityConf;->hasLossLessConf()Z

    .line 42
    .line 43
    .line 44
    move-result v0

    .line 45
    if-eqz v0, :cond_2f

    .line 46
    .line 47
    goto :goto_30

    .line 48
    :cond_2f
    move-object p0, p1

    .line 49
    :goto_30
    if-eqz p0, :cond_49

    .line 50
    .line 51
    invoke-virtual {p0}, Lcom/bapis/bilibili/app/playurl/v1/PlayAbilityConf;->getLossLessConf()Lcom/bapis/bilibili/app/playurl/v1/CloudConf;

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    invoke-virtual {p0}, Lcom/bapis/bilibili/app/playurl/v1/CloudConf;->getConfValue()Lcom/bapis/bilibili/app/playurl/v1/ConfValue;

    .line 56
    .line 57
    .line 58
    move-result-object p0

    .line 59
    sget-object v0, Lkofua/jnjb;->yHH:Lkofua/dnab;

    .line 60
    .line 61
    invoke-virtual {v0}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    move-result-object v0

    .line 65
    check-cast v0, Ljava/lang/Boolean;

    .line 66
    .line 67
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 68
    .line 69
    .line 70
    move-result v0

    .line 71
    invoke-virtual {p0, v0}, Lcom/bapis/bilibili/app/playurl/v1/ConfValue;->setSwitchVal(Z)V

    .line 72
    .line 73
    .line 74
    :cond_49
    sget-object p0, Lkofua/jnjb;->DDtb:Lkofua/dnab;

    .line 75
    .line 76
    invoke-virtual {p0}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object p0

    .line 80
    check-cast p0, Ljava/lang/Boolean;

    .line 81
    .line 82
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 83
    .line 84
    .line 85
    move-result p0

    .line 86
    if-eqz p0, :cond_ae

    .line 87
    .line 88
    invoke-virtual {p3}, Lcom/bapis/bilibili/app/playurl/v1/PlayViewReply;->getPlayArc()Lcom/bapis/bilibili/app/playurl/v1/PlayArcConf;

    .line 89
    .line 90
    .line 91
    move-result-object p0

    .line 92
    invoke-virtual {p0}, Lcom/bapis/bilibili/app/playurl/v1/PlayArcConf;->getBackgroundPlayConf()Lcom/bapis/bilibili/app/playurl/v1/ArcConf;

    .line 93
    .line 94
    .line 95
    move-result-object p0

    .line 96
    invoke-virtual {p0}, Lcom/bapis/bilibili/app/playurl/v1/ArcConf;->getDisabled()Z

    .line 97
    .line 98
    .line 99
    move-result p0

    .line 100
    if-eqz p0, :cond_89

    .line 101
    .line 102
    invoke-virtual {p3}, Lcom/bapis/bilibili/app/playurl/v1/PlayViewReply;->getPlayConf()Lcom/bapis/bilibili/app/playurl/v1/PlayAbilityConf;

    .line 103
    .line 104
    .line 105
    move-result-object p0

    .line 106
    invoke-virtual {p0}, Lcom/bapis/bilibili/app/playurl/v1/PlayAbilityConf;->hasBackgroundPlayConf()Z

    .line 107
    .line 108
    .line 109
    move-result v0

    .line 110
    if-eqz v0, :cond_70

    .line 111
    .line 112
    move-object p1, p0

    .line 113
    :cond_70
    if-eqz p1, :cond_89

    .line 114
    .line 115
    invoke-virtual {p1}, Lcom/bapis/bilibili/app/playurl/v1/PlayAbilityConf;->getBackgroundPlayConf()Lcom/bapis/bilibili/app/playurl/v1/CloudConf;

    .line 116
    .line 117
    .line 118
    move-result-object p0

    .line 119
    invoke-virtual {p0}, Lcom/bapis/bilibili/app/playurl/v1/CloudConf;->getConfValue()Lcom/bapis/bilibili/app/playurl/v1/ConfValue;

    .line 120
    .line 121
    .line 122
    move-result-object p0

    .line 123
    sget-object p1, Lkofua/jnjb;->Icfb:Lkofua/dnab;

    .line 124
    .line 125
    invoke-virtual {p1}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 126
    .line 127
    .line 128
    move-result-object p1

    .line 129
    check-cast p1, Ljava/lang/Boolean;

    .line 130
    .line 131
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 132
    .line 133
    .line 134
    move-result p1

    .line 135
    invoke-virtual {p0, p1}, Lcom/bapis/bilibili/app/playurl/v1/ConfValue;->setSwitchVal(Z)V

    .line 136
    .line 137
    .line 138
    :cond_89
    invoke-virtual {p3}, Lcom/bapis/bilibili/app/playurl/v1/PlayViewReply;->getPlayArc()Lcom/bapis/bilibili/app/playurl/v1/PlayArcConf;

    .line 139
    .line 140
    .line 141
    move-result-object p0

    .line 142
    invoke-virtual {p0}, Lcom/bapis/bilibili/app/playurl/v1/PlayArcConf;->getCastConf()Lcom/bapis/bilibili/app/playurl/v1/ArcConf;

    .line 143
    .line 144
    .line 145
    move-result-object p1

    .line 146
    invoke-virtual {p0}, Lcom/bapis/bilibili/app/playurl/v1/PlayArcConf;->getBackgroundPlayConf()Lcom/bapis/bilibili/app/playurl/v1/ArcConf;

    .line 147
    .line 148
    .line 149
    move-result-object v0

    .line 150
    invoke-virtual {p0}, Lcom/bapis/bilibili/app/playurl/v1/PlayArcConf;->getSmallWindowConf()Lcom/bapis/bilibili/app/playurl/v1/ArcConf;

    .line 151
    .line 152
    .line 153
    move-result-object p0

    .line 154
    filled-new-array {p1, v0, p0}, [Lcom/bapis/bilibili/app/playurl/v1/ArcConf;

    .line 155
    .line 156
    .line 157
    move-result-object p0

    .line 158
    const/4 p1, 0x0

    .line 159
    move v0, p1

    .line 160
    :goto_9f
    const/4 v1, 0x3

    .line 161
    if-ge v0, v1, :cond_ae

    .line 162
    .line 163
    aget-object v1, p0, v0

    .line 164
    .line 165
    const/4 v2, 0x1

    .line 166
    invoke-virtual {v1, v2}, Lcom/bapis/bilibili/app/playurl/v1/ArcConf;->setIsSupport(Z)V

    .line 167
    .line 168
    .line 169
    invoke-virtual {v1, p1}, Lcom/bapis/bilibili/app/playurl/v1/ArcConf;->setDisabled(Z)V

    .line 170
    .line 171
    .line 172
    add-int/lit8 v0, v0, 0x1

    .line 173
    .line 174
    goto :goto_9f

    .line 175
    :cond_ae
    invoke-virtual {p2}, Lcom/bapis/bilibili/app/playurl/v1/PlayViewReq;->getDownload()I

    move-result p0

    invoke-static {p3, p0}, Lapp/revanced/bilibili/ext/MultiThreadStreamHook;->onPlayViewUgc(Lcom/bapis/bilibili/app/playurl/v1/PlayViewReply;I)V

    .line 176
    .line 177
    .line 178
    sget-object p0, Lkofua/jnjb;->aDu:Lkofua/dnab;

    .line 179
    .line 180
    invoke-virtual {p0}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 181
    .line 182
    .line 183
    move-result-object p0

    .line 184
    check-cast p0, Ljava/lang/Boolean;

    .line 185
    .line 186
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 187
    .line 188
    .line 189
    move-result p0

    .line 190
    if-eqz p0, :cond_101

    .line 191
    .line 192
    invoke-virtual {p3}, Lcom/bapis/bilibili/app/playurl/v1/PlayViewReply;->getVideoInfo()Lcom/bapis/bilibili/app/playurl/v1/VideoInfo;

    .line 193
    .line 194
    .line 195
    move-result-object p0

    .line 196
    invoke-virtual {p0}, Lcom/bapis/bilibili/app/playurl/v1/VideoInfo;->hasLossLessItem()Z

    .line 197
    .line 198
    .line 199
    move-result p0

    .line 200
    if-eqz p0, :cond_de

    .line 201
    .line 202
    invoke-virtual {p3}, Lcom/bapis/bilibili/app/playurl/v1/PlayViewReply;->getVideoInfo()Lcom/bapis/bilibili/app/playurl/v1/VideoInfo;

    .line 203
    .line 204
    .line 205
    move-result-object p0

    .line 206
    invoke-virtual {p0}, Lcom/bapis/bilibili/app/playurl/v1/VideoInfo;->getLossLessItem()Lcom/bapis/bilibili/app/playurl/v1/LossLessItem;

    .line 207
    .line 208
    .line 209
    move-result-object p0

    .line 210
    invoke-virtual {p0}, Lcom/bapis/bilibili/app/playurl/v1/LossLessItem;->hasAudio()Z

    .line 211
    .line 212
    .line 213
    move-result p0

    .line 214
    if-nez p0, :cond_de

    .line 215
    .line 216
    invoke-virtual {p3}, Lcom/bapis/bilibili/app/playurl/v1/PlayViewReply;->getVideoInfo()Lcom/bapis/bilibili/app/playurl/v1/VideoInfo;

    .line 217
    .line 218
    .line 219
    move-result-object p0

    .line 220
    invoke-virtual {p0}, Lcom/bapis/bilibili/app/playurl/v1/VideoInfo;->clearLossLessItem()V

    .line 221
    .line 222
    .line 223
    :cond_de
    invoke-virtual {p3}, Lcom/bapis/bilibili/app/playurl/v1/PlayViewReply;->getVideoInfo()Lcom/bapis/bilibili/app/playurl/v1/VideoInfo;

    .line 224
    .line 225
    .line 226
    move-result-object p0

    .line 227
    invoke-virtual {p0}, Lcom/bapis/bilibili/app/playurl/v1/VideoInfo;->hasDolby()Z

    .line 228
    .line 229
    .line 230
    move-result p0

    .line 231
    if-eqz p0, :cond_101

    .line 232
    .line 233
    invoke-virtual {p3}, Lcom/bapis/bilibili/app/playurl/v1/PlayViewReply;->getVideoInfo()Lcom/bapis/bilibili/app/playurl/v1/VideoInfo;

    .line 234
    .line 235
    .line 236
    move-result-object p0

    .line 237
    invoke-virtual {p0}, Lcom/bapis/bilibili/app/playurl/v1/VideoInfo;->getDolby()Lcom/bapis/bilibili/app/playurl/v1/DolbyItem;

    .line 238
    .line 239
    .line 240
    move-result-object p0

    .line 241
    invoke-virtual {p0}, Lcom/bapis/bilibili/app/playurl/v1/DolbyItem;->getAudioList()Ljava/util/List;

    .line 242
    .line 243
    .line 244
    move-result-object p0

    .line 245
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    .line 246
    .line 247
    .line 248
    move-result p0

    .line 249
    if-eqz p0, :cond_101

    .line 250
    .line 251
    invoke-virtual {p3}, Lcom/bapis/bilibili/app/playurl/v1/PlayViewReply;->getVideoInfo()Lcom/bapis/bilibili/app/playurl/v1/VideoInfo;

    .line 252
    .line 253
    .line 254
    move-result-object p0

    .line 255
    invoke-virtual {p0}, Lcom/bapis/bilibili/app/playurl/v1/VideoInfo;->clearDolby()V

    .line 256
    .line 257
    .line 258
    :cond_101
    if-nez p4, :cond_104

    .line 259
    .line 260
    return-object p3

    .line 261
    :cond_104
    throw p4
.end method
