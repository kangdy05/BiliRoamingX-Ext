.class public final synthetic LCj1/L;
.super Ljava/lang/Object;
.source "BL"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic b:I

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    .line 1
    iput p2, p0, LCj1/L;->b:I

    .line 2
    .line 3
    iput-object p1, p0, LCj1/L;->c:Ljava/lang/Object;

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
    .registers 6

    .line 1
    iget-object v0, p0, LCj1/L;->c:Ljava/lang/Object;

    .line 2
    .line 3
    iget v1, p0, LCj1/L;->b:I

    .line 4
    .line 5
    packed-switch v1, :pswitch_data_9e

    .line 6
    .line 7
    .line 8
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 9
    .line 10
    check-cast v0, Landroidx/compose/runtime/MutableState;

    .line 11
    .line 12
    invoke-interface {v0, v1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 16
    .line 17
    return-object v0

    .line 18
    :pswitch_11
    invoke-static {}, Lkntr/base/log/KLog_androidKt;->getKLog()Lkntr/base/log/ILogger;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    const-string v2, "MenuService"

    .line 23
    .line 24
    const-string v3, "click download"

    .line 25
    .line 26
    invoke-interface {v1, v2, v3}, Lkntr/base/log/ILogger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    check-cast v0, Lcom/bilibili/ship/theseus/united/page/toolbar/MenuService;

    .line 30
    .line 31
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 32
    .line 33
    .line 34
    invoke-static {}, Lcom/bilibili/ship/theseus/united/page/toolbar/MenuService;->m()Z

    .line 35
    .line 36
    .line 37
    move-result v1

    .line 38
    if-eqz v1, :cond_2a

    .line 39
    .line 40
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 41
    .line 42
    goto :goto_35

    .line 43
    :cond_2a
    invoke-static {p0}, Lapp/revanced/bilibili/ext/ExternalDownloaderHook;->onUniteDownloadClick(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_ext_orig

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_35

    :cond_ext_orig
    iget-object v0, v0, Lcom/bilibili/ship/theseus/united/page/toolbar/MenuService;->g:Lcom/bilibili/ship/theseus/united/page/toolbar/j;

    .line 44
    .line 45
    iget-object v0, v0, Lcom/bilibili/ship/theseus/united/page/toolbar/j;->c:Lcom/bilibili/ship/theseus/united/page/toolbar/MenuService$a;

    .line 46
    .line 47
    if-eqz v0, :cond_33

    .line 48
    .line 49
    invoke-interface {v0}, Lcom/bilibili/ship/theseus/united/page/toolbar/MenuService$a;->k()V

    .line 50
    .line 51
    .line 52
    :cond_33
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 53
    .line 54
    :goto_35
    return-object v0

    .line 55
    :pswitch_36
    check-cast v0, Lkotlin/jvm/functions/Function0;

    .line 56
    .line 57
    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 61
    .line 62
    return-object v0

    .line 63
    :pswitch_3e
    sget-object v1, Lcom/bilibili/lib/fasthybrid/ability/ui/input/a;->Companion:Lcom/bilibili/lib/fasthybrid/ability/ui/input/a$a;

    .line 64
    .line 65
    check-cast v0, Lcom/bilibili/lib/fasthybrid/ability/ui/input/a;

    .line 66
    .line 67
    invoke-virtual {v0}, Lcom/bilibili/lib/fasthybrid/ability/ui/input/a;->k()Landroid/view/View;

    .line 68
    .line 69
    .line 70
    move-result-object v0

    .line 71
    const v1, 0x7f090db8

    .line 72
    .line 73
    .line 74
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 75
    .line 76
    .line 77
    move-result-object v0

    .line 78
    check-cast v0, Lcom/bilibili/lib/fasthybrid/ability/ui/input/MaxWidthLinearLayout;

    .line 79
    .line 80
    return-object v0

    .line 81
    :pswitch_50
    check-cast v0, LCj1/a0;

    .line 82
    .line 83
    iget-object v0, v0, LCj1/a0;->Q:Lkotlinx/serialization/json/JsonObject;

    .line 84
    .line 85
    const/4 v1, 0x0

    .line 86
    if-eqz v0, :cond_9d

    .line 87
    .line 88
    :try_start_57
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 89
    .line 90
    invoke-static {}, Lkntr/app/ad/base/utils/JsonExtKt;->getAdJson()Lkotlinx/serialization/json/Json;

    .line 91
    .line 92
    .line 93
    move-result-object v2

    .line 94
    invoke-virtual {v2}, Lkotlinx/serialization/json/Json;->getSerializersModule()Lkotlinx/serialization/modules/SerializersModule;

    .line 95
    .line 96
    .line 97
    sget-object v3, Lkntr/app/ad/base/dto/AdInfoExtra;->Companion:Lkntr/app/ad/base/dto/AdInfoExtra$Companion;

    .line 98
    .line 99
    invoke-virtual {v3}, Lkntr/app/ad/base/dto/AdInfoExtra$Companion;->serializer()Lkotlinx/serialization/KSerializer;

    .line 100
    .line 101
    .line 102
    move-result-object v3

    .line 103
    invoke-static {v3}, Lkotlinx/serialization/builtins/BuiltinSerializersKt;->getNullable(Lkotlinx/serialization/KSerializer;)Lkotlinx/serialization/KSerializer;

    .line 104
    .line 105
    .line 106
    move-result-object v3

    .line 107
    check-cast v3, Lkotlinx/serialization/DeserializationStrategy;

    .line 108
    .line 109
    invoke-virtual {v2, v3, v0}, Lkotlinx/serialization/json/Json;->decodeFromJsonElement(Lkotlinx/serialization/DeserializationStrategy;Lkotlinx/serialization/json/JsonElement;)Ljava/lang/Object;

    .line 110
    .line 111
    .line 112
    move-result-object v0

    .line 113
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 114
    .line 115
    .line 116
    move-result-object v0
    :try_end_74
    .catchall {:try_start_57 .. :try_end_74} :catchall_75

    .line 117
    goto :goto_80

    .line 118
    :catchall_75
    move-exception v0

    .line 119
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 120
    .line 121
    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    .line 122
    .line 123
    .line 124
    move-result-object v0

    .line 125
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    .line 127
    .line 128
    move-result-object v0

    .line 129
    :goto_80
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    .line 130
    .line 131
    .line 132
    move-result-object v2

    .line 133
    if-eqz v2, :cond_93

    .line 134
    .line 135
    invoke-static {}, Lkntr/base/log/KLog_androidKt;->getKLog()Lkntr/base/log/ILogger;

    .line 136
    .line 137
    .line 138
    move-result-object v3

    .line 139
    const-string v4, "JsonExt"

    .line 140
    .line 141
    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    .line 142
    .line 143
    .line 144
    move-result-object v2

    .line 145
    invoke-interface {v3, v4, v2}, Lkntr/base/log/ILogger;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    .line 147
    .line 148
    :cond_93
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    .line 149
    .line 150
    .line 151
    move-result v2

    .line 152
    if-eqz v2, :cond_9a

    .line 153
    .line 154
    goto :goto_9b

    .line 155
    :cond_9a
    move-object v1, v0

    .line 156
    :goto_9b
    check-cast v1, Lkntr/app/ad/base/dto/AdInfoExtra;

    .line 157
    .line 158
    :cond_9d
    return-object v1

    .line 159
    :pswitch_data_9e
    .packed-switch 0x0
        :pswitch_50
        :pswitch_3e
        :pswitch_36
        :pswitch_11
    .end packed-switch
.end method

.method public final invoke_download_origin()V
    .registers 2

    iget-object v0, p0, LCj1/L;->c:Ljava/lang/Object;

    check-cast v0, Lcom/bilibili/ship/theseus/united/page/toolbar/MenuService;

    iget-object v0, v0, Lcom/bilibili/ship/theseus/united/page/toolbar/MenuService;->g:Lcom/bilibili/ship/theseus/united/page/toolbar/j;

    iget-object v0, v0, Lcom/bilibili/ship/theseus/united/page/toolbar/j;->c:Lcom/bilibili/ship/theseus/united/page/toolbar/MenuService$a;

    if-eqz v0, :cond_ext_ret

    invoke-interface {v0}, Lcom/bilibili/ship/theseus/united/page/toolbar/MenuService$a;->k()V

    :cond_ext_ret
    return-void
.end method
