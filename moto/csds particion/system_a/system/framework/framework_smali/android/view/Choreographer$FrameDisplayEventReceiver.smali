.class final Landroid/view/Choreographer$FrameDisplayEventReceiver;
.super Landroid/view/DisplayEventReceiver;
.source "Choreographer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/view/Choreographer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "FrameDisplayEventReceiver"
.end annotation


# instance fields
.field private greylist-max-o mFrame:I

.field private greylist-max-o mHavePendingVsync:Z

.field private final blacklist mLastVsyncEventData:Landroid/view/DisplayEventReceiver$VsyncEventData;

.field private greylist-max-o mTimestampNanos:J

.field final synthetic blacklist this$0:Landroid/view/Choreographer;


# direct methods
.method constructor blacklist <init>(Landroid/view/Choreographer;Landroid/os/Looper;IJ)V
    .registers 12
    .param p2, "looper"    # Landroid/os/Looper;
    .param p3, "vsyncSource"    # I
    .param p4, "layerHandle"    # J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 1493
    iput-object p1, p0, Landroid/view/Choreographer$FrameDisplayEventReceiver;->this$0:Landroid/view/Choreographer;

    .line 1494
    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p2

    move v2, p3

    move-wide v4, p4

    invoke-direct/range {v0 .. v5}, Landroid/view/DisplayEventReceiver;-><init>(Landroid/os/Looper;IIJ)V

    .line 1491
    new-instance p1, Landroid/view/DisplayEventReceiver$VsyncEventData;

    invoke-direct {p1}, Landroid/view/DisplayEventReceiver$VsyncEventData;-><init>()V

    iput-object p1, p0, Landroid/view/Choreographer$FrameDisplayEventReceiver;->mLastVsyncEventData:Landroid/view/DisplayEventReceiver$VsyncEventData;

    .line 1495
    return-void
.end method


# virtual methods
.method public blacklist onVsync(JJILandroid/view/DisplayEventReceiver$VsyncEventData;)V
    .registers 23
    .param p1, "timestampNanos"    # J
    .param p3, "physicalDisplayId"    # J
    .param p5, "frame"    # I
    .param p6, "vsyncEventData"    # Landroid/view/DisplayEventReceiver$VsyncEventData;

    .line 1503
    move-object/from16 v1, p0

    move-wide/from16 v8, p1

    move-object/from16 v10, p6

    sget-boolean v0, Lcom/mediatek/view/MbrainDebugManager;->DEBUG_T2:Z

    if-eqz v0, :cond_20

    .line 1504
    iget-object v0, v1, Landroid/view/Choreographer$FrameDisplayEventReceiver;->this$0:Landroid/view/Choreographer;

    invoke-static {v0}, Landroid/view/Choreographer;->-$$Nest$fgetmMbrainDebugManager(Landroid/view/Choreographer;)Lcom/mediatek/view/MbrainDebugManager;

    move-result-object v2

    .line 1505
    invoke-virtual/range {p6 .. p6}, Landroid/view/DisplayEventReceiver$VsyncEventData;->preferredFrameTimeline()Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;

    move-result-object v0

    iget-wide v5, v0, Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;->vsyncId:J

    invoke-static {}, Landroid/view/Choreographer;->-$$Nest$smgetRefreshRate()F

    move-result v0

    float-to-int v7, v0

    .line 1504
    move-wide/from16 v3, p1

    invoke-virtual/range {v2 .. v7}, Lcom/mediatek/view/MbrainDebugManager;->onInputVsync(JJI)V

    .line 1508
    :cond_20
    const-wide/16 v2, 0x8

    :try_start_22
    invoke-static {v2, v3}, Landroid/os/Trace;->isTagEnabled(J)Z

    move-result v0

    if-eqz v0, :cond_44

    .line 1509
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Choreographer#onVsync "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1511
    invoke-virtual/range {p6 .. p6}, Landroid/view/DisplayEventReceiver$VsyncEventData;->preferredFrameTimeline()Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;

    move-result-object v4

    iget-wide v4, v4, Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;->vsyncId:J

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1509
    invoke-static {v2, v3, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 1519
    :cond_44
    move-wide/from16 v4, p1

    .line 1521
    .local v4, "lastTimeStampNanos":J
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6
    :try_end_4a
    .catchall {:try_start_22 .. :try_end_4a} :catchall_110

    .line 1522
    .local v6, "now":J
    sub-long v11, v8, v6

    const-wide/16 v13, 0x0

    cmp-long v0, v11, v13

    const-string v11, "Choreographer"

    if-lez v0, :cond_8c

    .line 1523
    :try_start_54
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Frame time is "

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sub-long v12, v8, v6

    long-to-float v12, v12

    const v13, 0x358637bd    # 1.0E-6f

    mul-float/2addr v12, v13

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v12, "  now = "

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v12, "  timestampNanos = "

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v12, " ms in the future!  Check that graphics HAL is generating vsync timestamps using the correct timebase."

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8b
    .catchall {:try_start_54 .. :try_end_8b} :catchall_110

    .line 1527
    move-wide v8, v6

    .line 1530
    .end local p1    # "timestampNanos":J
    .local v8, "timestampNanos":J
    :cond_8c
    :try_start_8c
    iget-boolean v0, v1, Landroid/view/Choreographer$FrameDisplayEventReceiver;->mHavePendingVsync:Z

    const/4 v12, 0x1

    if-eqz v0, :cond_97

    .line 1531
    const-string v0, "Already have a pending vsync event.  There should only be one at a time."

    invoke-static {v11, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_99

    .line 1534
    :cond_97
    iput-boolean v12, v1, Landroid/view/Choreographer$FrameDisplayEventReceiver;->mHavePendingVsync:Z

    .line 1537
    :goto_99
    iput-wide v8, v1, Landroid/view/Choreographer$FrameDisplayEventReceiver;->mTimestampNanos:J
    :try_end_9b
    .catchall {:try_start_8c .. :try_end_9b} :catchall_10c

    .line 1538
    move/from16 v11, p5

    :try_start_9d
    iput v11, v1, Landroid/view/Choreographer$FrameDisplayEventReceiver;->mFrame:I

    .line 1539
    iget-object v0, v1, Landroid/view/Choreographer$FrameDisplayEventReceiver;->mLastVsyncEventData:Landroid/view/DisplayEventReceiver$VsyncEventData;

    invoke-virtual {v0, v10}, Landroid/view/DisplayEventReceiver$VsyncEventData;->copyFrom(Landroid/view/DisplayEventReceiver$VsyncEventData;)V

    .line 1540
    iget-object v0, v1, Landroid/view/Choreographer$FrameDisplayEventReceiver;->this$0:Landroid/view/Choreographer;

    invoke-static {v0}, Landroid/view/Choreographer;->-$$Nest$fgetmHandler(Landroid/view/Choreographer;)Landroid/view/Choreographer$FrameHandler;

    move-result-object v0

    invoke-static {v0, v1}, Landroid/os/Message;->obtain(Landroid/os/Handler;Ljava/lang/Runnable;)Landroid/os/Message;

    move-result-object v0

    .line 1541
    .local v0, "msg":Landroid/os/Message;
    invoke-virtual {v0, v12}, Landroid/os/Message;->setAsynchronous(Z)V

    .line 1542
    iget-object v12, v1, Landroid/view/Choreographer$FrameDisplayEventReceiver;->this$0:Landroid/view/Choreographer;

    invoke-static {v12}, Landroid/view/Choreographer;->-$$Nest$fgetmHandler(Landroid/view/Choreographer;)Landroid/view/Choreographer$FrameHandler;

    move-result-object v12

    const-wide/32 v13, 0xf4240

    div-long v13, v8, v13

    invoke-virtual {v12, v0, v13, v14}, Landroid/view/Choreographer$FrameHandler;->sendMessageAtTime(Landroid/os/Message;J)Z

    .line 1544
    iget-object v12, v1, Landroid/view/Choreographer$FrameDisplayEventReceiver;->this$0:Landroid/view/Choreographer;

    invoke-static {v12}, Landroid/view/Choreographer;->-$$Nest$fgetmFrameScenario(Landroid/view/Choreographer;)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v12

    if-nez v12, :cond_d1

    .line 1545
    iget-object v12, v1, Landroid/view/Choreographer$FrameDisplayEventReceiver;->this$0:Landroid/view/Choreographer;

    new-instance v13, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    invoke-direct {v13}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;-><init>()V

    invoke-static {v12, v13}, Landroid/view/Choreographer;->-$$Nest$fputmFrameScenario(Landroid/view/Choreographer;Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;)V

    .line 1547
    :cond_d1
    if-eqz v10, :cond_105

    .line 1548
    invoke-static {}, Lcom/mediatek/boostfwk/BoostFwkFactory;->getInstance()Lcom/mediatek/boostfwk/BoostFwkFactory;

    move-result-object v12

    invoke-virtual {v12}, Lcom/mediatek/boostfwk/BoostFwkFactory;->makeBoostFwkManager()Lcom/mediatek/boostfwk/BoostFwkManager;

    move-result-object v12

    iget-object v13, v1, Landroid/view/Choreographer$FrameDisplayEventReceiver;->this$0:Landroid/view/Choreographer;

    invoke-static {v13}, Landroid/view/Choreographer;->-$$Nest$fgetmFrameScenario(Landroid/view/Choreographer;)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v13

    .line 1549
    const/4 v14, 0x0

    invoke-virtual {v13, v14}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setAction(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v13

    .line 1550
    invoke-virtual {v13, v14}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setBoostStatus(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v13

    .line 1551
    invoke-virtual {v13, v4, v5}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setVsyncWakeupTime(J)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v13

    .line 1552
    invoke-virtual/range {p6 .. p6}, Landroid/view/DisplayEventReceiver$VsyncEventData;->preferredFrameTimeline()Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;

    move-result-object v14

    iget-wide v14, v14, Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;->deadline:J

    invoke-virtual {v13, v14, v15}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setVsyncDeadline(J)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v13

    .line 1553
    invoke-virtual/range {p6 .. p6}, Landroid/view/DisplayEventReceiver$VsyncEventData;->preferredFrameTimeline()Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;

    move-result-object v14

    iget-wide v14, v14, Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;->vsyncId:J

    invoke-virtual {v13, v14, v15}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setFrameId(J)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v13

    .line 1548
    invoke-virtual {v12, v13}, Lcom/mediatek/boostfwk/BoostFwkManager;->perfHint(Lcom/mediatek/boostfwk/scenario/BasicScenario;)V
    :try_end_105
    .catchall {:try_start_9d .. :try_end_105} :catchall_10a

    .line 1557
    .end local v0    # "msg":Landroid/os/Message;
    .end local v4    # "lastTimeStampNanos":J
    .end local v6    # "now":J
    :cond_105
    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 1558
    nop

    .line 1559
    return-void

    .line 1557
    :catchall_10a
    move-exception v0

    goto :goto_113

    :catchall_10c
    move-exception v0

    move/from16 v11, p5

    goto :goto_113

    .end local v8    # "timestampNanos":J
    .restart local p1    # "timestampNanos":J
    :catchall_110
    move-exception v0

    move/from16 v11, p5

    .end local p1    # "timestampNanos":J
    .restart local v8    # "timestampNanos":J
    :goto_113
    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 1558
    throw v0
.end method

.method public whitelist test-api run()V
    .registers 6

    .line 1563
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/view/Choreographer$FrameDisplayEventReceiver;->mHavePendingVsync:Z

    .line 1564
    iget-object v0, p0, Landroid/view/Choreographer$FrameDisplayEventReceiver;->this$0:Landroid/view/Choreographer;

    iget-wide v1, p0, Landroid/view/Choreographer$FrameDisplayEventReceiver;->mTimestampNanos:J

    iget v3, p0, Landroid/view/Choreographer$FrameDisplayEventReceiver;->mFrame:I

    iget-object v4, p0, Landroid/view/Choreographer$FrameDisplayEventReceiver;->mLastVsyncEventData:Landroid/view/DisplayEventReceiver$VsyncEventData;

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/view/Choreographer;->doFrame(JILandroid/view/DisplayEventReceiver$VsyncEventData;)V

    .line 1565
    return-void
.end method
