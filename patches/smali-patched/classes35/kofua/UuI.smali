.class public final Lkofua/UuI;
.super Lkofua/abC;
.source ""


# static fields
.field public static final eZX:Lkofua/UuI;

.field public static final vuD:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Lkofua/UuI;

    .line 2
    .line 3
    invoke-direct {v0}, Lkofua/abC;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lkofua/UuI;->eZX:Lkofua/UuI;

    .line 7
    .line 8
    const/4 v0, 0x1

    .line 9
    sput-boolean v0, Lkofua/UuI;->vuD:Z

    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public final BN()Lkofua/Jcmb;
    .registers 3

    .line 1
    new-instance p0, Lkofua/Jcmb;

    .line 2
    .line 3
    const-class v0, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;

    .line 4
    .line 5
    const-class v1, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;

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
    instance-of p0, p1, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;

    .line 2
    .line 3
    return p0
.end method

.method public final NNp(Lcom/google/protobuf/GeneratedMessageLite;)[B
    .registers 3

    .line 1
    check-cast p1, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;

    .line 2
    .line 3
    sget-object p0, Lkofua/jnjb;->UfJ:Lkofua/dnab;

    .line 4
    .line 5
    invoke-virtual {p0}, Lkofua/nNob;->BN()Ljava/lang/Object;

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

.method public final eZX()Z
    .registers 1

    .line 1
    sget-boolean p0, Lkofua/UuI;->vuD:Z

    .line 2
    .line 3
    return p0
.end method

.method public final kycb(Lcom/google/protobuf/GeneratedMessageLite;)Ljava/lang/Object;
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
    invoke-static {}, Lkofua/HXsb;->vuD()I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    invoke-static {}, Lkofua/HXsb;->BN()I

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

.method public final vuD(Ljava/lang/String;Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/GeneratedMessageLite;Lcom/bilibili/lib/moss/api/MossException;)Lcom/google/protobuf/GeneratedMessageLite;
    .registers 29

    move-object/from16 v0, p4

    .line 1
    move-object/from16 v1, p2

    check-cast v1, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;

    move-object/from16 v2, p3

    check-cast v2, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;

    .line 2
    sget-object v3, Lkofua/YAob;->BN:Lkofua/fhhb;

    new-instance v3, Lkofua/GHc;

    const/16 v4, 0xe

    invoke-direct {v3, v4}, Lkofua/GHc;-><init>(I)V

    .line 3
    sget-object v4, Lkofua/jnjb;->uckb:Lkofua/dnab;

    .line 4
    invoke-virtual {v4}, Lkofua/nNob;->BN()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    .line 5
    sget-object v5, Lkofua/jnjb;->UfJ:Lkofua/dnab;

    .line 6
    invoke-virtual {v5}, Lkofua/nNob;->BN()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    .line 7
    sget-object v6, Lkofua/jnjb;->AFdb:Lkofua/dnab;

    .line 8
    invoke-virtual {v6}, Lkofua/nNob;->BN()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    .line 9
    sget-object v7, Lkofua/QVkb;->Xxo:Lkofua/Hcq;

    .line 10
    invoke-virtual {v7}, Lkofua/Hcq;->getValue()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lkofua/QVkb;

    .line 11
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->getExtraContentMap()Ljava/util/Map;

    move-result-object v7

    const-string v9, "biz_type"

    invoke-interface {v7, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    const-string v9, "type.googleapis.com/bilibili.app.playerunite.pgcanymodel.PGCAnyModel"

    const-string v10, "pay"

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    if-eqz v7, :cond_65

    invoke-static {v7}, Lkofua/ICN;->kwj(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    if-nez v7, :cond_5d

    goto :goto_65

    :cond_5d
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    const/4 v14, 0x3

    if-ne v7, v14, :cond_65

    goto :goto_78

    :cond_65
    :goto_65
    if-eqz v2, :cond_72

    .line 12
    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getPlayArc()Lcom/bapis/bilibili/playershared/PlayArc;

    move-result-object v7

    if-eqz v7, :cond_72

    invoke-virtual {v7}, Lcom/bapis/bilibili/playershared/PlayArc;->getVideoType()Lcom/bapis/bilibili/playershared/BizType;

    move-result-object v7

    goto :goto_74

    :cond_72
    move-object/from16 v7, v17

    :goto_74
    sget-object v14, Lcom/bapis/bilibili/playershared/BizType;->BIZ_TYPE_PUGV:Lcom/bapis/bilibili/playershared/BizType;

    if-ne v7, v14, :cond_7d

    :goto_78
    if-nez v0, :cond_7c

    goto/16 :goto_189

    .line 13
    :cond_7c
    throw v0

    .line 14
    :cond_7d
    invoke-static {v2}, Lkofua/YAob;->NNp(Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;)Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;

    move-result-object v7

    .line 15
    invoke-static {v1, v2, v7}, Lkofua/YAob;->FWH(Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;)Lkofua/HeA;

    move-result-object v14

    iget-wide v11, v14, Lkofua/HeA;->vuD:J

    move/from16 p2, v4

    move/from16 p3, v5

    iget-wide v4, v14, Lkofua/HeA;->eZX:J

    cmp-long v4, v4, v18

    if-gtz v4, :cond_9a

    cmp-long v5, v11, v18

    if-gtz v5, :cond_9a

    if-eqz v7, :cond_98

    goto :goto_9a

    :cond_98
    const/4 v5, 0x0

    goto :goto_9b

    :cond_9a
    :goto_9a
    const/4 v5, 0x1

    :goto_9b
    if-nez v5, :cond_ae

    .line 16
    instance-of v15, v0, Lcom/bilibili/lib/moss/api/BusinessException;

    if-eqz v15, :cond_ae

    move-object v15, v0

    check-cast v15, Lcom/bilibili/lib/moss/api/BusinessException;

    invoke-virtual {v15}, Lcom/bilibili/lib/moss/api/BusinessException;->getCode()I

    move-result v15

    const/16 v13, -0x194

    if-ne v15, v13, :cond_ae

    const/4 v15, 0x1

    goto :goto_af

    :cond_ae
    const/4 v15, 0x0

    :goto_af
    if-eqz v0, :cond_bb

    .line 17
    invoke-static {v0}, Lkofua/YAob;->kycb(Lcom/bilibili/lib/moss/api/MossException;)Z

    move-result v13

    if-nez v13, :cond_bb

    if-eqz v15, :cond_ba

    goto :goto_bb

    :cond_ba
    throw v0

    .line 18
    :cond_bb
    :goto_bb
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->getVod()Lcom/bapis/bilibili/playershared/VideoVod;

    move-result-object v13

    invoke-virtual {v13}, Lcom/bapis/bilibili/playershared/VideoVod;->getDownload()I

    move-result v13

    if-lez v13, :cond_c7

    const/4 v13, 0x1

    goto :goto_c8

    :cond_c7
    const/4 v13, 0x0

    .line 19
    :goto_c8
    const-string v0, "area_limit"

    if-nez v15, :cond_17c

    invoke-static/range {p4 .. p4}, Lkofua/YAob;->kycb(Lcom/bilibili/lib/moss/api/MossException;)Z

    move-result v20

    if-nez v20, :cond_17c

    if-eqz v7, :cond_102

    invoke-virtual {v7}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;->getViewInfo()Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;

    move-result-object v20

    if-eqz v20, :cond_102

    .line 20
    invoke-virtual/range {v20 .. v20}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->getDialog()Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;

    move-result-object v21

    move/from16 v22, v4

    invoke-virtual/range {v21 .. v21}, Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;->getType()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v0}, Lkofua/dfA;->kycb(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_fc

    invoke-virtual/range {v20 .. v20}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->getEndPage()Lcom/bapis/bilibili/pgc/gateway/player/v2/EndPage;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bapis/bilibili/pgc/gateway/player/v2/EndPage;->getDialog()Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;->getType()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v0}, Lkofua/dfA;->kycb(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_104

    :cond_fc
    :goto_fc
    move/from16 v21, v5

    move/from16 v20, v6

    goto/16 :goto_180

    :cond_102
    move/from16 v22, v4

    :cond_104
    if-eqz v2, :cond_11e

    .line 21
    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getViewInfo()Lcom/bapis/bilibili/playershared/ViewInfo;

    move-result-object v4

    if-eqz v4, :cond_11e

    invoke-virtual {v4}, Lcom/bapis/bilibili/playershared/ViewInfo;->getDialogMapMap()Ljava/util/Map;

    move-result-object v4

    if-eqz v4, :cond_11e

    invoke-interface {v4}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v4

    if-eqz v4, :cond_11e

    .line 22
    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v20

    if-eqz v20, :cond_123

    :cond_11e
    move/from16 v21, v5

    move/from16 v20, v6

    goto :goto_17a

    .line 23
    :cond_123
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_127
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v20

    if-eqz v20, :cond_11e

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v20

    check-cast v20, Lcom/bapis/bilibili/playershared/Dialog;

    .line 24
    invoke-virtual/range {v20 .. v20}, Lcom/bapis/bilibili/playershared/Dialog;->getTitle()Lcom/bapis/bilibili/playershared/TextInfo;

    move-result-object v21

    move-object/from16 v23, v4

    invoke-virtual/range {v21 .. v21}, Lcom/bapis/bilibili/playershared/TextInfo;->getText()Ljava/lang/String;

    move-result-object v4

    invoke-virtual/range {v20 .. v20}, Lcom/bapis/bilibili/playershared/Dialog;->getSubtitle()Lcom/bapis/bilibili/playershared/TextInfo;

    move-result-object v20

    move/from16 v21, v5

    invoke-virtual/range {v20 .. v20}, Lcom/bapis/bilibili/playershared/TextInfo;->getText()Ljava/lang/String;

    move-result-object v5

    move/from16 v20, v6

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 25
    const-string v5, "\u5730\u533a\u65e0\u6cd5\u89c2\u770b"

    const/4 v6, 0x0

    .line 26
    invoke-static {v4, v5, v6}, Lkofua/NFk;->SEA(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v5

    if-nez v5, :cond_180

    .line 27
    const-string v5, "\u5730\u5340\u7121\u6cd5\u89c0\u770b"

    .line 28
    invoke-static {v4, v5, v6}, Lkofua/NFk;->SEA(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v5

    if-nez v5, :cond_180

    .line 29
    const-string v5, "not available in your region"

    const/4 v6, 0x1

    invoke-static {v4, v5, v6}, Lkofua/NFk;->SEA(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_173

    goto :goto_180

    :cond_173
    move/from16 v6, v20

    move/from16 v5, v21

    move-object/from16 v4, v23

    goto :goto_127

    :goto_17a
    const/4 v6, 0x0

    goto :goto_181

    :cond_17c
    move/from16 v22, v4

    goto/16 :goto_fc

    :cond_180
    :goto_180
    const/4 v6, 0x1

    :goto_181
    if-nez v21, :cond_190

    if-eqz p2, :cond_187

    if-nez v6, :cond_190

    :cond_187
    if-nez p4, :cond_18f

    :goto_189
    move-object v7, v9

    move-object v4, v10

    const/4 v5, 0x1

    const/4 v6, 0x0

    goto/16 :goto_3b7

    .line 30
    :cond_18f
    throw p4

    :cond_190
    if-eqz v7, :cond_1dd

    .line 31
    invoke-virtual {v7}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;->getViewInfo()Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;

    move-result-object v4

    if-eqz v4, :cond_1dd

    .line 32
    invoke-virtual {v4}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->getDialog()Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;

    move-result-object v5

    invoke-virtual {v5}, Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;->getType()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v10}, Lkofua/dfA;->kycb(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1df

    invoke-virtual {v4}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->getDialog()Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;

    move-result-object v5

    invoke-virtual {v5}, Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;->getType()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v23, v4

    const-string v4, "vip"

    invoke-static {v5, v4}, Lkofua/dfA;->kycb(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1df

    invoke-virtual/range {v23 .. v23}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->getEndPage()Lcom/bapis/bilibili/pgc/gateway/player/v2/EndPage;

    move-result-object v5

    invoke-virtual {v5}, Lcom/bapis/bilibili/pgc/gateway/player/v2/EndPage;->getDialog()Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;

    move-result-object v5

    invoke-virtual {v5}, Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;->getType()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v10}, Lkofua/dfA;->kycb(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1df

    invoke-virtual/range {v23 .. v23}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->getEndPage()Lcom/bapis/bilibili/pgc/gateway/player/v2/EndPage;

    move-result-object v5

    invoke-virtual {v5}, Lcom/bapis/bilibili/pgc/gateway/player/v2/EndPage;->getDialog()Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;

    move-result-object v5

    invoke-virtual {v5}, Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;->getType()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v4}, Lkofua/dfA;->kycb(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1dd

    goto :goto_1df

    :cond_1dd
    const/4 v4, 0x0

    goto :goto_1e0

    :cond_1df
    :goto_1df
    const/4 v4, 0x1

    :goto_1e0
    if-gtz v22, :cond_1f9

    cmp-long v5, v11, v18

    if-gtz v5, :cond_1f9

    .line 33
    iget-wide v11, v14, Lkofua/HeA;->BN:J

    cmp-long v5, v11, v18

    if-lez v5, :cond_1f7

    .line 34
    iget-wide v11, v14, Lkofua/HeA;->jAJ:J

    cmp-long v5, v11, v18

    if-gtz v5, :cond_1f9

    if-nez v21, :cond_1f7

    if-eqz v6, :cond_1f7

    goto :goto_1f9

    :cond_1f7
    const/4 v5, 0x0

    goto :goto_1fa

    :cond_1f9
    :goto_1f9
    const/4 v5, 0x1

    :goto_1fa
    if-nez v6, :cond_205

    .line 35
    invoke-static {v2}, Lkofua/YAob;->jAJ(Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;)Z

    move-result v11

    if-nez v11, :cond_203

    goto :goto_205

    :cond_203
    const/4 v11, 0x0

    goto :goto_206

    :cond_205
    :goto_205
    const/4 v11, 0x1

    :goto_206
    if-eqz v13, :cond_20f

    if-nez p3, :cond_20f

    if-eqz v6, :cond_20d

    goto :goto_20f

    :cond_20d
    const/4 v6, 0x0

    goto :goto_210

    :cond_20f
    :goto_20f
    const/4 v6, 0x1

    :goto_210
    if-eqz p2, :cond_34c

    if-eqz v5, :cond_34c

    if-nez v4, :cond_34c

    if-eqz v11, :cond_34c

    if-eqz v6, :cond_34c

    .line 36
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->getVod()Lcom/bapis/bilibili/playershared/VideoVod;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bapis/bilibili/playershared/VideoVod;->getDownload()I

    move-result v4

    if-lez v4, :cond_226

    if-nez p3, :cond_229

    :cond_226
    const/4 v6, 0x0

    const/4 v11, 0x1

    goto :goto_24b

    .line 37
    :cond_229
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->toByteArray()[B

    move-result-object v4

    invoke-static {v4}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->parseFrom([B)Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;

    move-result-object v4

    .line 38
    invoke-virtual {v4}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->clearPlayCtrl()V

    .line 39
    invoke-virtual {v4}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->getVod()Lcom/bapis/bilibili/playershared/VideoVod;

    move-result-object v5

    const/4 v6, 0x0

    .line 40
    invoke-virtual {v5, v6}, Lcom/bapis/bilibili/playershared/VideoVod;->setDownload(I)V

    const v11, 0x14fd4

    .line 41
    invoke-virtual {v5, v11}, Lcom/bapis/bilibili/playershared/VideoVod;->setFnval(I)V

    const/4 v11, 0x1

    .line 42
    invoke-virtual {v5, v11}, Lcom/bapis/bilibili/playershared/VideoVod;->setFourk(Z)V

    .line 43
    invoke-virtual {v4}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->toByteArray()[B

    move-result-object v4

    goto :goto_24f

    .line 44
    :goto_24b
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->toByteArray()[B

    move-result-object v4

    :goto_24f
    if-eqz v7, :cond_268

    .line 45
    invoke-virtual {v7}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;->getBusiness()Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewBusinessInfo;

    move-result-object v5

    if-eqz v5, :cond_268

    invoke-virtual {v5}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewBusinessInfo;->getEpisodeInfo()Lcom/bapis/bilibili/pgc/gateway/player/v2/EpisodeInfo;

    move-result-object v5

    if-eqz v5, :cond_268

    invoke-virtual {v5}, Lcom/bapis/bilibili/pgc/gateway/player/v2/EpisodeInfo;->getSeasonInfo()Lcom/bapis/bilibili/pgc/gateway/player/v2/SeasonInfo;

    move-result-object v5

    if-eqz v5, :cond_268

    invoke-virtual {v5}, Lcom/bapis/bilibili/pgc/gateway/player/v2/SeasonInfo;->getTitle()Ljava/lang/String;

    move-result-object v5

    goto :goto_26a

    :cond_268
    move-object/from16 v5, v17

    :goto_26a
    if-nez v5, :cond_26e

    const-string v5, ""

    :cond_26e
    move-object v7, v9

    .line 46
    :try_start_26f
    const-string v9, "/bilibili.app.playerunite.v1.Player/PlayViewUnite"
    :try_end_271
    .catch Lkofua/rrpb; {:try_start_26f .. :try_end_271} :catch_2ae

    move v12, v11

    :try_start_272
    new-instance v11, Lkofua/Nrl;

    invoke-direct {v11, v14, v5}, Lkofua/Nrl;-><init>(Lkofua/HeA;Ljava/lang/String;)V
    :try_end_277
    .catch Lkofua/rrpb; {:try_start_272 .. :try_end_277} :catch_2ab

    move v5, v12

    :try_start_278
    sget-object v12, Lkofua/pVp;->uckb:Lkofua/pVp;

    new-instance v13, Lkofua/jnl;
    :try_end_27c
    .catch Lkofua/rrpb; {:try_start_278 .. :try_end_27c} :catch_2a9

    const/4 v5, 0x2

    :try_start_27d
    invoke-direct {v13, v5, v14}, Lkofua/jnl;-><init>(ILjava/lang/Object;)V
    :try_end_280
    .catch Lkofua/rrpb; {:try_start_27d .. :try_end_280} :catch_2a6

    const/4 v14, 0x0

    const/16 v16, 0xe0

    move-object v5, v10

    move-object v10, v4

    move-object v4, v5

    const/4 v5, 0x1

    :try_start_287
    invoke-static/range {v8 .. v16}, Lkofua/QVkb;->BN(Lkofua/QVkb;Ljava/lang/String;[BLkofua/Nrl;Lkofua/VAx;Lkofua/VAx;Lkofua/NTG;ZI)Lkofua/hig;

    move-result-object v9

    iget-object v10, v9, Lkofua/hig;->BN:Ljava/lang/Object;

    .line 47
    iget-object v8, v8, Lkofua/QVkb;->vuD:Lkofua/bpl;

    .line 48
    move-object v11, v10

    check-cast v11, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;

    .line 49
    invoke-static {v11}, Lkofua/YAob;->NNp(Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;)Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;

    move-result-object v12

    invoke-static {v1, v11, v12}, Lkofua/YAob;->FWH(Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;)Lkofua/HeA;

    move-result-object v11

    .line 50
    iget-object v9, v9, Lkofua/hig;->jAJ:Lkofua/NTG;

    .line 51
    invoke-virtual {v8, v11, v9}, Lkofua/bpl;->jAJ(Lkofua/HeA;Lkofua/NTG;)V

    .line 52
    invoke-virtual {v3, v10}, Lkofua/GHc;->vuD(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast v10, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;
    :try_end_2a4
    .catch Lkofua/rrpb; {:try_start_287 .. :try_end_2a4} :catch_2b0

    goto/16 :goto_353

    :catch_2a6
    move-object v4, v10

    const/4 v5, 0x1

    goto :goto_2b0

    :catch_2a9
    move-object v4, v10

    goto :goto_2b0

    :catch_2ab
    move-object v4, v10

    move v5, v12

    goto :goto_2b0

    :catch_2ae
    move-object v4, v10

    move v5, v11

    :catch_2b0
    :goto_2b0
    if-eqz v2, :cond_2bf

    .line 53
    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->toByteArray()[B

    move-result-object v3

    invoke-static {v3}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->parseFrom([B)Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;

    move-result-object v3

    if-nez v3, :cond_2bd

    goto :goto_2bf

    :cond_2bd
    :goto_2bd
    move-object v10, v3

    goto :goto_2c5

    :cond_2bf
    :goto_2bf
    new-instance v3, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;

    invoke-direct {v3}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;-><init>()V

    goto :goto_2bd

    .line 54
    :goto_2c5
    invoke-virtual {v10}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->clearVodInfo()V

    .line 55
    new-instance v3, Lcom/bapis/bilibili/playershared/ViewInfo;

    invoke-direct {v3}, Lcom/bapis/bilibili/playershared/ViewInfo;-><init>()V

    .line 56
    invoke-virtual {v3}, Lcom/bapis/bilibili/playershared/ViewInfo;->getMutableDialogMapMap()Ljava/util/Map;

    move-result-object v8

    new-instance v9, Lcom/bapis/bilibili/playershared/Dialog;

    invoke-direct {v9}, Lcom/bapis/bilibili/playershared/Dialog;-><init>()V

    .line 57
    sget-object v11, Lcom/bapis/bilibili/playershared/LimitActionType;->SHOW_LIMIT_DIALOG:Lcom/bapis/bilibili/playershared/LimitActionType;

    invoke-virtual {v9, v11}, Lcom/bapis/bilibili/playershared/Dialog;->setLimitActionType(Lcom/bapis/bilibili/playershared/LimitActionType;)V

    .line 58
    sget-object v11, Lcom/bapis/bilibili/playershared/GuideStyle;->VERTICAL_TEXT:Lcom/bapis/bilibili/playershared/GuideStyle;

    invoke-virtual {v9, v11}, Lcom/bapis/bilibili/playershared/Dialog;->setStyleType(Lcom/bapis/bilibili/playershared/GuideStyle;)V

    .line 59
    new-instance v11, Lcom/bapis/bilibili/playershared/TextInfo;

    invoke-direct {v11}, Lcom/bapis/bilibili/playershared/TextInfo;-><init>()V

    const-string v12, "\u83b7\u53d6\u64ad\u653e\u5730\u5740\u5931\u8d25"

    invoke-virtual {v11, v12}, Lcom/bapis/bilibili/playershared/TextInfo;->setText(Ljava/lang/String;)V

    const-string v13, "#ffffff"

    invoke-virtual {v11, v13}, Lcom/bapis/bilibili/playershared/TextInfo;->setTextColor(Ljava/lang/String;)V

    invoke-virtual {v9, v11}, Lcom/bapis/bilibili/playershared/Dialog;->setTitle(Lcom/bapis/bilibili/playershared/TextInfo;)V

    .line 60
    new-instance v11, Lcom/bapis/bilibili/playershared/TextInfo;

    invoke-direct {v11}, Lcom/bapis/bilibili/playershared/TextInfo;-><init>()V

    const-string v14, "\u8bf7\u68c0\u67e5\u5730\u533a\u4ee3\u7406\u6216\u5c1d\u8bd5\u5176\u4ed6\u5730\u533a"

    invoke-virtual {v11, v14}, Lcom/bapis/bilibili/playershared/TextInfo;->setText(Ljava/lang/String;)V

    invoke-virtual {v11, v13}, Lcom/bapis/bilibili/playershared/TextInfo;->setTextColor(Ljava/lang/String;)V

    invoke-virtual {v9, v11}, Lcom/bapis/bilibili/playershared/Dialog;->setSubtitle(Lcom/bapis/bilibili/playershared/TextInfo;)V

    .line 61
    const-string v11, "start_playing"

    invoke-interface {v8, v11, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    invoke-virtual {v10, v3}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->setViewInfo(Lcom/bapis/bilibili/playershared/ViewInfo;)V

    .line 63
    invoke-static {v10}, Lkofua/YAob;->NNp(Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;)Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;

    move-result-object v3

    if-eqz v3, :cond_353

    .line 64
    invoke-virtual {v3}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;->hasBusiness()Z

    move-result v8

    if-eqz v8, :cond_31d

    invoke-virtual {v3}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;->getBusiness()Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewBusinessInfo;

    move-result-object v8

    invoke-virtual {v8}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewBusinessInfo;->clearLimitActionType()V

    .line 65
    :cond_31d
    invoke-virtual {v3}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;->hasViewInfo()Z

    move-result v8

    if-nez v8, :cond_32b

    new-instance v8, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;

    invoke-direct {v8}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;-><init>()V

    invoke-virtual {v3, v8}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;->setViewInfo(Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;)V

    .line 66
    :cond_32b
    invoke-virtual {v3}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;->getViewInfo()Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;

    move-result-object v8

    invoke-virtual {v8}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->clearEndPage()V

    .line 67
    invoke-virtual {v3}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;->getViewInfo()Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;

    move-result-object v8

    new-instance v9, Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;

    invoke-direct {v9}, Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;-><init>()V

    .line 68
    invoke-virtual {v9, v0}, Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;->setType(Ljava/lang/String;)V

    invoke-virtual {v9, v12}, Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;->setMsg(Ljava/lang/String;)V

    .line 69
    invoke-virtual {v8, v9}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->setDialog(Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;)V

    .line 70
    invoke-static {v7, v3}, Lkofua/QjK;->strb(Ljava/lang/String;Lcom/google/protobuf/GeneratedMessageLite;)Lcom/google/protobuf/Any;

    move-result-object v0

    invoke-virtual {v10, v0}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->setSupplement(Lcom/google/protobuf/Any;)V

    goto :goto_353

    :cond_34c
    move-object v7, v9

    move-object v4, v10

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-nez p4, :cond_b10

    move-object v10, v2

    :cond_353
    :goto_353
    if-nez v10, :cond_358

    move-object/from16 v2, v17

    goto :goto_3b7

    :cond_358
    if-ne v10, v2, :cond_362

    .line 71
    invoke-virtual {v10}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->toByteArray()[B

    move-result-object v0

    invoke-static {v0}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->parseFrom([B)Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;

    move-result-object v10

    .line 72
    :cond_362
    invoke-static {v10}, Lkofua/YAob;->NNp(Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;)Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;

    move-result-object v0

    if-eqz v20, :cond_3b6

    .line 73
    invoke-virtual {v10}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->hasPlayArcConf()Z

    move-result v2

    if-nez v2, :cond_376

    new-instance v2, Lcom/bapis/bilibili/playershared/PlayArcConf;

    invoke-direct {v2}, Lcom/bapis/bilibili/playershared/PlayArcConf;-><init>()V

    invoke-virtual {v10, v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->setPlayArcConf(Lcom/bapis/bilibili/playershared/PlayArcConf;)V

    .line 74
    :cond_376
    invoke-virtual {v10}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getPlayArcConf()Lcom/bapis/bilibili/playershared/PlayArcConf;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bapis/bilibili/playershared/PlayArcConf;->getMutableArcConfsMap()Ljava/util/Map;

    move-result-object v2

    sget-object v3, Lcom/bapis/bilibili/playershared/ConfType;->SMALLWINDOW:Lcom/bapis/bilibili/playershared/ConfType;

    invoke-virtual {v3}, Lcom/bapis/bilibili/playershared/ConfType;->getNumber()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v8, Lcom/bapis/bilibili/playershared/ArcConf;

    invoke-direct {v8}, Lcom/bapis/bilibili/playershared/ArcConf;-><init>()V

    invoke-virtual {v8, v5}, Lcom/bapis/bilibili/playershared/ArcConf;->setIsSupport(Z)V

    invoke-virtual {v8, v6}, Lcom/bapis/bilibili/playershared/ArcConf;->setDisabled(Z)V

    invoke-interface {v2, v3, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v0, :cond_3b6

    .line 75
    invoke-virtual {v0}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;->hasBusiness()Z

    move-result v2

    if-nez v2, :cond_3a6

    new-instance v2, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewBusinessInfo;

    invoke-direct {v2}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewBusinessInfo;-><init>()V

    invoke-virtual {v0, v2}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;->setBusiness(Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewBusinessInfo;)V

    .line 76
    :cond_3a6
    invoke-virtual {v0}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;->getBusiness()Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewBusinessInfo;

    move-result-object v2

    sget-object v3, Lcom/bapis/bilibili/pgc/gateway/player/v2/InlineType;->TYPE_WHOLE:Lcom/bapis/bilibili/pgc/gateway/player/v2/InlineType;

    invoke-virtual {v2, v3}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewBusinessInfo;->setInlineType(Lcom/bapis/bilibili/pgc/gateway/player/v2/InlineType;)V

    .line 77
    invoke-static {v7, v0}, Lkofua/QjK;->strb(Ljava/lang/String;Lcom/google/protobuf/GeneratedMessageLite;)Lcom/google/protobuf/Any;

    move-result-object v0

    invoke-virtual {v10, v0}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->setSupplement(Lcom/google/protobuf/Any;)V

    :cond_3b6
    move-object v2, v10

    :goto_3b7
    if-nez v2, :cond_3bb

    goto/16 :goto_af3

    .line 78
    :cond_3bb
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->getVod()Lcom/bapis/bilibili/playershared/VideoVod;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VideoVod;->getDownload()I

    move-result v0

    if-lez v0, :cond_3c7

    move v12, v5

    goto :goto_3c8

    :cond_3c7
    move v12, v6

    .line 79
    :goto_3c8
    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getViewInfo()Lcom/bapis/bilibili/playershared/ViewInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/ViewInfo;->hasExpSwitch()Z

    move-result v0

    if-eqz v0, :cond_3ea

    .line 80
    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getViewInfo()Lcom/bapis/bilibili/playershared/ViewInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/ViewInfo;->getExpSwitch()Lcom/bapis/bilibili/playershared/ExpSwitch;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/ExpSwitch;->getMutableExpAbMap()Ljava/util/Map;

    move-result-object v0

    .line 81
    const-string v3, "vipVision"

    const-string v8, "0"

    invoke-interface {v0, v3, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    const-string v3, "charging_auto"

    invoke-interface {v0, v3, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    :cond_3ea
    sget-object v0, Lkofua/jnjb;->aDu:Lkofua/dnab;

    .line 84
    invoke-virtual {v0}, Lkofua/nNob;->BN()Ljava/lang/Object;

    move-result-object v0

    .line 85
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_43a

    .line 86
    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVodInfo()Lcom/bapis/bilibili/playershared/VodInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->hasLossLessItem()Z

    move-result v0

    if-eqz v0, :cond_417

    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVodInfo()Lcom/bapis/bilibili/playershared/VodInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->getLossLessItem()Lcom/bapis/bilibili/playershared/LossLessItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/LossLessItem;->hasAudio()Z

    move-result v0

    if-nez v0, :cond_417

    .line 87
    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVodInfo()Lcom/bapis/bilibili/playershared/VodInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->clearLossLessItem()V

    .line 88
    :cond_417
    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVodInfo()Lcom/bapis/bilibili/playershared/VodInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->hasDolby()Z

    move-result v0

    if-eqz v0, :cond_43a

    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVodInfo()Lcom/bapis/bilibili/playershared/VodInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->getDolby()Lcom/bapis/bilibili/playershared/DolbyItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/DolbyItem;->getAudioList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_43a

    .line 89
    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVodInfo()Lcom/bapis/bilibili/playershared/VodInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->clearDolby()V

    .line 90
    :cond_43a
    sget-object v0, Lkofua/jnjb;->nJz:Lkofua/dnab;

    .line 91
    invoke-virtual {v0}, Lkofua/nNob;->BN()Ljava/lang/Object;

    move-result-object v0

    .line 92
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_483

    .line 93
    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVodInfo()Lcom/bapis/bilibili/playershared/VodInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->hasLossLessItem()Z

    move-result v0

    if-eqz v0, :cond_483

    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVodInfo()Lcom/bapis/bilibili/playershared/VodInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->getLossLessItem()Lcom/bapis/bilibili/playershared/LossLessItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/LossLessItem;->hasAudio()Z

    move-result v0

    if-eqz v0, :cond_483

    .line 94
    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVodInfo()Lcom/bapis/bilibili/playershared/VodInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->hasDolby()Z

    move-result v0

    if-eqz v0, :cond_483

    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVodInfo()Lcom/bapis/bilibili/playershared/VodInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->getDolby()Lcom/bapis/bilibili/playershared/DolbyItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/DolbyItem;->getAudioList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_483

    .line 95
    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVodInfo()Lcom/bapis/bilibili/playershared/VodInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->clearDolby()V

    .line 96
    :cond_483
    invoke-static {}, Lkofua/QjK;->Zed()I

    move-result v0

    const v3, 0x7c8300

    if-lt v0, v3, :cond_4ac

    .line 97
    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVodInfo()Lcom/bapis/bilibili/playershared/VodInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->getStreamListList()Ljava/util/List;

    move-result-object v0

    .line 98
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_498
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4ac

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bapis/bilibili/playershared/Stream;

    .line 99
    invoke-virtual {v3}, Lcom/bapis/bilibili/playershared/Stream;->getStreamInfo()Lcom/bapis/bilibili/playershared/StreamInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bapis/bilibili/playershared/StreamInfo;->clearSubtitle()V

    goto :goto_498

    .line 100
    :cond_4ac
    sget-object v0, Lkofua/jnjb;->strb:Lkofua/dnab;

    .line 101
    invoke-virtual {v0}, Lkofua/nNob;->BN()Ljava/lang/Object;

    move-result-object v0

    .line 102
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_510

    .line 103
    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getPlayDeviceConf()Lcom/bapis/bilibili/playershared/PlayDeviceConf;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/PlayDeviceConf;->getDeviceConfsMap()Ljava/util/Map;

    move-result-object v0

    .line 104
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    .line 105
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 106
    :cond_4ca
    :goto_4ca
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4ed

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v8, v3

    check-cast v8, Ljava/util/Map$Entry;

    .line 107
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    sget-object v9, Lcom/bapis/bilibili/playershared/ConfType;->LOSSLESS:Lcom/bapis/bilibili/playershared/ConfType;

    invoke-virtual {v9}, Lcom/bapis/bilibili/playershared/ConfType;->getNumber()I

    move-result v9

    if-nez v8, :cond_4e6

    goto :goto_4ca

    :cond_4e6
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-ne v8, v9, :cond_4ca

    goto :goto_4ef

    :cond_4ed
    move-object/from16 v3, v17

    .line 108
    :goto_4ef
    check-cast v3, Ljava/util/Map$Entry;

    if-eqz v3, :cond_510

    .line 109
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bapis/bilibili/playershared/DeviceConf;

    if-eqz v0, :cond_510

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/DeviceConf;->getConfValue()Lcom/bapis/bilibili/playershared/ConfValue;

    move-result-object v0

    if-eqz v0, :cond_510

    sget-object v3, Lkofua/jnjb;->yHH:Lkofua/dnab;

    .line 110
    invoke-virtual {v3}, Lkofua/nNob;->BN()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    .line 111
    invoke-virtual {v0, v3}, Lcom/bapis/bilibili/playershared/ConfValue;->setSwitchVal(Z)V

    .line 112
    :cond_510
    sget-object v0, Lkofua/jnjb;->DDtb:Lkofua/dnab;

    .line 113
    invoke-virtual {v0}, Lkofua/nNob;->BN()Ljava/lang/Object;

    move-result-object v0

    .line 114
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_632

    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->hasPlayArcConf()Z

    move-result v0

    if-eqz v0, :cond_632

    .line 115
    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getPlayArcConf()Lcom/bapis/bilibili/playershared/PlayArcConf;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/PlayArcConf;->getArcConfsMap()Ljava/util/Map;

    move-result-object v0

    .line 116
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    .line 117
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 118
    :cond_534
    :goto_534
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_557

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v8, v3

    check-cast v8, Ljava/util/Map$Entry;

    .line 119
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    sget-object v9, Lcom/bapis/bilibili/playershared/ConfType;->BACKGROUNDPLAY:Lcom/bapis/bilibili/playershared/ConfType;

    invoke-virtual {v9}, Lcom/bapis/bilibili/playershared/ConfType;->getNumber()I

    move-result v9

    if-nez v8, :cond_550

    goto :goto_534

    :cond_550
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-ne v8, v9, :cond_534

    goto :goto_559

    :cond_557
    move-object/from16 v3, v17

    .line 120
    :goto_559
    check-cast v3, Ljava/util/Map$Entry;

    if-eqz v3, :cond_5c1

    .line 121
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bapis/bilibili/playershared/ArcConf;

    if-eqz v0, :cond_5c1

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/ArcConf;->getDisabled()Z

    move-result v0

    if-ne v0, v5, :cond_5c1

    .line 122
    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getPlayDeviceConf()Lcom/bapis/bilibili/playershared/PlayDeviceConf;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/PlayDeviceConf;->getDeviceConfsMap()Ljava/util/Map;

    move-result-object v0

    .line 123
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    .line 124
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 125
    :cond_57b
    :goto_57b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_59e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v8, v3

    check-cast v8, Ljava/util/Map$Entry;

    .line 126
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    sget-object v9, Lcom/bapis/bilibili/playershared/ConfType;->BACKGROUNDPLAY:Lcom/bapis/bilibili/playershared/ConfType;

    invoke-virtual {v9}, Lcom/bapis/bilibili/playershared/ConfType;->getNumber()I

    move-result v9

    if-nez v8, :cond_597

    goto :goto_57b

    :cond_597
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-ne v8, v9, :cond_57b

    goto :goto_5a0

    :cond_59e
    move-object/from16 v3, v17

    .line 127
    :goto_5a0
    check-cast v3, Ljava/util/Map$Entry;

    if-eqz v3, :cond_5c1

    .line 128
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bapis/bilibili/playershared/DeviceConf;

    if-eqz v0, :cond_5c1

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/DeviceConf;->getConfValue()Lcom/bapis/bilibili/playershared/ConfValue;

    move-result-object v0

    if-eqz v0, :cond_5c1

    sget-object v3, Lkofua/jnjb;->Icfb:Lkofua/dnab;

    .line 129
    invoke-virtual {v3}, Lkofua/nNob;->BN()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    .line 130
    invoke-virtual {v0, v3}, Lcom/bapis/bilibili/playershared/ConfValue;->setSwitchVal(Z)V

    .line 131
    :cond_5c1
    new-instance v0, Lcom/bapis/bilibili/playershared/ArcConf;

    invoke-direct {v0}, Lcom/bapis/bilibili/playershared/ArcConf;-><init>()V

    .line 132
    invoke-virtual {v0, v5}, Lcom/bapis/bilibili/playershared/ArcConf;->setIsSupport(Z)V

    .line 133
    invoke-virtual {v0, v6}, Lcom/bapis/bilibili/playershared/ArcConf;->setDisabled(Z)V

    .line 134
    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getPlayArcConf()Lcom/bapis/bilibili/playershared/PlayArcConf;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bapis/bilibili/playershared/PlayArcConf;->getMutableArcConfsMap()Ljava/util/Map;

    move-result-object v3

    .line 135
    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getPlayArc()Lcom/bapis/bilibili/playershared/PlayArc;

    move-result-object v8

    invoke-virtual {v8}, Lcom/bapis/bilibili/playershared/PlayArc;->getVideoType()Lcom/bapis/bilibili/playershared/BizType;

    move-result-object v8

    sget-object v9, Lcom/bapis/bilibili/playershared/BizType;->BIZ_TYPE_UGC:Lcom/bapis/bilibili/playershared/BizType;

    if-ne v8, v9, :cond_612

    .line 136
    sget-object v8, Lcom/bapis/bilibili/playershared/ConfType;->CASTCONF:Lcom/bapis/bilibili/playershared/ConfType;

    invoke-virtual {v8}, Lcom/bapis/bilibili/playershared/ConfType;->getNumber()I

    move-result v8

    .line 137
    sget-object v9, Lcom/bapis/bilibili/playershared/ConfType;->BACKGROUNDPLAY:Lcom/bapis/bilibili/playershared/ConfType;

    invoke-virtual {v9}, Lcom/bapis/bilibili/playershared/ConfType;->getNumber()I

    move-result v9

    .line 138
    sget-object v10, Lcom/bapis/bilibili/playershared/ConfType;->SMALLWINDOW:Lcom/bapis/bilibili/playershared/ConfType;

    invoke-virtual {v10}, Lcom/bapis/bilibili/playershared/ConfType;->getNumber()I

    move-result v10

    .line 139
    sget-object v11, Lcom/bapis/bilibili/playershared/ConfType;->LISTEN:Lcom/bapis/bilibili/playershared/ConfType;

    invoke-virtual {v11}, Lcom/bapis/bilibili/playershared/ConfType;->getNumber()I

    move-result v11

    .line 140
    sget-object v13, Lcom/bapis/bilibili/playershared/ConfType;->LOCKSCREEN:Lcom/bapis/bilibili/playershared/ConfType;

    invoke-virtual {v13}, Lcom/bapis/bilibili/playershared/ConfType;->getNumber()I

    move-result v13

    filled-new-array {v8, v9, v10, v11, v13}, [I

    move-result-object v8

    move v13, v6

    :goto_603
    const/4 v9, 0x5

    if-ge v13, v9, :cond_632

    .line 141
    aget v9, v8, v13

    .line 142
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v3, v9, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v13, v13, 0x1

    goto :goto_603

    .line 143
    :cond_612
    sget-object v8, Lcom/bapis/bilibili/playershared/ConfType;->CASTCONF:Lcom/bapis/bilibili/playershared/ConfType;

    invoke-virtual {v8}, Lcom/bapis/bilibili/playershared/ConfType;->getNumber()I

    move-result v8

    .line 144
    sget-object v9, Lcom/bapis/bilibili/playershared/ConfType;->BACKGROUNDPLAY:Lcom/bapis/bilibili/playershared/ConfType;

    invoke-virtual {v9}, Lcom/bapis/bilibili/playershared/ConfType;->getNumber()I

    move-result v9

    filled-new-array {v8, v9}, [I

    move-result-object v8

    move v13, v6

    const/4 v9, 0x2

    :goto_624
    if-ge v13, v9, :cond_632

    .line 145
    aget v10, v8, v13

    .line 146
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v3, v10, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v13, v13, 0x1

    goto :goto_624

    .line 147
    :cond_632
    sget-object v0, Lkofua/jnjb;->QyX:Lkofua/dnab;

    .line 148
    invoke-virtual {v0}, Lkofua/nNob;->BN()Ljava/lang/Object;

    move-result-object v0

    .line 149
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_68d

    .line 150
    sget-object v0, Lcom/bapis/bilibili/playershared/ConfType;->FREYAENTER:Lcom/bapis/bilibili/playershared/ConfType;

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/ConfType;->getNumber()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sget-object v3, Lcom/bapis/bilibili/playershared/ConfType;->FREYAFULLENTER:Lcom/bapis/bilibili/playershared/ConfType;

    invoke-virtual {v3}, Lcom/bapis/bilibili/playershared/ConfType;->getNumber()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v0, v3}, [Ljava/lang/Integer;

    move-result-object v0

    .line 151
    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getPlayArcConf()Lcom/bapis/bilibili/playershared/PlayArcConf;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bapis/bilibili/playershared/PlayArcConf;->getMutableArcConfsMap()Ljava/util/Map;

    move-result-object v3

    .line 152
    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_668
    :goto_668
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_68d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/bapis/bilibili/playershared/ArcConf;

    .line 153
    invoke-static {v0, v9}, Lkofua/MEsb;->PxV([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_668

    .line 154
    invoke-virtual {v8, v6}, Lcom/bapis/bilibili/playershared/ArcConf;->setIsSupport(Z)V

    .line 155
    invoke-virtual {v8, v5}, Lcom/bapis/bilibili/playershared/ArcConf;->setDisabled(Z)V

    goto :goto_668

    .line 156
    :cond_68d
    sget-object v0, Lkofua/jnjb;->sYC:Lkofua/hvgb;

    .line 157
    invoke-virtual {v0}, Lkofua/nNob;->BN()Ljava/lang/Object;

    move-result-object v0

    .line 158
    check-cast v0, Ljava/util/Set;

    const-string v3, "other"

    invoke-interface {v0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/16 v8, 0xa

    if-eqz v0, :cond_728

    .line 159
    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getViewInfo()Lcom/bapis/bilibili/playershared/ViewInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/ViewInfo;->getToastsList()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lkofua/xMgb;->hTbb(Ljava/util/List;)Lkofua/Obnb;

    move-result-object v0

    .line 160
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 161
    invoke-virtual {v0}, Lkofua/Obnb;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6b4
    :goto_6b4
    move-object v10, v0

    check-cast v10, Lkofua/sEu;

    .line 162
    iget-object v11, v10, Lkofua/sEu;->eZX:Ljava/lang/Object;

    check-cast v11, Ljava/util/Iterator;

    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_6e0

    .line 163
    invoke-virtual {v10}, Lkofua/sEu;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Lkofua/cgU;

    .line 164
    iget-object v11, v11, Lkofua/cgU;->jAJ:Ljava/lang/Object;

    .line 165
    check-cast v11, Lcom/bapis/bilibili/playershared/ComprehensiveToast;

    .line 166
    invoke-virtual {v11}, Lcom/bapis/bilibili/playershared/ComprehensiveToast;->getType()Lcom/bapis/bilibili/playershared/ToastType;

    move-result-object v13

    sget-object v14, Lcom/bapis/bilibili/playershared/ToastType;->VIP_DEFINITION_REMIND:Lcom/bapis/bilibili/playershared/ToastType;

    if-eq v13, v14, :cond_6dc

    invoke-virtual {v11}, Lcom/bapis/bilibili/playershared/ComprehensiveToast;->getType()Lcom/bapis/bilibili/playershared/ToastType;

    move-result-object v11

    sget-object v13, Lcom/bapis/bilibili/playershared/ToastType;->VIP_CONTENT_REMIND:Lcom/bapis/bilibili/playershared/ToastType;

    if-ne v11, v13, :cond_6b4

    .line 167
    :cond_6dc
    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6b4

    .line 168
    :cond_6e0
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {v9, v8}, Lkofua/TOpb;->PxV(Ljava/lang/Iterable;I)I

    move-result v10

    invoke-direct {v0, v10}, Ljava/util/ArrayList;-><init>(I)V

    .line 169
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v10

    move v13, v6

    :goto_6ee
    if-ge v13, v10, :cond_702

    invoke-virtual {v9, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v13, v13, 0x1

    .line 170
    check-cast v11, Lkofua/cgU;

    .line 171
    iget v11, v11, Lkofua/cgU;->BN:I

    .line 172
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 173
    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6ee

    .line 174
    :cond_702
    new-instance v9, Lkofua/gLA;

    invoke-direct {v9, v5, v0}, Lkofua/gLA;-><init>(ILjava/lang/Object;)V

    .line 175
    invoke-virtual {v9}, Lkofua/gLA;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_70b
    move-object v9, v0

    check-cast v9, Lkofua/pmC;

    iget-object v9, v9, Lkofua/pmC;->jAJ:Ljava/util/ListIterator;

    .line 176
    invoke-interface {v9}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v10

    if-eqz v10, :cond_728

    .line 177
    invoke-interface {v9}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v9

    .line 178
    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    .line 179
    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getViewInfo()Lcom/bapis/bilibili/playershared/ViewInfo;

    move-result-object v10

    invoke-virtual {v10, v9}, Lcom/bapis/bilibili/playershared/ViewInfo;->removeToasts(I)V

    goto :goto_70b

    .line 180
    :cond_728
    invoke-static {}, Lkofua/HXsb;->vuD()I

    move-result v0

    if-eq v0, v5, :cond_72f

    goto :goto_733

    .line 181
    :cond_72f
    invoke-static {}, Lkofua/HXsb;->defaultQn()I

    move-result v0

    .line 182
    :goto_733
    invoke-static {}, Lkofua/HXsb;->BN()I

    move-result v9

    .line 183
    invoke-static {}, Lkofua/QjK;->Zed()I

    move-result v10

    const v11, 0x7493c0

    if-lt v10, v11, :cond_80c

    .line 184
    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->hasVideoCtrl()Z

    move-result v10

    if-eqz v10, :cond_80c

    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVideoCtrl()Lcom/bapis/bilibili/playershared/VideoCtrl;

    move-result-object v10

    invoke-virtual {v10}, Lcom/bapis/bilibili/playershared/VideoCtrl;->hasAutoQnCtl()Z

    move-result v10

    if-eqz v10, :cond_80c

    .line 185
    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVideoCtrl()Lcom/bapis/bilibili/playershared/VideoCtrl;

    move-result-object v10

    invoke-virtual {v10}, Lcom/bapis/bilibili/playershared/VideoCtrl;->getAutoQnCtl()Lcom/bapis/bilibili/playershared/AutoQnCtl;

    move-result-object v10

    .line 186
    invoke-static {}, Lkofua/HXsb;->vuD()I

    move-result v13

    .line 187
    sget-object v14, Lkofua/jnjb;->GMY:Lkofua/kCI;

    .line 188
    invoke-virtual {v14}, Lkofua/nNob;->BN()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    .line 189
    invoke-static {v14}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v14

    .line 190
    sget-object v15, Lkofua/jnjb;->vOX:Lkofua/kCI;

    .line 191
    invoke-virtual {v15}, Lkofua/nNob;->BN()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    .line 192
    invoke-static {v15}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v15

    move-object/from16 v20, v7

    if-eqz v14, :cond_77f

    int-to-long v6, v14

    .line 193
    invoke-virtual {v10, v6, v7}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->setLoginFull(J)V

    .line 194
    invoke-virtual {v10, v6, v7}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->setNologinFull(J)V

    .line 195
    :cond_77f
    invoke-static {}, Lkofua/QjK;->Zed()I

    move-result v6

    const v7, 0x753000

    if-lt v6, v7, :cond_791

    if-eqz v15, :cond_791

    int-to-long v14, v15

    .line 196
    invoke-virtual {v10, v14, v15}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->setMobileLoginFull(J)V

    .line 197
    invoke-virtual {v10, v14, v15}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->setMobileNologinFull(J)V

    :cond_791
    if-ne v13, v5, :cond_7c9

    .line 198
    invoke-static {}, Lkofua/QjK;->Zed()I

    move-result v6

    if-lt v6, v7, :cond_7ba

    .line 199
    invoke-static {}, Lkofua/QjK;->CVm()Z

    move-result v6

    if-eqz v6, :cond_7a4

    .line 200
    invoke-virtual {v10}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->getLoginFull()J

    move-result-wide v13

    goto :goto_7a8

    :cond_7a4
    invoke-virtual {v10}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->getMobileLoginFull()J

    move-result-wide v13

    :goto_7a8
    invoke-virtual {v10, v13, v14}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->setLoginHalf(J)V

    if-eqz v6, :cond_7b2

    .line 201
    invoke-virtual {v10}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->getNologinFull()J

    move-result-wide v6

    goto :goto_7b6

    :cond_7b2
    invoke-virtual {v10}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->getMobileNologinFull()J

    move-result-wide v6

    :goto_7b6
    invoke-virtual {v10, v6, v7}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->setNologinHalf(J)V

    goto :goto_7d2

    .line 202
    :cond_7ba
    invoke-virtual {v10}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->getLoginFull()J

    move-result-wide v6

    invoke-virtual {v10, v6, v7}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->setLoginHalf(J)V

    .line 203
    invoke-virtual {v10}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->getNologinFull()J

    move-result-wide v6

    invoke-virtual {v10, v6, v7}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->setNologinHalf(J)V

    goto :goto_7d2

    :cond_7c9
    if-eqz v13, :cond_7d2

    int-to-long v6, v13

    .line 204
    invoke-virtual {v10, v6, v7}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->setLoginHalf(J)V

    .line 205
    invoke-virtual {v10, v6, v7}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->setNologinHalf(J)V

    .line 206
    :cond_7d2
    :goto_7d2
    :try_start_7d2
    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVideoCtrl()Lcom/bapis/bilibili/playershared/VideoCtrl;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bapis/bilibili/playershared/VideoCtrl;->getAutoQnCtl()Lcom/bapis/bilibili/playershared/AutoQnCtl;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bapis/bilibili/playershared/AutoQnCtl;->getMutableSceneQnRangeMap()Ljava/util/Map;

    move-result-object v6

    const-wide/16 v13, 0x10

    if-eqz v0, :cond_7f6

    .line 207
    const-string v7, "low_ratio"

    new-instance v10, Lcom/bapis/bilibili/playershared/AutoQnRange;

    invoke-direct {v10}, Lcom/bapis/bilibili/playershared/AutoQnRange;-><init>()V

    .line 208
    invoke-virtual {v10, v13, v14}, Lcom/bapis/bilibili/playershared/AutoQnRange;->setMin(J)V
    :try_end_7ec
    .catchall {:try_start_7d2 .. :try_end_7ec} :catchall_80e

    move/from16 p0, v12

    int-to-long v11, v0

    .line 209
    :try_start_7ef
    invoke-virtual {v10, v11, v12}, Lcom/bapis/bilibili/playershared/AutoQnRange;->setMax(J)V

    .line 210
    invoke-interface {v6, v7, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7f8

    :cond_7f6
    move/from16 p0, v12

    :goto_7f8
    if-eqz v9, :cond_810

    .line 211
    const-string v0, "high_ratio"

    new-instance v7, Lcom/bapis/bilibili/playershared/AutoQnRange;

    invoke-direct {v7}, Lcom/bapis/bilibili/playershared/AutoQnRange;-><init>()V

    .line 212
    invoke-virtual {v7, v13, v14}, Lcom/bapis/bilibili/playershared/AutoQnRange;->setMin(J)V

    int-to-long v9, v9

    .line 213
    invoke-virtual {v7, v9, v10}, Lcom/bapis/bilibili/playershared/AutoQnRange;->setMax(J)V

    .line 214
    invoke-interface {v6, v0, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_80b
    .catchall {:try_start_7ef .. :try_end_80b} :catchall_810

    goto :goto_810

    :cond_80c
    move-object/from16 v20, v7

    :catchall_80e
    move/from16 p0, v12

    .line 215
    :catchall_810
    :cond_810
    :goto_810
    invoke-static {}, Lkofua/QjK;->Zed()I

    move-result v0

    const v6, 0x7493c0

    if-lt v0, v6, :cond_843

    .line 216
    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->hasVideoCtrl()Z

    move-result v0

    if-eqz v0, :cond_843

    .line 217
    :try_start_81f
    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVideoCtrl()Lcom/bapis/bilibili/playershared/VideoCtrl;

    move-result-object v0

    new-instance v6, Lcom/bapis/bilibili/playershared/QnExp;

    invoke-direct {v6}, Lcom/bapis/bilibili/playershared/QnExp;-><init>()V
    :try_end_828
    .catchall {:try_start_81f .. :try_end_828} :catchall_843

    const/4 v7, 0x0

    .line 218
    :try_start_829
    invoke-virtual {v6, v7}, Lcom/bapis/bilibili/playershared/QnExp;->setQnExp1(Z)V
    :try_end_82c
    .catchall {:try_start_829 .. :try_end_82c} :catchall_844

    .line 219
    :try_start_82c
    invoke-virtual {v6, v5}, Lcom/bapis/bilibili/playershared/QnExp;->setQnExp2(Z)V
    :try_end_82f
    .catchall {:try_start_82c .. :try_end_82f} :catchall_82f

    .line 220
    :catchall_82f
    :try_start_82f
    new-instance v9, Lcom/bapis/bilibili/playershared/QnExpThree;

    invoke-direct {v9}, Lcom/bapis/bilibili/playershared/QnExpThree;-><init>()V

    .line 221
    invoke-virtual {v9, v7}, Lcom/bapis/bilibili/playershared/QnExpThree;->setQnExp3(Z)V

    const/high16 v10, 0x3f000000    # 0.5f

    .line 222
    invoke-virtual {v9, v10}, Lcom/bapis/bilibili/playershared/QnExpThree;->setLowScreenThreshold(F)V

    .line 223
    invoke-virtual {v6, v9}, Lcom/bapis/bilibili/playershared/QnExp;->setQnExp3(Lcom/bapis/bilibili/playershared/QnExpThree;)V
    :try_end_83f
    .catchall {:try_start_82f .. :try_end_83f} :catchall_83f

    .line 224
    :catchall_83f
    :try_start_83f
    invoke-virtual {v0, v6}, Lcom/bapis/bilibili/playershared/VideoCtrl;->setQnExp(Lcom/bapis/bilibili/playershared/QnExp;)V
    :try_end_842
    .catchall {:try_start_83f .. :try_end_842} :catchall_844

    goto :goto_844

    :catchall_843
    :cond_843
    const/4 v7, 0x0

    .line 225
    :catchall_844
    :goto_844
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->getVod()Lcom/bapis/bilibili/playershared/VideoVod;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VideoVod;->getDownload()I

    move-result v0

    if-nez v0, :cond_8fd

    invoke-static {}, Lkofua/HXsb;->vuD()I

    move-result v0

    if-nez v0, :cond_85a

    invoke-static {}, Lkofua/HXsb;->BN()I

    move-result v0

    if-eqz v0, :cond_8fd

    .line 226
    :cond_85a
    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->hasVodInfo()Z

    move-result v0

    if-eqz v0, :cond_8fd

    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVodInfo()Lcom/bapis/bilibili/playershared/VodInfo;

    move-result-object v0

    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->getVod()Lcom/bapis/bilibili/playershared/VideoVod;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bapis/bilibili/playershared/VideoVod;->getQn()J

    move-result-wide v9

    cmp-long v6, v9, v18

    if-lez v6, :cond_8fd

    .line 227
    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->getQuality()I

    move-result v6

    int-to-long v11, v6

    cmp-long v6, v11, v9

    if-eqz v6, :cond_8fd

    .line 228
    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->getStreamListList()Ljava/util/List;

    move-result-object v6

    .line 229
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 230
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_886
    :goto_886
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_8aa

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    move-object v13, v12

    check-cast v13, Lcom/bapis/bilibili/playershared/Stream;

    .line 231
    invoke-static {v13}, Lkofua/VLC;->uckb(Lcom/bapis/bilibili/playershared/Stream;)Z

    move-result v14

    if-eqz v14, :cond_886

    invoke-virtual {v13}, Lcom/bapis/bilibili/playershared/Stream;->getStreamInfo()Lcom/bapis/bilibili/playershared/StreamInfo;

    move-result-object v13

    invoke-virtual {v13}, Lcom/bapis/bilibili/playershared/StreamInfo;->getQuality()I

    move-result v13

    int-to-long v13, v13

    cmp-long v13, v13, v9

    if-gtz v13, :cond_886

    .line 232
    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_886

    .line 233
    :cond_8aa
    invoke-virtual {v11}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    .line 234
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-nez v11, :cond_8b5

    goto :goto_8ee

    .line 235
    :cond_8b5
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    .line 236
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-nez v11, :cond_8c0

    goto :goto_8ee

    .line 237
    :cond_8c0
    move-object/from16 v11, v17

    check-cast v11, Lcom/bapis/bilibili/playershared/Stream;

    .line 238
    invoke-virtual {v11}, Lcom/bapis/bilibili/playershared/Stream;->getStreamInfo()Lcom/bapis/bilibili/playershared/StreamInfo;

    move-result-object v11

    invoke-virtual {v11}, Lcom/bapis/bilibili/playershared/StreamInfo;->getQuality()I

    move-result v11

    int-to-long v11, v11

    sub-long v11, v9, v11

    .line 239
    :cond_8cf
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .line 240
    move-object v14, v13

    check-cast v14, Lcom/bapis/bilibili/playershared/Stream;

    .line 241
    invoke-virtual {v14}, Lcom/bapis/bilibili/playershared/Stream;->getStreamInfo()Lcom/bapis/bilibili/playershared/StreamInfo;

    move-result-object v14

    invoke-virtual {v14}, Lcom/bapis/bilibili/playershared/StreamInfo;->getQuality()I

    move-result v14

    int-to-long v14, v14

    sub-long v14, v9, v14

    cmp-long v16, v11, v14

    if-lez v16, :cond_8e8

    move-object/from16 v17, v13

    move-wide v11, v14

    .line 242
    :cond_8e8
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-nez v13, :cond_8cf

    .line 243
    :goto_8ee
    check-cast v17, Lcom/bapis/bilibili/playershared/Stream;

    if-eqz v17, :cond_8fd

    .line 244
    invoke-virtual/range {v17 .. v17}, Lcom/bapis/bilibili/playershared/Stream;->getStreamInfo()Lcom/bapis/bilibili/playershared/StreamInfo;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bapis/bilibili/playershared/StreamInfo;->getQuality()I

    move-result v6

    invoke-virtual {v0, v6}, Lcom/bapis/bilibili/playershared/VodInfo;->setQuality(I)V

    :cond_8fd
    if-eqz p0, :cond_9c3

    .line 245
    sget-object v0, Lkofua/jnjb;->UfJ:Lkofua/dnab;

    .line 246
    invoke-virtual {v0}, Lkofua/nNob;->BN()Ljava/lang/Object;

    move-result-object v0

    .line 247
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_9c3

    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->hasVodInfo()Z

    move-result v0

    if-eqz v0, :cond_9c3

    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getVodInfo()Lcom/bapis/bilibili/playershared/VodInfo;

    move-result-object v0

    .line 248
    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->getStreamListList()Ljava/util/List;

    move-result-object v6

    .line 249
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    sget-object v9, Lkofua/NS;->BN:Lkofua/NS;

    move v12, v7

    :goto_922
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_974

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/bapis/bilibili/playershared/Stream;

    .line 250
    invoke-virtual {v7}, Lcom/bapis/bilibili/playershared/Stream;->getStreamInfo()Lcom/bapis/bilibili/playershared/StreamInfo;

    move-result-object v10

    invoke-virtual {v10}, Lcom/bapis/bilibili/playershared/StreamInfo;->getQuality()I

    move-result v10

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->getQuality()I

    move-result v11

    if-ne v10, v11, :cond_970

    if-eqz v12, :cond_93f

    goto :goto_970

    .line 251
    :cond_93f
    invoke-static {v7}, Lkofua/VLC;->eZX(Lcom/bapis/bilibili/playershared/Stream;)Ljava/util/List;

    move-result-object v7

    .line 252
    new-instance v9, Ljava/util/ArrayList;

    invoke-static {v7, v8}, Lkofua/TOpb;->PxV(Ljava/lang/Iterable;I)I

    move-result v10

    invoke-direct {v9, v10}, Ljava/util/ArrayList;-><init>(I)V

    .line 253
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_950
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_969

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 254
    check-cast v10, Lcom/bapis/bilibili/playershared/DashVideo;

    .line 255
    invoke-virtual {v10}, Lcom/bapis/bilibili/playershared/DashVideo;->getAudioId()I

    move-result v10

    int-to-long v10, v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    .line 256
    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_950

    .line 257
    :cond_969
    invoke-static {v9}, Lkofua/xMgb;->FPob(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v7

    move v12, v5

    move-object v9, v7

    goto :goto_922

    .line 258
    :cond_970
    :goto_970
    invoke-virtual {v7}, Lcom/bapis/bilibili/playershared/Stream;->clearContent()V

    goto :goto_922

    .line 259
    :cond_974
    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->getDashAudioList()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_9c3

    .line 260
    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->getDashAudioList()Ljava/util/List;

    move-result-object v5

    .line 261
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 262
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_98b
    :goto_98b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_9ab

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lcom/bapis/bilibili/playershared/DashItem;

    .line 263
    invoke-virtual {v8}, Lcom/bapis/bilibili/playershared/DashItem;->getId()I

    move-result v8

    int-to-long v10, v8

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v9, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_98b

    .line 264
    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_98b

    .line 265
    :cond_9ab
    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_9bd

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->getDashAudioList()Ljava/util/List;

    move-result-object v5

    invoke-static {v5}, Lkofua/xMgb;->Cuc(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v5

    .line 266
    invoke-static {v5}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    .line 267
    :cond_9bd
    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VodInfo;->clearDashAudio()V

    .line 268
    invoke-virtual {v0, v6}, Lcom/bapis/bilibili/playershared/VodInfo;->addAllDashAudio(Ljava/lang/Iterable;)V

    .line 269
    :cond_9c3
    invoke-static {v2}, Lkofua/YAob;->NNp(Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;)Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;

    move-result-object v0

    if-eqz v0, :cond_af1

    .line 270
    sget-object v5, Lkofua/jnjb;->taS:Lkofua/dnab;

    .line 271
    invoke-virtual {v5}, Lkofua/nNob;->BN()Ljava/lang/Object;

    move-result-object v6

    .line 272
    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-nez v6, :cond_9e5

    sget-object v6, Lkofua/jnjb;->sYC:Lkofua/hvgb;

    .line 273
    invoke-virtual {v6}, Lkofua/nNob;->BN()Ljava/lang/Object;

    move-result-object v6

    .line 274
    check-cast v6, Ljava/util/Set;

    invoke-interface {v6, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_af1

    .line 275
    :cond_9e5
    invoke-virtual {v5}, Lkofua/nNob;->BN()Ljava/lang/Object;

    move-result-object v5

    .line 276
    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_a93

    .line 277
    invoke-virtual {v0}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;->getPlayExtConf()Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayAbilityExtConf;

    move-result-object v5

    invoke-virtual {v5}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayAbilityExtConf;->clearFreyaConfig()V

    .line 278
    invoke-virtual {v0}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;->getViewInfo()Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;

    move-result-object v5

    .line 279
    invoke-virtual {v5}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->clearAnimation()V

    .line 280
    invoke-virtual {v5}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->clearCouponInfo()V

    .line 281
    invoke-virtual {v5}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->getEndPage()Lcom/bapis/bilibili/pgc/gateway/player/v2/EndPage;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bapis/bilibili/pgc/gateway/player/v2/EndPage;->getDialog()Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bapis/bilibili/pgc/gateway/player/v2/Dialog;->getType()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v4}, Lkofua/dfA;->kycb(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_a17

    .line 282
    invoke-virtual {v5}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->clearEndPage()V

    .line 283
    :cond_a17
    invoke-virtual {v5}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->clearHighDefinitionTrialInfo()V

    .line 284
    invoke-virtual {v5}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->clearPayTip()V

    .line 285
    invoke-virtual {v5}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->getPopWin()Lcom/bapis/bilibili/pgc/gateway/player/v2/PopWin;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PopWin;->getButtonList()Ljava/util/List;

    move-result-object v6

    .line 286
    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_a2c

    goto :goto_a47

    .line 287
    :cond_a2c
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_a30
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_a47

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/bapis/bilibili/pgc/gateway/player/v2/ButtonInfo;

    .line 288
    invoke-virtual {v7}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ButtonInfo;->getActionType()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v4}, Lkofua/dfA;->kycb(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_a30

    goto :goto_a4a

    .line 289
    :cond_a47
    :goto_a47
    invoke-virtual {v5}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->clearPopWin()V

    .line 290
    :goto_a4a
    invoke-virtual {v5}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->getToast()Lcom/bapis/bilibili/pgc/gateway/player/v2/Toast;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bapis/bilibili/pgc/gateway/player/v2/Toast;->getButton()Lcom/bapis/bilibili/pgc/gateway/player/v2/ButtonInfo;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ButtonInfo;->getActionType()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v4}, Lkofua/dfA;->kycb(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_a5f

    .line 291
    invoke-virtual {v5}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->clearToast()V

    .line 292
    :cond_a5f
    invoke-virtual {v5}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->getTryWatchPromptBar()Lcom/bapis/bilibili/pgc/gateway/player/v2/PromptBar;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PromptBar;->getButtonList()Ljava/util/List;

    move-result-object v6

    .line 293
    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_a6e

    goto :goto_a89

    .line 294
    :cond_a6e
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_a72
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_a89

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/bapis/bilibili/pgc/gateway/player/v2/ButtonInfo;

    .line 295
    invoke-virtual {v7}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ButtonInfo;->getActionType()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v4}, Lkofua/dfA;->kycb(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_a72

    goto :goto_a8c

    .line 296
    :cond_a89
    :goto_a89
    invoke-virtual {v5}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->clearTryWatchPromptBar()V

    .line 297
    :goto_a8c
    invoke-virtual {v5}, Lcom/bapis/bilibili/pgc/gateway/player/v2/ViewInfo;->getMutableExtToastMap()Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Map;->clear()V

    .line 298
    :cond_a93
    sget-object v4, Lkofua/jnjb;->sYC:Lkofua/hvgb;

    .line 299
    invoke-virtual {v4}, Lkofua/nNob;->BN()Ljava/lang/Object;

    move-result-object v4

    .line 300
    check-cast v4, Ljava/util/Set;

    invoke-interface {v4, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_aa8

    .line 301
    invoke-virtual {v0}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewReply;->getBusiness()Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewBusinessInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bapis/bilibili/pgc/gateway/player/v2/PlayViewBusinessInfo;->clearRecordInfo()V

    :cond_aa8
    move-object/from16 v7, v20

    .line 302
    invoke-static {v7, v0}, Lkofua/QjK;->strb(Ljava/lang/String;Lcom/google/protobuf/GeneratedMessageLite;)Lcom/google/protobuf/Any;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->setSupplement(Lcom/google/protobuf/Any;)V

    .line 303
    sget-object v0, Lkofua/jnjb;->taS:Lkofua/dnab;

    .line 304
    invoke-virtual {v0}, Lkofua/nNob;->BN()Ljava/lang/Object;

    move-result-object v0

    .line 305
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_af1

    .line 306
    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getViewInfo()Lcom/bapis/bilibili/playershared/ViewInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/ViewInfo;->getPromptBar()Lcom/bapis/bilibili/playershared/PromptBar;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/PromptBar;->getButtonList()Ljava/util/List;

    move-result-object v0

    .line 307
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_ad2

    goto :goto_af1

    .line 308
    :cond_ad2
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_ad6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_af1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bapis/bilibili/playershared/ButtonInfo;

    .line 309
    invoke-virtual {v3}, Lcom/bapis/bilibili/playershared/ButtonInfo;->getActionType()Lcom/bapis/bilibili/playershared/ButtonAction;

    move-result-object v3

    sget-object v4, Lcom/bapis/bilibili/playershared/ButtonAction;->VIP:Lcom/bapis/bilibili/playershared/ButtonAction;

    if-ne v3, v4, :cond_ad6

    .line 310
    invoke-virtual {v2}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getViewInfo()Lcom/bapis/bilibili/playershared/ViewInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/ViewInfo;->clearPromptBar()V

    :cond_af1
    :goto_af1
    move-object/from16 v17, v2

    :goto_af3
    if-eqz v17, :cond_b0f

    .line 311
    invoke-virtual {v1}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReq;->getVod()Lcom/bapis/bilibili/playershared/VideoVod;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/VideoVod;->getDownload()I

    move-result v0

    if-nez v0, :cond_b0f

    move-object/from16 v2, v17

    invoke-static {v2, v0}, Lapp/revanced/bilibili/ext/MultiThreadStreamHook;->onPlayViewUnite(Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;I)V

    .line 312
    invoke-virtual/range {v17 .. v17}, Lcom/bapis/bilibili/app/playerunite/v1/PlayViewUniteReply;->getPlayArc()Lcom/bapis/bilibili/playershared/PlayArc;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bapis/bilibili/playershared/PlayArc;->getCid()J

    move-result-wide v0

    .line 313
    new-instance v2, Lkofua/Bvq;

    invoke-direct {v2, v0, v1}, Lkofua/Bvq;-><init>(J)V

    invoke-static {v2}, Lkofua/dHH;->vuD(Lkofua/VAx;)V

    :cond_b0f
    return-object v17

    .line 314
    :cond_b10
    throw p4
.end method
