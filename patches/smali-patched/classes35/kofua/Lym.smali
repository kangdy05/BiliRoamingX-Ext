.class public final Lkofua/Lym;
.super Lkofua/abC;
.source ""


# static fields
.field public static final eZX:Lkofua/Lym;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Lkofua/Lym;

    .line 2
    .line 3
    invoke-direct {v0}, Lkofua/abC;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lkofua/Lym;->eZX:Lkofua/Lym;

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
    const-class v0, Lcom/bapis/bilibili/subtitle/SubtitleViewReq;

    .line 4
    .line 5
    const-class v1, Lcom/bapis/bilibili/subtitle/SubtitleViewReply;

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
    instance-of p0, p1, Lcom/bapis/bilibili/subtitle/SubtitleViewReq;

    .line 2
    .line 3
    return p0
.end method

.method public final vuD(Ljava/lang/String;Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/GeneratedMessageLite;Lcom/bilibili/lib/moss/api/MossException;)Lcom/google/protobuf/GeneratedMessageLite;
    .registers 15

    .line 1
    check-cast p2, Lcom/bapis/bilibili/subtitle/SubtitleViewReq;

    .line 2
    .line 3
    check-cast p3, Lcom/bapis/bilibili/subtitle/SubtitleViewReply;

    .line 4
    .line 5
    if-nez p4, :cond_301

    .line 6
    .line 7
    const/4 p0, 0x0

    .line 8
    if-nez p3, :cond_a

    .line 9
    .line 10
    return-object p0

    .line 11
    :cond_a
    invoke-virtual {p2}, Lcom/bapis/bilibili/subtitle/SubtitleViewReq;->getOid()J

    move-result-wide v0

    invoke-static {v0, v1, p3}, Lapp/revanced/bilibili/ext/AiSponsorBlockHook;->onSubtitleViewReply(JLcom/bapis/bilibili/subtitle/SubtitleViewReply;)V

    sget-object p1, Lkofua/Ttq;->eZX:Lkofua/Jcmb;

    .line 12
    .line 13
    iget-object p4, p1, Lkofua/Jcmb;->BN:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast p4, Ljava/lang/Number;

    .line 16
    .line 17
    invoke-virtual {p4}, Ljava/lang/Number;->longValue()J

    .line 18
    .line 19
    .line 20
    move-result-wide v0

    .line 21
    iget-object p1, p1, Lkofua/Jcmb;->jAJ:Ljava/lang/Object;

    .line 22
    .line 23
    check-cast p1, Ljava/util/List;

    .line 24
    .line 25
    invoke-virtual {p2}, Lcom/bapis/bilibili/subtitle/SubtitleViewReq;->getOid()J

    .line 26
    .line 27
    .line 28
    move-result-wide v2

    .line 29
    cmp-long p4, v0, v2

    .line 30
    .line 31
    if-nez p4, :cond_da

    .line 32
    .line 33
    invoke-virtual {p3}, Lcom/bapis/bilibili/subtitle/SubtitleViewReply;->getSubtitle()Lcom/bapis/bilibili/subtitle/VideoSubtitle;

    .line 34
    .line 35
    .line 36
    move-result-object p4

    .line 37
    invoke-virtual {p4}, Lcom/bapis/bilibili/subtitle/VideoSubtitle;->getSubtitlesCount()I

    .line 38
    .line 39
    .line 40
    move-result p4

    .line 41
    if-lez p4, :cond_da

    .line 42
    .line 43
    invoke-static {p1}, Lkofua/paE;->CVm(Ljava/util/Collection;)Lkofua/xHQ;

    .line 44
    .line 45
    .line 46
    move-result-object p1

    .line 47
    new-instance p4, Ljava/util/ArrayList;

    .line 48
    .line 49
    invoke-direct {p4}, Ljava/util/ArrayList;-><init>()V

    .line 50
    .line 51
    .line 52
    invoke-virtual {p1}, Lkofua/zufb;->iterator()Ljava/util/Iterator;

    .line 53
    .line 54
    .line 55
    move-result-object p1

    .line 56
    :cond_37
    :goto_37
    move-object v2, p1

    .line 57
    check-cast v2, Lkofua/dqn;

    .line 58
    .line 59
    iget-boolean v3, v2, Lkofua/dqn;->eZX:Z

    .line 60
    .line 61
    if-eqz v3, :cond_dc

    .line 62
    .line 63
    invoke-virtual {v2}, Lkofua/dqn;->nextInt()I

    .line 64
    .line 65
    .line 66
    move-result v2

    .line 67
    invoke-virtual {p3}, Lcom/bapis/bilibili/subtitle/SubtitleViewReply;->getSubtitle()Lcom/bapis/bilibili/subtitle/VideoSubtitle;

    .line 68
    .line 69
    .line 70
    move-result-object v3

    .line 71
    sget-object v4, Lkofua/Lym;->eZX:Lkofua/Lym;

    .line 72
    .line 73
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 74
    .line 75
    .line 76
    add-int/lit8 v4, v2, 0x1

    .line 77
    .line 78
    const-string v5, "import"

    .line 79
    .line 80
    invoke-static {v4, v5}, Lkofua/KqH;->eZX(ILjava/lang/String;)Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    move-result-object v5

    .line 84
    invoke-virtual {v3}, Lcom/bapis/bilibili/subtitle/VideoSubtitle;->getSubtitlesList()Ljava/util/List;

    .line 85
    .line 86
    .line 87
    move-result-object v3

    .line 88
    if-eqz v3, :cond_60

    .line 89
    .line 90
    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    .line 91
    .line 92
    .line 93
    move-result v6

    .line 94
    if-eqz v6, :cond_60

    .line 95
    .line 96
    goto :goto_7c

    .line 97
    :cond_60
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 98
    .line 99
    .line 100
    move-result-object v3

    .line 101
    :cond_64
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 102
    .line 103
    .line 104
    move-result v6

    .line 105
    if-eqz v6, :cond_7c

    .line 106
    .line 107
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 108
    .line 109
    .line 110
    move-result-object v6

    .line 111
    check-cast v6, Lcom/bapis/bilibili/subtitle/SubtitleItem;

    .line 112
    .line 113
    invoke-virtual {v6}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->getLan()Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object v6

    .line 117
    invoke-static {v6, v5}, Lkofua/dfA;->kycb(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 118
    .line 119
    .line 120
    move-result v6

    .line 121
    if-eqz v6, :cond_64

    .line 122
    .line 123
    move-object v3, p0

    .line 124
    goto :goto_d3

    .line 125
    :cond_7c
    :goto_7c
    new-instance v3, Lcom/bapis/bilibili/subtitle/SubtitleItem;

    .line 126
    .line 127
    invoke-direct {v3}, Lcom/bapis/bilibili/subtitle/SubtitleItem;-><init>()V

    .line 128
    .line 129
    .line 130
    const-wide/32 v6, 0x1bf52

    .line 131
    .line 132
    .line 133
    int-to-long v8, v2

    .line 134
    add-long/2addr v8, v6

    .line 135
    invoke-virtual {v3, v8, v9}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->setId(J)V

    .line 136
    .line 137
    .line 138
    invoke-virtual {v3}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->getId()J

    .line 139
    .line 140
    .line 141
    move-result-wide v6

    .line 142
    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 143
    .line 144
    .line 145
    move-result-object v6

    .line 146
    invoke-virtual {v3, v6}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->setIdStr(Ljava/lang/String;)V

    .line 147
    .line 148
    .line 149
    invoke-virtual {v3, v5}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->setLan(Ljava/lang/String;)V

    .line 150
    .line 151
    .line 152
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 153
    .line 154
    .line 155
    move-result-object v4

    .line 156
    filled-new-array {v4}, [Ljava/lang/Object;

    .line 157
    .line 158
    .line 159
    move-result-object v4

    .line 160
    const/4 v5, 0x1

    .line 161
    invoke-static {v4, v5}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 162
    .line 163
    .line 164
    move-result-object v4

    .line 165
    const-string v5, "biliroaming_import_subtitle_doc"

    .line 166
    .line 167
    invoke-static {v5, v4}, Lapp/revanced/bilibili/utils/Utils;->FWH(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 168
    .line 169
    .line 170
    move-result-object v4

    .line 171
    invoke-virtual {v3, v4}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->setLanDoc(Ljava/lang/String;)V

    .line 172
    .line 173
    .line 174
    const-string v4, "biliroaming_import_subtitle_doc_brief"

    .line 175
    .line 176
    invoke-static {v4}, Lapp/revanced/bilibili/utils/Utils;->NNp(Ljava/lang/String;)Ljava/lang/String;

    .line 177
    .line 178
    .line 179
    move-result-object v4

    .line 180
    invoke-virtual {v3, v4}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->setLanDocBrief(Ljava/lang/String;)V

    .line 181
    .line 182
    .line 183
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 184
    .line 185
    .line 186
    move-result-wide v4

    .line 187
    new-instance v6, Ljava/lang/StringBuilder;

    .line 188
    .line 189
    const-string v7, "https://interface.bilibili.com/serverdate.js?zh_converter=import&import_index="

    .line 190
    .line 191
    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 192
    .line 193
    .line 194
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 195
    .line 196
    .line 197
    const-string v2, "&random="

    .line 198
    .line 199
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 200
    .line 201
    .line 202
    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 203
    .line 204
    .line 205
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 206
    .line 207
    .line 208
    move-result-object v2

    .line 209
    invoke-virtual {v3, v2}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->setSubtitleUrl(Ljava/lang/String;)V

    .line 210
    .line 211
    .line 212
    :goto_d3
    if-eqz v3, :cond_37

    .line 213
    .line 214
    invoke-virtual {p4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 215
    .line 216
    .line 217
    goto/16 :goto_37

    .line 218
    .line 219
    :cond_da
    sget-object p4, Lkofua/MwS;->BN:Lkofua/MwS;

    .line 220
    .line 221
    :cond_dc
    invoke-virtual {p2}, Lcom/bapis/bilibili/subtitle/SubtitleViewReq;->getOid()J

    .line 222
    .line 223
    .line 224
    move-result-wide v2

    .line 225
    cmp-long p1, v0, v2

    .line 226
    .line 227
    if-eqz p1, :cond_fa

    .line 228
    .line 229
    sget-object p1, Lkofua/Ttq;->jAJ:Lkofua/Ttq;

    .line 230
    .line 231
    invoke-virtual {p2}, Lcom/bapis/bilibili/subtitle/SubtitleViewReq;->getOid()J

    .line 232
    .line 233
    .line 234
    move-result-wide p1

    .line 235
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 236
    .line 237
    .line 238
    move-result-object p1

    .line 239
    new-instance p2, Ljava/util/ArrayList;

    .line 240
    .line 241
    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 242
    .line 243
    .line 244
    new-instance v0, Lkofua/Jcmb;

    .line 245
    .line 246
    invoke-direct {v0, p1, p2}, Lkofua/Jcmb;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 247
    .line 248
    .line 249
    sput-object v0, Lkofua/Ttq;->eZX:Lkofua/Jcmb;

    .line 250
    .line 251
    :cond_fa
    sget-object p1, Lkofua/jnjb;->uBvb:Lkofua/dnab;

    .line 252
    .line 253
    invoke-virtual {p1}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 254
    .line 255
    .line 256
    move-result-object p1

    .line 257
    check-cast p1, Ljava/lang/Boolean;

    .line 258
    .line 259
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 260
    .line 261
    .line 262
    move-result p1

    .line 263
    invoke-virtual {p3}, Lcom/bapis/bilibili/subtitle/SubtitleViewReply;->toByteArray()[B

    .line 264
    .line 265
    .line 266
    move-result-object p2

    .line 267
    invoke-static {p2}, Lcom/bapis/bilibili/subtitle/SubtitleViewReply;->parseFrom([B)Lcom/bapis/bilibili/subtitle/SubtitleViewReply;

    .line 268
    .line 269
    .line 270
    move-result-object p2

    .line 271
    invoke-virtual {p2}, Lcom/bapis/bilibili/subtitle/SubtitleViewReply;->hasSubtitle()Z

    .line 272
    .line 273
    .line 274
    move-result p3

    .line 275
    if-nez p3, :cond_11c

    .line 276
    .line 277
    new-instance p3, Lcom/bapis/bilibili/subtitle/VideoSubtitle;

    .line 278
    .line 279
    invoke-direct {p3}, Lcom/bapis/bilibili/subtitle/VideoSubtitle;-><init>()V

    .line 280
    .line 281
    .line 282
    invoke-virtual {p2, p3}, Lcom/bapis/bilibili/subtitle/SubtitleViewReply;->setSubtitle(Lcom/bapis/bilibili/subtitle/VideoSubtitle;)V

    .line 283
    .line 284
    .line 285
    :cond_11c
    invoke-virtual {p2}, Lcom/bapis/bilibili/subtitle/SubtitleViewReply;->getSubtitle()Lcom/bapis/bilibili/subtitle/VideoSubtitle;

    .line 286
    .line 287
    .line 288
    move-result-object p3

    .line 289
    invoke-virtual {p3}, Lcom/bapis/bilibili/subtitle/VideoSubtitle;->getSubtitlesList()Ljava/util/List;

    .line 290
    .line 291
    .line 292
    move-result-object p3

    .line 293
    new-instance v0, Ljava/util/ArrayList;

    .line 294
    .line 295
    invoke-direct {v0, p3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 296
    .line 297
    .line 298
    const/4 p3, 0x0

    .line 299
    if-eqz p1, :cond_255

    .line 300
    .line 301
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 302
    .line 303
    .line 304
    move-result p1

    .line 305
    const-string v1, "ai-zh"

    .line 306
    .line 307
    const-string v2, "zh-CN"

    .line 308
    .line 309
    if-eqz p1, :cond_137

    .line 310
    .line 311
    goto :goto_15e

    .line 312
    :cond_137
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 313
    .line 314
    .line 315
    move-result p1

    .line 316
    move v3, p3

    .line 317
    :cond_13c
    if-ge v3, p1, :cond_15e

    .line 318
    .line 319
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 320
    .line 321
    .line 322
    move-result-object v4

    .line 323
    add-int/lit8 v3, v3, 0x1

    .line 324
    .line 325
    check-cast v4, Lcom/bapis/bilibili/subtitle/SubtitleItem;

    .line 326
    .line 327
    invoke-virtual {v4}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->getLan()Ljava/lang/String;

    .line 328
    .line 329
    .line 330
    move-result-object v4

    .line 331
    const-string v5, "zh"

    .line 332
    .line 333
    const-string v6, "zh-Hans"

    .line 334
    .line 335
    filled-new-array {v5, v6, v2, v1}, [Ljava/lang/String;

    .line 336
    .line 337
    .line 338
    move-result-object v5

    .line 339
    invoke-static {v5}, Lkofua/MEsb;->jTu([Ljava/lang/Object;)Ljava/util/Set;

    .line 340
    .line 341
    .line 342
    move-result-object v5

    .line 343
    invoke-interface {v5, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 344
    .line 345
    .line 346
    move-result v4

    .line 347
    if-eqz v4, :cond_13c

    .line 348
    .line 349
    goto/16 :goto_255

    .line 350
    .line 351
    :cond_15e
    :goto_15e
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 352
    .line 353
    .line 354
    move-result p1

    .line 355
    move v3, p3

    .line 356
    :cond_163
    if-ge v3, p1, :cond_191

    .line 357
    .line 358
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 359
    .line 360
    .line 361
    move-result-object v4

    .line 362
    add-int/lit8 v3, v3, 0x1

    .line 363
    .line 364
    move-object v5, v4

    .line 365
    check-cast v5, Lcom/bapis/bilibili/subtitle/SubtitleItem;

    .line 366
    .line 367
    const-string v6, "zh-Hant"

    .line 368
    .line 369
    const-string v7, "zh-TW"

    .line 370
    .line 371
    filled-new-array {v6, v7}, [Ljava/lang/String;

    .line 372
    .line 373
    .line 374
    move-result-object v6

    .line 375
    invoke-static {v6}, Lkofua/MEsb;->jTu([Ljava/lang/Object;)Ljava/util/Set;

    .line 376
    .line 377
    .line 378
    move-result-object v6

    .line 379
    invoke-virtual {v5}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->getLan()Ljava/lang/String;

    .line 380
    .line 381
    .line 382
    move-result-object v7

    .line 383
    invoke-interface {v6, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 384
    .line 385
    .line 386
    move-result v6

    .line 387
    if-eqz v6, :cond_163

    .line 388
    .line 389
    invoke-virtual {v5}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->getLanDoc()Ljava/lang/String;

    .line 390
    .line 391
    .line 392
    move-result-object v5

    .line 393
    const-string v6, "\u6a5f\u7ffb"

    .line 394
    .line 395
    invoke-static {v5, v6, p3}, Lkofua/NFk;->SEA(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    .line 396
    .line 397
    .line 398
    move-result v5

    .line 399
    if-nez v5, :cond_163

    .line 400
    .line 401
    goto :goto_192

    .line 402
    :cond_191
    move-object v4, p0

    .line 403
    :goto_192
    check-cast v4, Lcom/bapis/bilibili/subtitle/SubtitleItem;

    .line 404
    .line 405
    const-string p1, "zh_converter"

    .line 406
    .line 407
    const-string v3, "\u7b80\u4e2d"

    .line 408
    .line 409
    if-eqz v4, :cond_1e0

    .line 410
    .line 411
    new-instance p0, Lcom/bapis/bilibili/subtitle/SubtitleItem;

    .line 412
    .line 413
    invoke-direct {p0}, Lcom/bapis/bilibili/subtitle/SubtitleItem;-><init>()V

    .line 414
    .line 415
    .line 416
    invoke-virtual {v4}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->getId()J

    .line 417
    .line 418
    .line 419
    move-result-wide v5

    .line 420
    const-wide/16 v7, 0x1

    .line 421
    .line 422
    add-long/2addr v5, v7

    .line 423
    invoke-virtual {p0, v5, v6}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->setId(J)V

    .line 424
    .line 425
    .line 426
    invoke-virtual {p0}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->getId()J

    .line 427
    .line 428
    .line 429
    move-result-wide v5

    .line 430
    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 431
    .line 432
    .line 433
    move-result-object v1

    .line 434
    invoke-virtual {p0, v1}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->setIdStr(Ljava/lang/String;)V

    .line 435
    .line 436
    .line 437
    invoke-virtual {p0, v2}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->setLan(Ljava/lang/String;)V

    .line 438
    .line 439
    .line 440
    const-string v1, "\u7b80\u4e2d\uff08\u6f2b\u6e38\u751f\u6210\uff09"

    .line 441
    .line 442
    invoke-virtual {p0, v1}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->setLanDoc(Ljava/lang/String;)V

    .line 443
    .line 444
    .line 445
    invoke-virtual {p0, v3}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->setLanDocBrief(Ljava/lang/String;)V

    .line 446
    .line 447
    .line 448
    invoke-virtual {v4}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->getSubtitleUrl()Ljava/lang/String;

    .line 449
    .line 450
    .line 451
    move-result-object v1

    .line 452
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 453
    .line 454
    .line 455
    move-result-object v1

    .line 456
    invoke-virtual {v1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    .line 457
    .line 458
    .line 459
    move-result-object v1

    .line 460
    const-string v2, "t2cn"

    .line 461
    .line 462
    invoke-virtual {v1, p1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 463
    .line 464
    .line 465
    move-result-object p1

    .line 466
    invoke-virtual {p1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    .line 467
    .line 468
    .line 469
    move-result-object p1

    .line 470
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    .line 471
    .line 472
    .line 473
    move-result-object p1

    .line 474
    invoke-virtual {p0, p1}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->setSubtitleUrl(Ljava/lang/String;)V

    .line 475
    .line 476
    .line 477
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 478
    .line 479
    .line 480
    goto :goto_255

    .line 481
    :cond_1e0
    invoke-static {v0}, Lapp/revanced/bilibili/ext/AiSubtitleHook;->selectForeignSubtitle(Ljava/util/List;)Lcom/bapis/bilibili/subtitle/SubtitleItem;

    move-result-object p0

    .line 511
    .line 512
    if-eqz p0, :cond_255

    .line 513
    .line 514
    new-instance v2, Lcom/bapis/bilibili/subtitle/SubtitleItem;

    .line 515
    .line 516
    invoke-direct {v2}, Lcom/bapis/bilibili/subtitle/SubtitleItem;-><init>()V

    .line 517
    .line 518
    .line 519
    invoke-virtual {p0}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->getId()J

    .line 520
    .line 521
    .line 522
    move-result-wide v4

    .line 523
    const-wide/16 v6, 0x8b9

    .line 524
    .line 525
    add-long/2addr v4, v6

    .line 526
    invoke-virtual {v2, v4, v5}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->setId(J)V

    .line 527
    .line 528
    .line 529
    invoke-virtual {v2}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->getId()J

    .line 530
    .line 531
    .line 532
    move-result-wide v4

    .line 533
    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 534
    .line 535
    .line 536
    move-result-object v4

    .line 537
    invoke-virtual {v2, v4}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->setIdStr(Ljava/lang/String;)V

    .line 538
    .line 539
    .line 540
    invoke-virtual {v2, v1}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->setLan(Ljava/lang/String;)V

    .line 541
    .line 542
    .line 543
    const-string v1, "\u7b80\u4e2d\uff08\u6f2b\u6e38\u7ffb\u8bd1\uff09"

    .line 544
    .line 545
    invoke-virtual {v2, v1}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->setLanDoc(Ljava/lang/String;)V

    .line 546
    .line 547
    .line 548
    invoke-virtual {v2, v3}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->setLanDocBrief(Ljava/lang/String;)V

    .line 549
    .line 550
    .line 551
    sget-object v1, Lcom/bapis/bilibili/subtitle/SubtitleAiStatus;->Assist:Lcom/bapis/bilibili/subtitle/SubtitleAiStatus;

    .line 552
    .line 553
    invoke-virtual {v2, v1}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->setAiStatus(Lcom/bapis/bilibili/subtitle/SubtitleAiStatus;)V

    .line 554
    .line 555
    .line 556
    sget-object v1, Lcom/bapis/bilibili/subtitle/SubtitleAiType;->Translate:Lcom/bapis/bilibili/subtitle/SubtitleAiType;

    .line 557
    .line 558
    invoke-virtual {v2, v1}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->setAiType(Lcom/bapis/bilibili/subtitle/SubtitleAiType;)V

    .line 559
    .line 560
    .line 561
    sget-object v1, Lcom/bapis/bilibili/subtitle/SubtitleType;->AI:Lcom/bapis/bilibili/subtitle/SubtitleType;

    .line 562
    .line 563
    invoke-virtual {v2, v1}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->setType(Lcom/bapis/bilibili/subtitle/SubtitleType;)V

    .line 564
    .line 565
    .line 566
    invoke-virtual {p0}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->getSubtitleUrl()Ljava/lang/String;

    .line 567
    .line 568
    .line 569
    move-result-object p0

    .line 570
    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 571
    .line 572
    .line 573
    move-result-object p0

    .line 574
    invoke-virtual {p0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    .line 575
    .line 576
    .line 577
    move-result-object p0

    .line 578
    const-string v1, "en2cn"

    .line 579
    .line 580
    invoke-virtual {p0, p1, v1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 581
    .line 582
    .line 583
    move-result-object p0

    .line 584
    invoke-virtual {p0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    .line 585
    .line 586
    .line 587
    move-result-object p0

    .line 588
    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    .line 589
    .line 590
    .line 591
    move-result-object p0

    .line 592
    invoke-virtual {v2, p0}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->setSubtitleUrl(Ljava/lang/String;)V

    .line 593
    .line 594
    .line 595
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 596
    .line 597
    .line 598
    :cond_255
    :goto_255
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 599
    .line 600
    .line 601
    move-result p0

    .line 602
    if-nez p0, :cond_29c

    .line 603
    .line 604
    invoke-interface {p4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 605
    .line 606
    .line 607
    move-result-object p0

    .line 608
    :goto_25f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 609
    .line 610
    .line 611
    move-result p1

    .line 612
    if-eqz p1, :cond_29c

    .line 613
    .line 614
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 615
    .line 616
    .line 617
    move-result-object p1

    .line 618
    check-cast p1, Lcom/bapis/bilibili/subtitle/SubtitleItem;

    .line 619
    .line 620
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 621
    .line 622
    .line 623
    move-result p4

    .line 624
    if-eqz p4, :cond_272

    .line 625
    .line 626
    goto :goto_290

    .line 627
    :cond_272
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 628
    .line 629
    .line 630
    move-result p4

    .line 631
    move v1, p3

    .line 632
    :cond_277
    if-ge v1, p4, :cond_290

    .line 633
    .line 634
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 635
    .line 636
    .line 637
    move-result-object v2

    .line 638
    add-int/lit8 v1, v1, 0x1

    .line 639
    .line 640
    check-cast v2, Lcom/bapis/bilibili/subtitle/SubtitleItem;

    .line 641
    .line 642
    invoke-virtual {v2}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->getLan()Ljava/lang/String;

    .line 643
    .line 644
    .line 645
    move-result-object v2

    .line 646
    invoke-virtual {p1}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->getLan()Ljava/lang/String;

    .line 647
    .line 648
    .line 649
    move-result-object v3

    .line 650
    invoke-static {v2, v3}, Lkofua/dfA;->kycb(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 651
    .line 652
    .line 653
    move-result v2

    .line 654
    if-eqz v2, :cond_277

    .line 655
    .line 656
    goto :goto_25f

    .line 657
    :cond_290
    :goto_290
    invoke-virtual {p1}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->toByteArray()[B

    .line 658
    .line 659
    .line 660
    move-result-object p1

    .line 661
    invoke-static {p1}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->parseFrom([B)Lcom/bapis/bilibili/subtitle/SubtitleItem;

    .line 662
    .line 663
    .line 664
    move-result-object p1

    .line 665
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 666
    .line 667
    .line 668
    goto :goto_25f

    .line 669
    :cond_29c
    invoke-virtual {p2}, Lcom/bapis/bilibili/subtitle/SubtitleViewReply;->getSubtitle()Lcom/bapis/bilibili/subtitle/VideoSubtitle;

    .line 670
    .line 671
    .line 672
    move-result-object p0

    .line 673
    invoke-virtual {p0}, Lcom/bapis/bilibili/subtitle/VideoSubtitle;->clearSubtitles()V

    .line 674
    .line 675
    .line 676
    invoke-virtual {p2}, Lcom/bapis/bilibili/subtitle/SubtitleViewReply;->getSubtitle()Lcom/bapis/bilibili/subtitle/VideoSubtitle;

    .line 677
    .line 678
    .line 679
    move-result-object p0

    .line 680
    new-instance p1, Ljava/util/HashSet;

    .line 681
    .line 682
    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    .line 683
    .line 684
    .line 685
    new-instance p4, Ljava/util/ArrayList;

    .line 686
    .line 687
    invoke-direct {p4}, Ljava/util/ArrayList;-><init>()V

    .line 688
    .line 689
    .line 690
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 691
    .line 692
    .line 693
    move-result v1

    .line 694
    :cond_2b5
    :goto_2b5
    if-ge p3, v1, :cond_2df

    .line 695
    .line 696
    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 697
    .line 698
    .line 699
    move-result-object v2

    .line 700
    add-int/lit8 p3, p3, 0x1

    .line 701
    .line 702
    move-object v3, v2

    .line 703
    check-cast v3, Lcom/bapis/bilibili/subtitle/SubtitleItem;

    .line 704
    .line 705
    new-instance v4, Lkofua/eHmb;

    .line 706
    .line 707
    invoke-virtual {v3}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->getLan()Ljava/lang/String;

    .line 708
    .line 709
    .line 710
    move-result-object v5

    .line 711
    invoke-virtual {v3}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->getId()J

    .line 712
    .line 713
    .line 714
    move-result-wide v6

    .line 715
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 716
    .line 717
    .line 718
    move-result-object v6

    .line 719
    invoke-virtual {v3}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->getSubtitleUrl()Ljava/lang/String;

    .line 720
    .line 721
    .line 722
    move-result-object v3

    .line 723
    invoke-direct {v4, v5, v6, v3}, Lkofua/eHmb;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 724
    .line 725
    .line 726
    invoke-virtual {p1, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 727
    .line 728
    .line 729
    move-result v3

    .line 730
    if-eqz v3, :cond_2b5

    .line 731
    .line 732
    invoke-virtual {p4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 733
    .line 734
    .line 735
    goto :goto_2b5

    .line 736
    :cond_2df
    invoke-virtual {p0, p4}, Lcom/bapis/bilibili/subtitle/VideoSubtitle;->addAllSubtitles(Ljava/lang/Iterable;)V

    .line 737
    .line 738
    .line 739
    invoke-virtual {p2}, Lcom/bapis/bilibili/subtitle/SubtitleViewReply;->getSubtitle()Lcom/bapis/bilibili/subtitle/VideoSubtitle;

    .line 740
    .line 741
    .line 742
    move-result-object p0

    .line 743
    invoke-virtual {p0}, Lcom/bapis/bilibili/subtitle/VideoSubtitle;->getSubtitlesList()Ljava/util/List;

    .line 744
    .line 745
    .line 746
    move-result-object p0

    .line 747
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 748
    .line 749
    .line 750
    move-result-object p0

    .line 751
    :goto_2ee
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 752
    .line 753
    .line 754
    move-result p1

    .line 755
    if-eqz p1, :cond_300

    .line 756
    .line 757
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 758
    .line 759
    .line 760
    move-result-object p1

    .line 761
    check-cast p1, Lcom/bapis/bilibili/subtitle/SubtitleItem;

    .line 762
    .line 763
    sget-object p3, Lcom/bapis/bilibili/subtitle/SubtitleFormat;->JSON:Lcom/bapis/bilibili/subtitle/SubtitleFormat;

    .line 764
    .line 765
    invoke-virtual {p1, p3}, Lcom/bapis/bilibili/subtitle/SubtitleItem;->setFormat(Lcom/bapis/bilibili/subtitle/SubtitleFormat;)V

    .line 766
    .line 767
    .line 768
    goto :goto_2ee

    .line 769
    :cond_300
    return-object p2

    .line 770
    :cond_301
    throw p4
.end method
