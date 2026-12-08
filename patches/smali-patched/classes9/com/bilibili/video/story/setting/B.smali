.class public final synthetic Lcom/bilibili/video/story/setting/B;
.super Ljava/lang/Object;
.source "BL"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic b:Lcom/bilibili/video/story/setting/g0;

.field public final synthetic c:Lcom/bilibili/video/story/setting/a;


# direct methods
.method public synthetic constructor <init>(Lcom/bilibili/video/story/setting/a;Lcom/bilibili/video/story/setting/g0;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, Lcom/bilibili/video/story/setting/B;->b:Lcom/bilibili/video/story/setting/g0;

    .line 5
    .line 6
    iput-object p1, p0, Lcom/bilibili/video/story/setting/B;->c:Lcom/bilibili/video/story/setting/a;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 2

    invoke-static {p0}, Lapp/revanced/bilibili/ext/ExternalDownloaderHook;->onStoryDownloadClick(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ext_orig

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :cond_ext_orig
    invoke-virtual {p0}, Lcom/bilibili/video/story/setting/B;->invoke_Origin()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invoke_Origin()Ljava/lang/Object;
    .registers 9

    .line 1
    const-string v0, "StoryMenuService"

    .line 2
    .line 3
    const-string v1, "click download"

    .line 4
    .line 5
    invoke-static {v0, v1}, Ltv/danmaku/android/log/BLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Lcom/bilibili/video/story/setting/B;->b:Lcom/bilibili/video/story/setting/g0;

    .line 9
    .line 10
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    invoke-static {}, Lcom/bilibili/video/story/setting/g0;->l()Z

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    if-eqz v1, :cond_15

    .line 18
    .line 19
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 20
    .line 21
    goto :goto_2e

    .line 22
    :cond_15
    iget-object v1, v0, Lcom/bilibili/video/story/setting/g0;->e:Lcom/bilibili/video/story/player/StoryPagerPlayer;

    .line 23
    .line 24
    invoke-virtual {v1}, Lcom/bilibili/video/story/player/StoryPagerPlayer;->j1()Landroidx/lifecycle/LifecycleCoroutineScope;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    if-eqz v2, :cond_2c

    .line 29
    .line 30
    new-instance v5, Lcom/bilibili/video/story/setting/StoryMenuService$createDownload$1$1;

    .line 31
    .line 32
    const/4 v1, 0x0

    .line 33
    iget-object v3, p0, Lcom/bilibili/video/story/setting/B;->c:Lcom/bilibili/video/story/setting/a;

    .line 34
    .line 35
    invoke-direct {v5, v0, v3, v1}, Lcom/bilibili/video/story/setting/StoryMenuService$createDownload$1$1;-><init>(Lcom/bilibili/video/story/setting/g0;Lcom/bilibili/video/story/setting/a;Lkotlin/coroutines/Continuation;)V

    .line 36
    .line 37
    .line 38
    const/4 v3, 0x0

    .line 39
    const/4 v4, 0x0

    .line 40
    const/4 v6, 0x3

    .line 41
    const/4 v7, 0x0

    .line 42
    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 43
    .line 44
    .line 45
    :cond_2c
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 46
    .line 47
    :goto_2e
    return-object v0
.end method
