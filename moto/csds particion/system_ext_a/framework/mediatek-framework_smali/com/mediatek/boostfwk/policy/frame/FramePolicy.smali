.class public Lcom/mediatek/boostfwk/policy/frame/FramePolicy;
.super Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;
.source "FramePolicy.java"


# static fields
.field private static final blacklist FRAME_STEP_BASIC:I = -0x3e8

.field public static final blacklist MSG_FRAME_BEGIN:I = 0x1

.field public static final blacklist MSG_FRAME_END:I = 0x2

.field public static final blacklist MSG_NO_DRAW:I = 0x4

.field public static final blacklist MSG_STEP_CHECK:I = 0x3

.field public static final blacklist MSG_TRAVERSAL_RESUCE_CHECK:I = 0x5

.field private static final blacklist NON_FRAME_STEP:I = -0x3e8

.field private static final blacklist NON_RENDER_THREAD_TID:I = -0x1

.field private static final blacklist NO_DRAW_FRAME_VSYNC_RATIO:D = 0.1

.field private static final blacklist PERF_RES_FPS_FBT_RESCUE_SBE_RESCUE:I = 0x203ca00

.field private static final blacklist PERF_RES_FPS_FPSGO_STOP_BOOST:I = 0x2004200

.field private static final blacklist RECEIVE_VSYNC_TO_INPUT:I = -0x3e7

.field private static final blacklist RECUME_FRAME_ID:J = -0x2710L

.field private static blacklist isAnimationStepEnd:Z = false

.field private static blacklist isNoDraw:Z = false

.field private static blacklist isTranversalDraw:Z = false

.field private static blacklist isTraversalStepEnd:Z = false

.field private static blacklist mAnimAcquiredLock:Z = false

.field private static blacklist mFrameIntervalTime:F = 0.0f

.field private static blacklist mFrameStep:I = 0x0

.field private static blacklist mIsDoframeCheck:Z = false

.field private static blacklist mLimitVsyncTime:F = 0.0f

.field private static blacklist mTranversalAcquiredLock:Z = false

.field private static blacklist sInstance:Lcom/mediatek/boostfwk/policy/frame/FramePolicy; = null

.field private static blacklist sLock:Ljava/lang/Object; = null

.field private static final blacklist sTHREAD_NAME:Ljava/lang/String; = "FramePolicy"


# instance fields
.field private final blacklist SBE_RESUCE_MODE_END:I

.field private final blacklist SBE_RESUCE_MODE_START:I

.field private final blacklist SBE_RESUCE_MODE_TO_QUEUE_END:I

.field private blacklist curFrameRescueMode:I

.field private blacklist frameStartTime:J

.field private blacklist mFrameId:J

.field private blacklist mRenderThreadTid:I

.field private blacklist underRescue:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 66
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->sInstance:Lcom/mediatek/boostfwk/policy/frame/FramePolicy;

    .line 67
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->sLock:Ljava/lang/Object;

    .line 86
    const/4 v0, 0x0

    sput v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mFrameIntervalTime:F

    .line 87
    sput v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mLimitVsyncTime:F

    .line 88
    const/16 v0, -0x3e8

    sput v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mFrameStep:I

    .line 89
    const/4 v0, 0x1

    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->isNoDraw:Z

    .line 90
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mIsDoframeCheck:Z

    .line 91
    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mAnimAcquiredLock:Z

    .line 92
    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mTranversalAcquiredLock:Z

    .line 93
    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->isTranversalDraw:Z

    .line 94
    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->isAnimationStepEnd:Z

    .line 95
    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->isTraversalStepEnd:Z

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 5

    .line 149
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;-><init>()V

    .line 79
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->SBE_RESUCE_MODE_END:I

    .line 80
    const/4 v1, 0x1

    iput v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->SBE_RESUCE_MODE_START:I

    .line 81
    const/4 v1, 0x2

    iput v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->SBE_RESUCE_MODE_TO_QUEUE_END:I

    .line 82
    iput v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->curFrameRescueMode:I

    .line 84
    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mFrameId:J

    .line 98
    const/4 v3, -0x1

    iput v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mRenderThreadTid:I

    .line 99
    iput-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->frameStartTime:J

    .line 100
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->underRescue:Z

    .line 150
    return-void
.end method

.method private blacklist doFrameHintInternel(ZJ)V
    .registers 9
    .param p1, "isBegin"    # Z
    .param p2, "frameId"    # J

    .line 236
    const/4 v0, 0x5

    const/4 v1, 0x3

    if-eqz p1, :cond_37

    .line 237
    iput-wide p2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mFrameId:J

    .line 239
    sget v2, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mLimitVsyncTime:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-eqz v2, :cond_57

    .line 240
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v2

    if-eqz v2, :cond_1a

    .line 241
    const-string v2, "FramePolicy"

    const-string v3, "scrolling!! try check animation and draw state."

    invoke-static {v2, v3}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 243
    :cond_1a
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    iget-object v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    .line 244
    invoke-virtual {v3, v1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    sget v3, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mLimitVsyncTime:F

    float-to-long v3, v3

    .line 243
    invoke-virtual {v2, v1, v3, v4}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 246
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    .line 247
    invoke-virtual {v2, v0}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    sget v2, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mFrameIntervalTime:F

    float-to-long v2, v2

    .line 246
    invoke-virtual {v1, v0, v2, v3}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_57

    .line 251
    :cond_37
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->removeMessages(ILjava/lang/Object;)V

    .line 252
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    invoke-virtual {v1, v0, v3}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->removeMessages(ILjava/lang/Object;)V

    .line 253
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mAnimAcquiredLock:Z

    .line 254
    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mTranversalAcquiredLock:Z

    .line 255
    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->isTranversalDraw:Z

    .line 256
    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->isAnimationStepEnd:Z

    .line 257
    const/16 v1, -0x3e8

    sput v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mFrameStep:I

    .line 258
    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mFrameId:J

    .line 259
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->underRescue:Z

    .line 260
    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->isTraversalStepEnd:Z

    .line 262
    :cond_57
    :goto_57
    return-void
.end method

.method private blacklist doFrameStepHintInternel(I)V
    .registers 6
    .param p1, "step"    # I

    .line 265
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mIsDoframeCheck:Z

    if-nez v0, :cond_9

    const/16 v0, -0x3e8

    if-ne p1, v0, :cond_9

    .line 266
    return-void

    .line 269
    :cond_9
    const-string v0, "FramePolicy"

    const/4 v1, 0x1

    sparse-switch p1, :sswitch_data_62

    goto :goto_61

    .line 273
    :sswitch_10
    sget-boolean v2, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->isAnimationStepEnd:Z

    if-nez v2, :cond_2d

    .line 274
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "animation end, curStep="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v3, 0x203ca00

    invoke-direct {p0, v3, v2}, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->powerHintForRender(ILjava/lang/String;)V

    .line 277
    :cond_2d
    sget-boolean v2, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mAnimAcquiredLock:Z

    if-nez v2, :cond_46

    const/16 v2, -0x3e7

    if-eq p1, v2, :cond_46

    .line 278
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v2

    if-eqz v2, :cond_40

    .line 279
    const-string v2, "input/anim hint drop, enable rescue!"

    invoke-static {v0, v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 281
    :cond_40
    invoke-direct {p0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->frameDraw(Z)V

    .line 282
    sput-boolean v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mAnimAcquiredLock:Z

    .line 283
    goto :goto_61

    .line 286
    :cond_46
    :sswitch_46
    sget-boolean v2, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mTranversalAcquiredLock:Z

    if-eqz v2, :cond_61

    sget-boolean v2, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mAnimAcquiredLock:Z

    if-nez v2, :cond_61

    .line 287
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v2

    if-eqz v2, :cond_59

    .line 288
    const-string v2, "traversal step, enable rescue!"

    invoke-static {v0, v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 290
    :cond_59
    invoke-direct {p0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->frameDraw(Z)V

    .line 291
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mTranversalAcquiredLock:Z

    .line 292
    sput-boolean v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mAnimAcquiredLock:Z

    .line 298
    :cond_61
    :goto_61
    return-void

    :sswitch_data_62
    .sparse-switch
        -0x3e7 -> :sswitch_10
        0x0 -> :sswitch_10
        0x1 -> :sswitch_10
        0x3 -> :sswitch_46
    .end sparse-switch
.end method

.method private blacklist drawFrameDelayTime()D
    .registers 8

    .line 362
    sget v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mFrameIntervalTime:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_a

    .line 363
    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    return-wide v0

    .line 365
    :cond_a
    invoke-static {}, Lcom/mediatek/boostfwk/info/ScrollState;->getRefreshRate()F

    move-result v0

    .line 366
    .local v0, "refreshRate":F
    sget v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mFrameIntervalTime:F

    float-to-double v1, v1

    float-to-double v3, v0

    const-wide v5, 0x3fb999999999999aL    # 0.1

    mul-double/2addr v3, v5

    mul-double/2addr v1, v3

    .line 367
    .local v1, "delayCheckTime":D
    return-wide v1
.end method

.method private blacklist frameDraw(Z)V
    .registers 6
    .param p1, "isDraw"    # Z

    .line 309
    if-eqz p1, :cond_29

    iget-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mFrameId:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_29

    .line 310
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_28

    .line 311
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "frame clear when rescue. mFrameId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mFrameId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FramePolicy"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 313
    :cond_28
    return-void

    .line 316
    :cond_29
    const/4 v0, 0x1

    if-eqz p1, :cond_59

    .line 317
    sget-boolean v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->isNoDraw:Z

    if-eqz v1, :cond_4c

    .line 318
    sget-boolean v1, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v1, :cond_4c

    .line 319
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Draw, notify FPSGO draw"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mFrameId:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 322
    :cond_4c
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    const/4 v2, 0x4

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->removeMessages(ILjava/lang/Object;)V

    .line 323
    const/4 v1, 0x0

    sput-boolean v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->isNoDraw:Z

    .line 324
    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->isTranversalDraw:Z

    goto :goto_63

    .line 326
    :cond_59
    const v1, 0x2004200

    const-string v2, "STOP: No draw"

    invoke-direct {p0, v1, v2}, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->powerHintForRender(ILjava/lang/String;)V

    .line 327
    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->isNoDraw:Z

    .line 329
    :goto_63
    return-void
.end method

.method public static blacklist getInstance()Lcom/mediatek/boostfwk/policy/frame/FramePolicy;
    .registers 2

    .line 138
    sget-object v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->sInstance:Lcom/mediatek/boostfwk/policy/frame/FramePolicy;

    if-nez v0, :cond_17

    .line 139
    sget-object v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 140
    :try_start_7
    sget-object v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->sInstance:Lcom/mediatek/boostfwk/policy/frame/FramePolicy;

    if-nez v1, :cond_12

    .line 141
    new-instance v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;

    invoke-direct {v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;-><init>()V

    sput-object v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->sInstance:Lcom/mediatek/boostfwk/policy/frame/FramePolicy;

    .line 143
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 145
    :cond_17
    :goto_17
    sget-object v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->sInstance:Lcom/mediatek/boostfwk/policy/frame/FramePolicy;

    return-object v0
.end method

.method private blacklist getRenderThreadTid()I
    .registers 3

    .line 371
    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mRenderThreadTid:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_f

    .line 372
    invoke-static {}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getInstance()Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getRenderThreadTid()I

    move-result v0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mRenderThreadTid:I

    .line 374
    :cond_f
    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mRenderThreadTid:I

    return v0
.end method

.method private blacklist perfLockAcquire([I)V
    .registers 5
    .param p1, "resList"    # [I

    .line 378
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    if-eqz v0, :cond_16

    .line 379
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    iget v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mPowerHandle:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p1}, Lcom/mediatek/powerhalmgr/PowerHalMgr;->perfLockAcquire(II[I)I

    move-result v0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mPowerHandle:I

    .line 380
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    iget v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mPowerHandle:I

    invoke-virtual {v0, v1}, Lcom/mediatek/powerhalmgr/PowerHalMgr;->perfLockRelease(I)V

    .line 382
    :cond_16
    return-void
.end method

.method private blacklist powerHintForRender(ILjava/lang/String;)V
    .registers 12
    .param p1, "cmd"    # I
    .param p2, "tagMsg"    # Ljava/lang/String;

    .line 332
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->getRenderThreadTid()I

    move-result v6

    .line 333
    .local v6, "renderThreadTid":I
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    const-wide/16 v7, 0x8

    if-eqz v0, :cond_2a

    .line 334
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "hint for ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] render id = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v8, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 337
    :cond_2a
    const/4 v0, 0x1

    sparse-switch p1, :sswitch_data_76

    .line 351
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v0

    if-eqz v0, :cond_6b

    .line 352
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "not surpport for cmd = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FramePolicy"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6b

    .line 339
    :sswitch_4d
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->underRescue:Z

    .line 341
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    iget v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->curFrameRescueMode:I

    const/16 v3, 0x32

    const-wide/16 v4, -0x2710

    move v1, v6

    invoke-virtual/range {v0 .. v5}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mtkNotifySbeRescue(IIIJ)V

    .line 344
    goto :goto_6b

    .line 346
    :sswitch_5c
    filled-new-array {p1, v6}, [I

    move-result-object v1

    .line 347
    .local v1, "perf_lock_rsc":[I
    invoke-direct {p0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->perfLockAcquire([I)V

    .line 348
    invoke-static {}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->getInstance()Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->disableMTKScrollingPolicy(Z)V

    .line 349
    nop

    .line 356
    .end local v1    # "perf_lock_rsc":[I
    :cond_6b
    :goto_6b
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v0

    if-eqz v0, :cond_74

    .line 357
    invoke-static {v7, v8}, Landroid/os/Trace;->traceEnd(J)V

    .line 359
    :cond_74
    return-void

    nop

    :sswitch_data_76
    .sparse-switch
        0x2004200 -> :sswitch_5c
        0x203ca00 -> :sswitch_4d
    .end sparse-switch
.end method

.method private blacklist setFrameStep(I)V
    .registers 3
    .param p1, "step"    # I

    .line 230
    sget v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mFrameStep:I

    if-le p1, v0, :cond_6

    .line 231
    sput p1, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mFrameStep:I

    .line 233
    :cond_6
    return-void
.end method

.method private blacklist traversalRescueChecker()V
    .registers 3

    .line 301
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->underRescue:Z

    if-nez v0, :cond_28

    sget v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mFrameStep:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_28

    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->isTraversalStepEnd:Z

    if-nez v0, :cond_28

    .line 303
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "traversal over vsync, curStep="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mFrameStep:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0x203ca00

    invoke-direct {p0, v1, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->powerHintForRender(ILjava/lang/String;)V

    .line 306
    :cond_28
    return-void
.end method


# virtual methods
.method public blacklist doFrameHint(ZJJ)V
    .registers 10
    .param p1, "isBegin"    # Z
    .param p2, "frameId"    # J
    .param p4, "vsyncWakeUpTime"    # J

    .line 174
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mCoreServiceReady:Z

    if-nez v0, :cond_5

    .line 175
    return-void

    .line 178
    :cond_5
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v0

    if-eqz v0, :cond_23

    .line 179
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "vsync is begin = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FramePolicy"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    :cond_23
    sput-boolean p1, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mIsDoframeCheck:Z

    .line 183
    if-eqz p1, :cond_3d

    .line 184
    const/16 v0, -0x3e7

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->setFrameStep(I)V

    .line 185
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    .line 186
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v1, v3, v2}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 185
    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_6e

    .line 188
    :cond_3d
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->isNoDraw:Z

    if-nez v0, :cond_57

    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->isTranversalDraw:Z

    if-eqz v0, :cond_57

    .line 189
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    .line 190
    const/4 v2, 0x4

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->drawFrameDelayTime()D

    move-result-wide v2

    double-to-long v2, v2

    .line 189
    invoke-virtual {v0, v1, v2, v3}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 192
    :cond_57
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    .line 193
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v3, 0x2

    invoke-virtual {v1, v3, v2}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 192
    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->sendMessage(Landroid/os/Message;)Z

    .line 195
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mDisableFrameRescue:Z

    if-eqz v0, :cond_6e

    .line 196
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mListenFrameHint:Z

    .line 199
    :cond_6e
    :goto_6e
    return-void
.end method

.method public blacklist doFrameStepHint(ZI)V
    .registers 7
    .param p1, "isBegin"    # Z
    .param p2, "step"    # I

    .line 207
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mCoreServiceReady:Z

    if-nez v0, :cond_5

    .line 208
    return-void

    .line 211
    :cond_5
    const/4 v0, 0x3

    const/4 v1, 0x1

    if-eqz p1, :cond_1d

    .line 212
    invoke-direct {p0, p2}, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->setFrameStep(I)V

    .line 213
    if-ne p2, v0, :cond_25

    .line 214
    sput-boolean v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mTranversalAcquiredLock:Z

    .line 215
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    .line 216
    const/4 v3, 0x0

    invoke-virtual {v2, v0, v3}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 215
    invoke-virtual {v1, v0}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_25

    .line 219
    :cond_1d
    if-ne p2, v1, :cond_21

    .line 220
    sput-boolean v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->isAnimationStepEnd:Z

    .line 222
    :cond_21
    if-ne p2, v0, :cond_25

    .line 223
    sput-boolean v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->isTraversalStepEnd:Z

    .line 226
    :cond_25
    :goto_25
    return-void
.end method

.method protected blacklist handleMessageInternal(Landroid/os/Message;)V
    .registers 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 116
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_30

    goto :goto_2e

    .line 130
    :pswitch_7
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->traversalRescueChecker()V

    .line 131
    goto :goto_2e

    .line 127
    :pswitch_b
    invoke-direct {p0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->frameDraw(Z)V

    .line 128
    goto :goto_2e

    .line 124
    :pswitch_f
    sget v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mFrameStep:I

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->doFrameStepHintInternel(I)V

    .line 125
    goto :goto_2e

    .line 121
    :pswitch_15
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-direct {p0, v1, v2, v3}, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->doFrameHintInternel(ZJ)V

    .line 122
    goto :goto_2e

    .line 118
    :pswitch_21
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {p0, v2, v0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->doFrameHintInternel(ZJ)V

    .line 119
    nop

    .line 135
    :goto_2e
    return-void

    nop

    :pswitch_data_30
    .packed-switch 0x1
        :pswitch_21
        :pswitch_15
        :pswitch_f
        :pswitch_b
        :pswitch_7
    .end packed-switch
.end method

.method public blacklist initLimitTime(F)Z
    .registers 7
    .param p1, "frameIntervalTime"    # F

    .line 157
    const/4 v0, 0x0

    cmpl-float v1, p1, v0

    if-lez v1, :cond_17

    sget v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mFrameIntervalTime:F

    cmpl-float v1, p1, v1

    if-eqz v1, :cond_17

    .line 158
    sput p1, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mFrameIntervalTime:F

    .line 165
    iget v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mCheckPoint:F

    mul-float/2addr v1, p1

    float-to-double v1, v1

    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v1, v3

    double-to-float v1, v1

    sput v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mLimitVsyncTime:F

    .line 169
    :cond_17
    sget-boolean v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mListenFrameHint:Z

    if-eqz v1, :cond_23

    sget v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->mFrameIntervalTime:F

    cmpl-float v0, v1, v0

    if-eqz v0, :cond_23

    const/4 v0, 0x1

    goto :goto_24

    :cond_23
    const/4 v0, 0x0

    :goto_24
    return v0
.end method
