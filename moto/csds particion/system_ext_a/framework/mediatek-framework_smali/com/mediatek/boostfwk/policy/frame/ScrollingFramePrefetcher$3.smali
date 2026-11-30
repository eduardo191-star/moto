.class Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$3;
.super Ljava/lang/Object;
.source "ScrollingFramePrefetcher.java"

# interfaces
.implements Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;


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

    .line 168
    iput-object p1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$3;->this$0:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist onScroll(Z)V
    .registers 6
    .param p1, "scrolling"    # Z

    .line 171
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/Config;->mIncreaseBuffer:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_21

    if-nez p1, :cond_21

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$3;->this$0:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    invoke-static {v0}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->-$$Nest$fgetmAlreadyIncreaseBuffer(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 172
    invoke-static {}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->getInstance()Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    move-result-object v0

    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$3;->this$0:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    invoke-static {v2}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->-$$Nest$fgetmActivityInfo(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;)Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v2

    .line 173
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getThreadedRenderer(Z)Landroid/view/ThreadedRenderer;

    move-result-object v2

    .line 172
    invoke-static {v0, v2, v1}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->-$$Nest$msetBufferSize(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;Landroid/view/ThreadedRenderer;Z)V

    .line 175
    :cond_21
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isVariableRefreshRateSupported()Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 176
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$3;->this$0:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->-$$Nest$fputmLowRefreshRateComputeTime(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;Z)V

    .line 178
    :cond_2c
    return-void
.end method
