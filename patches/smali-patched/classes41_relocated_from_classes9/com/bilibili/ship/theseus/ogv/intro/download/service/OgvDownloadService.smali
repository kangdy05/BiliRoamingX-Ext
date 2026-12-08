.class public final Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;
.super Ljava/lang/Object;


# annotations
.annotation build Landroidx/compose/runtime/internal/StabilityInferred;
    parameters = 0x0
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$a;
    }
.end annotation


# instance fields
.field public final a:Lcom/bilibili/lib/accountinfo/BiliAccountInfo;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public final b:Lkotlinx/coroutines/CoroutineScope;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public final c:Lcom/bilibili/ship/theseus/ogv/season/OgvSeason;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public final d:Lcom/bilibili/ship/theseus/united/page/report/PageReportService;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public final e:Lcom/bilibili/ship/theseus/ogv/ep/c;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public final f:Lcom/bilibili/lib/accounts/BiliAccounts;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public final g:Lcom/bilibili/ship/theseus/ogv/ep/OgvCurrentEpisodeRepository;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public final h:Lcom/bilibili/ship/theseus/united/page/intro/module/kingposition/KingPositionService;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public final i:Lcom/bilibili/ship/theseus/united/page/playingarea/e;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public final j:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadFloatLayerService;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public final k:Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadVipNoticeDialogService;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/bilibili/lib/accountinfo/BiliAccountInfo;Lkotlinx/coroutines/CoroutineScope;Lcom/bilibili/ship/theseus/ogv/season/OgvSeason;Lcom/bilibili/ship/theseus/united/page/report/PageReportService;Lcom/bilibili/ship/theseus/ogv/ep/c;Lcom/bilibili/lib/accounts/BiliAccounts;Lcom/bilibili/ship/theseus/ogv/ep/OgvCurrentEpisodeRepository;Lcom/bilibili/ship/theseus/united/page/intro/module/kingposition/KingPositionService;Lcom/bilibili/ship/theseus/united/page/playingarea/e;Lhi90;Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadVipNoticeDialogService;Lcom/bilibili/ship/theseus/ogv/intro/download/service/a;)V
    .registers 19
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->a:Lcom/bilibili/lib/accountinfo/BiliAccountInfo;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->b:Lkotlinx/coroutines/CoroutineScope;

    .line 7
    .line 8
    iput-object p3, p0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->c:Lcom/bilibili/ship/theseus/ogv/season/OgvSeason;

    .line 9
    .line 10
    iput-object p4, p0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->d:Lcom/bilibili/ship/theseus/united/page/report/PageReportService;

    .line 11
    .line 12
    iput-object p5, p0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->e:Lcom/bilibili/ship/theseus/ogv/ep/c;

    .line 13
    .line 14
    iput-object p6, p0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->f:Lcom/bilibili/lib/accounts/BiliAccounts;

    .line 15
    .line 16
    iput-object p7, p0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->g:Lcom/bilibili/ship/theseus/ogv/ep/OgvCurrentEpisodeRepository;

    .line 17
    .line 18
    iput-object p8, p0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->h:Lcom/bilibili/ship/theseus/united/page/intro/module/kingposition/KingPositionService;

    .line 19
    .line 20
    iput-object p9, p0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->i:Lcom/bilibili/ship/theseus/united/page/playingarea/e;

    .line 21
    .line 22
    move-object/from16 p1, p10

    .line 23
    .line 24
    iput-object p1, p0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->j:Ljavax/inject/Provider;

    .line 25
    .line 26
    move-object/from16 p1, p11

    .line 27
    .line 28
    iput-object p1, p0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->k:Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadVipNoticeDialogService;

    .line 29
    .line 30
    iget-wide p6, p3, Lcom/bilibili/ship/theseus/ogv/season/OgvSeason;->a:J

    .line 31
    .line 32
    move-object/from16 p1, p12

    .line 33
    .line 34
    iget-object p1, p1, Lcom/bilibili/ship/theseus/ogv/intro/download/service/a;->b:Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvKOfflineClient;

    .line 35
    .line 36
    invoke-static {p6, p7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object p4

    .line 40
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 41
    .line 42
    .line 43
    invoke-static {p4}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    .line 44
    .line 45
    .line 46
    move-result-object p4

    .line 47
    if-eqz p4, :cond_35

    .line 48
    .line 49
    iget-object p1, p1, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvKOfflineClient;->c:Lkotlinx/coroutines/flow/MutableStateFlow;

    .line 50
    .line 51
    invoke-interface {p1, p4}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 52
    .line 53
    .line 54
    :cond_35
    new-instance p1, Lyh5;

    .line 55
    .line 56
    const/4 p4, 0x5

    .line 57
    invoke-direct {p1, p0, p4}, Lyh5;-><init>(Ljava/lang/Object;I)V

    .line 58
    .line 59
    .line 60
    iput-object p1, p8, Lcom/bilibili/ship/theseus/united/page/intro/module/kingposition/KingPositionService;->M:Lyh5;

    .line 61
    .line 62
    invoke-virtual {p0}, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->a()Z

    .line 63
    .line 64
    .line 65
    move-result p1

    .line 66
    iget-object p4, p8, Lcom/bilibili/ship/theseus/united/page/intro/module/kingposition/KingPositionService;->N:Lkotlinx/coroutines/flow/MutableStateFlow;

    .line 67
    .line 68
    new-instance p6, Lkotlin/Triple;

    .line 69
    .line 70
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 71
    .line 72
    .line 73
    move-result-object p7

    .line 74
    invoke-virtual {p5}, Lcom/bilibili/ship/theseus/ogv/ep/c;->e()Z

    .line 75
    .line 76
    .line 77
    move-result p5

    .line 78
    const/4 p8, 0x1

    .line 79
    xor-int/2addr p5, p8

    .line 80
    invoke-static {p5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 81
    .line 82
    .line 83
    move-result-object p5

    .line 84
    if-eqz p1, :cond_5e

    .line 85
    .line 86
    iget-object p1, p3, Lcom/bilibili/ship/theseus/ogv/season/OgvSeason;->g:Lcom/bilibili/ship/theseus/ogv/season/OgvSeasonRights;

    .line 87
    .line 88
    invoke-virtual {p1}, Lcom/bilibili/ship/theseus/ogv/season/OgvSeasonRights;->f()Z

    .line 89
    .line 90
    .line 91
    move-result p1

    .line 92
    if-eqz p1, :cond_5e

    .line 93
    .line 94
    goto :goto_5f

    .line 95
    :cond_5e
    const/4 p8, 0x0

    .line 96
    :goto_5f
    invoke-static {p8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 97
    .line 98
    .line 99
    move-result-object p1

    .line 100
    invoke-direct {p6, p7, p5, p1}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 101
    .line 102
    .line 103
    invoke-interface {p4, p6}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 104
    .line 105
    .line 106
    new-instance v3, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$2;

    .line 107
    .line 108
    const/4 p1, 0x0

    .line 109
    invoke-direct {v3, p0, p1}, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$2;-><init>(Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;Lkotlin/coroutines/Continuation;)V

    .line 110
    .line 111
    .line 112
    const/4 v4, 0x3

    .line 113
    const/4 v5, 0x0

    .line 114
    const/4 v1, 0x0

    .line 115
    const/4 v2, 0x0

    .line 116
    move-object v0, p2

    .line 117
    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 118
    .line 119
    .line 120
    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->c:Lcom/bilibili/ship/theseus/ogv/season/OgvSeason;

    .line 2
    .line 3
    iget-object v1, v0, Lcom/bilibili/ship/theseus/ogv/season/OgvSeason;->g:Lcom/bilibili/ship/theseus/ogv/season/OgvSeasonRights;

    .line 4
    .line 5
    invoke-virtual {v1}, Lcom/bilibili/ship/theseus/ogv/season/OgvSeasonRights;->b()Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    const/4 v2, 0x0

    .line 10
    if-nez v1, :cond_c

    .line 11
    .line 12
    return v2

    .line 13
    :cond_c
    iget-object v1, v0, Lcom/bilibili/ship/theseus/ogv/season/OgvSeason;->h:Lcom/bilibili/ship/theseus/ogv/season/OgvSeason$UserStatus;

    .line 14
    .line 15
    iget-object v0, v0, Lcom/bilibili/ship/theseus/ogv/season/OgvSeason;->d:Lcom/bilibili/ship/theseus/ogv/season/PayStatus;

    .line 16
    .line 17
    sget-object v3, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$a;->a:[I

    .line 18
    .line 19
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    aget v0, v3, v0

    .line 24
    .line 25
    const/4 v3, 0x1

    .line 26
    packed-switch v0, :pswitch_data_32

    .line 27
    .line 28
    .line 29
    return v3

    .line 30
    :pswitch_1d
    invoke-virtual {v1}, Lcom/bilibili/ship/theseus/ogv/season/OgvSeason$UserStatus;->a()Z

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    return v0

    .line 35
    :pswitch_22
    invoke-virtual {v1}, Lcom/bilibili/ship/theseus/ogv/season/OgvSeason$UserStatus;->c()Z

    .line 36
    .line 37
    .line 38
    move-result v0

    .line 39
    if-nez v0, :cond_30

    .line 40
    .line 41
    invoke-virtual {v1}, Lcom/bilibili/ship/theseus/ogv/season/OgvSeason$UserStatus;->a()Z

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
    return v2

    .line 49
    :cond_30
    :goto_30
    :pswitch_30
    return v3

    .line 50
    nop

    .line 51
    :pswitch_data_32
    .packed-switch 0x1
        :pswitch_30
        :pswitch_30
        :pswitch_30
        :pswitch_30
        :pswitch_22
        :pswitch_1d
        :pswitch_1d
    .end packed-switch
.end method

.method public final b(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .registers 7

    .line 1
    instance-of v0, p1, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$showDownloadFloatLayer$1;

    .line 2
    .line 3
    if-eqz v0, :cond_13

    .line 4
    .line 5
    move-object v0, p1

    .line 6
    check-cast v0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$showDownloadFloatLayer$1;

    .line 7
    .line 8
    iget v1, v0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$showDownloadFloatLayer$1;->label:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_13

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$showDownloadFloatLayer$1;->label:I

    .line 18
    .line 19
    goto :goto_18

    .line 20
    :cond_13
    new-instance v0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$showDownloadFloatLayer$1;

    .line 21
    .line 22
    invoke-direct {v0, p0, p1}, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$showDownloadFloatLayer$1;-><init>(Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_18
    iget-object p1, v0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$showDownloadFloatLayer$1;->result:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$showDownloadFloatLayer$1;->label:I

    .line 32
    .line 33
    const/4 v3, 0x1

    .line 34
    if-eqz v2, :cond_3a

    .line 35
    .line 36
    if-ne v2, v3, :cond_33

    .line 37
    .line 38
    iget-object v1, v0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$showDownloadFloatLayer$1;->L$1:Ljava/lang/Object;

    .line 39
    .line 40
    check-cast v1, Ljava/lang/String;

    .line 41
    .line 42
    iget-object v0, v0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$showDownloadFloatLayer$1;->L$0:Ljava/lang/Object;

    .line 43
    .line 44
    check-cast v0, Lcom/bilibili/ship/theseus/united/page/playingarea/e;

    .line 45
    .line 46
    :try_start_2d
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_30
    .catchall {:try_start_2d .. :try_end_30} :catchall_31

    .line 47
    .line 48
    .line 49
    goto :goto_5b

    .line 50
    :catchall_31
    move-exception p1

    .line 51
    goto :goto_66

    .line 52
    :cond_33
    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    .line 53
    .line 54
    invoke-static {p1}, Lar41;->b(Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    const/4 p1, 0x0

    .line 58
    return-object p1

    .line 59
    :cond_3a
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 60
    .line 61
    .line 62
    iget-object p1, p0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->i:Lcom/bilibili/ship/theseus/united/page/playingarea/e;

    .line 63
    .line 64
    const-string v2, "DownloadFloatLayer"

    .line 65
    .line 66
    invoke-interface {p1, v2}, Lcom/bilibili/ship/theseus/united/page/playingarea/e;->a(Ljava/lang/Object;)V

    .line 67
    .line 68
    .line 69
    :try_start_44
    iget-object v4, p0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->j:Ljavax/inject/Provider;

    .line 70
    .line 71
    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    move-result-object v4

    .line 75
    check-cast v4, Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadFloatLayerService;

    .line 76
    .line 77
    iput-object p1, v0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$showDownloadFloatLayer$1;->L$0:Ljava/lang/Object;

    .line 78
    .line 79
    iput-object v2, v0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$showDownloadFloatLayer$1;->L$1:Ljava/lang/Object;

    .line 80
    .line 81
    iput v3, v0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$showDownloadFloatLayer$1;->label:I

    .line 82
    .line 83
    invoke-virtual {v4, v0}, Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadFloatLayerService;->p(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    move-result-object v0
    :try_end_56
    .catchall {:try_start_44 .. :try_end_56} :catchall_61

    .line 87
    if-ne v0, v1, :cond_59

    .line 88
    .line 89
    return-object v1

    .line 90
    :cond_59
    move-object v0, p1

    .line 91
    move-object v1, v2

    .line 92
    :goto_5b
    invoke-interface {v0, v1}, Lcom/bilibili/ship/theseus/united/page/playingarea/e;->l(Ljava/lang/Object;)V

    .line 93
    .line 94
    .line 95
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 96
    .line 97
    return-object p1

    .line 98
    :catchall_61
    move-exception v0

    .line 99
    move-object v1, v0

    .line 100
    move-object v0, p1

    .line 101
    move-object p1, v1

    .line 102
    move-object v1, v2

    .line 103
    :goto_66
    invoke-interface {v0, v1}, Lcom/bilibili/ship/theseus/united/page/playingarea/e;->l(Ljava/lang/Object;)V

    .line 104
    .line 105
    .line 106
    throw p1
.end method

.method public final c(Landroid/content/Context;)V
    .registers 3

    invoke-static {p0, p1}, Lapp/revanced/bilibili/ext/ExternalDownloaderHook;->onOgvDownloadClick(Ljava/lang/Object;Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_ext_orig

    return-void

    :cond_ext_orig
    invoke-virtual {p0, p1}, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->c_Origin(Landroid/content/Context;)V

    return-void
.end method

.method public final c_Origin(Landroid/content/Context;)V
    .registers 14

    .line 1
    invoke-virtual {p0}, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->a()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_10d

    .line 6
    .line 7
    iget-object v0, p0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->e:Lcom/bilibili/ship/theseus/ogv/ep/c;

    .line 8
    .line 9
    invoke-virtual {v0}, Lcom/bilibili/ship/theseus/ogv/ep/c;->e()Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-nez v0, :cond_10d

    .line 14
    .line 15
    iget-object v0, p0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->f:Lcom/bilibili/lib/accounts/BiliAccounts;

    .line 16
    .line 17
    invoke-virtual {v0}, Lcom/bilibili/lib/accounts/BiliAccounts;->isLogin()Z

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    iget-object v1, p0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->g:Lcom/bilibili/ship/theseus/ogv/ep/OgvCurrentEpisodeRepository;

    .line 22
    .line 23
    iget-object v2, p0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->c:Lcom/bilibili/ship/theseus/ogv/season/OgvSeason;

    .line 24
    .line 25
    if-nez v0, :cond_5b

    .line 26
    .line 27
    invoke-static {}, Lkotlin/collections/MapsKt;->createMapBuilder()Ljava/util/Map;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    iget-wide v2, v2, Lcom/bilibili/ship/theseus/ogv/season/OgvSeason;->a:J

    .line 32
    .line 33
    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    const-string v3, "sid"

    .line 38
    .line 39
    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    invoke-virtual {v1}, Lcom/bilibili/ship/theseus/ogv/ep/OgvCurrentEpisodeRepository;->a()Lcom/bilibili/ship/theseus/ogv/ep/OgvEpisode;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    if-eqz v1, :cond_3a

    .line 47
    .line 48
    iget-wide v1, v1, Lcom/bilibili/ship/theseus/ogv/ep/OgvEpisode;->a:J

    .line 49
    .line 50
    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object v1

    .line 54
    const-string v2, "oid"

    .line 55
    .line 56
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    :cond_3a
    invoke-static {v0}, Lkotlin/collections/MapsKt;->build(Ljava/util/Map;)Ljava/util/Map;

    .line 60
    .line 61
    .line 62
    move-result-object v0

    .line 63
    invoke-static {v0}, Lcom/bilibili/okretro/call/json/JsonUtilKt;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v0

    .line 67
    const-string v1, "activity://main/login/"

    .line 68
    .line 69
    const-string v2, "from_spmid"

    .line 70
    .line 71
    const-string v3, "pgc.pgc-video-detail.downloadbutton.0"

    .line 72
    .line 73
    invoke-static {v1, v2, v3}, Lpj4;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 74
    .line 75
    .line 76
    move-result-object v1

    .line 77
    if-eqz v0, :cond_53

    .line 78
    .line 79
    const-string v2, "extend"

    .line 80
    .line 81
    invoke-virtual {v1, v2, v0}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 82
    .line 83
    .line 84
    :cond_53
    invoke-virtual {v1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    .line 85
    .line 86
    .line 87
    move-result-object v0

    .line 88
    invoke-static {p1, v0}, Lzwb2;->e(Landroid/content/Context;Landroid/net/Uri;)V

    .line 89
    .line 90
    .line 91
    return-void

    .line 92
    :cond_5b
    iget-object p1, v2, Lcom/bilibili/ship/theseus/ogv/season/OgvSeason;->g:Lcom/bilibili/ship/theseus/ogv/season/OgvSeasonRights;

    .line 93
    .line 94
    invoke-virtual {p1}, Lcom/bilibili/ship/theseus/ogv/season/OgvSeasonRights;->f()Z

    .line 95
    .line 96
    .line 97
    move-result p1

    .line 98
    if-eqz p1, :cond_fe

    .line 99
    .line 100
    iget-object p1, p0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->a:Lcom/bilibili/lib/accountinfo/BiliAccountInfo;

    .line 101
    .line 102
    invoke-virtual {p1}, Lcom/bilibili/lib/accountinfo/BiliAccountInfo;->isEffectiveVip()Z

    .line 103
    .line 104
    .line 105
    move-result p1

    .line 106
    if-nez p1, :cond_fe

    .line 107
    .line 108
    sget-object p1, Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadHintType;->DOWNLOAD_VIP_CACHE:Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadHintType;

    .line 109
    .line 110
    invoke-virtual {v1}, Lcom/bilibili/ship/theseus/ogv/ep/OgvCurrentEpisodeRepository;->a()Lcom/bilibili/ship/theseus/ogv/ep/OgvEpisode;

    .line 111
    .line 112
    .line 113
    move-result-object v0

    .line 114
    if-eqz v0, :cond_76

    .line 115
    .line 116
    iget-wide v0, v0, Lcom/bilibili/ship/theseus/ogv/ep/OgvEpisode;->a:J

    .line 117
    .line 118
    goto :goto_78

    .line 119
    :cond_76
    const-wide/16 v0, 0x0

    .line 120
    .line 121
    :goto_78
    iget-object v3, v2, Lcom/bilibili/ship/theseus/ogv/season/OgvSeason;->b:Lcom/bilibili/ogv/pub/season/a;

    .line 122
    .line 123
    iget-wide v4, v2, Lcom/bilibili/ship/theseus/ogv/season/OgvSeason;->a:J

    .line 124
    .line 125
    new-instance v2, Ljava/lang/StringBuilder;

    .line 126
    .line 127
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 128
    .line 129
    .line 130
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 131
    .line 132
    .line 133
    const-string v3, "-"

    .line 134
    .line 135
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 136
    .line 137
    .line 138
    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 139
    .line 140
    .line 141
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 142
    .line 143
    .line 144
    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 145
    .line 146
    .line 147
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 148
    .line 149
    .line 150
    move-result-object v0

    .line 151
    iget-object v1, p0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->k:Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadVipNoticeDialogService;

    .line 152
    .line 153
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 154
    .line 155
    .line 156
    invoke-static {}, Lg301;->b()Li4s0;

    .line 157
    .line 158
    .line 159
    move-result-object v2

    .line 160
    if-eqz v2, :cond_ab

    .line 161
    .line 162
    invoke-static {}, Lg301;->a()Z

    .line 163
    .line 164
    .line 165
    move-result v2

    .line 166
    if-eqz v2, :cond_ab

    .line 167
    .line 168
    invoke-virtual {v1, p1, v0}, Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadVipNoticeDialogService;->d(Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadHintType;Ljava/lang/String;)V

    .line 169
    .line 170
    .line 171
    return-void

    .line 172
    :cond_ab
    new-instance v2, Lw62;

    .line 173
    .line 174
    const/4 v3, 0x2

    .line 175
    invoke-direct {v2, v1, v3}, Lw62;-><init>(Ljava/lang/Object;I)V

    .line 176
    .line 177
    .line 178
    new-instance v10, Lcom/bilibili/framework/exposure/core/ExposureEntry;

    .line 179
    .line 180
    sget-object v4, Ler60;->a:Lnab0;

    .line 181
    .line 182
    invoke-direct {v10, v4, v2}, Lcom/bilibili/framework/exposure/core/ExposureEntry;-><init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;)V

    .line 183
    .line 184
    .line 185
    new-instance v2, Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadVipNoticeDialogService$VipNoticeDialog;

    .line 186
    .line 187
    invoke-direct {v2, v1}, Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadVipNoticeDialogService$VipNoticeDialog;-><init>(Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadVipNoticeDialogService;)V

    .line 188
    .line 189
    .line 190
    invoke-virtual {v1, p1}, Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadVipNoticeDialogService;->c(Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadHintType;)Ljava/lang/String;

    .line 191
    .line 192
    .line 193
    move-result-object v5

    .line 194
    new-instance v4, Lgy90;

    .line 195
    .line 196
    iget-object v6, v1, Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadVipNoticeDialogService;->a:Landroid/content/Context;

    .line 197
    .line 198
    const v7, 0x7f1144c3

    .line 199
    .line 200
    .line 201
    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 202
    .line 203
    .line 204
    move-result-object v6

    .line 205
    new-instance v8, Lz62;

    .line 206
    .line 207
    invoke-direct {v8, v2, v3}, Lz62;-><init>(Ljava/lang/Object;I)V

    .line 208
    .line 209
    .line 210
    new-instance v9, Ltx90;

    .line 211
    .line 212
    invoke-direct {v9, v1, v2, p1, v0}, Ltx90;-><init>(Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadVipNoticeDialogService;Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadVipNoticeDialogService$VipNoticeDialog;Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadHintType;Ljava/lang/String;)V

    .line 213
    .line 214
    .line 215
    const-string v7, "https://i0.hdslb.com/bfs/activity-plat/static/20251211/3e589f9b66684a98619533747d9f4f0f/4hZ4T8itYG.png"

    .line 216
    .line 217
    invoke-direct/range {v4 .. v10}, Lgy90;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lcom/bilibili/framework/exposure/core/ExposureEntry;)V

    .line 218
    .line 219
    .line 220
    new-instance v5, Landroidx/compose/ui/platform/ComposeView;

    .line 221
    .line 222
    iget-object v6, v1, Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadVipNoticeDialogService;->a:Landroid/content/Context;

    .line 223
    .line 224
    const/4 v9, 0x6

    .line 225
    const/4 v10, 0x0

    .line 226
    const/4 v7, 0x0

    .line 227
    const/4 v8, 0x0

    .line 228
    invoke-direct/range {v5 .. v10}, Landroidx/compose/ui/platform/ComposeView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 229
    .line 230
    .line 231
    new-instance p1, Lvx90;

    .line 232
    .line 233
    const/4 v0, 0x0

    .line 234
    invoke-direct {p1, v0, v4, v1}, Lvx90;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 235
    .line 236
    .line 237
    const v0, -0x58f9a92f

    .line 238
    .line 239
    .line 240
    const/4 v1, 0x1

    .line 241
    invoke-static {v0, v1, p1}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    .line 242
    .line 243
    .line 244
    move-result-object p1

    .line 245
    invoke-virtual {v5, p1}, Landroidx/compose/ui/platform/ComposeView;->setContent(Lkotlin/jvm/functions/Function2;)V

    .line 246
    .line 247
    .line 248
    invoke-virtual {v2, v5}, Landroidx/activity/ComponentDialog;->setContentView(Landroid/view/View;)V

    .line 249
    .line 250
    .line 251
    invoke-virtual {v2}, Landroid/app/Dialog;->show()V

    .line 252
    .line 253
    .line 254
    return-void

    .line 255
    :cond_fe
    new-instance v9, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$showDownloadFragment$2;

    .line 256
    .line 257
    const/4 p1, 0x0

    .line 258
    invoke-direct {v9, p0, p1}, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$showDownloadFragment$2;-><init>(Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;Lkotlin/coroutines/Continuation;)V

    .line 259
    .line 260
    .line 261
    const/4 v10, 0x3

    .line 262
    const/4 v11, 0x0

    .line 263
    iget-object v6, p0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->b:Lkotlinx/coroutines/CoroutineScope;

    .line 264
    .line 265
    const/4 v7, 0x0

    .line 266
    const/4 v8, 0x0

    .line 267
    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 268
    .line 269
    .line 270
    :cond_10d
    return-void
.end method
