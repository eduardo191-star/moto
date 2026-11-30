.class Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$2;
.super Ljava/lang/Object;
.source "ScrollPolicy.java"

# interfaces
.implements Lcom/mediatek/boostfwk/identify/ime/IMEIdentify$IMEStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 232
    iput-object p1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$2;->this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist onInit(Landroid/view/Window;)V
    .registers 2
    .param p1, "window"    # Landroid/view/Window;

    .line 235
    return-void
.end method

.method public blacklist onVisibilityChange(Z)V
    .registers 4
    .param p1, "show"    # Z

    .line 239
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$2;->this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    invoke-static {v0, p1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$fputmDisableScrollPolicy(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;Z)V

    .line 240
    if-eqz p1, :cond_3a

    invoke-static {}, Lcom/mediatek/boostfwk/info/ScrollState;->onScrolling()Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 241
    const-string v0, "ime show"

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/info/ScrollState;->setScrolling(ZLjava/lang/String;)Z

    .line 242
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->useFPSGo:Z

    if-eqz v0, :cond_19

    .line 243
    sput-boolean v1, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->useFPSGo:Z

    .line 245
    :cond_19
    invoke-static {}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$sfgetmPolicyExeCount()I

    move-result v0

    if-lez v0, :cond_29

    .line 246
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$2;->this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    invoke-static {v0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$fgetmWorkerHandler(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;)Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    move-result-object v0

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->sendEmptyMessage(I)Z

    .line 248
    :cond_29
    invoke-static {}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$sfgetmFlingPolicyExeCount()I

    move-result v0

    if-lez v0, :cond_3a

    .line 249
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$2;->this$0:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    invoke-static {v0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->-$$Nest$fgetmWorkerHandler(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;)Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    move-result-object v0

    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->sendEmptyMessage(I)Z

    .line 252
    :cond_3a
    return-void
.end method
