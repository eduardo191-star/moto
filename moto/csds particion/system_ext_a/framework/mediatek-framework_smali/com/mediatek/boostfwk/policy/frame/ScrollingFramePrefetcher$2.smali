.class Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$2;
.super Ljava/lang/Object;
.source "ScrollingFramePrefetcher.java"

# interfaces
.implements Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 148
    iput-object p1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$2;->this$0:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist onChange(Landroid/content/Context;)V
    .registers 5
    .param p1, "c"    # Landroid/content/Context;

    .line 151
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$2;->this$0:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->-$$Nest$fputmForceDisbaleSFP(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;Z)V

    .line 153
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$2;->this$0:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    invoke-static {v0}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->-$$Nest$mresetStatusWhenScroll(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;)V

    .line 154
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$2;->this$0:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    if-nez p1, :cond_12

    const-string v1, ""

    goto :goto_16

    :cond_12
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_16
    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->-$$Nest$fputmCurrentAc(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;Ljava/lang/String;)V

    .line 155
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    const/4 v1, 0x2

    if-le v0, v1, :cond_4a

    .line 156
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$2;->this$0:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    invoke-static {v0}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->-$$Nest$fgetmNameList(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 157
    .local v1, "s":Ljava/lang/String;
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$2;->this$0:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    invoke-static {v2}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->-$$Nest$fgetmCurrentAc(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_49

    .line 158
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$2;->this$0:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->-$$Nest$fputmForceDisbaleSFP(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;Z)V

    .line 159
    goto :goto_4a

    .line 161
    .end local v1    # "s":Ljava/lang/String;
    :cond_49
    goto :goto_2a

    .line 163
    :cond_4a
    :goto_4a
    return-void
.end method
