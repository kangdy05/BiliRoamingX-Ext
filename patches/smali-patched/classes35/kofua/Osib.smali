.class public final synthetic Lkofua/Osib;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic BN:I

.field public final synthetic eZX:Ljava/lang/Object;

.field public final synthetic jAJ:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    .line 2
    iput p1, p0, Lkofua/Osib;->BN:I

    iput-object p2, p0, Lkofua/Osib;->jAJ:Ljava/lang/Object;

    iput-object p3, p0, Lkofua/Osib;->eZX:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lapp/revanced/bilibili/settings/fragments/BackupFragment;Landroid/content/ContentResolver;Landroid/net/Uri;)V
    .registers 4

    .line 1
    const/4 p1, 0x0

    iput p1, p0, Lkofua/Osib;->BN:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lkofua/Osib;->jAJ:Ljava/lang/Object;

    iput-object p3, p0, Lkofua/Osib;->eZX:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 22

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lkofua/Osib;->BN:I

    .line 4
    .line 5
    const/16 v2, 0x3a

    .line 6
    .line 7
    const/16 v3, 0x193

    .line 8
    .line 9
    const/4 v4, 0x4

    .line 10
    const/16 v5, 0xf8

    .line 11
    .line 12
    const/4 v6, 0x2

    .line 13
    const/16 v7, 0xc8

    .line 14
    .line 15
    const/4 v8, -0x1

    .line 16
    const/4 v9, 0x1

    .line 17
    const/4 v10, 0x0

    .line 18
    const/4 v11, 0x0

    .line 19
    packed-switch v1, :pswitch_data_5a4

    .line 20
    .line 21
    .line 22
    iget-object v1, v0, Lkofua/Osib;->jAJ:Ljava/lang/Object;

    .line 23
    .line 24
    check-cast v1, Lapp/revanced/bilibili/settings/fragments/ToolFragment;

    .line 25
    .line 26
    iget-object v0, v0, Lkofua/Osib;->eZX:Ljava/lang/Object;

    .line 27
    .line 28
    check-cast v0, Ljava/util/List;

    .line 29
    .line 30
    sget v2, Lapp/revanced/bilibili/settings/fragments/ToolFragment;->trK:I

    .line 31
    .line 32
    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    new-instance v2, Lkofua/Pgob;

    .line 37
    .line 38
    invoke-direct {v2, v1, v0}, Lkofua/Pgob;-><init>(Landroid/content/Context;Ljava/util/List;)V

    .line 39
    .line 40
    .line 41
    new-instance v3, Landroidx/recyclerview/widget/RecyclerView;

    .line 42
    .line 43
    invoke-direct {v3, v1}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {v3, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 47
    .line 48
    .line 49
    new-instance v5, Landroidx/recyclerview/widget/LinearLayoutManager;

    .line 50
    .line 51
    invoke-direct {v5, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {v3, v5}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 55
    .line 56
    .line 57
    const-string v5, "getItemAnimator"

    .line 58
    .line 59
    new-array v7, v10, [Ljava/lang/Object;

    .line 60
    .line 61
    invoke-static {v7, v10}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    move-result-object v7

    .line 65
    invoke-static {v3, v5, v7}, Lkofua/heZ;->BN(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v5

    .line 69
    if-eqz v5, :cond_55

    .line 70
    .line 71
    :try_start_46
    const-string v7, "setSupportsChangeAnimations"

    .line 72
    .line 73
    sget-object v10, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 74
    .line 75
    filled-new-array {v10}, [Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object v10

    .line 79
    invoke-static {v10, v9}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-result-object v10

    .line 83
    invoke-static {v5, v7, v10}, Lkofua/heZ;->BN(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_55
    .catchall {:try_start_46 .. :try_end_55} :catchall_55

    .line 84
    .line 85
    .line 86
    :catchall_55
    :cond_55
    invoke-virtual {v3, v9}, Landroidx/recyclerview/widget/RecyclerView;->setClipToPadding(Z)V

    .line 87
    .line 88
    .line 89
    invoke-static {v4}, Lkofua/QjK;->FWH(I)I

    .line 90
    .line 91
    .line 92
    move-result v4

    .line 93
    invoke-virtual {v3}, Landroid/view/View;->getPaddingLeft()I

    .line 94
    .line 95
    .line 96
    move-result v5

    .line 97
    invoke-virtual {v3}, Landroid/view/View;->getPaddingRight()I

    .line 98
    .line 99
    .line 100
    move-result v7

    .line 101
    invoke-virtual {v3}, Landroid/view/View;->getPaddingBottom()I

    .line 102
    .line 103
    .line 104
    move-result v9

    .line 105
    invoke-virtual {v3, v5, v4, v7, v9}, Landroid/view/View;->setPadding(IIII)V

    .line 106
    .line 107
    .line 108
    new-instance v4, Landroid/app/AlertDialog$Builder;

    .line 109
    .line 110
    invoke-direct {v4, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 111
    .line 112
    .line 113
    const-string v1, "biliroaming_export_cache_video_title"

    .line 114
    .line 115
    invoke-static {v1}, Lapp/revanced/bilibili/utils/Utils;->NNp(Ljava/lang/String;)Ljava/lang/String;

    .line 116
    .line 117
    .line 118
    move-result-object v1

    .line 119
    invoke-virtual {v4, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 120
    .line 121
    .line 122
    move-result-object v1

    .line 123
    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 124
    .line 125
    .line 126
    move-result-object v1

    .line 127
    const-string v3, "biliroaming_export"

    .line 128
    .line 129
    invoke-static {v3}, Lapp/revanced/bilibili/utils/Utils;->NNp(Ljava/lang/String;)Ljava/lang/String;

    .line 130
    .line 131
    .line 132
    move-result-object v3

    .line 133
    new-instance v4, Lkofua/strb;

    .line 134
    .line 135
    const/16 v5, 0x8

    .line 136
    .line 137
    invoke-direct {v4, v5, v0}, Lkofua/strb;-><init>(ILjava/lang/Object;)V

    .line 138
    .line 139
    .line 140
    invoke-virtual {v1, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 141
    .line 142
    .line 143
    move-result-object v0

    .line 144
    const-string v1, "biliroaming_select_or_cancel_all"

    .line 145
    .line 146
    invoke-static {v1}, Lapp/revanced/bilibili/utils/Utils;->NNp(Ljava/lang/String;)Ljava/lang/String;

    .line 147
    .line 148
    .line 149
    move-result-object v1

    .line 150
    invoke-virtual {v0, v1, v11}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 151
    .line 152
    .line 153
    move-result-object v0

    .line 154
    const/high16 v1, 0x1040000

    .line 155
    .line 156
    invoke-virtual {v0, v1, v11}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 157
    .line 158
    .line 159
    move-result-object v0

    .line 160
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    .line 161
    .line 162
    .line 163
    move-result-object v0

    .line 164
    invoke-static {v0, v8}, Lkofua/QjK;->vuD(Landroid/app/Dialog;I)V

    .line 165
    .line 166
    .line 167
    new-instance v1, Lkofua/jUs;

    .line 168
    .line 169
    invoke-direct {v1, v0, v2, v6}, Lkofua/jUs;-><init>(Landroid/app/AlertDialog;Ljava/lang/Object;I)V

    .line 170
    .line 171
    .line 172
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 173
    .line 174
    .line 175
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 176
    .line 177
    .line 178
    return-void

    .line 179
    :pswitch_b2
    iget-object v1, v0, Lkofua/Osib;->jAJ:Ljava/lang/Object;

    .line 180
    .line 181
    check-cast v1, Lkofua/bOg;

    invoke-static {v1}, Lapp/revanced/bilibili/ext/AiSponsorBlockHook;->handleLocalSegmentVote(Lkofua/bOg;)Z

    move-result v2

    if-eqz v2, :cond_ext_vote_1

    return-void

    :cond_ext_vote_1
    .line 182
    .line 183
    iget-object v0, v0, Lkofua/Osib;->eZX:Ljava/lang/Object;

    .line 184
    .line 185
    check-cast v0, Lkofua/lpg;

    .line 186
    .line 187
    sget-object v2, Lkofua/bRrb;->BN:Ljava/util/Map;

    .line 188
    .line 189
    const-string v2, "biliroaming_sb_change_category_net_error"

    .line 190
    .line 191
    invoke-static {}, Lkofua/vJB;->eZX()Ljava/lang/String;

    .line 192
    .line 193
    .line 194
    move-result-object v4

    .line 195
    const-string v6, "UTF-8"

    .line 196
    .line 197
    invoke-static {v4, v6}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 198
    .line 199
    .line 200
    move-result-object v4

    .line 201
    invoke-static {}, Lkofua/bRrb;->BN()Ljava/lang/String;

    .line 202
    .line 203
    .line 204
    move-result-object v6

    .line 205
    iget-object v1, v1, Lkofua/bOg;->vuD:Ljava/lang/String;

    .line 206
    .line 207
    iget-object v0, v0, Lkofua/lpg;->BN:Ljava/lang/String;

    .line 208
    .line 209
    new-instance v9, Ljava/lang/StringBuilder;

    .line 210
    .line 211
    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    .line 212
    .line 213
    .line 214
    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 215
    .line 216
    .line 217
    const-string v6, "/api/voteOnSponsorTime?userID="

    .line 218
    .line 219
    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 220
    .line 221
    .line 222
    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 223
    .line 224
    .line 225
    const-string v4, "&UUID="

    .line 226
    .line 227
    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 228
    .line 229
    .line 230
    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 231
    .line 232
    .line 233
    const-string v1, "&category="

    .line 234
    .line 235
    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 236
    .line 237
    .line 238
    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 239
    .line 240
    .line 241
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 242
    .line 243
    .line 244
    move-result-object v0

    .line 245
    sget-object v1, Lkofua/bRrb;->BN:Ljava/util/Map;

    .line 246
    .line 247
    invoke-static {v0, v11, v1, v11, v5}, Lkofua/Ljd;->MEl(Ljava/lang/String;Lkofua/VZlb;Ljava/util/Map;Ljava/lang/String;I)Lkofua/nON;

    .line 248
    .line 249
    .line 250
    move-result-object v0

    .line 251
    iget-object v1, v0, Lkofua/nON;->vuD:Ljava/lang/Throwable;

    .line 252
    .line 253
    if-nez v1, :cond_149

    .line 254
    .line 255
    iget v1, v0, Lkofua/nON;->jAJ:I

    .line 256
    .line 257
    if-eq v1, v7, :cond_126

    .line 258
    .line 259
    if-eq v1, v3, :cond_11a

    .line 260
    .line 261
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 262
    .line 263
    .line 264
    move-result-object v1

    .line 265
    iget-object v3, v0, Lkofua/nON;->eZX:Ljava/lang/String;

    .line 266
    .line 267
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 268
    .line 269
    .line 270
    move-result v4

    .line 271
    if-nez v4, :cond_112

    .line 272
    .line 273
    iget-object v3, v0, Lkofua/nON;->kycb:Ljava/lang/String;

    .line 274
    .line 275
    :cond_112
    filled-new-array {v1, v3}, [Ljava/lang/Object;

    .line 276
    .line 277
    .line 278
    move-result-object v0

    .line 279
    invoke-static {v2, v0}, Lapp/revanced/bilibili/utils/Toasts;->eZX(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 280
    .line 281
    .line 282
    goto :goto_164

    .line 283
    :cond_11a
    const-string v1, "biliroaming_sb_change_category_forbidden"

    .line 284
    .line 285
    iget-object v0, v0, Lkofua/nON;->kycb:Ljava/lang/String;

    .line 286
    .line 287
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 288
    .line 289
    .line 290
    move-result-object v0

    .line 291
    invoke-static {v1, v0}, Lapp/revanced/bilibili/utils/Toasts;->eZX(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 292
    .line 293
    .line 294
    goto :goto_164

    .line 295
    :cond_126
    const-string v0, "biliroaming_sb_change_category_success"

    .line 296
    .line 297
    new-array v1, v10, [Ljava/lang/Object;

    .line 298
    .line 299
    invoke-static {v0, v1}, Lapp/revanced/bilibili/utils/Toasts;->NNp(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 300
    .line 301
    .line 302
    sget-object v0, Lkofua/kYe;->BN:Ljava/util/concurrent/ConcurrentHashMap;

    .line 303
    .line 304
    invoke-static {}, Lkofua/kYe;->NNp()I

    .line 305
    .line 306
    .line 307
    move-result v1

    .line 308
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 309
    .line 310
    .line 311
    move-result-object v1

    .line 312
    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 313
    .line 314
    .line 315
    move-result-object v0

    .line 316
    check-cast v0, Lkofua/IQl;

    .line 317
    .line 318
    if-eqz v0, :cond_164

    .line 319
    .line 320
    iget-wide v1, v0, Lkofua/IQl;->BN:J

    .line 321
    .line 322
    iget-wide v3, v0, Lkofua/IQl;->jAJ:J

    .line 323
    .line 324
    iget v0, v0, Lkofua/IQl;->eZX:I

    .line 325
    .line 326
    invoke-static {v1, v2, v3, v4, v0}, Lkofua/kYe;->kycb(JJI)V

    .line 327
    .line 328
    .line 329
    goto :goto_164

    .line 330
    :cond_149
    instance-of v0, v1, Ljava/net/SocketTimeoutException;

    .line 331
    .line 332
    if-eqz v0, :cond_155

    .line 333
    .line 334
    const-string v0, "biliroaming_sb_change_category_timeout"

    .line 335
    .line 336
    new-array v1, v10, [Ljava/lang/Object;

    .line 337
    .line 338
    invoke-static {v0, v1}, Lapp/revanced/bilibili/utils/Toasts;->eZX(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 339
    .line 340
    .line 341
    goto :goto_164

    .line 342
    :cond_155
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 343
    .line 344
    .line 345
    move-result-object v0

    .line 346
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 347
    .line 348
    .line 349
    move-result-object v1

    .line 350
    filled-new-array {v0, v1}, [Ljava/lang/Object;

    .line 351
    .line 352
    .line 353
    move-result-object v0

    .line 354
    invoke-static {v2, v0}, Lapp/revanced/bilibili/utils/Toasts;->eZX(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 355
    .line 356
    .line 357
    :cond_164
    :goto_164
    return-void

    .line 358
    :pswitch_165
    iget-object v1, v0, Lkofua/Osib;->jAJ:Ljava/lang/Object;

    .line 359
    .line 360
    check-cast v1, Lkofua/bOg;

    invoke-static {v1}, Lapp/revanced/bilibili/ext/AiSponsorBlockHook;->handleLocalSegmentVote(Lkofua/bOg;)Z

    move-result v2

    if-eqz v2, :cond_ext_vote_2

    return-void

    :cond_ext_vote_2
    .line 361
    .line 362
    iget-object v0, v0, Lkofua/Osib;->eZX:Ljava/lang/Object;

    .line 363
    .line 364
    check-cast v0, Lkofua/kcK;

    .line 365
    .line 366
    sget-object v2, Lkofua/bRrb;->BN:Ljava/util/Map;

    .line 367
    .line 368
    const-string v2, "biliroaming_sb_vote_net_error"

    .line 369
    .line 370
    invoke-static {}, Lkofua/vJB;->eZX()Ljava/lang/String;

    .line 371
    .line 372
    .line 373
    move-result-object v4

    .line 374
    const-string v6, "UTF-8"

    .line 375
    .line 376
    invoke-static {v4, v6}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 377
    .line 378
    .line 379
    move-result-object v4

    .line 380
    invoke-static {}, Lkofua/bRrb;->BN()Ljava/lang/String;

    .line 381
    .line 382
    .line 383
    move-result-object v6

    .line 384
    iget-object v1, v1, Lkofua/bOg;->vuD:Ljava/lang/String;

    .line 385
    .line 386
    iget v0, v0, Lkofua/kcK;->jAJ:I

    .line 387
    .line 388
    new-instance v9, Ljava/lang/StringBuilder;

    .line 389
    .line 390
    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    .line 391
    .line 392
    .line 393
    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 394
    .line 395
    .line 396
    const-string v6, "/api/voteOnSponsorTime?userID="

    .line 397
    .line 398
    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 399
    .line 400
    .line 401
    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 402
    .line 403
    .line 404
    const-string v4, "&UUID="

    .line 405
    .line 406
    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 407
    .line 408
    .line 409
    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 410
    .line 411
    .line 412
    const-string v1, "&type="

    .line 413
    .line 414
    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 415
    .line 416
    .line 417
    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 418
    .line 419
    .line 420
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 421
    .line 422
    .line 423
    move-result-object v0

    .line 424
    sget-object v1, Lkofua/bRrb;->BN:Ljava/util/Map;

    .line 425
    .line 426
    invoke-static {v0, v11, v1, v11, v5}, Lkofua/Ljd;->MEl(Ljava/lang/String;Lkofua/VZlb;Ljava/util/Map;Ljava/lang/String;I)Lkofua/nON;

    .line 427
    .line 428
    .line 429
    move-result-object v0

    .line 430
    iget-object v1, v0, Lkofua/nON;->vuD:Ljava/lang/Throwable;

    .line 431
    .line 432
    if-nez v1, :cond_1fc

    .line 433
    .line 434
    iget v1, v0, Lkofua/nON;->jAJ:I

    .line 435
    .line 436
    if-eq v1, v7, :cond_1d9

    .line 437
    .line 438
    if-eq v1, v3, :cond_1cd

    .line 439
    .line 440
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 441
    .line 442
    .line 443
    move-result-object v1

    .line 444
    iget-object v3, v0, Lkofua/nON;->eZX:Ljava/lang/String;

    .line 445
    .line 446
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 447
    .line 448
    .line 449
    move-result v4

    .line 450
    if-nez v4, :cond_1c5

    .line 451
    .line 452
    iget-object v3, v0, Lkofua/nON;->kycb:Ljava/lang/String;

    .line 453
    .line 454
    :cond_1c5
    filled-new-array {v1, v3}, [Ljava/lang/Object;

    .line 455
    .line 456
    .line 457
    move-result-object v0

    .line 458
    invoke-static {v2, v0}, Lapp/revanced/bilibili/utils/Toasts;->eZX(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 459
    .line 460
    .line 461
    goto :goto_217

    .line 462
    :cond_1cd
    const-string v1, "biliroaming_sb_vote_forbidden"

    .line 463
    .line 464
    iget-object v0, v0, Lkofua/nON;->kycb:Ljava/lang/String;

    .line 465
    .line 466
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 467
    .line 468
    .line 469
    move-result-object v0

    .line 470
    invoke-static {v1, v0}, Lapp/revanced/bilibili/utils/Toasts;->eZX(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 471
    .line 472
    .line 473
    goto :goto_217

    .line 474
    :cond_1d9
    const-string v0, "biliroaming_sb_vote_success"

    .line 475
    .line 476
    new-array v1, v10, [Ljava/lang/Object;

    .line 477
    .line 478
    invoke-static {v0, v1}, Lapp/revanced/bilibili/utils/Toasts;->NNp(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 479
    .line 480
    .line 481
    sget-object v0, Lkofua/kYe;->BN:Ljava/util/concurrent/ConcurrentHashMap;

    .line 482
    .line 483
    invoke-static {}, Lkofua/kYe;->NNp()I

    .line 484
    .line 485
    .line 486
    move-result v1

    .line 487
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 488
    .line 489
    .line 490
    move-result-object v1

    .line 491
    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 492
    .line 493
    .line 494
    move-result-object v0

    .line 495
    check-cast v0, Lkofua/IQl;

    .line 496
    .line 497
    if-eqz v0, :cond_217

    .line 498
    .line 499
    iget-wide v1, v0, Lkofua/IQl;->BN:J

    .line 500
    .line 501
    iget-wide v3, v0, Lkofua/IQl;->jAJ:J

    .line 502
    .line 503
    iget v0, v0, Lkofua/IQl;->eZX:I

    .line 504
    .line 505
    invoke-static {v1, v2, v3, v4, v0}, Lkofua/kYe;->kycb(JJI)V

    .line 506
    .line 507
    .line 508
    goto :goto_217

    .line 509
    :cond_1fc
    instance-of v0, v1, Ljava/net/SocketTimeoutException;

    .line 510
    .line 511
    if-eqz v0, :cond_208

    .line 512
    .line 513
    const-string v0, "biliroaming_sb_vote_timeout"

    .line 514
    .line 515
    new-array v1, v10, [Ljava/lang/Object;

    .line 516
    .line 517
    invoke-static {v0, v1}, Lapp/revanced/bilibili/utils/Toasts;->eZX(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 518
    .line 519
    .line 520
    goto :goto_217

    .line 521
    :cond_208
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 522
    .line 523
    .line 524
    move-result-object v0

    .line 525
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 526
    .line 527
    .line 528
    move-result-object v1

    .line 529
    filled-new-array {v0, v1}, [Ljava/lang/Object;

    .line 530
    .line 531
    .line 532
    move-result-object v0

    .line 533
    invoke-static {v2, v0}, Lapp/revanced/bilibili/utils/Toasts;->eZX(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 534
    .line 535
    .line 536
    :cond_217
    :goto_217
    return-void

    .line 537
    :pswitch_218
    iget-object v1, v0, Lkofua/Osib;->jAJ:Ljava/lang/Object;

    .line 538
    .line 539
    check-cast v1, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;

    .line 540
    .line 541
    iget-object v0, v0, Lkofua/Osib;->eZX:Ljava/lang/Object;

    .line 542
    .line 543
    check-cast v0, Landroidx/preference/Preference;

    .line 544
    .line 545
    sget v2, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->GMY:I

    .line 546
    .line 547
    sget-object v2, Lkofua/bRrb;->BN:Ljava/util/Map;

    .line 548
    .line 549
    invoke-static {}, Lkofua/vJB;->eZX()Ljava/lang/String;

    .line 550
    .line 551
    .line 552
    move-result-object v2

    .line 553
    invoke-static {}, Lkofua/bRrb;->BN()Ljava/lang/String;

    .line 554
    .line 555
    .line 556
    move-result-object v3

    .line 557
    new-instance v5, Ljava/lang/StringBuilder;

    .line 558
    .line 559
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 560
    .line 561
    .line 562
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 563
    .line 564
    .line 565
    const-string v3, "/api/userInfo"

    .line 566
    .line 567
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 568
    .line 569
    .line 570
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 571
    .line 572
    .line 573
    move-result-object v12

    .line 574
    sget-object v13, Lkofua/bRrb;->BN:Ljava/util/Map;

    .line 575
    .line 576
    const-string v3, "userID"

    .line 577
    .line 578
    new-instance v5, Lkofua/Jcmb;

    .line 579
    .line 580
    invoke-direct {v5, v3, v2}, Lkofua/Jcmb;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 581
    .line 582
    .line 583
    const-string v2, "values"

    .line 584
    .line 585
    const-string v14, "userID"

    .line 586
    .line 587
    const-string v15, "userName"

    .line 588
    .line 589
    const-string v16, "reputation"

    .line 590
    .line 591
    const-string v17, "segmentCount"

    .line 592
    .line 593
    const-string v18, "ignoredSegmentCount"

    .line 594
    .line 595
    const-string v19, "viewCount"

    .line 596
    .line 597
    const-string v20, "minutesSaved"

    .line 598
    .line 599
    filled-new-array/range {v14 .. v20}, [Ljava/lang/String;

    .line 600
    .line 601
    .line 602
    move-result-object v3

    .line 603
    invoke-static {v3}, Lkofua/paE;->vOX([Ljava/lang/Object;)Ljava/util/List;

    .line 604
    .line 605
    .line 606
    move-result-object v3

    .line 607
    invoke-static {}, Lkofua/QjK;->zHq()Lkofua/sRR;

    .line 608
    .line 609
    .line 610
    move-result-object v6

    .line 611
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 612
    .line 613
    .line 614
    new-instance v8, Lkofua/wgvb;

    .line 615
    .line 616
    sget-object v9, Lkofua/DQgb;->BN:Lkofua/DQgb;

    .line 617
    .line 618
    invoke-direct {v8, v9}, Lkofua/wgvb;-><init>(Lkofua/JHC;)V

    .line 619
    .line 620
    .line 621
    invoke-virtual {v6, v8, v3}, Lkofua/sRR;->jAJ(Lkofua/JHC;Ljava/lang/Object;)Ljava/lang/String;

    .line 622
    .line 623
    .line 624
    move-result-object v3

    .line 625
    new-instance v6, Lkofua/Jcmb;

    .line 626
    .line 627
    invoke-direct {v6, v2, v3}, Lkofua/Jcmb;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 628
    .line 629
    .line 630
    filled-new-array {v5, v6}, [Lkofua/Jcmb;

    .line 631
    .line 632
    .line 633
    move-result-object v2

    .line 634
    invoke-static {v2}, Lkofua/sieb;->fVub([Lkofua/Jcmb;)Ljava/util/Map;

    .line 635
    .line 636
    .line 637
    move-result-object v14

    .line 638
    const/16 v16, 0x0

    .line 639
    .line 640
    const/16 v17, 0xf8

    .line 641
    .line 642
    const/4 v15, 0x0

    .line 643
    invoke-static/range {v12 .. v17}, Lkofua/Ljd;->zHq(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;II)Lkofua/nON;

    .line 644
    .line 645
    .line 646
    move-result-object v2

    .line 647
    iget v3, v2, Lkofua/nON;->jAJ:I

    .line 648
    .line 649
    if-ne v3, v7, :cond_28d

    .line 650
    .line 651
    iget-object v2, v2, Lkofua/nON;->BN:Ljava/lang/String;

    .line 652
    .line 653
    goto :goto_28e

    .line 654
    :cond_28d
    move-object v2, v11

    .line 655
    :goto_28e
    if-eqz v2, :cond_2a6

    .line 656
    .line 657
    :try_start_290
    invoke-static {}, Lkofua/QjK;->zHq()Lkofua/sRR;

    .line 658
    .line 659
    .line 660
    move-result-object v3

    .line 661
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 662
    .line 663
    .line 664
    sget-object v5, Lkofua/bFT;->Companion:Lkofua/Lts;

    .line 665
    .line 666
    invoke-virtual {v5}, Lkofua/Lts;->serializer()Lkofua/JHC;

    .line 667
    .line 668
    .line 669
    move-result-object v5

    .line 670
    check-cast v5, Lkofua/JHC;

    .line 671
    .line 672
    invoke-virtual {v3, v2, v5}, Lkofua/sRR;->BN(Ljava/lang/String;Lkofua/JHC;)Ljava/lang/Object;

    .line 673
    .line 674
    .line 675
    move-result-object v2

    .line 676
    check-cast v2, Lkofua/bFT;
    :try_end_2a5
    .catchall {:try_start_290 .. :try_end_2a5} :catchall_2a6

    .line 677
    .line 678
    move-object v11, v2

    .line 679
    :catchall_2a6
    :cond_2a6
    new-instance v2, Lkofua/OIi;

    .line 680
    .line 681
    invoke-direct {v2, v1, v0, v11, v4}, Lkofua/OIi;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 682
    .line 683
    .line 684
    invoke-static {v2}, Lapp/revanced/bilibili/utils/Utils;->strb(Ljava/lang/Runnable;)V

    .line 685
    .line 686
    .line 687
    return-void

    .line 688
    :pswitch_2af
    iget-object v1, v0, Lkofua/Osib;->jAJ:Ljava/lang/Object;

    .line 689
    .line 690
    check-cast v1, Landroid/widget/EditText;

    .line 691
    .line 692
    iget-object v0, v0, Lkofua/Osib;->eZX:Ljava/lang/Object;

    .line 693
    .line 694
    check-cast v0, Landroidx/preference/Preference;

    .line 695
    .line 696
    sget v2, Lapp/revanced/bilibili/settings/fragments/SponsorBlockFragment;->GMY:I

    .line 697
    .line 698
    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    .line 699
    .line 700
    .line 701
    move-result-object v1

    .line 702
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 703
    .line 704
    .line 705
    move-result-object v1

    .line 706
    invoke-static {v1}, Lkofua/NFk;->Zek(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 707
    .line 708
    .line 709
    move-result-object v1

    .line 710
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 711
    .line 712
    .line 713
    move-result-object v1

    .line 714
    sget-object v2, Lkofua/bRrb;->BN:Ljava/util/Map;

    .line 715
    .line 716
    const-string v2, "biliroaming_sb_stats_username_change_error"

    .line 717
    .line 718
    invoke-static {}, Lkofua/vJB;->eZX()Ljava/lang/String;

    .line 719
    .line 720
    .line 721
    move-result-object v3

    .line 722
    const-string v4, "UTF-8"

    .line 723
    .line 724
    invoke-static {v3, v4}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 725
    .line 726
    .line 727
    move-result-object v3

    .line 728
    invoke-static {}, Lkofua/bRrb;->BN()Ljava/lang/String;

    .line 729
    .line 730
    .line 731
    move-result-object v9

    .line 732
    invoke-static {v1, v4}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 733
    .line 734
    .line 735
    move-result-object v4

    .line 736
    new-instance v10, Ljava/lang/StringBuilder;

    .line 737
    .line 738
    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    .line 739
    .line 740
    .line 741
    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 742
    .line 743
    .line 744
    const-string v9, "/api/setUsername?userID="

    .line 745
    .line 746
    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 747
    .line 748
    .line 749
    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 750
    .line 751
    .line 752
    const-string v3, "&username="

    .line 753
    .line 754
    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 755
    .line 756
    .line 757
    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 758
    .line 759
    .line 760
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 761
    .line 762
    .line 763
    move-result-object v3

    .line 764
    sget-object v4, Lkofua/bRrb;->BN:Ljava/util/Map;

    .line 765
    .line 766
    invoke-static {v3, v11, v4, v11, v5}, Lkofua/Ljd;->MEl(Ljava/lang/String;Lkofua/VZlb;Ljava/util/Map;Ljava/lang/String;I)Lkofua/nON;

    .line 767
    .line 768
    .line 769
    move-result-object v3

    .line 770
    iget-object v4, v3, Lkofua/nON;->vuD:Ljava/lang/Throwable;

    .line 771
    .line 772
    iget v5, v3, Lkofua/nON;->jAJ:I

    .line 773
    .line 774
    if-ne v5, v7, :cond_308

    .line 775
    .line 776
    goto :goto_339

    .line 777
    :cond_308
    if-eqz v4, :cond_31f

    .line 778
    .line 779
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 780
    .line 781
    .line 782
    move-result-object v3

    .line 783
    invoke-virtual {v4}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 784
    .line 785
    .line 786
    move-result-object v4

    .line 787
    filled-new-array {v3, v4}, [Ljava/lang/Object;

    .line 788
    .line 789
    .line 790
    move-result-object v3

    .line 791
    invoke-static {v3, v6}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 792
    .line 793
    .line 794
    move-result-object v3

    .line 795
    invoke-static {v2, v3}, Lapp/revanced/bilibili/utils/Utils;->FWH(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 796
    .line 797
    .line 798
    move-result-object v11

    .line 799
    goto :goto_339

    .line 800
    :cond_31f
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 801
    .line 802
    .line 803
    move-result-object v4

    .line 804
    iget-object v5, v3, Lkofua/nON;->eZX:Ljava/lang/String;

    .line 805
    .line 806
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    .line 807
    .line 808
    .line 809
    move-result v7

    .line 810
    if-nez v7, :cond_32d

    .line 811
    .line 812
    iget-object v5, v3, Lkofua/nON;->kycb:Ljava/lang/String;

    .line 813
    .line 814
    :cond_32d
    filled-new-array {v4, v5}, [Ljava/lang/Object;

    .line 815
    .line 816
    .line 817
    move-result-object v3

    .line 818
    invoke-static {v3, v6}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 819
    .line 820
    .line 821
    move-result-object v3

    .line 822
    invoke-static {v2, v3}, Lapp/revanced/bilibili/utils/Utils;->FWH(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 823
    .line 824
    .line 825
    move-result-object v11

    .line 826
    :goto_339
    new-instance v2, Lkofua/OIi;

    .line 827
    .line 828
    const/4 v3, 0x5

    .line 829
    invoke-direct {v2, v11, v0, v1, v3}, Lkofua/OIi;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 830
    .line 831
    .line 832
    invoke-static {v2}, Lapp/revanced/bilibili/utils/Utils;->strb(Ljava/lang/Runnable;)V

    .line 833
    .line 834
    .line 835
    return-void

    .line 836
    :pswitch_343
    iget-object v1, v0, Lkofua/Osib;->jAJ:Ljava/lang/Object;

    .line 837
    .line 838
    check-cast v1, Landroidx/preference/PreferenceCategory;

    .line 839
    .line 840
    iget-object v0, v0, Lkofua/Osib;->eZX:Ljava/lang/Object;

    .line 841
    .line 842
    check-cast v0, Ljava/util/ArrayList;

    .line 843
    .line 844
    invoke-virtual {v1}, Landroidx/preference/PreferenceCategory;->removeAll()V

    .line 845
    .line 846
    .line 847
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 848
    .line 849
    .line 850
    move-result v2

    .line 851
    :goto_352
    if-ge v10, v2, :cond_360

    .line 852
    .line 853
    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 854
    .line 855
    .line 856
    move-result-object v3

    .line 857
    add-int/lit8 v10, v10, 0x1

    .line 858
    .line 859
    check-cast v3, Landroidx/preference/Preference;

    .line 860
    .line 861
    invoke-virtual {v1, v3}, Landroidx/preference/PreferenceCategory;->addPreference(Landroidx/preference/Preference;)Z

    .line 862
    .line 863
    .line 864
    goto :goto_352

    .line 865
    :cond_360
    return-void

    .line 866
    :pswitch_361
    iget-object v1, v0, Lkofua/Osib;->jAJ:Ljava/lang/Object;

    .line 867
    .line 868
    move-object v13, v1

    .line 869
    check-cast v13, Lkofua/bAp;

    .line 870
    .line 871
    iget-object v0, v0, Lkofua/Osib;->eZX:Ljava/lang/Object;

    .line 872
    .line 873
    move-object v1, v0

    .line 874
    check-cast v1, Ljava/net/Socket;

    .line 875
    .line 876
    new-instance v3, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 877
    .line 878
    invoke-direct {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    .line 879
    .line 880
    .line 881
    :try_start_370
    invoke-virtual {v13}, Lkofua/bAp;->NNp()I

    .line 882
    .line 883
    .line 884
    move-result v0

    .line 885
    invoke-virtual {v1, v0}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 886
    .line 887
    .line 888
    new-instance v0, Ljava/io/BufferedInputStream;

    .line 889
    .line 890
    invoke-virtual {v1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    .line 891
    .line 892
    .line 893
    move-result-object v4

    .line 894
    invoke-direct {v0, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 895
    .line 896
    .line 897
    new-instance v4, Ljava/lang/StringBuilder;

    .line 898
    .line 899
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 900
    .line 901
    .line 902
    :goto_385
    const-string v5, "\r\n\r\n"

    .line 903
    .line 904
    invoke-static {v4, v5}, Lkofua/NFk;->Cuc(Ljava/lang/CharSequence;Ljava/lang/String;)Z

    .line 905
    .line 906
    .line 907
    move-result v5

    .line 908
    const/16 v7, 0x4000

    .line 909
    .line 910
    if-nez v5, :cond_3b9

    .line 911
    .line 912
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    .line 913
    .line 914
    .line 915
    move-result v5

    .line 916
    if-ge v5, v7, :cond_3b3

    .line 917
    .line 918
    invoke-virtual {v13}, Lkofua/bAp;->NNp()I

    .line 919
    .line 920
    .line 921
    move-result v5

    .line 922
    invoke-virtual {v1, v5}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 923
    .line 924
    .line 925
    invoke-virtual {v0}, Ljava/io/BufferedInputStream;->read()I

    .line 926
    .line 927
    .line 928
    move-result v5

    .line 929
    if-ltz v5, :cond_3ad

    .line 930
    .line 931
    int-to-char v5, v5

    .line 932
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 933
    .line 934
    .line 935
    goto :goto_385

    .line 936
    :catchall_3a7
    move-exception v0

    .line 937
    goto/16 :goto_4ec

    .line 938
    .line 939
    :catch_3aa
    move-exception v0

    .line 940
    goto/16 :goto_4c3

    .line 941
    .line 942
    :cond_3ad
    new-instance v0, Lkofua/oRj;

    .line 943
    .line 944
    invoke-direct {v0, v6}, Lkofua/oRj;-><init>(I)V

    .line 945
    .line 946
    .line 947
    throw v0

    .line 948
    :cond_3b3
    new-instance v0, Lkofua/oRj;

    .line 949
    .line 950
    invoke-direct {v0, v6}, Lkofua/oRj;-><init>(I)V

    .line 951
    .line 952
    .line 953
    throw v0

    .line 954
    :cond_3b9
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 955
    .line 956
    .line 957
    move-result-object v4

    .line 958
    const-string v5, "\r\n"

    .line 959
    .line 960
    invoke-static {v4, v5}, Lkofua/NFk;->Se(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 961
    .line 962
    .line 963
    move-result-object v4

    .line 964
    new-array v5, v9, [C

    .line 965
    .line 966
    const/16 v8, 0x20

    .line 967
    .line 968
    aput-char v8, v5, v10

    .line 969
    .line 970
    const/4 v8, 0x6

    .line 971
    invoke-static {v4, v5, v10, v8}, Lkofua/NFk;->zSp(Ljava/lang/CharSequence;[CII)Ljava/util/List;

    .line 972
    .line 973
    .line 974
    move-result-object v4

    .line 975
    invoke-interface {v4}, Ljava/util/List;->size()I

    .line 976
    .line 977
    .line 978
    move-result v5

    .line 979
    const/4 v12, 0x3

    .line 980
    if-ne v5, v12, :cond_4bd

    .line 981
    .line 982
    invoke-interface {v4, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 983
    .line 984
    .line 985
    move-result-object v5

    .line 986
    const-string v12, "CONNECT"

    .line 987
    .line 988
    invoke-static {v5, v12}, Lkofua/dfA;->kycb(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 989
    .line 990
    .line 991
    move-result v5

    .line 992
    if-eqz v5, :cond_4bd

    .line 993
    .line 994
    invoke-interface {v4, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 995
    .line 996
    .line 997
    move-result-object v4

    .line 998
    check-cast v4, Ljava/lang/String;

    .line 999
    .line 1000
    invoke-static {v4, v2}, Lkofua/NFk;->fUY(Ljava/lang/String;C)Ljava/lang/String;

    .line 1001
    .line 1002
    .line 1003
    move-result-object v5

    .line 1004
    invoke-static {v5}, Lkofua/NFk;->yUeb(Ljava/lang/String;)Ljava/lang/String;

    .line 1005
    .line 1006
    .line 1007
    move-result-object v5

    .line 1008
    invoke-static {v4, v2}, Lkofua/NFk;->Ogvb(Ljava/lang/String;C)Ljava/lang/String;

    .line 1009
    .line 1010
    .line 1011
    move-result-object v2

    .line 1012
    invoke-static {v2}, Lkofua/ICN;->kwj(Ljava/lang/String;)Ljava/lang/Integer;

    .line 1013
    .line 1014
    .line 1015
    move-result-object v2

    .line 1016
    if-eqz v2, :cond_4b7

    .line 1017
    .line 1018
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 1019
    .line 1020
    .line 1021
    move-result v2

    .line 1022
    sget-object v4, Lkofua/ieS;->BN:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 1023
    .line 1024
    iget-object v4, v13, Lkofua/bAp;->BN:Lkofua/seq;

    .line 1025
    .line 1026
    iget-object v6, v13, Lkofua/bAp;->jAJ:Lkofua/jbf;

    .line 1027
    .line 1028
    iget-object v12, v13, Lkofua/bAp;->eZX:Lkofua/QSb;

    .line 1029
    .line 1030
    invoke-static {v4, v5, v2, v6, v12}, Lkofua/ieS;->BN(Lkofua/seq;Ljava/lang/String;ILkofua/jbf;Lkofua/QSb;)Lkofua/mQG;

    .line 1031
    .line 1032
    .line 1033
    move-result-object v14
    :try_end_409
    .catch Ljava/lang/Exception; {:try_start_370 .. :try_end_409} :catch_3aa
    .catchall {:try_start_370 .. :try_end_409} :catchall_3a7

    .line 1034
    :try_start_409
    iget-object v2, v13, Lkofua/bAp;->FWH:Ljava/lang/Object;

    .line 1035
    .line 1036
    monitor-enter v2
    :try_end_40c
    .catch Ljava/lang/Exception; {:try_start_409 .. :try_end_40c} :catch_439
    .catchall {:try_start_409 .. :try_end_40c} :catchall_435

    .line 1037
    :try_start_40c
    iget-boolean v4, v13, Lkofua/bAp;->uckb:Z

    .line 1038
    .line 1039
    if-eqz v4, :cond_440

    .line 1040
    .line 1041
    invoke-virtual {v14}, Lkofua/mQG;->close()V
    :try_end_413
    .catchall {:try_start_40c .. :try_end_413} :catchall_43d

    .line 1042
    .line 1043
    .line 1044
    :try_start_413
    monitor-exit v2
    :try_end_414
    .catch Ljava/lang/Exception; {:try_start_413 .. :try_end_414} :catch_439
    .catchall {:try_start_413 .. :try_end_414} :catchall_435

    .line 1045
    invoke-virtual {v3, v9}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1046
    .line 1047
    .line 1048
    invoke-virtual {v1}, Ljava/net/Socket;->close()V

    .line 1049
    .line 1050
    .line 1051
    invoke-virtual {v14}, Lkofua/mQG;->close()V

    .line 1052
    .line 1053
    .line 1054
    iget-object v0, v13, Lkofua/bAp;->FWH:Ljava/lang/Object;

    .line 1055
    .line 1056
    monitor-enter v0

    .line 1057
    iget-object v2, v13, Lkofua/bAp;->Xxo:Ljava/util/LinkedHashSet;

    .line 1058
    .line 1059
    invoke-interface {v2, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 1060
    .line 1061
    .line 1062
    iget-object v1, v13, Lkofua/bAp;->Xxo:Ljava/util/LinkedHashSet;

    .line 1063
    .line 1064
    invoke-interface {v1, v14}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 1065
    .line 1066
    .line 1067
    monitor-exit v0

    .line 1068
    :goto_42b
    iget-object v0, v13, Lkofua/bAp;->Nygb:Ljava/util/concurrent/Semaphore;

    .line 1069
    .line 1070
    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 1071
    .line 1072
    .line 1073
    invoke-virtual {v13}, Lkofua/bAp;->eZX()V

    .line 1074
    .line 1075
    .line 1076
    goto/16 :goto_4e9

    .line 1077
    .line 1078
    :catchall_435
    move-exception v0

    .line 1079
    :goto_436
    move-object v11, v14

    .line 1080
    goto/16 :goto_4ec

    .line 1081
    .line 1082
    :catch_439
    move-exception v0

    .line 1083
    move-object v11, v14

    .line 1084
    goto/16 :goto_4c3

    .line 1085
    .line 1086
    :catchall_43d
    move-exception v0

    .line 1087
    goto/16 :goto_4b5

    .line 1088
    .line 1089
    :cond_440
    :try_start_440
    iget-object v4, v13, Lkofua/bAp;->Xxo:Ljava/util/LinkedHashSet;

    .line 1090
    .line 1091
    invoke-interface {v4, v14}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_445
    .catchall {:try_start_440 .. :try_end_445} :catchall_43d

    .line 1092
    .line 1093
    .line 1094
    :try_start_445
    monitor-exit v2

    .line 1095
    invoke-virtual {v1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    .line 1096
    .line 1097
    .line 1098
    move-result-object v15

    .line 1099
    const-string v2, "HTTP/1.1 200 Connection established\r\n\r\n"

    .line 1100
    .line 1101
    sget-object v4, Lkofua/HLv;->eZX:Ljava/nio/charset/Charset;

    .line 1102
    .line 1103
    invoke-virtual {v2, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 1104
    .line 1105
    .line 1106
    move-result-object v2

    .line 1107
    invoke-virtual {v15, v2}, Ljava/io/OutputStream;->write([B)V

    .line 1108
    .line 1109
    .line 1110
    invoke-virtual {v15}, Ljava/io/OutputStream;->flush()V

    .line 1111
    .line 1112
    .line 1113
    iget-object v2, v13, Lkofua/bAp;->zHq:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 1114
    .line 1115
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I
    :try_end_45d
    .catch Ljava/lang/Exception; {:try_start_445 .. :try_end_45d} :catch_439
    .catchall {:try_start_445 .. :try_end_45d} :catchall_435

    .line 1116
    .line 1117
    .line 1118
    :try_start_45d
    sget-object v2, Lkofua/MUM;->jAJ:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 1119
    .line 1120
    new-instance v12, Lkofua/ypg;
    :try_end_461
    .catch Ljava/lang/Exception; {:try_start_45d .. :try_end_461} :catch_4ac
    .catchall {:try_start_45d .. :try_end_461} :catchall_435

    .line 1121
    .line 1122
    move-object/from16 v17, v1

    .line 1123
    .line 1124
    move-object/from16 v16, v3

    .line 1125
    .line 1126
    :try_start_465
    invoke-direct/range {v12 .. v17}, Lkofua/ypg;-><init>(Lkofua/bAp;Lkofua/mQG;Ljava/io/OutputStream;Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/net/Socket;)V
    :try_end_468
    .catch Ljava/lang/Exception; {:try_start_465 .. :try_end_468} :catch_4a8
    .catchall {:try_start_465 .. :try_end_468} :catchall_4a2

    .line 1127
    .line 1128
    .line 1129
    move-object/from16 v3, v16

    .line 1130
    .line 1131
    move-object/from16 v1, v17

    .line 1132
    .line 1133
    :try_start_46c
    invoke-virtual {v2, v12}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_46f
    .catch Ljava/lang/Exception; {:try_start_46c .. :try_end_46f} :catch_4ac
    .catchall {:try_start_46c .. :try_end_46f} :catchall_435

    .line 1134
    .line 1135
    .line 1136
    :try_start_46f
    iget-object v2, v14, Lkofua/mQG;->eZX:Ljava/io/OutputStream;

    .line 1137
    .line 1138
    new-array v4, v7, [B

    .line 1139
    .line 1140
    :goto_473
    invoke-virtual {v13}, Lkofua/bAp;->NNp()I

    .line 1141
    .line 1142
    .line 1143
    move-result v5

    .line 1144
    invoke-virtual {v1, v5}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 1145
    .line 1146
    .line 1147
    invoke-virtual {v0, v4}, Ljava/io/InputStream;->read([B)I

    .line 1148
    .line 1149
    .line 1150
    move-result v5
    :try_end_47e
    .catch Ljava/lang/Exception; {:try_start_46f .. :try_end_47e} :catch_439
    .catchall {:try_start_46f .. :try_end_47e} :catchall_435

    .line 1151
    if-gez v5, :cond_49b

    .line 1152
    .line 1153
    invoke-virtual {v3, v9}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1154
    .line 1155
    .line 1156
    :try_start_483
    invoke-virtual {v1}, Ljava/net/Socket;->close()V
    :try_end_486
    .catchall {:try_start_483 .. :try_end_486} :catchall_486

    .line 1157
    .line 1158
    .line 1159
    :catchall_486
    :try_start_486
    invoke-virtual {v14}, Lkofua/mQG;->close()V
    :try_end_489
    .catchall {:try_start_486 .. :try_end_489} :catchall_489

    .line 1160
    .line 1161
    .line 1162
    :catchall_489
    iget-object v2, v13, Lkofua/bAp;->FWH:Ljava/lang/Object;

    .line 1163
    .line 1164
    monitor-enter v2

    .line 1165
    :try_start_48c
    iget-object v0, v13, Lkofua/bAp;->Xxo:Ljava/util/LinkedHashSet;

    .line 1166
    .line 1167
    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 1168
    .line 1169
    .line 1170
    iget-object v0, v13, Lkofua/bAp;->Xxo:Ljava/util/LinkedHashSet;

    .line 1171
    .line 1172
    invoke-interface {v0, v14}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
    :try_end_496
    .catchall {:try_start_48c .. :try_end_496} :catchall_498

    .line 1173
    .line 1174
    .line 1175
    :cond_496
    :goto_496
    monitor-exit v2

    .line 1176
    goto :goto_42b

    .line 1177
    :catchall_498
    move-exception v0

    .line 1178
    monitor-exit v2

    .line 1179
    throw v0

    .line 1180
    :cond_49b
    :try_start_49b
    invoke-virtual {v2, v4, v10, v5}, Ljava/io/OutputStream;->write([BII)V

    .line 1181
    .line 1182
    .line 1183
    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    .line 1184
    .line 1185
    .line 1186
    goto :goto_473

    .line 1187
    :catchall_4a2
    move-exception v0

    .line 1188
    move-object/from16 v3, v16

    .line 1189
    .line 1190
    move-object/from16 v1, v17

    .line 1191
    .line 1192
    goto :goto_436

    .line 1193
    :catch_4a8
    move-object/from16 v3, v16

    .line 1194
    .line 1195
    move-object/from16 v1, v17

    .line 1196
    .line 1197
    :catch_4ac
    invoke-virtual {v13}, Lkofua/bAp;->eZX()V

    .line 1198
    .line 1199
    .line 1200
    new-instance v0, Lkofua/oRj;

    .line 1201
    .line 1202
    invoke-direct {v0, v8}, Lkofua/oRj;-><init>(I)V

    .line 1203
    .line 1204
    .line 1205
    throw v0

    .line 1206
    :goto_4b5
    monitor-exit v2

    .line 1207
    throw v0
    :try_end_4b7
    .catch Ljava/lang/Exception; {:try_start_49b .. :try_end_4b7} :catch_439
    .catchall {:try_start_49b .. :try_end_4b7} :catchall_435

    .line 1208
    :cond_4b7
    :try_start_4b7
    new-instance v0, Lkofua/oRj;

    .line 1209
    .line 1210
    invoke-direct {v0, v6}, Lkofua/oRj;-><init>(I)V

    .line 1211
    .line 1212
    .line 1213
    throw v0

    .line 1214
    :cond_4bd
    new-instance v0, Lkofua/oRj;

    .line 1215
    .line 1216
    invoke-direct {v0, v6}, Lkofua/oRj;-><init>(I)V

    .line 1217
    .line 1218
    .line 1219
    throw v0
    :try_end_4c3
    .catch Ljava/lang/Exception; {:try_start_4b7 .. :try_end_4c3} :catch_3aa
    .catchall {:try_start_4b7 .. :try_end_4c3} :catchall_3a7

    .line 1220
    :goto_4c3
    :try_start_4c3
    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 1221
    .line 1222
    .line 1223
    move-result v2

    .line 1224
    if-nez v2, :cond_4cc

    .line 1225
    .line 1226
    invoke-virtual {v13, v0}, Lkofua/bAp;->jAJ(Ljava/lang/Exception;)V
    :try_end_4cc
    .catchall {:try_start_4c3 .. :try_end_4cc} :catchall_3a7

    .line 1227
    .line 1228
    .line 1229
    :cond_4cc
    invoke-virtual {v3, v9}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1230
    .line 1231
    .line 1232
    :try_start_4cf
    invoke-virtual {v1}, Ljava/net/Socket;->close()V
    :try_end_4d2
    .catchall {:try_start_4cf .. :try_end_4d2} :catchall_4d2

    .line 1233
    .line 1234
    .line 1235
    :catchall_4d2
    if-eqz v11, :cond_4d7

    .line 1236
    .line 1237
    :try_start_4d4
    invoke-virtual {v11}, Lkofua/mQG;->close()V
    :try_end_4d7
    .catchall {:try_start_4d4 .. :try_end_4d7} :catchall_4d7

    .line 1238
    .line 1239
    .line 1240
    :catchall_4d7
    :cond_4d7
    iget-object v2, v13, Lkofua/bAp;->FWH:Ljava/lang/Object;

    .line 1241
    .line 1242
    monitor-enter v2

    .line 1243
    :try_start_4da
    iget-object v0, v13, Lkofua/bAp;->Xxo:Ljava/util/LinkedHashSet;

    .line 1244
    .line 1245
    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 1246
    .line 1247
    .line 1248
    if-eqz v11, :cond_496

    .line 1249
    .line 1250
    iget-object v0, v13, Lkofua/bAp;->Xxo:Ljava/util/LinkedHashSet;

    .line 1251
    .line 1252
    invoke-interface {v0, v11}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
    :try_end_4e6
    .catchall {:try_start_4da .. :try_end_4e6} :catchall_4e7

    .line 1253
    .line 1254
    .line 1255
    goto :goto_496

    .line 1256
    :catchall_4e7
    move-exception v0

    .line 1257
    goto :goto_4ea

    .line 1258
    :goto_4e9
    return-void

    .line 1259
    :goto_4ea
    monitor-exit v2

    .line 1260
    throw v0

    .line 1261
    :goto_4ec
    invoke-virtual {v3, v9}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1262
    .line 1263
    .line 1264
    :try_start_4ef
    invoke-virtual {v1}, Ljava/net/Socket;->close()V
    :try_end_4f2
    .catchall {:try_start_4ef .. :try_end_4f2} :catchall_4f2

    .line 1265
    .line 1266
    .line 1267
    :catchall_4f2
    if-eqz v11, :cond_4f7

    .line 1268
    .line 1269
    :try_start_4f4
    invoke-virtual {v11}, Lkofua/mQG;->close()V
    :try_end_4f7
    .catchall {:try_start_4f4 .. :try_end_4f7} :catchall_4f7

    .line 1270
    .line 1271
    .line 1272
    :catchall_4f7
    :cond_4f7
    iget-object v2, v13, Lkofua/bAp;->FWH:Ljava/lang/Object;

    .line 1273
    .line 1274
    monitor-enter v2

    .line 1275
    :try_start_4fa
    iget-object v3, v13, Lkofua/bAp;->Xxo:Ljava/util/LinkedHashSet;

    .line 1276
    .line 1277
    invoke-interface {v3, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 1278
    .line 1279
    .line 1280
    if-eqz v11, :cond_509

    .line 1281
    .line 1282
    iget-object v1, v13, Lkofua/bAp;->Xxo:Ljava/util/LinkedHashSet;

    .line 1283
    .line 1284
    invoke-interface {v1, v11}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
    :try_end_506
    .catchall {:try_start_4fa .. :try_end_506} :catchall_507

    .line 1285
    .line 1286
    .line 1287
    goto :goto_509

    .line 1288
    :catchall_507
    move-exception v0

    .line 1289
    goto :goto_513

    .line 1290
    :cond_509
    :goto_509
    monitor-exit v2

    .line 1291
    iget-object v1, v13, Lkofua/bAp;->Nygb:Ljava/util/concurrent/Semaphore;

    .line 1292
    .line 1293
    invoke-virtual {v1}, Ljava/util/concurrent/Semaphore;->release()V

    .line 1294
    .line 1295
    .line 1296
    invoke-virtual {v13}, Lkofua/bAp;->eZX()V

    .line 1297
    .line 1298
    .line 1299
    throw v0

    .line 1300
    :goto_513
    monitor-exit v2

    .line 1301
    throw v0

    .line 1302
    :pswitch_515
    iget-object v1, v0, Lkofua/Osib;->jAJ:Ljava/lang/Object;

    .line 1303
    .line 1304
    check-cast v1, Ltv/danmaku/videoplayer/core/videoview/AspectRatio;

    .line 1305
    .line 1306
    iget-object v0, v0, Lkofua/Osib;->eZX:Ljava/lang/Object;

    .line 1307
    .line 1308
    sget v3, Lkofua/zkB;->BN:F

    .line 1309
    .line 1310
    sget-object v3, Ltv/danmaku/videoplayer/core/videoview/AspectRatio;->RATIO_CENTER_CROP:Ltv/danmaku/videoplayer/core/videoview/AspectRatio;

    .line 1311
    .line 1312
    if-ne v1, v3, :cond_528

    .line 1313
    .line 1314
    const-string v1, "biliroaming_ratio_fill_done"

    .line 1315
    .line 1316
    invoke-static {v1}, Lapp/revanced/bilibili/utils/Utils;->NNp(Ljava/lang/String;)Ljava/lang/String;

    .line 1317
    .line 1318
    .line 1319
    move-result-object v1

    .line 1320
    goto :goto_52e

    .line 1321
    :cond_528
    const-string v1, "biliroaming_ratio_restore_done"

    .line 1322
    .line 1323
    invoke-static {v1}, Lapp/revanced/bilibili/utils/Utils;->NNp(Ljava/lang/String;)Ljava/lang/String;

    .line 1324
    .line 1325
    .line 1326
    move-result-object v1

    .line 1327
    :goto_52e
    invoke-static {v2, v0, v1}, Lkofua/hxT;->jTu(ILjava/lang/Object;Ljava/lang/String;)V

    .line 1328
    .line 1329
    .line 1330
    invoke-static {}, Lapp/revanced/bilibili/utils/Utils;->getContext()Landroid/content/Context;

    .line 1331
    .line 1332
    .line 1333
    move-result-object v0

    .line 1334
    const-class v1, Landroid/os/Vibrator;

    .line 1335
    .line 1336
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 1337
    .line 1338
    .line 1339
    move-result-object v0

    .line 1340
    check-cast v0, Landroid/os/Vibrator;

    .line 1341
    .line 1342
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 1343
    .line 1344
    const/16 v2, 0x1a

    .line 1345
    .line 1346
    if-lt v1, v2, :cond_54b

    .line 1347
    .line 1348
    invoke-static {}, Lkofua/Cuc;->kycb()Landroid/os/VibrationEffect;

    .line 1349
    .line 1350
    .line 1351
    move-result-object v1

    .line 1352
    invoke-static {v0, v1}, Lkofua/Cuc;->PxV(Landroid/os/Vibrator;Landroid/os/VibrationEffect;)V

    .line 1353
    .line 1354
    .line 1355
    goto :goto_550

    .line 1356
    :cond_54b
    const-wide/16 v1, 0x1e

    .line 1357
    .line 1358
    invoke-virtual {v0, v1, v2}, Landroid/os/Vibrator;->vibrate(J)V

    .line 1359
    .line 1360
    .line 1361
    :goto_550
    return-void

    .line 1362
    :pswitch_551
    iget-object v1, v0, Lkofua/Osib;->jAJ:Ljava/lang/Object;

    .line 1363
    .line 1364
    check-cast v1, Landroid/content/ContentResolver;

    .line 1365
    .line 1366
    iget-object v0, v0, Lkofua/Osib;->eZX:Ljava/lang/Object;

    .line 1367
    .line 1368
    check-cast v0, Landroid/net/Uri;

    .line 1369
    .line 1370
    sget v2, Lapp/revanced/bilibili/settings/fragments/BackupFragment;->trK:I

    .line 1371
    .line 1372
    :try_start_55b
    invoke-virtual {v1, v0}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    .line 1373
    .line 1374
    .line 1375
    move-result-object v1
    :try_end_55f
    .catchall {:try_start_55b .. :try_end_55f} :catchall_56c

    .line 1376
    if-eqz v1, :cond_57b

    .line 1377
    .line 1378
    :try_start_561
    sget-object v0, Lkofua/NxB;->BN:Lkofua/Hcq;

    .line 1379
    .line 1380
    invoke-static {v1}, Lkofua/NxB;->BN(Ljava/io/OutputStream;)V
    :try_end_566
    .catchall {:try_start_561 .. :try_end_566} :catchall_56e

    .line 1381
    .line 1382
    .line 1383
    :try_start_566
    invoke-interface {v1}, Ljava/io/Closeable;->close()V

    .line 1384
    .line 1385
    .line 1386
    sget-object v11, Lkofua/yvW;->BN:Lkofua/yvW;
    :try_end_56b
    .catchall {:try_start_566 .. :try_end_56b} :catchall_56c

    .line 1387
    .line 1388
    goto :goto_57b

    .line 1389
    :catchall_56c
    move-exception v0

    .line 1390
    goto :goto_576

    .line 1391
    :catchall_56e
    move-exception v0

    .line 1392
    move-object v2, v0

    .line 1393
    :try_start_570
    throw v2
    :try_end_571
    .catchall {:try_start_570 .. :try_end_571} :catchall_571

    .line 1394
    :catchall_571
    move-exception v0

    .line 1395
    :try_start_572
    invoke-static {v1, v2}, Lkofua/Ljd;->uckb(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 1396
    .line 1397
    .line 1398
    throw v0
    :try_end_576
    .catchall {:try_start_572 .. :try_end_576} :catchall_56c

    .line 1399
    :goto_576
    new-instance v11, Lkofua/AyZ;

    .line 1400
    .line 1401
    invoke-direct {v11, v0}, Lkofua/AyZ;-><init>(Ljava/lang/Throwable;)V

    .line 1402
    .line 1403
    .line 1404
    :cond_57b
    :goto_57b
    instance-of v0, v11, Lkofua/AyZ;

    .line 1405
    .line 1406
    if-nez v0, :cond_589

    .line 1407
    .line 1408
    move-object v0, v11

    .line 1409
    check-cast v0, Lkofua/yvW;

    .line 1410
    .line 1411
    const-string v0, "biliroaming_toast_backup_success"

    .line 1412
    .line 1413
    new-array v1, v10, [Ljava/lang/Object;

    .line 1414
    .line 1415
    invoke-static {v0, v1}, Lapp/revanced/bilibili/utils/Toasts;->NNp(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1416
    .line 1417
    .line 1418
    :cond_589
    invoke-static {v11}, Lkofua/URY;->BN(Ljava/lang/Object;)Ljava/lang/Throwable;

    .line 1419
    .line 1420
    .line 1421
    move-result-object v0

    .line 1422
    if-eqz v0, :cond_5a3

    .line 1423
    .line 1424
    invoke-static {v0}, Lkofua/QjK;->uckb(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 1425
    .line 1426
    .line 1427
    move-result-object v0

    .line 1428
    const-string v1, "backup failed\n"

    .line 1429
    .line 1430
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 1431
    .line 1432
    .line 1433
    move-result-object v0

    .line 1434
    invoke-static {v0}, Lkofua/KqH;->Nygb(Ljava/lang/String;)V

    .line 1435
    .line 1436
    .line 1437
    const-string v0, "biliroaming_toast_backup_failed"

    .line 1438
    .line 1439
    new-array v1, v10, [Ljava/lang/Object;

    .line 1440
    .line 1441
    invoke-static {v0, v1}, Lapp/revanced/bilibili/utils/Toasts;->NNp(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1442
    .line 1443
    .line 1444
    :cond_5a3
    return-void

    .line 1445
    :pswitch_data_5a4
    .packed-switch 0x0
        :pswitch_551
        :pswitch_515
        :pswitch_361
        :pswitch_343
        :pswitch_2af
        :pswitch_218
        :pswitch_165
        :pswitch_b2
    .end packed-switch
.end method
