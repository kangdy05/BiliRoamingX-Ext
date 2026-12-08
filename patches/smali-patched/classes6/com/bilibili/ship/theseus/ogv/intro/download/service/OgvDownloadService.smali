.class public final Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;
.super Ljava/lang/Object;
.source "BL"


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

.field public final e:Lcom/bilibili/ship/theseus/ogv/ep/p;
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

.field public final i:Lcom/bilibili/ship/theseus/united/page/playingarea/l;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public final j:LP11/b;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public final k:Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadVipNoticeDialogService;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/bilibili/lib/accountinfo/BiliAccountInfo;Lkotlinx/coroutines/CoroutineScope;Lcom/bilibili/ship/theseus/ogv/season/OgvSeason;Lcom/bilibili/ship/theseus/united/page/report/PageReportService;Lcom/bilibili/ship/theseus/ogv/ep/p;Lcom/bilibili/lib/accounts/BiliAccounts;Lcom/bilibili/ship/theseus/ogv/ep/OgvCurrentEpisodeRepository;Lcom/bilibili/ship/theseus/united/page/intro/module/kingposition/KingPositionService;Lcom/bilibili/ship/theseus/united/page/playingarea/l;LP11/b;Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadVipNoticeDialogService;Lcom/bilibili/ship/theseus/ogv/intro/download/service/f;)V
    .registers 13
    .param p1    # Lcom/bilibili/lib/accountinfo/BiliAccountInfo;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2    # Lkotlinx/coroutines/CoroutineScope;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p3    # Lcom/bilibili/ship/theseus/ogv/season/OgvSeason;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p4    # Lcom/bilibili/ship/theseus/united/page/report/PageReportService;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p5    # Lcom/bilibili/ship/theseus/ogv/ep/p;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p6    # Lcom/bilibili/lib/accounts/BiliAccounts;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p7    # Lcom/bilibili/ship/theseus/ogv/ep/OgvCurrentEpisodeRepository;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p8    # Lcom/bilibili/ship/theseus/united/page/intro/module/kingposition/KingPositionService;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p9    # Lcom/bilibili/ship/theseus/united/page/playingarea/l;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p10    # LP11/b;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p11    # Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadVipNoticeDialogService;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p12    # Lcom/bilibili/ship/theseus/ogv/intro/download/service/f;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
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
    iput-object p5, p0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->e:Lcom/bilibili/ship/theseus/ogv/ep/p;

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
    iput-object p9, p0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->i:Lcom/bilibili/ship/theseus/united/page/playingarea/l;

    .line 21
    .line 22
    iput-object p10, p0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->j:LP11/b;

    .line 23
    .line 24
    iput-object p11, p0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->k:Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadVipNoticeDialogService;

    .line 25
    .line 26
    iget-wide p6, p3, Lcom/bilibili/ship/theseus/ogv/season/OgvSeason;->a:J

    .line 27
    .line 28
    iget-object p1, p12, Lcom/bilibili/ship/theseus/ogv/intro/download/service/f;->b:Lcom/bilibili/ship/theseus/ogv/intro/download/service/d;

    .line 29
    .line 30
    invoke-static {p6, p7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object p4

    .line 34
    invoke-interface {p1, p4}, Lcom/bilibili/ship/theseus/ogv/intro/download/service/d;->d(Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    new-instance p1, LNg1/y;

    .line 38
    .line 39
    const/4 p4, 0x4

    .line 40
    invoke-direct {p1, p0, p4}, LNg1/y;-><init>(Ljava/lang/Object;I)V

    .line 41
    .line 42
    .line 43
    iput-object p1, p8, Lcom/bilibili/ship/theseus/united/page/intro/module/kingposition/KingPositionService;->M:LNg1/y;

    .line 44
    .line 45
    invoke-virtual {p0}, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->b()Z

    .line 46
    .line 47
    .line 48
    move-result p1

    .line 49
    new-instance p4, Lkotlin/Triple;

    .line 50
    .line 51
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 52
    .line 53
    .line 54
    move-result-object p6

    .line 55
    invoke-virtual {p5}, Lcom/bilibili/ship/theseus/ogv/ep/p;->e()Z

    .line 56
    .line 57
    .line 58
    move-result p5

    .line 59
    const/4 p7, 0x1

    .line 60
    xor-int/2addr p5, p7

    .line 61
    invoke-static {p5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 62
    .line 63
    .line 64
    move-result-object p5

    .line 65
    if-eqz p1, :cond_4b

    .line 66
    .line 67
    iget-object p1, p3, Lcom/bilibili/ship/theseus/ogv/season/OgvSeason;->g:Lcom/bilibili/ship/theseus/ogv/season/OgvSeasonRights;

    .line 68
    .line 69
    invoke-virtual {p1}, Lcom/bilibili/ship/theseus/ogv/season/OgvSeasonRights;->f()Z

    .line 70
    .line 71
    .line 72
    move-result p1

    .line 73
    if-eqz p1, :cond_4b

    .line 74
    .line 75
    goto :goto_4c

    .line 76
    :cond_4b
    const/4 p7, 0x0

    .line 77
    :goto_4c
    invoke-static {p7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 78
    .line 79
    .line 80
    move-result-object p1

    .line 81
    invoke-direct {p4, p6, p5, p1}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 82
    .line 83
    .line 84
    iget-object p1, p8, Lcom/bilibili/ship/theseus/united/page/intro/module/kingposition/KingPositionService;->N:Lkotlinx/coroutines/flow/MutableStateFlow;

    .line 85
    .line 86
    invoke-interface {p1, p4}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 87
    .line 88
    .line 89
    new-instance p8, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$2;

    .line 90
    .line 91
    const/4 p1, 0x0

    .line 92
    invoke-direct {p8, p0, p1}, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$2;-><init>(Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;Lkotlin/coroutines/Continuation;)V

    .line 93
    .line 94
    .line 95
    const/4 p6, 0x0

    .line 96
    const/4 p7, 0x0

    .line 97
    const/4 p9, 0x3

    .line 98
    const/4 p10, 0x0

    .line 99
    move-object p5, p2

    .line 100
    invoke-static/range {p5 .. p10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 101
    .line 102
    .line 103
    return-void
.end method

.method public static final a(Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .registers 6

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    instance-of v0, p1, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$showDownloadFloatLayer$1;

    .line 5
    .line 6
    if-eqz v0, :cond_16

    .line 7
    .line 8
    move-object v0, p1

    .line 9
    check-cast v0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$showDownloadFloatLayer$1;

    .line 10
    .line 11
    iget v1, v0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$showDownloadFloatLayer$1;->label:I

    .line 12
    .line 13
    const/high16 v2, -0x80000000

    .line 14
    .line 15
    and-int v3, v1, v2

    .line 16
    .line 17
    if-eqz v3, :cond_16

    .line 18
    .line 19
    sub-int/2addr v1, v2

    .line 20
    iput v1, v0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$showDownloadFloatLayer$1;->label:I

    .line 21
    .line 22
    goto :goto_1b

    .line 23
    :cond_16
    new-instance v0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$showDownloadFloatLayer$1;

    .line 24
    .line 25
    invoke-direct {v0, p0, p1}, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$showDownloadFloatLayer$1;-><init>(Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;Lkotlin/coroutines/Continuation;)V

    .line 26
    .line 27
    .line 28
    :goto_1b
    iget-object p1, v0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$showDownloadFloatLayer$1;->result:Ljava/lang/Object;

    .line 29
    .line 30
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    iget v2, v0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$showDownloadFloatLayer$1;->label:I

    .line 35
    .line 36
    const/4 v3, 0x1

    .line 37
    if-eqz v2, :cond_3e

    .line 38
    .line 39
    if-ne v2, v3, :cond_36

    .line 40
    .line 41
    iget-object p0, v0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$showDownloadFloatLayer$1;->L$1:Ljava/lang/Object;

    .line 42
    .line 43
    check-cast p0, Ljava/lang/String;

    .line 44
    .line 45
    iget-object v0, v0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$showDownloadFloatLayer$1;->L$0:Ljava/lang/Object;

    .line 46
    .line 47
    check-cast v0, Lcom/bilibili/ship/theseus/united/page/playingarea/l;

    .line 48
    .line 49
    :try_start_30
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_33
    .catchall {:try_start_30 .. :try_end_33} :catchall_34

    .line 50
    .line 51
    .line 52
    goto :goto_5f

    .line 53
    :catchall_34
    move-exception p1

    .line 54
    goto :goto_69

    .line 55
    :cond_36
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 56
    .line 57
    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    .line 58
    .line 59
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    throw p0

    .line 63
    :cond_3e
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 64
    .line 65
    .line 66
    iget-object p1, p0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->i:Lcom/bilibili/ship/theseus/united/page/playingarea/l;

    .line 67
    .line 68
    const-string v2, "DownloadFloatLayer"

    .line 69
    .line 70
    invoke-interface {p1, v2}, Lcom/bilibili/ship/theseus/united/page/playingarea/l;->g(Ljava/lang/Object;)V

    .line 71
    .line 72
    .line 73
    :try_start_48
    iget-object p0, p0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->j:LP11/b;

    .line 74
    .line 75
    invoke-virtual {p0}, LP11/b;->get()Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object p0

    .line 79
    check-cast p0, Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadFloatLayerService;

    .line 80
    .line 81
    iput-object p1, v0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$showDownloadFloatLayer$1;->L$0:Ljava/lang/Object;

    .line 82
    .line 83
    iput-object v2, v0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$showDownloadFloatLayer$1;->L$1:Ljava/lang/Object;

    .line 84
    .line 85
    iput v3, v0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$showDownloadFloatLayer$1;->label:I

    .line 86
    .line 87
    invoke-virtual {p0, v0}, Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadFloatLayerService;->r(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    move-result-object p0
    :try_end_5a
    .catchall {:try_start_48 .. :try_end_5a} :catchall_65

    .line 91
    if-ne p0, v1, :cond_5d

    .line 92
    .line 93
    goto :goto_64

    .line 94
    :cond_5d
    move-object v0, p1

    .line 95
    move-object p0, v2

    .line 96
    :goto_5f
    invoke-interface {v0, p0}, Lcom/bilibili/ship/theseus/united/page/playingarea/l;->l(Ljava/lang/Object;)V

    .line 97
    .line 98
    .line 99
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 100
    .line 101
    :goto_64
    return-object v1

    .line 102
    :catchall_65
    move-exception p0

    .line 103
    move-object v0, p1

    .line 104
    move-object p1, p0

    .line 105
    move-object p0, v2

    .line 106
    :goto_69
    invoke-interface {v0, p0}, Lcom/bilibili/ship/theseus/united/page/playingarea/l;->l(Ljava/lang/Object;)V

    .line 107
    .line 108
    .line 109
    throw p1
.end method


# virtual methods
.method public final b()Z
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
    :cond_1c
    :goto_1c
    :pswitch_1c
    move v2, v3

    .line 30
    goto :goto_30

    .line 31
    :pswitch_1e
    invoke-virtual {v1}, Lcom/bilibili/ship/theseus/ogv/season/OgvSeason$UserStatus;->a()Z

    .line 32
    .line 33
    .line 34
    move-result v2

    .line 35
    goto :goto_30

    .line 36
    :pswitch_23
    invoke-virtual {v1}, Lcom/bilibili/ship/theseus/ogv/season/OgvSeason$UserStatus;->c()Z

    .line 37
    .line 38
    .line 39
    move-result v0

    .line 40
    if-nez v0, :cond_1c

    .line 41
    .line 42
    invoke-virtual {v1}, Lcom/bilibili/ship/theseus/ogv/season/OgvSeason$UserStatus;->a()Z

    .line 43
    .line 44
    .line 45
    move-result v0

    .line 46
    if-eqz v0, :cond_30

    .line 47
    .line 48
    goto :goto_1c

    .line 49
    :cond_30
    :goto_30
    return v2

    .line 50
    nop

    .line 51
    :pswitch_data_32
    .packed-switch 0x1
        :pswitch_1c
        :pswitch_1c
        :pswitch_1c
        :pswitch_1c
        :pswitch_23
        :pswitch_1e
        :pswitch_1e
    .end packed-switch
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
    .registers 21
    .param p1    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    invoke-virtual/range {p0 .. p0}, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->b()Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-eqz v1, :cond_110

    .line 8
    .line 9
    iget-object v1, v0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->e:Lcom/bilibili/ship/theseus/ogv/ep/p;

    .line 10
    .line 11
    invoke-virtual {v1}, Lcom/bilibili/ship/theseus/ogv/ep/p;->e()Z

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    if-nez v1, :cond_110

    .line 16
    .line 17
    iget-object v1, v0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->f:Lcom/bilibili/lib/accounts/BiliAccounts;

    .line 18
    .line 19
    invoke-virtual {v1}, Lcom/bilibili/lib/accounts/BiliAccounts;->isLogin()Z

    .line 20
    .line 21
    .line 22
    move-result v1

    .line 23
    iget-object v2, v0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->g:Lcom/bilibili/ship/theseus/ogv/ep/OgvCurrentEpisodeRepository;

    .line 24
    .line 25
    iget-object v3, v0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->c:Lcom/bilibili/ship/theseus/ogv/season/OgvSeason;

    .line 26
    .line 27
    if-nez v1, :cond_5f

    .line 28
    .line 29
    invoke-static {}, Lkotlin/collections/MapsKt;->createMapBuilder()Ljava/util/Map;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    iget-wide v3, v3, Lcom/bilibili/ship/theseus/ogv/season/OgvSeason;->a:J

    .line 34
    .line 35
    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v3

    .line 39
    const-string v4, "sid"

    .line 40
    .line 41
    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    invoke-virtual {v2}, Lcom/bilibili/ship/theseus/ogv/ep/OgvCurrentEpisodeRepository;->a()Lcom/bilibili/ship/theseus/ogv/ep/OgvEpisode;

    .line 45
    .line 46
    .line 47
    move-result-object v2

    .line 48
    if-eqz v2, :cond_3c

    .line 49
    .line 50
    iget-wide v2, v2, Lcom/bilibili/ship/theseus/ogv/ep/OgvEpisode;->a:J

    .line 51
    .line 52
    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v2

    .line 56
    const-string v3, "oid"

    .line 57
    .line 58
    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    :cond_3c
    invoke-static {v1}, Lkotlin/collections/MapsKt;->build(Ljava/util/Map;)Ljava/util/Map;

    .line 62
    .line 63
    .line 64
    move-result-object v1

    .line 65
    invoke-static {v1}, Lcom/bilibili/okretro/call/json/JsonUtilKt;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v1

    .line 69
    const-string v2, "activity://main/login/"

    .line 70
    .line 71
    const-string v3, "from_spmid"

    .line 72
    .line 73
    const-string v4, "pgc.pgc-video-detail.downloadbutton.0"

    .line 74
    .line 75
    invoke-static {v2, v3, v4}, Lcom/bapis/bilibili/app/search/v2/i;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 76
    .line 77
    .line 78
    move-result-object v2

    .line 79
    if-eqz v1, :cond_55

    .line 80
    .line 81
    const-string v3, "extend"

    .line 82
    .line 83
    invoke-virtual {v2, v3, v1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 84
    .line 85
    .line 86
    :cond_55
    invoke-virtual {v2}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    .line 87
    .line 88
    .line 89
    move-result-object v1

    .line 90
    move-object/from16 v2, p1

    .line 91
    .line 92
    invoke-static {v2, v1}, Lto0/h;->e(Landroid/content/Context;Landroid/net/Uri;)V

    .line 93
    .line 94
    .line 95
    return-void

    .line 96
    :cond_5f
    iget-object v1, v3, Lcom/bilibili/ship/theseus/ogv/season/OgvSeason;->g:Lcom/bilibili/ship/theseus/ogv/season/OgvSeasonRights;

    .line 97
    .line 98
    invoke-virtual {v1}, Lcom/bilibili/ship/theseus/ogv/season/OgvSeasonRights;->f()Z

    .line 99
    .line 100
    .line 101
    move-result v1

    .line 102
    if-eqz v1, :cond_101

    .line 103
    .line 104
    iget-object v1, v0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->a:Lcom/bilibili/lib/accountinfo/BiliAccountInfo;

    .line 105
    .line 106
    invoke-virtual {v1}, Lcom/bilibili/lib/accountinfo/BiliAccountInfo;->isEffectiveVip()Z

    .line 107
    .line 108
    .line 109
    move-result v1

    .line 110
    if-nez v1, :cond_101

    .line 111
    .line 112
    sget-object v1, Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadHintType;->DOWNLOAD_VIP_CACHE:Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadHintType;

    .line 113
    .line 114
    invoke-virtual {v2}, Lcom/bilibili/ship/theseus/ogv/ep/OgvCurrentEpisodeRepository;->a()Lcom/bilibili/ship/theseus/ogv/ep/OgvEpisode;

    .line 115
    .line 116
    .line 117
    move-result-object v2

    .line 118
    if-eqz v2, :cond_7a

    .line 119
    .line 120
    iget-wide v4, v2, Lcom/bilibili/ship/theseus/ogv/ep/OgvEpisode;->a:J

    .line 121
    .line 122
    goto :goto_7c

    .line 123
    :cond_7a
    const-wide/16 v4, 0x0

    .line 124
    .line 125
    :goto_7c
    new-instance v2, Ljava/lang/StringBuilder;

    .line 126
    .line 127
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 128
    .line 129
    .line 130
    iget-object v6, v3, Lcom/bilibili/ship/theseus/ogv/season/OgvSeason;->b:Lcom/bilibili/ogv/pub/season/a;

    .line 131
    .line 132
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 133
    .line 134
    .line 135
    const-string v6, "-"

    .line 136
    .line 137
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 138
    .line 139
    .line 140
    iget-wide v7, v3, Lcom/bilibili/ship/theseus/ogv/season/OgvSeason;->a:J

    .line 141
    .line 142
    invoke-virtual {v2, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 143
    .line 144
    .line 145
    invoke-static {v2, v4, v5, v6}, Landroidx/compose/animation/core/d0;->a(Ljava/lang/StringBuilder;JLjava/lang/String;)Ljava/lang/String;

    .line 146
    .line 147
    .line 148
    move-result-object v2

    .line 149
    iget-object v3, v0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->k:Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadVipNoticeDialogService;

    .line 150
    .line 151
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 152
    .line 153
    .line 154
    invoke-static {}, LE91/b;->a()LE91/a;

    .line 155
    .line 156
    .line 157
    move-result-object v4

    .line 158
    if-eqz v4, :cond_a9

    .line 159
    .line 160
    invoke-static {}, LE91/b;->b()Z

    .line 161
    .line 162
    .line 163
    move-result v4

    .line 164
    if-eqz v4, :cond_a9

    .line 165
    .line 166
    invoke-virtual {v3, v1, v2}, Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadVipNoticeDialogService;->d(Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadHintType;Ljava/lang/String;)V

    .line 167
    .line 168
    .line 169
    goto :goto_100

    .line 170
    :cond_a9
    new-instance v4, Lcom/bilibili/bplus/followingpublish/fragments/repost/e;

    .line 171
    .line 172
    const/4 v5, 0x2

    .line 173
    invoke-direct {v4, v3, v5}, Lcom/bilibili/bplus/followingpublish/fragments/repost/e;-><init>(Ljava/lang/Object;I)V

    .line 174
    .line 175
    .line 176
    new-instance v12, Lcom/bilibili/framework/exposure/core/ExposureEntry;

    .line 177
    .line 178
    sget-object v5, Lcom/bilibili/ship/theseus/united/report/a;->a:Landroidx/compose/material/u3;

    .line 179
    .line 180
    invoke-direct {v12, v5, v4}, Lcom/bilibili/framework/exposure/core/ExposureEntry;-><init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;)V

    .line 181
    .line 182
    .line 183
    new-instance v4, Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadVipNoticeDialogService$VipNoticeDialog;

    .line 184
    .line 185
    invoke-direct {v4, v3}, Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadVipNoticeDialogService$VipNoticeDialog;-><init>(Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadVipNoticeDialogService;)V

    .line 186
    .line 187
    .line 188
    invoke-virtual {v3, v1}, Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadVipNoticeDialogService;->c(Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadHintType;)Ljava/lang/String;

    .line 189
    .line 190
    .line 191
    move-result-object v7

    .line 192
    new-instance v5, Lcom/bilibili/ship/theseus/ogv/intro/download/ui/x0;

    .line 193
    .line 194
    iget-object v6, v3, Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadVipNoticeDialogService;->a:Landroid/content/Context;

    .line 195
    .line 196
    const v8, 0x7f1144e8

    .line 197
    .line 198
    .line 199
    invoke-virtual {v6, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 200
    .line 201
    .line 202
    move-result-object v8

    .line 203
    new-instance v10, LZb/i;

    .line 204
    .line 205
    const/4 v6, 0x3

    .line 206
    invoke-direct {v10, v4, v6}, LZb/i;-><init>(Ljava/lang/Object;I)V

    .line 207
    .line 208
    .line 209
    new-instance v11, Lcom/bilibili/ship/theseus/ogv/intro/download/ui/o0;

    .line 210
    .line 211
    invoke-direct {v11, v3, v4, v1, v2}, Lcom/bilibili/ship/theseus/ogv/intro/download/ui/o0;-><init>(Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadVipNoticeDialogService;Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadVipNoticeDialogService$VipNoticeDialog;Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadHintType;Ljava/lang/String;)V

    .line 212
    .line 213
    .line 214
    const-string v9, "https://i0.hdslb.com/bfs/activity-plat/static/20251211/3e589f9b66684a98619533747d9f4f0f/4hZ4T8itYG.png"

    .line 215
    .line 216
    move-object v6, v5

    .line 217
    invoke-direct/range {v6 .. v12}, Lcom/bilibili/ship/theseus/ogv/intro/download/ui/x0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lcom/bilibili/framework/exposure/core/ExposureEntry;)V

    .line 218
    .line 219
    .line 220
    new-instance v1, Landroidx/compose/ui/platform/ComposeView;

    .line 221
    .line 222
    iget-object v14, v3, Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadVipNoticeDialogService;->a:Landroid/content/Context;

    .line 223
    .line 224
    const/4 v15, 0x0

    .line 225
    const/16 v16, 0x0

    .line 226
    .line 227
    const/16 v17, 0x6

    .line 228
    .line 229
    const/16 v18, 0x0

    .line 230
    .line 231
    move-object v13, v1

    .line 232
    invoke-direct/range {v13 .. v18}, Landroidx/compose/ui/platform/ComposeView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 233
    .line 234
    .line 235
    new-instance v2, Lcom/bilibili/ship/theseus/ogv/intro/download/ui/p0;

    .line 236
    .line 237
    invoke-direct {v2, v3, v5}, Lcom/bilibili/ship/theseus/ogv/intro/download/ui/p0;-><init>(Lcom/bilibili/ship/theseus/ogv/intro/download/ui/DownloadVipNoticeDialogService;Lcom/bilibili/ship/theseus/ogv/intro/download/ui/x0;)V

    .line 238
    .line 239
    .line 240
    const v3, -0x58f9a92f

    .line 241
    .line 242
    .line 243
    const/4 v5, 0x1

    .line 244
    invoke-static {v3, v5, v2}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    .line 245
    .line 246
    .line 247
    move-result-object v2

    .line 248
    invoke-virtual {v1, v2}, Landroidx/compose/ui/platform/ComposeView;->setContent(Lkotlin/jvm/functions/Function2;)V

    .line 249
    .line 250
    .line 251
    invoke-virtual {v4, v1}, Landroidx/activity/ComponentDialog;->setContentView(Landroid/view/View;)V

    .line 252
    .line 253
    .line 254
    invoke-virtual {v4}, Landroid/app/Dialog;->show()V

    .line 255
    .line 256
    .line 257
    :goto_100
    return-void

    .line 258
    :cond_101
    new-instance v8, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$showDownloadFragment$2;

    .line 259
    .line 260
    const/4 v1, 0x0

    .line 261
    invoke-direct {v8, v0, v1}, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService$showDownloadFragment$2;-><init>(Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;Lkotlin/coroutines/Continuation;)V

    .line 262
    .line 263
    .line 264
    const/4 v6, 0x0

    .line 265
    const/4 v7, 0x0

    .line 266
    iget-object v5, v0, Lcom/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService;->b:Lkotlinx/coroutines/CoroutineScope;

    .line 267
    .line 268
    const/4 v9, 0x3

    .line 269
    const/4 v10, 0x0

    .line 270
    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 271
    .line 272
    .line 273
    :cond_110
    return-void
.end method
