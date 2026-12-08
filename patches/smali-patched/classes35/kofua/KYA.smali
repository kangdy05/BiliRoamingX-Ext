.class public final Lkofua/KYA;
.super Ljava/lang/Object;
.source ""


# static fields
.field public static final BN:Lkofua/KYA;

.field public static final FWH:Lkofua/fhhb;

.field public static final NNp:Lkofua/fhhb;

.field public static volatile Xxo:Lkofua/cAK;

.field public static final eZX:Lkofua/Hcq;

.field public static final jAJ:Lkofua/Hcq;

.field public static final kycb:Lkofua/fhhb;

.field public static final uckb:Lkofua/fhhb;

.field public static final vuD:Lkofua/fhhb;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lkofua/KYA;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lkofua/KYA;->BN:Lkofua/KYA;

    .line 7
    .line 8
    new-instance v0, Lkofua/YNX;

    .line 9
    .line 10
    const/16 v1, 0x1a

    .line 11
    .line 12
    invoke-direct {v0, v1}, Lkofua/YNX;-><init>(I)V

    .line 13
    .line 14
    .line 15
    new-instance v1, Lkofua/Hcq;

    .line 16
    .line 17
    invoke-direct {v1, v0}, Lkofua/Hcq;-><init>(Lkofua/MgP;)V

    .line 18
    .line 19
    .line 20
    sput-object v1, Lkofua/KYA;->jAJ:Lkofua/Hcq;

    .line 21
    .line 22
    new-instance v0, Lkofua/YNX;

    .line 23
    .line 24
    const/16 v1, 0x1b

    .line 25
    .line 26
    invoke-direct {v0, v1}, Lkofua/YNX;-><init>(I)V

    .line 27
    .line 28
    .line 29
    new-instance v1, Lkofua/Hcq;

    .line 30
    .line 31
    invoke-direct {v1, v0}, Lkofua/Hcq;-><init>(Lkofua/MgP;)V

    .line 32
    .line 33
    .line 34
    sput-object v1, Lkofua/KYA;->eZX:Lkofua/Hcq;

    .line 35
    .line 36
    new-instance v0, Lkofua/fhhb;

    .line 37
    .line 38
    const-string v1, "\\{.*?\\}|</?[iI]>"

    .line 39
    .line 40
    invoke-direct {v0, v1}, Lkofua/fhhb;-><init>(Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    sput-object v0, Lkofua/KYA;->vuD:Lkofua/fhhb;

    .line 44
    .line 45
    new-instance v0, Lkofua/fhhb;

    .line 46
    .line 47
    const-string v1, ".*(,|[a-z]|[A-Z])$"

    .line 48
    .line 49
    invoke-direct {v0, v1}, Lkofua/fhhb;-><init>(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    sput-object v0, Lkofua/KYA;->kycb:Lkofua/fhhb;

    .line 53
    .line 54
    new-instance v0, Lkofua/fhhb;

    .line 55
    .line 56
    const-string v1, "(?:(\\d{2,4}):)?(\\d{2}):(\\d{2}[.,]\\d{2,3})\\s-->\\s(?:(\\d{2,4}):)?(\\d{2}):(\\d{2}[.,]\\d{2,3})"

    .line 57
    .line 58
    invoke-direct {v0, v1}, Lkofua/fhhb;-><init>(Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    sput-object v0, Lkofua/KYA;->NNp:Lkofua/fhhb;

    .line 62
    .line 63
    new-instance v0, Lkofua/fhhb;

    .line 64
    .line 65
    const-string v1, "\\n?(\u300c\u5b57\u5e55.*?\u300d|\uff08\u7981\u6b62.*?(\u62c9\u9ed1|\u76f8\u5173\u5185\u5bb9)\uff09|\u8bf7\u6ce8\u610f\uff0c.*?\u62c9\u9ed1)\\n?"

    .line 66
    .line 67
    invoke-direct {v0, v1}, Lkofua/fhhb;-><init>(Ljava/lang/String;)V

    .line 68
    .line 69
    .line 70
    sput-object v0, Lkofua/KYA;->FWH:Lkofua/fhhb;

    .line 71
    .line 72
    new-instance v0, Lkofua/fhhb;

    .line 73
    .line 74
    const-string v1, "(^-+\\s?)|(<.*?>)|(\\{.*?\\})"

    .line 75
    .line 76
    invoke-direct {v0, v1}, Lkofua/fhhb;-><init>(Ljava/lang/String;)V

    .line 77
    .line 78
    .line 79
    sput-object v0, Lkofua/KYA;->uckb:Lkofua/fhhb;

    .line 80
    .line 81
    return-void
.end method

.method public static AFdb(Ljava/lang/String;)Ljava/lang/String;
    .registers 23

    .line 1
    new-instance v0, Lorg/json/JSONObject;

    .line 2
    .line 3
    move-object/from16 v1, p0

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    const-string v1, "body"

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 11
    .line 12
    .line 13
    move-result-object v2

    .line 14
    if-nez v2, :cond_14

    .line 15
    .line 16
    new-instance v2, Lorg/json/JSONArray;

    .line 17
    .line 18
    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 19
    .line 20
    .line 21
    :cond_14
    new-instance v3, Lkofua/zufb;

    .line 22
    .line 23
    const/4 v4, 0x5

    .line 24
    const/4 v5, 0x0

    .line 25
    const/4 v6, -0x1

    .line 26
    invoke-direct {v3, v4, v5, v6}, Lkofua/zufb;-><init>(III)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {v3}, Lkofua/zufb;->iterator()Ljava/util/Iterator;

    .line 30
    .line 31
    .line 32
    move-result-object v3

    .line 33
    :cond_20
    :goto_20
    move-object v7, v3

    .line 34
    check-cast v7, Lkofua/dqn;

    .line 35
    .line 36
    iget-boolean v8, v7, Lkofua/dqn;->eZX:Z

    .line 37
    .line 38
    const-string v9, "content"

    .line 39
    .line 40
    const-string v10, ""

    .line 41
    .line 42
    sget-object v11, Lkofua/KYA;->FWH:Lkofua/fhhb;

    .line 43
    .line 44
    if-eqz v8, :cond_4d

    .line 45
    .line 46
    invoke-virtual {v7}, Lkofua/dqn;->nextInt()I

    .line 47
    .line 48
    .line 49
    move-result v7

    .line 50
    invoke-virtual {v2, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 51
    .line 52
    .line 53
    move-result-object v8

    .line 54
    if-eqz v8, :cond_20

    .line 55
    .line 56
    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object v12

    .line 60
    invoke-virtual {v11, v12, v10}, Lkofua/fhhb;->kycb(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v10

    .line 64
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    .line 65
    .line 66
    .line 67
    move-result v11

    .line 68
    if-nez v11, :cond_49

    .line 69
    .line 70
    invoke-virtual {v2, v7}, Lorg/json/JSONArray;->remove(I)Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    goto :goto_20

    .line 74
    :cond_49
    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 75
    .line 76
    .line 77
    goto :goto_20

    .line 78
    :cond_4d
    new-instance v3, Lkofua/zufb;

    .line 79
    .line 80
    invoke-direct {v3, v4, v5, v6}, Lkofua/zufb;-><init>(III)V

    .line 81
    .line 82
    .line 83
    invoke-virtual {v3}, Lkofua/zufb;->iterator()Ljava/util/Iterator;

    .line 84
    .line 85
    .line 86
    move-result-object v3

    .line 87
    const-wide/16 v7, 0x0

    .line 88
    .line 89
    move v4, v6

    .line 90
    move v14, v4

    .line 91
    move-wide v12, v7

    .line 92
    :goto_5b
    move-object v15, v3

    .line 93
    check-cast v15, Lkofua/dqn;

    .line 94
    .line 95
    iget-boolean v5, v15, Lkofua/dqn;->eZX:Z

    .line 96
    .line 97
    const-string v6, "from"

    .line 98
    .line 99
    move-object/from16 v17, v3

    .line 100
    .line 101
    const-string v3, "to"

    .line 102
    .line 103
    if-eqz v5, :cond_d0

    .line 104
    .line 105
    invoke-virtual {v15}, Lkofua/dqn;->nextInt()I

    .line 106
    .line 107
    .line 108
    move-result v5

    .line 109
    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 110
    .line 111
    .line 112
    move-result-object v15

    .line 113
    if-eqz v15, :cond_c9

    .line 114
    .line 115
    invoke-virtual {v15, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    .line 116
    .line 117
    .line 118
    move-result-wide v18

    .line 119
    invoke-virtual {v15, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    .line 120
    .line 121
    .line 122
    move-result-wide v20

    .line 123
    invoke-virtual {v15, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 124
    .line 125
    .line 126
    move-result-object v6

    .line 127
    const/4 v15, -0x1

    .line 128
    if-ne v4, v15, :cond_89

    .line 129
    .line 130
    move v4, v5

    .line 131
    move-object v10, v6

    .line 132
    :goto_83
    move-wide/from16 v7, v18

    .line 133
    .line 134
    move-wide/from16 v12, v20

    .line 135
    .line 136
    :cond_87
    const/4 v6, 0x0

    .line 137
    goto :goto_cb

    .line 138
    :cond_89
    invoke-static {v6, v10}, Lkofua/dfA;->kycb(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 139
    .line 140
    .line 141
    move-result v16

    .line 142
    if-nez v16, :cond_aa

    .line 143
    .line 144
    if-eq v14, v15, :cond_a6

    .line 145
    .line 146
    add-int/lit8 v7, v14, 0x1

    .line 147
    .line 148
    if-gt v7, v4, :cond_9d

    .line 149
    .line 150
    :goto_95
    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->remove(I)Ljava/lang/Object;

    .line 151
    .line 152
    .line 153
    if-eq v4, v7, :cond_9d

    .line 154
    .line 155
    add-int/lit8 v4, v4, -0x1

    .line 156
    .line 157
    goto :goto_95

    .line 158
    :cond_9d
    invoke-virtual {v2, v14}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 159
    .line 160
    .line 161
    move-result-object v4

    .line 162
    if-eqz v4, :cond_a6

    .line 163
    .line 164
    invoke-virtual {v4, v3, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 165
    .line 166
    .line 167
    :cond_a6
    move v4, v5

    .line 168
    move-object v10, v6

    .line 169
    move v14, v15

    .line 170
    goto :goto_83

    .line 171
    :cond_aa
    cmpg-double v6, v20, v7

    .line 172
    .line 173
    if-nez v6, :cond_87

    .line 174
    .line 175
    if-nez v5, :cond_c4

    .line 176
    .line 177
    move v6, v4

    .line 178
    :goto_b1
    if-lez v6, :cond_b9

    .line 179
    .line 180
    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->remove(I)Ljava/lang/Object;

    .line 181
    .line 182
    .line 183
    add-int/lit8 v6, v6, -0x1

    .line 184
    .line 185
    goto :goto_b1

    .line 186
    :cond_b9
    const/4 v6, 0x0

    .line 187
    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 188
    .line 189
    .line 190
    move-result-object v7

    .line 191
    if-eqz v7, :cond_c5

    .line 192
    .line 193
    invoke-virtual {v7, v3, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 194
    .line 195
    .line 196
    goto :goto_c5

    .line 197
    :cond_c4
    const/4 v6, 0x0

    .line 198
    :cond_c5
    :goto_c5
    move v14, v5

    .line 199
    move-wide/from16 v7, v20

    .line 200
    .line 201
    goto :goto_cb

    .line 202
    :cond_c9
    const/4 v6, 0x0

    .line 203
    const/4 v15, -0x1

    .line 204
    :goto_cb
    move v5, v6

    .line 205
    move v6, v15

    .line 206
    move-object/from16 v3, v17

    .line 207
    .line 208
    goto :goto_5b

    .line 209
    :cond_d0
    const/4 v4, 0x0

    .line 210
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    .line 211
    .line 212
    .line 213
    move-result v5

    .line 214
    add-int/lit8 v5, v5, -0x1

    .line 215
    .line 216
    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 217
    .line 218
    .line 219
    move-result-object v7

    .line 220
    if-eqz v7, :cond_f0

    .line 221
    .line 222
    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 223
    .line 224
    .line 225
    move-result-object v7

    .line 226
    iget-object v8, v11, Lkofua/fhhb;->BN:Ljava/util/regex/Pattern;

    .line 227
    .line 228
    invoke-virtual {v8, v7}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 229
    .line 230
    .line 231
    move-result-object v7

    .line 232
    invoke-virtual {v7}, Ljava/util/regex/Matcher;->matches()Z

    .line 233
    .line 234
    .line 235
    move-result v7

    .line 236
    if-eqz v7, :cond_f0

    .line 237
    .line 238
    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->remove(I)Ljava/lang/Object;

    .line 239
    .line 240
    .line 241
    :cond_f0
    move v5, v4

    .line 242
    :goto_f1
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    .line 243
    .line 244
    .line 245
    move-result v4

    .line 246
    const/4 v7, 0x2

    .line 247
    if-ge v5, v4, :cond_14c

    .line 248
    .line 249
    add-int/lit8 v4, v5, 0x1

    .line 250
    .line 251
    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    .line 252
    .line 253
    .line 254
    move-result-object v5

    .line 255
    invoke-virtual {v5, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 256
    .line 257
    .line 258
    move-result-object v8

    .line 259
    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    .line 260
    .line 261
    .line 262
    move-result-wide v10

    .line 263
    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    .line 264
    .line 265
    .line 266
    move-result-wide v12

    .line 267
    const-string v14, "location"

    .line 268
    .line 269
    invoke-virtual {v5, v14, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 270
    .line 271
    .line 272
    move-result v7

    .line 273
    invoke-virtual {v5}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    .line 274
    .line 275
    .line 276
    move-result-object v15

    .line 277
    move/from16 p0, v4

    .line 278
    .line 279
    new-instance v4, Lkofua/bqsb;

    .line 280
    .line 281
    move-object/from16 v16, v0

    .line 282
    .line 283
    const/4 v0, 0x3

    .line 284
    invoke-direct {v4, v0, v15}, Lkofua/bqsb;-><init>(ILjava/lang/Object;)V

    .line 285
    .line 286
    .line 287
    new-instance v0, Lkofua/ZuE;

    .line 288
    .line 289
    invoke-direct {v0, v4}, Lkofua/ZuE;-><init>(Lkofua/rLcb;)V

    .line 290
    .line 291
    .line 292
    invoke-static {v0}, Lkofua/QRC;->kwj(Lkofua/rLcb;)Ljava/util/List;

    .line 293
    .line 294
    .line 295
    move-result-object v0

    .line 296
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 297
    .line 298
    .line 299
    move-result-object v0

    .line 300
    :goto_12b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 301
    .line 302
    .line 303
    move-result v4

    .line 304
    if-eqz v4, :cond_13b

    .line 305
    .line 306
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 307
    .line 308
    .line 309
    move-result-object v4

    .line 310
    check-cast v4, Ljava/lang/String;

    .line 311
    .line 312
    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 313
    .line 314
    .line 315
    goto :goto_12b

    .line 316
    :cond_13b
    invoke-virtual {v5, v9, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 317
    .line 318
    .line 319
    invoke-virtual {v5, v6, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 320
    .line 321
    .line 322
    invoke-virtual {v5, v3, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 323
    .line 324
    .line 325
    invoke-virtual {v5, v14, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 326
    .line 327
    .line 328
    move/from16 v5, p0

    .line 329
    .line 330
    move-object/from16 v0, v16

    .line 331
    .line 332
    goto :goto_f1

    .line 333
    :cond_14c
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 334
    .line 335
    .line 336
    move-result-object v0

    .line 337
    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    .line 338
    .line 339
    .line 340
    move-result-object v0

    .line 341
    return-object v0
.end method

.method public static BN(Lorg/json/JSONArray;)Lorg/json/JSONArray;
    .registers 14

    .line 1
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_8

    .line 6
    .line 7
    goto/16 :goto_a8

    .line 8
    .line 9
    :cond_8
    const/4 v0, 0x0

    .line 10
    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    if-nez v1, :cond_11

    .line 15
    .line 16
    goto/16 :goto_a8

    .line 17
    .line 18
    :cond_11
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    .line 19
    .line 20
    .line 21
    move-result v2

    .line 22
    const/4 v3, 0x1

    .line 23
    sub-int/2addr v2, v3

    .line 24
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    if-nez v2, :cond_1f

    .line 29
    .line 30
    goto/16 :goto_a8

    .line 31
    .line 32
    :cond_1f
    const-string v4, "from"

    .line 33
    .line 34
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    .line 35
    .line 36
    .line 37
    move-result-wide v5

    .line 38
    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 39
    .line 40
    .line 41
    move-result-object v1

    .line 42
    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    .line 43
    .line 44
    .line 45
    move-result v5

    .line 46
    const/4 v6, 0x0

    .line 47
    if-nez v5, :cond_31

    .line 48
    .line 49
    goto :goto_32

    .line 50
    :cond_31
    move-object v1, v6

    .line 51
    :goto_32
    if-eqz v1, :cond_a8

    .line 52
    .line 53
    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    .line 54
    .line 55
    .line 56
    move-result-wide v7

    .line 57
    const-string v1, "to"

    .line 58
    .line 59
    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    .line 60
    .line 61
    .line 62
    move-result-wide v9

    .line 63
    invoke-static {v9, v10}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 64
    .line 65
    .line 66
    move-result-object v2

    .line 67
    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    .line 68
    .line 69
    .line 70
    move-result v5

    .line 71
    if-nez v5, :cond_49

    .line 72
    .line 73
    move-object v6, v2

    .line 74
    :cond_49
    if-eqz v6, :cond_a8

    .line 75
    .line 76
    invoke-virtual {v6}, Ljava/lang/Double;->doubleValue()D

    .line 77
    .line 78
    .line 79
    move-result-wide v5

    .line 80
    const-wide v9, 0x3ff4cccccccccccdL    # 1.3

    .line 81
    .line 82
    .line 83
    .line 84
    .line 85
    cmpl-double v2, v7, v9

    .line 86
    .line 87
    if-ltz v2, :cond_59

    .line 88
    .line 89
    goto :goto_5a

    .line 90
    :cond_59
    move v3, v0

    .line 91
    :goto_5a
    const-wide v9, 0x3fd3333333333333L    # 0.3

    .line 92
    .line 93
    .line 94
    .line 95
    .line 96
    if-eqz v3, :cond_64

    .line 97
    .line 98
    const-wide/16 v5, 0x0

    .line 99
    .line 100
    goto :goto_65

    .line 101
    :cond_64
    add-double/2addr v5, v9

    .line 102
    :goto_65
    const-wide/high16 v11, 0x4014000000000000L    # 5.0

    .line 103
    .line 104
    if-eqz v3, :cond_70

    .line 105
    .line 106
    sub-double/2addr v7, v9

    .line 107
    cmpl-double v2, v7, v11

    .line 108
    .line 109
    if-lez v2, :cond_6f

    .line 110
    .line 111
    goto :goto_70

    .line 112
    :cond_6f
    move-wide v11, v7

    .line 113
    :cond_70
    :goto_70
    add-double/2addr v11, v5

    .line 114
    new-instance v2, Lorg/json/JSONObject;

    .line 115
    .line 116
    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 117
    .line 118
    .line 119
    invoke-virtual {v2, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 120
    .line 121
    .line 122
    const-string v4, "location"

    .line 123
    .line 124
    const/4 v5, 0x2

    .line 125
    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 126
    .line 127
    .line 128
    invoke-virtual {v2, v1, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 129
    .line 130
    .line 131
    const-string v1, "content"

    .line 132
    .line 133
    const-string v4, "\u8bf7\u6ce8\u610f\uff0c\u7ad9\u5185\u5ba3\u4f20\u6f2b\u6e38\u6216\u811a\u672c\u4f1a\u88ab\u62c9\u9ed1"

    .line 134
    .line 135
    invoke-virtual {v2, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 136
    .line 137
    .line 138
    if-eqz v3, :cond_a5

    .line 139
    .line 140
    new-instance v1, Lorg/json/JSONArray;

    .line 141
    .line 142
    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 143
    .line 144
    .line 145
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 146
    .line 147
    .line 148
    :goto_93
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    .line 149
    .line 150
    .line 151
    move-result v2

    .line 152
    if-ge v0, v2, :cond_a4

    .line 153
    .line 154
    add-int/lit8 v2, v0, 0x1

    .line 155
    .line 156
    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    .line 157
    .line 158
    .line 159
    move-result-object v0

    .line 160
    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 161
    .line 162
    .line 163
    move v0, v2

    .line 164
    goto :goto_93

    .line 165
    :cond_a4
    return-object v1

    .line 166
    :cond_a5
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 167
    .line 168
    .line 169
    :cond_a8
    :goto_a8
    return-object p0
.end method

.method public static final FWH(Ljava/lang/String;)Ljava/lang/String;
    .registers 16

    .line 1
    new-instance v0, Lorg/json/JSONObject;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    const-string v1, "body"

    .line 7
    .line 8
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 9
    .line 10
    .line 11
    move-result-object v2

    .line 12
    if-nez v2, :cond_e

    .line 13
    .line 14
    return-object p0

    .line 15
    :cond_e
    invoke-static {v2}, Lkofua/VLC;->BN(Lorg/json/JSONArray;)Lkofua/AIpb;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    new-instance v3, Lkofua/kLmb;

    .line 20
    .line 21
    const/4 v4, 0x1

    .line 22
    invoke-direct {v3, v4}, Lkofua/kLmb;-><init>(I)V

    .line 23
    .line 24
    .line 25
    new-instance v5, Lkofua/AIpb;

    .line 26
    .line 27
    invoke-direct {v5, p0, v3}, Lkofua/AIpb;-><init>(Lkofua/rLcb;Lkofua/VAx;)V

    .line 28
    .line 29
    .line 30
    const-string p0, "\u0000"

    .line 31
    .line 32
    const/16 v3, 0x3e

    .line 33
    .line 34
    const/4 v6, 0x0

    .line 35
    invoke-static {v5, p0, v6, v3}, Lkofua/QRC;->PxV(Lkofua/rLcb;Ljava/lang/String;Lkofua/kLmb;I)Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    sget-object v3, Lkofua/KYA;->uckb:Lkofua/fhhb;

    .line 40
    .line 41
    const-string v5, ""

    .line 42
    .line 43
    invoke-virtual {v3, p0, v5}, Lkofua/fhhb;->kycb(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    sget-object v3, Lkofua/KYA;->BN:Lkofua/KYA;

    .line 48
    .line 49
    const/4 v5, 0x0

    .line 50
    invoke-virtual {v3, v5}, Lkofua/KYA;->uckb(Z)Lkofua/cAK;

    .line 51
    .line 52
    .line 53
    move-result-object v3

    .line 54
    new-instance v7, Ljava/io/StringWriter;

    .line 55
    .line 56
    invoke-direct {v7}, Ljava/io/StringWriter;-><init>()V

    .line 57
    .line 58
    .line 59
    new-instance v8, Ljava/io/StringReader;

    .line 60
    .line 61
    invoke-direct {v8, p0}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    iget p0, v3, Lkofua/cAK;->BN:I

    .line 65
    .line 66
    new-instance v9, Ljava/io/PushbackReader;

    .line 67
    .line 68
    new-instance v10, Ljava/io/BufferedReader;

    .line 69
    .line 70
    const/16 v11, 0x2000

    .line 71
    .line 72
    invoke-direct {v10, v8, v11}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 73
    .line 74
    .line 75
    invoke-direct {v9, v10, p0}, Ljava/io/PushbackReader;-><init>(Ljava/io/Reader;I)V

    .line 76
    .line 77
    .line 78
    new-array v8, p0, [C

    .line 79
    .line 80
    :goto_4f
    invoke-virtual {v9, v8}, Ljava/io/Reader;->read([C)I

    .line 81
    .line 82
    .line 83
    move-result v10

    .line 84
    const/4 v11, -0x1

    .line 85
    if-eq v10, v11, :cond_ad

    .line 86
    .line 87
    iget-object v11, v3, Lkofua/cAK;->eZX:Ljava/lang/Object;

    .line 88
    .line 89
    check-cast v11, Lkofua/ShX;

    .line 90
    .line 91
    iget-object v11, v11, Lkofua/ShX;->BN:Ljava/lang/Object;

    .line 92
    .line 93
    check-cast v11, Lkofua/iGlb;

    .line 94
    .line 95
    move v12, v5

    .line 96
    move-object v13, v6

    .line 97
    :goto_60
    if-ge v12, p0, :cond_7b

    .line 98
    .line 99
    aget-char v14, v8, v12

    .line 100
    .line 101
    iget-object v11, v11, Lkofua/iGlb;->jAJ:Ljava/util/HashMap;

    .line 102
    .line 103
    invoke-static {v14}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 104
    .line 105
    .line 106
    move-result-object v14

    .line 107
    invoke-virtual {v11, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    .line 109
    .line 110
    move-result-object v11

    .line 111
    check-cast v11, Lkofua/iGlb;

    .line 112
    .line 113
    if-nez v11, :cond_73

    .line 114
    .line 115
    goto :goto_7b

    .line 116
    :cond_73
    iget-object v14, v11, Lkofua/iGlb;->eZX:Ljava/lang/String;

    .line 117
    .line 118
    if-eqz v14, :cond_78

    .line 119
    .line 120
    move-object v13, v11

    .line 121
    :cond_78
    add-int/lit8 v12, v12, 0x1

    .line 122
    .line 123
    goto :goto_60

    .line 124
    :cond_7b
    :goto_7b
    if-eqz v13, :cond_8b

    .line 125
    .line 126
    iget v11, v13, Lkofua/iGlb;->BN:I

    .line 127
    .line 128
    iget-object v12, v13, Lkofua/iGlb;->eZX:Ljava/lang/String;

    .line 129
    .line 130
    if-eqz v12, :cond_86

    .line 131
    .line 132
    invoke-virtual {v7, v12}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 133
    .line 134
    .line 135
    :cond_86
    sub-int/2addr v10, v11

    .line 136
    invoke-virtual {v9, v8, v11, v10}, Ljava/io/PushbackReader;->unread([CII)V

    .line 137
    .line 138
    .line 139
    goto :goto_4f

    .line 140
    :cond_8b
    invoke-virtual {v9, v8, v5, v10}, Ljava/io/PushbackReader;->unread([CII)V

    .line 141
    .line 142
    .line 143
    invoke-virtual {v9}, Ljava/io/PushbackReader;->read()I

    .line 144
    .line 145
    .line 146
    move-result v10

    .line 147
    int-to-char v10, v10

    .line 148
    iget-object v11, v3, Lkofua/cAK;->jAJ:Ljava/lang/Object;

    .line 149
    .line 150
    check-cast v11, Ljava/util/HashMap;

    .line 151
    .line 152
    invoke-static {v10}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 153
    .line 154
    .line 155
    move-result-object v12

    .line 156
    invoke-static {v10}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 157
    .line 158
    .line 159
    move-result-object v10

    .line 160
    invoke-virtual {v11, v12, v10}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 161
    .line 162
    .line 163
    move-result-object v10

    .line 164
    check-cast v10, Ljava/lang/Character;

    .line 165
    .line 166
    invoke-virtual {v10}, Ljava/lang/Character;->charValue()C

    .line 167
    .line 168
    .line 169
    move-result v10

    .line 170
    invoke-virtual {v7, v10}, Ljava/io/Writer;->write(I)V

    .line 171
    .line 172
    .line 173
    goto :goto_4f

    .line 174
    :cond_ad
    invoke-virtual {v7}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    .line 175
    .line 176
    .line 177
    move-result-object p0

    .line 178
    new-array v3, v4, [C

    .line 179
    .line 180
    aput-char v5, v3, v5

    .line 181
    .line 182
    const/4 v4, 0x6

    .line 183
    invoke-static {p0, v3, v5, v4}, Lkofua/NFk;->zSp(Ljava/lang/CharSequence;[CII)Ljava/util/List;

    .line 184
    .line 185
    .line 186
    move-result-object p0

    .line 187
    invoke-static {v2}, Lkofua/VLC;->BN(Lorg/json/JSONArray;)Lkofua/AIpb;

    .line 188
    .line 189
    .line 190
    move-result-object v3

    .line 191
    iget-object v4, v3, Lkofua/AIpb;->BN:Lkofua/rLcb;

    .line 192
    .line 193
    invoke-interface {v4}, Lkofua/rLcb;->iterator()Ljava/util/Iterator;

    .line 194
    .line 195
    .line 196
    move-result-object v4

    .line 197
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 198
    .line 199
    .line 200
    move-result-object p0

    .line 201
    :goto_c8
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 202
    .line 203
    .line 204
    move-result v5

    .line 205
    if-eqz v5, :cond_ec

    .line 206
    .line 207
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 208
    .line 209
    .line 210
    move-result v5

    .line 211
    if-eqz v5, :cond_ec

    .line 212
    .line 213
    iget-object v5, v3, Lkofua/AIpb;->jAJ:Lkofua/VAx;

    .line 214
    .line 215
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 216
    .line 217
    .line 218
    move-result-object v6

    .line 219
    invoke-interface {v5, v6}, Lkofua/VAx;->vuD(Ljava/lang/Object;)Ljava/lang/Object;

    .line 220
    .line 221
    .line 222
    move-result-object v5

    .line 223
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 224
    .line 225
    .line 226
    move-result-object v6

    .line 227
    check-cast v5, Lorg/json/JSONObject;

    .line 228
    .line 229
    check-cast v6, Ljava/lang/String;

    .line 230
    .line 231
    const-string v7, "content"

    .line 232
    .line 233
    invoke-virtual {v5, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 234
    .line 235
    .line 236
    goto :goto_c8

    .line 237
    :cond_ec
    invoke-static {v2}, Lkofua/KYA;->BN(Lorg/json/JSONArray;)Lorg/json/JSONArray;

    .line 238
    .line 239
    .line 240
    move-result-object p0

    .line 241
    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 242
    .line 243
    .line 244
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 245
    .line 246
    .line 247
    move-result-object p0

    .line 248
    return-object p0
.end method

.method public static final declared-synchronized NNp()Z
    .registers 12

    .line 1
    const-string v0, "failed to download subtitle convert dict\n"

    .line 2
    .line 3
    const-string v1, "failed to get dict api response\n"

    .line 4
    .line 5
    const-class v2, Lkofua/KYA;

    .line 6
    .line 7
    monitor-enter v2

    .line 8
    :try_start_7
    invoke-static {}, Lkofua/QjK;->UfJ()Landroid/content/SharedPreferences;

    .line 9
    .line 10
    .line 11
    move-result-object v3

    .line 12
    const-string v4, "subtitle_dict_last_check_time"

    .line 13
    .line 14
    const-wide/16 v5, 0x0

    .line 15
    .line 16
    invoke-interface {v3, v4, v5, v6}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    .line 17
    .line 18
    .line 19
    move-result-wide v3

    .line 20
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 21
    .line 22
    .line 23
    move-result-wide v5

    .line 24
    sub-long/2addr v5, v3

    .line 25
    const-wide/32 v3, 0xea60

    .line 26
    .line 27
    .line 28
    cmp-long v3, v5, v3

    .line 29
    .line 30
    const/4 v4, 0x0

    .line 31
    if-gez v3, :cond_2b

    .line 32
    .line 33
    invoke-static {}, Lkofua/KYA;->zHq()Z

    .line 34
    .line 35
    .line 36
    move-result v3
    :try_end_24
    .catchall {:try_start_7 .. :try_end_24} :catchall_28

    .line 37
    if-eqz v3, :cond_2b

    .line 38
    .line 39
    monitor-exit v2

    .line 40
    return v4

    .line 41
    :catchall_28
    move-exception v0

    .line 42
    goto/16 :goto_1ba

    .line 43
    .line 44
    :cond_2b
    :try_start_2b
    invoke-static {}, Lkofua/QjK;->UfJ()Landroid/content/SharedPreferences;

    .line 45
    .line 46
    .line 47
    move-result-object v3

    .line 48
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 49
    .line 50
    .line 51
    move-result-object v3

    .line 52
    const-string v5, "subtitle_dict_last_check_time"

    .line 53
    .line 54
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 55
    .line 56
    .line 57
    move-result-wide v6

    .line 58
    invoke-interface {v3, v5, v6, v7}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 59
    .line 60
    .line 61
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 62
    .line 63
    .line 64
    const-string v3, "https://api.github.com/repos/BBSub/ZhConvertDict/releases/latest"
    :try_end_41
    .catchall {:try_start_2b .. :try_end_41} :catchall_28

    .line 65
    .line 66
    :try_start_41
    new-instance v5, Lorg/json/JSONObject;

    .line 67
    .line 68
    new-instance v6, Ljava/net/URL;

    .line 69
    .line 70
    invoke-direct {v6, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 71
    .line 72
    .line 73
    sget-object v3, Lkofua/HLv;->BN:Ljava/nio/charset/Charset;

    .line 74
    .line 75
    invoke-static {v6}, Lkofua/bMob;->uipb(Ljava/net/URL;)[B

    .line 76
    .line 77
    .line 78
    move-result-object v6

    .line 79
    new-instance v7, Ljava/lang/String;

    .line 80
    .line 81
    invoke-direct {v7, v6, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 82
    .line 83
    .line 84
    invoke-direct {v5, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_56
    .catchall {:try_start_41 .. :try_end_56} :catchall_57

    .line 85
    .line 86
    .line 87
    goto :goto_5d

    .line 88
    :catchall_57
    move-exception v3

    .line 89
    :try_start_58
    new-instance v5, Lkofua/AyZ;

    .line 90
    .line 91
    invoke-direct {v5, v3}, Lkofua/AyZ;-><init>(Ljava/lang/Throwable;)V

    .line 92
    .line 93
    .line 94
    :goto_5d
    invoke-static {v5}, Lkofua/URY;->BN(Ljava/lang/Object;)Ljava/lang/Throwable;

    .line 95
    .line 96
    .line 97
    move-result-object v3

    .line 98
    const/4 v6, 0x1

    .line 99
    if-eqz v3, :cond_74

    .line 100
    .line 101
    invoke-static {v3}, Lkofua/QjK;->uckb(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 102
    .line 103
    .line 104
    move-result-object v3

    .line 105
    invoke-virtual {v1, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object v1

    .line 109
    new-instance v3, Lkofua/FKjb;

    .line 110
    .line 111
    invoke-direct {v3, v6}, Lkofua/FKjb;-><init>(I)V

    .line 112
    .line 113
    .line 114
    invoke-static {v1, v3}, Lkofua/JbZ;->eZX(Ljava/lang/String;Ljava/util/function/Consumer;)V

    .line 115
    .line 116
    .line 117
    :cond_74
    instance-of v1, v5, Lkofua/AyZ;

    .line 118
    .line 119
    const/4 v3, 0x0

    .line 120
    if-eqz v1, :cond_7a

    .line 121
    .line 122
    move-object v5, v3

    .line 123
    :cond_7a
    check-cast v5, Lorg/json/JSONObject;

    .line 124
    .line 125
    if-nez v5, :cond_8a

    .line 126
    .line 127
    invoke-static {}, Lkofua/KYA;->zHq()Z

    .line 128
    .line 129
    .line 130
    move-result v0

    .line 131
    if-nez v0, :cond_88

    .line 132
    .line 133
    invoke-static {}, Lkofua/KYA;->Xxo()Z

    .line 134
    .line 135
    .line 136
    move-result v4
    :try_end_88
    .catchall {:try_start_58 .. :try_end_88} :catchall_28

    .line 137
    :cond_88
    monitor-exit v2

    .line 138
    return v4

    .line 139
    :cond_8a
    :try_start_8a
    const-string v1, "tag_name"

    .line 140
    .line 141
    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 142
    .line 143
    .line 144
    move-result-object v1

    .line 145
    invoke-static {}, Lkofua/QjK;->UfJ()Landroid/content/SharedPreferences;

    .line 146
    .line 147
    .line 148
    move-result-object v7

    .line 149
    const-string v8, "subtitle_dict_latest_version"

    .line 150
    .line 151
    invoke-interface {v7, v8, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object v7

    .line 155
    if-nez v7, :cond_9e

    .line 156
    .line 157
    const-string v7, ""

    .line 158
    .line 159
    :cond_9e
    invoke-virtual {v7, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 160
    .line 161
    .line 162
    move-result v7

    .line 163
    if-eqz v7, :cond_aa

    .line 164
    .line 165
    invoke-static {}, Lkofua/KYA;->zHq()Z

    .line 166
    .line 167
    .line 168
    move-result v7

    .line 169
    if-nez v7, :cond_1ae

    .line 170
    .line 171
    :cond_aa
    const-string v7, "body"

    .line 172
    .line 173
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 174
    .line 175
    .line 176
    move-result-object v7

    .line 177
    if-eqz v7, :cond_b8

    .line 178
    .line 179
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    .line 180
    .line 181
    .line 182
    move-result v8
    :try_end_b6
    .catchall {:try_start_8a .. :try_end_b6} :catchall_28

    .line 183
    if-nez v8, :cond_b9

    .line 184
    .line 185
    :cond_b8
    move-object v7, v3

    .line 186
    :cond_b9
    if-nez v7, :cond_bd

    .line 187
    .line 188
    monitor-exit v2

    .line 189
    return v4

    .line 190
    :cond_bd
    :try_start_bd
    const-string v8, "assets"

    .line 191
    .line 192
    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 193
    .line 194
    .line 195
    move-result-object v5

    .line 196
    if-eqz v5, :cond_d2

    .line 197
    .line 198
    invoke-virtual {v5, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 199
    .line 200
    .line 201
    move-result-object v5

    .line 202
    if-eqz v5, :cond_d2

    .line 203
    .line 204
    const-string v8, "browser_download_url"

    .line 205
    .line 206
    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 207
    .line 208
    .line 209
    move-result-object v5

    .line 210
    goto :goto_d3

    .line 211
    :cond_d2
    move-object v5, v3

    .line 212
    :goto_d3
    if-eqz v5, :cond_db

    .line 213
    .line 214
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    .line 215
    .line 216
    .line 217
    move-result v8
    :try_end_d9
    .catchall {:try_start_bd .. :try_end_d9} :catchall_28

    .line 218
    if-nez v8, :cond_dc

    .line 219
    .line 220
    :cond_db
    move-object v5, v3

    .line 221
    :cond_dc
    if-nez v5, :cond_e0

    .line 222
    .line 223
    monitor-exit v2

    .line 224
    return v4

    .line 225
    :cond_e0
    :try_start_e0
    sget-object v8, Lkofua/IZQ;->uckb:Lkofua/Hcq;

    .line 226
    .line 227
    invoke-static {}, Lkofua/VLC;->zHq()Lkofua/NTG;

    .line 228
    .line 229
    .line 230
    move-result-object v8

    .line 231
    sget-object v9, Lkofua/NTG;->BN:Lkofua/NTG;

    .line 232
    .line 233
    if-ne v8, v9, :cond_f0

    .line 234
    .line 235
    const-string v8, "https://ghfast.top/"

    .line 236
    .line 237
    invoke-virtual {v8, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 238
    .line 239
    .line 240
    move-result-object v5
    :try_end_f0
    .catchall {:try_start_e0 .. :try_end_f0} :catchall_28

    .line 241
    :cond_f0
    :try_start_f0
    new-instance v8, Ljava/io/FileOutputStream;

    .line 242
    .line 243
    sget-object v9, Lkofua/KYA;->eZX:Lkofua/Hcq;

    .line 244
    .line 245
    invoke-virtual {v9}, Lkofua/Hcq;->getValue()Ljava/lang/Object;

    .line 246
    .line 247
    .line 248
    move-result-object v9

    .line 249
    check-cast v9, Ljava/io/File;

    .line 250
    .line 251
    invoke-direct {v8, v9}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_fd
    .catchall {:try_start_f0 .. :try_end_fd} :catchall_11a

    .line 252
    .line 253
    .line 254
    :try_start_fd
    new-instance v9, Ljava/util/zip/GZIPInputStream;

    .line 255
    .line 256
    new-instance v10, Ljava/net/URL;

    .line 257
    .line 258
    invoke-direct {v10, v5}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 259
    .line 260
    .line 261
    invoke-virtual {v10}, Ljava/net/URL;->openStream()Ljava/io/InputStream;

    .line 262
    .line 263
    .line 264
    move-result-object v5

    .line 265
    invoke-direct {v9, v5}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_10b
    .catchall {:try_start_fd .. :try_end_10b} :catchall_11c

    .line 266
    .line 267
    .line 268
    :try_start_10b
    invoke-static {v9, v8}, Lkofua/rtf;->vuD(Ljava/io/InputStream;Ljava/io/OutputStream;)J

    .line 269
    .line 270
    .line 271
    move-result-wide v10
    :try_end_10f
    .catchall {:try_start_10b .. :try_end_10f} :catchall_11e

    .line 272
    :try_start_10f
    invoke-virtual {v9}, Ljava/util/zip/GZIPInputStream;->close()V
    :try_end_112
    .catchall {:try_start_10f .. :try_end_112} :catchall_11c

    .line 273
    .line 274
    .line 275
    :try_start_112
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V

    .line 276
    .line 277
    .line 278
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 279
    .line 280
    .line 281
    move-result-object v5
    :try_end_119
    .catchall {:try_start_112 .. :try_end_119} :catchall_11a

    .line 282
    goto :goto_131

    .line 283
    :catchall_11a
    move-exception v5

    .line 284
    goto :goto_12b

    .line 285
    :catchall_11c
    move-exception v5

    .line 286
    goto :goto_125

    .line 287
    :catchall_11e
    move-exception v5

    .line 288
    :try_start_11f
    throw v5
    :try_end_120
    .catchall {:try_start_11f .. :try_end_120} :catchall_120

    .line 289
    :catchall_120
    move-exception v10

    .line 290
    :try_start_121
    invoke-static {v9, v5}, Lkofua/Ljd;->uckb(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 291
    .line 292
    .line 293
    throw v10
    :try_end_125
    .catchall {:try_start_121 .. :try_end_125} :catchall_11c

    .line 294
    :goto_125
    :try_start_125
    throw v5
    :try_end_126
    .catchall {:try_start_125 .. :try_end_126} :catchall_126

    .line 295
    :catchall_126
    move-exception v9

    .line 296
    :try_start_127
    invoke-static {v8, v5}, Lkofua/Ljd;->uckb(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 297
    .line 298
    .line 299
    throw v9
    :try_end_12b
    .catchall {:try_start_127 .. :try_end_12b} :catchall_11a

    .line 300
    :goto_12b
    :try_start_12b
    new-instance v8, Lkofua/AyZ;

    .line 301
    .line 302
    invoke-direct {v8, v5}, Lkofua/AyZ;-><init>(Ljava/lang/Throwable;)V

    .line 303
    .line 304
    .line 305
    move-object v5, v8

    .line 306
    :goto_131
    nop

    .line 307
    instance-of v8, v5, Lkofua/AyZ;

    .line 308
    .line 309
    if-nez v8, :cond_18d

    .line 310
    .line 311
    move-object v8, v5

    .line 312
    check-cast v8, Ljava/lang/Number;

    .line 313
    .line 314
    invoke-virtual {v8}, Ljava/lang/Number;->longValue()J

    .line 315
    .line 316
    .line 317
    sget-object v8, Lkofua/KYA;->eZX:Lkofua/Hcq;

    .line 318
    .line 319
    invoke-virtual {v8}, Lkofua/Hcq;->getValue()Ljava/lang/Object;

    .line 320
    .line 321
    .line 322
    move-result-object v9

    .line 323
    check-cast v9, Ljava/io/File;

    .line 324
    .line 325
    invoke-static {v9}, Lkofua/bMob;->Zek(Ljava/io/File;)Ljava/lang/String;

    .line 326
    .line 327
    .line 328
    move-result-object v9

    .line 329
    invoke-virtual {v9, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 330
    .line 331
    .line 332
    move-result v7

    .line 333
    if-eqz v7, :cond_184

    .line 334
    .line 335
    invoke-static {}, Lkofua/KYA;->Nygb()Ljava/io/File;

    .line 336
    .line 337
    .line 338
    move-result-object v7

    .line 339
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    .line 340
    .line 341
    .line 342
    move-result v9

    .line 343
    if-eqz v9, :cond_159

    .line 344
    .line 345
    move-object v3, v7

    .line 346
    :cond_159
    if-eqz v3, :cond_162

    .line 347
    .line 348
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 349
    .line 350
    .line 351
    move-result v3

    .line 352
    if-nez v3, :cond_162

    .line 353
    .line 354
    goto :goto_184

    .line 355
    :cond_162
    invoke-virtual {v8}, Lkofua/Hcq;->getValue()Ljava/lang/Object;

    .line 356
    .line 357
    .line 358
    move-result-object v3

    .line 359
    check-cast v3, Ljava/io/File;

    .line 360
    .line 361
    invoke-static {}, Lkofua/KYA;->Nygb()Ljava/io/File;

    .line 362
    .line 363
    .line 364
    move-result-object v7

    .line 365
    invoke-virtual {v3, v7}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 366
    .line 367
    .line 368
    move-result v3

    .line 369
    if-eqz v3, :cond_184

    .line 370
    .line 371
    invoke-static {}, Lkofua/QjK;->UfJ()Landroid/content/SharedPreferences;

    .line 372
    .line 373
    .line 374
    move-result-object v0

    .line 375
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 376
    .line 377
    .line 378
    move-result-object v0

    .line 379
    const-string v3, "subtitle_dict_latest_version"

    .line 380
    .line 381
    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 382
    .line 383
    .line 384
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_182
    .catchall {:try_start_12b .. :try_end_182} :catchall_28

    .line 385
    .line 386
    .line 387
    monitor-exit v2

    .line 388
    return v6

    .line 389
    :cond_184
    :goto_184
    :try_start_184
    invoke-virtual {v8}, Lkofua/Hcq;->getValue()Ljava/lang/Object;

    .line 390
    .line 391
    .line 392
    move-result-object v1

    .line 393
    check-cast v1, Ljava/io/File;

    .line 394
    .line 395
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 396
    .line 397
    .line 398
    :cond_18d
    invoke-static {v5}, Lkofua/URY;->BN(Ljava/lang/Object;)Ljava/lang/Throwable;

    .line 399
    .line 400
    .line 401
    move-result-object v1

    .line 402
    if-eqz v1, :cond_1ae

    .line 403
    .line 404
    invoke-static {v1}, Lkofua/QjK;->uckb(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 405
    .line 406
    .line 407
    move-result-object v1

    .line 408
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 409
    .line 410
    .line 411
    move-result-object v0

    .line 412
    new-instance v1, Lkofua/FKjb;

    .line 413
    .line 414
    invoke-direct {v1, v6}, Lkofua/FKjb;-><init>(I)V

    .line 415
    .line 416
    .line 417
    invoke-static {v0, v1}, Lkofua/JbZ;->eZX(Ljava/lang/String;Ljava/util/function/Consumer;)V

    .line 418
    .line 419
    .line 420
    sget-object v0, Lkofua/KYA;->eZX:Lkofua/Hcq;

    .line 421
    .line 422
    invoke-virtual {v0}, Lkofua/Hcq;->getValue()Ljava/lang/Object;

    .line 423
    .line 424
    .line 425
    move-result-object v0

    .line 426
    check-cast v0, Ljava/io/File;

    .line 427
    .line 428
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 429
    .line 430
    .line 431
    :cond_1ae
    invoke-static {}, Lkofua/KYA;->zHq()Z

    .line 432
    .line 433
    .line 434
    move-result v0

    .line 435
    if-nez v0, :cond_1b8

    .line 436
    .line 437
    invoke-static {}, Lkofua/KYA;->Xxo()Z

    .line 438
    .line 439
    .line 440
    move-result v4
    :try_end_1b8
    .catchall {:try_start_184 .. :try_end_1b8} :catchall_28

    .line 441
    :cond_1b8
    monitor-exit v2

    .line 442
    return v4

    .line 443
    :goto_1ba
    :try_start_1ba
    monitor-exit v2
    :try_end_1bb
    .catchall {:try_start_1ba .. :try_end_1bb} :catchall_28

    .line 444
    throw v0
.end method

.method public static Nygb()Ljava/io/File;
    .registers 1

    .line 1
    sget-object v0, Lkofua/KYA;->jAJ:Lkofua/Hcq;

    .line 2
    .line 3
    invoke-virtual {v0}, Lkofua/Hcq;->getValue()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Ljava/io/File;

    .line 8
    .line 9
    return-object v0
.end method

.method public static final UfJ(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 1
    new-instance v0, Lorg/json/JSONObject;

    .line 2
    .line 3
    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Lorg/json/JSONArray;

    .line 7
    .line 8
    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 9
    .line 10
    .line 11
    new-instance v2, Lorg/json/JSONObject;

    .line 12
    .line 13
    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 14
    .line 15
    .line 16
    const-string v3, "from"

    .line 17
    .line 18
    const/4 v4, 0x0

    .line 19
    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 20
    .line 21
    .line 22
    const-string v3, "location"

    .line 23
    .line 24
    const/4 v4, 0x2

    .line 25
    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 26
    .line 27
    .line 28
    const-string v3, "to"

    .line 29
    .line 30
    const/16 v4, 0x270f

    .line 31
    .line 32
    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 33
    .line 34
    .line 35
    const-string v3, "content"

    .line 36
    .line 37
    invoke-virtual {v2, v3, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 38
    .line 39
    .line 40
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 41
    .line 42
    .line 43
    const-string p0, "body"

    .line 44
    .line 45
    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 46
    .line 47
    .line 48
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    return-object p0
.end method

.method public static Xxo()Z
    .registers 6

    .line 1
    invoke-static {}, Lkofua/KYA;->zHq()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x1

    .line 6
    if-eqz v0, :cond_8

    .line 7
    .line 8
    return v1

    .line 9
    :cond_8
    :try_start_8
    new-instance v0, Ljava/net/URL;

    .line 10
    .line 11
    const-string v2, "https://archive.biliimg.com/bfs/archive/566adec17e127bf92aed21832db0206ccecc8caa.png"

    .line 12
    .line 13
    invoke-direct {v0, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0}, Ljava/net/URL;->openStream()Ljava/io/InputStream;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    instance-of v2, v0, Ljava/io/BufferedInputStream;

    .line 21
    .line 22
    if-eqz v2, :cond_1c

    .line 23
    .line 24
    check-cast v0, Ljava/io/BufferedInputStream;

    .line 25
    .line 26
    goto :goto_24

    .line 27
    :catchall_1a
    move-exception v0

    .line 28
    goto :goto_87

    .line 29
    :cond_1c
    new-instance v2, Ljava/io/BufferedInputStream;

    .line 30
    .line 31
    const/16 v3, 0x2000

    .line 32
    .line 33
    invoke-direct {v2, v0, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_23
    .catchall {:try_start_8 .. :try_end_23} :catchall_1a

    .line 34
    .line 35
    .line 36
    move-object v0, v2

    .line 37
    :goto_24
    :try_start_24
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    .line 38
    .line 39
    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 40
    .line 41
    .line 42
    sget-object v3, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    .line 43
    .line 44
    iput-object v3, v2, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 45
    .line 46
    const/4 v3, 0x0

    .line 47
    invoke-static {v0, v3, v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 48
    .line 49
    .line 50
    move-result-object v2

    .line 51
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getByteCount()I

    .line 52
    .line 53
    .line 54
    move-result v3

    .line 55
    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    .line 56
    .line 57
    .line 58
    move-result-object v3

    .line 59
    invoke-virtual {v2, v3}, Landroid/graphics/Bitmap;->copyPixelsToBuffer(Ljava/nio/Buffer;)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 63
    .line 64
    .line 65
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;
    :try_end_43
    .catchall {:try_start_24 .. :try_end_43} :catchall_80

    .line 66
    .line 67
    .line 68
    :try_start_43
    invoke-interface {v0}, Ljava/io/Closeable;->close()V

    .line 69
    .line 70
    .line 71
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getInt()I

    .line 72
    .line 73
    .line 74
    move-result v0

    .line 75
    new-array v0, v0, [B

    .line 76
    .line 77
    invoke-virtual {v3, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 78
    .line 79
    .line 80
    new-instance v2, Ljava/io/FileOutputStream;

    .line 81
    .line 82
    invoke-static {}, Lkofua/KYA;->Nygb()Ljava/io/File;

    .line 83
    .line 84
    .line 85
    move-result-object v3

    .line 86
    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_58
    .catchall {:try_start_43 .. :try_end_58} :catchall_1a

    .line 87
    .line 88
    .line 89
    :try_start_58
    new-instance v3, Ljava/util/zip/GZIPInputStream;

    .line 90
    .line 91
    new-instance v4, Ljava/io/ByteArrayInputStream;

    .line 92
    .line 93
    invoke-direct {v4, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 94
    .line 95
    .line 96
    invoke-direct {v3, v4}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_62
    .catchall {:try_start_58 .. :try_end_62} :catchall_71

    .line 97
    .line 98
    .line 99
    :try_start_62
    invoke-static {v3, v2}, Lkofua/rtf;->vuD(Ljava/io/InputStream;Ljava/io/OutputStream;)J

    .line 100
    .line 101
    .line 102
    move-result-wide v4
    :try_end_66
    .catchall {:try_start_62 .. :try_end_66} :catchall_73

    .line 103
    :try_start_66
    invoke-virtual {v3}, Ljava/util/zip/GZIPInputStream;->close()V
    :try_end_69
    .catchall {:try_start_66 .. :try_end_69} :catchall_71

    .line 104
    .line 105
    .line 106
    :try_start_69
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 107
    .line 108
    .line 109
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 110
    .line 111
    .line 112
    move-result-object v0
    :try_end_70
    .catchall {:try_start_69 .. :try_end_70} :catchall_1a

    .line 113
    goto :goto_8d

    .line 114
    :catchall_71
    move-exception v0

    .line 115
    goto :goto_7a

    .line 116
    :catchall_73
    move-exception v0

    .line 117
    :try_start_74
    throw v0
    :try_end_75
    .catchall {:try_start_74 .. :try_end_75} :catchall_75

    .line 118
    :catchall_75
    move-exception v4

    .line 119
    :try_start_76
    invoke-static {v3, v0}, Lkofua/Ljd;->uckb(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 120
    .line 121
    .line 122
    throw v4
    :try_end_7a
    .catchall {:try_start_76 .. :try_end_7a} :catchall_71

    .line 123
    :goto_7a
    :try_start_7a
    throw v0
    :try_end_7b
    .catchall {:try_start_7a .. :try_end_7b} :catchall_7b

    .line 124
    :catchall_7b
    move-exception v3

    .line 125
    :try_start_7c
    invoke-static {v2, v0}, Lkofua/Ljd;->uckb(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 126
    .line 127
    .line 128
    throw v3
    :try_end_80
    .catchall {:try_start_7c .. :try_end_80} :catchall_1a

    .line 129
    :catchall_80
    move-exception v2

    .line 130
    :try_start_81
    throw v2
    :try_end_82
    .catchall {:try_start_81 .. :try_end_82} :catchall_82

    .line 131
    :catchall_82
    move-exception v3

    .line 132
    :try_start_83
    invoke-static {v0, v2}, Lkofua/Ljd;->uckb(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 133
    .line 134
    .line 135
    throw v3
    :try_end_87
    .catchall {:try_start_83 .. :try_end_87} :catchall_1a

    .line 136
    :goto_87
    new-instance v2, Lkofua/AyZ;

    .line 137
    .line 138
    invoke-direct {v2, v0}, Lkofua/AyZ;-><init>(Ljava/lang/Throwable;)V

    .line 139
    .line 140
    .line 141
    move-object v0, v2

    .line 142
    :goto_8d
    nop

    .line 143
    instance-of v2, v0, Lkofua/AyZ;

    .line 144
    .line 145
    if-nez v2, :cond_98

    .line 146
    .line 147
    check-cast v0, Ljava/lang/Number;

    .line 148
    .line 149
    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    .line 150
    .line 151
    .line 152
    return v1

    .line 153
    :cond_98
    invoke-static {v0}, Lkofua/URY;->BN(Ljava/lang/Object;)Ljava/lang/Throwable;

    .line 154
    .line 155
    .line 156
    move-result-object v0

    .line 157
    if-eqz v0, :cond_b7

    .line 158
    .line 159
    invoke-static {v0}, Lkofua/QjK;->uckb(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 160
    .line 161
    .line 162
    move-result-object v0

    .line 163
    const-string v2, "failed to download subtitle convert dict from cdn\n"

    .line 164
    .line 165
    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 166
    .line 167
    .line 168
    move-result-object v0

    .line 169
    new-instance v2, Lkofua/FKjb;

    .line 170
    .line 171
    invoke-direct {v2, v1}, Lkofua/FKjb;-><init>(I)V

    .line 172
    .line 173
    .line 174
    invoke-static {v0, v2}, Lkofua/JbZ;->eZX(Ljava/lang/String;Ljava/util/function/Consumer;)V

    .line 175
    .line 176
    .line 177
    invoke-static {}, Lkofua/KYA;->Nygb()Ljava/io/File;

    .line 178
    .line 179
    .line 180
    move-result-object v0

    .line 181
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 182
    .line 183
    .line 184
    :cond_b7
    const/4 v0, 0x0

    .line 185
    return v0
.end method

.method public static final Zed(Ljava/lang/String;)Ljava/lang/String;
    .registers 15

    .line 1
    new-instance v0, Lorg/json/JSONObject;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    const-string v1, "body"

    .line 7
    .line 8
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 9
    .line 10
    .line 11
    move-result-object v2

    .line 12
    if-nez v2, :cond_e

    .line 13
    .line 14
    return-object p0

    .line 15
    :cond_e
    invoke-static {v2}, Lkofua/VLC;->BN(Lorg/json/JSONArray;)Lkofua/AIpb;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    invoke-static {p0}, Lkofua/QRC;->kwj(Lkofua/rLcb;)Ljava/util/List;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    new-instance v3, Ljava/util/ArrayList;

    .line 24
    .line 25
    const/16 v4, 0xa

    .line 26
    .line 27
    invoke-static {p0, v4}, Lkofua/TOpb;->PxV(Ljava/lang/Iterable;I)I

    .line 28
    .line 29
    .line 30
    move-result v5

    .line 31
    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 32
    .line 33
    .line 34
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 35
    .line 36
    .line 37
    move-result-object v5

    .line 38
    :goto_25
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 39
    .line 40
    .line 41
    move-result v6

    .line 42
    const-string v7, "content"

    .line 43
    .line 44
    if-eqz v6, :cond_8b

    .line 45
    .line 46
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object v6

    .line 50
    check-cast v6, Lorg/json/JSONObject;

    .line 51
    .line 52
    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v6

    .line 56
    invoke-static {v6}, Lkofua/NFk;->MMY(Ljava/lang/String;)Ljava/util/List;

    .line 57
    .line 58
    .line 59
    move-result-object v7

    .line 60
    invoke-interface {v7}, Ljava/util/List;->size()I

    .line 61
    .line 62
    .line 63
    move-result v8

    .line 64
    const/4 v9, 0x1

    .line 65
    if-ne v8, v9, :cond_43

    .line 66
    .line 67
    goto :goto_87

    .line 68
    :cond_43
    new-instance v6, Ljava/lang/StringBuilder;

    .line 69
    .line 70
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 71
    .line 72
    .line 73
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 74
    .line 75
    .line 76
    move-result-object v7

    .line 77
    :goto_4c
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    .line 78
    .line 79
    .line 80
    move-result v8

    .line 81
    if-eqz v8, :cond_7b

    .line 82
    .line 83
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    move-result-object v8

    .line 87
    check-cast v8, Ljava/lang/String;

    .line 88
    .line 89
    invoke-static {v8}, Lkofua/NFk;->Zek(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 90
    .line 91
    .line 92
    move-result-object v8

    .line 93
    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object v8

    .line 97
    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 98
    .line 99
    .line 100
    sget-object v9, Lkofua/KYA;->kycb:Lkofua/fhhb;

    .line 101
    .line 102
    iget-object v9, v9, Lkofua/fhhb;->BN:Ljava/util/regex/Pattern;

    .line 103
    .line 104
    invoke-virtual {v9, v8}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 105
    .line 106
    .line 107
    move-result-object v8

    .line 108
    invoke-virtual {v8}, Ljava/util/regex/Matcher;->matches()Z

    .line 109
    .line 110
    .line 111
    move-result v8

    .line 112
    if-eqz v8, :cond_77

    .line 113
    .line 114
    const/16 v8, 0x20

    .line 115
    .line 116
    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 117
    .line 118
    .line 119
    goto :goto_4c

    .line 120
    :cond_77
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 121
    .line 122
    .line 123
    goto :goto_4c

    .line 124
    :cond_7b
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 125
    .line 126
    .line 127
    move-result-object v6

    .line 128
    invoke-static {v6}, Lkofua/NFk;->yKg(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 129
    .line 130
    .line 131
    move-result-object v6

    .line 132
    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 133
    .line 134
    .line 135
    move-result-object v6

    .line 136
    :goto_87
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 137
    .line 138
    .line 139
    goto :goto_25

    .line 140
    :cond_8b
    sget-object v5, Lkofua/jnjb;->DKw:Lkofua/kCI;

    .line 141
    .line 142
    invoke-virtual {v5}, Lkofua/nNob;->BN()Ljava/lang/Object;

    .line 143
    .line 144
    .line 145
    move-result-object v5

    .line 146
    check-cast v5, Ljava/lang/String;

    .line 147
    .line 148
    const-string v6, "ai"

    .line 149
    .line 150
    invoke-static {v5, v6}, Lkofua/dfA;->kycb(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 151
    .line 152
    .line 153
    move-result v8

    .line 154
    const/4 v9, 0x0

    .line 155
    if-eqz v8, :cond_cf

    .line 156
    .line 157
    invoke-static {}, Lkofua/dHH;->BN()Lkofua/Jcmb;

    .line 158
    .line 159
    .line 160
    move-result-object v8

    .line 161
    if-eqz v8, :cond_b0

    .line 162
    .line 163
    iget-object v10, v8, Lkofua/Jcmb;->BN:Ljava/lang/Object;

    .line 164
    .line 165
    check-cast v10, Ljava/lang/String;

    .line 166
    .line 167
    iget-object v8, v8, Lkofua/Jcmb;->jAJ:Ljava/lang/Object;

    .line 168
    .line 169
    check-cast v8, Ljava/lang/String;

    .line 170
    .line 171
    new-instance v11, Lkofua/dDM;

    .line 172
    .line 173
    invoke-direct {v11, v10, v8}, Lkofua/dDM;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 174
    .line 175
    .line 176
    goto :goto_b1

    .line 177
    :cond_b0
    move-object v11, v9

    .line 178
    :goto_b1
    :try_start_b1
    invoke-static {v3}, Lapp/revanced/bilibili/ext/AiSubtitleHook;->translateSubtitles(Ljava/util/List;)Ljava/util/List;

    move-result-object v3
    :try_end_bd
    .catchall {:try_start_b1 .. :try_end_bd} :catchall_be

    .line 190
    goto :goto_c5

    .line 191
    :catchall_be
    move-exception v3

    .line 192
    new-instance v8, Lkofua/AyZ;

    .line 193
    .line 194
    invoke-direct {v8, v3}, Lkofua/AyZ;-><init>(Ljava/lang/Throwable;)V

    .line 195
    .line 196
    .line 197
    move-object v3, v8

    .line 198
    :goto_c5
    nop

    .line 199
    instance-of v8, v3, Lkofua/AyZ;

    .line 200
    .line 201
    if-eqz v8, :cond_cc

    .line 202
    .line 203
    sget-object v3, Lkofua/MwS;->BN:Lkofua/MwS;

    .line 204
    .line 205
    :cond_cc
    check-cast v3, Ljava/util/List;

    .line 206
    .line 207
    goto :goto_e4

    .line 208
    :cond_cf
    const-string v8, "microsoft"

    .line 209
    .line 210
    invoke-static {v5, v8}, Lkofua/dfA;->kycb(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 211
    .line 212
    .line 213
    move-result v8

    .line 214
    if-eqz v8, :cond_de

    .line 215
    .line 216
    sget-object v8, Lkofua/tEab;->NNp:Lkofua/MSv;

    .line 217
    .line 218
    invoke-virtual {v8, v3}, Lkofua/zbl;->epI(Ljava/util/List;)Ljava/util/List;

    .line 219
    .line 220
    .line 221
    move-result-object v3

    .line 222
    goto :goto_e4

    .line 223
    :cond_de
    sget-object v8, Lkofua/eeM;->NNp:Lkofua/ASn;

    .line 224
    .line 225
    invoke-virtual {v8, v3}, Lkofua/zbl;->epI(Ljava/util/List;)Ljava/util/List;

    .line 226
    .line 227
    .line 228
    move-result-object v3

    .line 229
    :goto_e4
    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    .line 230
    .line 231
    .line 232
    move-result v8

    .line 233
    const-string v10, "biliroaming_ai_subtitle_translation_failed"

    .line 234
    .line 235
    if-eqz v8, :cond_fe

    .line 236
    .line 237
    invoke-static {v5, v6}, Lkofua/dfA;->kycb(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 238
    .line 239
    .line 240
    move-result p0

    .line 241
    if-eqz p0, :cond_f7

    .line 242
    .line 243
    invoke-static {v10}, Lapp/revanced/bilibili/utils/Utils;->NNp(Ljava/lang/String;)Ljava/lang/String;

    .line 244
    .line 245
    .line 246
    move-result-object p0

    .line 247
    goto :goto_f9

    .line 248
    :cond_f7
    const-string p0, "\u5b57\u5e55\u7ffb\u8bd1\u5931\u8d25\uff0c\u8bf7\u68c0\u67e5\u7f51\u7edc\u662f\u5426\u53ef\u4ee5\u8bbf\u95ee\u7ffb\u8bd1\u670d\u52a1\u63d0\u4f9b\u5546"

    .line 249
    .line 250
    :goto_f9
    invoke-static {p0}, Lkofua/KYA;->UfJ(Ljava/lang/String;)Ljava/lang/String;

    .line 251
    .line 252
    .line 253
    move-result-object p0

    .line 254
    return-object p0

    .line 255
    :cond_fe
    new-instance v8, Ljava/util/ArrayList;

    .line 256
    .line 257
    invoke-static {v3, v4}, Lkofua/TOpb;->PxV(Ljava/lang/Iterable;I)I

    .line 258
    .line 259
    .line 260
    move-result v4

    .line 261
    invoke-direct {v8, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 262
    .line 263
    .line 264
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 265
    .line 266
    .line 267
    move-result-object v3

    .line 268
    :goto_10b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 269
    .line 270
    .line 271
    move-result v4

    .line 272
    const/4 v11, 0x0

    .line 273
    if-eqz v4, :cond_130

    .line 274
    .line 275
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 276
    .line 277
    .line 278
    move-result-object v4

    .line 279
    check-cast v4, Ljava/lang/String;

    .line 280
    .line 281
    const-string v12, "\u3002\u3002\u3002"

    .line 282
    .line 283
    const-string v13, "..."

    .line 284
    .line 285
    invoke-static {v4, v12, v13, v11}, Lkofua/hNe;->VDkb(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    .line 286
    .line 287
    .line 288
    move-result-object v4

    .line 289
    const-string v11, "\uff0c"

    .line 290
    .line 291
    invoke-static {v4, v11}, Lkofua/NFk;->sEu(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 292
    .line 293
    .line 294
    move-result-object v4

    .line 295
    const-string v11, "\u3002"

    .line 296
    .line 297
    invoke-static {v4, v11}, Lkofua/NFk;->sEu(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 298
    .line 299
    .line 300
    move-result-object v4

    .line 301
    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 302
    .line 303
    .line 304
    goto :goto_10b

    .line 305
    :cond_130
    invoke-static {v5, v6}, Lkofua/dfA;->kycb(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 306
    .line 307
    .line 308
    move-result v3

    .line 309
    if-eqz v3, :cond_188

    .line 310
    .line 311
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 312
    .line 313
    .line 314
    move-result v3

    .line 315
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 316
    .line 317
    .line 318
    move-result v4

    .line 319
    if-ne v4, v3, :cond_17f

    .line 320
    .line 321
    invoke-virtual {v8}, Ljava/util/ArrayList;->isEmpty()Z

    .line 322
    .line 323
    .line 324
    move-result v3

    .line 325
    if-eqz v3, :cond_147

    .line 326
    .line 327
    goto :goto_15d

    .line 328
    :cond_147
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 329
    .line 330
    .line 331
    move-result v3

    .line 332
    move v4, v11

    .line 333
    :cond_14c
    if-ge v4, v3, :cond_15d

    .line 334
    .line 335
    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 336
    .line 337
    .line 338
    move-result-object v5

    .line 339
    add-int/lit8 v4, v4, 0x1

    .line 340
    .line 341
    check-cast v5, Ljava/lang/String;

    .line 342
    .line 343
    invoke-static {v5}, Lkofua/NFk;->jnl(Ljava/lang/CharSequence;)Z

    .line 344
    .line 345
    .line 346
    move-result v5

    .line 347
    if-eqz v5, :cond_14c

    .line 348
    .line 349
    goto :goto_17f

    .line 350
    :cond_15d
    :goto_15d
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 351
    .line 352
    .line 353
    move-result v3

    .line 354
    move v4, v11

    .line 355
    :goto_162
    if-ge v4, v3, :cond_1a6

    .line 356
    .line 357
    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 358
    .line 359
    .line 360
    move-result-object v5

    .line 361
    add-int/lit8 v4, v4, 0x1

    .line 362
    .line 363
    add-int/lit8 v6, v11, 0x1

    .line 364
    .line 365
    if-ltz v11, :cond_17b

    .line 366
    .line 367
    check-cast v5, Ljava/lang/String;

    .line 368
    .line 369
    invoke-interface {p0, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 370
    .line 371
    .line 372
    move-result-object v10

    .line 373
    check-cast v10, Lorg/json/JSONObject;

    .line 374
    .line 375
    invoke-virtual {v10, v7, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 376
    .line 377
    .line 378
    move v11, v6

    .line 379
    goto :goto_162

    .line 380
    :cond_17b
    invoke-static {}, Lkofua/paE;->strb()V

    .line 381
    .line 382
    .line 383
    throw v9

    .line 384
    :cond_17f
    :goto_17f
    invoke-static {v10}, Lapp/revanced/bilibili/utils/Utils;->NNp(Ljava/lang/String;)Ljava/lang/String;

    .line 385
    .line 386
    .line 387
    move-result-object p0

    .line 388
    invoke-static {p0}, Lkofua/KYA;->UfJ(Ljava/lang/String;)Ljava/lang/String;

    .line 389
    .line 390
    .line 391
    move-result-object p0

    .line 392
    return-object p0

    .line 393
    :cond_188
    invoke-static {p0, v8}, Lkofua/xMgb;->Ogvb(Ljava/util/List;Ljava/util/List;)Ljava/util/ArrayList;

    .line 394
    .line 395
    .line 396
    move-result-object p0

    .line 397
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 398
    .line 399
    .line 400
    move-result v3

    .line 401
    :goto_190
    if-ge v11, v3, :cond_1a6

    .line 402
    .line 403
    invoke-virtual {p0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 404
    .line 405
    .line 406
    move-result-object v4

    .line 407
    add-int/lit8 v11, v11, 0x1

    .line 408
    .line 409
    check-cast v4, Lkofua/Jcmb;

    .line 410
    .line 411
    iget-object v5, v4, Lkofua/Jcmb;->BN:Ljava/lang/Object;

    .line 412
    .line 413
    check-cast v5, Lorg/json/JSONObject;

    .line 414
    .line 415
    iget-object v4, v4, Lkofua/Jcmb;->jAJ:Ljava/lang/Object;

    .line 416
    .line 417
    check-cast v4, Ljava/lang/String;

    .line 418
    .line 419
    invoke-virtual {v5, v7, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 420
    .line 421
    .line 422
    goto :goto_190

    .line 423
    :cond_1a6
    invoke-static {v2}, Lkofua/KYA;->BN(Lorg/json/JSONArray;)Lorg/json/JSONArray;

    .line 424
    .line 425
    .line 426
    move-result-object p0

    .line 427
    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 428
    .line 429
    .line 430
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 431
    .line 432
    .line 433
    move-result-object p0

    .line 434
    return-object p0
.end method

.method public static final eZX(Ljava/lang/String;)F
    .registers 5

    .line 1
    const/4 v0, 0x1

    .line 2
    new-array v1, v0, [C

    .line 3
    .line 4
    const/4 v2, 0x0

    .line 5
    const/16 v3, 0x3a

    .line 6
    .line 7
    aput-char v3, v1, v2

    .line 8
    .line 9
    const/4 v3, 0x6

    .line 10
    invoke-static {p0, v1, v2, v3}, Lkofua/NFk;->zSp(Ljava/lang/CharSequence;[CII)Ljava/util/List;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    check-cast v1, Ljava/lang/String;

    .line 19
    .line 20
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    check-cast v0, Ljava/lang/String;

    .line 25
    .line 26
    const/4 v2, 0x2

    .line 27
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    check-cast p0, Ljava/lang/String;

    .line 32
    .line 33
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 34
    .line 35
    .line 36
    move-result v1

    .line 37
    mul-int/lit16 v1, v1, 0xe10

    .line 38
    .line 39
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 40
    .line 41
    .line 42
    move-result v0

    .line 43
    mul-int/lit8 v0, v0, 0x3c

    .line 44
    .line 45
    add-int/2addr v0, v1

    .line 46
    int-to-float v0, v0

    .line 47
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 48
    .line 49
    .line 50
    move-result p0

    .line 51
    add-float/2addr p0, v0

    .line 52
    return p0
.end method

.method public static jAJ(Ljava/lang/String;)Ljava/lang/String;
    .registers 20

    .line 1
    new-instance v0, Lorg/json/JSONArray;

    .line 2
    .line 3
    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Lorg/json/JSONObject;

    .line 7
    .line 8
    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 9
    .line 10
    .line 11
    const-string v2, "body"

    .line 12
    .line 13
    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    invoke-static/range {p0 .. p0}, Lkofua/NFk;->MMY(Ljava/lang/String;)Ljava/util/List;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    new-instance v3, Ljava/util/ArrayList;

    .line 22
    .line 23
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 24
    .line 25
    .line 26
    invoke-static {v2}, Lkofua/xMgb;->hTbb(Ljava/util/List;)Lkofua/Obnb;

    .line 27
    .line 28
    .line 29
    move-result-object v4

    .line 30
    invoke-virtual {v4}, Lkofua/Obnb;->iterator()Ljava/util/Iterator;

    .line 31
    .line 32
    .line 33
    move-result-object v4

    .line 34
    const/4 v6, 0x0

    .line 35
    move v7, v6

    .line 36
    const/4 v8, -0x1

    .line 37
    const/4 v9, -0x1

    .line 38
    const/4 v10, -0x1

    .line 39
    const/4 v11, -0x1

    .line 40
    :goto_27
    move-object v12, v4

    .line 41
    check-cast v12, Lkofua/sEu;

    .line 42
    .line 43
    iget-object v13, v12, Lkofua/sEu;->eZX:Ljava/lang/Object;

    .line 44
    .line 45
    check-cast v13, Ljava/util/Iterator;

    .line 46
    .line 47
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    .line 48
    .line 49
    .line 50
    move-result v13

    .line 51
    if-eqz v13, :cond_13b

    .line 52
    .line 53
    invoke-virtual {v12}, Lkofua/sEu;->next()Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    move-result-object v12

    .line 57
    check-cast v12, Lkofua/cgU;

    .line 58
    .line 59
    iget v13, v12, Lkofua/cgU;->BN:I

    .line 60
    .line 61
    iget-object v12, v12, Lkofua/cgU;->jAJ:Ljava/lang/Object;

    .line 62
    .line 63
    check-cast v12, Ljava/lang/String;

    .line 64
    .line 65
    const/16 v15, 0xa

    .line 66
    .line 67
    const/16 v16, 0x2c

    .line 68
    .line 69
    const/4 v5, 0x1

    .line 70
    if-nez v7, :cond_c7

    .line 71
    .line 72
    const-string v14, "[Events]"

    .line 73
    .line 74
    invoke-static {v12, v14, v6}, Lkofua/hNe;->MEl(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 75
    .line 76
    .line 77
    move-result v14

    .line 78
    if-eqz v14, :cond_c7

    .line 79
    .line 80
    add-int/2addr v13, v5

    .line 81
    invoke-interface {v2, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 82
    .line 83
    .line 84
    move-result-object v7

    .line 85
    check-cast v7, Ljava/lang/String;

    .line 86
    .line 87
    const-string v8, "Format:"

    .line 88
    .line 89
    invoke-static {v7, v8, v6}, Lkofua/hNe;->MEl(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 90
    .line 91
    .line 92
    move-result v9

    .line 93
    const/4 v10, 0x0

    .line 94
    const-string v11, "invalid ass subtitle"

    .line 95
    .line 96
    if-eqz v9, :cond_c3

    .line 97
    .line 98
    invoke-static {v7, v8}, Lkofua/NFk;->FF(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object v7

    .line 102
    new-array v8, v5, [C

    .line 103
    .line 104
    aput-char v16, v8, v6

    .line 105
    .line 106
    const/4 v9, 0x2

    .line 107
    invoke-static {v7, v8, v15, v9}, Lkofua/NFk;->zSp(Ljava/lang/CharSequence;[CII)Ljava/util/List;

    .line 108
    .line 109
    .line 110
    move-result-object v7

    .line 111
    new-instance v8, Ljava/util/ArrayList;

    .line 112
    .line 113
    invoke-static {v7, v15}, Lkofua/TOpb;->PxV(Ljava/lang/Iterable;I)I

    .line 114
    .line 115
    .line 116
    move-result v9

    .line 117
    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    .line 118
    .line 119
    .line 120
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 121
    .line 122
    .line 123
    move-result-object v7

    .line 124
    :goto_7b
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    .line 125
    .line 126
    .line 127
    move-result v9

    .line 128
    if-eqz v9, :cond_93

    .line 129
    .line 130
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 131
    .line 132
    .line 133
    move-result-object v9

    .line 134
    check-cast v9, Ljava/lang/String;

    .line 135
    .line 136
    invoke-static {v9}, Lkofua/NFk;->Zek(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 137
    .line 138
    .line 139
    move-result-object v9

    .line 140
    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 141
    .line 142
    .line 143
    move-result-object v9

    .line 144
    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 145
    .line 146
    .line 147
    goto :goto_7b

    .line 148
    :cond_93
    const-string v7, "Layer"

    .line 149
    .line 150
    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    .line 151
    .line 152
    .line 153
    move-result v7

    .line 154
    const-string v9, "Start"

    .line 155
    .line 156
    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    .line 157
    .line 158
    .line 159
    move-result v9

    .line 160
    const-string v12, "End"

    .line 161
    .line 162
    invoke-virtual {v8, v12}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    .line 163
    .line 164
    .line 165
    move-result v12

    .line 166
    const-string v13, "Text"

    .line 167
    .line 168
    invoke-virtual {v8, v13}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    .line 169
    .line 170
    .line 171
    move-result v8

    .line 172
    const/4 v13, -0x1

    .line 173
    if-eq v7, v13, :cond_bf

    .line 174
    .line 175
    if-eq v9, v13, :cond_bf

    .line 176
    .line 177
    if-eq v12, v13, :cond_bf

    .line 178
    .line 179
    if-eq v8, v13, :cond_bf

    .line 180
    .line 181
    move-object/from16 v17, v1

    .line 182
    .line 183
    move-object/from16 v18, v2

    .line 184
    .line 185
    move v2, v6

    .line 186
    move v11, v8

    .line 187
    move v10, v12

    .line 188
    move v8, v7

    .line 189
    move v7, v5

    .line 190
    goto/16 :goto_134

    .line 191
    .line 192
    :cond_bf
    invoke-static {v11}, Lkofua/udd;->kycb(Ljava/lang/String;)V

    .line 193
    .line 194
    .line 195
    return-object v10

    .line 196
    :cond_c3
    invoke-static {v11}, Lkofua/udd;->kycb(Ljava/lang/String;)V

    .line 197
    .line 198
    .line 199
    return-object v10

    .line 200
    :cond_c7
    const/4 v13, -0x1

    .line 201
    const-string v14, "Dialogue:"

    .line 202
    .line 203
    invoke-static {v12, v14, v6}, Lkofua/hNe;->MEl(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 204
    .line 205
    .line 206
    move-result v17

    .line 207
    if-eqz v17, :cond_12f

    .line 208
    .line 209
    invoke-static {v12, v14}, Lkofua/NFk;->FF(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 210
    .line 211
    .line 212
    move-result-object v12

    .line 213
    invoke-static {v12}, Lkofua/NFk;->Zek(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 214
    .line 215
    .line 216
    move-result-object v12

    .line 217
    invoke-virtual {v12}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 218
    .line 219
    .line 220
    move-result-object v12

    .line 221
    new-array v5, v5, [C

    .line 222
    .line 223
    aput-char v16, v5, v6

    .line 224
    .line 225
    const/4 v14, 0x2

    .line 226
    invoke-static {v12, v5, v15, v14}, Lkofua/NFk;->zSp(Ljava/lang/CharSequence;[CII)Ljava/util/List;

    .line 227
    .line 228
    .line 229
    move-result-object v5

    .line 230
    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 231
    .line 232
    .line 233
    move-result-object v12

    .line 234
    check-cast v12, Ljava/lang/String;

    .line 235
    .line 236
    invoke-interface {v5, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 237
    .line 238
    .line 239
    move-result-object v14

    .line 240
    check-cast v14, Ljava/lang/String;

    .line 241
    .line 242
    invoke-interface {v5, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 243
    .line 244
    .line 245
    move-result-object v15

    .line 246
    check-cast v15, Ljava/lang/String;

    .line 247
    .line 248
    invoke-interface {v5, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 249
    .line 250
    .line 251
    move-result-object v5

    .line 252
    check-cast v5, Ljava/lang/String;

    .line 253
    .line 254
    new-instance v13, Lkofua/MUcb;

    .line 255
    .line 256
    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 257
    .line 258
    .line 259
    move-result v12

    .line 260
    invoke-static {v14}, Lkofua/KYA;->eZX(Ljava/lang/String;)F

    .line 261
    .line 262
    .line 263
    move-result v14

    .line 264
    invoke-static {v15}, Lkofua/KYA;->eZX(Ljava/lang/String;)F

    .line 265
    .line 266
    .line 267
    move-result v15

    .line 268
    sget-object v6, Lkofua/KYA;->vuD:Lkofua/fhhb;

    .line 269
    .line 270
    move-object/from16 v17, v1

    .line 271
    .line 272
    const-string v1, ""

    .line 273
    .line 274
    invoke-virtual {v6, v5, v1}, Lkofua/fhhb;->kycb(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 275
    .line 276
    .line 277
    move-result-object v1

    .line 278
    const-string v5, "\\h"

    .line 279
    .line 280
    const-string v6, " "

    .line 281
    .line 282
    move-object/from16 v18, v2

    .line 283
    .line 284
    const/4 v2, 0x0

    .line 285
    invoke-static {v1, v5, v6, v2}, Lkofua/hNe;->VDkb(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    .line 286
    .line 287
    .line 288
    move-result-object v1

    .line 289
    const-string v5, "\\N"

    .line 290
    .line 291
    const-string v6, "\n"

    .line 292
    .line 293
    invoke-static {v1, v5, v6, v2}, Lkofua/hNe;->VDkb(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    .line 294
    .line 295
    .line 296
    move-result-object v1

    .line 297
    invoke-direct {v13, v12, v14, v15, v1}, Lkofua/MUcb;-><init>(IFFLjava/lang/String;)V

    .line 298
    .line 299
    .line 300
    invoke-virtual {v3, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 301
    .line 302
    .line 303
    goto :goto_134

    .line 304
    :cond_12f
    move-object/from16 v17, v1

    .line 305
    .line 306
    move-object/from16 v18, v2

    .line 307
    .line 308
    move v2, v6

    .line 309
    :goto_134
    move v6, v2

    .line 310
    move-object/from16 v1, v17

    .line 311
    .line 312
    move-object/from16 v2, v18

    .line 313
    .line 314
    goto/16 :goto_27

    .line 315
    .line 316
    :cond_13b
    move-object/from16 v17, v1

    .line 317
    .line 318
    move v2, v6

    .line 319
    new-instance v1, Ljava/util/LinkedHashMap;

    .line 320
    .line 321
    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 322
    .line 323
    .line 324
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 325
    .line 326
    .line 327
    move-result v4

    .line 328
    :goto_147
    if-ge v6, v4, :cond_177

    .line 329
    .line 330
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 331
    .line 332
    .line 333
    move-result-object v2

    .line 334
    add-int/lit8 v6, v6, 0x1

    .line 335
    .line 336
    move-object v5, v2

    .line 337
    check-cast v5, Lkofua/MUcb;

    .line 338
    .line 339
    iget v7, v5, Lkofua/MUcb;->jAJ:F

    .line 340
    .line 341
    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 342
    .line 343
    .line 344
    move-result-object v7

    .line 345
    iget v5, v5, Lkofua/MUcb;->eZX:F

    .line 346
    .line 347
    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 348
    .line 349
    .line 350
    move-result-object v5

    .line 351
    new-instance v8, Lkofua/Jcmb;

    .line 352
    .line 353
    invoke-direct {v8, v7, v5}, Lkofua/Jcmb;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 354
    .line 355
    .line 356
    invoke-virtual {v1, v8}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 357
    .line 358
    .line 359
    move-result-object v5

    .line 360
    if-nez v5, :cond_171

    .line 361
    .line 362
    new-instance v5, Ljava/util/ArrayList;

    .line 363
    .line 364
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 365
    .line 366
    .line 367
    invoke-interface {v1, v8, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 368
    .line 369
    .line 370
    :cond_171
    check-cast v5, Ljava/util/List;

    .line 371
    .line 372
    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 373
    .line 374
    .line 375
    goto :goto_147

    .line 376
    :cond_177
    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    .line 377
    .line 378
    .line 379
    move-result-object v1

    .line 380
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 381
    .line 382
    .line 383
    move-result-object v1

    .line 384
    :goto_17f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 385
    .line 386
    .line 387
    move-result v2

    .line 388
    if-eqz v2, :cond_1d3

    .line 389
    .line 390
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 391
    .line 392
    .line 393
    move-result-object v2

    .line 394
    check-cast v2, Ljava/util/Map$Entry;

    .line 395
    .line 396
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 397
    .line 398
    .line 399
    move-result-object v3

    .line 400
    check-cast v3, Lkofua/Jcmb;

    .line 401
    .line 402
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 403
    .line 404
    .line 405
    move-result-object v2

    .line 406
    check-cast v2, Ljava/util/List;

    .line 407
    .line 408
    new-instance v4, Lkofua/Kjh;

    .line 409
    .line 410
    const/4 v5, 0x6

    .line 411
    invoke-direct {v4, v5}, Lkofua/Kjh;-><init>(I)V

    .line 412
    .line 413
    .line 414
    invoke-static {v2, v4}, Lkofua/xMgb;->tFv(Ljava/util/List;Ljava/util/Comparator;)Ljava/util/List;

    .line 415
    .line 416
    .line 417
    move-result-object v6

    .line 418
    new-instance v10, Lkofua/kLmb;

    .line 419
    .line 420
    const/4 v9, 0x2

    .line 421
    invoke-direct {v10, v9}, Lkofua/kLmb;-><init>(I)V

    .line 422
    .line 423
    .line 424
    const/16 v11, 0x1e

    .line 425
    .line 426
    const-string v7, "\n"

    .line 427
    .line 428
    const/4 v8, 0x0

    .line 429
    const/4 v9, 0x0

    .line 430
    invoke-static/range {v6 .. v11}, Lkofua/xMgb;->epI(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkofua/VAx;I)Ljava/lang/String;

    .line 431
    .line 432
    .line 433
    move-result-object v2

    .line 434
    new-instance v4, Lorg/json/JSONObject;

    .line 435
    .line 436
    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 437
    .line 438
    .line 439
    const-string v5, "from"

    .line 440
    .line 441
    iget-object v6, v3, Lkofua/Jcmb;->BN:Ljava/lang/Object;

    .line 442
    .line 443
    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 444
    .line 445
    .line 446
    const-string v5, "to"

    .line 447
    .line 448
    iget-object v3, v3, Lkofua/Jcmb;->jAJ:Ljava/lang/Object;

    .line 449
    .line 450
    invoke-virtual {v4, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 451
    .line 452
    .line 453
    const-string v3, "location"

    .line 454
    .line 455
    const/4 v9, 0x2

    .line 456
    invoke-virtual {v4, v3, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 457
    .line 458
    .line 459
    const-string v3, "content"

    .line 460
    .line 461
    invoke-virtual {v4, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 462
    .line 463
    .line 464
    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 465
    .line 466
    .line 467
    goto :goto_17f

    .line 468
    :cond_1d3
    invoke-virtual/range {v17 .. v17}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 469
    .line 470
    .line 471
    move-result-object v0

    .line 472
    return-object v0
.end method

.method public static final kycb(D)Ljava/lang/String;
    .registers 5

    .line 1
    double-to-int v0, p0

    .line 2
    int-to-double v1, v0

    .line 3
    sub-double/2addr p0, v1

    .line 4
    const-wide v1, 0x408f400000000000L    # 1000.0

    .line 5
    .line 6
    .line 7
    .line 8
    .line 9
    mul-double/2addr p0, v1

    .line 10
    double-to-int p0, p0

    .line 11
    rem-int/lit8 p1, v0, 0x3c

    .line 12
    .line 13
    div-int/lit8 v0, v0, 0x3c

    .line 14
    .line 15
    rem-int/lit8 v1, v0, 0x3c

    .line 16
    .line 17
    div-int/lit8 v0, v0, 0x3c

    .line 18
    .line 19
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    filled-new-array {v0, v1, p1, p0}, [Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    const/4 p1, 0x4

    .line 40
    invoke-static {p0, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    const-string p1, "%02d:%02d:%02d,%03d"

    .line 45
    .line 46
    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    return-object p0
.end method

.method public static trK(Ljava/lang/String;)Ljava/lang/String;
    .registers 21

    .line 1
    new-instance v0, Lorg/json/JSONArray;

    .line 2
    .line 3
    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Lorg/json/JSONObject;

    .line 7
    .line 8
    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 9
    .line 10
    .line 11
    const-string v2, "body"

    .line 12
    .line 13
    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    new-instance v2, Ljava/lang/StringBuilder;

    .line 18
    .line 19
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 20
    .line 21
    .line 22
    new-instance v3, Lkofua/ZxX;

    .line 23
    .line 24
    move-object/from16 v4, p0

    .line 25
    .line 26
    invoke-direct {v3, v4}, Lkofua/ZxX;-><init>(Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    const/4 v4, 0x0

    .line 30
    move v6, v4

    .line 31
    const/4 v7, 0x0

    .line 32
    :goto_1f
    invoke-virtual {v3}, Lkofua/ZxX;->hasNext()Z

    .line 33
    .line 34
    .line 35
    move-result v8

    .line 36
    const-string v9, "content"

    .line 37
    .line 38
    const-string v10, "location"

    .line 39
    .line 40
    const-string v11, "to"

    .line 41
    .line 42
    const-string v12, "from"

    .line 43
    .line 44
    const/4 v13, 0x2

    .line 45
    if-eqz v8, :cond_162

    .line 46
    .line 47
    invoke-virtual {v3}, Lkofua/ZxX;->next()Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object v8

    .line 51
    check-cast v8, Ljava/lang/String;

    .line 52
    .line 53
    sget-object v14, Lkofua/KYA;->NNp:Lkofua/fhhb;

    .line 54
    .line 55
    invoke-static {v14, v8}, Lkofua/fhhb;->jAJ(Lkofua/fhhb;Ljava/lang/CharSequence;)Lkofua/Tsy;

    .line 56
    .line 57
    .line 58
    move-result-object v14

    .line 59
    const/4 v15, 0x1

    .line 60
    if-eqz v14, :cond_c4

    .line 61
    .line 62
    invoke-virtual {v14}, Lkofua/Tsy;->BN()Ljava/util/List;

    .line 63
    .line 64
    .line 65
    move-result-object v14

    .line 66
    check-cast v14, Lkofua/gLA;

    .line 67
    .line 68
    invoke-virtual {v14, v15}, Lkofua/gLA;->get(I)Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object v16

    .line 72
    check-cast v16, Ljava/lang/String;

    .line 73
    .line 74
    invoke-virtual {v14, v13}, Lkofua/gLA;->get(I)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    move-result-object v17

    .line 78
    check-cast v17, Ljava/lang/String;

    .line 79
    .line 80
    const/4 v15, 0x3

    .line 81
    invoke-virtual {v14, v15}, Lkofua/gLA;->get(I)Ljava/lang/Object;

    .line 82
    .line 83
    .line 84
    move-result-object v15

    .line 85
    check-cast v15, Ljava/lang/String;

    .line 86
    .line 87
    const/4 v13, 0x4

    .line 88
    invoke-virtual {v14, v13}, Lkofua/gLA;->get(I)Ljava/lang/Object;

    .line 89
    .line 90
    .line 91
    move-result-object v13

    .line 92
    check-cast v13, Ljava/lang/String;

    .line 93
    .line 94
    const/4 v5, 0x5

    .line 95
    invoke-virtual {v14, v5}, Lkofua/gLA;->get(I)Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    move-result-object v5

    .line 99
    check-cast v5, Ljava/lang/String;

    .line 100
    .line 101
    move-object/from16 v18, v1

    .line 102
    .line 103
    const/4 v1, 0x6

    .line 104
    invoke-virtual {v14, v1}, Lkofua/gLA;->get(I)Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object v1

    .line 108
    check-cast v1, Ljava/lang/String;

    .line 109
    .line 110
    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->length()I

    .line 111
    .line 112
    .line 113
    move-result v14

    .line 114
    const-string v19, "0"

    .line 115
    .line 116
    if-nez v14, :cond_77

    .line 117
    .line 118
    move-object/from16 v16, v19

    .line 119
    .line 120
    :cond_77
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 121
    .line 122
    .line 123
    move-result v14

    .line 124
    mul-int/lit16 v14, v14, 0xe10

    .line 125
    .line 126
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 127
    .line 128
    .line 129
    move-result v16

    .line 130
    mul-int/lit8 v16, v16, 0x3c

    .line 131
    .line 132
    add-int v14, v16, v14

    .line 133
    .line 134
    int-to-float v14, v14

    .line 135
    move-object/from16 v16, v3

    .line 136
    .line 137
    const/16 v3, 0x2c

    .line 138
    .line 139
    move/from16 v17, v4

    .line 140
    .line 141
    const/16 v4, 0x2e

    .line 142
    .line 143
    invoke-virtual {v15, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    .line 144
    .line 145
    .line 146
    move-result-object v15

    .line 147
    invoke-static {v15}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 148
    .line 149
    .line 150
    move-result v15

    .line 151
    add-float/2addr v15, v14

    .line 152
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    .line 153
    .line 154
    .line 155
    move-result v14

    .line 156
    if-nez v14, :cond_9f

    .line 157
    .line 158
    move-object/from16 v13, v19

    .line 159
    .line 160
    :cond_9f
    invoke-static {v13}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 161
    .line 162
    .line 163
    move-result v13

    .line 164
    mul-int/lit16 v13, v13, 0xe10

    .line 165
    .line 166
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 167
    .line 168
    .line 169
    move-result v5

    .line 170
    mul-int/lit8 v5, v5, 0x3c

    .line 171
    .line 172
    add-int/2addr v5, v13

    .line 173
    int-to-float v5, v5

    .line 174
    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    .line 175
    .line 176
    .line 177
    move-result-object v1

    .line 178
    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 179
    .line 180
    .line 181
    move-result v1

    .line 182
    add-float/2addr v1, v5

    .line 183
    invoke-static {v15}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 184
    .line 185
    .line 186
    move-result-object v3

    .line 187
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 188
    .line 189
    .line 190
    move-result-object v1

    .line 191
    new-instance v4, Lkofua/Jcmb;

    .line 192
    .line 193
    invoke-direct {v4, v3, v1}, Lkofua/Jcmb;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 194
    .line 195
    .line 196
    goto :goto_cb

    .line 197
    :cond_c4
    move-object/from16 v18, v1

    .line 198
    .line 199
    move-object/from16 v16, v3

    .line 200
    .line 201
    move/from16 v17, v4

    .line 202
    .line 203
    const/4 v4, 0x0

    .line 204
    :goto_cb
    if-eqz v4, :cond_e3

    .line 205
    .line 206
    iget-object v1, v4, Lkofua/Jcmb;->BN:Ljava/lang/Object;

    .line 207
    .line 208
    check-cast v1, Ljava/lang/Number;

    .line 209
    .line 210
    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    .line 211
    .line 212
    .line 213
    move-result v1

    .line 214
    iget-object v3, v4, Lkofua/Jcmb;->jAJ:Ljava/lang/Object;

    .line 215
    .line 216
    check-cast v3, Ljava/lang/Number;

    .line 217
    .line 218
    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    .line 219
    .line 220
    .line 221
    move-result v3

    .line 222
    move v4, v1

    .line 223
    move v6, v3

    .line 224
    const/4 v7, 0x1

    .line 225
    const/4 v8, 0x0

    .line 226
    goto/16 :goto_15c

    .line 227
    .line 228
    :cond_e3
    if-eqz v7, :cond_12f

    .line 229
    .line 230
    invoke-static {v8}, Lkofua/NFk;->jnl(Ljava/lang/CharSequence;)Z

    .line 231
    .line 232
    .line 233
    move-result v1

    .line 234
    if-nez v1, :cond_12f

    .line 235
    .line 236
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    .line 237
    .line 238
    .line 239
    move-result v1

    .line 240
    if-lez v1, :cond_f6

    .line 241
    .line 242
    const/16 v1, 0xa

    .line 243
    .line 244
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 245
    .line 246
    .line 247
    :cond_f6
    sget-object v1, Lkofua/KYA;->uckb:Lkofua/fhhb;

    .line 248
    .line 249
    const-string v3, ""

    .line 250
    .line 251
    invoke-virtual {v1, v8, v3}, Lkofua/fhhb;->kycb(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 252
    .line 253
    .line 254
    move-result-object v1

    .line 255
    const-string v4, "&amp;"

    .line 256
    .line 257
    const-string v5, "&"

    .line 258
    .line 259
    const/4 v8, 0x0

    .line 260
    invoke-static {v1, v4, v5, v8}, Lkofua/hNe;->VDkb(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    .line 261
    .line 262
    .line 263
    move-result-object v1

    .line 264
    const-string v4, "&lt;"

    .line 265
    .line 266
    const-string v5, "<"

    .line 267
    .line 268
    invoke-static {v1, v4, v5, v8}, Lkofua/hNe;->VDkb(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    .line 269
    .line 270
    .line 271
    move-result-object v1

    .line 272
    const-string v4, "&gt;"

    .line 273
    .line 274
    const-string v5, ">"

    .line 275
    .line 276
    invoke-static {v1, v4, v5, v8}, Lkofua/hNe;->VDkb(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    .line 277
    .line 278
    .line 279
    move-result-object v1

    .line 280
    const-string v4, "&lrm;"

    .line 281
    .line 282
    invoke-static {v1, v4, v3, v8}, Lkofua/hNe;->VDkb(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    .line 283
    .line 284
    .line 285
    move-result-object v1

    .line 286
    const-string v4, "&rlm;"

    .line 287
    .line 288
    invoke-static {v1, v4, v3, v8}, Lkofua/hNe;->VDkb(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    .line 289
    .line 290
    .line 291
    move-result-object v1

    .line 292
    const-string v3, "&nbsp;"

    .line 293
    .line 294
    const-string v4, " "

    .line 295
    .line 296
    invoke-static {v1, v3, v4, v8}, Lkofua/hNe;->VDkb(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    .line 297
    .line 298
    .line 299
    move-result-object v1

    .line 300
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 301
    .line 302
    .line 303
    goto :goto_15a

    .line 304
    :cond_12f
    const/4 v8, 0x0

    .line 305
    if-eqz v7, :cond_15a

    .line 306
    .line 307
    new-instance v1, Lorg/json/JSONObject;

    .line 308
    .line 309
    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 310
    .line 311
    .line 312
    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 313
    .line 314
    .line 315
    move-result-object v3

    .line 316
    invoke-virtual {v1, v12, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 317
    .line 318
    .line 319
    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 320
    .line 321
    .line 322
    move-result-object v3

    .line 323
    invoke-virtual {v1, v11, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 324
    .line 325
    .line 326
    const/4 v3, 0x2

    .line 327
    invoke-virtual {v1, v10, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 328
    .line 329
    .line 330
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 331
    .line 332
    .line 333
    move-result-object v2

    .line 334
    invoke-virtual {v1, v9, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 335
    .line 336
    .line 337
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 338
    .line 339
    .line 340
    new-instance v1, Ljava/lang/StringBuilder;

    .line 341
    .line 342
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 343
    .line 344
    .line 345
    move-object v2, v1

    .line 346
    move v7, v8

    .line 347
    :cond_15a
    :goto_15a
    move/from16 v4, v17

    .line 348
    .line 349
    :goto_15c
    move-object/from16 v3, v16

    .line 350
    .line 351
    move-object/from16 v1, v18

    .line 352
    .line 353
    goto/16 :goto_1f

    .line 354
    .line 355
    :cond_162
    move-object/from16 v18, v1

    .line 356
    .line 357
    move/from16 v17, v4

    .line 358
    .line 359
    if-eqz v7, :cond_189

    .line 360
    .line 361
    new-instance v1, Lorg/json/JSONObject;

    .line 362
    .line 363
    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 364
    .line 365
    .line 366
    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 367
    .line 368
    .line 369
    move-result-object v3

    .line 370
    invoke-virtual {v1, v12, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 371
    .line 372
    .line 373
    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 374
    .line 375
    .line 376
    move-result-object v3

    .line 377
    invoke-virtual {v1, v11, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 378
    .line 379
    .line 380
    const/4 v3, 0x2

    .line 381
    invoke-virtual {v1, v10, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 382
    .line 383
    .line 384
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 385
    .line 386
    .line 387
    move-result-object v2

    .line 388
    invoke-virtual {v1, v9, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 389
    .line 390
    .line 391
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 392
    .line 393
    .line 394
    :cond_189
    invoke-virtual/range {v18 .. v18}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 395
    .line 396
    .line 397
    move-result-object v0

    .line 398
    return-object v0
.end method

.method public static vuD(Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 1
    new-instance v0, Lorg/json/JSONObject;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    const-string p0, "body"

    .line 7
    .line 8
    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    if-nez p0, :cond_12

    .line 13
    .line 14
    new-instance p0, Lorg/json/JSONArray;

    .line 15
    .line 16
    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    .line 17
    .line 18
    .line 19
    :cond_12
    new-instance v0, Ljava/lang/StringBuilder;

    .line 20
    .line 21
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 22
    .line 23
    .line 24
    const/4 v1, 0x0

    .line 25
    const/4 v2, 0x1

    .line 26
    :goto_19
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    .line 27
    .line 28
    .line 29
    move-result v3

    .line 30
    if-ge v1, v3, :cond_76

    .line 31
    .line 32
    add-int/lit8 v3, v1, 0x1

    .line 33
    .line 34
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    .line 35
    .line 36
    .line 37
    move-result-object v1

    .line 38
    const-string v4, "content"

    .line 39
    .line 40
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object v4

    .line 44
    const-string v5, "from"

    .line 45
    .line 46
    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    .line 47
    .line 48
    .line 49
    move-result-wide v5

    .line 50
    const-string v7, "to"

    .line 51
    .line 52
    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    .line 53
    .line 54
    .line 55
    move-result-wide v7

    .line 56
    add-int/lit8 v1, v2, 0x1

    .line 57
    .line 58
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    const/16 v2, 0xa

    .line 62
    .line 63
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 64
    .line 65
    .line 66
    invoke-static {v5, v6}, Lkofua/KYA;->kycb(D)Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object v5

    .line 70
    invoke-static {v7, v8}, Lkofua/KYA;->kycb(D)Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object v6

    .line 74
    new-instance v7, Ljava/lang/StringBuilder;

    .line 75
    .line 76
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 77
    .line 78
    .line 79
    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 80
    .line 81
    .line 82
    const-string v5, " --> "

    .line 83
    .line 84
    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    .line 86
    .line 87
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 88
    .line 89
    .line 90
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object v5

    .line 94
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    .line 96
    .line 97
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 98
    .line 99
    .line 100
    invoke-static {v4}, Lkofua/NFk;->Zek(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 101
    .line 102
    .line 103
    move-result-object v2

    .line 104
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    move-result-object v2

    .line 108
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 109
    .line 110
    .line 111
    const-string v2, "\n\n"

    .line 112
    .line 113
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    .line 115
    .line 116
    move v2, v1

    .line 117
    move v1, v3

    .line 118
    goto :goto_19

    .line 119
    :cond_76
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object p0

    .line 123
    return-object p0
.end method

.method public static final zHq()Z
    .registers 1

    .line 1
    invoke-static {}, Lkofua/KYA;->Nygb()Ljava/io/File;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    return v0
.end method


# virtual methods
.method public final uckb(Z)Lkofua/cAK;
    .registers 3

    .line 1
    sget-object v0, Lkofua/KYA;->Xxo:Lkofua/cAK;

    .line 2
    .line 3
    if-nez p1, :cond_7

    .line 4
    .line 5
    if-eqz v0, :cond_7

    .line 6
    .line 7
    return-object v0

    .line 8
    :cond_7
    monitor-enter p0

    .line 9
    :try_start_8
    sget-object v0, Lkofua/KYA;->Xxo:Lkofua/cAK;

    .line 10
    .line 11
    if-nez p1, :cond_e

    .line 12
    .line 13
    if-nez v0, :cond_16

    .line 14
    .line 15
    :cond_e
    invoke-static {}, Lkofua/KYA;->Nygb()Ljava/io/File;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    invoke-static {p1}, Lkofua/KCn;->trK(Ljava/io/File;)Lkofua/cAK;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    :cond_16
    sput-object v0, Lkofua/KYA;->Xxo:Lkofua/cAK;
    :try_end_18
    .catchall {:try_start_8 .. :try_end_18} :catchall_1a

    .line 24
    .line 25
    monitor-exit p0

    .line 26
    return-object v0

    .line 27
    :catchall_1a
    move-exception p1

    .line 28
    monitor-exit p0

    .line 29
    throw p1
.end method
