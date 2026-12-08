.class public final Lcom/bilibili/app/comm/supermenu/core/b$c;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "BL"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bilibili/app/comm/supermenu/core/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field public b:Lcom/bilibili/app/comm/supermenu/core/MenuItemView;

.field public c:Landroid/widget/TextView;

.field public d:Landroid/widget/TextView;

.field public e:Lcom/bilibili/app/comm/supermenu/core/listeners/OnMenuItemClickListenerV2;
    .annotation build Landroidx/annotation/Nullable;
    .end annotation
.end field

.field public f:Landroid/content/Context;


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    invoke-static {p1, p0}, Lapp/revanced/bilibili/ext/ExternalDownloaderHook;->onSuperMenuClick(Landroid/view/View;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ext_orig

    return-void

    :cond_ext_orig
    invoke-virtual {p0, p1}, Lcom/bilibili/app/comm/supermenu/core/b$c;->onClick_Origin(Landroid/view/View;)V

    return-void
.end method

.method public final onClick_Origin(Landroid/view/View;)V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/bilibili/app/comm/supermenu/core/b$c;->e:Lcom/bilibili/app/comm/supermenu/core/listeners/OnMenuItemClickListenerV2;

    .line 2
    .line 3
    if-eqz v0, :cond_13

    .line 4
    .line 5
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    instance-of v0, p1, Lcom/bilibili/app/comm/supermenu/core/IMenuItem;

    .line 10
    .line 11
    if-eqz v0, :cond_13

    .line 12
    .line 13
    iget-object v0, p0, Lcom/bilibili/app/comm/supermenu/core/b$c;->e:Lcom/bilibili/app/comm/supermenu/core/listeners/OnMenuItemClickListenerV2;

    .line 14
    .line 15
    check-cast p1, Lcom/bilibili/app/comm/supermenu/core/IMenuItem;

    .line 16
    .line 17
    invoke-interface {v0, p1}, Lcom/bilibili/app/comm/supermenu/core/listeners/OnMenuItemClickListenerV2;->onItemClick(Lcom/bilibili/app/comm/supermenu/core/IMenuItem;)Z

    .line 18
    .line 19
    .line 20
    :cond_13
    return-void
.end method
