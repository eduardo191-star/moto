.class public Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;
.super Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;
.source "FramePolicyV2.java"

# interfaces
.implements Lcom/mediatek/boostfwk/info/ScrollState$RefreshRateChangedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2$VsyncInfo;,
        Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2$DisplayEventReceiverImpl;
    }
.end annotation


# static fields
.field private static final blacklist CHECK_TIME_OFFSET_THRESHOLD_NS:J = 0x7a120L

.field private static final blacklist DEFAULT_FRAME_ID:J = -0x80000000L

.field private static final blacklist DEFAULT_FRAME_TIME:J = -0x1L

.field private static final blacklist ENBALE_FRAME_RESCUE:Z

.field private static final blacklist FRAME_STEP_BASIC:I = -0x1

.field private static final blacklist FRAME_STEP_DEFAULT:I = -0x1

.field private static final blacklist FRAME_STEP_DO_FRAME_ANIMATION:I = 0x3

.field private static final blacklist FRAME_STEP_DO_FRAME_INPUT:I = 0x2

.field private static final blacklist FRAME_STEP_DO_FRAME_TRAVERSAL:I = 0x4

.field private static final blacklist FRAME_STEP_VSYNC_FOR_APP_TO_INPUT:I = 0x1

.field private static final blacklist FRAME_STEP_VSYNC_FOR_SBE_TO_APP_VSYNC:I = 0x0

.field private static final blacklist LOCK:Ljava/lang/Object;

.field private static final blacklist MAX_WAITING_FRAME_COUNT:I = 0x5

.field public static final blacklist MSG_DELAY_STOP_HWUI_HINT:I = 0x9

.field public static final blacklist MSG_FRAME_BEGIN:I = 0x1

.field public static final blacklist MSG_FRAME_END:I = 0x2

.field public static final blacklist MSG_ON_VSYNC:I = 0x4

.field public static final blacklist MSG_REQUEST_VSYNC:I = 0x8

.field public static final blacklist MSG_RESCUE_HALF_VSYNC_CHECK:I = 0x3

.field public static final blacklist MSG_RESCUE_TIME_OUT:I = 0x6

.field public static final blacklist MSG_RESUCE_ONE_VSYNC_CHECK:I = 0x5

.field public static final blacklist MSG_UPDATE_RESCUE_FRAME_ID:I = 0x7

.field private static final blacklist NANOS_PER_MS:J = 0xf4240L

.field private static final blacklist NON_RENDER_THREAD_TID:I = -0x1

.field private static final blacklist NO_DRAW_FRAME_VSYNC_RATIO:D = 0.1

.field private static final blacklist PERF_RES_FPS_FBT_RESCUE_SBE_RESCUE:I = 0x203ca00

.field private static final blacklist PERF_RES_FPS_FPSGO_STOP_BOOST:I = 0x2004200

.field private static final blacklist PERF_RES_UX_SBE_RESCUE_ENHANS:I = 0x3004300

.field private static final blacklist PREFETCHER_FRAME_ID:J = -0x1L

.field private static final blacklist RESCUE_COUNT_DOWN_THRESHOLD:I = 0x1

.field private static final blacklist RESCUE_TO_NEXT_FRAME:Z = true

.field private static final blacklist RUNING_CHECK_STATUS_DEFAULT:I = 0x1

.field private static final blacklist RUNING_CHECK_STATUS_EXCUTED:I = 0x3

.field private static final blacklist RUNING_CHECK_STATUS_WAITING:I = 0x2

.field private static blacklist mDelayStopHWUIHintTime:J

.field private static blacklist mFrameIntervalTime:F

.field private static blacklist mFrameStep:I

.field private static blacklist mInstance:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;

.field private static blacklist mIsAnimationStepEnd:Z

.field private static blacklist mIsScrolling:Z

.field private static blacklist mIsTraversalStepEnd:Z

.field private static blacklist mLimitVsyncTime:F

.field private static final blacklist mRunningCheck:Ljava/lang/Runnable;

.field private static blacklist mRunningCheckMsgStatus:I


# instance fields
.field private final blacklist RESCUE_DOFRAME_TIMEOUT_OUT_MS:J

.field private final blacklist RESCUE_WAIT_VSYNC_TIMEOUT_OUT_MS:J

.field private final blacklist SBE_RESUCE_MODE_END:I

.field private final blacklist SBE_RESUCE_MODE_START:I

.field private final blacklist SBE_RESUCE_MODE_TO_QUEUE_END:I

.field private blacklist mCurFrameId:J

.field private blacklist mCurFrameRescueMode:I

.field private blacklist mCurFrameStartTimeNanos:J

.field private blacklist mDisplayEventReceiver:Landroid/view/DisplayEventReceiver;

.field private blacklist mFrameHintMask:I

.field private blacklist mHasNextFrame:Z

.field private blacklist mLastFrameEndFrameId:J

.field private blacklist mLastFrameEndVsyncWakeupTimeNanos:J

.field private blacklist mLastVsyncTimeNanos:J

.field private blacklist mMainHandler:Landroid/os/Handler;

.field private blacklist mMsgCheckTime:J

.field private blacklist mRenderThreadTid:I

.field private blacklist mRescueCheckAgain:Z

.field private blacklist mRescueDoFrame:Z

.field private blacklist mRescueNextFrame:Z

.field private volatile blacklist mRescueRunning:Z

.field private blacklist mRescueStrength:I

.field private blacklist mRescueStrengthWhenHint:I

.field private blacklist mRescueWhenWaitNextVsync:Z

.field private blacklist mRescuingFrameId:J

.field private blacklist mScrollingFramePrefetcher:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

.field private blacklist mTouchEventListener:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;

.field private blacklist mTouchRescueCheckPointOffset:F

.field private blacklist mUnlockPowerHandle:I

.field private volatile blacklist mUpdateFrameId:Z

.field private blacklist mUpdateStrength:Z

.field private blacklist mVsyncFrameId:J

.field private blacklist mVsyncTimeNanos:J

.field private volatile blacklist mWaitNextVsync:Z


# direct methods
.method static bridge synthetic blacklist -$$Nest$monTouchEventInternal(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;Landroid/view/MotionEvent;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->onTouchEventInternal(Landroid/view/MotionEvent;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monVsyncInternal(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;JJ)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->onVsyncInternal(JJ)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetmInstance()Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;
    .registers 1

    sget-object v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mInstance:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfputmRunningCheckMsgStatus(I)V
    .registers 1

    sput p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRunningCheckMsgStatus:I

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 76
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isEnableFrameRescue()Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->ENBALE_FRAME_RESCUE:Z

    .line 77
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->LOCK:Ljava/lang/Object;

    .line 79
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mInstance:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;

    .line 114
    const/4 v0, 0x0

    sput v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameIntervalTime:F

    .line 115
    sput v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mLimitVsyncTime:F

    .line 116
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mDelayStopHWUIHintTime:J

    .line 117
    const/4 v0, -0x1

    sput v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameStep:I

    .line 118
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mIsAnimationStepEnd:Z

    .line 119
    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mIsTraversalStepEnd:Z

    .line 120
    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mIsScrolling:Z

    .line 156
    const/4 v0, 0x1

    sput v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRunningCheckMsgStatus:I

    .line 157
    new-instance v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2$1;

    invoke-direct {v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2$1;-><init>()V

    sput-object v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRunningCheck:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 11

    .line 237
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;-><init>()V

    .line 101
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->SBE_RESUCE_MODE_END:I

    .line 102
    const/4 v1, 0x1

    iput v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->SBE_RESUCE_MODE_START:I

    .line 103
    const/4 v2, 0x2

    iput v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->SBE_RESUCE_MODE_TO_QUEUE_END:I

    .line 104
    iput v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCurFrameRescueMode:I

    .line 106
    const/4 v3, 0x3

    iput v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameHintMask:I

    .line 108
    const/16 v3, 0x32

    iput v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueStrength:I

    .line 109
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mUpdateStrength:Z

    .line 110
    const/4 v3, -0x1

    iput v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueStrengthWhenHint:I

    .line 112
    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mUnlockPowerHandle:I

    .line 123
    iput v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRenderThreadTid:I

    .line 125
    const/4 v3, 0x0

    iput-object v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mDisplayEventReceiver:Landroid/view/DisplayEventReceiver;

    .line 126
    iput-object v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mScrollingFramePrefetcher:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    .line 130
    const-wide/16 v4, 0x46

    iput-wide v4, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->RESCUE_DOFRAME_TIMEOUT_OUT_MS:J

    .line 131
    const-wide/16 v4, 0x32

    iput-wide v4, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->RESCUE_WAIT_VSYNC_TIMEOUT_OUT_MS:J

    .line 132
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueDoFrame:Z

    .line 133
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueNextFrame:Z

    .line 134
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueWhenWaitNextVsync:Z

    .line 135
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueRunning:Z

    .line 136
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mUpdateFrameId:Z

    .line 137
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mWaitNextVsync:Z

    .line 138
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueCheckAgain:Z

    .line 139
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mHasNextFrame:Z

    .line 140
    const-wide/16 v4, -0x1

    iput-wide v4, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCurFrameStartTimeNanos:J

    .line 141
    const-wide/32 v6, -0x80000000

    iput-wide v6, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCurFrameId:J

    .line 142
    iput-wide v6, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mLastFrameEndFrameId:J

    .line 143
    iput-wide v4, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mLastFrameEndVsyncWakeupTimeNanos:J

    .line 144
    iput-wide v6, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescuingFrameId:J

    .line 145
    iput-object v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mMainHandler:Landroid/os/Handler;

    .line 146
    const-wide v8, 0x7fffffffffffffffL

    iput-wide v8, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mMsgCheckTime:J

    .line 149
    iput-wide v6, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mVsyncFrameId:J

    .line 150
    iput-wide v4, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mVsyncTimeNanos:J

    .line 151
    iput-wide v4, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mLastVsyncTimeNanos:J

    .line 167
    const v0, 0x3d4ccccd    # 0.05f

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mTouchRescueCheckPointOffset:F

    .line 168
    iput-object v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mTouchEventListener:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;

    .line 238
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    if-gt v0, v2, :cond_69

    .line 239
    iput v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameHintMask:I

    goto :goto_8b

    .line 241
    :cond_69
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/Config;->preRunningRescue:Z

    if-eqz v0, :cond_77

    .line 242
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Handler;->createAsync(Landroid/os/Looper;)Landroid/os/Handler;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mMainHandler:Landroid/os/Handler;

    .line 245
    :cond_77
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->ENBALE_FRAME_RESCUE:Z

    if-eqz v0, :cond_8b

    .line 248
    new-instance v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2$2;

    invoke-direct {v0, p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2$2;-><init>(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;)V

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mTouchEventListener:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;

    .line 254
    invoke-static {}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->getInstance()Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mTouchEventListener:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->registerTouchEventListener(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;)V

    .line 257
    :cond_8b
    :goto_8b
    return-void
.end method

.method private blacklist adjustCheckTime(FF)F
    .registers 6
    .param p1, "defaultCheckTime"    # F
    .param p2, "offset"    # F

    .line 682
    const v0, 0x49742400    # 1000000.0f

    mul-float v1, p1, v0

    sub-float/2addr v1, p2

    div-float/2addr v1, v0

    .line 683
    .local v1, "checkTime":F
    const/4 v0, 0x0

    cmpl-float v2, v1, v0

    if-lez v2, :cond_d

    move v0, v1

    :cond_d
    return v0
.end method

.method private blacklist clearRescueInfo()V
    .registers 3

    .line 803
    const-wide/32 v0, -0x80000000

    iput-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescuingFrameId:J

    .line 804
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueWhenWaitNextVsync:Z

    .line 805
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueDoFrame:Z

    .line 806
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueNextFrame:Z

    .line 807
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->removeMessages(I)V

    .line 808
    return-void
.end method

.method private blacklist dleayStopHwuiHint()V
    .registers 3

    .line 442
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mListenFrameHint:Z

    if-nez v0, :cond_a

    .line 443
    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameHintMask:I

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->updateFrameTask(IZ)V

    .line 445
    :cond_a
    return-void
.end method

.method private blacklist doSBERescue(Ljava/lang/String;)V
    .registers 9
    .param p1, "tagMsg"    # Ljava/lang/String;

    .line 771
    iget-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCurFrameId:J

    .line 773
    .local v0, "frameId":J
    const-wide/32 v2, -0x80000000

    cmp-long v2, v0, v2

    if-nez v2, :cond_15

    sget v2, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameStep:I

    if-eqz v2, :cond_15

    .line 774
    const-string v2, "FramePolicy"

    const-string v3, "do not rescue beacause frameID=DEFAULT_FRAME_ID"

    invoke-static {v2, v3}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 775
    return-void

    .line 777
    :cond_15
    iput-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescuingFrameId:J

    .line 778
    iget-boolean v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mUpdateStrength:Z

    if-eqz v2, :cond_39

    .line 779
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mUpdateStrength:Z

    .line 780
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "change to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueStrength:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v3, 0x3004300

    invoke-direct {p0, v3, v2}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->powerHintForRender(ILjava/lang/String;)V

    .line 782
    :cond_39
    const/4 v2, 0x1

    iput v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCurFrameRescueMode:I

    .line 783
    const/4 v3, 0x2

    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v4

    if-ge v3, v4, :cond_4d

    iget-wide v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescuingFrameId:J

    const-wide/16 v5, -0x1

    cmp-long v3, v3, v5

    if-nez v3, :cond_4d

    .line 785
    iput-boolean v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueNextFrame:Z

    .line 787
    :cond_4d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " curStep="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v3, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameStep:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " mode="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCurFrameRescueMode:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v3, 0x203ca00

    invoke-direct {p0, v3, v2}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->powerHintForRender(ILjava/lang/String;)V

    .line 789
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    const/4 v3, 0x6

    invoke-virtual {v2, v3}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->removeMessages(I)V

    .line 790
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    .line 791
    iget-boolean v4, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueWhenWaitNextVsync:Z

    if-eqz v4, :cond_87

    .line 792
    const-wide/16 v4, 0x32

    goto :goto_89

    :cond_87
    const-wide/16 v4, 0x46

    .line 790
    :goto_89
    invoke-virtual {v2, v3, v4, v5}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->sendEmptyMessageDelayed(IJ)Z

    .line 793
    return-void
.end method

.method private blacklist drawFrameDelayTime()D
    .registers 8

    .line 898
    sget v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameIntervalTime:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_a

    .line 899
    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    return-wide v0

    .line 901
    :cond_a
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Util;->getRefreshRate()F

    move-result v0

    .line 902
    .local v0, "refreshRate":F
    sget v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameIntervalTime:F

    float-to-double v1, v1

    float-to-double v3, v0

    const-wide v5, 0x3fb999999999999aL    # 0.1

    mul-double/2addr v3, v5

    mul-double/2addr v1, v3

    .line 903
    .local v1, "delayCheckTime":D
    return-wide v1
.end method

.method public static blacklist getInstance()Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;
    .registers 2

    .line 226
    sget-object v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mInstance:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;

    if-nez v0, :cond_17

    .line 227
    sget-object v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 228
    :try_start_7
    sget-object v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mInstance:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;

    if-nez v1, :cond_12

    .line 229
    new-instance v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;

    invoke-direct {v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;-><init>()V

    sput-object v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mInstance:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;

    .line 231
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 233
    :cond_17
    :goto_17
    sget-object v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mInstance:Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;

    return-object v0
.end method

.method private blacklist getRenderThreadTid()I
    .registers 3

    .line 907
    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRenderThreadTid:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_f

    .line 908
    invoke-static {}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getInstance()Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getRenderThreadTid()I

    move-result v0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRenderThreadTid:I

    .line 910
    :cond_f
    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRenderThreadTid:I

    return v0
.end method

.method private blacklist halfVsyncRescueCheck()V
    .registers 5

    .line 694
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_36

    .line 695
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "halfVsyncRescueCheck="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameStep:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " frame="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCurFrameId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueRunning:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FramePolicy"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBeginAndLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 698
    :cond_36
    sget v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameStep:I

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_84

    goto :goto_7f

    .line 721
    :pswitch_3d
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mIsAnimationStepEnd:Z

    if-nez v0, :cond_7f

    .line 722
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueDoFrame:Z

    .line 723
    const-string v0, "animation end"

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->doSBERescue(Ljava/lang/String;)V

    goto :goto_7f

    .line 700
    :pswitch_49
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueWhenWaitNextVsync:Z

    .line 701
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    const/4 v1, 0x2

    if-le v0, v1, :cond_5a

    .line 702
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getLastFrameCapacity()I

    move-result v0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueStrengthWhenHint:I

    .line 704
    :cond_5a
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueRunning:Z

    if-eqz v0, :cond_76

    .line 706
    iget-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCurFrameId:J

    const-wide/32 v2, -0x80000000

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-nez v0, :cond_6e

    .line 707
    const-string v0, "rescue running"

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->doSBERescue(Ljava/lang/String;)V

    goto :goto_73

    .line 709
    :cond_6e
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->rescueCheckAgain()V

    .line 710
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueWhenWaitNextVsync:Z

    .line 712
    :goto_73
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueRunning:Z

    goto :goto_7b

    .line 714
    :cond_76
    const-string v0, "waiting vsync"

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->doSBERescue(Ljava/lang/String;)V

    .line 716
    :goto_7b
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueStrengthWhenHint:I

    .line 717
    nop

    .line 729
    :cond_7f
    :goto_7f
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 730
    return-void

    nop

    :pswitch_data_84
    .packed-switch 0x0
        :pswitch_49
        :pswitch_3d
        :pswitch_3d
        :pswitch_3d
    .end packed-switch
.end method

.method private blacklist initialRescueStrengthOnce(F)V
    .registers 5
    .param p1, "refreshRate"    # F

    .line 811
    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueStrength:I

    .line 812
    .local v0, "old":I
    iget v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueStrength:I

    .line 814
    .local v1, "result":I
    const/high16 v2, 0x42820000    # 65.0f

    cmpg-float v2, p1, v2

    if-gtz v2, :cond_d

    .line 815
    const/16 v1, 0x32

    goto :goto_15

    .line 816
    :cond_d
    const/high16 v2, 0x42be0000    # 95.0f

    cmpg-float v2, p1, v2

    if-gez v2, :cond_15

    .line 817
    const/16 v1, 0x32

    .line 819
    :cond_15
    :goto_15
    if-eq v1, v0, :cond_1c

    .line 820
    iput v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueStrength:I

    .line 821
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mUpdateStrength:Z

    .line 823
    :cond_1c
    return-void
.end method

.method private blacklist invalidVsync(J)Z
    .registers 5
    .param p1, "vsyncWakeupTimeNanos"    # J

    .line 603
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_e

    iget-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mLastFrameEndVsyncWakeupTimeNanos:J

    cmp-long v0, p1, v0

    if-gtz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method private blacklist mappingStepForDoFrame(I)I
    .registers 3
    .param p1, "step"    # I

    .line 481
    packed-switch p1, :pswitch_data_c

    .line 489
    :pswitch_3
    const/4 v0, -0x1

    return v0

    .line 487
    :pswitch_5
    const/4 v0, 0x4

    return v0

    .line 485
    :pswitch_7
    const/4 v0, 0x3

    return v0

    .line 483
    :pswitch_9
    const/4 v0, 0x2

    return v0

    nop

    :pswitch_data_c
    .packed-switch 0x0
        :pswitch_9
        :pswitch_7
        :pswitch_3
        :pswitch_5
    .end packed-switch
.end method

.method private blacklist onDoFrameBegin(J)V
    .registers 7
    .param p1, "frameId"    # J

    .line 329
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_1a

    .line 330
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDoFrameBegin="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBegin(Ljava/lang/String;)V

    .line 333
    :cond_1a
    invoke-static {}, Landroid/os/SystemClock;->uptimeNanos()J

    move-result-wide v0

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->updateBasicFrameInfo(JJ)V

    .line 334
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->setFrameStep(I)V

    .line 335
    const-wide/32 v1, -0x80000000

    iput-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescuingFrameId:J

    .line 336
    sget-boolean v1, Lcom/mediatek/boostfwk/utils/Config;->preRunningRescue:Z

    const/4 v2, 0x2

    if-eqz v1, :cond_4c

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mMainHandler:Landroid/os/Handler;

    if-eqz v1, :cond_4c

    .line 338
    sget v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRunningCheckMsgStatus:I

    if-ne v1, v2, :cond_43

    .line 339
    const-string v1, "remove check "

    invoke-static {v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 340
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mMainHandler:Landroid/os/Handler;

    sget-object v3, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRunningCheck:Ljava/lang/Runnable;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 342
    :cond_43
    sput v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRunningCheckMsgStatus:I

    .line 343
    const-wide v0, 0x7fffffffffffffffL

    iput-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mMsgCheckTime:J

    .line 345
    :cond_4c
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    if-lt v2, v0, :cond_55

    .line 346
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueDoFrame:Z

    .line 348
    :cond_55
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueWhenWaitNextVsync:Z

    if-nez v0, :cond_61

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueNextFrame:Z

    if-eqz v0, :cond_77

    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mDisableFrameRescue:Z

    if-nez v0, :cond_77

    .line 349
    :cond_61
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    if-ge v2, v0, :cond_6b

    .line 351
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->updateRescueFrameId()V

    goto :goto_77

    .line 353
    :cond_6b
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    const/4 v2, 0x7

    invoke-virtual {v1, v2}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    .line 357
    :cond_77
    :goto_77
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 358
    return-void
.end method

.method private blacklist onDoFrameEnd(J)V
    .registers 14
    .param p1, "vsyncWakeUpTime"    # J

    .line 361
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_1c

    .line 362
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDoFrameEnd="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCurFrameId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBegin(Ljava/lang/String;)V

    .line 364
    :cond_1c
    const/4 v0, -0x1

    sput v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameStep:I

    .line 365
    iget-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCurFrameId:J

    iput-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mLastFrameEndFrameId:J

    .line 366
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_2b

    .line 368
    iput-wide p1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mLastFrameEndVsyncWakeupTimeNanos:J

    .line 370
    :cond_2b
    iget-wide v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCurFrameStartTimeNanos:J

    .line 371
    .local v2, "curFrameStartTimeNanos":J
    const-wide/32 v4, -0x80000000

    const-wide/16 v6, -0x1

    invoke-direct {p0, v4, v5, v6, v7}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->updateBasicFrameInfo(JJ)V

    .line 373
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v4

    const/4 v5, 0x2

    if-lt v5, v4, :cond_4e

    iget-wide v8, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mLastFrameEndFrameId:J

    cmp-long v4, v8, v6

    if-eqz v4, :cond_4e

    .line 375
    iget-object v4, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    const/4 v6, 0x3

    invoke-virtual {v4, v6}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->removeMessages(I)V

    .line 376
    iget-object v4, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    const/4 v6, 0x5

    invoke-virtual {v4, v6}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->removeMessages(I)V

    .line 379
    :cond_4e
    sget-boolean v4, Lcom/mediatek/boostfwk/utils/Config;->preRunningRescue:Z

    const/4 v6, 0x1

    if-eqz v4, :cond_bd

    iget-object v4, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mMainHandler:Landroid/os/Handler;

    if-eqz v4, :cond_bd

    .line 380
    invoke-static {}, Landroid/os/SystemClock;->uptimeNanos()J

    move-result-wide v7

    sub-long/2addr v7, v2

    .line 381
    .local v7, "frameTime":J
    sget-boolean v4, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v4, :cond_82

    .line 382
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Check should post check "

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v9, " "

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget v9, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameIntervalTime:F

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 385
    :cond_82
    cmp-long v0, v7, v0

    if-lez v0, :cond_b4

    long-to-float v0, v7

    sget v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameIntervalTime:F

    const v4, 0x49742400    # 1000000.0f

    mul-float/2addr v1, v4

    cmpg-float v0, v0, v1

    if-gez v0, :cond_b4

    .line 386
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mMainHandler:Landroid/os/Handler;

    sget-object v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRunningCheck:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 387
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mMainHandler:Landroid/os/Handler;

    sget-object v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRunningCheck:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result v0

    .line 388
    .local v0, "added":Z
    sput v5, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRunningCheckMsgStatus:I

    .line 389
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    iput-wide v9, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mMsgCheckTime:J

    .line 390
    sget-boolean v1, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v1, :cond_b3

    if-eqz v0, :cond_b3

    .line 391
    const-string v1, "post check "

    invoke-static {v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 393
    .end local v0    # "added":Z
    :cond_b3
    goto :goto_bd

    .line 394
    :cond_b4
    sput v6, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRunningCheckMsgStatus:I

    .line 395
    const-wide v0, 0x7fffffffffffffffL

    iput-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mMsgCheckTime:J

    .line 399
    .end local v7    # "frameTime":J
    :cond_bd
    :goto_bd
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    const/4 v1, 0x0

    if-ge v5, v0, :cond_ee

    .line 400
    sput-boolean v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mIsAnimationStepEnd:Z

    .line 402
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mIsTraversalStepEnd:Z

    if-nez v0, :cond_d8

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueDoFrame:Z

    if-nez v0, :cond_d2

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueWhenWaitNextVsync:Z

    if-eqz v0, :cond_d8

    .line 405
    :cond_d2
    const-string v0, "frame end-no draw"

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->shutdownSBERescue(Ljava/lang/String;)V

    goto :goto_e1

    .line 406
    :cond_d8
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueWhenWaitNextVsync:Z

    if-eqz v0, :cond_e1

    .line 411
    const-string v0, "do not update frame id"

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->shutdownSBERescue(Ljava/lang/String;)V

    .line 414
    :cond_e1
    :goto_e1
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueWhenWaitNextVsync:Z

    .line 415
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueDoFrame:Z

    .line 416
    sput-boolean v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mIsTraversalStepEnd:Z

    .line 418
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mDisableFrameRescue:Z

    if-nez v0, :cond_10a

    .line 419
    sput-boolean v6, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mListenFrameHint:Z

    goto :goto_10a

    .line 422
    :cond_ee
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    iget-object v4, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    .line 423
    invoke-virtual {v4, v5}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v4

    .line 422
    invoke-virtual {v0, v4}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    .line 425
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mWaitNextVsync:Z

    .line 426
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mHasNextFrame:Z

    if-eqz v0, :cond_108

    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mDisableFrameRescue:Z

    if-nez v0, :cond_108

    .line 427
    invoke-virtual {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->requestVsync()V

    .line 428
    sput-boolean v6, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mListenFrameHint:Z

    .line 430
    :cond_108
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mHasNextFrame:Z

    .line 432
    :cond_10a
    :goto_10a
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mDisableFrameRescue:Z

    if-eqz v0, :cond_119

    .line 433
    sput-boolean v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mListenFrameHint:Z

    .line 434
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    const/16 v1, 0x9

    sget-wide v4, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mDelayStopHWUIHintTime:J

    invoke-virtual {v0, v1, v4, v5}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->sendEmptyMessageDelayed(IJ)Z

    .line 437
    :cond_119
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 438
    return-void
.end method

.method private blacklist onDoFrameEndInternal(J)V
    .registers 5
    .param p1, "frameId"    # J

    .line 548
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_1a

    .line 549
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDoFrameEndInternal frameId= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBegin(Ljava/lang/String;)V

    .line 551
    :cond_1a
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mIsAnimationStepEnd:Z

    .line 553
    sget-boolean v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mIsTraversalStepEnd:Z

    if-nez v1, :cond_2e

    iget-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueDoFrame:Z

    if-nez v1, :cond_29

    iget-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueWhenWaitNextVsync:Z

    if-eqz v1, :cond_2e

    .line 556
    :cond_29
    const-string v1, "frame end-no draw"

    invoke-direct {p0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->shutdownSBERescue(Ljava/lang/String;)V

    .line 559
    :cond_2e
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueWhenWaitNextVsync:Z

    .line 560
    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mIsTraversalStepEnd:Z

    .line 562
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 563
    return-void
.end method

.method private blacklist onTouchEventInternal(Landroid/view/MotionEvent;)V
    .registers 4
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 260
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCoreServiceReady:Z

    if-eqz v0, :cond_3d

    if-eqz p1, :cond_3d

    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCheckPoint:F

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v0, v0, v1

    if-nez v0, :cond_3d

    .line 264
    invoke-static {}, Lcom/mediatek/boostfwk/info/ScrollState;->getRefreshRate()F

    move-result v0

    const/high16 v1, 0x42b40000    # 90.0f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_19

    goto :goto_3d

    .line 272
    :cond_19
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_3e

    :pswitch_21
    goto :goto_3c

    .line 280
    :pswitch_22
    sget v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameIntervalTime:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_3c

    .line 281
    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCheckPoint:F

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->updateLimitVsyncTime(F)V

    goto :goto_3c

    .line 274
    :pswitch_2e
    sget v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameIntervalTime:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_3c

    .line 275
    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCheckPoint:F

    iget v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mTouchRescueCheckPointOffset:F

    sub-float/2addr v0, v1

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->updateLimitVsyncTime(F)V

    .line 287
    :cond_3c
    :goto_3c
    return-void

    .line 265
    :cond_3d
    :goto_3d
    return-void

    :pswitch_data_3e
    .packed-switch 0x0
        :pswitch_2e
        :pswitch_22
        :pswitch_21
        :pswitch_22
    .end packed-switch
.end method

.method private blacklist onVsyncInternal(JJ)V
    .registers 7
    .param p1, "frameId"    # J
    .param p3, "vsyncWakeupTimeNanos"    # J

    .line 577
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mWaitNextVsync:Z

    if-nez v0, :cond_e

    .line 578
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_d

    .line 579
    const-string v0, "this vsync is later than doframe, the doframe is end"

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 581
    :cond_d
    return-void

    .line 583
    :cond_e
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_34

    .line 584
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onVsyncInternal frameId= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameStep:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBegin(Ljava/lang/String;)V

    .line 586
    :cond_34
    iput-wide p1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mVsyncFrameId:J

    .line 587
    invoke-static {}, Landroid/os/SystemClock;->uptimeNanos()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mVsyncTimeNanos:J

    .line 589
    sget v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameStep:I

    const/4 v1, 0x0

    if-eqz v0, :cond_47

    .line 590
    invoke-direct {p0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->setFrameStep(I)V

    .line 591
    invoke-direct {p0, p3, p4}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->rescueCheck(J)V

    .line 593
    :cond_47
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mWaitNextVsync:Z

    .line 594
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 595
    return-void
.end method

.method private blacklist oneVsyncRescueCheck()V
    .registers 4

    .line 733
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueDoFrame:Z

    const/4 v1, 0x4

    const/4 v2, 0x1

    if-nez v0, :cond_18

    sget v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameStep:I

    if-ne v0, v1, :cond_18

    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mIsTraversalStepEnd:Z

    if-nez v0, :cond_18

    .line 735
    iput-boolean v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueDoFrame:Z

    .line 736
    const-string v0, "traversal over vsync"

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->doSBERescue(Ljava/lang/String;)V

    .line 737
    iput-boolean v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueNextFrame:Z

    goto :goto_27

    .line 738
    :cond_18
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueDoFrame:Z

    if-eqz v0, :cond_27

    sget v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameStep:I

    if-gt v0, v1, :cond_27

    sget v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameStep:I

    const/4 v1, -0x1

    if-le v0, v1, :cond_27

    .line 742
    iput-boolean v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueNextFrame:Z

    .line 745
    :cond_27
    :goto_27
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_69

    .line 746
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "oneVsyncRescueCheck mFrameStep="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameStep:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mRescueNextFrame="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueNextFrame:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mRescueDoFrame="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueDoFrame:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " frameId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCurFrameId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FramePolicy"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 750
    :cond_69
    return-void
.end method

.method private blacklist perfLockAcquire([I)V
    .registers 5
    .param p1, "resList"    # [I

    .line 914
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    if-eqz v0, :cond_16

    .line 915
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    iget v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mPowerHandle:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p1}, Lcom/mediatek/powerhalmgr/PowerHalMgr;->perfLockAcquire(II[I)I

    move-result v0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mPowerHandle:I

    .line 916
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    iget v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mPowerHandle:I

    invoke-virtual {v0, v1}, Lcom/mediatek/powerhalmgr/PowerHalMgr;->perfLockRelease(I)V

    .line 918
    :cond_16
    return-void
.end method

.method private blacklist perfLockAcquireUnlock([I)V
    .registers 5
    .param p1, "resList"    # [I

    .line 921
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    if-eqz v0, :cond_f

    .line 922
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    iget v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mUnlockPowerHandle:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p1}, Lcom/mediatek/powerhalmgr/PowerHalMgr;->perfLockAcquire(II[I)I

    move-result v0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mUnlockPowerHandle:I

    .line 924
    :cond_f
    return-void
.end method

.method private blacklist powerHintForRender(ILjava/lang/String;)V
    .registers 14
    .param p1, "cmd"    # I
    .param p2, "tagMsg"    # Ljava/lang/String;

    .line 832
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->getRenderThreadTid()I

    move-result v6

    .line 833
    .local v6, "renderThreadTid":I
    const/high16 v0, -0x80000000

    const-string v1, "FramePolicy"

    if-ne v6, v0, :cond_2e

    .line 834
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->clearRescueInfo()V

    .line 835
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_2d

    .line 836
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCurFrameId:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "cancel rescue: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 838
    :cond_2d
    return-void

    .line 840
    :cond_2e
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_6a

    .line 841
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hint for ["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "] renderId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " frameId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescuingFrameId:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " strength="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueStrengthWhenHint:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBeginAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 844
    :cond_6a
    const/4 v0, 0x1

    sparse-switch p1, :sswitch_data_13e

    .line 889
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_13a

    .line 890
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "not surpport for cmd = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_13a

    .line 880
    :sswitch_8a
    const v0, 0x3004300

    iget v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueStrength:I

    filled-new-array {v0, v1}, [I

    move-result-object v0

    .line 881
    .local v0, "enhance":[I
    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->perfLockAcquireUnlock([I)V

    .line 882
    goto/16 :goto_13a

    .line 846
    .end local v0    # "enhance":[I
    :sswitch_98
    iget-wide v7, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescuingFrameId:J

    .line 847
    .local v7, "rescueFrameId":J
    const-wide/32 v1, -0x80000000

    cmp-long v3, v7, v1

    if-eqz v3, :cond_d7

    const-wide/16 v3, -0x1

    cmp-long v5, v7, v3

    if-nez v5, :cond_d7

    iget-wide v9, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCurFrameId:J

    cmp-long v3, v9, v3

    if-eqz v3, :cond_d7

    iget-wide v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mLastFrameEndFrameId:J

    cmp-long v3, v7, v3

    if-gtz v3, :cond_d7

    iget v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCurFrameRescueMode:I

    if-ne v3, v0, :cond_d7

    .line 855
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->clearRescueInfo()V

    .line 856
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_13a

    .line 857
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "do not rescue frameEndFrameId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mLastFrameEndFrameId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    goto :goto_13a

    .line 861
    :cond_d7
    iget-wide v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCurFrameId:J

    cmp-long v0, v3, v1

    if-eqz v0, :cond_10b

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueRunning:Z

    if-eqz v0, :cond_10b

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mUpdateFrameId:Z

    if-nez v0, :cond_10b

    .line 864
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->clearRescueInfo()V

    .line 865
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_104

    .line 866
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "do not rescue running mCurFrameId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCurFrameId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 868
    :cond_104
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueRunning:Z

    .line 869
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->rescueCheckAgain()V

    .line 870
    goto :goto_13a

    .line 872
    :cond_10b
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    const/4 v1, 0x2

    if-le v0, v1, :cond_115

    .line 873
    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueStrengthWhenHint:I

    goto :goto_117

    :cond_115
    const/16 v0, 0x32

    :goto_117
    move v3, v0

    .line 875
    .local v3, "strength":I
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    iget v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCurFrameRescueMode:I

    .line 877
    const-wide/16 v4, 0x0

    cmp-long v1, v7, v4

    if-gez v1, :cond_125

    const-wide/16 v4, 0x1

    goto :goto_126

    :cond_125
    move-wide v4, v7

    .line 875
    :goto_126
    move v1, v6

    invoke-virtual/range {v0 .. v5}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mtkNotifySbeRescue(IIIJ)V

    .line 878
    goto :goto_13a

    .line 884
    .end local v3    # "strength":I
    .end local v7    # "rescueFrameId":J
    :sswitch_12b
    filled-new-array {p1, v6}, [I

    move-result-object v1

    .line 885
    .local v1, "perf_lock_rsc":[I
    invoke-direct {p0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->perfLockAcquire([I)V

    .line 886
    invoke-static {}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->getInstance()Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->disableMTKScrollingPolicy(Z)V

    .line 887
    nop

    .line 894
    .end local v1    # "perf_lock_rsc":[I
    :cond_13a
    :goto_13a
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 895
    return-void

    :sswitch_data_13e
    .sparse-switch
        0x2004200 -> :sswitch_12b
        0x203ca00 -> :sswitch_98
        0x3004300 -> :sswitch_8a
    .end sparse-switch
.end method

.method private blacklist requestVsyncInternal()V
    .registers 4

    .line 566
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_1c

    .line 567
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "requestVsyncInternal frameId= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCurFrameId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBegin(Ljava/lang/String;)V

    .line 569
    :cond_1c
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mDisplayEventReceiver:Landroid/view/DisplayEventReceiver;

    if-eqz v0, :cond_28

    .line 570
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mDisplayEventReceiver:Landroid/view/DisplayEventReceiver;

    invoke-virtual {v0}, Landroid/view/DisplayEventReceiver;->scheduleVsync()V

    .line 571
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mWaitNextVsync:Z

    .line 573
    :cond_28
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 574
    return-void
.end method

.method private blacklist rescueCheck(J)V
    .registers 23
    .param p1, "vsyncWakeupTimeNanos"    # J

    .line 608
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    sget-boolean v3, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mDisableFrameRescue:Z

    const-string v4, "FramePolicy"

    if-nez v3, :cond_133

    .line 609
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v3

    const/4 v5, 0x2

    if-le v3, v5, :cond_21

    .line 610
    invoke-direct/range {p0 .. p2}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->invalidVsync(J)Z

    move-result v3

    if-nez v3, :cond_133

    iget-boolean v3, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueDoFrame:Z

    if-nez v3, :cond_133

    iget-boolean v3, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueWhenWaitNextVsync:Z

    if-eqz v3, :cond_21

    goto/16 :goto_133

    .line 621
    :cond_21
    sget-boolean v3, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v3, :cond_6d

    .line 622
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "rescueCheck frameId= "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v6, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCurFrameId:J

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " vsyncTime="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v6, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mVsyncTimeNanos:J

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " frameStartTime="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v6, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCurFrameStartTimeNanos:J

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " runningCheck="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget v6, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRunningCheckMsgStatus:I

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v6, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueRunning:Z

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBegin(Ljava/lang/String;)V

    .line 626
    :cond_6d
    iput-wide v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mLastVsyncTimeNanos:J

    .line 628
    iget-wide v6, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mVsyncTimeNanos:J

    .line 629
    .local v6, "vsyncTimeNanos":J
    iget-wide v8, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCurFrameStartTimeNanos:J

    .line 630
    .local v8, "curFrameStartTimeNanos":J
    const-wide/16 v10, 0x0

    .line 631
    .local v10, "frameOffset":J
    sget v3, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mLimitVsyncTime:F

    .line 632
    .local v3, "halfCheckTime":F
    sget v12, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameIntervalTime:F

    .line 634
    .local v12, "oneVsyncCheckTime":F
    const-wide/16 v13, 0x0

    cmp-long v15, v8, v13

    if-lez v15, :cond_93

    sub-long v15, v6, v8

    move-wide v10, v15

    const-wide/32 v17, 0x7a120

    cmp-long v15, v15, v17

    if-lez v15, :cond_93

    .line 638
    long-to-float v15, v10

    invoke-direct {v0, v3, v15}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->adjustCheckTime(FF)F

    move-result v3

    .line 639
    long-to-float v15, v10

    invoke-direct {v0, v12, v15}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->adjustCheckTime(FF)F

    move-result v12

    .line 642
    :cond_93
    const/4 v15, 0x0

    iput-boolean v15, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueRunning:Z

    .line 643
    sget-boolean v15, Lcom/mediatek/boostfwk/utils/Config;->preRunningRescue:Z

    if-eqz v15, :cond_ce

    move-wide/from16 v16, v6

    .end local v6    # "vsyncTimeNanos":J
    .local v16, "vsyncTimeNanos":J
    iget-wide v5, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCurFrameId:J

    const-wide/32 v18, -0x80000000

    cmp-long v5, v5, v18

    if-eqz v5, :cond_b1

    iget-wide v5, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCurFrameId:J

    cmp-long v5, v5, v13

    if-gez v5, :cond_d0

    iget-wide v5, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCurFrameId:J

    cmp-long v5, v5, v18

    if-eqz v5, :cond_d0

    :cond_b1
    sget v5, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRunningCheckMsgStatus:I

    const/4 v6, 0x2

    if-ne v5, v6, :cond_d0

    .line 648
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iget-wide v13, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mMsgCheckTime:J

    sub-long/2addr v5, v13

    const-wide/16 v13, 0x1

    cmp-long v5, v5, v13

    if-ltz v5, :cond_d0

    .line 649
    const/4 v5, 0x1

    iput-boolean v5, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueRunning:Z

    .line 650
    const-wide v5, 0x7fffffffffffffffL

    iput-wide v5, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mMsgCheckTime:J

    goto :goto_d0

    .line 643
    .end local v16    # "vsyncTimeNanos":J
    .restart local v6    # "vsyncTimeNanos":J
    :cond_ce
    move-wide/from16 v16, v6

    .line 654
    .end local v6    # "vsyncTimeNanos":J
    .restart local v16    # "vsyncTimeNanos":J
    :cond_d0
    :goto_d0
    iget-object v5, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    const/4 v6, 0x6

    invoke-virtual {v5, v6}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->removeMessages(I)V

    .line 657
    iget-boolean v5, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mWaitNextVsync:Z

    if-nez v5, :cond_fc

    iget-boolean v5, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueCheckAgain:Z

    if-eqz v5, :cond_df

    goto :goto_fc

    .line 674
    :cond_df
    sget-boolean v5, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v5, :cond_12f

    .line 675
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "rescue check when mWaitNextVsync="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-boolean v6, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mWaitNextVsync:Z

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_12f

    .line 658
    :cond_fc
    :goto_fc
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v4

    const/4 v5, 0x5

    const/4 v6, 0x3

    const/4 v7, 0x2

    if-le v4, v7, :cond_10f

    .line 659
    iget-object v4, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    invoke-virtual {v4, v6}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->removeMessages(I)V

    .line 660
    iget-object v4, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    invoke-virtual {v4, v5}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->removeMessages(I)V

    .line 662
    :cond_10f
    iget-boolean v4, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueRunning:Z

    if-eqz v4, :cond_117

    .line 663
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->halfVsyncRescueCheck()V

    goto :goto_123

    .line 666
    :cond_117
    iget-object v4, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    iget-object v7, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    .line 667
    invoke-virtual {v7, v6}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v6

    float-to-long v13, v3

    .line 666
    invoke-virtual {v4, v6, v13, v14}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 671
    :goto_123
    iget-object v4, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    iget-object v6, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    .line 672
    invoke-virtual {v6, v5}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v5

    float-to-long v6, v12

    .line 671
    invoke-virtual {v4, v5, v6, v7}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 678
    :cond_12f
    :goto_12f
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 679
    return-void

    .line 612
    .end local v3    # "halfCheckTime":F
    .end local v8    # "curFrameStartTimeNanos":J
    .end local v10    # "frameOffset":J
    .end local v12    # "oneVsyncCheckTime":F
    .end local v16    # "vsyncTimeNanos":J
    :cond_133
    :goto_133
    sget-boolean v3, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v3, :cond_17d

    .line 613
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "rescue check when mDisableFrameRescue="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-boolean v5, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mDisableFrameRescue:Z

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " mRescueDoFrame="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v5, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueDoFrame:Z

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " mRescueWhenWaitNextVsync="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v5, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueWhenWaitNextVsync:Z

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " mLastVsyncWakeupTimeNanos="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v5, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mLastFrameEndVsyncWakeupTimeNanos:J

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " vsyncWakeupTimeNanos="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 619
    :cond_17d
    return-void
.end method

.method private blacklist rescueCheckAgain()V
    .registers 5

    .line 687
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueCheckAgain:Z

    .line 689
    iget-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mLastVsyncTimeNanos:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_10

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    goto :goto_12

    :cond_10
    iget-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mLastVsyncTimeNanos:J

    :goto_12
    invoke-direct {p0, v0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->rescueCheck(J)V

    .line 690
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueCheckAgain:Z

    .line 691
    return-void
.end method

.method private blacklist setFrameStep(I)V
    .registers 5
    .param p1, "step"    # I

    .line 495
    sget v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameStep:I

    if-le p1, v0, :cond_2c

    .line 496
    sput p1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameStep:I

    .line 497
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_2c

    .line 498
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "new step="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " frameId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCurFrameId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 501
    :cond_2c
    return-void
.end method

.method private blacklist shutdownSBERescue(Ljava/lang/String;)V
    .registers 4
    .param p1, "tagMsg"    # Ljava/lang/String;

    .line 796
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCurFrameRescueMode:I

    .line 797
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "shutdown "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " curStep="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameStep:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCurFrameRescueMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0x203ca00

    invoke-direct {p0, v1, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->powerHintForRender(ILjava/lang/String;)V

    .line 799
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->clearRescueInfo()V

    .line 800
    return-void
.end method

.method private blacklist updateBasicFrameInfo(JJ)V
    .registers 5
    .param p1, "curFrameId"    # J
    .param p3, "frameTimeNanos"    # J

    .line 455
    iput-wide p1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCurFrameId:J

    .line 456
    iput-wide p3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCurFrameStartTimeNanos:J

    .line 457
    return-void
.end method

.method private blacklist updateFrameTask(IZ)V
    .registers 5
    .param p1, "mask"    # I
    .param p2, "add"    # Z

    .line 448
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_1c

    .line 449
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateFrameTask mask="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FramePolicy"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 451
    :cond_1c
    invoke-static {p1, p2}, Lcom/mediatek/boostfwk/info/ActivityInfo;->updateSBEMask(IZ)I

    move-result v0

    invoke-static {v0}, Landroid/view/ThreadedRenderer;->needFrameCompleteHint(I)V

    .line 452
    return-void
.end method

.method private blacklist updateLimitVsyncTime(F)V
    .registers 6
    .param p1, "checkPoint"    # F

    .line 982
    sget v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameIntervalTime:F

    mul-float/2addr v0, p1

    float-to-double v0, v0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v0, v2

    double-to-float v0, v0

    sput v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mLimitVsyncTime:F

    .line 983
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_32

    .line 984
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "update 1/2 checkpoint:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " limit vsync time:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mLimitVsyncTime:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FramePolicy"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 987
    :cond_32
    return-void
.end method

.method private blacklist updateRescueFrameId()V
    .registers 6

    .line 753
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueWhenWaitNextVsync:Z

    const-string v1, "update frame id"

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_20

    .line 754
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueWhenWaitNextVsync:Z

    .line 755
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    const/4 v4, 0x2

    if-le v0, v4, :cond_13

    .line 756
    iput v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueStrengthWhenHint:I

    .line 758
    :cond_13
    iput-boolean v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mUpdateFrameId:Z

    .line 759
    invoke-direct {p0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->doSBERescue(Ljava/lang/String;)V

    .line 760
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mUpdateFrameId:Z

    .line 761
    iput-boolean v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueDoFrame:Z

    .line 762
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueStrengthWhenHint:I

    goto :goto_2b

    .line 763
    :cond_20
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueNextFrame:Z

    if-eqz v0, :cond_2b

    .line 764
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueNextFrame:Z

    .line 765
    invoke-direct {p0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->doSBERescue(Ljava/lang/String;)V

    .line 766
    iput-boolean v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mRescueDoFrame:Z

    .line 768
    :cond_2b
    :goto_2b
    return-void
.end method


# virtual methods
.method public blacklist doFrameHint(ZJJ)V
    .registers 8
    .param p1, "isBegin"    # Z
    .param p2, "frameId"    # J
    .param p4, "vsyncWakeUpTime"    # J

    .line 315
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCoreServiceReady:Z

    if-nez v0, :cond_5

    .line 316
    return-void

    .line 318
    :cond_5
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 319
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "vsync is begin = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " frame="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FramePolicy"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 321
    :cond_2b
    if-eqz p1, :cond_31

    .line 322
    invoke-direct {p0, p2, p3}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->onDoFrameBegin(J)V

    goto :goto_34

    .line 324
    :cond_31
    invoke-direct {p0, p4, p5}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->onDoFrameEnd(J)V

    .line 326
    :goto_34
    return-void
.end method

.method public blacklist doFrameStepHint(ZI)V
    .registers 5
    .param p1, "isBegin"    # Z
    .param p2, "step"    # I

    .line 465
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCoreServiceReady:Z

    if-nez v0, :cond_5

    .line 466
    return-void

    .line 469
    :cond_5
    if-eqz p1, :cond_f

    .line 470
    invoke-direct {p0, p2}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mappingStepForDoFrame(I)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->setFrameStep(I)V

    goto :goto_1a

    .line 472
    :cond_f
    const/4 v0, 0x1

    if-ne p2, v0, :cond_15

    .line 473
    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mIsAnimationStepEnd:Z

    goto :goto_1a

    .line 474
    :cond_15
    const/4 v1, 0x3

    if-ne p2, v1, :cond_1a

    .line 475
    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mIsTraversalStepEnd:Z

    .line 478
    :cond_1a
    :goto_1a
    return-void
.end method

.method protected blacklist handleMessageInternal(Landroid/os/Message;)V
    .registers 7
    .param p1, "msg"    # Landroid/os/Message;

    .line 190
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_38

    goto :goto_37

    .line 218
    :pswitch_6
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->dleayStopHwuiHint()V

    .line 219
    goto :goto_37

    .line 212
    :pswitch_a
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->requestVsyncInternal()V

    .line 213
    goto :goto_37

    .line 209
    :pswitch_e
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->updateRescueFrameId()V

    .line 210
    goto :goto_37

    .line 215
    :pswitch_12
    const-string v0, "time out"

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->shutdownSBERescue(Ljava/lang/String;)V

    .line 216
    goto :goto_37

    .line 206
    :pswitch_18
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->oneVsyncRescueCheck()V

    .line 207
    goto :goto_37

    .line 200
    :pswitch_1c
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v0, :cond_37

    .line 201
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2$VsyncInfo;

    .line 202
    .local v0, "info":Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2$VsyncInfo;
    iget-wide v1, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2$VsyncInfo;->frameId:J

    iget-wide v3, v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2$VsyncInfo;->vsyncWakeUpTime:J

    invoke-direct {p0, v1, v2, v3, v4}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->onVsyncInternal(JJ)V

    .line 203
    .end local v0    # "info":Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2$VsyncInfo;
    goto :goto_37

    .line 197
    :pswitch_2c
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->halfVsyncRescueCheck()V

    .line 198
    goto :goto_37

    .line 194
    :pswitch_30
    iget-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mLastFrameEndFrameId:J

    invoke-direct {p0, v0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->onDoFrameEndInternal(J)V

    .line 195
    goto :goto_37

    .line 192
    :pswitch_36
    nop

    .line 223
    :cond_37
    :goto_37
    return-void

    :pswitch_data_38
    .packed-switch 0x1
        :pswitch_36
        :pswitch_30
        :pswitch_2c
        :pswitch_1c
        :pswitch_18
        :pswitch_12
        :pswitch_e
        :pswitch_a
        :pswitch_6
    .end packed-switch
.end method

.method protected blacklist initCoreServiceInternal()V
    .registers 5

    .line 291
    invoke-static {}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getInstance()Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 292
    .local v0, "pkgName":Ljava/lang/String;
    new-instance v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2$DisplayEventReceiverImpl;

    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    .line 293
    invoke-virtual {v2}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->getLooper()Landroid/os/Looper;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2$DisplayEventReceiverImpl;-><init>(Landroid/os/Looper;I)V

    iput-object v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mDisplayEventReceiver:Landroid/view/DisplayEventReceiver;

    .line 294
    invoke-super {p0}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->initCoreServiceInternal()V

    .line 295
    return-void
.end method

.method public blacklist initLimitTime(F)Z
    .registers 5
    .param p1, "frameIntervalTime"    # F

    .line 302
    const/4 v0, 0x0

    cmpl-float v1, p1, v0

    if-lez v1, :cond_1f

    sget v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameIntervalTime:F

    cmpl-float v1, p1, v1

    if-eqz v1, :cond_1f

    .line 303
    sput p1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameIntervalTime:F

    .line 304
    iget v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCheckPoint:F

    invoke-direct {p0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->updateLimitVsyncTime(F)V

    .line 305
    const/high16 v1, 0x40a00000    # 5.0f

    mul-float/2addr v1, p1

    float-to-long v1, v1

    sput-wide v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mDelayStopHWUIHintTime:J

    .line 306
    invoke-static {}, Lcom/mediatek/boostfwk/info/ScrollState;->getRefreshRate()F

    move-result v1

    invoke-direct {p0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->initialRescueStrengthOnce(F)V

    .line 310
    :cond_1f
    sget-boolean v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->ENBALE_FRAME_RESCUE:Z

    if-eqz v1, :cond_2f

    sget-boolean v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mListenFrameHint:Z

    if-eqz v1, :cond_2f

    sget v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameIntervalTime:F

    cmpl-float v0, v1, v0

    if-eqz v0, :cond_2f

    const/4 v0, 0x1

    goto :goto_30

    :cond_2f
    const/4 v0, 0x0

    :goto_30
    return v0
.end method

.method public blacklist onAllActivityPaused(Landroid/content/Context;)V
    .registers 4
    .param p1, "c"    # Landroid/content/Context;

    .line 966
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    if-eqz v0, :cond_b

    .line 967
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    iget v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mUnlockPowerHandle:I

    invoke-virtual {v0, v1}, Lcom/mediatek/powerhalmgr/PowerHalMgr;->perfLockRelease(I)V

    .line 969
    :cond_b
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mListenFrameHint:Z

    if-eqz v0, :cond_17

    .line 970
    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameHintMask:I

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->updateFrameTask(IZ)V

    .line 971
    sput-boolean v1, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mListenFrameHint:Z

    .line 973
    :cond_17
    return-void
.end method

.method public blacklist onChange(Landroid/content/Context;)V
    .registers 4
    .param p1, "c"    # Landroid/content/Context;

    .line 958
    invoke-super {p0, p1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->onChange(Landroid/content/Context;)V

    .line 959
    const/4 v0, 0x2

    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v1

    if-ge v0, v1, :cond_f

    .line 960
    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCheckPoint:F

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->updateLimitVsyncTime(F)V

    .line 962
    :cond_f
    return-void
.end method

.method public blacklist onDisplayRefreshRateChanged(IFF)V
    .registers 4
    .param p1, "displayId"    # I
    .param p2, "refreshRate"    # F
    .param p3, "frameIntervalNanos"    # F

    .line 828
    invoke-direct {p0, p2}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->initialRescueStrengthOnce(F)V

    .line 829
    return-void
.end method

.method public blacklist onRequestNextVsync()V
    .registers 3

    .line 505
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mListenFrameHint:Z

    if-eqz v0, :cond_32

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCoreServiceReady:Z

    if-nez v0, :cond_9

    goto :goto_32

    .line 508
    :cond_9
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mScrollingFramePrefetcher:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    if-nez v0, :cond_13

    .line 509
    invoke-static {}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->getInstance()Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mScrollingFramePrefetcher:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    .line 511
    :cond_13
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    const/4 v1, 0x2

    if-le v0, v1, :cond_1e

    .line 512
    invoke-virtual {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->requestVsync()V

    goto :goto_31

    .line 515
    :cond_1e
    sget v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameStep:I

    const/4 v1, 0x1

    if-ge v0, v1, :cond_2f

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mScrollingFramePrefetcher:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    .line 516
    invoke-virtual {v0}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->isPreAnimationRunning()Z

    move-result v0

    if-nez v0, :cond_2f

    .line 517
    invoke-virtual {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->requestVsync()V

    goto :goto_31

    .line 519
    :cond_2f
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mHasNextFrame:Z

    .line 522
    :goto_31
    return-void

    .line 506
    :cond_32
    :goto_32
    return-void
.end method

.method public blacklist onScrollStateChange(Z)V
    .registers 4
    .param p1, "scrolling"    # Z

    .line 534
    invoke-super {p0, p1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->onScrollStateChange(Z)V

    .line 535
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_1f

    .line 536
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onScrollStateChange scroll="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FramePolicy"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 538
    :cond_1f
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mListenFrameHint:Z

    if-eqz v0, :cond_30

    .line 539
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->removeMessages(I)V

    .line 540
    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mFrameHintMask:I

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->updateFrameTask(IZ)V

    .line 542
    :cond_30
    return-void
.end method

.method public blacklist requestVsync()V
    .registers 3

    .line 525
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mCoreServiceReady:Z

    if-nez v0, :cond_5

    .line 526
    return-void

    .line 528
    :cond_5
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->removeMessages(I)V

    .line 529
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->sendEmptyMessage(I)Z

    .line 530
    return-void
.end method
