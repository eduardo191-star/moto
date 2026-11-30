.class Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$5;
.super Ljava/lang/Object;
.source "ScrollingFramePrefetcher.java"

# interfaces
.implements Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$VariableRefreshRateListener;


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

    .line 221
    iput-object p1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$5;->this$0:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist onVariableRefreshRateChanged(I)V
    .registers 4
    .param p1, "refreshRate"    # I

    .line 224
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$5;->this$0:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    invoke-static {v0, p1}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->-$$Nest$fputmVariableRefreshRate(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;I)V

    .line 225
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$5;->this$0:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    invoke-static {v0}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->-$$Nest$fgetmVariableRefreshRate(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x42b40000    # 90.0f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_18

    .line 226
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$5;->this$0:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->-$$Nest$fputmLowRefreshRateComputeTime(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;Z)V

    .line 228
    :cond_18
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_42

    .line 229
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ScrollingFramePrefetcher#VariableRefreshListener, refreshRate = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "mLowRefreshRateComputeTime = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$5;->this$0:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    invoke-static {v1}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->-$$Nest$fgetmLowRefreshRateComputeTime(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 232
    :cond_42
    return-void
.end method
