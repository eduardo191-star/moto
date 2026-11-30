.class Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$DisplayEventReceiverImpl;
.super Landroid/view/DisplayEventReceiver;
.source "FramePolicyV3.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DisplayEventReceiverImpl"
.end annotation


# instance fields
.field blacklist info:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$VsyncInfo;


# direct methods
.method public constructor blacklist <init>(Landroid/os/Looper;I)V
    .registers 5
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "vsyncSource"    # I

    .line 1433
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/view/DisplayEventReceiver;-><init>(Landroid/os/Looper;II)V

    .line 1430
    new-instance v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$VsyncInfo;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$VsyncInfo;-><init>(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$VsyncInfo-IA;)V

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$DisplayEventReceiverImpl;->info:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$VsyncInfo;

    .line 1434
    return-void
.end method


# virtual methods
.method public blacklist onVsync(JJILandroid/view/DisplayEventReceiver$VsyncEventData;)V
    .registers 12
    .param p1, "timestampNanos"    # J
    .param p3, "physicalDisplayId"    # J
    .param p5, "frame"    # I
    .param p6, "vsyncEventData"    # Landroid/view/DisplayEventReceiver$VsyncEventData;

    .line 1439
    invoke-static {}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->-$$Nest$sfgetmInstance()Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;

    move-result-object v0

    if-eqz v0, :cond_4f

    .line 1440
    const/4 v0, 0x2

    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v1

    if-ge v0, v1, :cond_3c

    .line 1441
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$DisplayEventReceiverImpl;->info:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$VsyncInfo;

    invoke-virtual {p6}, Landroid/view/DisplayEventReceiver$VsyncEventData;->preferredFrameTimeline()Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;

    move-result-object v1

    iget-wide v1, v1, Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;->vsyncId:J

    iput-wide v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$VsyncInfo;->frameId:J

    .line 1442
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$DisplayEventReceiverImpl;->info:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$VsyncInfo;

    iput-wide p1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$VsyncInfo;->vsyncWakeUpTime:J

    .line 1443
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$DisplayEventReceiverImpl;->info:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$VsyncInfo;

    invoke-virtual {p6}, Landroid/view/DisplayEventReceiver$VsyncEventData;->preferredFrameTimeline()Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;

    move-result-object v1

    iget-wide v1, v1, Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;->deadline:J

    iput-wide v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$VsyncInfo;->vsyncDeadlineTime:J

    .line 1444
    invoke-static {}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->-$$Nest$sfgetmInstance()Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;

    move-result-object v0

    iget-object v0, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    invoke-static {}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->-$$Nest$sfgetmInstance()Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;

    move-result-object v1

    iget-object v1, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$DisplayEventReceiverImpl;->info:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$VsyncInfo;

    .line 1445
    const/4 v3, 0x4

    invoke-virtual {v1, v3, v2}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 1444
    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    goto :goto_4f

    .line 1447
    :cond_3c
    invoke-static {}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->-$$Nest$sfgetmInstance()Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;

    move-result-object v0

    .line 1448
    invoke-virtual {p6}, Landroid/view/DisplayEventReceiver$VsyncEventData;->preferredFrameTimeline()Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;

    move-result-object v1

    iget-wide v1, v1, Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;->vsyncId:J

    .line 1449
    invoke-virtual {p6}, Landroid/view/DisplayEventReceiver$VsyncEventData;->preferredFrameTimeline()Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;

    move-result-object v3

    iget-wide v3, v3, Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;->deadline:J

    .line 1447
    invoke-static {v0, v1, v2, v3, v4}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->-$$Nest$monVsyncInternal(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;JJ)V

    .line 1452
    :cond_4f
    :goto_4f
    return-void
.end method
