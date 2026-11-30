.class Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2$DisplayEventReceiverImpl;
.super Landroid/view/DisplayEventReceiver;
.source "FramePolicyV2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DisplayEventReceiverImpl"
.end annotation


# instance fields
.field blacklist info:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2$VsyncInfo;


# direct methods
.method public constructor blacklist <init>(Landroid/os/Looper;I)V
    .registers 5
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "vsyncSource"    # I

    .line 936
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/view/DisplayEventReceiver;-><init>(Landroid/os/Looper;II)V

    .line 933
    new-instance v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2$VsyncInfo;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2$VsyncInfo;-><init>(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2$VsyncInfo-IA;)V

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2$DisplayEventReceiverImpl;->info:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2$VsyncInfo;

    .line 937
    return-void
.end method


# virtual methods
.method public blacklist onVsync(JJILandroid/view/DisplayEventReceiver$VsyncEventData;)V
    .registers 11
    .param p1, "timestampNanos"    # J
    .param p3, "physicalDisplayId"    # J
    .param p5, "frame"    # I
    .param p6, "vsyncEventData"    # Landroid/view/DisplayEventReceiver$VsyncEventData;

    .line 942
    invoke-static {}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->-$$Nest$sfgetmInstance()Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;

    move-result-object v0

    if-eqz v0, :cond_3f

    .line 943
    const/4 v0, 0x2

    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v1

    if-ge v0, v1, :cond_32

    .line 944
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2$DisplayEventReceiverImpl;->info:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2$VsyncInfo;

    invoke-virtual {p6}, Landroid/view/DisplayEventReceiver$VsyncEventData;->preferredFrameTimeline()Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;

    move-result-object v1

    iget-wide v1, v1, Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;->vsyncId:J

    iput-wide v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2$VsyncInfo;->frameId:J

    .line 945
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2$DisplayEventReceiverImpl;->info:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2$VsyncInfo;

    iput-wide p1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2$VsyncInfo;->vsyncWakeUpTime:J

    .line 946
    invoke-static {}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->-$$Nest$sfgetmInstance()Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;

    move-result-object v0

    iget-object v0, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    invoke-static {}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->-$$Nest$sfgetmInstance()Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;

    move-result-object v1

    iget-object v1, v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2$DisplayEventReceiverImpl;->info:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2$VsyncInfo;

    .line 947
    const/4 v3, 0x4

    invoke-virtual {v1, v3, v2}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 946
    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    goto :goto_3f

    .line 949
    :cond_32
    invoke-static {}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->-$$Nest$sfgetmInstance()Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;

    move-result-object v0

    .line 950
    invoke-virtual {p6}, Landroid/view/DisplayEventReceiver$VsyncEventData;->preferredFrameTimeline()Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;

    move-result-object v1

    iget-wide v1, v1, Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;->vsyncId:J

    .line 949
    invoke-static {v0, v1, v2, p1, p2}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->-$$Nest$monVsyncInternal(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;JJ)V

    .line 953
    :cond_3f
    :goto_3f
    return-void
.end method
