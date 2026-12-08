.class public final Lkofua/kYe;
.super Ljava/lang/Object;
.source ""


# static fields
.field public static final BN:Ljava/util/concurrent/ConcurrentHashMap;

.field public static volatile jAJ:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lkofua/kYe;->BN:Ljava/util/concurrent/ConcurrentHashMap;

    .line 7
    .line 8
    return-void
.end method

.method public static final AFdb(Ljava/lang/Object;Z)V
    .registers 16

    .line 1
    invoke-static {p0}, Lkofua/hxT;->zHq(Ljava/lang/Object;)Landroid/content/Context;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Landroid/app/Activity;

    .line 6
    .line 7
    const-string v1, "control_container"

    .line 8
    .line 9
    const-string v2, "id"

    .line 10
    .line 11
    invoke-static {v1, v2}, Lapp/revanced/bilibili/utils/Utils;->kycb(Ljava/lang/String;Ljava/lang/String;)I

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    check-cast v1, Landroid/widget/FrameLayout;

    .line 20
    .line 21
    if-nez v1, :cond_18

    .line 22
    .line 23
    goto/16 :goto_1db

    .line 24
    .line 25
    :cond_18
    invoke-static {p0}, Lkofua/hxT;->GMY(Ljava/lang/Object;)Ltv/danmaku/biliplayerv2/ScreenModeType;

    .line 26
    .line 27
    .line 28
    move-result-object v3

    .line 29
    new-instance v4, Lkofua/mwZ;

    .line 30
    .line 31
    invoke-direct {v4, p1, v3, p0, v0}, Lkofua/mwZ;-><init>(ZLtv/danmaku/biliplayerv2/ScreenModeType;Ljava/lang/Object;Landroid/app/Activity;)V

    .line 32
    .line 33
    .line 34
    invoke-static {v4}, Lkofua/JbZ;->BN(Lkofua/Yunb;)V

    .line 35
    .line 36
    .line 37
    const-string p1, "biliroaming_layout_sb_create_panel"

    .line 38
    .line 39
    invoke-static {p1, v2}, Lapp/revanced/bilibili/utils/Utils;->kycb(Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    .line 41
    .line 42
    move-result p1

    .line 43
    invoke-virtual {v1, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 44
    .line 45
    .line 46
    move-result-object v3

    .line 47
    check-cast v3, Lkofua/sEb;

    .line 48
    .line 49
    if-nez v3, :cond_3a

    .line 50
    .line 51
    new-instance v3, Lkofua/sEb;

    .line 52
    .line 53
    invoke-direct {v3, v0, p0, p1}, Lkofua/sEb;-><init>(Landroid/app/Activity;Ljava/lang/Object;I)V

    .line 54
    .line 55
    .line 56
    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 57
    .line 58
    .line 59
    :cond_3a
    sget-object p1, Lkofua/jnjb;->QyX:Lkofua/dnab;

    .line 60
    .line 61
    invoke-virtual {p1}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    move-result-object v4

    .line 65
    check-cast v4, Ljava/lang/Boolean;

    .line 66
    .line 67
    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    .line 68
    .line 69
    .line 70
    move-result v4

    .line 71
    const/16 v5, 0x8

    .line 72
    .line 73
    const/4 v6, 0x0

    .line 74
    if-eqz v4, :cond_59

    .line 75
    .line 76
    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object v4

    .line 80
    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 81
    .line 82
    invoke-static {v4, v7}, Lkofua/dfA;->kycb(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 83
    .line 84
    .line 85
    move-result v4

    .line 86
    if-eqz v4, :cond_59

    .line 87
    .line 88
    move v4, v6

    .line 89
    goto :goto_5a

    .line 90
    :cond_59
    move v4, v5

    .line 91
    :goto_5a
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    .line 92
    .line 93
    .line 94
    new-instance v4, Lkofua/OIi;

    .line 95
    .line 96
    const/4 v7, 0x6

    .line 97
    invoke-direct {v4, p0, v3, v1, v7}, Lkofua/OIi;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 98
    .line 99
    .line 100
    invoke-virtual {v3, v4}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 101
    .line 102
    .line 103
    invoke-static {v0}, Lkofua/kYe;->uckb(Landroid/content/Context;)Lkofua/IQl;

    .line 104
    .line 105
    .line 106
    move-result-object p0

    .line 107
    const-string v1, "actions_container_right"

    .line 108
    .line 109
    invoke-static {v1, v2}, Lapp/revanced/bilibili/utils/Utils;->kycb(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    .line 111
    .line 112
    move-result v1

    .line 113
    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    .line 114
    .line 115
    .line 116
    move-result-object v1

    .line 117
    check-cast v1, Landroid/widget/LinearLayout;

    .line 118
    .line 119
    const-string v4, "biliroaming_menu_sb_create"

    .line 120
    .line 121
    const/4 v7, 0x0

    .line 122
    const-string v8, "biliroaming_menu_sb_vote"

    .line 123
    .line 124
    const-string v9, "biliroaming_menu_sb_group"

    .line 125
    .line 126
    if-eqz v1, :cond_dd

    .line 127
    .line 128
    invoke-static {v9, v2}, Lapp/revanced/bilibili/utils/Utils;->kycb(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    .line 130
    .line 131
    move-result v10

    .line 132
    invoke-virtual {v1, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 133
    .line 134
    .line 135
    move-result-object v10

    .line 136
    check-cast v10, Lapp/revanced/bilibili/widget/ControlWidgetLinearLayout;

    .line 137
    .line 138
    if-nez v10, :cond_92

    .line 139
    .line 140
    invoke-static {v0, v3, v6}, Lkofua/kYe;->zHq(Landroid/app/Activity;Lkofua/sEb;Z)Lapp/revanced/bilibili/widget/ControlWidgetLinearLayout;

    .line 141
    .line 142
    .line 143
    move-result-object v10

    .line 144
    invoke-virtual {v1, v10, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 145
    .line 146
    .line 147
    :cond_92
    invoke-static {v8, v2}, Lapp/revanced/bilibili/utils/Utils;->kycb(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    .line 149
    .line 150
    move-result v1

    .line 151
    invoke-virtual {v10, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 152
    .line 153
    .line 154
    move-result-object v1

    .line 155
    check-cast v1, Landroid/widget/ImageView;

    .line 156
    .line 157
    sget-object v11, Lkofua/jnjb;->Obnb:Lkofua/dnab;

    .line 158
    .line 159
    invoke-virtual {v11}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 160
    .line 161
    .line 162
    move-result-object v11

    .line 163
    check-cast v11, Ljava/lang/Boolean;

    .line 164
    .line 165
    invoke-virtual {v11}, Ljava/lang/Boolean;->booleanValue()Z

    .line 166
    .line 167
    .line 168
    move-result v11

    .line 169
    if-eqz v11, :cond_bb

    .line 170
    .line 171
    if-eqz p0, :cond_af

    .line 172
    .line 173
    iget-object v11, p0, Lkofua/IQl;->vuD:Ljava/util/List;

    .line 174
    .line 175
    goto :goto_b0

    .line 176
    :cond_af
    move-object v11, v7

    .line 177
    :goto_b0
    if-eqz v11, :cond_bb

    .line 178
    .line 179
    invoke-interface {v11}, Ljava/util/Collection;->isEmpty()Z

    .line 180
    .line 181
    .line 182
    move-result v11

    .line 183
    if-eqz v11, :cond_b9

    .line 184
    .line 185
    goto :goto_bb

    .line 186
    :cond_b9
    move v11, v6

    .line 187
    goto :goto_bc

    .line 188
    :cond_bb
    :goto_bb
    move v11, v5

    .line 189
    :goto_bc
    invoke-virtual {v1, v11}, Landroid/view/View;->setVisibility(I)V

    .line 190
    .line 191
    .line 192
    invoke-static {v4, v2}, Lapp/revanced/bilibili/utils/Utils;->kycb(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    .line 194
    .line 195
    move-result v1

    .line 196
    invoke-virtual {v10, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 197
    .line 198
    .line 199
    move-result-object v1

    .line 200
    check-cast v1, Landroid/widget/ImageView;

    .line 201
    .line 202
    invoke-virtual {p1}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 203
    .line 204
    .line 205
    move-result-object v10

    .line 206
    check-cast v10, Ljava/lang/Boolean;

    .line 207
    .line 208
    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    .line 209
    .line 210
    .line 211
    move-result v10

    .line 212
    if-eqz v10, :cond_d9

    .line 213
    .line 214
    if-eqz p0, :cond_d9

    .line 215
    .line 216
    move v10, v6

    .line 217
    goto :goto_da

    .line 218
    :cond_d9
    move v10, v5

    .line 219
    :goto_da
    invoke-virtual {v1, v10}, Landroid/view/View;->setVisibility(I)V

    .line 220
    .line 221
    .line 222
    :cond_dd
    const-string v1, "top_end_widget_group"

    .line 223
    .line 224
    invoke-static {v1, v2}, Lapp/revanced/bilibili/utils/Utils;->kycb(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    .line 226
    .line 227
    move-result v1

    .line 228
    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    .line 229
    .line 230
    .line 231
    move-result-object v1

    .line 232
    check-cast v1, Landroid/widget/LinearLayout;

    .line 233
    .line 234
    const/4 v10, 0x1

    .line 235
    if-eqz v1, :cond_14a

    .line 236
    .line 237
    invoke-static {v9, v2}, Lapp/revanced/bilibili/utils/Utils;->kycb(Ljava/lang/String;Ljava/lang/String;)I

    .line 238
    .line 239
    .line 240
    move-result v11

    .line 241
    invoke-virtual {v1, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 242
    .line 243
    .line 244
    move-result-object v11

    .line 245
    check-cast v11, Lapp/revanced/bilibili/widget/ControlWidgetLinearLayout;

    .line 246
    .line 247
    if-nez v11, :cond_ff

    .line 248
    .line 249
    invoke-static {v0, v3, v10}, Lkofua/kYe;->zHq(Landroid/app/Activity;Lkofua/sEb;Z)Lapp/revanced/bilibili/widget/ControlWidgetLinearLayout;

    .line 250
    .line 251
    .line 252
    move-result-object v11

    .line 253
    invoke-virtual {v1, v11, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 254
    .line 255
    .line 256
    :cond_ff
    invoke-static {v8, v2}, Lapp/revanced/bilibili/utils/Utils;->kycb(Ljava/lang/String;Ljava/lang/String;)I

    .line 257
    .line 258
    .line 259
    move-result v1

    .line 260
    invoke-virtual {v11, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 261
    .line 262
    .line 263
    move-result-object v1

    .line 264
    check-cast v1, Landroid/widget/ImageView;

    .line 265
    .line 266
    sget-object v12, Lkofua/jnjb;->Obnb:Lkofua/dnab;

    .line 267
    .line 268
    invoke-virtual {v12}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 269
    .line 270
    .line 271
    move-result-object v12

    .line 272
    check-cast v12, Ljava/lang/Boolean;

    .line 273
    .line 274
    invoke-virtual {v12}, Ljava/lang/Boolean;->booleanValue()Z

    .line 275
    .line 276
    .line 277
    move-result v12

    .line 278
    if-eqz v12, :cond_128

    .line 279
    .line 280
    if-eqz p0, :cond_11c

    .line 281
    .line 282
    iget-object v12, p0, Lkofua/IQl;->vuD:Ljava/util/List;

    .line 283
    .line 284
    goto :goto_11d

    .line 285
    :cond_11c
    move-object v12, v7

    .line 286
    :goto_11d
    if-eqz v12, :cond_128

    .line 287
    .line 288
    invoke-interface {v12}, Ljava/util/Collection;->isEmpty()Z

    .line 289
    .line 290
    .line 291
    move-result v12

    .line 292
    if-eqz v12, :cond_126

    .line 293
    .line 294
    goto :goto_128

    .line 295
    :cond_126
    move v12, v6

    .line 296
    goto :goto_129

    .line 297
    :cond_128
    :goto_128
    move v12, v5

    .line 298
    :goto_129
    invoke-virtual {v1, v12}, Landroid/view/View;->setVisibility(I)V

    .line 299
    .line 300
    .line 301
    invoke-static {v4, v2}, Lapp/revanced/bilibili/utils/Utils;->kycb(Ljava/lang/String;Ljava/lang/String;)I

    .line 302
    .line 303
    .line 304
    move-result v1

    .line 305
    invoke-virtual {v11, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 306
    .line 307
    .line 308
    move-result-object v1

    .line 309
    check-cast v1, Landroid/widget/ImageView;

    .line 310
    .line 311
    invoke-virtual {p1}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 312
    .line 313
    .line 314
    move-result-object v11

    .line 315
    check-cast v11, Ljava/lang/Boolean;

    .line 316
    .line 317
    invoke-virtual {v11}, Ljava/lang/Boolean;->booleanValue()Z

    .line 318
    .line 319
    .line 320
    move-result v11

    .line 321
    if-eqz v11, :cond_146

    .line 322
    .line 323
    if-eqz p0, :cond_146

    .line 324
    .line 325
    move v11, v6

    .line 326
    goto :goto_147

    .line 327
    :cond_146
    move v11, v5

    .line 328
    :goto_147
    invoke-virtual {v1, v11}, Landroid/view/View;->setVisibility(I)V

    .line 329
    .line 330
    .line 331
    :cond_14a
    const-string v1, "vertical_fullscreen_title"

    .line 332
    .line 333
    invoke-static {v1, v2}, Lapp/revanced/bilibili/utils/Utils;->kycb(Ljava/lang/String;Ljava/lang/String;)I

    .line 334
    .line 335
    .line 336
    move-result v1

    .line 337
    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    .line 338
    .line 339
    .line 340
    move-result-object v1

    .line 341
    if-eqz v1, :cond_1db

    .line 342
    .line 343
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 344
    .line 345
    .line 346
    move-result-object v1

    .line 347
    if-eqz v1, :cond_1db

    .line 348
    .line 349
    instance-of v11, v1, Landroid/widget/LinearLayout;

    .line 350
    .line 351
    if-eqz v11, :cond_1db

    .line 352
    .line 353
    move-object v11, v1

    .line 354
    check-cast v11, Landroid/view/View;

    .line 355
    .line 356
    const-string v12, "player_widget_share"

    .line 357
    .line 358
    invoke-static {v12, v2}, Lapp/revanced/bilibili/utils/Utils;->kycb(Ljava/lang/String;Ljava/lang/String;)I

    .line 359
    .line 360
    .line 361
    move-result v12

    .line 362
    invoke-virtual {v11, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 363
    .line 364
    .line 365
    move-result-object v12

    .line 366
    invoke-virtual {p1}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 367
    .line 368
    .line 369
    move-result-object v13

    .line 370
    check-cast v13, Ljava/lang/Boolean;

    .line 371
    .line 372
    invoke-virtual {v13}, Ljava/lang/Boolean;->booleanValue()Z

    .line 373
    .line 374
    .line 375
    move-result v13

    .line 376
    if-nez v13, :cond_17b

    .line 377
    .line 378
    move v13, v6

    .line 379
    goto :goto_17c

    .line 380
    :cond_17b
    move v13, v5

    .line 381
    :goto_17c
    invoke-virtual {v12, v13}, Landroid/view/View;->setVisibility(I)V

    .line 382
    .line 383
    .line 384
    invoke-static {v9, v2}, Lapp/revanced/bilibili/utils/Utils;->kycb(Ljava/lang/String;Ljava/lang/String;)I

    .line 385
    .line 386
    .line 387
    move-result v9

    .line 388
    invoke-virtual {v11, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 389
    .line 390
    .line 391
    move-result-object v9

    .line 392
    check-cast v9, Lapp/revanced/bilibili/widget/ControlWidgetLinearLayout;

    .line 393
    .line 394
    if-nez v9, :cond_194

    .line 395
    .line 396
    invoke-static {v0, v3, v10}, Lkofua/kYe;->zHq(Landroid/app/Activity;Lkofua/sEb;Z)Lapp/revanced/bilibili/widget/ControlWidgetLinearLayout;

    .line 397
    .line 398
    .line 399
    move-result-object v9

    .line 400
    check-cast v1, Landroid/widget/LinearLayout;

    .line 401
    .line 402
    invoke-virtual {v1, v9, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 403
    .line 404
    .line 405
    :cond_194
    invoke-static {v8, v2}, Lapp/revanced/bilibili/utils/Utils;->kycb(Ljava/lang/String;Ljava/lang/String;)I

    .line 406
    .line 407
    .line 408
    move-result v0

    .line 409
    invoke-virtual {v9, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 410
    .line 411
    .line 412
    move-result-object v0

    .line 413
    check-cast v0, Landroid/widget/ImageView;

    .line 414
    .line 415
    sget-object v1, Lkofua/jnjb;->Obnb:Lkofua/dnab;

    .line 416
    .line 417
    invoke-virtual {v1}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 418
    .line 419
    .line 420
    move-result-object v1

    .line 421
    check-cast v1, Ljava/lang/Boolean;

    .line 422
    .line 423
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 424
    .line 425
    .line 426
    move-result v1

    .line 427
    if-eqz v1, :cond_1bb

    .line 428
    .line 429
    if-eqz p0, :cond_1b0

    .line 430
    .line 431
    iget-object v7, p0, Lkofua/IQl;->vuD:Ljava/util/List;

    .line 432
    .line 433
    :cond_1b0
    if-eqz v7, :cond_1bb

    .line 434
    .line 435
    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    .line 436
    .line 437
    .line 438
    move-result v1

    .line 439
    if-eqz v1, :cond_1b9

    .line 440
    .line 441
    goto :goto_1bb

    .line 442
    :cond_1b9
    move v1, v6

    .line 443
    goto :goto_1bc

    .line 444
    :cond_1bb
    :goto_1bb
    move v1, v5

    .line 445
    :goto_1bc
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 446
    .line 447
    .line 448
    invoke-static {v4, v2}, Lapp/revanced/bilibili/utils/Utils;->kycb(Ljava/lang/String;Ljava/lang/String;)I

    .line 449
    .line 450
    .line 451
    move-result v0

    .line 452
    invoke-virtual {v9, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 453
    .line 454
    .line 455
    move-result-object v0

    .line 456
    check-cast v0, Landroid/widget/ImageView;

    .line 457
    .line 458
    invoke-virtual {p1}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 459
    .line 460
    .line 461
    move-result-object p1

    .line 462
    check-cast p1, Ljava/lang/Boolean;

    .line 463
    .line 464
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 465
    .line 466
    .line 467
    move-result p1

    .line 468
    if-eqz p1, :cond_1d8

    .line 469
    .line 470
    if-eqz p0, :cond_1d8

    .line 471
    .line 472
    move v5, v6

    .line 473
    :cond_1d8
    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    .line 474
    .line 475
    .line 476
    :cond_1db
    :goto_1db
    return-void
.end method

.method public static final BN(Landroid/widget/LinearLayout;)V
    .registers 3

    .line 1
    const-string v0, "biliroaming_menu_sb_group"

    .line 2
    .line 3
    const-string v1, "id"

    .line 4
    .line 5
    invoke-static {v0, v1}, Lapp/revanced/bilibili/utils/Utils;->kycb(Ljava/lang/String;Ljava/lang/String;)I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    if-eqz v0, :cond_2e

    .line 14
    .line 15
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    if-eqz v1, :cond_2e

    .line 20
    .line 21
    sget-object v1, Lkofua/jnjb;->BN:Lkofua/dnab;

    .line 22
    .line 23
    invoke-virtual {v1}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    check-cast v1, Ljava/lang/Boolean;

    .line 28
    .line 29
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 30
    .line 31
    .line 32
    move-result v1

    .line 33
    if-eqz v1, :cond_27

    .line 34
    .line 35
    const-string v1, "Sponsor, found sb buttons, but not placed first, transfer to first now."

    .line 36
    .line 37
    invoke-static {v1}, Lkofua/KqH;->trK(Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    :cond_27
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 41
    .line 42
    .line 43
    const/4 v1, 0x0

    .line 44
    invoke-virtual {p0, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 45
    .line 46
    .line 47
    :cond_2e
    return-void
.end method

.method public static final CVm(Landroid/graphics/drawable/Drawable;Landroid/graphics/Canvas;)V
    .registers 5

    .line 1
    sget-object v0, Lkofua/jnjb;->CdL:Lkofua/dnab;

    .line 2
    .line 3
    invoke-virtual {v0}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Ljava/lang/Boolean;

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-nez v0, :cond_f

    .line 14
    .line 15
    goto :goto_25

    .line 16
    :cond_f
    invoke-static {}, Lkofua/DBu;->vuD()Landroid/app/Activity;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    const/4 v1, 0x0

    .line 21
    if-nez v0, :cond_18

    .line 22
    .line 23
    :goto_16
    move-object v0, v1

    .line 24
    goto :goto_1f

    .line 25
    :cond_18
    invoke-static {v0}, Lkofua/kYe;->Xxo(Landroid/content/Context;)Z

    .line 26
    .line 27
    .line 28
    move-result v2

    .line 29
    if-nez v2, :cond_1f

    .line 30
    .line 31
    goto :goto_16

    .line 32
    :cond_1f
    :goto_1f
    invoke-static {v0}, Lkofua/kYe;->uckb(Landroid/content/Context;)Lkofua/IQl;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    if-nez v0, :cond_26

    .line 37
    .line 38
    :goto_25
    return-void

    .line 39
    :cond_26
    invoke-static {v0, p0, p1}, Lkofua/kYe;->vuD(Lkofua/IQl;Landroid/graphics/drawable/Drawable;Landroid/graphics/Canvas;)V

    .line 40
    .line 41
    .line 42
    return-void
.end method

.method public static final FWH(Landroid/content/Context;)I
    .registers 2

    .line 1
    instance-of v0, p0, Landroid/app/Application;

    .line 2
    .line 3
    if-eqz v0, :cond_8

    .line 4
    .line 5
    const p0, 0x7fffffff

    .line 6
    .line 7
    .line 8
    return p0

    .line 9
    :cond_8
    if-eqz p0, :cond_15

    .line 10
    .line 11
    invoke-static {p0}, Lkofua/kYe;->Xxo(Landroid/content/Context;)Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-eqz v0, :cond_15

    .line 16
    .line 17
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    .line 18
    .line 19
    .line 20
    move-result p0

    .line 21
    return p0

    .line 22
    :cond_15
    const/4 p0, 0x0

    .line 23
    return p0
.end method

.method public static final GMY(Lkofua/bOg;II)Z
    .registers 5

    .line 1
    iget-object v0, p0, Lkofua/bOg;->BN:Lkofua/lpg;

    .line 2
    .line 3
    invoke-virtual {v0}, Lkofua/lpg;->vuD()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    iget-object p0, p0, Lkofua/bOg;->eZX:Lkofua/aFeb;

    .line 8
    .line 9
    const/4 v1, 0x1

    .line 10
    if-nez v0, :cond_1b

    .line 11
    .line 12
    iget v0, p0, Lkofua/aFeb;->BN:I

    .line 13
    .line 14
    sub-int p2, v0, p2

    .line 15
    .line 16
    if-gt p1, v0, :cond_14

    .line 17
    .line 18
    if-gt p2, p1, :cond_14

    .line 19
    .line 20
    goto :goto_1f

    .line 21
    :cond_14
    iget p0, p0, Lkofua/aFeb;->jAJ:I

    .line 22
    .line 23
    if-ge p1, p0, :cond_20

    .line 24
    .line 25
    if-gt v0, p1, :cond_20

    .line 26
    .line 27
    return v1

    .line 28
    :cond_1b
    iget p0, p0, Lkofua/aFeb;->BN:I

    .line 29
    .line 30
    if-ge p1, p0, :cond_20

    .line 31
    .line 32
    :goto_1f
    return v1

    .line 33
    :cond_20
    const/4 p0, 0x0

    .line 34
    return p0
.end method

.method public static final MEl(Landroid/content/Context;)V
    .registers 4

    .line 1
    sget-object v0, Lkofua/jnjb;->zdcb:Lkofua/dnab;

    .line 2
    .line 3
    invoke-virtual {v0}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Ljava/lang/Boolean;

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_f

    .line 14
    .line 15
    return-void

    .line 16
    :cond_f
    new-instance v0, Landroid/app/AlertDialog$Builder;

    .line 17
    .line 18
    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 19
    .line 20
    .line 21
    const-string p0, "biliroaming_sb_new_segment_hint_title"

    .line 22
    .line 23
    invoke-static {p0}, Lapp/revanced/bilibili/utils/Utils;->NNp(Ljava/lang/String;)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    invoke-virtual {v0, p0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    const-string v0, "biliroaming_sb_new_segment_hint_message"

    .line 32
    .line 33
    invoke-static {v0}, Lapp/revanced/bilibili/utils/Utils;->NNp(Ljava/lang/String;)Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    invoke-virtual {p0, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    const-string v0, "biliroaming_get_it"

    .line 42
    .line 43
    invoke-static {v0}, Lapp/revanced/bilibili/utils/Utils;->NNp(Ljava/lang/String;)Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    const/4 v1, 0x0

    .line 48
    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    const-string v0, "biliroaming_never_remind"

    .line 53
    .line 54
    invoke-static {v0}, Lapp/revanced/bilibili/utils/Utils;->NNp(Ljava/lang/String;)Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object v0

    .line 58
    new-instance v1, Lkofua/epI;

    .line 59
    .line 60
    const/16 v2, 0x8

    .line 61
    .line 62
    invoke-direct {v1, v2}, Lkofua/epI;-><init>(I)V

    .line 63
    .line 64
    .line 65
    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 66
    .line 67
    .line 68
    move-result-object p0

    .line 69
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    .line 70
    .line 71
    .line 72
    move-result-object p0

    .line 73
    const/4 v0, -0x1

    .line 74
    invoke-static {p0, v0}, Lkofua/QjK;->vuD(Landroid/app/Dialog;I)V

    .line 75
    .line 76
    .line 77
    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    .line 78
    .line 79
    .line 80
    return-void
.end method

.method public static final NNp()I
    .registers 3

    .line 1
    sget-boolean v0, Lkofua/kYe;->jAJ:Z

    .line 2
    .line 3
    if-nez v0, :cond_1d

    .line 4
    .line 5
    invoke-static {}, Lkofua/DBu;->vuD()Landroid/app/Activity;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    const/4 v1, 0x0

    .line 10
    if-nez v0, :cond_d

    .line 11
    .line 12
    :goto_b
    move-object v0, v1

    .line 13
    goto :goto_14

    .line 14
    :cond_d
    invoke-static {v0}, Lkofua/kYe;->Xxo(Landroid/content/Context;)Z

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    if-nez v2, :cond_14

    .line 19
    .line 20
    goto :goto_b

    .line 21
    :cond_14
    :goto_14
    if-eqz v0, :cond_1b

    .line 22
    .line 23
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    return v0

    .line 28
    :cond_1b
    const/4 v0, 0x0

    .line 29
    return v0

    .line 30
    :cond_1d
    const v0, 0x7fffffff

    .line 31
    .line 32
    .line 33
    return v0
.end method

.method public static final Nygb(Landroid/widget/ProgressBar;Landroid/graphics/Canvas;)V
    .registers 3

    .line 1
    sget-object v0, Lkofua/jnjb;->CdL:Lkofua/dnab;

    .line 2
    .line 3
    invoke-virtual {v0}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Ljava/lang/Boolean;

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-nez v0, :cond_f

    .line 14
    .line 15
    goto :goto_20

    .line 16
    :cond_f
    invoke-static {}, Lapp/revanced/bilibili/utils/Utils;->getContext()Landroid/content/Context;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    invoke-static {v0}, Lkofua/kYe;->uckb(Landroid/content/Context;)Lkofua/IQl;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    if-nez v0, :cond_1a

    .line 25
    .line 26
    goto :goto_20

    .line 27
    :cond_1a
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    if-nez p0, :cond_21

    .line 32
    .line 33
    :goto_20
    return-void

    .line 34
    :cond_21
    invoke-static {v0, p0, p1}, Lkofua/kYe;->vuD(Lkofua/IQl;Landroid/graphics/drawable/Drawable;Landroid/graphics/Canvas;)V

    .line 35
    .line 36
    .line 37
    return-void
.end method

.method public static final PxV(Landroid/widget/TextView;JJ)V
    .registers 8

    .line 1
    sget-object p1, Lkofua/jnjb;->CdL:Lkofua/dnab;

    .line 2
    .line 3
    invoke-virtual {p1}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    check-cast p1, Ljava/lang/Boolean;

    .line 8
    .line 9
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    if-eqz p1, :cond_96

    .line 14
    .line 15
    sget-object p1, Lkofua/jnjb;->Owib:Lkofua/dnab;

    .line 16
    .line 17
    invoke-virtual {p1}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    check-cast p1, Ljava/lang/Boolean;

    .line 22
    .line 23
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 24
    .line 25
    .line 26
    move-result p1

    .line 27
    if-eqz p1, :cond_96

    .line 28
    .line 29
    const-wide/16 p1, 0x0

    .line 30
    .line 31
    cmp-long v0, p3, p1

    .line 32
    .line 33
    if-nez v0, :cond_23

    .line 34
    .line 35
    goto :goto_96

    .line 36
    :cond_23
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    .line 37
    .line 38
    .line 39
    move-result v0

    .line 40
    const-string v1, "bbplayer_halfscreen_progress_text"

    .line 41
    .line 42
    const-string v2, "id"

    .line 43
    .line 44
    invoke-static {v1, v2}, Lapp/revanced/bilibili/utils/Utils;->kycb(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    .line 46
    .line 47
    move-result v1

    .line 48
    if-eq v0, v1, :cond_46

    .line 49
    .line 50
    const-string v1, "player_widget_timer"

    .line 51
    .line 52
    invoke-static {v1, v2}, Lapp/revanced/bilibili/utils/Utils;->kycb(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    .line 54
    .line 55
    move-result v1

    .line 56
    if-eq v0, v1, :cond_46

    .line 57
    .line 58
    const-string v1, "gemini_halfscreen_progress_text"

    .line 59
    .line 60
    invoke-static {v1, v2}, Lapp/revanced/bilibili/utils/Utils;->kycb(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    .line 62
    .line 63
    move-result v1

    .line 64
    if-ne v0, v1, :cond_45

    .line 65
    .line 66
    instance-of v0, p0, Lcom/bilibili/app/gemini/player/widget/progress/GeminiProgressTextWidget;

    .line 67
    .line 68
    if-nez v0, :cond_46

    .line 69
    .line 70
    :cond_45
    return-void

    .line 71
    :cond_46
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 72
    .line 73
    .line 74
    move-result-object v0

    .line 75
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    .line 76
    .line 77
    .line 78
    move-result v0

    .line 79
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 80
    .line 81
    .line 82
    move-result-object v0

    .line 83
    sget-object v1, Lkofua/kYe;->BN:Ljava/util/concurrent/ConcurrentHashMap;

    .line 84
    .line 85
    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    .line 87
    .line 88
    move-result-object v0

    .line 89
    check-cast v0, Lkofua/IQl;

    .line 90
    .line 91
    if-nez v0, :cond_5d

    .line 92
    .line 93
    goto :goto_96

    .line 94
    :cond_5d
    invoke-virtual {v0, p3, p4}, Lkofua/IQl;->eZX(J)J

    .line 95
    .line 96
    .line 97
    move-result-wide p3

    .line 98
    cmp-long p1, p3, p1

    .line 99
    .line 100
    if-eqz p1, :cond_96

    .line 101
    .line 102
    const-wide/16 p1, 0x3e8

    .line 103
    .line 104
    div-long/2addr p3, p1

    .line 105
    invoke-static {p3, p4}, Lkofua/QjK;->GHc(J)Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object p1

    .line 109
    new-instance p2, Landroid/text/SpannableStringBuilder;

    .line 110
    .line 111
    invoke-direct {p2}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 112
    .line 113
    .line 114
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    .line 115
    .line 116
    .line 117
    move-result-object p3

    .line 118
    invoke-virtual {p2, p3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 119
    .line 120
    .line 121
    new-instance p3, Ljava/lang/StringBuilder;

    .line 122
    .line 123
    const-string p4, " ("

    .line 124
    .line 125
    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 126
    .line 127
    .line 128
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    .line 130
    .line 131
    const-string p1, ")"

    .line 132
    .line 133
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 134
    .line 135
    .line 136
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 137
    .line 138
    .line 139
    move-result-object p1

    .line 140
    invoke-virtual {p2, p1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 141
    .line 142
    .line 143
    new-instance p1, Landroid/text/SpannedString;

    .line 144
    .line 145
    invoke-direct {p1, p2}, Landroid/text/SpannedString;-><init>(Ljava/lang/CharSequence;)V

    .line 146
    .line 147
    .line 148
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 149
    .line 150
    .line 151
    :cond_96
    :goto_96
    return-void
.end method

.method public static final SEA(Lkofua/bOg;)V
    .registers 6

    .line 1
    iget-boolean v0, p0, Lkofua/bOg;->AFdb:Z

    .line 2
    .line 3
    if-eqz v0, :cond_5

    .line 4
    .line 5
    goto :goto_51

    .line 6
    :cond_5
    const/4 v0, 0x1

    .line 7
    iput-boolean v0, p0, Lkofua/bOg;->AFdb:Z

    .line 8
    .line 9
    sget-object v0, Lkofua/jnjb;->fru:Lkofua/FlR;

    .line 10
    .line 11
    invoke-virtual {v0}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    check-cast v1, Ljava/lang/Number;

    .line 16
    .line 17
    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    .line 18
    .line 19
    .line 20
    move-result-wide v1

    .line 21
    const-wide/16 v3, 0x1

    .line 22
    .line 23
    add-long/2addr v1, v3

    .line 24
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    invoke-virtual {v0, v1}, Lkofua/FlR;->vuD(Ljava/lang/Object;)V

    .line 29
    .line 30
    .line 31
    sget-object v0, Lkofua/jnjb;->Xbob:Lkofua/FlR;

    .line 32
    .line 33
    invoke-virtual {v0}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object v1

    .line 37
    check-cast v1, Ljava/lang/Number;

    .line 38
    .line 39
    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    .line 40
    .line 41
    .line 42
    move-result-wide v1

    .line 43
    iget-object v3, p0, Lkofua/bOg;->eZX:Lkofua/aFeb;

    .line 44
    .line 45
    iget v4, v3, Lkofua/aFeb;->jAJ:I

    .line 46
    .line 47
    iget v3, v3, Lkofua/aFeb;->BN:I

    .line 48
    .line 49
    sub-int/2addr v4, v3

    .line 50
    int-to-long v3, v4

    .line 51
    add-long/2addr v1, v3

    .line 52
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 53
    .line 54
    .line 55
    move-result-object v1

    .line 56
    invoke-virtual {v0, v1}, Lkofua/FlR;->vuD(Ljava/lang/Object;)V

    .line 57
    .line 58
    .line 59
    sget-object v0, Lkofua/jnjb;->pVp:Lkofua/dnab;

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
    if-eqz v0, :cond_51

    .line 72
    .line 73
    new-instance v0, Lkofua/LXtb;

    .line 74
    .line 75
    const/4 v1, 0x7

    .line 76
    invoke-direct {v0, v1, p0}, Lkofua/LXtb;-><init>(ILjava/lang/Object;)V

    .line 77
    .line 78
    .line 79
    invoke-static {v0}, Lapp/revanced/bilibili/utils/Utils;->jAJ(Ljava/lang/Runnable;)V

    .line 80
    .line 81
    .line 82
    :cond_51
    :goto_51
    return-void
.end method

.method public static UfJ(JJIZ)Lkofua/IQl;
    .registers 25

    invoke-static {}, Lapp/revanced/bilibili/ext/AiSponsorBlockHook;->isAlwaysAiMode()Z

    move-result v0

    if-eqz v0, :cond_ext_sb_normal

    invoke-static/range {p0 .. p5}, Lapp/revanced/bilibili/ext/AiSponsorBlockHook;->buildAlwaysAiResult(JJIZ)Lkofua/IQl;

    move-result-object v0

    return-object v0

    :cond_ext_sb_normal
    .line 1
    sget-object v0, Lkofua/bRrb;->BN:Ljava/util/Map;

    .line 2
    .line 3
    if-eqz p5, :cond_1c

    .line 4
    .line 5
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    const-string v2, "X-SKIP-CACHE"

    .line 10
    .line 11
    const-string v3, "1"

    .line 12
    .line 13
    if-eqz v1, :cond_13

    .line 14
    .line 15
    invoke-static {v2, v3}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    goto :goto_1c

    .line 20
    :cond_13
    new-instance v1, Ljava/util/LinkedHashMap;

    .line 21
    .line 22
    invoke-direct {v1, v0}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {v1, v2, v3}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-object v0, v1

    .line 29
    :cond_1c
    :goto_1c
    move-object v2, v0

    .line 30
    invoke-static/range {p0 .. p1}, Lkofua/Ljd;->vuD(J)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    new-instance v1, Lkofua/Jcmb;

    .line 35
    .line 36
    const-string v3, "videoID"

    .line 37
    .line 38
    invoke-direct {v1, v3, v0}, Lkofua/Jcmb;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 39
    .line 40
    .line 41
    invoke-static/range {p2 .. p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    new-instance v3, Lkofua/Jcmb;

    .line 46
    .line 47
    const-string v4, "cid"

    .line 48
    .line 49
    invoke-direct {v3, v4, v0}, Lkofua/Jcmb;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    new-instance v0, Lkofua/Jcmb;

    .line 53
    .line 54
    const-string v4, "actionType"

    .line 55
    .line 56
    const-string v5, "skip"

    .line 57
    .line 58
    invoke-direct {v0, v4, v5}, Lkofua/Jcmb;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 59
    .line 60
    .line 61
    sget-object v4, Lkofua/lpg;->Companion:Lkofua/wgob;

    .line 62
    .line 63
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 64
    .line 65
    .line 66
    sget-object v4, Lkofua/lpg;->GMY:[Lkofua/lpg;

    .line 67
    .line 68
    new-instance v5, Ljava/util/ArrayList;

    .line 69
    .line 70
    array-length v6, v4

    .line 71
    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 72
    .line 73
    .line 74
    array-length v6, v4

    .line 75
    const/4 v7, 0x0

    .line 76
    move v8, v7

    .line 77
    :goto_4c
    if-ge v8, v6, :cond_58

    .line 78
    .line 79
    aget-object v9, v4, v8

    .line 80
    .line 81
    iget-object v9, v9, Lkofua/lpg;->BN:Ljava/lang/String;

    .line 82
    .line 83
    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 84
    .line 85
    .line 86
    add-int/lit8 v8, v8, 0x1

    .line 87
    .line 88
    goto :goto_4c

    .line 89
    :cond_58
    invoke-static {}, Lkofua/QjK;->zHq()Lkofua/sRR;

    .line 90
    .line 91
    .line 92
    move-result-object v4

    .line 93
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 94
    .line 95
    .line 96
    new-instance v6, Lkofua/wgvb;

    .line 97
    .line 98
    sget-object v8, Lkofua/DQgb;->BN:Lkofua/DQgb;

    .line 99
    .line 100
    invoke-direct {v6, v8}, Lkofua/wgvb;-><init>(Lkofua/JHC;)V

    .line 101
    .line 102
    .line 103
    invoke-virtual {v4, v6, v5}, Lkofua/sRR;->jAJ(Lkofua/JHC;Ljava/lang/Object;)Ljava/lang/String;

    .line 104
    .line 105
    .line 106
    move-result-object v4

    .line 107
    new-instance v5, Lkofua/Jcmb;

    .line 108
    .line 109
    const-string v6, "categories"

    .line 110
    .line 111
    invoke-direct {v5, v6, v4}, Lkofua/Jcmb;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 112
    .line 113
    .line 114
    filled-new-array {v1, v3, v0, v5}, [Lkofua/Jcmb;

    .line 115
    .line 116
    .line 117
    move-result-object v0

    .line 118
    invoke-static {v0}, Lkofua/sieb;->fVub([Lkofua/Jcmb;)Ljava/util/Map;

    .line 119
    .line 120
    .line 121
    move-result-object v3

    .line 122
    invoke-static {}, Lkofua/bRrb;->BN()Ljava/lang/String;

    .line 123
    .line 124
    .line 125
    move-result-object v0

    .line 126
    sget-object v1, Lkofua/jnjb;->oFe:Lkofua/kCI;

    .line 127
    .line 128
    invoke-virtual {v1}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 129
    .line 130
    .line 131
    move-result-object v1

    .line 132
    check-cast v1, Ljava/lang/String;

    .line 133
    .line 134
    filled-new-array {v0, v1}, [Ljava/lang/String;

    .line 135
    .line 136
    .line 137
    move-result-object v0

    .line 138
    invoke-static {v0}, Lkofua/paE;->vOX([Ljava/lang/Object;)Ljava/util/List;

    .line 139
    .line 140
    .line 141
    move-result-object v0

    .line 142
    new-instance v1, Ljava/util/ArrayList;

    .line 143
    .line 144
    const/16 v4, 0xa

    .line 145
    .line 146
    invoke-static {v0, v4}, Lkofua/TOpb;->PxV(Ljava/lang/Iterable;I)I

    .line 147
    .line 148
    .line 149
    move-result v4

    .line 150
    invoke-direct {v1, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 151
    .line 152
    .line 153
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 154
    .line 155
    .line 156
    move-result-object v0

    .line 157
    :goto_9c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 158
    .line 159
    .line 160
    move-result v4

    .line 161
    if-eqz v4, :cond_bf

    .line 162
    .line 163
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 164
    .line 165
    .line 166
    move-result-object v4

    .line 167
    check-cast v4, Ljava/lang/String;

    .line 168
    .line 169
    invoke-static {v4}, Lkofua/NFk;->Zek(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 170
    .line 171
    .line 172
    move-result-object v4

    .line 173
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 174
    .line 175
    .line 176
    move-result-object v4

    .line 177
    const/4 v5, 0x1

    .line 178
    new-array v5, v5, [C

    .line 179
    .line 180
    const/16 v6, 0x2f

    .line 181
    .line 182
    aput-char v6, v5, v7

    .line 183
    .line 184
    invoke-static {v4, v5}, Lkofua/NFk;->uipb(Ljava/lang/String;[C)Ljava/lang/String;

    .line 185
    .line 186
    .line 187
    move-result-object v4

    .line 188
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 189
    .line 190
    .line 191
    goto :goto_9c

    .line 192
    :cond_bf
    new-instance v0, Ljava/util/ArrayList;

    .line 193
    .line 194
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 195
    .line 196
    .line 197
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 198
    .line 199
    .line 200
    move-result v4

    .line 201
    move v5, v7

    .line 202
    :cond_c9
    :goto_c9
    if-ge v5, v4, :cond_de

    .line 203
    .line 204
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 205
    .line 206
    .line 207
    move-result-object v6

    .line 208
    add-int/lit8 v5, v5, 0x1

    .line 209
    .line 210
    move-object v8, v6

    .line 211
    check-cast v8, Ljava/lang/String;

    .line 212
    .line 213
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    .line 214
    .line 215
    .line 216
    move-result v8

    .line 217
    if-lez v8, :cond_c9

    .line 218
    .line 219
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 220
    .line 221
    .line 222
    goto :goto_c9

    .line 223
    :cond_de
    invoke-static {v0}, Lkofua/xMgb;->pnd(Ljava/util/AbstractList;)Ljava/util/List;

    .line 224
    .line 225
    .line 226
    move-result-object v8

    .line 227
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 228
    .line 229
    .line 230
    move-result-object v9

    .line 231
    move v10, v7

    .line 232
    :goto_e7
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    .line 233
    .line 234
    .line 235
    move-result v0

    .line 236
    const/4 v11, 0x0

    .line 237
    if-eqz v0, :cond_18b

    .line 238
    .line 239
    add-int/lit8 v12, v10, 0x1

    .line 240
    .line 241
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 242
    .line 243
    .line 244
    move-result-object v0

    .line 245
    check-cast v0, Ljava/lang/String;

    .line 246
    .line 247
    const-string v1, "/api/skipSegments"

    .line 248
    .line 249
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 250
    .line 251
    .line 252
    move-result-object v1

    .line 253
    const/16 v5, 0x1770

    .line 254
    .line 255
    const/16 v6, 0xb8

    .line 256
    .line 257
    const/4 v4, 0x0

    .line 258
    invoke-static/range {v1 .. v6}, Lkofua/Ljd;->zHq(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;II)Lkofua/nON;

    .line 259
    .line 260
    .line 261
    move-result-object v1

    .line 262
    iget-object v0, v1, Lkofua/nON;->vuD:Ljava/lang/Throwable;

    .line 263
    .line 264
    if-nez v0, :cond_144

    .line 265
    .line 266
    iget v0, v1, Lkofua/nON;->jAJ:I

    .line 267
    .line 268
    const/16 v4, 0x194

    .line 269
    .line 270
    if-ne v0, v4, :cond_111

    .line 271
    .line 272
    goto/16 :goto_18b

    .line 273
    .line 274
    :cond_111
    const/16 v4, 0xc8

    .line 275
    .line 276
    if-ne v0, v4, :cond_144

    .line 277
    .line 278
    :try_start_115
    iget-object v0, v1, Lkofua/nON;->BN:Ljava/lang/String;

    .line 279
    .line 280
    invoke-static {}, Lkofua/QjK;->zHq()Lkofua/sRR;

    .line 281
    .line 282
    .line 283
    move-result-object v4

    .line 284
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 285
    .line 286
    .line 287
    new-instance v5, Lkofua/wgvb;

    .line 288
    .line 289
    sget-object v6, Lkofua/bOg;->Companion:Lkofua/Rpeb;

    .line 290
    .line 291
    invoke-virtual {v6}, Lkofua/Rpeb;->serializer()Lkofua/JHC;

    .line 292
    .line 293
    .line 294
    move-result-object v6

    .line 295
    invoke-direct {v5, v6}, Lkofua/wgvb;-><init>(Lkofua/JHC;)V

    .line 296
    .line 297
    .line 298
    invoke-virtual {v4, v0, v5}, Lkofua/sRR;->BN(Ljava/lang/String;Lkofua/JHC;)Ljava/lang/Object;

    .line 299
    .line 300
    .line 301
    move-result-object v0

    .line 302
    check-cast v0, Ljava/util/List;
    :try_end_12f
    .catch Ljava/lang/Exception; {:try_start_115 .. :try_end_12f} :catch_131

    .line 303
    .line 304
    move-object v11, v0

    .line 305
    goto :goto_18b

    .line 306
    :catch_131
    move-exception v0

    .line 307
    move-object/from16 v17, v0

    .line 308
    .line 309
    new-instance v13, Lkofua/nON;

    .line 310
    .line 311
    iget-object v14, v1, Lkofua/nON;->BN:Ljava/lang/String;

    .line 312
    .line 313
    iget v15, v1, Lkofua/nON;->jAJ:I

    .line 314
    .line 315
    iget-object v0, v1, Lkofua/nON;->eZX:Ljava/lang/String;

    .line 316
    .line 317
    const/16 v18, 0x10

    .line 318
    .line 319
    move-object/from16 v16, v0

    .line 320
    .line 321
    invoke-direct/range {v13 .. v18}, Lkofua/nON;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Throwable;I)V

    .line 322
    .line 323
    .line 324
    move-object v1, v13

    .line 325
    :cond_144
    iget v0, v1, Lkofua/nON;->jAJ:I

    .line 326
    .line 327
    iget-object v1, v1, Lkofua/nON;->vuD:Ljava/lang/Throwable;

    .line 328
    .line 329
    invoke-static {v8}, Lkofua/paE;->GMY(Ljava/util/List;)I

    .line 330
    .line 331
    .line 332
    move-result v4

    .line 333
    if-eq v10, v4, :cond_15a

    .line 334
    .line 335
    if-nez v1, :cond_158

    .line 336
    .line 337
    const/16 v4, 0x1f4

    .line 338
    .line 339
    if-gt v4, v0, :cond_15a

    .line 340
    .line 341
    const/16 v4, 0x258

    .line 342
    .line 343
    if-ge v0, v4, :cond_15a

    .line 344
    .line 345
    :cond_158
    move v10, v12

    .line 346
    goto :goto_e7

    .line 347
    :cond_15a
    sget-object v2, Lkofua/jnjb;->qLU:Lkofua/dnab;

    .line 348
    .line 349
    invoke-virtual {v2}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 350
    .line 351
    .line 352
    move-result-object v2

    .line 353
    check-cast v2, Ljava/lang/Boolean;

    .line 354
    .line 355
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    .line 356
    .line 357
    .line 358
    move-result v2

    .line 359
    if-eqz v2, :cond_18b

    .line 360
    .line 361
    instance-of v2, v1, Ljava/net/SocketTimeoutException;

    .line 362
    .line 363
    if-eqz v2, :cond_174

    .line 364
    .line 365
    const-string v0, "biliroaming_sb_get_failed_timeout"

    .line 366
    .line 367
    new-array v1, v7, [Ljava/lang/Object;

    .line 368
    .line 369
    invoke-static {v0, v1}, Lapp/revanced/bilibili/utils/Toasts;->NNp(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 370
    .line 371
    .line 372
    goto :goto_18b

    .line 373
    :cond_174
    if-nez v1, :cond_184

    .line 374
    .line 375
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 376
    .line 377
    .line 378
    move-result-object v0

    .line 379
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 380
    .line 381
    .line 382
    move-result-object v0

    .line 383
    const-string v1, "biliroaming_sb_get_failed_status"

    .line 384
    .line 385
    invoke-static {v1, v0}, Lapp/revanced/bilibili/utils/Toasts;->NNp(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 386
    .line 387
    .line 388
    goto :goto_18b

    .line 389
    :cond_184
    const-string v0, "biliroaming_sb_get_failed_generic"

    .line 390
    .line 391
    new-array v1, v7, [Ljava/lang/Object;

    .line 392
    .line 393
    invoke-static {v0, v1}, Lapp/revanced/bilibili/utils/Toasts;->NNp(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 394
    .line 395
    .line 396
    :cond_18b
    :goto_18b
    invoke-static {}, Lkofua/vJB;->eZX()Ljava/lang/String;

    .line 397
    .line 398
    .line 399
    move-result-object v0

    .line 400
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 401
    .line 402
    .line 403
    move-result v0

    .line 404
    if-nez v0, :cond_196

    .line 405
    .line 406
    goto :goto_1b7

    .line 407
    :cond_196
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 408
    .line 409
    .line 410
    move-result-wide v0

    .line 411
    sget-object v2, Lkofua/jnjb;->zmx:Lkofua/FlR;

    .line 412
    .line 413
    invoke-virtual {v2}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 414
    .line 415
    .line 416
    move-result-object v2

    .line 417
    check-cast v2, Ljava/lang/Number;

    .line 418
    .line 419
    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    .line 420
    .line 421
    .line 422
    move-result-wide v2

    .line 423
    const-wide/32 v4, 0xf731400

    .line 424
    .line 425
    .line 426
    add-long/2addr v2, v4

    .line 427
    cmp-long v2, v0, v2

    .line 428
    .line 429
    if-gez v2, :cond_1af

    .line 430
    .line 431
    goto :goto_1b7

    .line 432
    :cond_1af
    new-instance v2, Lkofua/UBV;

    .line 433
    .line 434
    invoke-direct {v2, v0, v1}, Lkofua/UBV;-><init>(J)V

    .line 435
    .line 436
    .line 437
    invoke-static {v2}, Lapp/revanced/bilibili/utils/Utils;->jAJ(Ljava/lang/Runnable;)V

    .line 438
    .line 439
    .line 440
    :goto_1b7
    sget-object v0, Lkofua/jnjb;->PJH:Lkofua/UXF;

    .line 441
    .line 442
    invoke-virtual {v0}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 443
    .line 444
    .line 445
    move-result-object v0

    .line 446
    check-cast v0, Ljava/lang/Number;

    .line 447
    .line 448
    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    .line 449
    .line 450
    .line 451
    move-result v0

    .line 452
    const/high16 v1, 0x447a0000    # 1000.0f

    .line 453
    .line 454
    mul-float/2addr v0, v1

    .line 455
    float-to-int v0, v0

    move-wide/from16 v1, p0

    move-wide/from16 v3, p2

    move/from16 v5, p4

    move/from16 v6, p5

    move-object v7, v11

    invoke-static/range {v1 .. v7}, Lapp/revanced/bilibili/ext/AiSponsorBlockHook;->maybeEnhanceSegments(JJIZLjava/util/Collection;)Ljava/util/Collection;

    move-result-object v11

    .line 456
    if-nez v11, :cond_1cb

    .line 457
    .line 458
    sget-object v11, Lkofua/MwS;->BN:Lkofua/MwS;

    .line 459
    .line 460
    :cond_1cb
    new-instance v1, Ljava/util/ArrayList;

    .line 461
    .line 462
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 463
    .line 464
    .line 465
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 466
    .line 467
    .line 468
    move-result-object v2

    .line 469
    :cond_1d4
    :goto_1d4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 470
    .line 471
    .line 472
    move-result v3

    .line 473
    if-eqz v3, :cond_1f6

    .line 474
    .line 475
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 476
    .line 477
    .line 478
    move-result-object v3

    .line 479
    move-object v4, v3

    .line 480
    check-cast v4, Lkofua/bOg;

    .line 481
    .line 482
    iget-object v5, v4, Lkofua/bOg;->BN:Lkofua/lpg;

    .line 483
    .line 484
    invoke-virtual {v5}, Lkofua/lpg;->vuD()Z

    .line 485
    .line 486
    .line 487
    move-result v5

    .line 488
    if-nez v5, :cond_1f2

    .line 489
    .line 490
    iget-object v4, v4, Lkofua/bOg;->eZX:Lkofua/aFeb;

    .line 491
    .line 492
    iget v5, v4, Lkofua/aFeb;->jAJ:I

    .line 493
    .line 494
    iget v4, v4, Lkofua/aFeb;->BN:I

    .line 495
    .line 496
    sub-int/2addr v5, v4

    .line 497
    if-lt v5, v0, :cond_1d4

    .line 498
    .line 499
    :cond_1f2
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 500
    .line 501
    .line 502
    goto :goto_1d4

    .line 503
    :cond_1f6
    invoke-static {v1}, Lkofua/xMgb;->rgob(Ljava/util/List;)Ljava/util/List;

    .line 504
    .line 505
    .line 506
    move-result-object v12

    .line 507
    new-instance v6, Lkofua/IQl;

    .line 508
    .line 509
    move-wide/from16 v7, p0

    .line 510
    .line 511
    move-wide/from16 v9, p2

    .line 512
    .line 513
    move/from16 v11, p4

    .line 514
    .line 515
    invoke-direct/range {v6 .. v12}, Lkofua/IQl;-><init>(JJILjava/util/List;)V

    .line 516
    .line 517
    .line 518
    return-object v6
.end method

.method public static final VDkb(Landroid/content/Context;)V
    .registers 2

    .line 1
    invoke-static {p0}, Lkofua/kYe;->uckb(Landroid/content/Context;)Lkofua/IQl;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    if-nez p0, :cond_13

    .line 6
    .line 7
    const p0, 0x7fffffff

    .line 8
    .line 9
    .line 10
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    sget-object v0, Lkofua/kYe;->BN:Ljava/util/concurrent/ConcurrentHashMap;

    .line 15
    .line 16
    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    :cond_13
    invoke-static {p0}, Lkofua/kYe;->eZX(Lkofua/IQl;)V

    .line 21
    .line 22
    .line 23
    return-void
.end method

.method public static final Xxo(Landroid/content/Context;)Z
    .registers 2

    .line 1
    instance-of v0, p0, Landroid/app/Application;

    .line 2
    .line 3
    if-nez v0, :cond_13

    .line 4
    .line 5
    instance-of v0, p0, Lcom/bilibili/ship/theseus/detail/UnitedBizDetailsActivity;

    .line 6
    .line 7
    if-nez v0, :cond_13

    .line 8
    .line 9
    instance-of v0, p0, Lcom/bilibili/ship/theseus/playlist/UnitedPlaylistActivity;

    .line 10
    .line 11
    if-nez v0, :cond_13

    .line 12
    .line 13
    instance-of p0, p0, Lcom/bilibili/video/story/StoryVideoActivity;

    .line 14
    .line 15
    if-eqz p0, :cond_11

    .line 16
    .line 17
    goto :goto_13

    .line 18
    :cond_11
    const/4 p0, 0x0

    .line 19
    return p0

    .line 20
    :cond_13
    :goto_13
    const/4 p0, 0x1

    .line 21
    return p0
.end method

.method public static final Zed(Ljava/lang/Object;)V
    .registers 10

    .line 1
    invoke-static {p0}, Lkofua/hxT;->zHq(Ljava/lang/Object;)Landroid/content/Context;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    sget-object v1, Lkofua/jnjb;->BN:Lkofua/dnab;

    .line 6
    .line 7
    invoke-virtual {v1}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    check-cast v1, Ljava/lang/Boolean;

    .line 12
    .line 13
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    if-eqz v1, :cond_2b

    .line 18
    .line 19
    new-instance v1, Ljava/lang/StringBuilder;

    .line 20
    .line 21
    const-string v2, "Sponsor, onPlayerContainerCreate, container: "

    .line 22
    .line 23
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 27
    .line 28
    .line 29
    const-string v2, ", context: "

    .line 30
    .line 31
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 32
    .line 33
    .line 34
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 35
    .line 36
    .line 37
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    invoke-static {v1}, Lkofua/KqH;->trK(Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    :cond_2b
    instance-of v1, v0, Landroid/app/Application;

    .line 45
    .line 46
    const/4 v2, 0x0

    .line 47
    const/4 v3, 0x1

    .line 48
    if-eqz v1, :cond_48

    .line 49
    .line 50
    sput-boolean v3, Lkofua/kYe;->jAJ:Z

    .line 51
    .line 52
    sget-object v4, Lkofua/jnjb;->rgob:Lkofua/dnab;

    .line 53
    .line 54
    invoke-virtual {v4}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object v4

    .line 58
    check-cast v4, Ljava/lang/Boolean;

    .line 59
    .line 60
    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    .line 61
    .line 62
    .line 63
    move-result v4

    .line 64
    if-eqz v4, :cond_48

    .line 65
    .line 66
    invoke-static {v2}, Lkofua/HXsb;->eZX(I)I

    .line 67
    .line 68
    .line 69
    move-result v4

    .line 70
    invoke-static {v4, p0}, Lkofua/hxT;->PxV(ILjava/lang/Object;)V

    .line 71
    .line 72
    .line 73
    :cond_48
    sget-object v4, Lkofua/jnjb;->CdL:Lkofua/dnab;

    .line 74
    .line 75
    invoke-virtual {v4}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object v4

    .line 79
    check-cast v4, Ljava/lang/Boolean;

    .line 80
    .line 81
    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    .line 82
    .line 83
    .line 84
    move-result v4

    .line 85
    if-nez v4, :cond_58

    .line 86
    .line 87
    goto/16 :goto_d8

    .line 88
    .line 89
    :cond_58
    invoke-static {v0}, Lkofua/kYe;->Xxo(Landroid/content/Context;)Z

    .line 90
    .line 91
    .line 92
    move-result v4

    .line 93
    if-nez v4, :cond_60

    .line 94
    .line 95
    goto/16 :goto_d8

    .line 96
    .line 97
    :cond_60
    instance-of v4, v0, Lcom/bilibili/video/story/StoryVideoActivity;

    .line 98
    .line 99
    if-eqz v4, :cond_93

    .line 100
    .line 101
    sget-object v5, Lkofua/jKT;->BN:Ljava/util/concurrent/ConcurrentHashMap;

    .line 102
    .line 103
    invoke-static {p0}, Lkofua/hxT;->zHq(Ljava/lang/Object;)Landroid/content/Context;

    .line 104
    .line 105
    .line 106
    move-result-object v5

    .line 107
    check-cast v5, Lcom/bilibili/video/story/StoryVideoActivity;

    .line 108
    .line 109
    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    .line 110
    .line 111
    .line 112
    move-result v6

    .line 113
    invoke-static {v5}, Lkofua/jKT;->jAJ(Landroid/app/Activity;)V

    .line 114
    .line 115
    .line 116
    sget-object v7, Lkofua/jKT;->BN:Ljava/util/concurrent/ConcurrentHashMap;

    .line 117
    .line 118
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 119
    .line 120
    .line 121
    move-result-object v6

    .line 122
    new-instance v8, Lkofua/oQs;

    .line 123
    .line 124
    invoke-direct {v8, p0}, Lkofua/oQs;-><init>(Ljava/lang/Object;)V

    .line 125
    .line 126
    .line 127
    invoke-virtual {v7, v6, v8}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 128
    .line 129
    .line 130
    invoke-virtual {v5}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 131
    .line 132
    .line 133
    move-result-object v5

    .line 134
    invoke-virtual {v5}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 135
    .line 136
    .line 137
    move-result-object v5

    .line 138
    new-instance v6, Lkofua/LXtb;

    .line 139
    .line 140
    const/16 v7, 0x8

    .line 141
    .line 142
    invoke-direct {v6, v7, p0}, Lkofua/LXtb;-><init>(ILjava/lang/Object;)V

    .line 143
    .line 144
    .line 145
    invoke-virtual {v5, v6}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 146
    .line 147
    .line 148
    :cond_93
    new-instance v5, Lkofua/WThb;

    .line 149
    .line 150
    const/4 v6, 0x2

    .line 151
    invoke-direct {v5, v6, v0, p0}, Lkofua/WThb;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 152
    .line 153
    .line 154
    invoke-static {p0, v5}, Lkofua/hxT;->nUgb(Ljava/lang/Object;Lkofua/WThb;)V

    .line 155
    .line 156
    .line 157
    if-eqz v4, :cond_9f

    .line 158
    .line 159
    goto :goto_d8

    .line 160
    :cond_9f
    new-instance v0, Lkofua/dBr;

    .line 161
    .line 162
    invoke-direct {v0, v2, p0}, Lkofua/dBr;-><init>(ILjava/lang/Object;)V

    .line 163
    .line 164
    .line 165
    invoke-static {p0, v0}, Lkofua/hxT;->uckb(Ljava/lang/Object;Lkofua/dBr;)V

    .line 166
    .line 167
    .line 168
    if-nez v1, :cond_d8

    .line 169
    .line 170
    invoke-static {p0}, Lkofua/hxT;->zHq(Ljava/lang/Object;)Landroid/content/Context;

    .line 171
    .line 172
    .line 173
    move-result-object v0

    .line 174
    check-cast v0, Landroid/app/Activity;

    .line 175
    .line 176
    const-string v1, "actions_container_right"

    .line 177
    .line 178
    const-string v2, "id"

    .line 179
    .line 180
    invoke-static {v1, v2}, Lapp/revanced/bilibili/utils/Utils;->kycb(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    .line 182
    .line 183
    move-result v1

    .line 184
    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    .line 185
    .line 186
    .line 187
    move-result-object v0

    .line 188
    check-cast v0, Landroid/widget/LinearLayout;

    .line 189
    .line 190
    if-nez v0, :cond_c0

    .line 191
    .line 192
    goto :goto_c8

    .line 193
    :cond_c0
    new-instance v1, Lkofua/NYg;

    .line 194
    .line 195
    invoke-direct {v1, v0}, Lkofua/NYg;-><init>(Landroid/widget/LinearLayout;)V

    .line 196
    .line 197
    .line 198
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setOnHierarchyChangeListener(Landroid/view/ViewGroup$OnHierarchyChangeListener;)V

    .line 199
    .line 200
    .line 201
    :goto_c8
    new-instance v0, Lkofua/dBr;

    .line 202
    .line 203
    invoke-direct {v0, v3, p0}, Lkofua/dBr;-><init>(ILjava/lang/Object;)V

    .line 204
    .line 205
    .line 206
    invoke-static {p0, v0}, Lkofua/hxT;->kwj(Ljava/lang/Object;Lkofua/dBr;)V

    .line 207
    .line 208
    .line 209
    new-instance v0, Lkofua/dBr;

    .line 210
    .line 211
    invoke-direct {v0, v6, p0}, Lkofua/dBr;-><init>(ILjava/lang/Object;)V

    .line 212
    .line 213
    .line 214
    invoke-static {p0, v0}, Lkofua/hxT;->VDkb(Ljava/lang/Object;Lkofua/dBr;)V

    .line 215
    .line 216
    .line 217
    :cond_d8
    :goto_d8
    return-void
.end method

.method public static eZX(Lkofua/IQl;)V
    .registers 9

    .line 1
    iget-object v0, p0, Lkofua/IQl;->vuD:Ljava/util/List;

    .line 2
    .line 3
    new-instance v1, Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 6
    .line 7
    .line 8
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    :cond_b
    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 13
    .line 14
    .line 15
    move-result v2

    .line 16
    if-eqz v2, :cond_24

    .line 17
    .line 18
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v2

    .line 22
    move-object v3, v2

    .line 23
    check-cast v3, Lkofua/bOg;

    .line 24
    .line 25
    iget-object v3, v3, Lkofua/bOg;->BN:Lkofua/lpg;

    .line 26
    .line 27
    invoke-virtual {v3}, Lkofua/lpg;->kycb()Z

    .line 28
    .line 29
    .line 30
    move-result v3

    .line 31
    if-nez v3, :cond_b

    .line 32
    .line 33
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    goto :goto_b

    .line 37
    :cond_24
    new-instance v0, Ljava/util/ArrayList;

    .line 38
    .line 39
    const/16 v2, 0xa

    .line 40
    .line 41
    invoke-static {v1, v2}, Lkofua/TOpb;->PxV(Ljava/lang/Iterable;I)I

    .line 42
    .line 43
    .line 44
    move-result v2

    .line 45
    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 49
    .line 50
    .line 51
    move-result v2

    .line 52
    const/4 v3, 0x0

    .line 53
    move v4, v3

    .line 54
    :goto_35
    if-ge v4, v2, :cond_4a

    .line 55
    .line 56
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    move-result-object v5

    .line 60
    add-int/lit8 v4, v4, 0x1

    .line 61
    .line 62
    check-cast v5, Lkofua/bOg;

    .line 63
    .line 64
    const/4 v6, 0x0

    .line 65
    const/16 v7, 0xff

    .line 66
    .line 67
    invoke-static {v5, v6, v7}, Lkofua/bOg;->BN(Lkofua/bOg;Lkofua/aFeb;I)Lkofua/bOg;

    .line 68
    .line 69
    .line 70
    move-result-object v5

    .line 71
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 72
    .line 73
    .line 74
    goto :goto_35

    .line 75
    :cond_4a
    const v1, 0x7fffffff

    .line 76
    .line 77
    .line 78
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 79
    .line 80
    .line 81
    move-result-object v1

    .line 82
    const/4 v2, 0x7

    .line 83
    invoke-static {p0, v3, v0, v2}, Lkofua/IQl;->BN(Lkofua/IQl;ILjava/util/ArrayList;I)Lkofua/IQl;

    .line 84
    .line 85
    .line 86
    move-result-object p0

    .line 87
    sget-object v0, Lkofua/kYe;->BN:Ljava/util/concurrent/ConcurrentHashMap;

    .line 88
    .line 89
    invoke-virtual {v0, v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    .line 91
    .line 92
    return-void
.end method

.method public static final jAJ(I)V
    .registers 3

    .line 1
    sget-object v0, Lkofua/kYe;->BN:Ljava/util/concurrent/ConcurrentHashMap;

    .line 2
    .line 3
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    sget-object v0, Lkofua/vJB;->jAJ:Lkofua/IOt;

    .line 11
    .line 12
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    invoke-virtual {v0, p0}, Lkofua/IOt;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    return-void
.end method

.method public static final kwj(Landroid/widget/TextView;II)V
    .registers 8

    .line 1
    if-eqz p0, :cond_9c

    .line 2
    .line 3
    if-gtz p2, :cond_6

    .line 4
    .line 5
    goto/16 :goto_9c

    .line 6
    .line 7
    :cond_6
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    sget-object v1, Lkofua/kYe;->BN:Ljava/util/concurrent/ConcurrentHashMap;

    .line 20
    .line 21
    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    check-cast v0, Lkofua/IQl;

    .line 26
    .line 27
    const/4 v1, 0x0

    .line 28
    if-eqz v0, :cond_20

    .line 29
    .line 30
    iget-object v0, v0, Lkofua/IQl;->vuD:Ljava/util/List;

    .line 31
    .line 32
    goto :goto_21

    .line 33
    :cond_20
    move-object v0, v1

    .line 34
    :goto_21
    if-eqz v0, :cond_9c

    .line 35
    .line 36
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    .line 37
    .line 38
    .line 39
    move-result v2

    .line 40
    if-eqz v2, :cond_2a

    .line 41
    .line 42
    goto :goto_9c

    .line 43
    :cond_2a
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    :cond_2e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 48
    .line 49
    .line 50
    move-result v2

    .line 51
    if-eqz v2, :cond_46

    .line 52
    .line 53
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    move-result-object v2

    .line 57
    move-object v3, v2

    .line 58
    check-cast v3, Lkofua/bOg;

    .line 59
    .line 60
    iget-object v3, v3, Lkofua/bOg;->eZX:Lkofua/aFeb;

    .line 61
    .line 62
    iget v4, v3, Lkofua/aFeb;->BN:I

    .line 63
    .line 64
    iget v3, v3, Lkofua/aFeb;->jAJ:I

    .line 65
    .line 66
    if-ge p1, v3, :cond_2e

    .line 67
    .line 68
    if-gt v4, p1, :cond_2e

    .line 69
    .line 70
    goto :goto_47

    .line 71
    :cond_46
    move-object v2, v1

    .line 72
    :goto_47
    check-cast v2, Lkofua/bOg;

    .line 73
    .line 74
    if-eqz v2, :cond_4f

    .line 75
    .line 76
    invoke-virtual {v2, p2}, Lkofua/bOg;->eZX(I)Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object v1

    .line 80
    :cond_4f
    const/4 p1, 0x0

    .line 81
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 82
    .line 83
    .line 84
    new-instance p2, Landroid/text/SpannableStringBuilder;

    .line 85
    .line 86
    invoke-direct {p2}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 87
    .line 88
    .line 89
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    invoke-virtual {p2, v0}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 94
    .line 95
    .line 96
    const/16 v0, 0xc

    .line 97
    .line 98
    invoke-static {v0}, Lkofua/QjK;->tFv(I)I

    .line 99
    .line 100
    .line 101
    move-result v0

    .line 102
    new-instance v2, Landroid/text/style/AbsoluteSizeSpan;

    .line 103
    .line 104
    invoke-direct {v2, v0, p1}, Landroid/text/style/AbsoluteSizeSpan;-><init>(IZ)V

    .line 105
    .line 106
    .line 107
    invoke-virtual {p2}, Landroid/text/SpannableStringBuilder;->length()I

    .line 108
    .line 109
    .line 110
    move-result p1

    .line 111
    new-instance v0, Landroid/text/style/ForegroundColorSpan;

    .line 112
    .line 113
    const/4 v3, -0x1

    .line 114
    invoke-direct {v0, v3}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    .line 115
    .line 116
    .line 117
    invoke-virtual {p2}, Landroid/text/SpannableStringBuilder;->length()I

    .line 118
    .line 119
    .line 120
    move-result v3

    .line 121
    const/16 v4, 0xa

    .line 122
    .line 123
    invoke-virtual {p2, v4}, Landroid/text/SpannableStringBuilder;->append(C)Ljava/lang/Appendable;

    .line 124
    .line 125
    .line 126
    if-nez v1, :cond_81

    .line 127
    .line 128
    const-string v1, "\u3000"

    .line 129
    .line 130
    :cond_81
    invoke-virtual {p2, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 131
    .line 132
    .line 133
    invoke-virtual {p2}, Landroid/text/SpannableStringBuilder;->length()I

    .line 134
    .line 135
    .line 136
    move-result v1

    .line 137
    const/16 v4, 0x11

    .line 138
    .line 139
    invoke-virtual {p2, v0, v3, v1, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 140
    .line 141
    .line 142
    invoke-virtual {p2}, Landroid/text/SpannableStringBuilder;->length()I

    .line 143
    .line 144
    .line 145
    move-result v0

    .line 146
    invoke-virtual {p2, v2, p1, v0, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 147
    .line 148
    .line 149
    new-instance p1, Landroid/text/SpannedString;

    .line 150
    .line 151
    invoke-direct {p1, p2}, Landroid/text/SpannedString;-><init>(Ljava/lang/CharSequence;)V

    .line 152
    .line 153
    .line 154
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 155
    .line 156
    .line 157
    :cond_9c
    :goto_9c
    return-void
.end method

.method public static final kycb(JJI)V
    .registers 13

    .line 1
    new-instance v0, Lkofua/uFw;

    .line 2
    .line 3
    move-wide v1, p0

    .line 4
    move-wide v3, p2

    .line 5
    move v5, p4

    .line 6
    invoke-direct/range {v0 .. v5}, Lkofua/uFw;-><init>(JJI)V

    .line 7
    .line 8
    .line 9
    invoke-static {v0}, Lkofua/JbZ;->BN(Lkofua/Yunb;)V

    .line 10
    .line 11
    .line 12
    const-wide/16 p0, 0x0

    .line 13
    .line 14
    cmp-long p2, v1, p0

    .line 15
    .line 16
    if-lez p2, :cond_c8

    .line 17
    .line 18
    cmp-long p0, v3, p0

    .line 19
    .line 20
    if-lez p0, :cond_c8

    .line 21
    .line 22
    sget-object p0, Lkofua/jnjb;->CdL:Lkofua/dnab;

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
    if-nez p0, :cond_25

    .line 35
    .line 36
    goto/16 :goto_c8

    .line 37
    .line 38
    :cond_25
    invoke-static {}, Lkofua/kYe;->NNp()I

    .line 39
    .line 40
    .line 41
    move-result p0

    .line 42
    if-nez p0, :cond_2d

    .line 43
    .line 44
    goto/16 :goto_c8

    .line 45
    .line 46
    :cond_2d
    sget-boolean p1, Lkofua/kYe;->jAJ:Z

    .line 47
    .line 48
    const/4 p2, 0x1

    .line 49
    const/4 p3, 0x0

    .line 50
    if-nez p1, :cond_73

    .line 51
    .line 52
    invoke-static {}, Lkofua/DBu;->vuD()Landroid/app/Activity;

    .line 53
    .line 54
    .line 55
    move-result-object p1

    .line 56
    if-nez p1, :cond_3b

    .line 57
    .line 58
    :goto_39
    move-object p1, p3

    .line 59
    goto :goto_42

    .line 60
    :cond_3b
    invoke-static {p1}, Lkofua/kYe;->Xxo(Landroid/content/Context;)Z

    .line 61
    .line 62
    .line 63
    move-result p4

    .line 64
    if-nez p4, :cond_42

    .line 65
    .line 66
    goto :goto_39

    .line 67
    :cond_42
    :goto_42
    instance-of p1, p1, Lcom/bilibili/video/story/StoryVideoActivity;

    .line 68
    .line 69
    if-eqz p1, :cond_73

    .line 70
    .line 71
    sget-object p1, Lkofua/jKT;->BN:Ljava/util/concurrent/ConcurrentHashMap;

    .line 72
    .line 73
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 74
    .line 75
    .line 76
    move-result-object p0

    .line 77
    invoke-virtual {p1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object p0

    .line 81
    check-cast p0, Lkofua/oQs;

    .line 82
    .line 83
    if-nez p0, :cond_56

    .line 84
    .line 85
    goto/16 :goto_c8

    .line 86
    .line 87
    :cond_56
    iget-object p1, p0, Lkofua/oQs;->jAJ:Lkofua/dCJ;

    .line 88
    .line 89
    iget-object p1, p1, Lkofua/dCJ;->BN:Lkofua/phG;

    .line 90
    .line 91
    if-nez p1, :cond_5e

    .line 92
    .line 93
    goto/16 :goto_c8

    .line 94
    .line 95
    :cond_5e
    iget-wide p3, p1, Lkofua/phG;->BN:J

    .line 96
    .line 97
    cmp-long p3, p3, v1

    .line 98
    .line 99
    if-nez p3, :cond_c8

    .line 100
    .line 101
    iget-wide p3, p1, Lkofua/phG;->jAJ:J

    .line 102
    .line 103
    cmp-long p3, p3, v3

    .line 104
    .line 105
    if-nez p3, :cond_c8

    .line 106
    .line 107
    new-instance p3, Lkofua/xST;

    .line 108
    .line 109
    invoke-direct {p3, p1, p2, p0}, Lkofua/xST;-><init>(Lkofua/phG;ZLkofua/oQs;)V

    .line 110
    .line 111
    .line 112
    invoke-static {p3}, Lapp/revanced/bilibili/utils/Utils;->jAJ(Ljava/lang/Runnable;)V

    .line 113
    .line 114
    .line 115
    return-void

    .line 116
    :cond_73
    move v6, v5

    .line 117
    move-wide v4, v3

    .line 118
    move-wide v2, v1

    .line 119
    new-instance v1, Lkofua/IQl;

    .line 120
    .line 121
    sget-object v7, Lkofua/MwS;->BN:Lkofua/MwS;

    .line 122
    .line 123
    invoke-direct/range {v1 .. v7}, Lkofua/IQl;-><init>(JJILjava/util/List;)V

    .line 124
    .line 125
    .line 126
    move-object p1, v1

    .line 127
    move-wide v1, v2

    .line 128
    move-wide v3, v4

    .line 129
    move v5, v6

    .line 130
    sget-object p4, Lkofua/kYe;->BN:Ljava/util/concurrent/ConcurrentHashMap;

    .line 131
    .line 132
    monitor-enter p4

    .line 133
    :try_start_84
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 134
    .line 135
    .line 136
    move-result-object v0

    .line 137
    invoke-virtual {p4, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 138
    .line 139
    .line 140
    move-result-object v0

    .line 141
    check-cast v0, Lkofua/IQl;

    .line 142
    .line 143
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 144
    .line 145
    .line 146
    move-result-object v6

    .line 147
    invoke-virtual {p4, v6, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 148
    .line 149
    .line 150
    if-eqz v0, :cond_a8

    .line 151
    .line 152
    iget-wide v6, v0, Lkofua/IQl;->BN:J

    .line 153
    .line 154
    cmp-long v6, v6, v1

    .line 155
    .line 156
    if-nez v6, :cond_a8

    .line 157
    .line 158
    iget-wide v6, v0, Lkofua/IQl;->jAJ:J
    :try_end_9f
    .catchall {:try_start_84 .. :try_end_9f} :catchall_a5

    .line 159
    .line 160
    cmp-long v6, v6, v3

    .line 161
    .line 162
    if-nez v6, :cond_a8

    .line 163
    .line 164
    move-object p3, v0

    .line 165
    goto :goto_a8

    .line 166
    :catchall_a5
    move-exception v0

    .line 167
    move-object p0, v0

    .line 168
    goto :goto_c6

    .line 169
    :cond_a8
    :goto_a8
    monitor-exit p4

    .line 170
    const/4 v6, 0x1

    .line 171
    invoke-static/range {v1 .. v6}, Lkofua/kYe;->UfJ(JJIZ)Lkofua/IQl;

    .line 172
    .line 173
    .line 174
    move-result-object v0

    .line 175
    if-eqz p3, :cond_b3

    .line 176
    .line 177
    invoke-virtual {v0, p3}, Lkofua/IQl;->jAJ(Lkofua/IQl;)V

    .line 178
    .line 179
    .line 180
    :cond_b3
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 181
    .line 182
    .line 183
    move-result-object p0

    .line 184
    new-instance p3, Lkofua/bxq;

    .line 185
    .line 186
    invoke-direct {p3, p1, v0, p2}, Lkofua/bxq;-><init>(Lkofua/IQl;Lkofua/IQl;I)V

    .line 187
    .line 188
    .line 189
    new-instance p1, Lkofua/axfb;

    .line 190
    .line 191
    const/4 p2, 0x3

    .line 192
    invoke-direct {p1, p3, p2}, Lkofua/axfb;-><init>(Lkofua/cNab;I)V

    .line 193
    .line 194
    .line 195
    invoke-virtual {p4, p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->computeIfPresent(Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;

    .line 196
    .line 197
    .line 198
    return-void

    .line 199
    :goto_c6
    monitor-exit p4

    .line 200
    throw p0

    .line 201
    :cond_c8
    :goto_c8
    return-void
.end method

.method public static final nUgb()Z
    .registers 6

    .line 1
    sget-boolean v0, Lkofua/itt;->vuD:Z

    .line 2
    .line 3
    if-eqz v0, :cond_6

    .line 4
    .line 5
    const/4 v0, 0x1

    .line 6
    return v0

    .line 7
    :cond_6
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    array-length v1, v0

    .line 16
    const/4 v2, 0x0

    .line 17
    move v3, v2

    .line 18
    :goto_11
    if-ge v3, v1, :cond_71

    .line 19
    .line 20
    aget-object v4, v0, v3

    .line 21
    .line 22
    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v4

    .line 26
    const-string v5, "com.bilibili.ship.theseus.ugc.miniplayer"

    .line 27
    .line 28
    invoke-static {v4, v5, v2}, Lkofua/hNe;->MEl(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 29
    .line 30
    .line 31
    move-result v5

    .line 32
    if-nez v5, :cond_3d

    .line 33
    .line 34
    const-string v5, "com.bilibili.ship.theseus.ogv"

    .line 35
    .line 36
    invoke-static {v4, v5, v2}, Lkofua/hNe;->MEl(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 37
    .line 38
    .line 39
    move-result v5

    .line 40
    if-nez v5, :cond_3d

    .line 41
    .line 42
    const-string v5, "com.bilibili.ship.theseus.playlist.di.episode.ugc"

    .line 43
    .line 44
    invoke-static {v4, v5, v2}, Lkofua/hNe;->MEl(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 45
    .line 46
    .line 47
    move-result v5

    .line 48
    if-nez v5, :cond_3d

    .line 49
    .line 50
    const-string v5, "com.bilibili.ship.theseus.playlist.di.episode.ogv"

    .line 51
    .line 52
    invoke-static {v4, v5, v2}, Lkofua/hNe;->MEl(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 53
    .line 54
    .line 55
    move-result v4

    .line 56
    if-eqz v4, :cond_3a

    .line 57
    .line 58
    goto :goto_3d

    .line 59
    :cond_3a
    add-int/lit8 v3, v3, 0x1

    .line 60
    .line 61
    goto :goto_11

    .line 62
    :cond_3d
    :goto_3d
    invoke-static {}, Lkofua/kYe;->NNp()I

    .line 63
    .line 64
    .line 65
    move-result v0

    .line 66
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    sget-object v1, Lkofua/kYe;->BN:Ljava/util/concurrent/ConcurrentHashMap;

    .line 71
    .line 72
    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    move-result-object v0

    .line 76
    check-cast v0, Lkofua/IQl;

    .line 77
    .line 78
    sget-object v1, Lkofua/jnjb;->BN:Lkofua/dnab;

    .line 79
    .line 80
    invoke-virtual {v1}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object v1

    .line 84
    check-cast v1, Ljava/lang/Boolean;

    .line 85
    .line 86
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 87
    .line 88
    .line 89
    move-result v1

    .line 90
    if-eqz v1, :cond_6c

    .line 91
    .line 92
    new-instance v1, Ljava/lang/StringBuilder;

    .line 93
    .line 94
    const-string v3, "Sponsor, onStartMiniPlay, segmentsInfo: "

    .line 95
    .line 96
    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 97
    .line 98
    .line 99
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 100
    .line 101
    .line 102
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object v1

    .line 106
    invoke-static {v1}, Lkofua/KqH;->trK(Ljava/lang/String;)V

    .line 107
    .line 108
    .line 109
    :cond_6c
    if-eqz v0, :cond_71

    .line 110
    .line 111
    invoke-static {v0}, Lkofua/kYe;->eZX(Lkofua/IQl;)V

    .line 112
    .line 113
    .line 114
    :cond_71
    return v2
.end method

.method public static final strb(Landroid/widget/TextView;II)V
    .registers 5

    .line 1
    int-to-long v0, p1

    .line 2
    int-to-long p1, p2

    .line 3
    invoke-static {p0, v0, v1, p1, p2}, Lkofua/kYe;->PxV(Landroid/widget/TextView;JJ)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public static final trK(Ljava/lang/Object;)V
    .registers 4

    .line 1
    sget-object v0, Lkofua/jnjb;->BN:Lkofua/dnab;

    .line 2
    .line 3
    invoke-virtual {v0}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Ljava/lang/Boolean;

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_2b

    .line 14
    .line 15
    invoke-static {p0}, Lkofua/hxT;->zHq(Ljava/lang/Object;)Landroid/content/Context;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    new-instance v1, Ljava/lang/StringBuilder;

    .line 20
    .line 21
    const-string v2, "Sponsor, onPlayerContainerDestroy, container: "

    .line 22
    .line 23
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 27
    .line 28
    .line 29
    const-string v2, ", context: "

    .line 30
    .line 31
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 32
    .line 33
    .line 34
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 35
    .line 36
    .line 37
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    invoke-static {v0}, Lkofua/KqH;->trK(Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    :cond_2b
    invoke-static {p0}, Lkofua/hxT;->zHq(Ljava/lang/Object;)Landroid/content/Context;

    .line 45
    .line 46
    .line 47
    move-result-object v0

    .line 48
    instance-of v0, v0, Landroid/app/Application;

    .line 49
    .line 50
    if-eqz v0, :cond_42

    .line 51
    .line 52
    sget-object v0, Lkofua/kYe;->BN:Ljava/util/concurrent/ConcurrentHashMap;

    .line 53
    .line 54
    const v1, 0x7fffffff

    .line 55
    .line 56
    .line 57
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 58
    .line 59
    .line 60
    move-result-object v1

    .line 61
    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    const/4 v0, 0x0

    .line 65
    sput-boolean v0, Lkofua/kYe;->jAJ:Z

    .line 66
    .line 67
    :cond_42
    invoke-static {p0}, Lkofua/hxT;->zHq(Ljava/lang/Object;)Landroid/content/Context;

    .line 68
    .line 69
    .line 70
    move-result-object v0

    .line 71
    instance-of v0, v0, Lcom/bilibili/video/story/StoryVideoActivity;

    .line 72
    .line 73
    if-eqz v0, :cond_96

    .line 74
    .line 75
    sget-object v0, Lkofua/jKT;->BN:Ljava/util/concurrent/ConcurrentHashMap;

    .line 76
    .line 77
    invoke-static {p0}, Lkofua/hxT;->zHq(Ljava/lang/Object;)Landroid/content/Context;

    .line 78
    .line 79
    .line 80
    move-result-object v0

    .line 81
    check-cast v0, Lcom/bilibili/video/story/StoryVideoActivity;

    .line 82
    .line 83
    sget-object v1, Lkofua/jKT;->BN:Ljava/util/concurrent/ConcurrentHashMap;

    .line 84
    .line 85
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    .line 86
    .line 87
    .line 88
    move-result v2

    .line 89
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 90
    .line 91
    .line 92
    move-result-object v2

    .line 93
    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    .line 95
    .line 96
    move-result-object v1

    .line 97
    check-cast v1, Lkofua/oQs;

    .line 98
    .line 99
    if-nez v1, :cond_65

    .line 100
    .line 101
    goto :goto_96

    .line 102
    :cond_65
    iget-object v1, v1, Lkofua/oQs;->BN:Ljava/lang/ref/WeakReference;

    .line 103
    .line 104
    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object v1

    .line 108
    if-eq v1, p0, :cond_6e

    .line 109
    .line 110
    goto :goto_96

    .line 111
    :cond_6e
    invoke-static {v0}, Lkofua/kYe;->uckb(Landroid/content/Context;)Lkofua/IQl;

    .line 112
    .line 113
    .line 114
    move-result-object v1

    .line 115
    if-eqz v1, :cond_8a

    .line 116
    .line 117
    iget-object v1, v1, Lkofua/IQl;->vuD:Ljava/util/List;

    .line 118
    .line 119
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 120
    .line 121
    .line 122
    move-result-object v1

    .line 123
    :goto_7a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 124
    .line 125
    .line 126
    move-result v2

    .line 127
    if-eqz v2, :cond_8a

    .line 128
    .line 129
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 130
    .line 131
    .line 132
    move-result-object v2

    .line 133
    check-cast v2, Lkofua/bOg;

    .line 134
    .line 135
    invoke-virtual {v2, p0}, Lkofua/bOg;->jAJ(Ljava/lang/Object;)V

    .line 136
    .line 137
    .line 138
    goto :goto_7a

    .line 139
    :cond_8a
    invoke-static {v0}, Lkofua/jKT;->jAJ(Landroid/app/Activity;)V

    .line 140
    .line 141
    .line 142
    invoke-static {v0}, Lkofua/kYe;->FWH(Landroid/content/Context;)I

    .line 143
    .line 144
    .line 145
    move-result p0

    .line 146
    if-eqz p0, :cond_96

    .line 147
    .line 148
    invoke-static {p0}, Lkofua/kYe;->jAJ(I)V

    .line 149
    .line 150
    .line 151
    :cond_96
    :goto_96
    return-void
.end method

.method public static final uckb(Landroid/content/Context;)Lkofua/IQl;
    .registers 2

    .line 1
    invoke-static {p0}, Lkofua/kYe;->FWH(Landroid/content/Context;)I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-nez p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x0

    .line 8
    return-object p0

    .line 9
    :cond_8
    sget-object v0, Lkofua/kYe;->BN:Ljava/util/concurrent/ConcurrentHashMap;

    .line 10
    .line 11
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    check-cast p0, Lkofua/IQl;

    .line 20
    .line 21
    return-object p0
.end method

.method public static final vOX(Lkofua/bOg;II)Z
    .registers 4

    .line 1
    iget-object v0, p0, Lkofua/bOg;->BN:Lkofua/lpg;

    .line 2
    .line 3
    invoke-virtual {v0}, Lkofua/lpg;->vuD()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    iget-object p0, p0, Lkofua/bOg;->eZX:Lkofua/aFeb;

    .line 8
    .line 9
    if-nez v0, :cond_14

    .line 10
    .line 11
    iget v0, p0, Lkofua/aFeb;->BN:I

    .line 12
    .line 13
    sub-int/2addr v0, p2

    .line 14
    if-lt p1, v0, :cond_18

    .line 15
    .line 16
    iget p0, p0, Lkofua/aFeb;->jAJ:I

    .line 17
    .line 18
    if-le p1, p0, :cond_1a

    .line 19
    .line 20
    goto :goto_18

    .line 21
    :cond_14
    iget p0, p0, Lkofua/aFeb;->BN:I

    .line 22
    .line 23
    if-le p1, p0, :cond_1a

    .line 24
    .line 25
    :cond_18
    :goto_18
    const/4 p0, 0x1

    .line 26
    return p0

    .line 27
    :cond_1a
    const/4 p0, 0x0

    .line 28
    return p0
.end method

.method public static final vuD(Lkofua/IQl;Landroid/graphics/drawable/Drawable;Landroid/graphics/Canvas;)V
    .registers 14

    .line 1
    iget-object v0, p0, Lkofua/IQl;->vuD:Ljava/util/List;

    .line 2
    .line 3
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-eqz v1, :cond_a

    .line 8
    .line 9
    goto/16 :goto_7f

    .line 10
    .line 11
    :cond_a
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    invoke-virtual {p1}, Landroid/graphics/Rect;->isEmpty()Z

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    if-eqz v1, :cond_15

    .line 20
    .line 21
    goto :goto_7f

    .line 22
    :cond_15
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    .line 27
    .line 28
    .line 29
    move-result v2

    .line 30
    iget p0, p0, Lkofua/IQl;->eZX:I

    .line 31
    .line 32
    if-gtz p0, :cond_22

    .line 33
    .line 34
    goto :goto_7f

    .line 35
    :cond_22
    int-to-float v1, v1

    .line 36
    int-to-float p0, p0

    .line 37
    div-float/2addr v1, p0

    .line 38
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    :goto_29
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 43
    .line 44
    .line 45
    move-result v0

    .line 46
    if-eqz v0, :cond_7f

    .line 47
    .line 48
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    check-cast v0, Lkofua/bOg;

    .line 53
    .line 54
    iget-object v3, v0, Lkofua/bOg;->BN:Lkofua/lpg;

    .line 55
    .line 56
    invoke-virtual {v3}, Lkofua/lpg;->BN()Lkofua/KRd;

    .line 57
    .line 58
    .line 59
    move-result-object v3

    .line 60
    sget-object v4, Lkofua/KRd;->FWH:Lkofua/KRd;

    .line 61
    .line 62
    if-ne v3, v4, :cond_40

    .line 63
    .line 64
    goto :goto_29

    .line 65
    :cond_40
    iget v3, p1, Landroid/graphics/Rect;->left:I

    .line 66
    .line 67
    iget-object v4, v0, Lkofua/bOg;->eZX:Lkofua/aFeb;

    .line 68
    .line 69
    iget v4, v4, Lkofua/aFeb;->BN:I

    .line 70
    .line 71
    int-to-float v4, v4

    .line 72
    mul-float/2addr v4, v1

    .line 73
    float-to-int v4, v4

    .line 74
    add-int/2addr v3, v4

    .line 75
    iget-object v4, v0, Lkofua/bOg;->BN:Lkofua/lpg;

    .line 76
    .line 77
    invoke-virtual {v4}, Lkofua/lpg;->vuD()Z

    .line 78
    .line 79
    .line 80
    move-result v4

    .line 81
    if-eqz v4, :cond_64

    .line 82
    .line 83
    int-to-float v3, v3

    .line 84
    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I

    .line 85
    .line 86
    .line 87
    move-result v4

    .line 88
    int-to-float v4, v4

    .line 89
    int-to-float v5, v2

    .line 90
    const/high16 v6, 0x40000000    # 2.0f

    .line 91
    .line 92
    div-float/2addr v5, v6

    .line 93
    iget-object v0, v0, Lkofua/bOg;->BN:Lkofua/lpg;

    .line 94
    .line 95
    iget-object v0, v0, Lkofua/lpg;->trK:Landroid/graphics/Paint;

    .line 96
    .line 97
    invoke-virtual {p2, v3, v4, v5, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 98
    .line 99
    .line 100
    goto :goto_29

    .line 101
    :cond_64
    iget v4, p1, Landroid/graphics/Rect;->left:I

    .line 102
    .line 103
    iget-object v5, v0, Lkofua/bOg;->eZX:Lkofua/aFeb;

    .line 104
    .line 105
    iget v5, v5, Lkofua/aFeb;->jAJ:I

    .line 106
    .line 107
    int-to-float v5, v5

    .line 108
    mul-float/2addr v5, v1

    .line 109
    float-to-int v5, v5

    .line 110
    add-int/2addr v4, v5

    .line 111
    int-to-float v6, v3

    .line 112
    iget v3, p1, Landroid/graphics/Rect;->top:I

    .line 113
    .line 114
    int-to-float v7, v3

    .line 115
    int-to-float v8, v4

    .line 116
    iget v3, p1, Landroid/graphics/Rect;->bottom:I

    .line 117
    .line 118
    int-to-float v9, v3

    .line 119
    iget-object v0, v0, Lkofua/bOg;->BN:Lkofua/lpg;

    .line 120
    .line 121
    iget-object v10, v0, Lkofua/lpg;->trK:Landroid/graphics/Paint;

    .line 122
    .line 123
    move-object v5, p2

    .line 124
    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 125
    .line 126
    .line 127
    goto :goto_29

    .line 128
    :cond_7f
    :goto_7f
    return-void
.end method

.method public static final zHq(Landroid/app/Activity;Lkofua/sEb;Z)Lapp/revanced/bilibili/widget/ControlWidgetLinearLayout;
    .registers 11

    .line 1
    new-instance v0, Lapp/revanced/bilibili/widget/ControlWidgetLinearLayout;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Lapp/revanced/bilibili/widget/ControlWidgetLinearLayout;-><init>(Landroid/content/Context;)V

    .line 4
    .line 5
    .line 6
    const-string v1, "biliroaming_menu_sb_group"

    .line 7
    .line 8
    const-string v2, "id"

    .line 9
    .line 10
    invoke-static {v1, v2}, Lapp/revanced/bilibili/utils/Utils;->kycb(Ljava/lang/String;Ljava/lang/String;)I

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    invoke-virtual {v0, v1}, Landroid/view/View;->setId(I)V

    .line 15
    .line 16
    .line 17
    const/4 v1, 0x0

    .line 18
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 19
    .line 20
    .line 21
    if-eqz p2, :cond_1d

    .line 22
    .line 23
    const/16 v3, 0x2c

    .line 24
    .line 25
    :goto_18
    invoke-static {v3}, Lkofua/QjK;->FWH(I)I

    .line 26
    .line 27
    .line 28
    move-result v3

    .line 29
    goto :goto_20

    .line 30
    :cond_1d
    const/16 v3, 0x28

    .line 31
    .line 32
    goto :goto_18

    .line 33
    :goto_20
    if-eqz p2, :cond_28

    .line 34
    .line 35
    const/16 p2, 0xa

    .line 36
    .line 37
    invoke-static {p2}, Lkofua/QjK;->FWH(I)I

    .line 38
    .line 39
    .line 40
    move-result v1

    .line 41
    :cond_28
    new-instance p2, Landroid/widget/ImageView;

    .line 42
    .line 43
    invoke-direct {p2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 44
    .line 45
    .line 46
    const-string v4, "biliroaming_menu_sb_vote"

    .line 47
    .line 48
    invoke-static {v4, v2}, Lapp/revanced/bilibili/utils/Utils;->kycb(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    .line 50
    .line 51
    move-result v4

    .line 52
    invoke-virtual {p2, v4}, Landroid/view/View;->setId(I)V

    .line 53
    .line 54
    .line 55
    sget-object v4, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    .line 56
    .line 57
    invoke-virtual {p2, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 58
    .line 59
    .line 60
    const-string v5, "biliroaming_ic_sb_vote"

    .line 61
    .line 62
    const-string v6, "drawable"

    .line 63
    .line 64
    invoke-static {v5, v6}, Lapp/revanced/bilibili/utils/Utils;->kycb(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    .line 66
    .line 67
    move-result v5

    .line 68
    invoke-virtual {p2, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 69
    .line 70
    .line 71
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    .line 72
    .line 73
    invoke-direct {v5, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 74
    .line 75
    .line 76
    iput v1, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 77
    .line 78
    invoke-virtual {p2, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 79
    .line 80
    .line 81
    new-instance v5, Lkofua/rS;

    .line 82
    .line 83
    const/4 v7, 0x5

    .line 84
    invoke-direct {v5, v7, p2}, Lkofua/rS;-><init>(ILjava/lang/Object;)V

    .line 85
    .line 86
    .line 87
    invoke-virtual {p2, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 88
    .line 89
    .line 90
    invoke-virtual {v0, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 91
    .line 92
    .line 93
    new-instance p2, Landroid/widget/ImageView;

    .line 94
    .line 95
    invoke-direct {p2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 96
    .line 97
    .line 98
    const-string p0, "biliroaming_menu_sb_create"

    .line 99
    .line 100
    invoke-static {p0, v2}, Lapp/revanced/bilibili/utils/Utils;->kycb(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    .line 102
    .line 103
    move-result p0

    .line 104
    invoke-virtual {p2, p0}, Landroid/view/View;->setId(I)V

    .line 105
    .line 106
    .line 107
    invoke-virtual {p2, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 108
    .line 109
    .line 110
    const-string p0, "biliroaming_ic_sb_logo"

    .line 111
    .line 112
    invoke-static {p0, v6}, Lapp/revanced/bilibili/utils/Utils;->kycb(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    .line 114
    .line 115
    move-result p0

    .line 116
    invoke-virtual {p2, p0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 117
    .line 118
    .line 119
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    .line 120
    .line 121
    invoke-direct {p0, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 122
    .line 123
    .line 124
    iput v1, p0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 125
    .line 126
    invoke-virtual {p2, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    .line 128
    .line 129
    new-instance p0, Lkofua/VDkb;

    .line 130
    .line 131
    const/4 v1, 0x7

    .line 132
    invoke-direct {p0, v1, p2, p1}, Lkofua/VDkb;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 133
    .line 134
    .line 135
    invoke-virtual {p2, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 136
    .line 137
    .line 138
    invoke-virtual {v0, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 139
    .line 140
    .line 141
    return-object v0
.end method
