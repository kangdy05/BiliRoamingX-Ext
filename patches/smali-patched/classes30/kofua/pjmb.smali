.class public final Lkofua/pjmb;
.super Lkofua/ARH;
.source ""


# static fields
.field public static final KHF:Lkofua/pjmb;

.field public static final bitb:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Lkofua/pjmb;

    .line 2
    .line 3
    invoke-direct {v0}, Lkofua/ARH;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lkofua/pjmb;->KHF:Lkofua/pjmb;

    .line 7
    .line 8
    const/4 v0, 0x1

    .line 9
    sput-boolean v0, Lkofua/pjmb;->bitb:Z

    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public final BTn(Lcom/google/protobuf/GeneratedMessageLite;)Ljava/lang/Object;
    .registers 4

    .line 1
    check-cast p1, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;

    .line 2
    .line 3
    invoke-virtual {p1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->getVod()Lcom/bapis/bilibili/playershared/VideoVod;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-static {}, Lkofua/Csh;->bitb()I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    invoke-static {}, Lkofua/Csh;->iHvb()I

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    if-nez v0, :cond_12

    .line 16
    .line 17
    if-eqz v1, :cond_1c

    .line 18
    .line 19
    :cond_12
    const v0, 0x14fd4

    .line 20
    .line 21
    .line 22
    invoke-virtual {p0, v0}, Lcom/bapis/bilibili/playershared/VideoVod;->setFnval(I)V

    .line 23
    .line 24
    .line 25
    const/4 v0, 0x1

    .line 26
    invoke-virtual {p0, v0}, Lcom/bapis/bilibili/playershared/VideoVod;->setFourk(Z)V

    .line 27
    .line 28
    .line 29
    :cond_1c
    invoke-virtual {p1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->getMutableExtraContentMap()Ljava/util/Map;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    const-string v0, "is_need_view_info"

    .line 34
    .line 35
    const-string v1, "true"

    .line 36
    .line 37
    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    invoke-virtual {p1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->getVod()Lcom/bapis/bilibili/playershared/VideoVod;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    invoke-virtual {p0}, Lcom/bapis/bilibili/playershared/VideoVod;->getDownload()I

    .line 45
    .line 46
    .line 47
    const/4 p0, 0x0

    .line 48
    return-object p0
.end method

.method public final KHF()Z
    .registers 1

    .line 1
    sget-boolean p0, Lkofua/pjmb;->bitb:Z

    .line 2
    .line 3
    return p0
.end method

.method public final bitb(Ljava/lang/String;Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/GeneratedMessageLite;Lcom/bilibili/lib/moss/api/MossException;)Lcom/google/protobuf/GeneratedMessageLite;
    .registers 31

    .line 1
    move-object/from16 v1, p2

    check-cast v1, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;

    move-object/from16 v0, p3

    check-cast v0, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;

    .line 2
    sget-object v2, Lkofua/pyS;->bBjb:Lkofua/huw;

    .line 3
    invoke-virtual {v2}, Lkofua/aud;->iHvb()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    .line 4
    sget-object v3, Lkofua/pyS;->evr:Lkofua/huw;

    .line 5
    invoke-virtual {v3}, Lkofua/aud;->iHvb()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    .line 6
    sget-object v4, Lkofua/pyS;->NFK:Lkofua/huw;

    .line 7
    invoke-virtual {v4}, Lkofua/aud;->iHvb()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    .line 8
    sget-object v5, Lkofua/yIz;->evr:Lkofua/hQX;

    .line 9
    invoke-virtual {v5}, Lkofua/hQX;->getValue()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lkofua/yIz;

    if-eqz p4, :cond_3f

    .line 10
    invoke-static/range {p4 .. p4}, Lkofua/IvH;->YAlb(Lcom/bilibili/lib/moss/api/MossException;)Z

    move-result v5

    if-eqz v5, :cond_3e

    goto :goto_3f

    .line 11
    :cond_3e
    throw p4

    .line 12
    :cond_3f
    :goto_3f
    invoke-static {v0}, Lkofua/IvH;->Cmc(Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;)Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;

    move-result-object v5

    if-eqz v5, :cond_50

    .line 13
    invoke-virtual {v5}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;->getBusiness()Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewBusinessInfo;

    move-result-object v7

    if-eqz v7, :cond_50

    invoke-virtual {v7}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewBusinessInfo;->getEpisodeInfo()Lcom/bapis/bilibili/pgc/gateway/player/v2/EpisodeInfo;

    move-result-object v7

    goto :goto_51

    :cond_50
    const/4 v7, 0x0

    .line 14
    :goto_51
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->getVod()Lcom/bapis/bilibili/playershared/VideoVod;

    move-result-object v8

    invoke-virtual {v8}, Lcom/bapis/bilibili/playershared/VideoVod;->getAid()J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    const-wide/16 v15, 0x0

    cmp-long v8, v8, v15

    if-lez v8, :cond_64

    goto :goto_65

    :cond_64
    const/4 v10, 0x0

    :goto_65
    if-eqz v10, :cond_6e

    :goto_67
    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    :goto_6b
    move-wide/from16 v18, v8

    goto :goto_9c

    :cond_6e
    if-eqz v0, :cond_83

    invoke-virtual {v0}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getPlayArc()Lcom/bapis/bilibili/playershared/PlayArc;

    move-result-object v8

    if-eqz v8, :cond_83

    invoke-virtual {v8}, Lcom/bapis/bilibili/playershared/PlayArc;->getAid()J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    cmp-long v8, v8, v15

    if-lez v8, :cond_83

    goto :goto_84

    :cond_83
    const/4 v10, 0x0

    :goto_84
    if-eqz v10, :cond_87

    goto :goto_67

    :cond_87
    if-eqz v7, :cond_92

    invoke-virtual {v7}, Lcom/bapis/bilibili/pgc/gateway/player/v2/EpisodeInfo;->getAid()J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    goto :goto_93

    :cond_92
    const/4 v8, 0x0

    :goto_93
    if-eqz v8, :cond_9a

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    goto :goto_6b

    :cond_9a
    move-wide/from16 v18, v15

    .line 15
    :goto_9c
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->getVod()Lcom/bapis/bilibili/playershared/VideoVod;

    move-result-object v8

    invoke-virtual {v8}, Lcom/bapis/bilibili/playershared/VideoVod;->getCid()J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    cmp-long v8, v8, v15

    if-lez v8, :cond_ad

    goto :goto_ae

    :cond_ad
    const/4 v10, 0x0

    :goto_ae
    if-eqz v10, :cond_b7

    :goto_b0
    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    :goto_b4
    move-wide/from16 v20, v8

    goto :goto_e5

    :cond_b7
    if-eqz v0, :cond_cc

    invoke-virtual {v0}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getPlayArc()Lcom/bapis/bilibili/playershared/PlayArc;

    move-result-object v8

    if-eqz v8, :cond_cc

    invoke-virtual {v8}, Lcom/bapis/bilibili/playershared/PlayArc;->getCid()J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    cmp-long v8, v8, v15

    if-lez v8, :cond_cc

    goto :goto_cd

    :cond_cc
    const/4 v10, 0x0

    :goto_cd
    if-eqz v10, :cond_d0

    goto :goto_b0

    :cond_d0
    if-eqz v7, :cond_db

    invoke-virtual {v7}, Lcom/bapis/bilibili/pgc/gateway/player/v2/EpisodeInfo;->getCid()J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    goto :goto_dc

    :cond_db
    const/4 v8, 0x0

    :goto_dc
    if-eqz v8, :cond_e3

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    goto :goto_b4

    :cond_e3
    move-wide/from16 v20, v15

    .line 16
    :goto_e5
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->getExtraContentMap()Ljava/util/Map;

    move-result-object v8

    const-string v9, "ep_id"

    invoke-static {v9, v8}, Lkofua/IvH;->jEw(Ljava/lang/String;Ljava/util/Map;)J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    cmp-long v8, v8, v15

    if-lez v8, :cond_f8

    goto :goto_f9

    :cond_f8
    const/4 v10, 0x0

    :goto_f9
    if-eqz v10, :cond_102

    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    :goto_ff
    move-wide/from16 v22, v8

    goto :goto_118

    :cond_102
    if-eqz v7, :cond_10e

    invoke-virtual {v7}, Lcom/bapis/bilibili/pgc/gateway/player/v2/EpisodeInfo;->getEpId()I

    move-result v8

    int-to-long v8, v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    goto :goto_10f

    :cond_10e
    const/4 v8, 0x0

    :goto_10f
    if-eqz v8, :cond_116

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    goto :goto_ff

    :cond_116
    move-wide/from16 v22, v15

    .line 17
    :goto_118
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->getExtraContentMap()Ljava/util/Map;

    move-result-object v8

    const-string v9, "season_id"

    invoke-static {v9, v8}, Lkofua/IvH;->jEw(Ljava/lang/String;Ljava/util/Map;)J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    cmp-long v8, v8, v15

    if-lez v8, :cond_12b

    goto :goto_12c

    :cond_12b
    const/4 v10, 0x0

    :goto_12c
    if-eqz v10, :cond_135

    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    :goto_132
    move-wide/from16 v24, v7

    goto :goto_151

    :cond_135
    if-eqz v7, :cond_147

    invoke-virtual {v7}, Lcom/bapis/bilibili/pgc/gateway/player/v2/EpisodeInfo;->getSeasonInfo()Lcom/bapis/bilibili/pgc/gateway/player/v2/SeasonInfo;

    move-result-object v7

    if-eqz v7, :cond_147

    invoke-virtual {v7}, Lcom/bapis/bilibili/pgc/gateway/player/v2/SeasonInfo;->getSeasonId()I

    move-result v7

    int-to-long v7, v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    goto :goto_148

    :cond_147
    const/4 v7, 0x0

    :goto_148
    if-eqz v7, :cond_14f

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    goto :goto_132

    :cond_14f
    move-wide/from16 v24, v15

    .line 18
    :goto_151
    new-instance v17, Lkofua/eqm;

    invoke-direct/range {v17 .. v25}, Lkofua/eqm;-><init>(JJJJ)V

    move-object/from16 v7, v17

    cmp-long v8, v22, v15

    const/4 v10, 0x0

    if-gtz v8, :cond_166

    cmp-long v8, v24, v15

    if-gtz v8, :cond_166

    if-eqz v5, :cond_164

    goto :goto_166

    :cond_164
    move v8, v10

    goto :goto_167

    :cond_166
    :goto_166
    const/4 v8, 0x1

    .line 19
    :goto_167
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->getVod()Lcom/bapis/bilibili/playershared/VideoVod;

    move-result-object v11

    invoke-virtual {v11}, Lcom/bapis/bilibili/playershared/VideoVod;->getDownload()I

    move-result v11

    if-lez v11, :cond_173

    const/4 v11, 0x1

    goto :goto_174

    :cond_173
    move v11, v10

    .line 20
    :goto_174
    invoke-static/range {p4 .. p4}, Lkofua/IvH;->YAlb(Lcom/bilibili/lib/moss/api/MossException;)Z

    move-result v12

    const-string v13, "area_limit"

    if-nez v12, :cond_1a4

    if-eqz v5, :cond_1a8

    invoke-virtual {v5}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;->getViewInfo()Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;

    move-result-object v12

    if-eqz v12, :cond_1a8

    .line 21
    invoke-virtual {v12}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->getDialog()Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;->getType()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14, v13}, Lkofua/IvH;->EtB(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_1a4

    invoke-virtual {v12}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->getEndPage()Lcom/bapis/bilibili/pgc/gateway/player/v2/EndPage;

    move-result-object v12

    invoke-virtual {v12}, Lcom/bapis/bilibili/pgc/gateway/player/v2/EndPage;->getDialog()Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;

    move-result-object v12

    invoke-virtual {v12}, Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;->getType()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12, v13}, Lkofua/IvH;->EtB(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1a8

    :cond_1a4
    move-wide/from16 p1, v15

    goto/16 :goto_215

    :cond_1a8
    if-eqz v0, :cond_1c2

    .line 22
    invoke-virtual {v0}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getViewInfo()Lcom/bapis/bilibili/playershared/ViewInfo;

    move-result-object v12

    if-eqz v12, :cond_1c2

    invoke-virtual {v12}, Lcom/bapis/bilibili/playershared/ViewInfo;->getDialogMapMap()Ljava/util/Map;

    move-result-object v12

    if-eqz v12, :cond_1c2

    invoke-interface {v12}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v12

    if-eqz v12, :cond_1c2

    .line 23
    invoke-interface {v12}, Ljava/util/Collection;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_1c5

    :cond_1c2
    move-wide/from16 p1, v15

    goto :goto_213

    .line 24
    :cond_1c5
    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_1c9
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_1c2

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/bapis/bilibili/playershared/Dialog;

    .line 25
    invoke-virtual {v14}, Lcom/bapis/bilibili/playershared/Dialog;->getTitle()Lcom/bapis/bilibili/playershared/TextInfo;

    move-result-object v17

    move-wide/from16 p1, v15

    invoke-virtual/range {v17 .. v17}, Lcom/bapis/bilibili/playershared/TextInfo;->getText()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14}, Lcom/bapis/bilibili/playershared/Dialog;->getSubtitle()Lcom/bapis/bilibili/playershared/TextInfo;

    move-result-object v14

    invoke-virtual {v14}, Lcom/bapis/bilibili/playershared/TextInfo;->getText()Ljava/lang/String;

    move-result-object v14

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 26
    const-string v14, "\u5730\u533a\u65e0\u6cd5\u89c2\u770b"

    .line 27
    invoke-static {v9, v14, v10}, Lkofua/AxM;->hGN(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v14

    if-nez v14, :cond_215

    .line 28
    const-string v14, "\u5730\u5340\u7121\u6cd5\u89c0\u770b"

    .line 29
    invoke-static {v9, v14, v10}, Lkofua/AxM;->hGN(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v14

    if-nez v14, :cond_215

    .line 30
    const-string v14, "not available in your region"

    const/4 v15, 0x1

    invoke-static {v9, v14, v15}, Lkofua/AxM;->hGN(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v9

    if-eqz v9, :cond_210

    goto :goto_215

    :cond_210
    move-wide/from16 v15, p1

    goto :goto_1c9

    :goto_213
    move v15, v10

    goto :goto_216

    :cond_215
    :goto_215
    const/4 v15, 0x1

    .line 31
    :goto_216
    const-string v14, "type.googleapis.com/bilibili.app.playerunite.pgcanymodel.PGCAnyModel"

    const-string v9, "pay"

    if-nez v8, :cond_22b

    if-eqz v2, :cond_220

    if-nez v15, :cond_22b

    :cond_220
    if-nez p4, :cond_22a

    move-object/from16 v16, v1

    move-object v5, v9

    move v3, v10

    const/4 v15, 0x1

    :goto_227
    move-object v1, v0

    goto/16 :goto_446

    .line 32
    :cond_22a
    throw p4

    :cond_22b
    if-eqz v5, :cond_276

    .line 33
    invoke-virtual {v5}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;->getViewInfo()Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;

    move-result-object v16

    if-eqz v16, :cond_276

    .line 34
    invoke-virtual/range {v16 .. v16}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->getDialog()Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;->getType()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12, v9}, Lkofua/IvH;->EtB(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_27b

    invoke-virtual/range {v16 .. v16}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->getDialog()Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;

    move-result-object v12

    invoke-virtual {v12}, Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;->getType()Ljava/lang/String;

    move-result-object v12

    const-string v10, "vip"

    invoke-static {v12, v10}, Lkofua/IvH;->EtB(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_27b

    invoke-virtual/range {v16 .. v16}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->getEndPage()Lcom/bapis/bilibili/pgc/gateway/player/v2/EndPage;

    move-result-object v12

    invoke-virtual {v12}, Lcom/bapis/bilibili/pgc/gateway/player/v2/EndPage;->getDialog()Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;

    move-result-object v12

    invoke-virtual {v12}, Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;->getType()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12, v9}, Lkofua/IvH;->EtB(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_27b

    invoke-virtual/range {v16 .. v16}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->getEndPage()Lcom/bapis/bilibili/pgc/gateway/player/v2/EndPage;

    move-result-object v12

    invoke-virtual {v12}, Lcom/bapis/bilibili/pgc/gateway/player/v2/EndPage;->getDialog()Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;

    move-result-object v12

    invoke-virtual {v12}, Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;->getType()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12, v10}, Lkofua/IvH;->EtB(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_276

    goto :goto_27b

    :cond_276
    move-object/from16 v16, v1

    move v12, v2

    const/4 v10, 0x0

    goto :goto_27f

    :cond_27b
    :goto_27b
    move-object/from16 v16, v1

    move v12, v2

    const/4 v10, 0x1

    .line 35
    :goto_27f
    iget-wide v1, v7, Lkofua/eqm;->KHF:J

    cmp-long v1, v1, p1

    if-gtz v1, :cond_29e

    .line 36
    iget-wide v1, v7, Lkofua/eqm;->bitb:J

    cmp-long v1, v1, p1

    if-gtz v1, :cond_29e

    .line 37
    iget-wide v1, v7, Lkofua/eqm;->iHvb:J

    cmp-long v1, v1, p1

    if-lez v1, :cond_29c

    .line 38
    iget-wide v1, v7, Lkofua/eqm;->JQF:J

    cmp-long v1, v1, p1

    if-gtz v1, :cond_29e

    if-nez v8, :cond_29c

    if-eqz v15, :cond_29c

    goto :goto_29e

    :cond_29c
    const/4 v1, 0x0

    goto :goto_29f

    :cond_29e
    :goto_29e
    const/4 v1, 0x1

    :goto_29f
    if-nez v15, :cond_2aa

    .line 39
    invoke-static {v0}, Lkofua/IvH;->Ggbb(Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;)Z

    move-result v2

    if-nez v2, :cond_2a8

    goto :goto_2aa

    :cond_2a8
    const/4 v2, 0x0

    goto :goto_2ab

    :cond_2aa
    :goto_2aa
    const/4 v2, 0x1

    :goto_2ab
    if-eqz v11, :cond_2b4

    if-nez v3, :cond_2b4

    if-eqz v15, :cond_2b2

    goto :goto_2b4

    :cond_2b2
    const/4 v15, 0x0

    goto :goto_2b5

    :cond_2b4
    :goto_2b4
    const/4 v15, 0x1

    :goto_2b5
    if-eqz v12, :cond_3da

    if-eqz v1, :cond_3da

    if-nez v10, :cond_3da

    if-eqz v2, :cond_3da

    if-eqz v15, :cond_3da

    .line 40
    invoke-virtual/range {v16 .. v16}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->getVod()Lcom/bapis/bilibili/playershared/VideoVod;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bapis/bilibili/playershared/VideoVod;->getDownload()I

    move-result v1

    if-lez v1, :cond_2cb

    if-nez v3, :cond_2ce

    :cond_2cb
    const/4 v3, 0x0

    const/4 v15, 0x1

    goto :goto_2f1

    .line 41
    :cond_2ce
    invoke-virtual/range {v16 .. v16}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->toByteArray()[B

    move-result-object v1

    invoke-static {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->parseFrom([B)Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;

    move-result-object v1

    .line 42
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->clearPlayCtrl()V

    .line 43
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->getVod()Lcom/bapis/bilibili/playershared/VideoVod;

    move-result-object v2

    const/4 v3, 0x0

    .line 44
    invoke-virtual {v2, v3}, Lcom/bapis/bilibili/playershared/VideoVod;->setDownload(I)V

    const v8, 0x14fd4

    .line 45
    invoke-virtual {v2, v8}, Lcom/bapis/bilibili/playershared/VideoVod;->setFnval(I)V

    const/4 v15, 0x1

    .line 46
    invoke-virtual {v2, v15}, Lcom/bapis/bilibili/playershared/VideoVod;->setFourk(Z)V

    .line 47
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->toByteArray()[B

    move-result-object v1

    :goto_2ef
    move-object v8, v1

    goto :goto_2f6

    .line 48
    :goto_2f1
    invoke-virtual/range {v16 .. v16}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->toByteArray()[B

    move-result-object v1

    goto :goto_2ef

    :goto_2f6
    if-eqz v5, :cond_30f

    .line 49
    invoke-virtual {v5}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;->getBusiness()Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewBusinessInfo;

    move-result-object v1

    if-eqz v1, :cond_30f

    invoke-virtual {v1}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewBusinessInfo;->getEpisodeInfo()Lcom/bapis/bilibili/pgc/gateway/player/v2/EpisodeInfo;

    move-result-object v1

    if-eqz v1, :cond_30f

    invoke-virtual {v1}, Lcom/bapis/bilibili/pgc/gateway/player/v2/EpisodeInfo;->getSeasonInfo()Lcom/bapis/bilibili/pgc/gateway/player/v2/SeasonInfo;

    move-result-object v1

    if-eqz v1, :cond_30f

    invoke-virtual {v1}, Lcom/bapis/bilibili/pgc/gateway/player/v2/SeasonInfo;->getTitle()Ljava/lang/String;

    move-result-object v1

    goto :goto_310

    :cond_30f
    const/4 v1, 0x0

    :goto_310
    if-nez v1, :cond_314

    const-string v1, ""

    .line 50
    :cond_314
    :try_start_314
    const-string v2, "/bilibili.app.playerunite.v1.Player/PlayViewUnite"
    :try_end_316
    .catch Lkofua/jndb; {:try_start_314 .. :try_end_316} :catch_340

    move-object v5, v9

    :try_start_317
    new-instance v9, Lkofua/GlD;

    invoke-direct {v9, v7, v1}, Lkofua/GlD;-><init>(Lkofua/eqm;Ljava/lang/String;)V

    sget-object v10, Lkofua/cVs;->bBjb:Lkofua/cVs;

    new-instance v11, Lkofua/EtB;

    const/4 v1, 0x2

    invoke-direct {v11, v1, v7}, Lkofua/EtB;-><init>(ILjava/lang/Object;)V
    :try_end_324
    .catch Lkofua/jndb; {:try_start_317 .. :try_end_324} :catch_33e

    const/4 v12, 0x0

    move-object/from16 v17, v13

    const/16 v13, 0xe0

    move-object v1, v7

    move-object v7, v2

    move-object/from16 v2, v17

    :try_start_32d
    invoke-static/range {v6 .. v13}, Lkofua/yIz;->iHvb(Lkofua/yIz;Ljava/lang/String;[BLkofua/GlD;Lkofua/oKf;Lkofua/oKf;Lkofua/Hhw;I)Lkofua/VEgb;

    move-result-object v7

    .line 51
    iget-object v6, v6, Lkofua/yIz;->bitb:Lkofua/ELV;

    .line 52
    iget-object v8, v7, Lkofua/VEgb;->JQF:Lkofua/Hhw;

    .line 53
    invoke-virtual {v6, v1, v8}, Lkofua/ELV;->JQF(Lkofua/eqm;Lkofua/Hhw;)V

    .line 54
    iget-object v1, v7, Lkofua/VEgb;->iHvb:Ljava/lang/Object;

    .line 55
    check-cast v1, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;
    :try_end_33c
    .catch Lkofua/jndb; {:try_start_32d .. :try_end_33c} :catch_342

    goto/16 :goto_3e0

    :catch_33e
    :goto_33e
    move-object v2, v13

    goto :goto_342

    :catch_340
    move-object v5, v9

    goto :goto_33e

    :catch_342
    :goto_342
    if-eqz v0, :cond_34e

    .line 56
    invoke-virtual {v0}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->toByteArray()[B

    move-result-object v1

    invoke-static {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->parseFrom([B)Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;

    move-result-object v1

    if-nez v1, :cond_353

    :cond_34e
    new-instance v1, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;

    invoke-direct {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;-><init>()V

    .line 57
    :cond_353
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->clearVodInfo()V

    .line 58
    new-instance v6, Lcom/bapis/bilibili/playershared/ViewInfo;

    invoke-direct {v6}, Lcom/bapis/bilibili/playershared/ViewInfo;-><init>()V

    .line 59
    invoke-virtual {v6}, Lcom/bapis/bilibili/playershared/ViewInfo;->getMutableDialogMapMap()Ljava/util/Map;

    move-result-object v7

    new-instance v8, Lcom/bapis/bilibili/playershared/Dialog;

    invoke-direct {v8}, Lcom/bapis/bilibili/playershared/Dialog;-><init>()V

    .line 60
    sget-object v9, Lcom/bapis/bilibili/playershared/LimitActionType;->SHOW_LIMIT_DIALOG:Lcom/bapis/bilibili/playershared/LimitActionType;

    invoke-virtual {v8, v9}, Lcom/bapis/bilibili/playershared/Dialog;->setLimitActionType(Lcom/bapis/bilibili/playershared/LimitActionType;)V

    .line 61
    sget-object v9, Lcom/bapis/bilibili/playershared/GuideStyle;->VERTICAL_TEXT:Lcom/bapis/bilibili/playershared/GuideStyle;

    invoke-virtual {v8, v9}, Lcom/bapis/bilibili/playershared/Dialog;->setStyleType(Lcom/bapis/bilibili/playershared/GuideStyle;)V

    .line 62
    new-instance v9, Lcom/bapis/bilibili/playershared/TextInfo;

    invoke-direct {v9}, Lcom/bapis/bilibili/playershared/TextInfo;-><init>()V

    const-string v10, "\u83b7\u53d6\u64ad\u653e\u5730\u5740\u5931\u8d25"

    invoke-virtual {v9, v10}, Lcom/bapis/bilibili/playershared/TextInfo;->setText(Ljava/lang/String;)V

    const-string v11, "#ffffff"

    invoke-virtual {v9, v11}, Lcom/bapis/bilibili/playershared/TextInfo;->setTextColor(Ljava/lang/String;)V

    invoke-virtual {v8, v9}, Lcom/bapis/bilibili/playershared/Dialog;->setTitle(Lcom/bapis/bilibili/playershared/TextInfo;)V

    .line 63
    new-instance v9, Lcom/bapis/bilibili/playershared/TextInfo;

    invoke-direct {v9}, Lcom/bapis/bilibili/playershared/TextInfo;-><init>()V

    const-string v12, "\u8bf7\u68c0\u67e5\u5730\u533a\u4ee3\u7406\u6216\u5c1d\u8bd5\u5176\u4ed6\u5730\u533a"

    invoke-virtual {v9, v12}, Lcom/bapis/bilibili/playershared/TextInfo;->setText(Ljava/lang/String;)V

    invoke-virtual {v9, v11}, Lcom/bapis/bilibili/playershared/TextInfo;->setTextColor(Ljava/lang/String;)V

    invoke-virtual {v8, v9}, Lcom/bapis/bilibili/playershared/Dialog;->setSubtitle(Lcom/bapis/bilibili/playershared/TextInfo;)V

    .line 64
    const-string v9, "start_playing"

    invoke-interface {v7, v9, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    invoke-virtual {v1, v6}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->setViewInfo(Lcom/bapis/bilibili/playershared/ViewInfo;)V

    .line 66
    invoke-static {v1}, Lkofua/IvH;->Cmc(Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;)Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;

    move-result-object v6

    if-eqz v6, :cond_3e0

    .line 67
    invoke-virtual {v6}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;->hasBusiness()Z

    move-result v7

    if-eqz v7, :cond_3ab

    invoke-virtual {v6}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;->getBusiness()Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewBusinessInfo;

    move-result-object v7

    invoke-virtual {v7}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewBusinessInfo;->clearLimitActionType()V

    .line 68
    :cond_3ab
    invoke-virtual {v6}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;->hasViewInfo()Z

    move-result v7

    if-nez v7, :cond_3b9

    new-instance v7, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;

    invoke-direct {v7}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;-><init>()V

    invoke-virtual {v6, v7}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;->setViewInfo(Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;)V

    .line 69
    :cond_3b9
    invoke-virtual {v6}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;->getViewInfo()Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;

    move-result-object v7

    invoke-virtual {v7}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->clearEndPage()V

    .line 70
    invoke-virtual {v6}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;->getViewInfo()Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;

    move-result-object v7

    new-instance v8, Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;

    invoke-direct {v8}, Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;-><init>()V

    .line 71
    invoke-virtual {v8, v2}, Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;->setType(Ljava/lang/String;)V

    invoke-virtual {v8, v10}, Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;->setMsg(Ljava/lang/String;)V

    .line 72
    invoke-virtual {v7, v8}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->setDialog(Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;)V

    .line 73
    invoke-static {v14, v6}, Lkofua/FGqb;->knfb(Ljava/lang/String;Lcom/google/protobuf/GeneratedMessageLite;)Lcom/google/protobuf/Any;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->setSupplement(Lcom/google/protobuf/Any;)V

    goto :goto_3e0

    :cond_3da
    move-object v5, v9

    const/4 v3, 0x0

    const/4 v15, 0x1

    if-nez p4, :cond_cfa

    move-object v1, v0

    :cond_3e0
    :goto_3e0
    if-nez v1, :cond_3e5

    const/4 v0, 0x0

    goto/16 :goto_227

    :cond_3e5
    if-ne v1, v0, :cond_3ef

    .line 74
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->toByteArray()[B

    move-result-object v0

    invoke-static {v0}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->parseFrom([B)Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;

    move-result-object v1

    .line 75
    :cond_3ef
    invoke-static {v1}, Lkofua/IvH;->Cmc(Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;)Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;

    move-result-object v0

    if-eqz v4, :cond_443

    .line 76
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->hasPlayArcConf()Z

    move-result v2

    if-nez v2, :cond_403

    new-instance v2, Lcom/bapis/bilibili/playershared/PlayArcConf;

    invoke-direct {v2}, Lcom/bapis/bilibili/playershared/PlayArcConf;-><init>()V

    invoke-virtual {v1, v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->setPlayArcConf(Lcom/bapis/bilibili/playershared/PlayArcConf;)V

    .line 77
    :cond_403
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getPlayArcConf()Lcom/bapis/bilibili/playershared/PlayArcConf;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bapis/bilibili/playershared/PlayArcConf;->getMutableArcConfsMap()Ljava/util/Map;

    move-result-object v2

    sget-object v4, Lcom/bapis/bilibili/playershared/ConfType;->SMALLWINDOW:Lcom/bapis/bilibili/playershared/ConfType;

    invoke-virtual {v4}, Lcom/bapis/bilibili/playershared/ConfType;->getNumber()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v6, Lcom/bapis/bilibili/playershared/ArcConf;

    invoke-direct {v6}, Lcom/bapis/bilibili/playershared/ArcConf;-><init>()V

    invoke-virtual {v6, v15}, Lcom/bapis/bilibili/playershared/ArcConf;->setIsSupport(Z)V

    invoke-virtual {v6, v3}, Lcom/bapis/bilibili/playershared/ArcConf;->setDisabled(Z)V

    invoke-interface {v2, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v0, :cond_443

    .line 78
    invoke-virtual {v0}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;->hasBusiness()Z

    move-result v2

    if-nez v2, :cond_433

    new-instance v2, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewBusinessInfo;

    invoke-direct {v2}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewBusinessInfo;-><init>()V

    invoke-virtual {v0, v2}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;->setBusiness(Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewBusinessInfo;)V

    .line 79
    :cond_433
    invoke-virtual {v0}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;->getBusiness()Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewBusinessInfo;

    move-result-object v2

    sget-object v4, Lcom/bapis/bilibili/pgc/gateway/player/v2/InlineType;->TYPE_WHOLE:Lcom/bapis/bilibili/pgc/gateway/player/v2/InlineType;

    invoke-virtual {v2, v4}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewBusinessInfo;->setInlineType(Lcom/bapis/bilibili/pgc/gateway/player/v2/InlineType;)V

    .line 80
    invoke-static {v14, v0}, Lkofua/FGqb;->knfb(Ljava/lang/String;Lcom/google/protobuf/GeneratedMessageLite;)Lcom/google/protobuf/Any;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->setSupplement(Lcom/google/protobuf/Any;)V

    :cond_443
    move-object v0, v1

    goto/16 :goto_227

    :goto_446
    if-nez v1, :cond_44b

    const/4 v14, 0x0

    goto/16 :goto_cdd

    .line 81
    :cond_44b
    invoke-virtual/range {v16 .. v16}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->getVod()Lcom/bapis/bilibili/playershared/VideoVod;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VideoVod;->getDownload()I

    move-result v0

    if-lez v0, :cond_457

    move v9, v15

    goto :goto_458

    :cond_457
    move v9, v3

    .line 82
    :goto_458
    invoke-static {}, Lapp/revanced/bilibili/utils/Utils;->evr()Z

    move-result v0

    if-eqz v0, :cond_48d

    sget-object v0, Lkofua/pyS;->AQj:Lkofua/huw;

    .line 83
    invoke-virtual {v0}, Lkofua/aud;->iHvb()Ljava/lang/Object;

    move-result-object v0

    .line 84
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_48d

    .line 85
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getPlayArc()Lcom/bapis/bilibili/playershared/PlayArc;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/PlayArc;->getDimension()Lcom/bapis/bilibili/playershared/Dimension;

    move-result-object v0

    .line 86
    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/Dimension;->getWidth()J

    move-result-wide v6

    .line 87
    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/Dimension;->getHeight()J

    move-result-wide v10

    cmp-long v0, v6, p1

    if-eqz v0, :cond_48d

    cmp-long v0, v10, p1

    if-nez v0, :cond_485

    goto :goto_48d

    .line 88
    :cond_485
    new-instance v0, Lkofua/tidb;

    invoke-direct {v0, v10, v11, v6, v7}, Lkofua/tidb;-><init>(JJ)V

    invoke-static {v0}, Lapp/revanced/bilibili/utils/Utils;->XrF(Ljava/lang/Runnable;)V

    .line 89
    :cond_48d
    :goto_48d
    sget-object v0, Lkofua/pyS;->iLs:Lkofua/huw;

    .line 90
    invoke-virtual {v0}, Lkofua/aud;->iHvb()Ljava/lang/Object;

    move-result-object v0

    .line 91
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_4dd

    .line 92
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVodInfo()Lcom/bapis/bilibili/playershared/VodInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->hasLossLessItem()Z

    move-result v0

    if-eqz v0, :cond_4ba

    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVodInfo()Lcom/bapis/bilibili/playershared/VodInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->getLossLessItem()Lcom/bapis/bilibili/playershared/LossLessItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/LossLessItem;->hasAudio()Z

    move-result v0

    if-nez v0, :cond_4ba

    .line 93
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVodInfo()Lcom/bapis/bilibili/playershared/VodInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->clearLossLessItem()V

    .line 94
    :cond_4ba
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVodInfo()Lcom/bapis/bilibili/playershared/VodInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->hasDolby()Z

    move-result v0

    if-eqz v0, :cond_4dd

    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVodInfo()Lcom/bapis/bilibili/playershared/VodInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->getDolby()Lcom/bapis/bilibili/playershared/DolbyItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/DolbyItem;->getAudioList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4dd

    .line 95
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVodInfo()Lcom/bapis/bilibili/playershared/VodInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->clearDolby()V

    .line 96
    :cond_4dd
    sget-object v0, Lkofua/pyS;->EtB:Lkofua/huw;

    .line 97
    invoke-virtual {v0}, Lkofua/aud;->iHvb()Ljava/lang/Object;

    move-result-object v0

    .line 98
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_526

    .line 99
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVodInfo()Lcom/bapis/bilibili/playershared/VodInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->hasLossLessItem()Z

    move-result v0

    if-eqz v0, :cond_526

    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVodInfo()Lcom/bapis/bilibili/playershared/VodInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->getLossLessItem()Lcom/bapis/bilibili/playershared/LossLessItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/LossLessItem;->hasAudio()Z

    move-result v0

    if-eqz v0, :cond_526

    .line 100
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVodInfo()Lcom/bapis/bilibili/playershared/VodInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->hasDolby()Z

    move-result v0

    if-eqz v0, :cond_526

    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVodInfo()Lcom/bapis/bilibili/playershared/VodInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->getDolby()Lcom/bapis/bilibili/playershared/DolbyItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/DolbyItem;->getAudioList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_526

    .line 101
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVodInfo()Lcom/bapis/bilibili/playershared/VodInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->clearDolby()V

    .line 102
    :cond_526
    invoke-static {}, Lapp/revanced/bilibili/utils/Utils;->evr()Z

    move-result v0

    if-nez v0, :cond_535

    .line 103
    invoke-static {}, Lkofua/FGqb;->zyob()I

    move-result v0

    const v2, 0x7c8300

    if-lt v0, v2, :cond_555

    .line 104
    :cond_535
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVodInfo()Lcom/bapis/bilibili/playershared/VodInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->getStreamListList()Ljava/util/List;

    move-result-object v0

    .line 105
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_541
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_555

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bapis/bilibili/playershared/Stream;

    .line 106
    invoke-virtual {v2}, Lcom/bapis/bilibili/playershared/Stream;->getStreamInfo()Lcom/bapis/bilibili/playershared/StreamInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bapis/bilibili/playershared/StreamInfo;->clearSubtitle()V

    goto :goto_541

    .line 107
    :cond_555
    sget-object v0, Lkofua/pyS;->knfb:Lkofua/huw;

    .line 108
    invoke-virtual {v0}, Lkofua/aud;->iHvb()Ljava/lang/Object;

    move-result-object v0

    .line 109
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_5b8

    .line 110
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getPlayDeviceConf()Lcom/bapis/bilibili/playershared/PlayDeviceConf;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/PlayDeviceConf;->getDeviceConfsMap()Ljava/util/Map;

    move-result-object v0

    .line 111
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    .line 112
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 113
    :cond_573
    :goto_573
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_596

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Ljava/util/Map$Entry;

    .line 114
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    sget-object v6, Lcom/bapis/bilibili/playershared/ConfType;->LOSSLESS:Lcom/bapis/bilibili/playershared/ConfType;

    invoke-virtual {v6}, Lcom/bapis/bilibili/playershared/ConfType;->getNumber()I

    move-result v6

    if-nez v4, :cond_58f

    goto :goto_573

    :cond_58f
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v4, v6, :cond_573

    goto :goto_597

    :cond_596
    const/4 v2, 0x0

    .line 115
    :goto_597
    check-cast v2, Ljava/util/Map$Entry;

    if-eqz v2, :cond_5b8

    .line 116
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bapis/bilibili/playershared/DeviceConf;

    if-eqz v0, :cond_5b8

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/DeviceConf;->getConfValue()Lcom/bapis/bilibili/playershared/ConfValue;

    move-result-object v0

    if-eqz v0, :cond_5b8

    sget-object v2, Lkofua/pyS;->tuF:Lkofua/huw;

    .line 117
    invoke-virtual {v2}, Lkofua/aud;->iHvb()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    .line 118
    invoke-virtual {v0, v2}, Lcom/bapis/bilibili/playershared/ConfValue;->setSwitchVal(Z)V

    .line 119
    :cond_5b8
    sget-object v0, Lkofua/pyS;->QRD:Lkofua/huw;

    .line 120
    invoke-virtual {v0}, Lkofua/aud;->iHvb()Ljava/lang/Object;

    move-result-object v0

    .line 121
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_6e0

    .line 122
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->hasPlayArcConf()Z

    move-result v0

    if-nez v0, :cond_5d4

    new-instance v0, Lcom/bapis/bilibili/playershared/PlayArcConf;

    invoke-direct {v0}, Lcom/bapis/bilibili/playershared/PlayArcConf;-><init>()V

    invoke-virtual {v1, v0}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->setPlayArcConf(Lcom/bapis/bilibili/playershared/PlayArcConf;)V

    .line 123
    :cond_5d4
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getPlayArcConf()Lcom/bapis/bilibili/playershared/PlayArcConf;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/PlayArcConf;->getArcConfsMap()Ljava/util/Map;

    move-result-object v0

    .line 124
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    .line 125
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 126
    :cond_5e4
    :goto_5e4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_607

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Ljava/util/Map$Entry;

    .line 127
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    sget-object v6, Lcom/bapis/bilibili/playershared/ConfType;->BACKGROUNDPLAY:Lcom/bapis/bilibili/playershared/ConfType;

    invoke-virtual {v6}, Lcom/bapis/bilibili/playershared/ConfType;->getNumber()I

    move-result v6

    if-nez v4, :cond_600

    goto :goto_5e4

    :cond_600
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v4, v6, :cond_5e4

    goto :goto_608

    :cond_607
    const/4 v2, 0x0

    .line 128
    :goto_608
    check-cast v2, Ljava/util/Map$Entry;

    if-eqz v2, :cond_66f

    .line 129
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bapis/bilibili/playershared/ArcConf;

    if-eqz v0, :cond_66f

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/ArcConf;->getDisabled()Z

    move-result v0

    if-ne v0, v15, :cond_66f

    .line 130
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getPlayDeviceConf()Lcom/bapis/bilibili/playershared/PlayDeviceConf;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/PlayDeviceConf;->getDeviceConfsMap()Ljava/util/Map;

    move-result-object v0

    .line 131
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    .line 132
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 133
    :cond_62a
    :goto_62a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_64d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Ljava/util/Map$Entry;

    .line 134
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    sget-object v6, Lcom/bapis/bilibili/playershared/ConfType;->BACKGROUNDPLAY:Lcom/bapis/bilibili/playershared/ConfType;

    invoke-virtual {v6}, Lcom/bapis/bilibili/playershared/ConfType;->getNumber()I

    move-result v6

    if-nez v4, :cond_646

    goto :goto_62a

    :cond_646
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v4, v6, :cond_62a

    goto :goto_64e

    :cond_64d
    const/4 v2, 0x0

    .line 135
    :goto_64e
    check-cast v2, Ljava/util/Map$Entry;

    if-eqz v2, :cond_66f

    .line 136
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bapis/bilibili/playershared/DeviceConf;

    if-eqz v0, :cond_66f

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/DeviceConf;->getConfValue()Lcom/bapis/bilibili/playershared/ConfValue;

    move-result-object v0

    if-eqz v0, :cond_66f

    sget-object v2, Lkofua/pyS;->Xkr:Lkofua/huw;

    .line 137
    invoke-virtual {v2}, Lkofua/aud;->iHvb()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    .line 138
    invoke-virtual {v0, v2}, Lcom/bapis/bilibili/playershared/ConfValue;->setSwitchVal(Z)V

    .line 139
    :cond_66f
    new-instance v0, Lcom/bapis/bilibili/playershared/ArcConf;

    invoke-direct {v0}, Lcom/bapis/bilibili/playershared/ArcConf;-><init>()V

    .line 140
    invoke-virtual {v0, v15}, Lcom/bapis/bilibili/playershared/ArcConf;->setIsSupport(Z)V

    .line 141
    invoke-virtual {v0, v3}, Lcom/bapis/bilibili/playershared/ArcConf;->setDisabled(Z)V

    .line 142
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getPlayArcConf()Lcom/bapis/bilibili/playershared/PlayArcConf;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bapis/bilibili/playershared/PlayArcConf;->getMutableArcConfsMap()Ljava/util/Map;

    move-result-object v2

    .line 143
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getPlayArc()Lcom/bapis/bilibili/playershared/PlayArc;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bapis/bilibili/playershared/PlayArc;->getVideoType()Lcom/bapis/bilibili/playershared/BizType;

    move-result-object v4

    sget-object v6, Lcom/bapis/bilibili/playershared/BizType;->BIZ_TYPE_UGC:Lcom/bapis/bilibili/playershared/BizType;

    if-ne v4, v6, :cond_6c0

    .line 144
    sget-object v4, Lcom/bapis/bilibili/playershared/ConfType;->CASTCONF:Lcom/bapis/bilibili/playershared/ConfType;

    invoke-virtual {v4}, Lcom/bapis/bilibili/playershared/ConfType;->getNumber()I

    move-result v4

    .line 145
    sget-object v6, Lcom/bapis/bilibili/playershared/ConfType;->BACKGROUNDPLAY:Lcom/bapis/bilibili/playershared/ConfType;

    invoke-virtual {v6}, Lcom/bapis/bilibili/playershared/ConfType;->getNumber()I

    move-result v6

    .line 146
    sget-object v7, Lcom/bapis/bilibili/playershared/ConfType;->SMALLWINDOW:Lcom/bapis/bilibili/playershared/ConfType;

    invoke-virtual {v7}, Lcom/bapis/bilibili/playershared/ConfType;->getNumber()I

    move-result v7

    .line 147
    sget-object v8, Lcom/bapis/bilibili/playershared/ConfType;->LISTEN:Lcom/bapis/bilibili/playershared/ConfType;

    invoke-virtual {v8}, Lcom/bapis/bilibili/playershared/ConfType;->getNumber()I

    move-result v8

    .line 148
    sget-object v10, Lcom/bapis/bilibili/playershared/ConfType;->LOCKSCREEN:Lcom/bapis/bilibili/playershared/ConfType;

    invoke-virtual {v10}, Lcom/bapis/bilibili/playershared/ConfType;->getNumber()I

    move-result v10

    filled-new-array {v4, v6, v7, v8, v10}, [I

    move-result-object v4

    move v10, v3

    :goto_6b1
    const/4 v6, 0x5

    if-ge v10, v6, :cond_6e0

    .line 149
    aget v6, v4, v10

    .line 150
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v2, v6, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v10, v10, 0x1

    goto :goto_6b1

    .line 151
    :cond_6c0
    sget-object v4, Lcom/bapis/bilibili/playershared/ConfType;->CASTCONF:Lcom/bapis/bilibili/playershared/ConfType;

    invoke-virtual {v4}, Lcom/bapis/bilibili/playershared/ConfType;->getNumber()I

    move-result v4

    .line 152
    sget-object v6, Lcom/bapis/bilibili/playershared/ConfType;->BACKGROUNDPLAY:Lcom/bapis/bilibili/playershared/ConfType;

    invoke-virtual {v6}, Lcom/bapis/bilibili/playershared/ConfType;->getNumber()I

    move-result v6

    filled-new-array {v4, v6}, [I

    move-result-object v4

    move v10, v3

    const/4 v6, 0x2

    :goto_6d2
    if-ge v10, v6, :cond_6e0

    .line 153
    aget v7, v4, v10

    .line 154
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v2, v7, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v10, v10, 0x1

    goto :goto_6d2

    .line 155
    :cond_6e0
    sget-object v0, Lkofua/pyS;->OLm:Lkofua/huw;

    .line 156
    invoke-virtual {v0}, Lkofua/aud;->iHvb()Ljava/lang/Object;

    move-result-object v0

    .line 157
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_73b

    .line 158
    sget-object v0, Lcom/bapis/bilibili/playershared/ConfType;->FREYAENTER:Lcom/bapis/bilibili/playershared/ConfType;

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/ConfType;->getNumber()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sget-object v2, Lcom/bapis/bilibili/playershared/ConfType;->FREYAFULLENTER:Lcom/bapis/bilibili/playershared/ConfType;

    invoke-virtual {v2}, Lcom/bapis/bilibili/playershared/ConfType;->getNumber()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v0, v2}, [Ljava/lang/Integer;

    move-result-object v0

    .line 159
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getPlayArcConf()Lcom/bapis/bilibili/playershared/PlayArcConf;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bapis/bilibili/playershared/PlayArcConf;->getMutableArcConfsMap()Ljava/util/Map;

    move-result-object v2

    .line 160
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_716
    :goto_716
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_73b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/bapis/bilibili/playershared/ArcConf;

    .line 161
    invoke-static {v0, v6}, Lkofua/ZAE;->XrF([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_716

    .line 162
    invoke-virtual {v4, v3}, Lcom/bapis/bilibili/playershared/ArcConf;->setIsSupport(Z)V

    .line 163
    invoke-virtual {v4, v15}, Lcom/bapis/bilibili/playershared/ArcConf;->setDisabled(Z)V

    goto :goto_716

    .line 164
    :cond_73b
    sget-object v0, Lkofua/pyS;->yby:Lkofua/tHQ;

    .line 165
    invoke-virtual {v0}, Lkofua/aud;->iHvb()Ljava/lang/Object;

    move-result-object v0

    .line 166
    check-cast v0, Ljava/util/Set;

    const-string v2, "other"

    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/16 v4, 0xa

    if-eqz v0, :cond_7d6

    .line 167
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getViewInfo()Lcom/bapis/bilibili/playershared/ViewInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/ViewInfo;->getToastsList()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lkofua/ZJk;->HJfb(Ljava/util/List;)Lkofua/NfT;

    move-result-object v0

    .line 168
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 169
    invoke-virtual {v0}, Lkofua/NfT;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_762
    :goto_762
    move-object v7, v0

    check-cast v7, Lkofua/JPE;

    .line 170
    iget-object v8, v7, Lkofua/JPE;->KHF:Ljava/lang/Object;

    check-cast v8, Ljava/util/Iterator;

    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_78e

    .line 171
    invoke-virtual {v7}, Lkofua/JPE;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lkofua/bWfb;

    .line 172
    iget-object v8, v8, Lkofua/bWfb;->JQF:Ljava/lang/Object;

    .line 173
    check-cast v8, Lcom/bapis/bilibili/playershared/ComprehensiveToast;

    .line 174
    invoke-virtual {v8}, Lcom/bapis/bilibili/playershared/ComprehensiveToast;->getType()Lcom/bapis/bilibili/playershared/ToastType;

    move-result-object v10

    sget-object v11, Lcom/bapis/bilibili/playershared/ToastType;->VIP_DEFINITION_REMIND:Lcom/bapis/bilibili/playershared/ToastType;

    if-eq v10, v11, :cond_78a

    invoke-virtual {v8}, Lcom/bapis/bilibili/playershared/ComprehensiveToast;->getType()Lcom/bapis/bilibili/playershared/ToastType;

    move-result-object v8

    sget-object v10, Lcom/bapis/bilibili/playershared/ToastType;->VIP_CONTENT_REMIND:Lcom/bapis/bilibili/playershared/ToastType;

    if-ne v8, v10, :cond_762

    .line 175
    :cond_78a
    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_762

    .line 176
    :cond_78e
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {v6, v4}, Lkofua/QVS;->kDp(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v0, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 177
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v7

    move v10, v3

    :goto_79c
    if-ge v10, v7, :cond_7b0

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v10, v10, 0x1

    .line 178
    check-cast v8, Lkofua/bWfb;

    .line 179
    iget v8, v8, Lkofua/bWfb;->iHvb:I

    .line 180
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 181
    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_79c

    .line 182
    :cond_7b0
    new-instance v6, Lkofua/bUh;

    invoke-direct {v6, v15, v0}, Lkofua/bUh;-><init>(ILjava/lang/Object;)V

    .line 183
    invoke-virtual {v6}, Lkofua/bUh;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7b9
    move-object v6, v0

    check-cast v6, Lkofua/WOn;

    iget-object v6, v6, Lkofua/WOn;->JQF:Ljava/util/ListIterator;

    .line 184
    invoke-interface {v6}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v7

    if-eqz v7, :cond_7d6

    .line 185
    invoke-interface {v6}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v6

    .line 186
    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    .line 187
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getViewInfo()Lcom/bapis/bilibili/playershared/ViewInfo;

    move-result-object v7

    invoke-virtual {v7, v6}, Lcom/bapis/bilibili/playershared/ViewInfo;->removeToasts(I)V

    goto :goto_7b9

    .line 188
    :cond_7d6
    invoke-static {}, Lkofua/Csh;->bitb()I

    move-result v0

    if-eq v0, v15, :cond_7dd

    goto :goto_7e1

    .line 189
    :cond_7dd
    invoke-static {}, Lkofua/Csh;->defaultQn()I

    move-result v0

    .line 190
    :goto_7e1
    invoke-static {}, Lkofua/Csh;->iHvb()I

    move-result v6

    .line 191
    invoke-static {}, Lapp/revanced/bilibili/utils/Utils;->evr()Z

    move-result v7

    const v8, 0x7493c0

    if-nez v7, :cond_7fa

    .line 192
    invoke-static {}, Lkofua/FGqb;->zyob()I

    move-result v7

    if-lt v7, v8, :cond_7f5

    goto :goto_7fa

    :cond_7f5
    move-object v13, v5

    :catchall_7f6
    move/from16 p4, v9

    goto/16 :goto_8d1

    .line 193
    :cond_7fa
    :goto_7fa
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->hasVideoCtrl()Z

    move-result v7

    if-eqz v7, :cond_7f5

    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVideoCtrl()Lcom/bapis/bilibili/playershared/VideoCtrl;

    move-result-object v7

    invoke-virtual {v7}, Lcom/bapis/bilibili/playershared/VideoCtrl;->hasAutoQnCtl()Z

    move-result v7

    if-eqz v7, :cond_7f5

    .line 194
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVideoCtrl()Lcom/bapis/bilibili/playershared/VideoCtrl;

    move-result-object v7

    invoke-virtual {v7}, Lcom/bapis/bilibili/playershared/VideoCtrl;->getAutoQnCtl()Lcom/bapis/bilibili/playershared/AutoQnCtl;

    move-result-object v7

    .line 195
    invoke-static {}, Lkofua/Csh;->bitb()I

    move-result v10

    .line 196
    sget-object v11, Lkofua/pyS;->wRT:Lkofua/xmu;

    .line 197
    invoke-virtual {v11}, Lkofua/aud;->iHvb()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 198
    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    .line 199
    sget-object v12, Lkofua/pyS;->qRb:Lkofua/xmu;

    .line 200
    invoke-virtual {v12}, Lkofua/aud;->iHvb()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    .line 201
    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    move-object v13, v5

    if-eqz v11, :cond_838

    int-to-long v4, v11

    .line 202
    invoke-virtual {v7, v4, v5}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->setLoginFull(J)V

    .line 203
    invoke-virtual {v7, v4, v5}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->setNologinFull(J)V

    .line 204
    :cond_838
    invoke-static {}, Lapp/revanced/bilibili/utils/Utils;->evr()Z

    move-result v4

    const v5, 0x753000

    if-nez v4, :cond_847

    .line 205
    invoke-static {}, Lkofua/FGqb;->zyob()I

    move-result v4

    if-lt v4, v5, :cond_850

    :cond_847
    if-eqz v12, :cond_850

    int-to-long v11, v12

    .line 206
    invoke-virtual {v7, v11, v12}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->setMobileLoginFull(J)V

    .line 207
    invoke-virtual {v7, v11, v12}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->setMobileNologinFull(J)V

    :cond_850
    if-ne v10, v15, :cond_88f

    .line 208
    invoke-static {}, Lapp/revanced/bilibili/utils/Utils;->evr()Z

    move-result v4

    if-nez v4, :cond_86e

    .line 209
    invoke-static {}, Lkofua/FGqb;->zyob()I

    move-result v4

    if-lt v4, v5, :cond_85f

    goto :goto_86e

    .line 210
    :cond_85f
    invoke-virtual {v7}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->getLoginFull()J

    move-result-wide v4

    invoke-virtual {v7, v4, v5}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->setLoginHalf(J)V

    .line 211
    invoke-virtual {v7}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->getNologinFull()J

    move-result-wide v4

    invoke-virtual {v7, v4, v5}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->setNologinHalf(J)V

    goto :goto_898

    .line 212
    :cond_86e
    :goto_86e
    invoke-static {}, Lkofua/FGqb;->ANab()Z

    move-result v4

    if-eqz v4, :cond_879

    .line 213
    invoke-virtual {v7}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->getLoginFull()J

    move-result-wide v10

    goto :goto_87d

    :cond_879
    invoke-virtual {v7}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->getMobileLoginFull()J

    move-result-wide v10

    :goto_87d
    invoke-virtual {v7, v10, v11}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->setLoginHalf(J)V

    if-eqz v4, :cond_887

    .line 214
    invoke-virtual {v7}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->getNologinFull()J

    move-result-wide v4

    goto :goto_88b

    :cond_887
    invoke-virtual {v7}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->getMobileNologinFull()J

    move-result-wide v4

    :goto_88b
    invoke-virtual {v7, v4, v5}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->setNologinHalf(J)V

    goto :goto_898

    :cond_88f
    if-eqz v10, :cond_898

    int-to-long v4, v10

    .line 215
    invoke-virtual {v7, v4, v5}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->setLoginHalf(J)V

    .line 216
    invoke-virtual {v7, v4, v5}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->setNologinHalf(J)V

    .line 217
    :cond_898
    :goto_898
    :try_start_898
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVideoCtrl()Lcom/bapis/bilibili/playershared/VideoCtrl;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bapis/bilibili/playershared/VideoCtrl;->getAutoQnCtl()Lcom/bapis/bilibili/playershared/AutoQnCtl;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->getMutableSceneQnRangeMap()Ljava/util/Map;

    move-result-object v4

    const-wide/16 v10, 0x10

    if-eqz v0, :cond_8bc

    .line 218
    const-string v5, "low_ratio"

    new-instance v7, Lcom/bapis/bilibili/playershared/AutoQnRange;

    invoke-direct {v7}, Lcom/bapis/bilibili/playershared/AutoQnRange;-><init>()V

    .line 219
    invoke-virtual {v7, v10, v11}, Lcom/bapis/bilibili/playershared/AutoQnRange;->setMin(J)V
    :try_end_8b2
    .catchall {:try_start_898 .. :try_end_8b2} :catchall_7f6

    move/from16 p4, v9

    int-to-long v8, v0

    .line 220
    :try_start_8b5
    invoke-virtual {v7, v8, v9}, Lcom/bapis/bilibili/playershared/AutoQnRange;->setMax(J)V

    .line 221
    invoke-interface {v4, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8be

    :cond_8bc
    move/from16 p4, v9

    :goto_8be
    if-eqz v6, :cond_8d1

    .line 222
    const-string v0, "high_ratio"

    new-instance v5, Lcom/bapis/bilibili/playershared/AutoQnRange;

    invoke-direct {v5}, Lcom/bapis/bilibili/playershared/AutoQnRange;-><init>()V

    .line 223
    invoke-virtual {v5, v10, v11}, Lcom/bapis/bilibili/playershared/AutoQnRange;->setMin(J)V

    int-to-long v6, v6

    .line 224
    invoke-virtual {v5, v6, v7}, Lcom/bapis/bilibili/playershared/AutoQnRange;->setMax(J)V

    .line 225
    invoke-interface {v4, v0, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_8d1
    .catchall {:try_start_8b5 .. :try_end_8d1} :catchall_8d1

    .line 226
    :catchall_8d1
    :cond_8d1
    :goto_8d1
    invoke-static {}, Lapp/revanced/bilibili/utils/Utils;->evr()Z

    move-result v0

    if-nez v0, :cond_8e0

    .line 227
    invoke-static {}, Lkofua/FGqb;->zyob()I

    move-result v0

    const v12, 0x7493c0

    if-lt v0, v12, :cond_908

    .line 228
    :cond_8e0
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->hasVideoCtrl()Z

    move-result v0

    if-eqz v0, :cond_908

    .line 229
    :try_start_8e6
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVideoCtrl()Lcom/bapis/bilibili/playershared/VideoCtrl;

    move-result-object v0

    new-instance v4, Lcom/bapis/bilibili/playershared/QnExp;

    invoke-direct {v4}, Lcom/bapis/bilibili/playershared/QnExp;-><init>()V

    .line 230
    invoke-virtual {v4, v3}, Lcom/bapis/bilibili/playershared/QnExp;->setQnExp1(Z)V
    :try_end_8f2
    .catchall {:try_start_8e6 .. :try_end_8f2} :catchall_908

    .line 231
    :try_start_8f2
    invoke-virtual {v4, v15}, Lcom/bapis/bilibili/playershared/QnExp;->setQnExp2(Z)V
    :try_end_8f5
    .catchall {:try_start_8f2 .. :try_end_8f5} :catchall_8f5

    .line 232
    :catchall_8f5
    :try_start_8f5
    new-instance v5, Lcom/bapis/bilibili/playershared/QnExpThree;

    invoke-direct {v5}, Lcom/bapis/bilibili/playershared/QnExpThree;-><init>()V

    .line 233
    invoke-virtual {v5, v3}, Lcom/bapis/bilibili/playershared/QnExpThree;->setQnExp3(Z)V

    const/high16 v6, 0x3f000000    # 0.5f

    .line 234
    invoke-virtual {v5, v6}, Lcom/bapis/bilibili/playershared/QnExpThree;->setLowScreenThreshold(F)V

    .line 235
    invoke-virtual {v4, v5}, Lcom/bapis/bilibili/playershared/QnExp;->setQnExp3(Lcom/bapis/bilibili/playershared/QnExpThree;)V
    :try_end_905
    .catchall {:try_start_8f5 .. :try_end_905} :catchall_905

    .line 236
    :catchall_905
    :try_start_905
    invoke-virtual {v0, v4}, Lcom/bapis/bilibili/playershared/VideoCtrl;->setQnExp(Lcom/bapis/bilibili/playershared/QnExp;)V
    :try_end_908
    .catchall {:try_start_905 .. :try_end_908} :catchall_908

    .line 237
    :catchall_908
    :cond_908
    invoke-virtual/range {v16 .. v16}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->getVod()Lcom/bapis/bilibili/playershared/VideoVod;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VideoVod;->getDownload()I

    move-result v0

    if-nez v0, :cond_9c0

    invoke-static {}, Lkofua/Csh;->bitb()I

    move-result v0

    if-nez v0, :cond_91e

    invoke-static {}, Lkofua/Csh;->iHvb()I

    move-result v0

    if-eqz v0, :cond_9c0

    .line 238
    :cond_91e
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->hasVodInfo()Z

    move-result v0

    if-eqz v0, :cond_9c0

    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVodInfo()Lcom/bapis/bilibili/playershared/VodInfo;

    move-result-object v0

    invoke-virtual/range {v16 .. v16}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->getVod()Lcom/bapis/bilibili/playershared/VideoVod;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bapis/bilibili/playershared/VideoVod;->getQn()J

    move-result-wide v4

    cmp-long v6, v4, p1

    if-lez v6, :cond_9c0

    .line 239
    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->getQuality()I

    move-result v6

    int-to-long v6, v6

    cmp-long v6, v6, v4

    if-eqz v6, :cond_9c0

    .line 240
    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->getStreamListList()Ljava/util/List;

    move-result-object v6

    .line 241
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 242
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_94a
    :goto_94a
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_96e

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Lcom/bapis/bilibili/playershared/Stream;

    .line 243
    invoke-static {v9}, Lkofua/UdY;->zyob(Lcom/bapis/bilibili/playershared/Stream;)Z

    move-result v10

    if-eqz v10, :cond_94a

    invoke-virtual {v9}, Lcom/bapis/bilibili/playershared/Stream;->getStreamInfo()Lcom/bapis/bilibili/playershared/StreamInfo;

    move-result-object v9

    invoke-virtual {v9}, Lcom/bapis/bilibili/playershared/StreamInfo;->getQuality()I

    move-result v9

    int-to-long v9, v9

    cmp-long v9, v9, v4

    if-gtz v9, :cond_94a

    .line 244
    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_94a

    .line 245
    :cond_96e
    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    .line 246
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_97a

    const/4 v7, 0x0

    goto :goto_9b1

    .line 247
    :cond_97a
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 248
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-nez v8, :cond_985

    goto :goto_9b1

    .line 249
    :cond_985
    move-object v8, v7

    check-cast v8, Lcom/bapis/bilibili/playershared/Stream;

    .line 250
    invoke-virtual {v8}, Lcom/bapis/bilibili/playershared/Stream;->getStreamInfo()Lcom/bapis/bilibili/playershared/StreamInfo;

    move-result-object v8

    invoke-virtual {v8}, Lcom/bapis/bilibili/playershared/StreamInfo;->getQuality()I

    move-result v8

    int-to-long v8, v8

    sub-long v8, v4, v8

    .line 251
    :cond_993
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 252
    move-object v11, v10

    check-cast v11, Lcom/bapis/bilibili/playershared/Stream;

    .line 253
    invoke-virtual {v11}, Lcom/bapis/bilibili/playershared/Stream;->getStreamInfo()Lcom/bapis/bilibili/playershared/StreamInfo;

    move-result-object v11

    invoke-virtual {v11}, Lcom/bapis/bilibili/playershared/StreamInfo;->getQuality()I

    move-result v11

    int-to-long v11, v11

    sub-long v11, v4, v11

    cmp-long v17, v8, v11

    if-lez v17, :cond_9ab

    move-object v7, v10

    move-wide v8, v11

    .line 254
    :cond_9ab
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-nez v10, :cond_993

    .line 255
    :goto_9b1
    check-cast v7, Lcom/bapis/bilibili/playershared/Stream;

    if-eqz v7, :cond_9c0

    .line 256
    invoke-virtual {v7}, Lcom/bapis/bilibili/playershared/Stream;->getStreamInfo()Lcom/bapis/bilibili/playershared/StreamInfo;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bapis/bilibili/playershared/StreamInfo;->getQuality()I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/bapis/bilibili/playershared/VodInfo;->setQuality(I)V

    .line 257
    :cond_9c0
    sget-object v0, Lkofua/rnz;->iHvb:Ljava/lang/String;

    .line 258
    invoke-static {}, Lkofua/rnz;->iHvb()Ljava/lang/String;

    move-result-object v0

    const-string v4, "$1"

    invoke-static {v0, v4}, Lkofua/IvH;->EtB(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_abb

    .line 259
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVodInfo()Lcom/bapis/bilibili/playershared/VodInfo;

    move-result-object v0

    new-instance v4, Lkofua/OLm;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v5, 0x2

    .line 260
    sget-object v6, Lkofua/Maw;->iHvb:Lkofua/Maw;

    const-class v7, Lkofua/Maw;

    const-string v8, "mediaUrls"

    const-string v9, "mediaUrls(Ljava/lang/String;Ljava/util/List;)Lkotlin/Pair;"

    const/4 v10, 0x0

    invoke-direct/range {v4 .. v12}, Lkofua/OLm;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;III)V

    .line 261
    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->getStreamListList()Ljava/util/List;

    move-result-object v5

    .line 262
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_9eb
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_a7d

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/bapis/bilibili/playershared/Stream;

    .line 263
    invoke-static {v6}, Lkofua/UdY;->moL(Lcom/bapis/bilibili/playershared/Stream;)Ljava/util/List;

    move-result-object v7

    .line 264
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_9ff
    :goto_9ff
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_a35

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/bapis/bilibili/playershared/DashVideo;

    .line 265
    invoke-virtual {v8}, Lcom/bapis/bilibili/playershared/DashVideo;->getBaseUrl()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_9ff

    .line 266
    invoke-virtual {v8}, Lcom/bapis/bilibili/playershared/DashVideo;->getBaseUrl()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8}, Lcom/bapis/bilibili/playershared/DashVideo;->getBackupUrlList()Ljava/util/List;

    move-result-object v10

    invoke-virtual {v4, v9, v10}, Lkofua/OLm;->KHF(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lkofua/Vlw;

    .line 267
    iget-object v10, v9, Lkofua/Vlw;->iHvb:Ljava/lang/Object;

    .line 268
    check-cast v10, Ljava/lang/String;

    .line 269
    iget-object v9, v9, Lkofua/Vlw;->JQF:Ljava/lang/Object;

    .line 270
    check-cast v9, Ljava/util/List;

    .line 271
    invoke-virtual {v8, v10}, Lcom/bapis/bilibili/playershared/DashVideo;->setBaseUrl(Ljava/lang/String;)V

    invoke-virtual {v8}, Lcom/bapis/bilibili/playershared/DashVideo;->clearBackupUrl()V

    invoke-virtual {v8, v9}, Lcom/bapis/bilibili/playershared/DashVideo;->addAllBackupUrl(Ljava/lang/Iterable;)V

    goto :goto_9ff

    .line 272
    :cond_a35
    invoke-virtual {v6}, Lcom/bapis/bilibili/playershared/Stream;->hasSegmentVideo()Z

    move-result v7

    if-eqz v7, :cond_9eb

    invoke-virtual {v6}, Lcom/bapis/bilibili/playershared/Stream;->getSegmentVideo()Lcom/bapis/bilibili/playershared/SegmentVideo;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bapis/bilibili/playershared/SegmentVideo;->getSegmentList()Ljava/util/List;

    move-result-object v6

    .line 273
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_a47
    :goto_a47
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_9eb

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/bapis/bilibili/playershared/ResponseUrl;

    .line 274
    invoke-virtual {v7}, Lcom/bapis/bilibili/playershared/ResponseUrl;->getUrl()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_a47

    .line 275
    invoke-virtual {v7}, Lcom/bapis/bilibili/playershared/ResponseUrl;->getUrl()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7}, Lcom/bapis/bilibili/playershared/ResponseUrl;->getBackupUrlList()Ljava/util/List;

    move-result-object v9

    invoke-virtual {v4, v8, v9}, Lkofua/OLm;->KHF(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lkofua/Vlw;

    .line 276
    iget-object v9, v8, Lkofua/Vlw;->iHvb:Ljava/lang/Object;

    .line 277
    check-cast v9, Ljava/lang/String;

    .line 278
    iget-object v8, v8, Lkofua/Vlw;->JQF:Ljava/lang/Object;

    .line 279
    check-cast v8, Ljava/util/List;

    .line 280
    invoke-virtual {v7, v9}, Lcom/bapis/bilibili/playershared/ResponseUrl;->setUrl(Ljava/lang/String;)V

    invoke-virtual {v7}, Lcom/bapis/bilibili/playershared/ResponseUrl;->clearBackupUrl()V

    invoke-virtual {v7, v8}, Lcom/bapis/bilibili/playershared/ResponseUrl;->addAllBackupUrl(Ljava/lang/Iterable;)V

    goto :goto_a47

    .line 281
    :cond_a7d
    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->getDashAudioList()Ljava/util/List;

    move-result-object v0

    .line 282
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a85
    :goto_a85
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_abb

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/bapis/bilibili/playershared/DashItem;

    .line 283
    invoke-virtual {v5}, Lcom/bapis/bilibili/playershared/DashItem;->getBaseUrl()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_a85

    .line 284
    invoke-virtual {v5}, Lcom/bapis/bilibili/playershared/DashItem;->getBaseUrl()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5}, Lcom/bapis/bilibili/playershared/DashItem;->getBackupUrlList()Ljava/util/List;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Lkofua/OLm;->KHF(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lkofua/Vlw;

    .line 285
    iget-object v7, v6, Lkofua/Vlw;->iHvb:Ljava/lang/Object;

    .line 286
    check-cast v7, Ljava/lang/String;

    .line 287
    iget-object v6, v6, Lkofua/Vlw;->JQF:Ljava/lang/Object;

    .line 288
    check-cast v6, Ljava/util/List;

    .line 289
    invoke-virtual {v5, v7}, Lcom/bapis/bilibili/playershared/DashItem;->setBaseUrl(Ljava/lang/String;)V

    invoke-virtual {v5}, Lcom/bapis/bilibili/playershared/DashItem;->clearBackupUrl()V

    invoke-virtual {v5, v6}, Lcom/bapis/bilibili/playershared/DashItem;->addAllBackupUrl(Ljava/lang/Iterable;)V

    goto :goto_a85

    :cond_abb
    if-eqz p4, :cond_b85

    .line 290
    sget-object v0, Lkofua/pyS;->evr:Lkofua/huw;

    .line 291
    invoke-virtual {v0}, Lkofua/aud;->iHvb()Ljava/lang/Object;

    move-result-object v0

    .line 292
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_b85

    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->hasVodInfo()Z

    move-result v0

    if-eqz v0, :cond_b85

    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVodInfo()Lcom/bapis/bilibili/playershared/VodInfo;

    move-result-object v0

    .line 293
    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->getStreamListList()Ljava/util/List;

    move-result-object v4

    .line 294
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    sget-object v5, Lkofua/BUn;->iHvb:Lkofua/BUn;

    move v9, v3

    :goto_ae0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_b36

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bapis/bilibili/playershared/Stream;

    .line 295
    invoke-virtual {v3}, Lcom/bapis/bilibili/playershared/Stream;->getStreamInfo()Lcom/bapis/bilibili/playershared/StreamInfo;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bapis/bilibili/playershared/StreamInfo;->getQuality()I

    move-result v6

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->getQuality()I

    move-result v7

    if-ne v6, v7, :cond_afc

    if-eqz v9, :cond_aff

    :cond_afc
    const/16 v6, 0xa

    goto :goto_b32

    .line 296
    :cond_aff
    invoke-static {v3}, Lkofua/UdY;->moL(Lcom/bapis/bilibili/playershared/Stream;)Ljava/util/List;

    move-result-object v3

    .line 297
    new-instance v5, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v3, v6}, Lkofua/QVS;->kDp(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v5, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 298
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_b12
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_b2b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 299
    check-cast v7, Lcom/bapis/bilibili/playershared/DashVideo;

    .line 300
    invoke-virtual {v7}, Lcom/bapis/bilibili/playershared/DashVideo;->getAudioId()I

    move-result v7

    int-to-long v7, v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    .line 301
    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b12

    .line 302
    :cond_b2b
    invoke-static {v5}, Lkofua/ZJk;->JPpb(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v3

    move-object v5, v3

    move v9, v15

    goto :goto_ae0

    .line 303
    :goto_b32
    invoke-virtual {v3}, Lcom/bapis/bilibili/playershared/Stream;->clearContent()V

    goto :goto_ae0

    .line 304
    :cond_b36
    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->getDashAudioList()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_b85

    .line 305
    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->getDashAudioList()Ljava/util/List;

    move-result-object v3

    .line 306
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 307
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_b4d
    :goto_b4d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_b6d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lcom/bapis/bilibili/playershared/DashItem;

    .line 308
    invoke-virtual {v7}, Lcom/bapis/bilibili/playershared/DashItem;->getId()I

    move-result v7

    int-to-long v7, v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b4d

    .line 309
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b4d

    .line 310
    :cond_b6d
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_b7f

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->getDashAudioList()Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Lkofua/ZJk;->Rng(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    .line 311
    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    .line 312
    :cond_b7f
    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->clearDashAudio()V

    .line 313
    invoke-virtual {v0, v4}, Lcom/bapis/bilibili/playershared/VodInfo;->addAllDashAudio(Ljava/lang/Iterable;)V

    .line 314
    :cond_b85
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getSupplement()Lcom/google/protobuf/Any;

    move-result-object v0

    if-eqz v0, :cond_bb2

    invoke-virtual {v0}, Lcom/google/protobuf/Any;->getTypeUrl()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v14}, Lkofua/IvH;->EtB(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b96

    goto :goto_b97

    :cond_b96
    const/4 v0, 0x0

    :goto_b97
    if-eqz v0, :cond_bb2

    .line 315
    :try_start_b99
    invoke-virtual {v0}, Lcom/google/protobuf/Any;->getValue()Lcom/google/protobuf/ByteString;

    move-result-object v0

    invoke-static {v0}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;->parseFrom(Lcom/google/protobuf/ByteString;)Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;

    move-result-object v0
    :try_end_ba1
    .catchall {:try_start_b99 .. :try_end_ba1} :catchall_ba2

    goto :goto_ba9

    :catchall_ba2
    move-exception v0

    .line 316
    new-instance v3, Lkofua/ufmb;

    invoke-direct {v3, v0}, Lkofua/ufmb;-><init>(Ljava/lang/Throwable;)V

    move-object v0, v3

    .line 317
    :goto_ba9
    nop

    instance-of v3, v0, Lkofua/ufmb;

    if-eqz v3, :cond_baf

    const/4 v0, 0x0

    .line 318
    :cond_baf
    check-cast v0, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;

    goto :goto_bb3

    :cond_bb2
    const/4 v0, 0x0

    :goto_bb3
    if-eqz v0, :cond_cdc

    .line 319
    sget-object v3, Lkofua/pyS;->pOqb:Lkofua/huw;

    .line 320
    invoke-virtual {v3}, Lkofua/aud;->iHvb()Ljava/lang/Object;

    move-result-object v4

    .line 321
    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-nez v4, :cond_bd1

    sget-object v4, Lkofua/pyS;->yby:Lkofua/tHQ;

    .line 322
    invoke-virtual {v4}, Lkofua/aud;->iHvb()Ljava/lang/Object;

    move-result-object v4

    .line 323
    check-cast v4, Ljava/util/Set;

    invoke-interface {v4, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_cdc

    .line 324
    :cond_bd1
    invoke-virtual {v3}, Lkofua/aud;->iHvb()Ljava/lang/Object;

    move-result-object v3

    .line 325
    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_c80

    .line 326
    invoke-virtual {v0}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;->getPlayExtConf()Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayAbilityExtConf;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayAbilityExtConf;->clearFreyaConfig()V

    .line 327
    invoke-virtual {v0}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;->getViewInfo()Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;

    move-result-object v3

    .line 328
    invoke-virtual {v3}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->clearAnimation()V

    .line 329
    invoke-virtual {v3}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->clearCouponInfo()V

    .line 330
    invoke-virtual {v3}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->getEndPage()Lcom/bapis/bilibili/pgc/gateway/player/v2/EndPage;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bapis/bilibili/pgc/gateway/player/v2/EndPage;->getDialog()Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;->getType()Ljava/lang/String;

    move-result-object v4

    move-object v5, v13

    invoke-static {v4, v5}, Lkofua/IvH;->EtB(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_c04

    .line 331
    invoke-virtual {v3}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->clearEndPage()V

    .line 332
    :cond_c04
    invoke-virtual {v3}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->clearHighDefinitionTrialInfo()V

    .line 333
    invoke-virtual {v3}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->clearPayTip()V

    .line 334
    invoke-virtual {v3}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->getPopWin()Lcom/bapis/bilibili/pgc/gateway/player/v2/PopWin;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PopWin;->getButtonList()Ljava/util/List;

    move-result-object v4

    .line 335
    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_c19

    goto :goto_c34

    .line 336
    :cond_c19
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_c1d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_c34

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/bapis/bilibili/pgc/gateway/player/v2/ButtonInfo;

    .line 337
    invoke-virtual {v6}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ButtonInfo;->getActionType()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v5}, Lkofua/IvH;->EtB(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_c1d

    goto :goto_c37

    .line 338
    :cond_c34
    :goto_c34
    invoke-virtual {v3}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->clearPopWin()V

    .line 339
    :goto_c37
    invoke-virtual {v3}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->getToast()Lcom/bapis/bilibili/pgc/gateway/player/v2/Toast;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bapis/bilibili/pgc/gateway/player/v2/Toast;->getButton()Lcom/bapis/bilibili/pgc/gateway/player/v2/ButtonInfo;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ButtonInfo;->getActionType()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v5}, Lkofua/IvH;->EtB(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_c4c

    .line 340
    invoke-virtual {v3}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->clearToast()V

    .line 341
    :cond_c4c
    invoke-virtual {v3}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->getTryWatchPromptBar()Lcom/bapis/bilibili/pgc/gateway/player/v2/PromptBar;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PromptBar;->getButtonList()Ljava/util/List;

    move-result-object v4

    .line 342
    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_c5b

    goto :goto_c76

    .line 343
    :cond_c5b
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_c5f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_c76

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/bapis/bilibili/pgc/gateway/player/v2/ButtonInfo;

    .line 344
    invoke-virtual {v6}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ButtonInfo;->getActionType()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v5}, Lkofua/IvH;->EtB(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_c5f

    goto :goto_c79

    .line 345
    :cond_c76
    :goto_c76
    invoke-virtual {v3}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->clearTryWatchPromptBar()V

    .line 346
    :goto_c79
    invoke-virtual {v3}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->getMutableExtToastMap()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->clear()V

    .line 347
    :cond_c80
    sget-object v3, Lkofua/pyS;->yby:Lkofua/tHQ;

    .line 348
    invoke-virtual {v3}, Lkofua/aud;->iHvb()Ljava/lang/Object;

    move-result-object v3

    .line 349
    check-cast v3, Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c95

    .line 350
    invoke-virtual {v0}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;->getBusiness()Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewBusinessInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewBusinessInfo;->clearRecordInfo()V

    .line 351
    :cond_c95
    invoke-static {v14, v0}, Lkofua/FGqb;->knfb(Ljava/lang/String;Lcom/google/protobuf/GeneratedMessageLite;)Lcom/google/protobuf/Any;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->setSupplement(Lcom/google/protobuf/Any;)V

    .line 352
    sget-object v0, Lkofua/pyS;->pOqb:Lkofua/huw;

    .line 353
    invoke-virtual {v0}, Lkofua/aud;->iHvb()Ljava/lang/Object;

    move-result-object v0

    .line 354
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_cdc

    .line 355
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getViewInfo()Lcom/bapis/bilibili/playershared/ViewInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/ViewInfo;->getPromptBar()Lcom/bapis/bilibili/playershared/PromptBar;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/PromptBar;->getButtonList()Ljava/util/List;

    move-result-object v0

    .line 356
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_cbd

    goto :goto_cdc

    .line 357
    :cond_cbd
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_cc1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_cdc

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bapis/bilibili/playershared/ButtonInfo;

    .line 358
    invoke-virtual {v2}, Lcom/bapis/bilibili/playershared/ButtonInfo;->getActionType()Lcom/bapis/bilibili/playershared/ButtonAction;

    move-result-object v2

    sget-object v3, Lcom/bapis/bilibili/playershared/ButtonAction;->VIP:Lcom/bapis/bilibili/playershared/ButtonAction;

    if-ne v2, v3, :cond_cc1

    .line 359
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getViewInfo()Lcom/bapis/bilibili/playershared/ViewInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/ViewInfo;->clearPromptBar()V

    :cond_cdc
    :goto_cdc
    move-object v14, v1

    :goto_cdd
    if-eqz v14, :cond_cf9

    .line 360
    invoke-virtual/range {v16 .. v16}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->getVod()Lcom/bapis/bilibili/playershared/VideoVod;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VideoVod;->getDownload()I

    move-result v0

    invoke-static {v14, v0}, Lapp/revanced/bilibili/ext/MultiThreadStreamHook;->onPlayViewUnite(Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;I)V

    if-nez v0, :cond_cf9

    .line 361
    invoke-virtual {v14}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getPlayArc()Lcom/bapis/bilibili/playershared/PlayArc;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/PlayArc;->getCid()J

    move-result-wide v0

    .line 362
    new-instance v2, Lkofua/amcb;

    invoke-direct {v2, v0, v1}, Lkofua/amcb;-><init>(J)V

    invoke-static {v2}, Lkofua/NYib;->bitb(Lkofua/oKf;)V

    :cond_cf9
    return-object v14

    .line 363
    :cond_cfa
    throw p4
.end method

.method public final iHvb()Lkofua/Vlw;
    .registers 3

    .line 1
    new-instance p0, Lkofua/Vlw;

    .line 2
    .line 3
    const-class v0, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;

    .line 4
    .line 5
    const-class v1, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;

    .line 6
    .line 7
    invoke-direct {p0, v0, v1}, Lkofua/Vlw;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public final moL(Lcom/google/protobuf/GeneratedMessageLite;)Z
    .registers 2

    .line 1
    instance-of p0, p1, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;

    .line 2
    .line 3
    return p0
.end method

.method public final zIf(Lcom/google/protobuf/GeneratedMessageLite;)[B
    .registers 3

    .line 1
    check-cast p1, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;

    .line 2
    .line 3
    sget-object p0, Lkofua/pyS;->evr:Lkofua/huw;

    .line 4
    .line 5
    invoke-virtual {p0}, Lkofua/aud;->iHvb()Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    check-cast p0, Ljava/lang/Boolean;

    .line 10
    .line 11
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    invoke-virtual {p1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->getVod()Lcom/bapis/bilibili/playershared/VideoVod;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VideoVod;->getDownload()I

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    if-lez v0, :cond_3d

    .line 24
    .line 25
    if-nez p0, :cond_1b

    .line 26
    .line 27
    goto :goto_3d

    .line 28
    :cond_1b
    invoke-virtual {p1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->toByteArray()[B

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    invoke-static {p0}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->parseFrom([B)Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    invoke-virtual {p0}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->clearPlayCtrl()V

    .line 37
    .line 38
    .line 39
    invoke-virtual {p0}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->getVod()Lcom/bapis/bilibili/playershared/VideoVod;

    .line 40
    .line 41
    .line 42
    move-result-object p1

    .line 43
    const/4 v0, 0x0

    .line 44
    invoke-virtual {p1, v0}, Lcom/bapis/bilibili/playershared/VideoVod;->setDownload(I)V

    .line 45
    .line 46
    .line 47
    const v0, 0x14fd4

    .line 48
    .line 49
    .line 50
    invoke-virtual {p1, v0}, Lcom/bapis/bilibili/playershared/VideoVod;->setFnval(I)V

    .line 51
    .line 52
    .line 53
    const/4 v0, 0x1

    .line 54
    invoke-virtual {p1, v0}, Lcom/bapis/bilibili/playershared/VideoVod;->setFourk(Z)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {p0}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->toByteArray()[B

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    return-object p0

    .line 62
    :cond_3d
    :goto_3d
    invoke-virtual {p1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->toByteArray()[B

    .line 63
    .line 64
    .line 65
    move-result-object p0

    .line 66
    return-object p0
.end method
