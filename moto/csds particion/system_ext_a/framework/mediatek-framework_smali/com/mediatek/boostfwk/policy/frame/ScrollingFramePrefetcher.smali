.class public Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;
.super Ljava/lang/Object;
.source "ScrollingFramePrefetcher.java"


# static fields
.field private static final blacklist ANIM_THRESHOLD:D = 1.0

.field private static final blacklist BUFFER_COUNT:I = 0x1

.field private static final blacklist DISPLAY_RATE_90:F = 90.0f

.field private static final blacklist ERROR_CODE:I = -0x16

.field private static final blacklist ESTIMATION_BUFFER_COUNT_LIMIT:J = 0x4L

.field public static final blacklist ESTIMATION_FRAME_ID:J = -0x1L

.field public static final blacklist ESTIMATION_FRAME_LIMIT:I = 0x1

.field public static final blacklist FEATURE_ENABLE:Z

.field private static final blacklist FRAME_THRESHOLD:D = 1.4

.field private static final blacklist MAX_BUFFER_SIZE:I = 0x5

.field private static final blacklist NO_CHANGED:I = -0x1

.field public static final blacklist PRE_ANIM_ENABLE:Z

.field private static final blacklist TAG:Ljava/lang/String; = "ScrollingFramePrefetcher"

.field private static final blacklist lock:Ljava/lang/Object;

.field public static blacklist mFeatureLocked:Z

.field private static blacklist sInstance:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;


# instance fields
.field private final blacklist DROP_FRAME:I

.field private final blacklist FIRST_FRAME:I

.field private final blacklist RESET_FRAME:I

.field private blacklist mActivityChangeListener:Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;

.field private blacklist mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

.field private blacklist mAlreadyIncreaseBuffer:Z

.field private blacklist mAlreadyUpdateDebug:Z

.field private blacklist mAppRequestVsync:Z

.field private blacklist mChoreographer:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/Choreographer;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mCurrentAc:Ljava/lang/String;

.field private blacklist mDefaultBufferSize:I

.field private blacklist mDisableForMultiOnVsync:Z

.field private blacklist mDisbleSFPForMutiBuffer:Z

.field private blacklist mEstimationFrameCount:I

.field private blacklist mFirstFlingFrameTimeNano:J

.field private blacklist mForceDisbaleSFP:Z

.field private blacklist mFrameEndTimeNano:J

.field private blacklist mFrameIntervalNanos:J

.field private blacklist mIsAnimDrop:Z

.field private blacklist mIsEstimationFrame:Z

.field private blacklist mIsFling:Z

.field private blacklist mIsPreAnim:Z

.field private blacklist mIsPreAnimationRunning:Z

.field private blacklist mLastAnimFrameTimeNano:J

.field private blacklist mLastBufferSize:I

.field private blacklist mLastFrameTimeNano:J

.field private blacklist mLastOrigFrameTimeNano:J

.field private blacklist mLastTimeStampNanos:J

.field private blacklist mLowRefreshRateComputeTime:Z

.field private final blacklist mNameList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mNeedScheduleNextFrame:Z

.field private blacklist mPreAnimEndTimeNano:J

.field private blacklist mPreAnimationWorkingWhenFling:Z

.field private blacklist mScrollStateListener:Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;

.field private blacklist mTouchEventListener:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;

.field private blacklist mUserTouchDownWhenFling:Z

.field private blacklist mVariableRefreshRate:I

.field private blacklist mVariableRefreshRateListener:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$VariableRefreshRateListener;

.field private blacklist mWaitForMarkFlingEnd:Z


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmActivityInfo(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;)Lcom/mediatek/boostfwk/info/ActivityInfo;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmAlreadyIncreaseBuffer(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mAlreadyIncreaseBuffer:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCurrentAc(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mCurrentAc:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsFling(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsFling:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLowRefreshRateComputeTime(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLowRefreshRateComputeTime:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNameList(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;)Ljava/util/ArrayList;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mNameList:Ljava/util/ArrayList;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmVariableRefreshRate(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mVariableRefreshRate:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmCurrentAc(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mCurrentAc:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmForceDisbaleSFP(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mForceDisbaleSFP:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmLowRefreshRateComputeTime(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLowRefreshRateComputeTime:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmUserTouchDownWhenFling(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mUserTouchDownWhenFling:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmVariableRefreshRate(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mVariableRefreshRate:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mdisableSFP(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;)Z
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->disableSFP()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$monUserTouchDown(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->onUserTouchDown()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mresetStatusWhenScroll(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->resetStatusWhenScroll()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetBufferSize(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;Landroid/view/ThreadedRenderer;Z)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->setBufferSize(Landroid/view/ThreadedRenderer;Z)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 66
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isEnableFramePrefetcher()Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->FEATURE_ENABLE:Z

    .line 67
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isEnablePreAnimation()Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->PRE_ANIM_ENABLE:Z

    .line 68
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mFeatureLocked:Z

    .line 73
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->lock:Ljava/lang/Object;

    .line 74
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->sInstance:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 6

    .line 145
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mChoreographer:Ljava/lang/ref/WeakReference;

    .line 82
    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mFirstFlingFrameTimeNano:J

    .line 83
    iput-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastFrameTimeNano:J

    .line 84
    iput-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastOrigFrameTimeNano:J

    .line 85
    iput-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastAnimFrameTimeNano:J

    .line 86
    iput-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mFrameEndTimeNano:J

    .line 87
    iput-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mPreAnimEndTimeNano:J

    .line 88
    const/4 v3, 0x0

    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsEstimationFrame:Z

    .line 89
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsFling:Z

    .line 90
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsPreAnim:Z

    .line 91
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsAnimDrop:Z

    .line 92
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mAppRequestVsync:Z

    .line 93
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsPreAnimationRunning:Z

    .line 94
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mPreAnimationWorkingWhenFling:Z

    .line 95
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mNeedScheduleNextFrame:Z

    .line 96
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLowRefreshRateComputeTime:Z

    .line 97
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mWaitForMarkFlingEnd:Z

    .line 98
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mAlreadyIncreaseBuffer:Z

    .line 99
    iput v3, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mEstimationFrameCount:I

    .line 100
    iput-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mFrameIntervalNanos:J

    .line 101
    const/4 v4, -0x1

    iput v4, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mVariableRefreshRate:I

    .line 102
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mDisableForMultiOnVsync:Z

    .line 103
    iput-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastTimeStampNanos:J

    .line 104
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mUserTouchDownWhenFling:Z

    .line 106
    iput v3, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->FIRST_FRAME:I

    .line 107
    const/4 v1, 0x1

    iput v1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->DROP_FRAME:I

    .line 108
    const/4 v1, 0x2

    iput v1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->RESET_FRAME:I

    .line 114
    iput v4, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mDefaultBufferSize:I

    .line 115
    iput v4, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastBufferSize:I

    .line 116
    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 117
    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mCurrentAc:Ljava/lang/String;

    .line 118
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mForceDisbaleSFP:Z

    .line 119
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mAlreadyUpdateDebug:Z

    .line 120
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mDisbleSFPForMutiBuffer:Z

    .line 122
    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mScrollStateListener:Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;

    .line 123
    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mActivityChangeListener:Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;

    .line 124
    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mVariableRefreshRateListener:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$VariableRefreshRateListener;

    .line 125
    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mTouchEventListener:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;

    .line 127
    new-instance v0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$1;

    invoke-direct {v0, p0}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$1;-><init>(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;)V

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mNameList:Ljava/util/ArrayList;

    .line 146
    invoke-static {}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getInstance()Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 148
    new-instance v0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$2;

    invoke-direct {v0, p0}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$2;-><init>(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;)V

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mActivityChangeListener:Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;

    .line 165
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mActivityChangeListener:Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/info/ActivityInfo;->registerActivityListener(Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;)V

    .line 167
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->FEATURE_ENABLE:Z

    if-eqz v0, :cond_a3

    .line 168
    new-instance v0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$3;

    invoke-direct {v0, p0}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$3;-><init>(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;)V

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mScrollStateListener:Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;

    .line 181
    new-instance v0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$4;

    invoke-direct {v0, p0}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$4;-><init>(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;)V

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mTouchEventListener:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;

    .line 217
    invoke-static {}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->getInstance()Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mTouchEventListener:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->registerTouchEventListener(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;)V

    .line 218
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mScrollStateListener:Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;

    invoke-static {v0}, Lcom/mediatek/boostfwk/info/ScrollState;->registerScrollStateListener(Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;)V

    .line 220
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isVariableRefreshRateSupported()Z

    move-result v0

    if-eqz v0, :cond_a3

    .line 221
    new-instance v0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$5;

    invoke-direct {v0, p0}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher$5;-><init>(Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;)V

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mVariableRefreshRateListener:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$VariableRefreshRateListener;

    .line 234
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mVariableRefreshRateListener:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$VariableRefreshRateListener;

    invoke-static {v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->registerVariableRefreshRateListener(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$VariableRefreshRateListener;)V

    .line 237
    :cond_a3
    return-void
.end method

.method private blacklist checkMultiOnVsync(Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;)V
    .registers 10
    .param p1, "scenario"    # Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 273
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mDisableForMultiOnVsync:Z

    if-eqz v0, :cond_5

    .line 274
    return-void

    .line 277
    :cond_5
    invoke-virtual {p1}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->getVsyncWakeupTimeNanos()J

    move-result-wide v0

    .line 278
    .local v0, "frameTimeStampNanos":J
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gez v2, :cond_10

    .line 279
    return-void

    .line 282
    :cond_10
    iget-wide v2, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastTimeStampNanos:J

    const-wide/16 v4, -0x1

    cmp-long v2, v2, v4

    if-eqz v2, :cond_29

    iget-wide v2, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastTimeStampNanos:J

    cmp-long v2, v2, v0

    if-nez v2, :cond_29

    .line 283
    invoke-virtual {p1}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->getFrameId()J

    move-result-wide v2

    cmp-long v2, v2, v4

    if-lez v2, :cond_29

    .line 284
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mDisableForMultiOnVsync:Z

    .line 286
    :cond_29
    sget-boolean v2, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v2, :cond_5b

    .line 287
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ScrollingFramePrefetcher#doScrollingFramePrefetcher, frameTimeStampNanos = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", mLastTimeStampNanos = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v6, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastTimeStampNanos:J

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", mDisableForMultiOnVsync = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mDisableForMultiOnVsync:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 292
    :cond_5b
    invoke-virtual {p1}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->getFrameId()J

    move-result-wide v2

    cmp-long v2, v2, v4

    if-lez v2, :cond_65

    .line 293
    iput-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastTimeStampNanos:J

    .line 295
    :cond_65
    return-void
.end method

.method private blacklist correctionFrameTime(JJ)J
    .registers 11
    .param p1, "frameTimeNano"    # J
    .param p3, "lastFrameTimeNano"    # J

    .line 635
    iget-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mFrameIntervalNanos:J

    add-long/2addr v0, p3

    .line 636
    .local v0, "targetFrameTime":J
    sub-long v2, p1, v0

    .line 637
    .local v2, "diff":J
    sget-boolean v4, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v4, :cond_3d

    .line 638
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ScrollingFramePrefetcher#correctionFrameTime, frameTimeNano = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", lastFrameTimeNano = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", targetFrameTime = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", diff = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 643
    :cond_3d
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-lez v4, :cond_45

    move-wide v4, p1

    goto :goto_46

    :cond_45
    move-wide v4, v0

    :goto_46
    return-wide v4
.end method

.method private blacklist disableSFP()Z
    .registers 3

    .line 298
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->FEATURE_ENABLE:Z

    if-eqz v0, :cond_29

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsFling:Z

    if-eqz v0, :cond_29

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mForceDisbaleSFP:Z

    if-nez v0, :cond_29

    .line 299
    invoke-static {}, Lcom/mediatek/boostfwk/info/ScrollState;->getRefreshRate()F

    move-result v0

    const/high16 v1, 0x42b40000    # 90.0f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1a

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLowRefreshRateComputeTime:Z

    if-eqz v0, :cond_29

    :cond_1a
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mFeatureLocked:Z

    if-nez v0, :cond_29

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mDisbleSFPForMutiBuffer:Z

    if-nez v0, :cond_29

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mDisableForMultiOnVsync:Z

    if-eqz v0, :cond_27

    goto :goto_29

    :cond_27
    const/4 v0, 0x0

    goto :goto_2a

    :cond_29
    :goto_29
    const/4 v0, 0x1

    .line 298
    :goto_2a
    return v0
.end method

.method private blacklist doEstimationFrameHook(J)V
    .registers 9
    .param p1, "frameTimeNano"    # J

    .line 648
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mChoreographer:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_5c

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mChoreographer:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/Choreographer;

    move-object v1, v0

    .local v1, "choreographer":Landroid/view/Choreographer;
    if-nez v0, :cond_10

    goto :goto_5c

    .line 651
    :cond_10
    invoke-virtual {v1}, Landroid/view/Choreographer;->isEmptyCallback()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 652
    const-string v0, "ScrollingFramePrefetcher#no draw at this time, skip."

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 653
    return-void

    .line 655
    :cond_1c
    const/4 v0, 0x0

    .line 656
    .local v0, "buffercount":I
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v2

    const/4 v3, 0x4

    if-lt v2, v3, :cond_2a

    .line 657
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v2}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getBufferCountFromProducer()I

    move-result v0

    .line 659
    :cond_2a
    sget-boolean v2, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v2, :cond_44

    .line 660
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ScrollingFramePrefetcher#doEstimationFrameHook, buffer count = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 662
    :cond_44
    iget-boolean v2, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsAnimDrop:Z

    if-nez v2, :cond_4f

    int-to-long v2, v0

    const-wide/16 v4, 0x4

    cmp-long v2, v2, v4

    if-gtz v2, :cond_5b

    .line 663
    :cond_4f
    sget-boolean v2, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v2, :cond_58

    .line 664
    const-string v2, "ScrollingFramePrefetcher#doEstimationFrameHook, do new frame"

    invoke-static {v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 666
    :cond_58
    invoke-virtual {v1, p1, p2}, Landroid/view/Choreographer;->doEstimationFrame(J)V

    .line 668
    :cond_5b
    return-void

    .line 649
    .end local v0    # "buffercount":I
    .end local v1    # "choreographer":Landroid/view/Choreographer;
    :cond_5c
    :goto_5c
    return-void
.end method

.method private blacklist doPreAnimation(J)V
    .registers 22
    .param p1, "frameTimeNano"    # J

    .line 455
    move-object/from16 v7, p0

    move-wide/from16 v8, p1

    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->PRE_ANIM_ENABLE:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_76

    iget-object v0, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mChoreographer:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_76

    iget-boolean v0, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mForceDisbaleSFP:Z

    if-eqz v0, :cond_12

    goto :goto_76

    .line 459
    :cond_12
    iget-wide v2, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mFrameIntervalNanos:J

    invoke-direct {v7, v8, v9, v2, v3}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->predictPreAnimTime(JJ)J

    move-result-wide v10

    .line 460
    .local v10, "newAnimFrameTime":J
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_44

    .line 461
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ScrollingFramePrefetcher#doPreAnimation, pre anim frame time = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-wide/32 v2, 0xf4240

    div-long v4, v10, v2

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", mLastAnimFrameTimeNano = "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v4, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastAnimFrameTimeNano:J

    div-long/2addr v4, v2

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 465
    :cond_44
    const/4 v12, 0x1

    iput-boolean v12, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsPreAnimationRunning:Z

    .line 466
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v13

    .line 467
    .local v13, "startTimeNano":J
    invoke-direct {v7, v10, v11}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->doPreAnimationHook(J)V

    .line 468
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    .line 469
    .local v5, "endTimeNano":J
    iput-boolean v1, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsPreAnimationRunning:Z

    .line 470
    iput-wide v5, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mPreAnimEndTimeNano:J

    .line 471
    iput-wide v10, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastAnimFrameTimeNano:J

    .line 472
    const-wide/high16 v15, 0x3ff0000000000000L    # 1.0

    move-object/from16 v0, p0

    move-wide v1, v13

    move-wide v3, v5

    move-wide/from16 v17, v5

    .end local v5    # "endTimeNano":J
    .local v17, "endTimeNano":J
    move-wide v5, v15

    invoke-direct/range {v0 .. v6}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->isDropFrame(JJD)Z

    move-result v0

    iput-boolean v0, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsAnimDrop:Z

    .line 473
    iget-boolean v0, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsAnimDrop:Z

    if-eqz v0, :cond_73

    .line 474
    iget-wide v0, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastAnimFrameTimeNano:J

    invoke-direct {v7, v0, v1}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->doEstimationFrameHook(J)V

    .line 475
    invoke-direct {v7, v12, v8, v9}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->updateDynaFrameStatus(IJ)V

    .line 477
    :cond_73
    iput-boolean v12, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mPreAnimationWorkingWhenFling:Z

    .line 478
    return-void

    .line 456
    .end local v10    # "newAnimFrameTime":J
    .end local v13    # "startTimeNano":J
    .end local v17    # "endTimeNano":J
    :cond_76
    :goto_76
    iput-boolean v1, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsPreAnim:Z

    .line 457
    return-void
.end method

.method private blacklist doPreAnimationHook(J)V
    .registers 7
    .param p1, "frameTimeNano"    # J

    .line 672
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mChoreographer:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mChoreographer:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/Choreographer;

    move-object v1, v0

    .local v1, "choreographer":Landroid/view/Choreographer;
    if-nez v0, :cond_10

    goto :goto_16

    .line 675
    :cond_10
    iget-wide v2, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mFrameIntervalNanos:J

    invoke-virtual {v1, p1, p2, v2, v3}, Landroid/view/Choreographer;->doPreAnimation(JJ)V

    .line 676
    return-void

    .line 673
    .end local v1    # "choreographer":Landroid/view/Choreographer;
    :cond_16
    :goto_16
    return-void
.end method

.method private blacklist dropFrameStatus(J)V
    .registers 6
    .param p1, "frameTimeNanos"    # J

    .line 590
    iput-wide p1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastFrameTimeNano:J

    .line 591
    iput-wide p1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastAnimFrameTimeNano:J

    .line 592
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsEstimationFrame:Z

    .line 593
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsPreAnim:Z

    .line 594
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsAnimDrop:Z

    .line 595
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_34

    .line 596
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ScrollingFramePrefetcher#dropFrameStatus, mFirstFlingFrameTimeNano = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mFirstFlingFrameTimeNano:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mIsEstimationFrame = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsEstimationFrame:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 599
    :cond_34
    return-void
.end method

.method private blacklist estimationFrameTime(JLandroid/view/Choreographer$FrameData;Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;)V
    .registers 10
    .param p1, "origFrameTimeNano"    # J
    .param p3, "frameData"    # Landroid/view/Choreographer$FrameData;
    .param p4, "scenario"    # Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 308
    move-wide v0, p1

    .line 309
    .local v0, "result":J
    invoke-virtual {p4}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->getChoreographer()Landroid/view/Choreographer;

    move-result-object v2

    .line 311
    .local v2, "choreographer":Landroid/view/Choreographer;
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->disableSFP()Z

    move-result v3

    if-nez v3, :cond_2c

    if-nez v2, :cond_e

    goto :goto_2c

    .line 322
    :cond_e
    iget-boolean v3, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mAlreadyUpdateDebug:Z

    if-nez v3, :cond_1a

    .line 323
    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mAlreadyUpdateDebug:Z

    .line 324
    sget-boolean v3, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    invoke-virtual {p4, v3}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setIsDebug(Z)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 326
    :cond_1a
    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v3, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mChoreographer:Ljava/lang/ref/WeakReference;

    .line 327
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->updateFrameIntervalNanos()V

    .line 328
    invoke-direct {p0, p1, p2, p3}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->estimationFrameTimeInternel(JLandroid/view/Choreographer$FrameData;)J

    move-result-wide v0

    .line 329
    invoke-virtual {p4, v0, v1}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setFrameTimeResult(J)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 330
    return-void

    .line 312
    :cond_2c
    :goto_2c
    const/4 v3, 0x0

    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsPreAnim:Z

    .line 313
    invoke-virtual {p4, v0, v1}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setFrameTimeResult(J)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 314
    sget-boolean v3, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v3, :cond_74

    .line 315
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ScrollingFramePrefetcher#disableSFP-because, feature:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-boolean v4, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->FEATURE_ENABLE:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "isFling= "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v4, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsFling:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "featureLocked= "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-boolean v4, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mFeatureLocked:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "refreshRate: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 318
    invoke-static {}, Lcom/mediatek/boostfwk/info/ScrollState;->getRefreshRate()F

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 315
    invoke-static {v3}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 320
    :cond_74
    return-void
.end method

.method private blacklist estimationFrameTimeInternel(JLandroid/view/Choreographer$FrameData;)J
    .registers 14
    .param p1, "origFrameTimeNano"    # J
    .param p3, "frameData"    # Landroid/view/Choreographer$FrameData;

    .line 333
    const-wide/16 v0, 0x0

    .line 334
    .local v0, "result":J
    move-wide v2, p1

    .line 337
    .local v2, "frameTimeNano":J
    iget-wide v4, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mFirstFlingFrameTimeNano:J

    const-wide/16 v6, -0x1

    cmp-long v4, v4, v6

    const-string v5, ", last frame time = "

    if-nez v4, :cond_21

    .line 338
    const/4 v4, 0x0

    invoke-direct {p0, v4, v2, v3}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->updateDynaFrameStatus(IJ)V

    .line 339
    move-wide v0, v2

    .line 340
    sget-boolean v4, Lcom/mediatek/boostfwk/utils/Config;->mIncreaseBuffer:Z

    if-eqz v4, :cond_66

    .line 341
    iget-object v4, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    const/4 v6, 0x1

    invoke-virtual {v4, v6}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getThreadedRenderer(Z)Landroid/view/ThreadedRenderer;

    move-result-object v4

    invoke-direct {p0, v4, v6}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->setBufferSize(Landroid/view/ThreadedRenderer;Z)V

    goto :goto_66

    .line 344
    :cond_21
    sget-boolean v4, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v4, :cond_51

    .line 345
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ScrollingFramePrefetcher#estimationFrameTimeInternel-before, orig frame time = "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ", last orig frame time = "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v6, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastOrigFrameTimeNano:J

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v6, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastFrameTimeNano:J

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 354
    :cond_51
    invoke-virtual {p0}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->isPreAnimation()Z

    move-result v4

    if-eqz v4, :cond_5c

    .line 355
    iget-wide v6, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastAnimFrameTimeNano:J

    iput-wide v6, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastFrameTimeNano:J

    goto :goto_64

    .line 357
    :cond_5c
    iget-wide v6, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastFrameTimeNano:J

    invoke-direct {p0, v2, v3, v6, v7}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->correctionFrameTime(JJ)J

    move-result-wide v6

    iput-wide v6, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastFrameTimeNano:J

    .line 359
    :goto_64
    iget-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastFrameTimeNano:J

    .line 361
    :cond_66
    :goto_66
    iput-wide p1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastOrigFrameTimeNano:J

    .line 362
    sget-boolean v4, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v4, :cond_b7

    .line 363
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ScrollingFramePrefetcher#estimationFrameTimeInternel, orig frame time = "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-wide/32 v6, 0xf4240

    div-long v8, p1, v6

    invoke-virtual {v4, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, ", frame time = "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    div-long v8, v2, v6

    invoke-virtual {v4, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v8, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastFrameTimeNano:J

    div-long/2addr v8, v6

    invoke-virtual {v4, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", last anim frame time = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v8, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastAnimFrameTimeNano:J

    div-long/2addr v8, v6

    invoke-virtual {v4, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", result = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    div-long v5, v0, v6

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 370
    :cond_b7
    return-wide v0
.end method

.method private blacklist firstFrameStatus(J)V
    .registers 5
    .param p1, "frameTimeNanos"    # J

    .line 578
    iput-wide p1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mFirstFlingFrameTimeNano:J

    .line 579
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsEstimationFrame:Z

    .line 580
    iput-wide p1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastFrameTimeNano:J

    .line 581
    iput-wide p1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastAnimFrameTimeNano:J

    .line 582
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsPreAnim:Z

    .line 583
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsAnimDrop:Z

    .line 584
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_2a

    .line 585
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ScrollingFramePrefetcher#firstFrameStatus, mIsEstimationFrame = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsEstimationFrame:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 587
    :cond_2a
    return-void
.end method

.method public static blacklist getInstance()Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;
    .registers 2

    .line 135
    sget-object v0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->sInstance:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    if-nez v0, :cond_17

    .line 136
    sget-object v0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 137
    :try_start_7
    sget-object v1, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->sInstance:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    if-nez v1, :cond_12

    .line 138
    new-instance v1, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    invoke-direct {v1}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;-><init>()V

    sput-object v1, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->sInstance:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    .line 140
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 142
    :cond_17
    :goto_17
    sget-object v0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->sInstance:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    return-object v0
.end method

.method private blacklist isDropFrame(JJD)Z
    .registers 12
    .param p1, "start"    # J
    .param p3, "end"    # J
    .param p5, "threshold"    # D

    .line 481
    const/4 v0, 0x0

    .line 482
    .local v0, "isDropFrame":Z
    const-wide/16 v1, -0x1

    cmp-long v1, p1, v1

    if-nez v1, :cond_8

    .line 483
    return v0

    .line 486
    :cond_8
    iget-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mFrameIntervalNanos:J

    long-to-double v1, v1

    mul-double/2addr v1, p5

    double-to-long v1, v1

    .line 487
    .local v1, "dropTimeNanos":J
    sub-long v3, p3, p1

    cmp-long v3, v3, v1

    if-lez v3, :cond_15

    .line 488
    const/4 v0, 0x1

    goto :goto_16

    .line 490
    :cond_15
    const/4 v0, 0x0

    .line 492
    :goto_16
    return v0
.end method

.method private blacklist notifySFPresentBuffer()V
    .registers 4

    .line 247
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getBLASTBufferQueue()Landroid/graphics/BLASTBufferQueue;

    move-result-object v0

    .line 248
    .local v0, "queue":Landroid/graphics/BLASTBufferQueue;
    if-eqz v0, :cond_41

    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->SFPCouldDropBuffer()Z

    move-result v1

    if-nez v1, :cond_f

    goto :goto_41

    .line 251
    :cond_f
    sget-boolean v1, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v1, :cond_2b

    .line 252
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notify touch down presentLatestFrame -> "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ScrollingFramePrefetcher"

    invoke-static {v2, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 254
    :cond_2b
    invoke-virtual {v0}, Landroid/graphics/BLASTBufferQueue;->presentLastFrame()V

    .line 256
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mChoreographer:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_40

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mChoreographer:Ljava/lang/ref/WeakReference;

    .line 257
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/Choreographer;

    move-object v2, v1

    .local v2, "choreographer":Landroid/view/Choreographer;
    if-eqz v1, :cond_40

    .line 258
    invoke-virtual {v2}, Landroid/view/Choreographer;->resetLastFrameTimeForSFP()V

    .line 260
    .end local v2    # "choreographer":Landroid/view/Choreographer;
    :cond_40
    return-void

    .line 249
    :cond_41
    :goto_41
    return-void
.end method

.method private blacklist onUserTouchDown()V
    .registers 3

    .line 240
    const-string v0, "ScrollingFramePrefetcher"

    const-string v1, "onUserTouchDown "

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBeginAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 241
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->clearMutilDrawPage()V

    .line 242
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->disableAndLockSFP(Z)V

    .line 243
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 244
    return-void
.end method

.method private blacklist predictPreAnimTime(JJ)J
    .registers 12
    .param p1, "frameTimeNano"    # J
    .param p3, "frameIntervalNanos"    # J

    .line 374
    add-long v0, p1, p3

    .line 375
    .local v0, "result":J
    sget-boolean v2, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v2, :cond_39

    .line 376
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ScrollingFramePrefetcher#predictPreAnimTime, orig frame Time = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-wide/32 v3, 0xf4240

    div-long v5, p1, v3

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ", frameIntervalNanos = "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    div-long v5, p3, v3

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ", next frame time = "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    div-long v3, v0, v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 381
    :cond_39
    return-wide v0
.end method

.method private blacklist resetStatus()V
    .registers 4

    .line 602
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mFirstFlingFrameTimeNano:J

    .line 603
    iput-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastFrameTimeNano:J

    .line 604
    iput-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastOrigFrameTimeNano:J

    .line 605
    iput-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastAnimFrameTimeNano:J

    .line 606
    iput-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mFrameEndTimeNano:J

    .line 607
    iput-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mPreAnimEndTimeNano:J

    .line 608
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsEstimationFrame:Z

    .line 609
    iput-boolean v2, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsPreAnim:Z

    .line 610
    iput-boolean v2, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsAnimDrop:Z

    .line 611
    iput-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastTimeStampNanos:J

    .line 612
    iput-boolean v2, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mDisableForMultiOnVsync:Z

    .line 613
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_35

    .line 614
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ScrollingFramePrefetcher#resetStatus, mFirstFlingFrameTimeNano = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mFirstFlingFrameTimeNano:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 617
    :cond_35
    return-void
.end method

.method private blacklist resetStatusWhenScroll()V
    .registers 2

    .line 686
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->setFling(Z)V

    .line 687
    invoke-virtual {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->setPreAnimation(Z)V

    .line 688
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mPreAnimationWorkingWhenFling:Z

    .line 689
    return-void
.end method

.method private blacklist setBufferSize(Landroid/view/ThreadedRenderer;Z)V
    .registers 10
    .param p1, "render"    # Landroid/view/ThreadedRenderer;
    .param p2, "isScrolling"    # Z

    .line 701
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/Config;->mIncreaseBuffer:Z

    const-string v1, "ScrollingFramePrefetcher"

    if-eqz v0, :cond_d1

    if-eqz p1, :cond_d1

    .line 702
    const-string v0, ", render = "

    const-string v2, ", isScrolling = "

    const/4 v3, -0x1

    if-eqz p2, :cond_8e

    .line 704
    iget v4, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mDefaultBufferSize:I

    if-ne v4, v3, :cond_8d

    .line 705
    invoke-virtual {p1}, Landroid/view/ThreadedRenderer;->getSurface()Landroid/view/Surface;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/Surface;->getBufferSize()I

    move-result v4

    .line 709
    .local v4, "size":I
    const/16 v5, -0x16

    if-ne v4, v5, :cond_25

    .line 710
    const-string v0, "get buffer size error."

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLoge(Ljava/lang/String;Ljava/lang/String;)V

    .line 711
    return-void

    .line 713
    :cond_25
    const/4 v5, 0x5

    if-ge v4, v5, :cond_8c

    iget v5, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mDefaultBufferSize:I

    if-ne v5, v3, :cond_8c

    .line 714
    iput v4, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mDefaultBufferSize:I

    .line 718
    iget v5, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastBufferSize:I

    if-eq v5, v3, :cond_52

    .line 719
    iget v3, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastBufferSize:I

    if-eq v4, v3, :cond_52

    .line 720
    iget v3, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastBufferSize:I

    iput v3, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mDefaultBufferSize:I

    .line 721
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "reset buffer size to last "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v5, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mDefaultBufferSize:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 724
    :cond_52
    sget-boolean v3, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    const/4 v5, 0x1

    if-eqz v3, :cond_80

    .line 725
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "set buffer size = "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v6, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mDefaultBufferSize:I

    add-int/2addr v6, v5

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 728
    :cond_80
    invoke-virtual {p1}, Landroid/view/ThreadedRenderer;->getSurface()Landroid/view/Surface;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mDefaultBufferSize:I

    add-int/2addr v1, v5

    invoke-virtual {v0, v1}, Landroid/view/Surface;->setBufferSize(I)V

    .line 729
    iput-boolean v5, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mAlreadyIncreaseBuffer:Z

    .line 731
    .end local v4    # "size":I
    :cond_8c
    goto :goto_d6

    .line 707
    :cond_8d
    return-void

    .line 732
    :cond_8e
    iget v4, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mDefaultBufferSize:I

    if-eq v4, v3, :cond_d6

    .line 733
    invoke-virtual {p1}, Landroid/view/ThreadedRenderer;->getSurface()Landroid/view/Surface;

    move-result-object v4

    iget v5, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mDefaultBufferSize:I

    invoke-virtual {v4, v5}, Landroid/view/Surface;->setBufferSize(I)V

    .line 734
    iget v4, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mDefaultBufferSize:I

    iput v4, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastBufferSize:I

    .line 735
    sget-boolean v4, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v4, :cond_cb

    .line 736
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "reset buffer size = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mDefaultBufferSize:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 739
    :cond_cb
    iput v3, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mDefaultBufferSize:I

    .line 740
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mAlreadyIncreaseBuffer:Z

    goto :goto_d6

    .line 744
    :cond_d1
    const-string v0, "render=null, set buffer size error"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 746
    :cond_d6
    :goto_d6
    return-void
.end method

.method private blacklist updateDynaFrameStatus(IJ)V
    .registers 4
    .param p1, "status"    # I
    .param p2, "frameTimeNanos"    # J

    .line 558
    packed-switch p1, :pswitch_data_12

    goto :goto_10

    .line 569
    :pswitch_4
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->resetStatus()V

    .line 570
    goto :goto_10

    .line 565
    :pswitch_8
    invoke-direct {p0, p2, p3}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->dropFrameStatus(J)V

    .line 566
    goto :goto_10

    .line 561
    :pswitch_c
    invoke-direct {p0, p2, p3}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->firstFrameStatus(J)V

    .line 562
    nop

    .line 574
    :goto_10
    return-void

    nop

    :pswitch_data_12
    .packed-switch 0x0
        :pswitch_c
        :pswitch_8
        :pswitch_4
    .end packed-switch
.end method

.method private blacklist updateFlingStatus(ZJ)V
    .registers 8
    .param p1, "isFling"    # Z
    .param p2, "frameTimeNano"    # J

    .line 512
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_f

    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v2}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isMutilDrawPage()Z

    move-result v2

    if-eqz v2, :cond_f

    .line 513
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mDisbleSFPForMutiBuffer:Z

    goto :goto_11

    .line 515
    :cond_f
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mDisbleSFPForMutiBuffer:Z

    .line 519
    :goto_11
    iget-boolean v2, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsFling:Z

    if-eq v2, p1, :cond_86

    .line 520
    sget-boolean v2, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v2, :cond_47

    .line 521
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ScrollingFramePrefetcher#updateFlingStatus, mIsFling = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsFling:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", isFling = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " mUserTouchDownWhenFling="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mUserTouchDownWhenFling:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 524
    :cond_47
    iget-boolean v2, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsPreAnimationRunning:Z

    if-eqz v2, :cond_50

    if-nez p1, :cond_50

    .line 525
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mWaitForMarkFlingEnd:Z

    goto :goto_86

    .line 527
    :cond_50
    iput-boolean p1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsFling:Z

    .line 528
    const/4 v0, 0x2

    const-wide/16 v2, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->updateDynaFrameStatus(IJ)V

    .line 529
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsFling:Z

    if-nez v0, :cond_82

    .line 530
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mUserTouchDownWhenFling:Z

    if-eqz v0, :cond_63

    .line 531
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->notifySFPresentBuffer()V

    .line 533
    :cond_63
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mUserTouchDownWhenFling:Z

    .line 534
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->PRE_ANIM_ENABLE:Z

    if-eqz v0, :cond_7f

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mPreAnimationWorkingWhenFling:Z

    if-eqz v0, :cond_7f

    .line 536
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mChoreographer:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_7f

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mChoreographer:Ljava/lang/ref/WeakReference;

    .line 537
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/Choreographer;

    move-object v2, v0

    .local v2, "choreographer":Landroid/view/Choreographer;
    if-eqz v0, :cond_7f

    .line 538
    invoke-virtual {v2}, Landroid/view/Choreographer;->forceScheduleNexFrame()V

    .line 541
    .end local v2    # "choreographer":Landroid/view/Choreographer;
    :cond_7f
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mChoreographer:Ljava/lang/ref/WeakReference;

    .line 543
    :cond_82
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mWaitForMarkFlingEnd:Z

    .line 544
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mPreAnimationWorkingWhenFling:Z

    .line 547
    :cond_86
    :goto_86
    return-void
.end method

.method private blacklist updateFrameIntervalNanos()V
    .registers 5

    .line 620
    const v0, 0x4e6e6b28    # 1.0E9f

    invoke-static {}, Lcom/mediatek/boostfwk/info/ScrollState;->getRefreshRate()F

    move-result v1

    div-float/2addr v0, v1

    float-to-long v0, v0

    .line 622
    .local v0, "temp":J
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isVariableRefreshRateSupported()Z

    move-result v2

    if-eqz v2, :cond_31

    .line 623
    iget v2, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mVariableRefreshRate:I

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1b

    .line 624
    const v2, 0x3b9aca00

    iget v3, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mVariableRefreshRate:I

    div-int/2addr v2, v3

    int-to-long v0, v2

    .line 626
    :cond_1b
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ScrollingFramePrefetcher#updateFrameIntervalNanos, newTimeNano = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 629
    :cond_31
    iget-wide v2, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mFrameIntervalNanos:J

    cmp-long v2, v2, v0

    if-eqz v2, :cond_39

    .line 630
    iput-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mFrameIntervalNanos:J

    .line 632
    :cond_39
    return-void
.end method


# virtual methods
.method public blacklist disableAndLockSFP(Z)V
    .registers 3
    .param p1, "locked"    # Z

    .line 679
    const-string v0, "resetAndLockSFP"

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBegin(Ljava/lang/String;)V

    .line 680
    sput-boolean p1, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mFeatureLocked:Z

    .line 681
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->resetStatusWhenScroll()V

    .line 682
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 683
    return-void
.end method

.method public blacklist doScrollingFramePrefetcher(Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;)V
    .registers 5
    .param p1, "scenario"    # Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 263
    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->checkMultiOnVsync(Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;)V

    .line 264
    invoke-virtual {p1}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->getOrigFrameTime()J

    move-result-wide v0

    invoke-virtual {p1}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->getFrameData()Landroid/view/Choreographer$FrameData;

    move-result-object v2

    invoke-direct {p0, v0, v1, v2, p1}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->estimationFrameTime(JLandroid/view/Choreographer$FrameData;Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;)V

    .line 265
    return-void
.end method

.method public blacklist getFling()Z
    .registers 2

    .line 550
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsFling:Z

    return v0
.end method

.method public blacklist isPreAnimation()Z
    .registers 2

    .line 496
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->PRE_ANIM_ENABLE:Z

    if-nez v0, :cond_6

    .line 497
    const/4 v0, 0x0

    return v0

    .line 499
    :cond_6
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsPreAnim:Z

    return v0
.end method

.method public blacklist isPreAnimationRunning()Z
    .registers 2

    .line 696
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsPreAnimationRunning:Z

    return v0
.end method

.method public blacklist onFrameEnd(ZLcom/mediatek/boostfwk/scenario/frame/FrameScenario;)V
    .registers 19
    .param p1, "isFrameBegin"    # Z
    .param p2, "scenario"    # Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 385
    move-object/from16 v7, p0

    move/from16 v8, p1

    iget-boolean v0, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mWaitForMarkFlingEnd:Z

    const/4 v9, 0x0

    if-eqz v0, :cond_e

    .line 386
    const-wide/16 v0, 0x0

    invoke-direct {v7, v9, v0, v1}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->updateFlingStatus(ZJ)V

    .line 388
    :cond_e
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->disableSFP()Z

    move-result v0

    if-nez v0, :cond_f8

    if-nez v8, :cond_f8

    iget-object v0, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mChoreographer:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_1c

    goto/16 :goto_f8

    .line 397
    :cond_1c
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v10

    .line 398
    .local v10, "nowTimeNano":J
    iget-wide v1, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastFrameTimeNano:J

    const-wide v5, 0x3ff6666666666666L    # 1.4

    move-object/from16 v0, p0

    move-wide v3, v10

    invoke-direct/range {v0 .. v6}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->isDropFrame(JJD)Z

    move-result v12

    .line 399
    .local v12, "isDropFrame":Z
    const-string v0, ""

    .line 400
    .local v0, "dropReason":Ljava/lang/String;
    if-eqz v12, :cond_3a

    sget-boolean v1, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v1, :cond_3a

    .line 401
    const-string v0, "drop frame because this frame too long, will insert new frame when this frame end."

    move-object v13, v0

    goto :goto_3b

    .line 405
    :cond_3a
    move-object v13, v0

    .end local v0    # "dropReason":Ljava/lang/String;
    .local v13, "dropReason":Ljava/lang/String;
    :goto_3b
    const-wide/16 v14, -0x1

    if-nez v12, :cond_5b

    iget-wide v0, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mFrameEndTimeNano:J

    cmp-long v0, v0, v14

    if-eqz v0, :cond_5b

    .line 406
    iget-wide v1, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mFrameEndTimeNano:J

    const-wide v5, 0x3ff6666666666666L    # 1.4

    move-object/from16 v0, p0

    move-wide v3, v10

    invoke-direct/range {v0 .. v6}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->isDropFrame(JJD)Z

    move-result v12

    .line 407
    if-eqz v12, :cond_5b

    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_5b

    .line 408
    const-string v13, "drop frame because time too long between last frame end with this,will insert new frame when this frame end."

    .line 412
    :cond_5b
    const/4 v0, 0x1

    if-eqz v12, :cond_67

    iget-boolean v1, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsAnimDrop:Z

    if-nez v1, :cond_67

    .line 413
    iget-wide v1, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastFrameTimeNano:J

    .line 414
    .local v1, "tmpLastTime":J
    invoke-direct {v7, v0, v1, v2}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->updateDynaFrameStatus(IJ)V

    .line 416
    .end local v1    # "tmpLastTime":J
    :cond_67
    sget-boolean v1, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v1, :cond_97

    .line 417
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ScrollingFramePrefetcher#onFrameEnd, is drop frame = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", mIsEstimationFrame = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsEstimationFrame:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", drop reason = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 420
    :cond_97
    iput-wide v10, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mFrameEndTimeNano:J

    .line 422
    invoke-virtual/range {p2 .. p2}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->getFrameId()J

    move-result-wide v1

    .line 423
    .local v1, "frameId":J
    cmp-long v3, v1, v14

    if-nez v3, :cond_a7

    .line 425
    iget v3, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mEstimationFrameCount:I

    add-int/2addr v3, v0

    iput v3, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mEstimationFrameCount:I

    goto :goto_a9

    .line 427
    :cond_a7
    iput v9, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mEstimationFrameCount:I

    .line 431
    :goto_a9
    iget-boolean v3, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsEstimationFrame:Z

    if-eqz v3, :cond_ea

    .line 432
    iput-boolean v9, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsEstimationFrame:Z

    .line 433
    sget-boolean v3, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v3, :cond_cf

    .line 434
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ScrollingFramePrefetcher#onFrameEnd, estimation frame time = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastFrameTimeNano:J

    const-wide/32 v14, 0xf4240

    div-long/2addr v4, v14

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 437
    :cond_cf
    iget v3, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mEstimationFrameCount:I

    if-ge v3, v0, :cond_ea

    iget-boolean v3, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsAnimDrop:Z

    if-nez v3, :cond_ea

    .line 439
    iput-boolean v9, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsPreAnim:Z

    .line 440
    iget-wide v3, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastFrameTimeNano:J

    invoke-direct {v7, v3, v4}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->doEstimationFrameHook(J)V

    .line 441
    iget-boolean v3, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsFling:Z

    if-eqz v3, :cond_e9

    .line 442
    iget-wide v3, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastFrameTimeNano:J

    invoke-direct {v7, v3, v4}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->doPreAnimation(J)V

    .line 443
    iput-boolean v0, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsPreAnim:Z

    .line 445
    :cond_e9
    return-void

    .line 449
    :cond_ea
    iget-boolean v0, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsPreAnim:Z

    if-eqz v0, :cond_f7

    iget-boolean v0, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsAnimDrop:Z

    if-nez v0, :cond_f7

    .line 450
    iget-wide v3, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mLastAnimFrameTimeNano:J

    invoke-direct {v7, v3, v4}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->doPreAnimation(J)V

    .line 452
    :cond_f7
    return-void

    .line 389
    .end local v1    # "frameId":J
    .end local v10    # "nowTimeNano":J
    .end local v12    # "isDropFrame":Z
    .end local v13    # "dropReason":Ljava/lang/String;
    :cond_f8
    :goto_f8
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_12a

    .line 390
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ScrollingFramePrefetcher#onFrameEnd, isFrameBegin = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mIsFling = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsFling:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mChoreographer = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v7, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mChoreographer:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 393
    :cond_12a
    return-void
.end method

.method public blacklist onRequestNextVsync()V
    .registers 2

    .line 692
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mAppRequestVsync:Z

    .line 693
    return-void
.end method

.method public blacklist setFling(Z)V
    .registers 4
    .param p1, "isFling"    # Z

    .line 554
    const-wide/16 v0, 0x0

    invoke-direct {p0, p1, v0, v1}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->updateFlingStatus(ZJ)V

    .line 555
    return-void
.end method

.method public blacklist setPreAnimation(Z)V
    .registers 3
    .param p1, "isPreAnim"    # Z

    .line 503
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->PRE_ANIM_ENABLE:Z

    if-nez v0, :cond_7

    .line 504
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsPreAnim:Z

    .line 506
    :cond_7
    iput-boolean p1, p0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->mIsPreAnim:Z

    .line 507
    return-void
.end method
