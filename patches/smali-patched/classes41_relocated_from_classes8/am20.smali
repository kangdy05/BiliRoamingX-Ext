.class public final synthetic Lam20;
.super Ljava/lang/Object;
.source "BL"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    .line 1
    iput p2, p0, Lam20;->a:I

    .line 2
    .line 3
    iput-object p1, p0, Lam20;->b:Ljava/lang/Object;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 5

    .line 1
    iget v0, p0, Lam20;->a:I

    .line 2
    .line 3
    iget-object v1, p0, Lam20;->b:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_56

    .line 6
    .line 7
    .line 8
    check-cast v1, Lcom/bilibili/video/story/setting/g;

    .line 9
    .line 10
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    invoke-static {}, Lcom/bilibili/video/story/setting/g;->j()Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    return-object v0

    .line 22
    :pswitch_15
    check-cast v1, Lcom/bilibili/ship/theseus/united/page/toolbar/MenuService;

    .line 23
    .line 24
    invoke-static {}, Lkntr/base/log/KLog_androidKt;->getKLog()Lkntr/base/log/ILogger;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    const-string v2, "MenuService"

    .line 29
    .line 30
    const-string v3, "click download"

    .line 31
    .line 32
    invoke-interface {v0, v2, v3}, Lkntr/base/log/ILogger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 36
    .line 37
    .line 38
    invoke-static {}, Lcom/bilibili/ship/theseus/united/page/toolbar/MenuService;->m()Z

    .line 39
    .line 40
    .line 41
    move-result v0

    .line 42
    if-eqz v0, :cond_2e

    .line 43
    .line 44
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 45
    .line 46
    goto :goto_39

    .line 47
    :cond_2e
    invoke-static {p0}, Lapp/revanced/bilibili/ext/ExternalDownloaderHook;->onUniteDownloadClick(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ext_orig

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_39

    :cond_ext_orig
    invoke-virtual {p0}, Lam20;->invoke_download_origin()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 57
    .line 58
    :goto_39
    return-object v0

    .line 59
    :pswitch_3a
    check-cast v1, Lcom/mall/ui/page/ip/sponsor/MallAvatarPreviewFragment;

    .line 60
    .line 61
    iget-object v0, v1, Lcom/mall/ui/page/ip/sponsor/MallAvatarPreviewFragment;->J:Landroid/view/View;

    .line 62
    .line 63
    if-eqz v0, :cond_4a

    .line 64
    .line 65
    const v1, 0x7f09196e

    .line 66
    .line 67
    .line 68
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    check-cast v0, Lcom/mall/ui/widget/PhotoView;

    .line 73
    .line 74
    goto :goto_4b

    .line 75
    :cond_4a
    const/4 v0, 0x0

    .line 76
    :goto_4b
    return-object v0

    .line 77
    :pswitch_4c
    check-cast v1, Landroidx/room/a$a;

    .line 78
    .line 79
    const-string v0, ":memory:"

    .line 80
    .line 81
    invoke-virtual {v1, v0}, Landroidx/room/a$a;->open(Ljava/lang/String;)Landroidx/sqlite/SQLiteConnection;

    .line 82
    .line 83
    .line 84
    move-result-object v0

    .line 85
    return-object v0

    .line 86
    nop

    .line 87
    :pswitch_data_56
    .packed-switch 0x0
        :pswitch_4c
        :pswitch_3a
        :pswitch_15
    .end packed-switch
.end method

.method public final invoke_download_origin()V
    .registers 2

    iget-object v0, p0, Lam20;->b:Ljava/lang/Object;

    check-cast v0, Lcom/bilibili/ship/theseus/united/page/toolbar/MenuService;

    iget-object v0, v0, Lcom/bilibili/ship/theseus/united/page/toolbar/MenuService;->f:Lcom/bilibili/ship/theseus/united/page/toolbar/e;

    iget-object v0, v0, Lcom/bilibili/ship/theseus/united/page/toolbar/e;->c:Lcom/bilibili/ship/theseus/united/page/toolbar/MenuService$a;

    if-eqz v0, :cond_ext_ret

    invoke-interface {v0}, Lcom/bilibili/ship/theseus/united/page/toolbar/MenuService$a;->g()V

    :cond_ext_ret
    return-void
.end method
