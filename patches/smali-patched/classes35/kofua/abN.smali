.class public final Lkofua/abN;
.super Ljava/lang/Object;
.source ""


# static fields
.field public static final BN:Ljava/util/List;

.field public static final jAJ:Ljava/util/List;


# direct methods
.method static constructor <clinit>()V
    .registers 33

    .line 1
    const-string v17, "ff_hit_new_offline"

    .line 2
    .line 3
    const-string v18, "ighttp_proxy_enable"

    .line 4
    .line 5
    const-string v1, "ff_switch_account_enable"

    .line 6
    .line 7
    const-string v2, "ff_player_use_remote_auto_threshold_qn"

    .line 8
    .line 9
    const-string v3, "ff_pegasus_setting_auto_refresh_display"

    .line 10
    .line 11
    const-string v4, "player.volume.balance"

    .line 12
    .line 13
    const-string v5, "ff_united_video_setting"

    .line 14
    .line 15
    const-string v6, "ff_mod_opt_init_delay"

    .line 16
    .line 17
    const-string v7, "story_new_three_point"

    .line 18
    .line 19
    const-string v8, "ff_boot_exp_enable"

    .line 20
    .line 21
    const-string v9, "blog_disable_native"

    .line 22
    .line 23
    const-string v10, "ff_key_use_new_pegasus"

    .line 24
    .line 25
    const-string v11, "dd.use_new_home_frame"

    .line 26
    .line 27
    const-string v12, "story_new_quality"

    .line 28
    .line 29
    const-string v13, "ff_player_rate_locked"

    .line 30
    .line 31
    const-string v14, "search.ff_search_tab_show_count"

    .line 32
    .line 33
    const-string v15, "using_cmp_search_module"

    .line 34
    .line 35
    const-string v16, "using_cmp_search_module_subpage"

    .line 36
    .line 37
    filled-new-array/range {v1 .. v18}, [Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    const-string v10, "bp.enable_observe_neuron"

    .line 42
    .line 43
    const-string v11, "dd_dynamic_card_snap_enable"

    .line 44
    .line 45
    const-string v1, "ijkplayer.enable_bilinet_range_request"

    .line 46
    .line 47
    const-string v2, "upper.auto_download_tag_mod"

    .line 48
    .line 49
    const-string v3, "ff_net_monitor_wl"

    .line 50
    .line 51
    const-string v4, "ff_key_ogv_new_download_layer"

    .line 52
    .line 53
    const-string v5, "ff_half_screen_qn_exp"

    .line 54
    .line 55
    const-string v6, "dd_united_861_detail_ui_style"

    .line 56
    .line 57
    const-string v7, "infra.ue.opt.brandsplash"

    .line 58
    .line 59
    const-string v8, "space.local_h5"

    .line 60
    .line 61
    const-string v9, "bp.video_quality_enable"

    .line 62
    .line 63
    filled-new-array/range {v1 .. v11}, [Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v1

    .line 67
    const-string v10, "ff_open_ssid"

    .line 68
    .line 69
    const-string v11, "ff_open_device_id_all"

    .line 70
    .line 71
    const-string v2, "ff_open_privacy.applist.info"

    .line 72
    .line 73
    const-string v3, "ff_open_bssid"

    .line 74
    .line 75
    const-string v4, "ff_open_imei_all"

    .line 76
    .line 77
    const-string v5, "ff_open_applist.info_all"

    .line 78
    .line 79
    const-string v6, "ff_open_applist.pk_all"

    .line 80
    .line 81
    const-string v7, "ff_open_privacy.pkglist"

    .line 82
    .line 83
    const-string v8, "ff_open_mac"

    .line 84
    .line 85
    const-string v9, "ff_open_meid_all"

    .line 86
    .line 87
    filled-new-array/range {v2 .. v11}, [Ljava/lang/String;

    .line 88
    .line 89
    .line 90
    move-result-object v2

    .line 91
    new-instance v3, Lkofua/eZX;

    .line 92
    .line 93
    const/16 v4, 0x16

    .line 94
    .line 95
    invoke-direct {v3, v4}, Lkofua/eZX;-><init>(I)V

    .line 96
    .line 97
    .line 98
    new-instance v4, Lkofua/OhW;

    .line 99
    .line 100
    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 101
    .line 102
    const/16 v6, 0xb

    .line 103
    .line 104
    invoke-static {v1, v6}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object v1

    .line 108
    check-cast v1, [Ljava/lang/String;

    .line 109
    .line 110
    invoke-direct {v4, v5, v1}, Lkofua/OhW;-><init>(Ljava/lang/Object;[Ljava/lang/String;)V

    .line 111
    .line 112
    .line 113
    new-instance v1, Lkofua/OhW;

    .line 114
    .line 115
    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 116
    .line 117
    const/16 v7, 0x12

    .line 118
    .line 119
    invoke-static {v0, v7}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 120
    .line 121
    .line 122
    move-result-object v0

    .line 123
    check-cast v0, [Ljava/lang/String;

    .line 124
    .line 125
    invoke-direct {v1, v5, v0}, Lkofua/OhW;-><init>(Ljava/lang/Object;[Ljava/lang/String;)V

    .line 126
    .line 127
    .line 128
    new-instance v0, Lkofua/swH;

    .line 129
    .line 130
    sget-object v5, Lkofua/jnjb;->jGe:Lkofua/dnab;

    .line 131
    .line 132
    const/16 v7, 0xa

    .line 133
    .line 134
    invoke-static {v2, v7}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 135
    .line 136
    .line 137
    move-result-object v2

    .line 138
    check-cast v2, [Ljava/lang/String;

    .line 139
    .line 140
    const/4 v8, 0x0

    .line 141
    invoke-direct {v0, v5, v8, v2}, Lkofua/swH;-><init>(Lkofua/dnab;Z[Ljava/lang/String;)V

    .line 142
    .line 143
    .line 144
    new-instance v2, Lkofua/swH;

    .line 145
    .line 146
    sget-object v5, Lkofua/jnjb;->zAq:Lkofua/dnab;

    .line 147
    .line 148
    const-string v9, "ff_player_fav_new"

    .line 149
    .line 150
    filled-new-array {v9}, [Ljava/lang/String;

    .line 151
    .line 152
    .line 153
    move-result-object v9

    .line 154
    invoke-direct {v2, v5, v8, v9}, Lkofua/swH;-><init>(Lkofua/dnab;Z[Ljava/lang/String;)V

    .line 155
    .line 156
    .line 157
    new-instance v5, Lkofua/swH;

    .line 158
    .line 159
    sget-object v9, Lkofua/jnjb;->Ssz:Lkofua/dnab;

    .line 160
    .line 161
    const-string v10, "ff.image.avif_degrade"

    .line 162
    .line 163
    const-string v11, "ff_noavif_enable"

    .line 164
    .line 165
    filled-new-array {v10, v11}, [Ljava/lang/String;

    .line 166
    .line 167
    .line 168
    move-result-object v10

    .line 169
    const/4 v11, 0x1

    .line 170
    invoke-direct {v5, v9, v11, v10}, Lkofua/swH;-><init>(Lkofua/dnab;Z[Ljava/lang/String;)V

    .line 171
    .line 172
    .line 173
    new-instance v9, Lkofua/swH;

    .line 174
    .line 175
    sget-object v10, Lkofua/jnjb;->epI:Lkofua/dnab;

    .line 176
    .line 177
    const-string v12, "ff_live_room_player_close_p2p"

    .line 178
    .line 179
    filled-new-array {v12}, [Ljava/lang/String;

    .line 180
    .line 181
    .line 182
    move-result-object v12

    .line 183
    invoke-direct {v9, v10, v11, v12}, Lkofua/swH;-><init>(Lkofua/dnab;Z[Ljava/lang/String;)V

    .line 184
    .line 185
    .line 186
    new-instance v12, Lkofua/swH;

    .line 187
    .line 188
    const-string v13, "ijkplayer.p2p_hot_push"

    .line 189
    .line 190
    const-string v14, "ijkplayer.p2p_upload"

    .line 191
    .line 192
    filled-new-array {v13, v14}, [Ljava/lang/String;

    .line 193
    .line 194
    .line 195
    move-result-object v13

    .line 196
    invoke-direct {v12, v10, v8, v13}, Lkofua/swH;-><init>(Lkofua/dnab;Z[Ljava/lang/String;)V

    .line 197
    .line 198
    .line 199
    new-instance v10, Lkofua/swH;

    .line 200
    .line 201
    sget-object v13, Lkofua/jnjb;->KRL:Lkofua/dnab;

    .line 202
    .line 203
    const-string v14, "ff.webview.controller.switch_tips_whitelist"

    .line 204
    .line 205
    filled-new-array {v14}, [Ljava/lang/String;

    .line 206
    .line 207
    .line 208
    move-result-object v14

    .line 209
    invoke-direct {v10, v13, v8, v14}, Lkofua/swH;-><init>(Lkofua/dnab;Z[Ljava/lang/String;)V

    .line 210
    .line 211
    .line 212
    new-instance v14, Lkofua/swH;

    .line 213
    .line 214
    sget-object v15, Lkofua/jnjb;->rihb:Lkofua/dnab;

    .line 215
    .line 216
    const-string v16, "live.mini_window_preference_opt"

    .line 217
    .line 218
    move/from16 v17, v6

    .line 219
    .line 220
    filled-new-array/range {v16 .. v16}, [Ljava/lang/String;

    .line 221
    .line 222
    .line 223
    move-result-object v6

    .line 224
    invoke-direct {v14, v15, v8, v6}, Lkofua/swH;-><init>(Lkofua/dnab;Z[Ljava/lang/String;)V

    .line 225
    .line 226
    .line 227
    new-instance v6, Lkofua/swH;

    .line 228
    .line 229
    sget-object v15, Lkofua/jnjb;->JXf:Lkofua/dnab;

    .line 230
    .line 231
    const-string v16, "following.opus_detail_use_cmp"

    .line 232
    .line 233
    move/from16 v18, v7

    .line 234
    .line 235
    filled-new-array/range {v16 .. v16}, [Ljava/lang/String;

    .line 236
    .line 237
    .line 238
    move-result-object v7

    .line 239
    invoke-direct {v6, v15, v8, v7}, Lkofua/swH;-><init>(Lkofua/dnab;Z[Ljava/lang/String;)V

    .line 240
    .line 241
    .line 242
    new-instance v7, Lkofua/swH;

    .line 243
    .line 244
    const-string v28, "comment.next_appearance_experiment_4"

    .line 245
    .line 246
    const-string v29, "comment.next_appearance_experiment_5"

    .line 247
    .line 248
    const-string v19, "comment.kntr.enabled"

    .line 249
    .line 250
    const-string v20, "comment.kntr.route.enabled"

    .line 251
    .line 252
    const-string v21, "comment.kntr.story.enabled"

    .line 253
    .line 254
    const-string v22, "comment.kntr.landscape.enabled"

    .line 255
    .line 256
    const-string v23, "comment.next_appearance"

    .line 257
    .line 258
    const-string v24, "comment.v3"

    .line 259
    .line 260
    const-string v25, "comment.next_appearance_experiment_2"

    .line 261
    .line 262
    const-string v26, "comment.next_appearance_experiment_2_1"

    .line 263
    .line 264
    const-string v27, "comment.next_appearance_experiment_3"

    .line 265
    .line 266
    filled-new-array/range {v19 .. v29}, [Ljava/lang/String;

    .line 267
    .line 268
    .line 269
    move-result-object v11

    .line 270
    invoke-direct {v7, v15, v8, v11}, Lkofua/swH;-><init>(Lkofua/dnab;Z[Ljava/lang/String;)V

    .line 271
    .line 272
    .line 273
    new-instance v11, Lkofua/swH;

    .line 274
    .line 275
    sget-object v15, Lkofua/jnjb;->xBcb:Lkofua/dnab;

    .line 276
    .line 277
    const-string v8, "ff_background_use_system_media_controls"

    .line 278
    .line 279
    move-object/from16 v20, v0

    .line 280
    .line 281
    const-string v0, "dd_enable_system_media_control"

    .line 282
    .line 283
    filled-new-array {v8, v0}, [Ljava/lang/String;

    .line 284
    .line 285
    .line 286
    move-result-object v0

    .line 287
    const/4 v8, 0x1

    .line 288
    invoke-direct {v11, v15, v8, v0}, Lkofua/swH;-><init>(Lkofua/dnab;Z[Ljava/lang/String;)V

    .line 289
    .line 290
    .line 291
    new-instance v0, Lkofua/swH;

    .line 292
    .line 293
    sget-object v8, Lkofua/jnjb;->tFv:Lkofua/dnab;

    .line 294
    .line 295
    const-string v15, "ff_player_audio_focus_gain"

    .line 296
    .line 297
    filled-new-array {v15}, [Ljava/lang/String;

    .line 298
    .line 299
    .line 300
    move-result-object v15

    .line 301
    move-object/from16 v21, v1

    .line 302
    .line 303
    const/4 v1, 0x0

    .line 304
    invoke-direct {v0, v8, v1, v15}, Lkofua/swH;-><init>(Lkofua/dnab;Z[Ljava/lang/String;)V

    .line 305
    .line 306
    .line 307
    new-instance v8, Lkofua/swH;

    .line 308
    .line 309
    sget-object v15, Lkofua/jnjb;->YjA:Lkofua/dnab;

    .line 310
    .line 311
    const-string v19, "dd_ad_pausedpage_enable"

    .line 312
    .line 313
    move-object/from16 v22, v0

    .line 314
    .line 315
    filled-new-array/range {v19 .. v19}, [Ljava/lang/String;

    .line 316
    .line 317
    .line 318
    move-result-object v0

    .line 319
    invoke-direct {v8, v15, v1, v0}, Lkofua/swH;-><init>(Lkofua/dnab;Z[Ljava/lang/String;)V

    .line 320
    .line 321
    .line 322
    const/16 v0, 0xe

    .line 323
    .line 324
    new-array v15, v0, [Lkofua/OhW;

    .line 325
    .line 326
    aput-object v4, v15, v1

    .line 327
    .line 328
    const/16 v16, 0x1

    .line 329
    .line 330
    aput-object v21, v15, v16

    .line 331
    .line 332
    const/4 v1, 0x2

    .line 333
    aput-object v20, v15, v1

    .line 334
    .line 335
    const/4 v4, 0x3

    .line 336
    aput-object v2, v15, v4

    .line 337
    .line 338
    const/4 v2, 0x4

    .line 339
    aput-object v5, v15, v2

    .line 340
    .line 341
    const/4 v5, 0x5

    .line 342
    aput-object v9, v15, v5

    .line 343
    .line 344
    const/4 v9, 0x6

    .line 345
    aput-object v12, v15, v9

    .line 346
    .line 347
    const/4 v12, 0x7

    .line 348
    aput-object v10, v15, v12

    .line 349
    .line 350
    const/16 v10, 0x8

    .line 351
    .line 352
    aput-object v14, v15, v10

    .line 353
    .line 354
    const/16 v14, 0x9

    .line 355
    .line 356
    aput-object v6, v15, v14

    .line 357
    .line 358
    aput-object v7, v15, v18

    .line 359
    .line 360
    aput-object v11, v15, v17

    .line 361
    .line 362
    const/16 v6, 0xc

    .line 363
    .line 364
    aput-object v22, v15, v6

    .line 365
    .line 366
    const/16 v7, 0xd

    .line 367
    .line 368
    aput-object v8, v15, v7

    .line 369
    .line 370
    invoke-static {v15}, Lkofua/paE;->vOX([Ljava/lang/Object;)Ljava/util/List;

    .line 371
    .line 372
    .line 373
    move-result-object v8

    .line 374
    sput-object v8, Lkofua/abN;->BN:Ljava/util/List;

    .line 375
    .line 376
    new-instance v8, Lkofua/OhW;

    .line 377
    .line 378
    const-string v11, "kmp_theseus"

    .line 379
    .line 380
    filled-new-array {v11}, [Ljava/lang/String;

    .line 381
    .line 382
    .line 383
    move-result-object v11

    .line 384
    const-string v15, ""

    .line 385
    .line 386
    invoke-direct {v8, v15, v11}, Lkofua/OhW;-><init>(Ljava/lang/Object;[Ljava/lang/String;)V

    .line 387
    .line 388
    .line 389
    new-instance v11, Lkofua/OhW;

    .line 390
    .line 391
    const-string v20, "moss.grpc_fallback_http_services"

    .line 392
    .line 393
    move/from16 v21, v0

    .line 394
    .line 395
    filled-new-array/range {v20 .. v20}, [Ljava/lang/String;

    .line 396
    .line 397
    .line 398
    move-result-object v0

    .line 399
    invoke-direct {v11, v15, v0}, Lkofua/OhW;-><init>(Ljava/lang/Object;[Ljava/lang/String;)V

    .line 400
    .line 401
    .line 402
    new-instance v0, Lkofua/swH;

    .line 403
    .line 404
    move/from16 v20, v1

    .line 405
    .line 406
    sget-object v1, Lkofua/jnjb;->MMY:Lkofua/dnab;

    .line 407
    .line 408
    const-string v22, "dd_screen_adjust_xiaomi_864"

    .line 409
    .line 410
    move/from16 v23, v2

    .line 411
    .line 412
    filled-new-array/range {v22 .. v22}, [Ljava/lang/String;

    .line 413
    .line 414
    .line 415
    move-result-object v2

    .line 416
    move/from16 v22, v4

    .line 417
    .line 418
    const-string v4, "large"

    .line 419
    .line 420
    invoke-direct {v0, v1, v4, v2}, Lkofua/swH;-><init>(Lkofua/dnab;Ljava/lang/String;[Ljava/lang/String;)V

    .line 421
    .line 422
    .line 423
    new-instance v1, Lkofua/OhW;

    .line 424
    .line 425
    const-string v2, "ijkplayer.autoswitch_max_qn"

    .line 426
    .line 427
    filled-new-array {v2}, [Ljava/lang/String;

    .line 428
    .line 429
    .line 430
    move-result-object v2

    .line 431
    const-string v4, "129"

    .line 432
    .line 433
    invoke-direct {v1, v4, v2}, Lkofua/OhW;-><init>(Ljava/lang/Object;[Ljava/lang/String;)V

    .line 434
    .line 435
    .line 436
    new-instance v2, Lkofua/OhW;

    .line 437
    .line 438
    const-string v4, "Memorable_qn"

    .line 439
    .line 440
    filled-new-array {v4}, [Ljava/lang/String;

    .line 441
    .line 442
    .line 443
    move-result-object v4

    .line 444
    move/from16 v24, v5

    .line 445
    .line 446
    const-string v5, "130"

    .line 447
    .line 448
    invoke-direct {v2, v5, v4}, Lkofua/OhW;-><init>(Ljava/lang/Object;[Ljava/lang/String;)V

    .line 449
    .line 450
    .line 451
    new-instance v4, Lkofua/OhW;

    .line 452
    .line 453
    const-string v5, "modmanager.mod_opt_init_delay_time"

    .line 454
    .line 455
    filled-new-array {v5}, [Ljava/lang/String;

    .line 456
    .line 457
    .line 458
    move-result-object v5

    .line 459
    move/from16 v25, v6

    .line 460
    .line 461
    const-string v6, "0"

    .line 462
    .line 463
    invoke-direct {v4, v6, v5}, Lkofua/OhW;-><init>(Ljava/lang/Object;[Ljava/lang/String;)V

    .line 464
    .line 465
    .line 466
    new-instance v5, Lkofua/OhW;

    .line 467
    .line 468
    const-string v26, "modmanager.mod_api_retry_config"

    .line 469
    .line 470
    move/from16 v27, v7

    .line 471
    .line 472
    filled-new-array/range {v26 .. v26}, [Ljava/lang/String;

    .line 473
    .line 474
    .line 475
    move-result-object v7

    .line 476
    move/from16 v26, v9

    .line 477
    .line 478
    const-string v9, "1;600"

    .line 479
    .line 480
    invoke-direct {v5, v9, v7}, Lkofua/OhW;-><init>(Ljava/lang/Object;[Ljava/lang/String;)V

    .line 481
    .line 482
    .line 483
    new-instance v7, Lkofua/OhW;

    .line 484
    .line 485
    const-string v9, "neuron.track_net_protocol_sample2"

    .line 486
    .line 487
    filled-new-array {v9}, [Ljava/lang/String;

    .line 488
    .line 489
    .line 490
    move-result-object v9

    .line 491
    invoke-direct {v7, v15, v9}, Lkofua/OhW;-><init>(Ljava/lang/Object;[Ljava/lang/String;)V

    .line 492
    .line 493
    .line 494
    new-instance v9, Lkofua/OhW;

    .line 495
    .line 496
    const-string v15, "neuron.track_def_sample2"

    .line 497
    .line 498
    filled-new-array {v15}, [Ljava/lang/String;

    .line 499
    .line 500
    .line 501
    move-result-object v15

    .line 502
    invoke-direct {v9, v6, v15}, Lkofua/OhW;-><init>(Ljava/lang/Object;[Ljava/lang/String;)V

    .line 503
    .line 504
    .line 505
    new-instance v15, Lkofua/OhW;

    .line 506
    .line 507
    const-string v28, "dd_player_triple_speed_toast_count"

    .line 508
    .line 509
    move/from16 v29, v10

    .line 510
    .line 511
    filled-new-array/range {v28 .. v28}, [Ljava/lang/String;

    .line 512
    .line 513
    .line 514
    move-result-object v10

    .line 515
    move/from16 v28, v12

    .line 516
    .line 517
    const-string v12, "3"

    .line 518
    .line 519
    invoke-direct {v15, v12, v10}, Lkofua/OhW;-><init>(Ljava/lang/Object;[Ljava/lang/String;)V

    .line 520
    .line 521
    .line 522
    new-instance v10, Lkofua/swH;

    .line 523
    .line 524
    sget-object v12, Lkofua/jnjb;->VzJ:Lkofua/dnab;

    .line 525
    .line 526
    const-string v30, "bv.enable_bv"

    .line 527
    .line 528
    move/from16 v31, v14

    .line 529
    .line 530
    filled-new-array/range {v30 .. v30}, [Ljava/lang/String;

    .line 531
    .line 532
    .line 533
    move-result-object v14

    .line 534
    invoke-direct {v10, v12, v6, v14}, Lkofua/swH;-><init>(Lkofua/dnab;Ljava/lang/String;[Ljava/lang/String;)V

    .line 535
    .line 536
    .line 537
    new-instance v6, Lkofua/swH;

    .line 538
    .line 539
    const-string v14, "bv.pattern_rule_av_only"

    .line 540
    .line 541
    filled-new-array {v14}, [Ljava/lang/String;

    .line 542
    .line 543
    .line 544
    move-result-object v14

    .line 545
    move-object/from16 v30, v0

    .line 546
    .line 547
    const-string v0, "(av[1-9]\\d*)|(BV1[1-9A-NP-Za-km-z]{9})"

    .line 548
    .line 549
    invoke-direct {v6, v12, v0, v14}, Lkofua/swH;-><init>(Lkofua/dnab;Ljava/lang/String;[Ljava/lang/String;)V

    .line 550
    .line 551
    .line 552
    new-instance v0, Lkofua/swH;

    .line 553
    .line 554
    const-string v12, "base.h5_alert_whitelist"

    .line 555
    .line 556
    filled-new-array {v12}, [Ljava/lang/String;

    .line 557
    .line 558
    .line 559
    move-result-object v12

    .line 560
    const-string v14, ".*"

    .line 561
    .line 562
    invoke-direct {v0, v13, v14, v12}, Lkofua/swH;-><init>(Lkofua/dnab;Ljava/lang/String;[Ljava/lang/String;)V

    .line 563
    .line 564
    .line 565
    new-instance v12, Lkofua/OhW;

    .line 566
    .line 567
    const-string v13, "localization.number_format_rule"

    .line 568
    .line 569
    filled-new-array {v13}, [Ljava/lang/String;

    .line 570
    .line 571
    .line 572
    move-result-object v13

    .line 573
    const-string v14, "{\"threshold\":{\"rules\":[{\"unit\":100000000,\"limit\":100000000,\"suffix\":\"\u4ebf\"}]},\"rounding\":{\"ranges\":[{\"min\":0,\"max\":1000000,\"type\":\"REAL_ROUND\"},{\"min\":1000000,\"max\":null,\"type\":\"FLOOR\"}]}}"

    .line 574
    .line 575
    invoke-direct {v12, v3, v14, v13}, Lkofua/OhW;-><init>(Lkofua/MgP;Ljava/lang/Object;[Ljava/lang/String;)V

    .line 576
    .line 577
    .line 578
    new-instance v3, Lkofua/swH;

    .line 579
    .line 580
    sget-object v13, Lkofua/jnjb;->fqd:Lkofua/dnab;

    .line 581
    .line 582
    const-string v14, "miniapp.global_config"

    .line 583
    .line 584
    filled-new-array {v14}, [Ljava/lang/String;

    .line 585
    .line 586
    .line 587
    move-result-object v14

    .line 588
    move-object/from16 v32, v0

    .line 589
    .line 590
    const-string v0, "{\"andEngineType\":0,\"andEngineTypeX86\":0,\"maxAppletRunningCount\":3,\"maxGameRunningCount\":2,\"maxRunningCount\":5,\"scrappedRuntimeCount\":1,\"memoryMethod\":{\"effective\":false,\"killBackgroundTimeout\":900000,\"killScrappedTimeout\":300000,\"warningTimeInterval\":10000,\"killForegroundTimeInterval\":300000,\"killForegroundThreshold\":3}}"

    .line 591
    .line 592
    invoke-direct {v3, v13, v0, v14}, Lkofua/swH;-><init>(Lkofua/dnab;Ljava/lang/String;[Ljava/lang/String;)V

    .line 593
    .line 594
    .line 595
    const/16 v0, 0xf

    .line 596
    .line 597
    new-array v0, v0, [Lkofua/OhW;

    .line 598
    .line 599
    const/16 v19, 0x0

    .line 600
    .line 601
    aput-object v8, v0, v19

    .line 602
    .line 603
    const/16 v16, 0x1

    .line 604
    .line 605
    aput-object v11, v0, v16

    .line 606
    .line 607
    aput-object v30, v0, v20

    .line 608
    .line 609
    aput-object v1, v0, v22

    .line 610
    .line 611
    aput-object v2, v0, v23

    .line 612
    .line 613
    aput-object v4, v0, v24

    .line 614
    .line 615
    aput-object v5, v0, v26

    .line 616
    .line 617
    aput-object v7, v0, v28

    .line 618
    .line 619
    aput-object v9, v0, v29

    .line 620
    .line 621
    aput-object v15, v0, v31

    .line 622
    .line 623
    aput-object v10, v0, v18

    .line 624
    .line 625
    aput-object v6, v0, v17

    .line 626
    .line 627
    aput-object v32, v0, v25

    .line 628
    .line 629
    aput-object v12, v0, v27

    .line 630
    .line 631
    aput-object v3, v0, v21

    .line 632
    .line 633
    invoke-static {v0}, Lkofua/paE;->vOX([Ljava/lang/Object;)Ljava/util/List;

    .line 634
    .line 635
    .line 636
    move-result-object v0

    .line 637
    sput-object v0, Lkofua/abN;->jAJ:Ljava/util/List;

    .line 638
    .line 639
    return-void
.end method

.method public static final BN(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;)Ljava/lang/Boolean;
    .registers 5

    invoke-static {p0}, Lapp/revanced/bilibili/ext/MultiThreadStreamHook;->overrideAbBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    if-eqz v0, :cond_ext_ab_cont

    return-object v0

    :cond_ext_ab_cont
    .line 1
    sget-object p1, Lkofua/abN;->BN:Ljava/util/List;

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    :cond_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_1c

    .line 12
    .line 13
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    move-object v1, v0

    .line 18
    check-cast v1, Lkofua/OhW;

    .line 19
    .line 20
    iget-object v1, v1, Lkofua/OhW;->eZX:[Ljava/lang/String;

    .line 21
    .line 22
    invoke-static {v1, p0}, Lkofua/MEsb;->PxV([Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    if-eqz v1, :cond_6

    .line 27
    .line 28
    goto :goto_1d

    .line 29
    :cond_1c
    const/4 v0, 0x0

    .line 30
    :goto_1d
    check-cast v0, Lkofua/OhW;

    .line 31
    .line 32
    if-eqz v0, :cond_34

    .line 33
    .line 34
    iget-object p0, v0, Lkofua/OhW;->BN:Lkofua/MgP;

    .line 35
    .line 36
    invoke-interface {p0}, Lkofua/MgP;->BN()Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    check-cast p0, Ljava/lang/Boolean;

    .line 41
    .line 42
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 43
    .line 44
    .line 45
    move-result p0

    .line 46
    if-eqz p0, :cond_34

    .line 47
    .line 48
    iget-object p0, v0, Lkofua/OhW;->jAJ:Ljava/lang/Object;

    .line 49
    .line 50
    check-cast p0, Ljava/lang/Boolean;

    .line 51
    .line 52
    return-object p0

    .line 53
    :cond_34
    return-object p2
.end method

.method public static final eZX()V
    .registers 2

    .line 1
    :try_start_0
    invoke-static {}, Lkofua/rr;->d()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 2
    .line 3
    .line 4
    return-void

    .line 5
    :catchall_4
    move-exception v0

    .line 6
    new-instance v1, Lkofua/udd;

    .line 7
    .line 8
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 9
    .line 10
    .line 11
    invoke-static {v0, v1}, Lkofua/JbZ;->jAJ(Ljava/lang/Throwable;Lkofua/Yunb;)V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public static final jAJ(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 1
    const-string v0, "dd_key_basic_state_global_config"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_76

    .line 8
    .line 9
    if-nez p2, :cond_b

    .line 10
    .line 11
    goto :goto_c

    .line 12
    :cond_b
    move-object p1, p2

    .line 13
    :goto_c
    :try_start_c
    new-instance p0, Lorg/json/JSONObject;

    .line 14
    .line 15
    if-nez p1, :cond_12

    .line 16
    .line 17
    const-string p1, ""

    .line 18
    .line 19
    :cond_12
    invoke-direct {p0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_15
    .catchall {:try_start_c .. :try_end_15} :catchall_16

    .line 20
    .line 21
    .line 22
    goto :goto_1d

    .line 23
    :catchall_16
    move-exception p0

    .line 24
    new-instance p1, Lkofua/AyZ;

    .line 25
    .line 26
    invoke-direct {p1, p0}, Lkofua/AyZ;-><init>(Ljava/lang/Throwable;)V

    .line 27
    .line 28
    .line 29
    move-object p0, p1

    .line 30
    :goto_1d
    invoke-static {p0}, Lkofua/URY;->BN(Ljava/lang/Object;)Ljava/lang/Throwable;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    if-nez p1, :cond_24

    .line 35
    .line 36
    goto :goto_29

    .line 37
    :cond_24
    new-instance p0, Lorg/json/JSONObject;

    .line 38
    .line 39
    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 40
    .line 41
    .line 42
    :goto_29
    check-cast p0, Lorg/json/JSONObject;

    .line 43
    .line 44
    const-string p1, "disable_monitors"

    .line 45
    .line 46
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 47
    .line 48
    .line 49
    move-result-object p2

    .line 50
    if-nez p2, :cond_38

    .line 51
    .line 52
    new-instance p2, Lorg/json/JSONArray;

    .line 53
    .line 54
    invoke-direct {p2}, Lorg/json/JSONArray;-><init>()V

    .line 55
    .line 56
    .line 57
    :cond_38
    const/4 v0, 0x0

    .line 58
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    .line 59
    .line 60
    .line 61
    move-result v1

    .line 62
    invoke-static {v0, v1}, Lkofua/bMob;->lTE(II)Lkofua/xHQ;

    .line 63
    .line 64
    .line 65
    move-result-object v0

    .line 66
    instance-of v1, v0, Ljava/util/Collection;

    .line 67
    .line 68
    const-string v2, "CpuAndMemory"

    .line 69
    .line 70
    if-eqz v1, :cond_51

    .line 71
    .line 72
    move-object v1, v0

    .line 73
    check-cast v1, Ljava/util/Collection;

    .line 74
    .line 75
    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    .line 76
    .line 77
    .line 78
    move-result v1

    .line 79
    if-eqz v1, :cond_51

    .line 80
    .line 81
    goto :goto_6b

    .line 82
    :cond_51
    invoke-virtual {v0}, Lkofua/zufb;->iterator()Ljava/util/Iterator;

    .line 83
    .line 84
    .line 85
    move-result-object v0

    .line 86
    :cond_55
    move-object v1, v0

    .line 87
    check-cast v1, Lkofua/dqn;

    .line 88
    .line 89
    iget-boolean v3, v1, Lkofua/dqn;->eZX:Z

    .line 90
    .line 91
    if-eqz v3, :cond_6b

    .line 92
    .line 93
    invoke-virtual {v1}, Lkofua/dqn;->nextInt()I

    .line 94
    .line 95
    .line 96
    move-result v1

    .line 97
    invoke-virtual {p2, v1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object v1

    .line 101
    invoke-static {v1, v2}, Lkofua/dfA;->kycb(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 102
    .line 103
    .line 104
    move-result v1

    .line 105
    if-eqz v1, :cond_55

    .line 106
    .line 107
    goto :goto_6e

    .line 108
    :cond_6b
    :goto_6b
    invoke-virtual {p2, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 109
    .line 110
    .line 111
    :goto_6e
    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 112
    .line 113
    .line 114
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 115
    .line 116
    .line 117
    move-result-object p0

    .line 118
    return-object p0

    .line 119
    :cond_76
    sget-object p1, Lkofua/abN;->jAJ:Ljava/util/List;

    .line 120
    .line 121
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 122
    .line 123
    .line 124
    move-result-object p1

    .line 125
    :cond_7c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 126
    .line 127
    .line 128
    move-result v0

    .line 129
    if-eqz v0, :cond_92

    .line 130
    .line 131
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 132
    .line 133
    .line 134
    move-result-object v0

    .line 135
    move-object v1, v0

    .line 136
    check-cast v1, Lkofua/OhW;

    .line 137
    .line 138
    iget-object v1, v1, Lkofua/OhW;->eZX:[Ljava/lang/String;

    .line 139
    .line 140
    invoke-static {v1, p0}, Lkofua/MEsb;->PxV([Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 141
    .line 142
    .line 143
    move-result v1

    .line 144
    if-eqz v1, :cond_7c

    .line 145
    .line 146
    goto :goto_93

    .line 147
    :cond_92
    const/4 v0, 0x0

    .line 148
    :goto_93
    check-cast v0, Lkofua/OhW;

    .line 149
    .line 150
    if-eqz v0, :cond_aa

    .line 151
    .line 152
    iget-object p1, v0, Lkofua/OhW;->BN:Lkofua/MgP;

    .line 153
    .line 154
    invoke-interface {p1}, Lkofua/MgP;->BN()Ljava/lang/Object;

    .line 155
    .line 156
    .line 157
    move-result-object p1

    .line 158
    check-cast p1, Ljava/lang/Boolean;

    .line 159
    .line 160
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 161
    .line 162
    .line 163
    move-result p1

    .line 164
    if-eqz p1, :cond_aa

    .line 165
    .line 166
    iget-object p0, v0, Lkofua/OhW;->jAJ:Ljava/lang/Object;

    .line 167
    .line 168
    check-cast p0, Ljava/lang/String;

    .line 169
    .line 170
    return-object p0

    .line 171
    :cond_aa
    const-string p1, "player.unite_login_qn"

    .line 172
    .line 173
    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 174
    .line 175
    .line 176
    move-result p1

    .line 177
    if-nez p1, :cond_ba

    .line 178
    .line 179
    const-string p1, "player.unite_unlogin_qn"

    .line 180
    .line 181
    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 182
    .line 183
    .line 184
    move-result p0

    .line 185
    if-eqz p0, :cond_cd

    .line 186
    .line 187
    :cond_ba
    invoke-static {}, Lkofua/HXsb;->vuD()I

    .line 188
    .line 189
    .line 190
    move-result p0

    .line 191
    const/4 p1, 0x1

    .line 192
    if-eq p0, p1, :cond_c2

    .line 193
    .line 194
    goto :goto_c6

    .line 195
    :cond_c2
    invoke-static {}, Lkofua/HXsb;->defaultQn()I

    .line 196
    .line 197
    .line 198
    move-result p0

    .line 199
    :goto_c6
    if-eqz p0, :cond_cd

    .line 200
    .line 201
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 202
    .line 203
    .line 204
    move-result-object p0

    .line 205
    return-object p0

    .line 206
    :cond_cd
    return-object p2
.end method
