.class Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$WorkerHandler;
.super Landroid/os/Handler;
.source "RefreshRatePolicy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "WorkerHandler"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;Landroid/os/Looper;)V
    .registers 3
    .param p1, "this$0"    # Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;
    .param p2, "looper"    # Landroid/os/Looper;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 254
    iput-object p1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    .line 255
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 256
    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 260
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_1c

    goto :goto_1b

    .line 262
    :pswitch_6
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-static {v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fgetmActiveRefreshScenario(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    move-result-object v0

    if-eqz v0, :cond_1b

    .line 263
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$WorkerHandler;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-static {v1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fgetmActiveRefreshScenario(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    move-result-object v1

    const/16 v2, 0x3e8

    invoke-static {v0, v2, v1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$mupdateRefreshRateWhenFling(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;ILcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;)Z

    .line 267
    :cond_1b
    :goto_1b
    return-void

    :pswitch_data_1c
    .packed-switch 0x0
        :pswitch_6
    .end packed-switch
.end method
