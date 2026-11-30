.class public Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;
.super Ljava/lang/Object;
.source "ScrollPolicy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;
    }
.end annotation


# static fields
.field private static blacklist DECELERATION_RATE:F = 0.0f

.field private static final blacklist ENABLE_SCROLL_COMMON_POLICY:Z

.field public static final blacklist FINGER_DOWN:I = 0x4

.field private static final blacklist FPSGO_CLEAR_SCROLLING_INFO:I = 0x400

.field private static final blacklist FPSGO_CONTROL:I = 0x1

.field private static final blacklist FPSGO_FLING:I = 0x1000

.field private static final blacklist FPSGO_GCC_DISABLE:I = 0x10

.field private static final blacklist FPSGO_HWUI:I = 0x200

.field private static final blacklist FPSGO_MAX_TARGET_FPS:I = 0x2

.field private static final blacklist FPSGO_MOVING:I = 0x800

.field private static final blacklist FPSGO_NON_HWUI:I = 0x100

.field private static final blacklist FPSGO_QUOTA_DISABLE:I = 0x20

.field private static final blacklist FPSGO_RESCUE_ENABLE:I = 0x4

.field private static final blacklist FPSGO_RL_ENABLE:I = 0x8

.field private static final blacklist FPSGO_RUNNING_CHECK:I = 0x40

.field private static final blacklist FPSGO_RUNNING_QUERY:I = 0x80

.field private static final blacklist FPSGO_SCROLLING_MAP:I = 0x2000

.field private static final blacklist INFLEXION:F = 0.35f

.field private static blacklist MTKPOWER_HINT_UX_MOVE_SCROLLING:I = 0x0

.field private static blacklist MTKPOWER_HINT_UX_SCROLLING:I = 0x0

.field private static blacklist MTKPOWER_HINT_UX_SCROLLING_COMMON:I = 0x0

.field private static blacklist MTKPOWER_HINT_UX_SCROLLING_COMMON_MASK:I = 0x0

.field private static blacklist MTKPOWER_HINT_UX_TOUCH_MOVE:I = 0x0

.field private static blacklist NON_RENDER_THREAD_TID:I = 0x0

.field private static final blacklist ONESECOND_MS:J = 0x3e8L

.field private static final blacklist PERF_RES_FPS_FBT_RESCUE_ENABLE_PID:I = 0x2000600

.field private static final blacklist PERF_RES_FPS_FPSGO_CTL:I = 0x2000300

.field private static final blacklist PERF_RES_FPS_FPSGO_NOCTL:I = 0x2000400

.field private static final blacklist PERF_RES_FPS_FPSGO_UBOOST:I = 0x2048700

.field private static final blacklist PERF_RES_FPS_FSTB_TARGET_FPS_PID:I = 0x2000200

.field private static final blacklist PERF_RES_POWERHAL_TOUCH_BOOST_ENABLE:I = 0x3408500

.field private static final blacklist PERF_RES_SCHED_SBB_ACTIVE_RATIO:I = 0x1444600

.field private static final blacklist PERF_RES_SCHED_SBB_TASK_SET:I = 0x1444400

.field private static final blacklist PERF_RES_SCHED_SBB_TASK_UNSET:I = 0x1444500

.field private static blacklist RENDER_TID_NON_CHECK:I = 0x0

.field private static blacklist RUNNING_CHECK_DELAY_TIME:I = 0x0

.field private static blacklist RUNNING_STATE_NO_CHECKED:I = 0x0

.field private static blacklist RUNNING_STATE_NO_RUNNING:I = 0x0

.field private static blacklist RUNNING_STATE_RUNNING:I = 0x0

.field private static final blacklist TAG:Ljava/lang/String; = "ScrollPolicy"

.field private static blacklist lock:Ljava/lang/Object; = null

.field private static blacklist mBoostHandle:I = 0x0

.field private static blacklist mCheckCommonPolicyTime:J = 0x0L

.field private static blacklist mCheckFPSTime:J = 0x0L

.field private static blacklist mDelayReleaseFpsTime:J = 0x0L

.field private static blacklist mFlingPolicyExeCount:I = 0x0

.field private static blacklist mFlutterRenderTid:I = 0x0

.field private static blacklist mGameModeCheckTime:J = 0x0L

.field private static blacklist mLastScrollCommonCMD:I = 0x0

.field private static blacklist mMapHandle:I = 0x0

.field private static blacklist mPolicyExeCount:I = 0x0

.field private static blacklist mPowerHandle:I = 0x0

.field private static blacklist mReleaseFPSDuration:I = 0x0

.field private static blacklist mRenderThreadTid:I = 0x0

.field private static blacklist mSpecialAppDesign:I = 0x0

.field private static blacklist mWebviewRenderPid:I = 0x0

.field public static final blacklist sFINGER_MOVE:I = 0x0

.field public static final blacklist sFINGER_UP:I = 0x1

.field public static final blacklist sFLING_HORIZONTAL:I = 0x3

.field public static final blacklist sFLING_VERTICAL:I = 0x2

.field private static blacklist sInstance:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy; = null

.field private static final blacklist sTHREAD_NAME:Ljava/lang/String; = "ScrollPolicy"

.field public static blacklist useFPSGo:Z


# instance fields
.field private final blacklist FPSGO_RUNNING_CHECK_RUNNING:I

.field private final blacklist MAP_FPSGO_CTRL_MASK:I

.field private final blacklist MOVING_TIMES_THRESHOLD:I

.field private final blacklist WEBVIEW_FLUTTER_FPSGO_CTRL_MASK:I

.field private blacklist fpsgoUnderCtrlWhenFling:Z

.field private blacklist mAOSPHintCount:I

.field private blacklist mActivityChangeListener:Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;

.field private blacklist mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

.field private blacklist mCommonPolicyEnabled:Z

.field private blacklist mCurrentScrollStep:I

.field private blacklist mDisableScrollPolicy:Z

.field private blacklist mFlingFriction:F

.field private blacklist mFlutterRunningState:I

.field private blacklist mIMEStateListener:Lcom/mediatek/boostfwk/identify/ime/IMEIdentify$IMEStateListener;

.field private blacklist mIsAppMoving:I

.field private blacklist mIsFlutterRunningControl:Z

.field private blacklist mIsRealAOSPPage:Z

.field private blacklist mIsWebViewRunningControl:Z

.field private blacklist mLastScrollTimeMS:J

.field private blacklist mLastUserDownTimeMS:J

.field private blacklist mPerfLockRscList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mPhysicalCoeff:F

.field private blacklist mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

.field private blacklist mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

.field private blacklist mScollingPolicyEnabled:Z

.field private blacklist mScrollerDuration:I

.field private blacklist mWebViewRunningState:I

.field private blacklist mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

.field private blacklist mWorkerThread:Landroid/os/HandlerThread;

.field private blacklist ppi:F

.field private blacklist scrollingFingStep:I

.field private blacklist uboostEnable:Z

.field private blacklist waitingForReleaseFpsgo:Z

.field private blacklist waitingForReleaseFpsgoStep:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmWorkerHandler(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;)Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetscrollingFingStep(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->scrollingFingStep:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetwaitingForReleaseFpsgoStep(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->waitingForReleaseFpsgoStep:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmDisableScrollPolicy(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mDisableScrollPolicy:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputwaitingForReleaseFpsgo(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->waitingForReleaseFpsgo:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputwaitingForReleaseFpsgoStep(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->waitingForReleaseFpsgoStep:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mcheckTouchMoveBoostIfNeeded(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->checkTouchMoveBoostIfNeeded()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mdelayReleaseTargetFPSInternal(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->delayReleaseTargetFPSInternal()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mdisableTouchBoost(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->disableTouchBoost()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$menableFPSGo(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;ZI)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->enableFPSGo(ZI)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mmtkScrollingFlingPolicy(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mtkScrollingFlingPolicy(Z)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mmtkScrollingFlingPolicy(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;ZI)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mtkScrollingFlingPolicy(ZI)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mmtkScrollingPolicy(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mtkScrollingPolicy(Z)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mreleaseTargetFPSInternel(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->releaseTargetFPSInternel(Z)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mresetScrollPolicyStatus(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->resetScrollPolicyStatus(Landroid/content/Context;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mscrollCommonPolicyCheck(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->scrollCommonPolicyCheck()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mupdateSpecialPageType(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->updateSpecialPageType(I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetmFlingPolicyExeCount()I
    .registers 1

    sget v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mFlingPolicyExeCount:I

    return v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetmPolicyExeCount()I
    .registers 1

    sget v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPolicyExeCount:I

    return v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfputmFlingPolicyExeCount(I)V
    .registers 1

    sput p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mFlingPolicyExeCount:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfputmPolicyExeCount(I)V
    .registers 1

    sput p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPolicyExeCount:I

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 7

    .line 71
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->sInstance:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    .line 72
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->lock:Ljava/lang/Object;

    .line 75
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-le v0, v2, :cond_1a

    .line 76
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isEnableScrollCommonPolicy()Z

    move-result v0

    if-eqz v0, :cond_1a

    move v0, v2

    goto :goto_1b

    :cond_1a
    move v0, v1

    :goto_1b
    sput-boolean v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->ENABLE_SCROLL_COMMON_POLICY:Z

    .line 82
    sput v1, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHandle:I

    .line 84
    sput v1, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mBoostHandle:I

    .line 85
    sput v1, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mMapHandle:I

    .line 89
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getVerticalScrollDuration()I

    move-result v0

    sput v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mReleaseFPSDuration:I

    .line 91
    const/high16 v0, -0x80000000

    sput v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->RENDER_TID_NON_CHECK:I

    .line 92
    const/4 v0, -0x1

    sput v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->NON_RENDER_THREAD_TID:I

    .line 93
    sget v3, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->RENDER_TID_NON_CHECK:I

    sput v3, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mRenderThreadTid:I

    .line 94
    sget v3, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->RENDER_TID_NON_CHECK:I

    sput v3, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWebviewRenderPid:I

    .line 95
    sget v3, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->RENDER_TID_NON_CHECK:I

    sput v3, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mFlutterRenderTid:I

    .line 103
    const/16 v3, 0x2b

    sput v3, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->MTKPOWER_HINT_UX_SCROLLING:I

    .line 105
    const/16 v3, 0x2d

    sput v3, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->MTKPOWER_HINT_UX_MOVE_SCROLLING:I

    .line 107
    const/16 v3, 0x31

    sput v3, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->MTKPOWER_HINT_UX_SCROLLING_COMMON:I

    .line 109
    const/16 v3, 0x3d

    sput v3, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->MTKPOWER_HINT_UX_SCROLLING_COMMON_MASK:I

    .line 112
    const/16 v3, 0x38

    sput v3, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->MTKPOWER_HINT_UX_TOUCH_MOVE:I

    .line 149
    const-wide/16 v3, 0x64

    sput-wide v3, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mCheckFPSTime:J

    .line 150
    sput-wide v3, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mGameModeCheckTime:J

    .line 151
    const-wide/16 v3, 0x10

    sput-wide v3, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mCheckCommonPolicyTime:J

    .line 152
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getFpsgoReleaseTime()I

    move-result v3

    int-to-long v3, v3

    sput-wide v3, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mDelayReleaseFpsTime:J

    .line 153
    sput v1, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPolicyExeCount:I

    .line 154
    sput v1, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mFlingPolicyExeCount:I

    .line 155
    sput v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mSpecialAppDesign:I

    .line 156
    sget v3, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->MTKPOWER_HINT_UX_SCROLLING_COMMON:I

    sput v3, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mLastScrollCommonCMD:I

    .line 162
    sput-boolean v1, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->useFPSGo:Z

    .line 190
    const-wide v3, 0x3fe8f5c28f5c28f6L    # 0.78

    invoke-static {v3, v4}, Ljava/lang/Math;->log(D)D

    move-result-wide v3

    const-wide v5, 0x3feccccccccccccdL    # 0.9

    invoke-static {v5, v6}, Ljava/lang/Math;->log(D)D

    move-result-wide v5

    div-double/2addr v3, v5

    double-to-float v3, v3

    sput v3, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->DECELERATION_RATE:F

    .line 193
    sput v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->RUNNING_STATE_NO_CHECKED:I

    .line 194
    sput v1, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->RUNNING_STATE_NO_RUNNING:I

    .line 195
    sput v2, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->RUNNING_STATE_RUNNING:I

    .line 202
    const/16 v0, 0x64

    sput v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->RUNNING_CHECK_DELAY_TIME:I

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 5

    .line 266
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerThread:Landroid/os/HandlerThread;

    .line 78
    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    .line 80
    invoke-static {}, Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;->getInstance()Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;->makePowerHalMgr()Lcom/mediatek/powerhalmgr/PowerHalMgr;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    .line 81
    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    .line 86
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPerfLockRscList:Ljava/util/ArrayList;

    .line 141
    const/16 v0, 0x2711

    iput v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->FPSGO_RUNNING_CHECK_RUNNING:I

    .line 143
    const/16 v0, 0x137

    iput v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->WEBVIEW_FLUTTER_FPSGO_CTRL_MASK:I

    .line 146
    const/16 v0, 0x35

    iput v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->MAP_FPSGO_CTRL_MASK:I

    .line 163
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->waitingForReleaseFpsgo:Z

    .line 164
    const/4 v1, -0x1

    iput v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->waitingForReleaseFpsgoStep:I

    .line 165
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->fpsgoUnderCtrlWhenFling:Z

    .line 166
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->uboostEnable:Z

    .line 168
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mDisableScrollPolicy:Z

    .line 169
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mCommonPolicyEnabled:Z

    .line 170
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mScollingPolicyEnabled:Z

    .line 171
    iput v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mCurrentScrollStep:I

    .line 172
    iput v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->scrollingFingStep:I

    .line 173
    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mLastScrollTimeMS:J

    .line 176
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mIsRealAOSPPage:Z

    .line 177
    iput v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mAOSPHintCount:I

    .line 179
    const/16 v3, 0x64

    iput v3, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->MOVING_TIMES_THRESHOLD:I

    .line 180
    iput v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mIsAppMoving:I

    .line 181
    iput-wide v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mLastUserDownTimeMS:J

    .line 186
    const/4 v1, 0x0

    iput v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->ppi:F

    .line 187
    const v1, 0x481805a6

    iput v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPhysicalCoeff:F

    .line 189
    const v1, 0x3c75c28f    # 0.015f

    iput v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mFlingFriction:F

    .line 192
    iput v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mScrollerDuration:I

    .line 196
    sget v1, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->RUNNING_STATE_NO_CHECKED:I

    iput v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWebViewRunningState:I

    .line 197
    sget v1, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->RUNNING_STATE_NO_CHECKED:I

    iput v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mFlutterRunningState:I

    .line 198
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mIsWebViewRunningControl:Z

    .line 199
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mIsFlutterRunningControl:Z

    .line 204
    new-instance v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$1;

    invoke-direct {v0, p0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$1;-><init>(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;)V

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityChangeListener:Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;

    .line 231
    new-instance v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$2;

    invoke-direct {v0, p0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$2;-><init>(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;)V

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mIMEStateListener:Lcom/mediatek/boostfwk/identify/ime/IMEIdentify$IMEStateListener;

    .line 267
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->initThread()V

    .line 268
    invoke-static {}, Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;->getInstance()Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mIMEStateListener:Lcom/mediatek/boostfwk/identify/ime/IMEIdentify$IMEStateListener;

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/identify/ime/IMEIdentify;->registerIMEStateListener(Lcom/mediatek/boostfwk/identify/ime/IMEIdentify$IMEStateListener;)V

    .line 269
    invoke-static {}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getInstance()Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 270
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityChangeListener:Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/info/ActivityInfo;->registerActivityListener(Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;)V

    .line 271
    return-void
.end method

.method private blacklist acquirePowerhal([II)V
    .registers 5
    .param p1, "perf_lock_rsc"    # [I
    .param p2, "duration"    # I

    .line 1504
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    if-eqz v0, :cond_e

    .line 1505
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    sget v1, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mMapHandle:I

    invoke-virtual {v0, v1, p2, p1}, Lcom/mediatek/powerhalmgr/PowerHalMgr;->perfLockAcquire(II[I)I

    move-result v0

    sput v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mMapHandle:I

    .line 1508
    :cond_e
    return-void
.end method

.method private blacklist checkTouchMoveBoostIfNeeded()V
    .registers 4

    .line 1589
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    if-eqz v0, :cond_18

    .line 1590
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_f

    .line 1591
    const-string v0, "ScrollPolicy"

    const-string v1, "Touch Move Boost : 90"

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1594
    :cond_f
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    sget v1, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->MTKPOWER_HINT_UX_TOUCH_MOVE:I

    const/16 v2, 0x5a

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/powerhalmgr/PowerHalMgr;->mtkPowerHint(II)V

    .line 1597
    :cond_18
    return-void
.end method

.method private blacklist commands2String([I)Ljava/lang/String;
    .registers 7
    .param p1, "commands"    # [I

    .line 1303
    if-eqz p1, :cond_88

    array-length v0, p1

    if-eqz v0, :cond_88

    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-nez v0, :cond_b

    goto/16 :goto_88

    .line 1306
    :cond_b
    const-string v0, ""

    .line 1307
    .local v0, "cStr":Ljava/lang/String;
    array-length v1, p1

    .line 1308
    .local v1, "l":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_f
    if-ge v2, v1, :cond_87

    .line 1309
    aget v3, p1, v2

    sparse-switch v3, :sswitch_data_8c

    .line 1323
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget v4, p1, v2

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_84

    .line 1320
    :sswitch_34
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " PERF_RES_FPS_FBT_RESCUE_ENABLE_PID "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1321
    goto :goto_84

    .line 1314
    :sswitch_48
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " PERF_RES_FPS_FPSGO_NOCTL "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1315
    goto :goto_84

    .line 1311
    :sswitch_5c
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " PERF_RES_FPS_FPSGO_CTL "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1312
    goto :goto_84

    .line 1317
    :sswitch_70
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " PERF_RES_FPS_FSTB_TARGET_FPS_PID "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1318
    nop

    .line 1308
    :goto_84
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    .line 1327
    .end local v2    # "i":I
    :cond_87
    return-object v0

    .line 1304
    .end local v0    # "cStr":Ljava/lang/String;
    .end local v1    # "l":I
    :cond_88
    :goto_88
    const-string v0, ""

    return-object v0

    nop

    :sswitch_data_8c
    .sparse-switch
        0x2000200 -> :sswitch_70
        0x2000300 -> :sswitch_5c
        0x2000400 -> :sswitch_48
        0x2000600 -> :sswitch_34
    .end sparse-switch
.end method

.method private blacklist controlFpsgoInternal([ILjava/lang/String;)V
    .registers 5
    .param p1, "perf_lock_rsc"    # [I
    .param p2, "logStr"    # Ljava/lang/String;

    .line 1290
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_24

    .line 1291
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " control Fpsgo "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1292
    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->commands2String([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1291
    const-string v1, "ScrollPolicy"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBeginAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1294
    :cond_24
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isSpecialPageDesign()Z

    move-result v0

    if-nez v0, :cond_3a

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 1295
    invoke-virtual {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isAOSPPageDesign()Z

    move-result v0

    if-eqz v0, :cond_3d

    .line 1296
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isDisableFrameDecision()Z

    move-result v0

    if-eqz v0, :cond_3d

    .line 1297
    :cond_3a
    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->perfLockAcquire([I)V

    .line 1299
    :cond_3d
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 1300
    return-void
.end method

.method private blacklist delayControlFpsgo(IZ)V
    .registers 8
    .param p1, "step"    # I
    .param p2, "enable"    # Z

    .line 958
    const/4 v0, 0x0

    const/16 v1, 0xb

    if-nez p2, :cond_e

    .line 959
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    invoke-virtual {v2, v1, v0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->removeMessages(ILjava/lang/Object;)V

    .line 961
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->waitingForReleaseFpsgoStep:I

    goto :goto_21

    .line 962
    :cond_e
    iget-boolean v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->waitingForReleaseFpsgo:Z

    if-nez v2, :cond_21

    .line 966
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    iget-object v3, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    .line 967
    invoke-virtual {v3, v1, v0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    sget-wide v3, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mDelayReleaseFpsTime:J

    .line 966
    invoke-virtual {v2, v0, v3, v4}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 969
    iput p1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->waitingForReleaseFpsgoStep:I

    .line 971
    :cond_21
    :goto_21
    iput-boolean p2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->waitingForReleaseFpsgo:Z

    .line 972
    return-void
.end method

.method private blacklist delayDisableTouchBoost()V
    .registers 5

    .line 1491
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    if-eqz v0, :cond_35

    .line 1492
    const/high16 v0, 0x447a0000    # 1000.0f

    invoke-static {}, Lcom/mediatek/boostfwk/info/ScrollState;->getRefreshRate()F

    move-result v1

    div-float/2addr v0, v1

    .line 1493
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getDisableTouchDelay()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v0, v1

    float-to-long v0, v0

    .line 1494
    .local v0, "disableTouchDelayTime":J
    sget-boolean v2, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v2, :cond_2e

    .line 1495
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "delayDisableTouchBoost: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ScrollPolicy"

    invoke-static {v3, v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1497
    :cond_2e
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    const/16 v3, 0x13

    invoke-virtual {v2, v3, v0, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->sendEmptyMessageDelayed(IJ)Z

    .line 1501
    .end local v0    # "disableTouchDelayTime":J
    :cond_35
    return-void
.end method

.method private blacklist delayReleaseTargetFPSInternal()V
    .registers 7

    .line 1360
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_b

    .line 1361
    const-string v0, "ScrollPolicy"

    const-string v1, "delay release Target FPS"

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBeginAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1363
    :cond_b
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->getRenderThreadTid()I

    move-result v0

    .line 1364
    .local v0, "renderThreadTid":I
    const/4 v1, 0x2

    new-array v2, v1, [I

    .line 1365
    .local v2, "perf_lock_rsc":[I
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isDisableFrameDecision()Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_23

    .line 1366
    const v3, 0x2000200

    aput v3, v2, v5

    .line 1367
    neg-int v3, v0

    aput v3, v2, v4

    goto :goto_27

    .line 1369
    :cond_23
    aput v5, v2, v4

    aput v5, v2, v5

    .line 1371
    :goto_27
    invoke-direct {p0, v5, v1, v2}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->releaseFPSGOControl(ZI[I)V

    .line 1372
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 1373
    return-void
.end method

.method private blacklist disableTouchBoost()V
    .registers 5

    .line 1511
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isInterruptTouchBoost()I

    move-result v0

    if-nez v0, :cond_7

    .line 1512
    return-void

    .line 1514
    :cond_7
    const v0, 0x3408500

    const/4 v1, 0x0

    filled-new-array {v0, v1}, [I

    move-result-object v0

    .line 1515
    .local v0, "perf_lock_rsc":[I
    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->perfLockAcquire([I)V

    .line 1517
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v2

    const/4 v3, 0x3

    if-lt v2, v3, :cond_24

    .line 1518
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    if-eqz v2, :cond_24

    .line 1519
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    sget v3, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->MTKPOWER_HINT_UX_TOUCH_MOVE:I

    invoke-virtual {v2, v3, v1}, Lcom/mediatek/powerhalmgr/PowerHalMgr;->mtkPowerHint(II)V

    .line 1522
    :cond_24
    return-void
.end method

.method private blacklist enableFPSGo(ZI)V
    .registers 14
    .param p1, "enable"    # Z
    .param p2, "step"    # I

    .line 882
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    const-string v1, "ScrollPolicy"

    if-eqz v0, :cond_23

    .line 883
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "enableFPSGo "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz p1, :cond_16

    const-string v2, "start"

    goto :goto_18

    :cond_16
    const-string v2, "stop"

    :goto_18
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBeginAndLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 885
    :cond_23
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    const/16 v2, 0xc

    invoke-virtual {v0, v2}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->removeMessages(I)V

    .line 886
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    const/16 v3, 0xf

    invoke-virtual {v0, v3}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->removeMessages(I)V

    .line 887
    if-eqz p1, :cond_51

    .line 888
    const/4 v0, 0x1

    invoke-direct {p0, v0, p2}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->releaseFPSGOControl(ZI)V

    .line 890
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->useFPSGo:Z

    if-eqz v0, :cond_da

    .line 891
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    .line 892
    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 894
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getVerticalScrollDuration()I

    move-result v2

    int-to-long v2, v2

    sget-wide v4, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mCheckFPSTime:J

    sub-long/2addr v2, v4

    .line 891
    invoke-virtual {v0, v1, v2, v3}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto/16 :goto_da

    .line 897
    :cond_51
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_79

    .line 898
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "App Moving but no up, continue fpsgo "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mIsAppMoving:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v4, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mLastUserDownTimeMS:J

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 901
    :cond_79
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    const/4 v2, 0x2

    if-le v0, v2, :cond_d6

    iget v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mIsAppMoving:I

    const/16 v2, 0x64

    if-le v0, v2, :cond_d6

    iget-wide v4, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mLastUserDownTimeMS:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-lez v0, :cond_d6

    .line 906
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mLastUserDownTimeMS:J

    sub-long/2addr v4, v6

    .line 907
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getVerticalScrollDuration()I

    move-result v0

    int-to-long v6, v0

    sget-wide v8, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mCheckFPSTime:J

    sub-long/2addr v6, v8

    const-wide/16 v8, 0x32

    sub-long/2addr v6, v8

    cmp-long v0, v4, v6

    if-lez v0, :cond_d6

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 908
    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v0

    if-eqz v0, :cond_d6

    .line 910
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_b6

    .line 911
    const-string v0, "App Moving but no up, continue fpsgo, start check"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 913
    :cond_b6
    iget-object v4, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    .line 914
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v8

    .line 913
    const-string v5, "Chrome_InProcGp"

    const-string v6, "Chrome_InProcGp,Chrome_IOThread,hippy.js,CrGpuMain,AcquireImageThr"

    const/4 v7, 0x5

    const/16 v9, 0x40

    const/4 v10, 0x1

    invoke-virtual/range {v4 .. v10}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mtkSetSbePolicy(Ljava/lang/String;Ljava/lang/String;IIII)I

    .line 916
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    .line 917
    const/4 v2, -0x1

    invoke-virtual {v1, v3, p2, v2}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    sget-wide v2, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mGameModeCheckTime:J

    .line 916
    invoke-virtual {v0, v1, v2, v3}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_da

    .line 921
    :cond_d6
    const/4 v0, 0x0

    invoke-direct {p0, v0, p2}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->releaseFPSGOControl(ZI)V

    .line 924
    :cond_da
    :goto_da
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 925
    return-void
.end method

.method private blacklist enableScrollingCommonCMD(Z)V
    .registers 8
    .param p1, "enable"    # Z

    .line 1525
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->ENABLE_SCROLL_COMMON_POLICY:Z

    if-eqz v0, :cond_91

    .line 1526
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getScollPolicyType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_d

    goto/16 :goto_91

    .line 1530
    :cond_d
    iput-boolean p1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mCommonPolicyEnabled:Z

    .line 1531
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->removeMessages(I)V

    .line 1532
    const-string v0, "ScrollPolicy"

    if-eqz p1, :cond_6c

    .line 1533
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v2

    const/4 v3, 0x4

    if-lt v2, v3, :cond_27

    .line 1534
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->getScrollCommonCMD()I

    move-result v2

    sput v2, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mLastScrollCommonCMD:I

    .line 1536
    :cond_27
    sget-boolean v2, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v2, :cond_43

    .line 1537
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Enable MTKPOWER_HINT_UX_SCROLLING_COMMON cmd="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v3, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mLastScrollCommonCMD:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1540
    :cond_43
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    sget v2, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mLastScrollCommonCMD:I

    .line 1541
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getVerticalScrollDuration()I

    move-result v3

    .line 1540
    invoke-virtual {v0, v2, v3}, Lcom/mediatek/powerhalmgr/PowerHalMgr;->mtkPowerHint(II)V

    .line 1542
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isSpecialPageDesign()Z

    move-result v0

    if-nez v0, :cond_5e

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mIsRealAOSPPage:Z

    if-eqz v0, :cond_5e

    sget-boolean v0, Lcom/mediatek/boostfwk/utils/Config;->checkCommonPolicyForALL:Z

    if-eqz v0, :cond_90

    .line 1548
    :cond_5e
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    .line 1550
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getVerticalScrollDuration()I

    move-result v2

    int-to-long v2, v2

    sget-wide v4, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mCheckCommonPolicyTime:J

    add-long/2addr v2, v4

    .line 1548
    invoke-virtual {v0, v1, v2, v3}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_90

    .line 1553
    :cond_6c
    sget-boolean v1, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v1, :cond_88

    .line 1554
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Disable MTKPOWER_HINT_UX_SCROLLING_COMMON cmd="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mLastScrollCommonCMD:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1557
    :cond_88
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    sget v1, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mLastScrollCommonCMD:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/powerhalmgr/PowerHalMgr;->mtkPowerHint(II)V

    .line 1559
    :cond_90
    :goto_90
    return-void

    .line 1527
    :cond_91
    :goto_91
    return-void
.end method

.method private blacklist fpsgoCtrlPagesIfNeed(Z)V
    .registers 17
    .param p1, "isBegin"    # Z

    .line 1099
    move-object v0, p0

    move/from16 v8, p1

    sget-boolean v1, Lcom/mediatek/boostfwk/utils/Config;->enableScrollFloor:Z

    if-eqz v1, :cond_8

    .line 1100
    return-void

    .line 1103
    :cond_8
    iget-object v1, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    if-nez v1, :cond_12

    .line 1104
    invoke-static {}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->getInstance()Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    move-result-object v1

    iput-object v1, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    .line 1107
    :cond_12
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v1

    const-string v9, " "

    const-string v10, " try ctrl render->"

    const/4 v2, 0x4

    const-string v11, "ScrollPolicy"

    if-lt v1, v2, :cond_a5

    .line 1108
    iget-object v1, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v1, v2}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v1

    if-eqz v1, :cond_fe

    .line 1109
    sget-boolean v1, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v1, :cond_41

    .line 1110
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " PAGE_TYPE_WEBVIEW for renderCrGpuMain Chrome_InProcGp "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBeginAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1115
    :cond_41
    iget-object v1, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 1116
    invoke-virtual {v1, v2}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getRendersByPageType(I)Ljava/util/List;

    move-result-object v12

    .line 1118
    .local v12, "webviewRenders":Ljava/util/List;, "Ljava/util/List<Lcom/mediatek/boostfwk/info/RenderInfo;>;"
    if-eqz v12, :cond_8e

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_8e

    .line 1119
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_53
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8e

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v14, v1

    check-cast v14, Lcom/mediatek/boostfwk/info/RenderInfo;

    .line 1120
    .local v14, "render":Lcom/mediatek/boostfwk/info/RenderInfo;
    sget-boolean v1, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v1, :cond_78

    .line 1121
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1123
    :cond_78
    iget-object v1, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    invoke-virtual {v14}, Lcom/mediatek/boostfwk/info/RenderInfo;->getRenderName()Ljava/lang/String;

    move-result-object v2

    .line 1124
    invoke-virtual {v14}, Lcom/mediatek/boostfwk/info/RenderInfo;->getRenderPid()I

    move-result v5

    .line 1125
    nop

    .line 1123
    const-string v3, ""

    const/4 v4, 0x0

    const/16 v6, 0x137

    move/from16 v7, p1

    invoke-virtual/range {v1 .. v7}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mtkSetSbePolicy(Ljava/lang/String;Ljava/lang/String;IIII)I

    .line 1126
    .end local v14    # "render":Lcom/mediatek/boostfwk/info/RenderInfo;
    goto :goto_53

    .line 1129
    :cond_8e
    iget-object v1, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    .line 1130
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v5

    .line 1131
    nop

    .line 1129
    const-string v2, "Chrome_InProcGp"

    const-string v3, ""

    const/4 v4, 0x0

    const/16 v6, 0x137

    move/from16 v7, p1

    invoke-virtual/range {v1 .. v7}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mtkSetSbePolicy(Ljava/lang/String;Ljava/lang/String;IIII)I

    .line 1132
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 1133
    .end local v12    # "webviewRenders":Ljava/util/List;, "Ljava/util/List<Lcom/mediatek/boostfwk/info/RenderInfo;>;"
    goto :goto_fe

    .line 1135
    :cond_a5
    iget-object v1, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v1, v2}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v1

    if-eqz v1, :cond_fe

    .line 1136
    sget-boolean v1, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v1, :cond_d1

    .line 1137
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " PAGE_TYPE_WEBVIEW for renderCrGpuMain Chrome_InProcGp"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWebviewRenderPid:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBeginAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1141
    :cond_d1
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->getWebViewRenderPid()I

    move-result v1

    if-lez v1, :cond_e8

    .line 1142
    iget-object v1, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    sget v5, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWebviewRenderPid:I

    .line 1143
    nop

    .line 1142
    const-string v2, "CrGpuMain"

    const-string v3, ""

    const/4 v4, 0x0

    const/16 v6, 0x137

    move/from16 v7, p1

    invoke-virtual/range {v1 .. v7}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mtkSetSbePolicy(Ljava/lang/String;Ljava/lang/String;IIII)I

    .line 1145
    :cond_e8
    iget-object v1, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    .line 1146
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v5

    .line 1147
    nop

    .line 1145
    const-string v2, "Chrome_InProcGp"

    const-string v3, ""

    const/4 v4, 0x0

    const/16 v6, 0x137

    move/from16 v7, p1

    invoke-virtual/range {v1 .. v7}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mtkSetSbePolicy(Ljava/lang/String;Ljava/lang/String;IIII)I

    .line 1148
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 1152
    :cond_fe
    :goto_fe
    iget-object v1, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v1

    if-eqz v1, :cond_1a2

    .line 1153
    iget-object v1, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 1154
    invoke-virtual {v1, v2}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getRendersByPageType(I)Ljava/util/List;

    move-result-object v12

    .line 1155
    .local v12, "renders":Ljava/util/List;, "Ljava/util/List<Lcom/mediatek/boostfwk/info/RenderInfo;>;"
    sget-boolean v1, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v1, :cond_134

    .line 1156
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " PAGE_TYPE_FLUTTER "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1157
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1156
    invoke-static {v11, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBeginAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1159
    :cond_134
    const/4 v1, 0x0

    move v13, v1

    .local v13, "i":I
    :goto_136
    sget-object v1, Lcom/mediatek/boostfwk/utils/TasksUtil;->FLUTTER_RENDER_TASK:[Ljava/lang/String;

    array-length v1, v1

    if-ge v13, v1, :cond_153

    .line 1160
    iget-object v1, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    sget-object v2, Lcom/mediatek/boostfwk/utils/TasksUtil;->FLUTTER_RENDER_TASK:[Ljava/lang/String;

    aget-object v2, v2, v13

    .line 1161
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v5

    .line 1162
    nop

    .line 1160
    const-string v3, "1.ui"

    const/4 v4, 0x1

    const/16 v6, 0x137

    move/from16 v7, p1

    invoke-virtual/range {v1 .. v7}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mtkSetSbePolicy(Ljava/lang/String;Ljava/lang/String;IIII)I

    .line 1159
    add-int/lit8 v13, v13, 0x1

    goto :goto_136

    .line 1165
    .end local v13    # "i":I
    :cond_153
    if-eqz v12, :cond_19f

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_19f

    .line 1166
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_15f
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_19f

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v14, v1

    check-cast v14, Lcom/mediatek/boostfwk/info/RenderInfo;

    .line 1167
    .restart local v14    # "render":Lcom/mediatek/boostfwk/info/RenderInfo;
    sget-boolean v1, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v1, :cond_184

    .line 1168
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1170
    :cond_184
    iget-object v1, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    invoke-virtual {v14}, Lcom/mediatek/boostfwk/info/RenderInfo;->getRenderName()Ljava/lang/String;

    move-result-object v2

    .line 1171
    invoke-virtual {v14}, Lcom/mediatek/boostfwk/info/RenderInfo;->getKnownDepNameStr()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v14}, Lcom/mediatek/boostfwk/info/RenderInfo;->getKnownDepSize()I

    move-result v4

    .line 1172
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v5

    .line 1173
    nop

    .line 1170
    const/16 v6, 0x137

    move/from16 v7, p1

    invoke-virtual/range {v1 .. v7}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mtkSetSbePolicy(Ljava/lang/String;Ljava/lang/String;IIII)I

    .line 1174
    .end local v14    # "render":Lcom/mediatek/boostfwk/info/RenderInfo;
    goto :goto_15f

    .line 1176
    :cond_19f
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 1179
    .end local v12    # "renders":Ljava/util/List;, "Ljava/util/List<Lcom/mediatek/boostfwk/info/RenderInfo;>;"
    :cond_1a2
    iget-object v1, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    const/16 v12, 0x100

    invoke-virtual {v1, v12}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v1

    if-eqz v1, :cond_27f

    iget-object v1, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    iget-object v1, v1, Lcom/mediatek/boostfwk/info/ActivityInfo;->mGLTaskName:Ljava/lang/String;

    if-eqz v1, :cond_27f

    .line 1181
    sget-boolean v1, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v1, :cond_1d8

    .line 1182
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " PAGE_TYPE_SPECIAL_DESIGN_MAP "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    iget-object v2, v2, Lcom/mediatek/boostfwk/info/ActivityInfo;->mGLTaskName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBeginAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1185
    :cond_1d8
    iget-object v1, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    iget-object v2, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    iget-object v2, v2, Lcom/mediatek/boostfwk/info/ActivityInfo;->mGLTaskName:Ljava/lang/String;

    .line 1186
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v5

    .line 1185
    const-string v3, ""

    const/4 v4, 0x0

    const/16 v6, 0x35

    move/from16 v7, p1

    invoke-virtual/range {v1 .. v7}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mtkSetSbePolicy(Ljava/lang/String;Ljava/lang/String;IIII)I

    .line 1190
    iget-object v1, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    iget-object v1, v1, Lcom/mediatek/boostfwk/info/ActivityInfo;->mGLTaskName:Ljava/lang/String;

    sget-object v2, Lcom/mediatek/boostfwk/utils/TasksUtil;->GL_MAP_TASKS:[Ljava/lang/String;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_27c

    .line 1191
    iget-object v1, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 1192
    invoke-virtual {v1, v12}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getRendersByPageType(I)Ljava/util/List;

    move-result-object v1

    .line 1193
    .local v1, "renders":Ljava/util/List;, "Ljava/util/List<Lcom/mediatek/boostfwk/info/RenderInfo;>;"
    const/4 v2, 0x0

    .line 1194
    .local v2, "tid":I
    if-eqz v1, :cond_22a

    .line 1195
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :cond_22a

    .line 1196
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mediatek/boostfwk/info/RenderInfo;

    invoke-virtual {v4}, Lcom/mediatek/boostfwk/info/RenderInfo;->getKnownDepSize()I

    move-result v4

    if-lez v4, :cond_22a

    .line 1197
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mediatek/boostfwk/info/RenderInfo;

    invoke-virtual {v4}, Lcom/mediatek/boostfwk/info/RenderInfo;->getKnownDepTidList()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 1199
    :cond_22a
    if-lez v2, :cond_27c

    .line 1200
    sget-boolean v4, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v4, :cond_250

    if-eqz v1, :cond_250

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :cond_250

    .line 1201
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v11, v3}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1204
    :cond_250
    if-eqz v8, :cond_25f

    .line 1205
    const v3, 0x1444600

    const/16 v4, 0x46

    const v5, 0x1444400

    filled-new-array {v5, v2, v3, v4}, [I

    move-result-object v3

    .local v3, "perf_lock_rsc":[I
    goto :goto_275

    .line 1208
    .end local v3    # "perf_lock_rsc":[I
    :cond_25f
    const v3, 0x1444500

    filled-new-array {v3, v2}, [I

    move-result-object v3

    .line 1209
    .restart local v3    # "perf_lock_rsc":[I
    sget v4, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mMapHandle:I

    if-lez v4, :cond_275

    iget-object v4, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    if-eqz v4, :cond_275

    .line 1210
    iget-object v4, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    sget v5, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mMapHandle:I

    invoke-virtual {v4, v5}, Lcom/mediatek/powerhalmgr/PowerHalMgr;->perfLockRelease(I)V

    .line 1213
    :cond_275
    :goto_275
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getVerticalScrollDuration()I

    move-result v4

    invoke-direct {p0, v3, v4}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->acquirePowerhal([II)V

    .line 1216
    .end local v1    # "renders":Ljava/util/List;, "Ljava/util/List<Lcom/mediatek/boostfwk/info/RenderInfo;>;"
    .end local v2    # "tid":I
    .end local v3    # "perf_lock_rsc":[I
    :cond_27c
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 1219
    :cond_27f
    iget-object v1, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    const/16 v2, 0x800

    invoke-virtual {v1, v2}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v1

    if-eqz v1, :cond_2db

    .line 1220
    iget-object v1, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 1221
    invoke-virtual {v1, v2}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getRendersByPageType(I)Ljava/util/List;

    move-result-object v9

    .line 1223
    .local v9, "renders":Ljava/util/List;, "Ljava/util/List<Lcom/mediatek/boostfwk/info/RenderInfo;>;"
    if-eqz v9, :cond_2db

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_2db

    .line 1224
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_29b
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2db

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v13, v1

    check-cast v13, Lcom/mediatek/boostfwk/info/RenderInfo;

    .line 1225
    .local v13, "render":Lcom/mediatek/boostfwk/info/RenderInfo;
    sget-boolean v1, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v1, :cond_2c0

    .line 1226
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1228
    :cond_2c0
    iget-object v1, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    invoke-virtual {v13}, Lcom/mediatek/boostfwk/info/RenderInfo;->getRenderName()Ljava/lang/String;

    move-result-object v2

    .line 1229
    invoke-virtual {v13}, Lcom/mediatek/boostfwk/info/RenderInfo;->getKnownDepNameStr()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v13}, Lcom/mediatek/boostfwk/info/RenderInfo;->getKnownDepSize()I

    move-result v4

    .line 1230
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v5

    .line 1231
    nop

    .line 1228
    const/16 v6, 0x137

    move/from16 v7, p1

    invoke-virtual/range {v1 .. v7}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mtkSetSbePolicy(Ljava/lang/String;Ljava/lang/String;IIII)I

    .line 1232
    .end local v13    # "render":Lcom/mediatek/boostfwk/info/RenderInfo;
    goto :goto_29b

    .line 1235
    .end local v9    # "renders":Ljava/util/List;, "Ljava/util/List<Lcom/mediatek/boostfwk/info/RenderInfo;>;"
    :cond_2db
    return-void
.end method

.method private blacklist fpsgoReleaseCtrlPages(I)V
    .registers 21
    .param p1, "pageType"    # I

    .line 1238
    move-object/from16 v0, p0

    const/4 v1, 0x0

    const-string v2, "ScrollPolicy"

    sparse-switch p1, :sswitch_data_c8

    goto/16 :goto_c6

    .line 1260
    :sswitch_a
    iget-object v3, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    if-eqz v3, :cond_c6

    .line 1261
    iget-object v3, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 1262
    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getRendersByPageType(I)Ljava/util/List;

    move-result-object v3

    .line 1263
    .local v3, "renders":Ljava/util/List;, "Ljava/util/List<Lcom/mediatek/boostfwk/info/RenderInfo;>;"
    sget-boolean v4, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v4, :cond_1f

    .line 1264
    const-string v4, "fpsgoReleaseCtrlPages-PAGE_TYPE_FLUTTER"

    invoke-static {v2, v4}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBeginAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1266
    :cond_1f
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_20
    sget-object v4, Lcom/mediatek/boostfwk/utils/TasksUtil;->FLUTTER_RENDER_TASK:[Ljava/lang/String;

    array-length v4, v4

    if-ge v2, v4, :cond_3b

    .line 1267
    iget-object v5, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    sget-object v4, Lcom/mediatek/boostfwk/utils/TasksUtil;->FLUTTER_RENDER_TASK:[Ljava/lang/String;

    aget-object v6, v4, v2

    .line 1268
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v9

    .line 1267
    const-string v7, "1.ui"

    const/4 v8, 0x1

    const/16 v10, 0x137

    const/4 v11, 0x0

    invoke-virtual/range {v5 .. v11}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mtkSetSbePolicy(Ljava/lang/String;Ljava/lang/String;IIII)I

    .line 1266
    add-int/lit8 v2, v2, 0x1

    goto :goto_20

    .line 1272
    .end local v2    # "i":I
    :cond_3b
    if-eqz v3, :cond_6c

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_6c

    .line 1273
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_47
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mediatek/boostfwk/info/RenderInfo;

    .line 1274
    .local v4, "render":Lcom/mediatek/boostfwk/info/RenderInfo;
    iget-object v5, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    invoke-virtual {v4}, Lcom/mediatek/boostfwk/info/RenderInfo;->getRenderName()Ljava/lang/String;

    move-result-object v6

    .line 1275
    invoke-virtual {v4}, Lcom/mediatek/boostfwk/info/RenderInfo;->getKnownDepNameStr()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4}, Lcom/mediatek/boostfwk/info/RenderInfo;->getKnownDepSize()I

    move-result v8

    .line 1276
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v9

    .line 1274
    const/16 v10, 0x137

    const/4 v11, 0x0

    invoke-virtual/range {v5 .. v11}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mtkSetSbePolicy(Ljava/lang/String;Ljava/lang/String;IIII)I

    .line 1277
    .end local v4    # "render":Lcom/mediatek/boostfwk/info/RenderInfo;
    goto :goto_47

    .line 1279
    :cond_6c
    iput-boolean v1, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mIsFlutterRunningControl:Z

    .line 1280
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 1281
    .end local v3    # "renders":Ljava/util/List;, "Ljava/util/List<Lcom/mediatek/boostfwk/info/RenderInfo;>;"
    goto :goto_c6

    .line 1240
    :sswitch_72
    sget-boolean v3, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v3, :cond_7b

    .line 1241
    const-string v3, " fpsgoReleaseCtrlPages - PAGE_TYPE_WEBVIEW"

    invoke-static {v2, v3}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBeginAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1244
    :cond_7b
    iget-object v2, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 1245
    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getRendersByPageType(I)Ljava/util/List;

    move-result-object v2

    .line 1247
    .local v2, "webviewRenders":Ljava/util/List;, "Ljava/util/List<Lcom/mediatek/boostfwk/info/RenderInfo;>;"
    if-eqz v2, :cond_ae

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_ae

    .line 1248
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_8e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_ae

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mediatek/boostfwk/info/RenderInfo;

    .line 1249
    .restart local v4    # "render":Lcom/mediatek/boostfwk/info/RenderInfo;
    iget-object v5, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    invoke-virtual {v4}, Lcom/mediatek/boostfwk/info/RenderInfo;->getRenderName()Ljava/lang/String;

    move-result-object v6

    .line 1250
    invoke-virtual {v4}, Lcom/mediatek/boostfwk/info/RenderInfo;->getRenderPid()I

    move-result v9

    .line 1249
    const-string v7, ""

    const/4 v8, 0x0

    const/16 v10, 0x137

    const/4 v11, 0x0

    invoke-virtual/range {v5 .. v11}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mtkSetSbePolicy(Ljava/lang/String;Ljava/lang/String;IIII)I

    .line 1251
    .end local v4    # "render":Lcom/mediatek/boostfwk/info/RenderInfo;
    goto :goto_8e

    .line 1254
    :cond_ae
    iget-object v12, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    .line 1255
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v16

    .line 1254
    const-string v13, "Chrome_InProcGp"

    const-string v14, ""

    const/4 v15, 0x0

    const/16 v17, 0x137

    const/16 v18, 0x0

    invoke-virtual/range {v12 .. v18}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mtkSetSbePolicy(Ljava/lang/String;Ljava/lang/String;IIII)I

    .line 1256
    iput-boolean v1, v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mIsWebViewRunningControl:Z

    .line 1257
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 1258
    nop

    .line 1287
    .end local v2    # "webviewRenders":Ljava/util/List;, "Ljava/util/List<Lcom/mediatek/boostfwk/info/RenderInfo;>;"
    :cond_c6
    :goto_c6
    return-void

    nop

    :sswitch_data_c8
    .sparse-switch
        0x4 -> :sswitch_72
        0x8 -> :sswitch_a
    .end sparse-switch
.end method

.method public static blacklist getInstance()Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;
    .registers 2

    .line 256
    sget-object v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->sInstance:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    if-nez v0, :cond_17

    .line 257
    sget-object v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 258
    :try_start_7
    sget-object v1, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->sInstance:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    if-nez v1, :cond_12

    .line 259
    new-instance v1, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    invoke-direct {v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;-><init>()V

    sput-object v1, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->sInstance:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    .line 261
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 263
    :cond_17
    :goto_17
    sget-object v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->sInstance:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    return-object v0
.end method

.method private blacklist getPowerHalWrapper()Lcom/mediatek/powerhalwrapper/PowerHalWrapper;
    .registers 2

    .line 875
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    if-nez v0, :cond_a

    .line 876
    invoke-static {}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->getInstance()Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    .line 878
    :cond_a
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    return-object v0
.end method

.method private blacklist getRenderThreadTid()I
    .registers 2

    .line 1433
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getRenderThreadTid()I

    move-result v0

    return v0
.end method

.method private blacklist getScrollCommonCMD()I
    .registers 6

    .line 1562
    sget v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->MTKPOWER_HINT_UX_SCROLLING_COMMON:I

    .line 1563
    .local v0, "cmd":I
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    if-nez v1, :cond_7

    .line 1564
    return v0

    .line 1566
    :cond_7
    const/4 v1, 0x0

    .line 1567
    .local v1, "mode":I
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v2}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isAOSPPageDesign()Z

    move-result v2

    if-eqz v2, :cond_15

    .line 1568
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getScrollCommonHwuiMode()I

    move-result v1

    goto :goto_19

    .line 1570
    :cond_15
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getScrollCommonNonHwuiMode()I

    move-result v1

    .line 1572
    :goto_19
    invoke-static {}, Lcom/mediatek/boostfwk/info/ScrollState;->getRefreshRate()F

    move-result v2

    .line 1573
    .local v2, "refreshRate":F
    const/high16 v3, 0x42740000    # 61.0f

    cmpg-float v4, v2, v3

    if-gez v4, :cond_2a

    and-int/lit8 v4, v1, 0x1

    if-eqz v4, :cond_2a

    .line 1574
    sget v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->MTKPOWER_HINT_UX_SCROLLING_COMMON_MASK:I

    goto :goto_45

    .line 1575
    :cond_2a
    cmpl-float v3, v2, v3

    const/high16 v4, 0x42b60000    # 91.0f

    if-ltz v3, :cond_3b

    cmpg-float v3, v2, v4

    if-gez v3, :cond_3b

    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_3b

    .line 1577
    sget v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->MTKPOWER_HINT_UX_SCROLLING_COMMON_MASK:I

    goto :goto_45

    .line 1578
    :cond_3b
    cmpl-float v3, v2, v4

    if-ltz v3, :cond_45

    and-int/lit8 v3, v1, 0x4

    if-eqz v3, :cond_45

    .line 1579
    sget v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->MTKPOWER_HINT_UX_SCROLLING_COMMON_MASK:I

    .line 1581
    :cond_45
    :goto_45
    sget-boolean v3, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v3, :cond_75

    .line 1582
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "final scroll cmd="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " refreshRate="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " mode="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "ScrollPolicy"

    invoke-static {v4, v3}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1585
    :cond_75
    return v0
.end method

.method private blacklist getSplineDeceleration(I)D
    .registers 5
    .param p1, "velocity"    # I

    .line 747
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3eb33333    # 0.35f

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mFlingFriction:F

    iget v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPhysicalCoeff:F

    mul-float/2addr v1, v2

    div-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    return-wide v0
.end method

.method private blacklist getSplineFlingDuration(I)I
    .registers 10
    .param p1, "velocity"    # I

    .line 708
    iget v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mScrollerDuration:I

    if-lez v0, :cond_7

    .line 709
    iget v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mScrollerDuration:I

    return v0

    .line 713
    :cond_7
    iget v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWebViewRunningState:I

    sget v1, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->RUNNING_STATE_RUNNING:I

    if-ne v0, v1, :cond_75

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 714
    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v0

    if-eqz v0, :cond_75

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 715
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v0

    if-nez v0, :cond_75

    .line 717
    iget v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->ppi:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_5d

    .line 718
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 719
    .local v0, "context":Landroid/content/Context;
    if-eqz v0, :cond_58

    .line 720
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x43200000    # 160.0f

    mul-float/2addr v2, v3

    iput v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->ppi:F

    .line 722
    iget v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->ppi:F

    cmpg-float v2, v2, v1

    if-gtz v2, :cond_4b

    .line 724
    iput v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->ppi:F

    .line 725
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getVerticalScrollDuration()I

    move-result v1

    return v1

    .line 728
    :cond_4b
    const v1, 0x43c10b3d

    iget v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->ppi:F

    mul-float/2addr v2, v1

    const v1, 0x3f570a3d    # 0.84f

    mul-float/2addr v2, v1

    iput v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPhysicalCoeff:F

    goto :goto_5d

    .line 733
    :cond_58
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getVerticalScrollDuration()I

    move-result v1

    return v1

    .line 737
    .end local v0    # "context":Landroid/content/Context;
    :cond_5d
    :goto_5d
    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->getSplineDeceleration(I)D

    move-result-wide v0

    .line 738
    .local v0, "l":D
    sget v2, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->DECELERATION_RATE:F

    float-to-double v2, v2

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v2, v4

    .line 739
    .local v2, "decelMinusOne":D
    div-double v4, v0, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    const-wide v6, 0x408f400000000000L    # 1000.0

    mul-double/2addr v4, v6

    double-to-int v4, v4

    return v4

    .line 743
    .end local v0    # "l":D
    .end local v2    # "decelMinusOne":D
    :cond_75
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getVerticalScrollDuration()I

    move-result v0

    return v0
.end method

.method private blacklist getWebViewRenderPid()I
    .registers 4

    .line 1437
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getWebViewRenderPid()I

    move-result v0

    .line 1438
    .local v0, "tmpTid":I
    if-lez v0, :cond_a

    .line 1439
    sput v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWebviewRenderPid:I

    .line 1441
    :cond_a
    sget-boolean v1, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v1, :cond_28

    .line 1442
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getWebViewRenderTid webviewPid= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWebviewRenderPid:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ScrollPolicy"

    invoke-static {v2, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1444
    :cond_28
    sget v1, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWebviewRenderPid:I

    return v1
.end method

.method private blacklist initThread()V
    .registers 4

    .line 274
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerThread:Landroid/os/HandlerThread;

    const-string v1, "ScrollPolicy"

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    if-eqz v0, :cond_1e

    .line 276
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v0

    if-eqz v0, :cond_3f

    .line 277
    const-string v0, "re-init"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogi(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3f

    .line 280
    :cond_1e
    new-instance v0, Landroid/os/HandlerThread;

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerThread:Landroid/os/HandlerThread;

    .line 281
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 282
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    .line 283
    .local v0, "looper":Landroid/os/Looper;
    if-nez v0, :cond_38

    .line 284
    const-string v2, "Thread looper is null"

    invoke-static {v1, v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3f

    .line 286
    :cond_38
    new-instance v1, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    invoke-direct {v1, p0, v0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;-><init>(Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    .line 289
    .end local v0    # "looper":Landroid/os/Looper;
    :cond_3f
    :goto_3f
    return-void
.end method

.method private blacklist mtkScrollingFlingPolicy(Z)V
    .registers 3
    .param p1, "enable"    # Z

    .line 620
    const/4 v0, -0x1

    invoke-direct {p0, p1, v0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mtkScrollingFlingPolicy(ZI)V

    .line 621
    return-void
.end method

.method private blacklist mtkScrollingFlingPolicy(ZI)V
    .registers 11
    .param p1, "enable"    # Z
    .param p2, "velocity"    # I

    .line 632
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    const-string v1, "ScrollPolicy"

    if-nez v0, :cond_c

    .line 633
    const-string v0, "mPowerHalService is null"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogw(Ljava/lang/String;Ljava/lang/String;)V

    .line 634
    return-void

    .line 636
    :cond_c
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    const/4 v2, 0x4

    if-eqz v0, :cond_80

    .line 637
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mtkScrollingFlingPolicyWithVelocity "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 638
    if-eqz p1, :cond_21

    const-string v3, "start"

    goto :goto_23

    :cond_21
    const-string v3, "stop"

    :goto_23
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v4, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mFlingPolicyExeCount:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v3, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->useFPSGo:Z

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " velocity = "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " isFlutter "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 641
    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " isWebView "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 642
    invoke-virtual {v3, v2}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " pageType "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 643
    invoke-virtual {v3}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getPageType()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 637
    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBeginAndLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 645
    :cond_80
    const/4 v0, 0x0

    const/16 v3, 0xa

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz p1, :cond_10d

    .line 646
    sget v6, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mFlingPolicyExeCount:I

    if-nez v6, :cond_170

    sget-boolean v6, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->useFPSGo:Z

    if-nez v6, :cond_170

    .line 647
    iput-boolean v4, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mIsRealAOSPPage:Z

    .line 649
    const/4 v4, 0x0

    .line 650
    .local v4, "duration":I
    const/4 v6, 0x3

    if-gtz p2, :cond_99

    iget v7, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mScrollerDuration:I

    if-lez v7, :cond_b6

    .line 651
    :cond_99
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v7

    if-lt v7, v2, :cond_b6

    .line 652
    iget v7, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->scrollingFingStep:I

    if-ne v7, v6, :cond_a8

    .line 653
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getHorizontalScrollDuration()I

    move-result v6

    goto :goto_b4

    .line 654
    :cond_a8
    invoke-direct {p0, p2}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->getSplineFlingDuration(I)I

    move-result v6

    .line 655
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getVerticalScrollDuration()I

    move-result v7

    .line 654
    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    :goto_b4
    move v4, v6

    goto :goto_c4

    .line 657
    :cond_b6
    iget v7, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->scrollingFingStep:I

    if-ne v7, v6, :cond_bf

    .line 658
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getHorizontalScrollDuration()I

    move-result v6

    goto :goto_c3

    :cond_bf
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getVerticalScrollDuration()I

    move-result v6

    :goto_c3
    move v4, v6

    .line 660
    :goto_c4
    sget-boolean v6, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v6, :cond_de

    .line 661
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "FlingPolicyWithVelocity  duration = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 665
    :cond_de
    sget v1, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->MTKPOWER_HINT_UX_SCROLLING:I

    invoke-direct {p0, v1, v4}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->powerHintUxScrollPolicy(II)V

    .line 666
    invoke-static {v5}, Lcom/mediatek/boostfwk/info/ScrollState;->onGestureFling(Z)V

    .line 667
    iget v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->scrollingFingStep:I

    invoke-direct {p0, v5, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->enableFPSGo(ZI)V

    .line 668
    sget v1, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mFlingPolicyExeCount:I

    add-int/2addr v1, v5

    sput v1, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mFlingPolicyExeCount:I

    .line 669
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    invoke-virtual {v1, v3, v0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->removeMessages(ILjava/lang/Object;)V

    .line 670
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    iget-object v5, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    .line 671
    invoke-virtual {v5, v3, v0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    int-to-long v5, v4

    .line 670
    invoke-virtual {v1, v0, v5, v6}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 675
    if-lez p2, :cond_10c

    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    if-lt v0, v2, :cond_10c

    .line 678
    invoke-direct {p0, v2}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->startSpecialPageRunningCheck(I)V

    .line 680
    .end local v4    # "duration":I
    :cond_10c
    goto :goto_170

    .line 682
    :cond_10d
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v2}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isAOSPPageDesign()Z

    move-result v2

    if-eqz v2, :cond_152

    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 683
    const/16 v6, 0x400

    invoke-virtual {v2, v6}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v2

    if-nez v2, :cond_152

    iget v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mAOSPHintCount:I

    if-nez v2, :cond_152

    .line 685
    const-string v2, "SBE"

    const-string v6, "this page is abnormal implementation"

    invoke-static {v2, v6}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLoge(Ljava/lang/String;Ljava/lang/String;)V

    .line 686
    sget-boolean v2, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v2, :cond_152

    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v2}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getContext()Landroid/content/Context;

    move-result-object v2

    if-eqz v2, :cond_152

    .line 687
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "this page is abnormal implementation ac="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v6, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 688
    invoke-virtual {v6}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 687
    invoke-static {v1, v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 691
    :cond_152
    invoke-static {v4}, Lcom/mediatek/boostfwk/info/ScrollState;->onGestureFling(Z)V

    .line 692
    sput v4, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mFlingPolicyExeCount:I

    .line 693
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    invoke-virtual {v1, v3, v0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->removeMessages(ILjava/lang/Object;)V

    .line 694
    sget v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->MTKPOWER_HINT_UX_SCROLLING:I

    invoke-direct {p0, v0, v4}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->powerHintUxScrollPolicy(II)V

    .line 695
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->useFPSGo:Z

    if-eqz v0, :cond_16b

    .line 696
    iget v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->scrollingFingStep:I

    invoke-direct {p0, v5, v0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->enableFPSGo(ZI)V

    goto :goto_170

    .line 698
    :cond_16b
    iget v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->scrollingFingStep:I

    invoke-direct {p0, v0, v5}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->delayControlFpsgo(IZ)V

    .line 701
    :cond_170
    :goto_170
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 702
    return-void
.end method

.method private blacklist mtkScrollingPolicy(Z)V
    .registers 9
    .param p1, "enable"    # Z

    .line 542
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    const-string v1, "ScrollPolicy"

    if-nez v0, :cond_c

    .line 543
    const-string v0, "mPowerHalService is null"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogw(Ljava/lang/String;Ljava/lang/String;)V

    .line 544
    return-void

    .line 546
    :cond_c
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_2d

    .line 547
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mtkScrollingPolicy "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz p1, :cond_20

    const-string v2, "start"

    goto :goto_22

    :cond_20
    const-string v2, "stop"

    :goto_22
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBeginAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 549
    :cond_2d
    const/4 v0, 0x0

    const/4 v1, 0x7

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p1, :cond_aa

    .line 550
    sget v4, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPolicyExeCount:I

    if-nez v4, :cond_c2

    .line 552
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v4

    const/4 v5, 0x2

    if-gt v4, v5, :cond_59

    iget-object v4, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 553
    const/16 v5, 0x20

    invoke-virtual {v4, v5}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v4

    if-eqz v4, :cond_59

    .line 554
    sget v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPolicyExeCount:I

    add-int/2addr v0, v2

    sput v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPolicyExeCount:I

    .line 555
    const-string v0, "PAGE_TYPE_WEBVIEW_60FPS"

    invoke-static {v3, v0}, Lcom/mediatek/boostfwk/info/ScrollState;->setScrolling(ZLjava/lang/String;)Z

    .line 556
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->disableTouchBoost()V

    .line 557
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 558
    return-void

    .line 561
    :cond_59
    invoke-virtual {p0, v3}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->disableMTKScrollingFlingPolicyIfNeeded(Z)V

    .line 563
    iget-object v4, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v4}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isSpecialPageDesign()Z

    move-result v4

    if-eqz v4, :cond_6d

    .line 564
    sget v4, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->MTKPOWER_HINT_UX_MOVE_SCROLLING:I

    .line 565
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getVerticalScrollDuration()I

    move-result v5

    .line 564
    invoke-direct {p0, v4, v5}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->powerHintUxScrollPolicy(II)V

    .line 567
    :cond_6d
    invoke-static {}, Lcom/mediatek/boostfwk/info/ScrollState;->isScrolling()Z

    move-result v4

    if-eqz v4, :cond_7b

    .line 568
    const-string v4, "new touch down"

    invoke-static {v3, v4}, Lcom/mediatek/boostfwk/info/ScrollState;->setScrolling(ZLjava/lang/String;)Z

    .line 569
    invoke-direct {p0, v3}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->notifyHWUIScrollingType(Z)V

    .line 571
    :cond_7b
    invoke-static {v2}, Lcom/mediatek/boostfwk/info/ScrollState;->onScrollWhenMove(Z)V

    .line 572
    invoke-direct {p0, v2, v3}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->enableFPSGo(ZI)V

    .line 573
    sget v3, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPolicyExeCount:I

    add-int/2addr v3, v2

    sput v3, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPolicyExeCount:I

    .line 574
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v3

    const/4 v4, 0x3

    if-lt v3, v4, :cond_91

    .line 575
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->delayDisableTouchBoost()V

    goto :goto_94

    .line 577
    :cond_91
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->disableTouchBoost()V

    .line 579
    :goto_94
    iput-boolean v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mScollingPolicyEnabled:Z

    .line 580
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    iget-object v3, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    .line 581
    invoke-virtual {v3, v1, v0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 583
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getVerticalScrollDuration()I

    move-result v1

    int-to-long v3, v1

    sget-wide v5, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mCheckFPSTime:J

    sub-long/2addr v3, v5

    .line 580
    invoke-virtual {v2, v0, v3, v4}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_c2

    .line 586
    :cond_aa
    invoke-static {v3}, Lcom/mediatek/boostfwk/info/ScrollState;->onScrollWhenMove(Z)V

    .line 587
    sput v3, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPolicyExeCount:I

    .line 588
    iget-object v4, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    invoke-virtual {v4, v1, v0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->removeMessages(ILjava/lang/Object;)V

    .line 589
    sget v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->MTKPOWER_HINT_UX_MOVE_SCROLLING:I

    invoke-direct {p0, v0, v3}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->powerHintUxScrollPolicy(II)V

    .line 590
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mScollingPolicyEnabled:Z

    .line 591
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->useFPSGo:Z

    if-nez v0, :cond_c2

    .line 593
    invoke-direct {p0, v3, v2}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->delayControlFpsgo(IZ)V

    .line 596
    :cond_c2
    :goto_c2
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 597
    return-void
.end method

.method private blacklist notifyHWUIScrollingType(Z)V
    .registers 10
    .param p1, "isBegin"    # Z

    .line 1072
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    const/4 v1, 0x3

    if-le v0, v1, :cond_81

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    if-eqz v0, :cond_81

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 1074
    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v0

    if-eqz v0, :cond_16

    goto :goto_81

    .line 1077
    :cond_16
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    if-nez v0, :cond_20

    .line 1078
    invoke-static {}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->getInstance()Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    .line 1083
    :cond_20
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v0

    if-eqz v0, :cond_80

    .line 1084
    const/16 v0, 0x20

    invoke-static {v0}, Lcom/mediatek/boostfwk/info/ScrollState;->isStatus(I)Z

    move-result v0

    if-nez v0, :cond_80

    .line 1085
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->getRenderThreadTid()I

    move-result v0

    if-lez v0, :cond_80

    .line 1086
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_61

    .line 1087
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " HWUI for render"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1088
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->getRenderThreadTid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1087
    const-string v1, "ScrollPolicy"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBeginAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1090
    :cond_61
    invoke-static {}, Lcom/mediatek/boostfwk/info/ScrollState;->isScrollingWhenInput()Z

    move-result v0

    if-eqz v0, :cond_6a

    const/16 v0, 0x800

    goto :goto_6c

    :cond_6a
    const/16 v0, 0x1000

    .line 1092
    .local v0, "mask":I
    :goto_6c
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    .line 1093
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v5

    or-int/lit16 v6, v0, 0x200

    .line 1092
    const-string v2, "RenderThread"

    const-string v3, ""

    const/4 v4, 0x0

    move v7, p1

    invoke-virtual/range {v1 .. v7}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mtkSetSbePolicy(Ljava/lang/String;Ljava/lang/String;IIII)I

    .line 1094
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 1096
    .end local v0    # "mask":I
    :cond_80
    return-void

    .line 1075
    :cond_81
    :goto_81
    return-void
.end method

.method private blacklist perfLockAcquire([I)V
    .registers 5
    .param p1, "resList"    # [I

    .line 1448
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    if-eqz v0, :cond_19

    .line 1449
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    sget v1, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHandle:I

    .line 1450
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getVerticalScrollDuration()I

    move-result v2

    .line 1449
    invoke-virtual {v0, v1, v2, p1}, Lcom/mediatek/powerhalmgr/PowerHalMgr;->perfLockAcquire(II[I)I

    move-result v0

    sput v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHandle:I

    .line 1451
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    sget v1, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHandle:I

    invoke-virtual {v0, v1}, Lcom/mediatek/powerhalmgr/PowerHalMgr;->perfLockRelease(I)V

    .line 1453
    :cond_19
    return-void
.end method

.method private blacklist powerHintUxScrollPolicy(II)V
    .registers 4
    .param p1, "cmd"    # I
    .param p2, "duration"    # I

    .line 1456
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/Config;->enableScrollFloor:Z

    if-eqz v0, :cond_9

    .line 1457
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/powerhalmgr/PowerHalMgr;->mtkPowerHint(II)V

    .line 1459
    :cond_9
    return-void
.end method

.method private blacklist releaseFPSGOControl(ZI)V
    .registers 4
    .param p1, "isBegin"    # Z
    .param p2, "step"    # I

    .line 975
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->releaseFPSGOControl(ZI[I)V

    .line 976
    return-void
.end method

.method private blacklist releaseFPSGOControl(ZI[I)V
    .registers 14
    .param p1, "isBegin"    # Z
    .param p2, "step"    # I
    .param p3, "commands"    # [I

    .line 986
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->getRenderThreadTid()I

    move-result v0

    .line 987
    .local v0, "renderThreadTid":I
    const-string v1, ""

    .line 988
    .local v1, "log":Ljava/lang/String;
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isDisableFrameDecision()Z

    move-result v2

    .line 989
    .local v2, "isDisableFrameTracking":Z
    const v3, 0x2000400

    .line 1029
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 989
    const/4 v4, 0x3

    const v5, 0x2000300

    .line 1023
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 989
    const/4 v6, 0x0

    .line 1006
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 989
    const/4 v8, 0x2

    if-eqz p1, :cond_8b

    .line 990
    invoke-direct {p0, v8, v6}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->delayControlFpsgo(IZ)V

    .line 991
    if-eqz v2, :cond_34

    .line 992
    iget-object v9, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPerfLockRscList:Ljava/util/ArrayList;

    invoke-virtual {v9, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 993
    iget-object v5, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPerfLockRscList:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 995
    :cond_34
    const/4 v5, 0x1

    if-eq p2, v8, :cond_39

    if-ne p2, v4, :cond_64

    .line 998
    :cond_39
    iget-boolean v4, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->fpsgoUnderCtrlWhenFling:Z

    if-nez v4, :cond_53

    .line 999
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v4

    if-gt v4, v8, :cond_53

    .line 1001
    iget-object v4, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPerfLockRscList:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1002
    iget-object v3, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPerfLockRscList:Ljava/util/ArrayList;

    neg-int v4, v0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5f

    .line 1004
    :cond_53
    if-eqz v2, :cond_5f

    .line 1006
    iget-object v3, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPerfLockRscList:Ljava/util/ArrayList;

    invoke-virtual {v3, v6, v7}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 1007
    iget-object v3, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPerfLockRscList:Ljava/util/ArrayList;

    invoke-virtual {v3, v5, v7}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 1010
    :cond_5f
    :goto_5f
    iput-boolean v5, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->fpsgoUnderCtrlWhenFling:Z

    .line 1011
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->uBoostAcquire()V

    .line 1013
    :cond_64
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mLastScrollTimeMS:J

    .line 1015
    iget-boolean v3, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mCommonPolicyEnabled:Z

    if-eqz v3, :cond_74

    .line 1017
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v3

    if-le v3, v8, :cond_77

    .line 1018
    :cond_74
    invoke-direct {p0, v5}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->enableScrollingCommonCMD(Z)V

    .line 1020
    :cond_77
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "start "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_d2

    .line 1022
    :cond_8b
    if-eqz v2, :cond_9c

    .line 1023
    iget-object v7, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPerfLockRscList:Ljava/util/ArrayList;

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1024
    iget-object v5, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPerfLockRscList:Ljava/util/ArrayList;

    neg-int v7, v0

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1026
    :cond_9c
    if-eq p2, v8, :cond_a0

    if-ne p2, v4, :cond_b9

    .line 1028
    :cond_a0
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v4

    if-gt v4, v8, :cond_b4

    .line 1029
    iget-object v4, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPerfLockRscList:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1030
    iget-object v3, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPerfLockRscList:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1032
    :cond_b4
    iput-boolean v6, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->fpsgoUnderCtrlWhenFling:Z

    .line 1033
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->uBoostRelease()V

    .line 1035
    :cond_b9
    invoke-direct {p0, v6}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->enableScrollingCommonCMD(Z)V

    .line 1036
    const/4 v3, -0x1

    sput v3, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mSpecialAppDesign:I

    .line 1037
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "end "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1039
    :goto_d2
    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->fpsgoCtrlPagesIfNeed(Z)V

    .line 1040
    if-eqz p3, :cond_e9

    .line 1041
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_d8
    array-length v4, p3

    if-ge v3, v4, :cond_e9

    .line 1042
    iget-object v4, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPerfLockRscList:Ljava/util/ArrayList;

    aget v5, p3, v3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1041
    add-int/lit8 v3, v3, 0x1

    goto :goto_d8

    .line 1045
    .end local v3    # "i":I
    :cond_e9
    iget-object v3, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPerfLockRscList:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 1046
    .local v3, "size":I
    new-array v4, v3, [I

    .line 1047
    .local v4, "perf_lock_rsc":[I
    const/4 v5, 0x0

    .line 1048
    .local v5, "hasCMD":Z
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_f3
    if-ge v6, v3, :cond_10b

    .line 1049
    iget-object v7, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPerfLockRscList:Ljava/util/ArrayList;

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    aput v7, v4, v6

    .line 1050
    aget v7, v4, v6

    if-eqz v7, :cond_108

    .line 1051
    const/4 v5, 0x1

    .line 1048
    :cond_108
    add-int/lit8 v6, v6, 0x1

    goto :goto_f3

    .line 1054
    .end local v6    # "i":I
    :cond_10b
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v6

    if-le v6, v8, :cond_117

    .line 1056
    if-eqz v5, :cond_11a

    .line 1057
    invoke-direct {p0, v4, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->controlFpsgoInternal([ILjava/lang/String;)V

    goto :goto_11a

    .line 1060
    :cond_117
    invoke-direct {p0, v4, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->controlFpsgoInternal([ILjava/lang/String;)V

    .line 1062
    :cond_11a
    :goto_11a
    invoke-static {p1, v1}, Lcom/mediatek/boostfwk/info/ScrollState;->setScrolling(ZLjava/lang/String;)Z

    move-result v6

    .line 1063
    .local v6, "scrollStateUpdated":Z
    if-eqz v6, :cond_123

    .line 1064
    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->notifyHWUIScrollingType(Z)V

    .line 1066
    :cond_123
    iget-object v7, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPerfLockRscList:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->clear()V

    .line 1067
    return-void
.end method

.method private blacklist releaseTargetFPSInternel(Z)V
    .registers 9
    .param p1, "isBegin"    # Z

    .line 1376
    const-string v0, "release Target FPS"

    .line 1377
    .local v0, "logStr":Ljava/lang/String;
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->getRenderThreadTid()I

    move-result v1

    .line 1378
    .local v1, "renderThreadTid":I
    const/4 v2, 0x2

    new-array v3, v2, [I

    .line 1380
    .local v3, "perf_lock_rsc":[I
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isDisableFrameDecision()Z

    move-result v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v4, :cond_1e

    .line 1381
    const v4, 0x2000200

    aput v4, v3, v6

    .line 1382
    if-eqz p1, :cond_1a

    move v4, v1

    goto :goto_1b

    :cond_1a
    neg-int v4, v1

    :goto_1b
    aput v4, v3, v5

    goto :goto_22

    .line 1384
    :cond_1e
    aput v6, v3, v5

    aput v6, v3, v6

    .line 1386
    :goto_22
    sget-boolean v4, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v4, :cond_43

    .line 1387
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz p1, :cond_34

    const-string v5, "start"

    goto :goto_36

    :cond_34
    const-string v5, "stop"

    :goto_36
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "ScrollPolicy"

    invoke-static {v5, v4}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBeginAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1389
    :cond_43
    iget-object v4, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    const/16 v5, 0xc

    invoke-virtual {v4, v5}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->removeMessages(I)V

    .line 1390
    iget-object v4, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    const/16 v5, 0xe

    invoke-virtual {v4, v5}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->removeMessages(I)V

    .line 1391
    sget-boolean v4, Lcom/mediatek/boostfwk/utils/Config;->dealyReleaseFPSGO:Z

    if-eqz v4, :cond_68

    if-nez p1, :cond_68

    iget v4, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mCurrentScrollStep:I

    if-nez v4, :cond_68

    iget-boolean v4, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mScollingPolicyEnabled:Z

    if-eqz v4, :cond_68

    .line 1396
    const-string v2, "ignore release target fps when moving"

    invoke-static {v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 1397
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 1398
    return-void

    .line 1400
    :cond_68
    invoke-direct {p0, p1, v2, v3}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->releaseFPSGOControl(ZI[I)V

    .line 1402
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 1403
    return-void
.end method

.method private blacklist resetFlingState(Landroid/content/Context;)V
    .registers 5
    .param p1, "c"    # Landroid/content/Context;

    .line 218
    sget v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->RUNNING_STATE_NO_CHECKED:I

    iput v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWebViewRunningState:I

    .line 219
    sget v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->RUNNING_STATE_NO_CHECKED:I

    iput v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mFlutterRunningState:I

    .line 220
    invoke-static {}, Landroid/view/ViewConfiguration;->getScrollFriction()F

    move-result v0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mFlingFriction:F

    .line 221
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->ppi:F

    .line 222
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    if-eqz v0, :cond_24

    .line 223
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    const/16 v1, 0x11

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->removeMessages(ILjava/lang/Object;)V

    .line 224
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    const/16 v1, 0x12

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->removeMessages(ILjava/lang/Object;)V

    .line 226
    :cond_24
    return-void
.end method

.method private blacklist resetScrollPolicyStatus(Landroid/content/Context;)V
    .registers 11
    .param p1, "c"    # Landroid/content/Context;

    .line 1417
    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->resetFlingState(Landroid/content/Context;)V

    .line 1420
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    const/4 v1, 0x3

    if-le v0, v1, :cond_33

    .line 1421
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->getRenderThreadTid()I

    move-result v0

    if-lez v0, :cond_33

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    if-eqz v0, :cond_33

    .line 1422
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_1f

    .line 1423
    const-string v0, "ScrollPolicy"

    const-string v1, " notify fpsgo reset status"

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBeginAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1426
    :cond_1f
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    .line 1427
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v6

    .line 1426
    const-string v3, "RenderThread"

    const-string v4, ""

    const/4 v5, 0x0

    const/16 v7, 0x400

    const/4 v8, 0x1

    invoke-virtual/range {v2 .. v8}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mtkSetSbePolicy(Ljava/lang/String;Ljava/lang/String;IIII)I

    .line 1428
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 1430
    :cond_33
    return-void
.end method

.method private blacklist resetScrollerState()V
    .registers 2

    .line 757
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mScrollerDuration:I

    .line 758
    return-void
.end method

.method private blacklist scrollCommonPolicyCheck()V
    .registers 7

    .line 1407
    iget-wide v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mLastScrollTimeMS:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_1d

    .line 1408
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getVerticalScrollDuration()I

    move-result v0

    int-to-long v0, v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mLastScrollTimeMS:J

    sub-long/2addr v2, v4

    cmp-long v0, v0, v2

    if-lez v0, :cond_1d

    .line 1409
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->enableScrollingCommonCMD(Z)V

    goto :goto_25

    .line 1410
    :cond_1d
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mCommonPolicyEnabled:Z

    if-eqz v0, :cond_25

    .line 1411
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->enableScrollingCommonCMD(Z)V

    .line 1413
    :cond_25
    :goto_25
    return-void
.end method

.method private blacklist startSpecialPageRunningCheck(I)V
    .registers 13
    .param p1, "pageType"    # I

    .line 762
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_1c

    .line 763
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "startSpecialPageRunningCheck  pageType = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ScrollPolicy"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 767
    :cond_1c
    const/4 v0, 0x0

    sparse-switch p1, :sswitch_data_7e

    goto :goto_7c

    .line 779
    :sswitch_21
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->getPowerHalWrapper()Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 780
    invoke-virtual {v2}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getFlutterRenderTask()Ljava/lang/String;

    move-result-object v3

    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v2}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getFlutterRenderTaskNum()I

    move-result v4

    .line 781
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v5

    .line 779
    const-string v2, "JNISurfaceTextu"

    const/16 v6, 0x40

    const/4 v7, 0x1

    invoke-virtual/range {v1 .. v7}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mtkSetSbePolicy(Ljava/lang/String;Ljava/lang/String;IIII)I

    .line 782
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    const/16 v2, 0x12

    invoke-virtual {v1, v2, v0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->removeMessages(ILjava/lang/Object;)V

    .line 784
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    iget-object v3, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    .line 785
    invoke-virtual {v3, v2, v0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    sget v2, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->RUNNING_CHECK_DELAY_TIME:I

    int-to-long v2, v2

    .line 784
    invoke-virtual {v1, v0, v2, v3}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 787
    goto :goto_7c

    .line 769
    :sswitch_53
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->getPowerHalWrapper()Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    move-result-object v4

    .line 771
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v8

    .line 769
    const-string v5, "Chrome_InProcGp"

    const-string v6, "Chrome_InProcGp,Chrome_IOThread,hippy.js,CrGpuMain,AcquireImageThr"

    const/4 v7, 0x5

    const/16 v9, 0x40

    const/4 v10, 0x1

    invoke-virtual/range {v4 .. v10}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mtkSetSbePolicy(Ljava/lang/String;Ljava/lang/String;IIII)I

    .line 772
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    const/16 v2, 0x11

    invoke-virtual {v1, v2, v0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->removeMessages(ILjava/lang/Object;)V

    .line 774
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    iget-object v3, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    .line 775
    invoke-virtual {v3, v2, v0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    sget v2, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->RUNNING_CHECK_DELAY_TIME:I

    int-to-long v2, v2

    .line 774
    invoke-virtual {v1, v0, v2, v3}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 777
    nop

    .line 791
    :goto_7c
    return-void

    nop

    :sswitch_data_7e
    .sparse-switch
        0x4 -> :sswitch_53
        0x8 -> :sswitch_21
    .end sparse-switch
.end method

.method private blacklist uBoostAcquire()V
    .registers 5

    .line 1468
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_8

    .line 1469
    return-void

    .line 1471
    :cond_8
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    if-eqz v0, :cond_27

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->uboostEnable:Z

    if-nez v0, :cond_27

    .line 1472
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->uboostEnable:Z

    .line 1473
    const v0, 0x2048700

    filled-new-array {v0, v1}, [I

    move-result-object v0

    .line 1474
    .local v0, "perf_lock_rsc":[I
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    sget v2, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mBoostHandle:I

    .line 1475
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getVerticalScrollDuration()I

    move-result v3

    .line 1474
    invoke-virtual {v1, v2, v3, v0}, Lcom/mediatek/powerhalmgr/PowerHalMgr;->perfLockAcquire(II[I)I

    move-result v1

    sput v1, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mBoostHandle:I

    .line 1477
    .end local v0    # "perf_lock_rsc":[I
    :cond_27
    return-void
.end method

.method private blacklist uBoostRelease()V
    .registers 3

    .line 1481
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_8

    .line 1482
    return-void

    .line 1484
    :cond_8
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    if-eqz v0, :cond_1a

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->uboostEnable:Z

    if-eqz v0, :cond_1a

    .line 1485
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->uboostEnable:Z

    .line 1486
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    sget v1, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mBoostHandle:I

    invoke-virtual {v0, v1}, Lcom/mediatek/powerhalmgr/PowerHalMgr;->perfLockRelease(I)V

    .line 1488
    :cond_1a
    return-void
.end method

.method private blacklist updateSpecialPageType(I)V
    .registers 15
    .param p1, "pageType"    # I

    .line 795
    const/4 v0, -0x1

    .line 796
    .local v0, "running":I
    const/4 v1, 0x1

    const/4 v2, 0x0

    const-string v3, "ScrollPolicy"

    const/16 v4, 0x8

    const/16 v5, 0x2711

    sparse-switch p1, :sswitch_data_118

    goto/16 :goto_116

    .line 835
    :sswitch_e
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->getPowerHalWrapper()Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    move-result-object v6

    iget-object v7, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 836
    invoke-virtual {v7}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getFlutterRenderTask()Ljava/lang/String;

    move-result-object v8

    iget-object v7, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 837
    invoke-virtual {v7}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getFlutterRenderTaskNum()I

    move-result v9

    .line 838
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v10

    .line 835
    const-string v7, "JNISurfaceTextu"

    const/16 v11, 0x80

    const/4 v12, 0x1

    invoke-virtual/range {v6 .. v12}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mtkSetSbePolicy(Ljava/lang/String;Ljava/lang/String;IIII)I

    move-result v0

    .line 840
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->getPowerHalWrapper()Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    move-result-object v6

    iget-object v7, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 841
    invoke-virtual {v7}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getFlutterRenderTask()Ljava/lang/String;

    move-result-object v8

    iget-object v7, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 842
    invoke-virtual {v7}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getFlutterRenderTaskNum()I

    move-result v9

    .line 843
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v10

    .line 840
    const-string v7, "JNISurfaceTextu"

    const/16 v11, 0x40

    const/4 v12, 0x0

    invoke-virtual/range {v6 .. v12}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mtkSetSbePolicy(Ljava/lang/String;Ljava/lang/String;IIII)I

    .line 845
    sget-boolean v6, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v6, :cond_71

    .line 846
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "flutter running->"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " task->"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 847
    invoke-virtual {v7}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getFlutterRenderTask()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 846
    invoke-static {v3, v6}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 850
    :cond_71
    if-ne v0, v5, :cond_83

    .line 851
    iget v3, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mFlutterRunningState:I

    sget v6, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->RUNNING_STATE_RUNNING:I

    if-eq v3, v6, :cond_7e

    .line 852
    iget-object v3, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v3}, Lcom/mediatek/boostfwk/info/ActivityInfo;->updateFlutterRenderTaskInfo()V

    .line 854
    :cond_7e
    sget v3, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->RUNNING_STATE_RUNNING:I

    iput v3, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mFlutterRunningState:I

    goto :goto_87

    .line 856
    :cond_83
    sget v3, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->RUNNING_STATE_NO_RUNNING:I

    iput v3, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mFlutterRunningState:I

    .line 860
    :goto_87
    iget v3, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mFlutterRunningState:I

    sget v6, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->RUNNING_STATE_NO_RUNNING:I

    if-ne v3, v6, :cond_94

    iget-boolean v3, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mIsFlutterRunningControl:Z

    if-eqz v3, :cond_94

    .line 862
    invoke-direct {p0, v4}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->fpsgoReleaseCtrlPages(I)V

    .line 865
    :cond_94
    iget-object v3, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 866
    if-ne v0, v5, :cond_99

    goto :goto_9a

    :cond_99
    move v1, v2

    .line 865
    :goto_9a
    invoke-virtual {v3, v1, v4}, Lcom/mediatek/boostfwk/info/ActivityInfo;->updateSpecialPageTypeIfNecessary(ZI)I

    move-result v1

    sput v1, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mSpecialAppDesign:I

    .line 868
    goto/16 :goto_116

    .line 799
    :sswitch_a2
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->getPowerHalWrapper()Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    move-result-object v6

    .line 800
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v10

    .line 799
    const-string v7, "Chrome_InProcGp"

    const-string v8, "Chrome_InProcGp,Chrome_IOThread,hippy.js,CrGpuMain,AcquireImageThr"

    const/4 v9, 0x5

    const/16 v11, 0x80

    const/4 v12, 0x1

    invoke-virtual/range {v6 .. v12}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mtkSetSbePolicy(Ljava/lang/String;Ljava/lang/String;IIII)I

    move-result v0

    .line 804
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->getPowerHalWrapper()Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    move-result-object v6

    .line 806
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v10

    .line 804
    const-string v7, "Chrome_InProcGp"

    const-string v8, "Chrome_InProcGp,Chrome_IOThread,hippy.js,CrGpuMain,AcquireImageThr"

    const/16 v11, 0x40

    const/4 v12, 0x0

    invoke-virtual/range {v6 .. v12}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mtkSetSbePolicy(Ljava/lang/String;Ljava/lang/String;IIII)I

    .line 808
    sget-boolean v6, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v6, :cond_e2

    .line 809
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "webview running->"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 812
    :cond_e2
    if-ne v0, v5, :cond_f4

    .line 813
    iget v3, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWebViewRunningState:I

    sget v6, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->RUNNING_STATE_RUNNING:I

    if-eq v3, v6, :cond_ef

    .line 814
    iget-object v3, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v3}, Lcom/mediatek/boostfwk/info/ActivityInfo;->tryUpdateWebViewRenderPid()V

    .line 816
    :cond_ef
    sget v3, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->RUNNING_STATE_RUNNING:I

    iput v3, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWebViewRunningState:I

    goto :goto_f8

    .line 818
    :cond_f4
    sget v3, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->RUNNING_STATE_NO_RUNNING:I

    iput v3, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWebViewRunningState:I

    .line 822
    :goto_f8
    iget v3, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWebViewRunningState:I

    sget v6, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->RUNNING_STATE_NO_RUNNING:I

    const/4 v7, 0x4

    if-ne v3, v6, :cond_106

    iget-boolean v3, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mIsWebViewRunningControl:Z

    if-eqz v3, :cond_106

    .line 823
    invoke-direct {p0, v7}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->fpsgoReleaseCtrlPages(I)V

    .line 826
    :cond_106
    iget-object v3, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 827
    if-ne v0, v5, :cond_10b

    goto :goto_10c

    :cond_10b
    move v1, v2

    .line 826
    :goto_10c
    invoke-virtual {v3, v1, v7}, Lcom/mediatek/boostfwk/info/ActivityInfo;->updateSpecialPageTypeIfNecessary(ZI)I

    move-result v1

    sput v1, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mSpecialAppDesign:I

    .line 831
    invoke-direct {p0, v4}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->startSpecialPageRunningCheck(I)V

    .line 832
    nop

    .line 872
    :goto_116
    return-void

    nop

    :sswitch_data_118
    .sparse-switch
        0x4 -> :sswitch_a2
        0x8 -> :sswitch_e
    .end sparse-switch
.end method


# virtual methods
.method public blacklist disableMTKScrollingFlingPolicyIfNeeded(Z)V
    .registers 5
    .param p1, "disableFpsgo"    # Z

    .line 601
    sget v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mFlingPolicyExeCount:I

    if-eqz v0, :cond_23

    .line 602
    const-string v0, "ScrollPolicy"

    const-string v1, "disable Scrolling FlingPolicy"

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 603
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    const/4 v1, 0x0

    const/16 v2, 0xa

    invoke-virtual {v0, v2, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->removeMessages(ILjava/lang/Object;)V

    .line 605
    sget v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->MTKPOWER_HINT_UX_SCROLLING:I

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->powerHintUxScrollPolicy(II)V

    .line 606
    if-eqz p1, :cond_21

    .line 607
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    invoke-virtual {v0, v2}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->sendEmptyMessage(I)Z

    goto :goto_23

    .line 609
    :cond_21
    sput v1, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mFlingPolicyExeCount:I

    .line 612
    :cond_23
    :goto_23
    return-void
.end method

.method public blacklist disableMTKScrollingPolicy(Z)V
    .registers 6
    .param p1, "needCheckBoostNow"    # Z

    .line 528
    if-eqz p1, :cond_7

    sget v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPolicyExeCount:I

    if-nez v0, :cond_7

    .line 529
    return-void

    .line 531
    :cond_7
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    .line 532
    const/16 v2, 0x9

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 531
    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->sendMessage(Landroid/os/Message;)Z

    .line 534
    return-void
.end method

.method public blacklist gameModeOnWebviewCheck(I)V
    .registers 11
    .param p1, "step"    # I

    .line 928
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    const-string v1, "ScrollPolicy"

    if-eqz v0, :cond_1e

    .line 929
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "game mode checking on webview  "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mIsAppMoving:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 931
    :cond_1e
    iget v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mIsAppMoving:I

    if-nez v0, :cond_23

    .line 932
    return-void

    .line 935
    :cond_23
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    .line 937
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v6

    .line 935
    const-string v3, "Chrome_InProcGp"

    const-string v4, "Chrome_InProcGp,Chrome_IOThread,hippy.js,CrGpuMain,AcquireImageThr"

    const/4 v5, 0x5

    const/16 v7, 0x80

    const/4 v8, 0x1

    invoke-virtual/range {v2 .. v8}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mtkSetSbePolicy(Ljava/lang/String;Ljava/lang/String;IIII)I

    move-result v0

    .line 938
    .local v0, "running":I
    sget-boolean v2, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v2, :cond_4f

    .line 939
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "game mode checking on webview running->"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 942
    :cond_4f
    const/16 v2, 0x2711

    if-ne v0, v2, :cond_73

    .line 943
    sget-boolean v2, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v2, :cond_5c

    .line 944
    const-string v2, "game mode webview is running continue fpsgo"

    invoke-static {v1, v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 947
    :cond_5c
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    .line 948
    const/16 v3, 0xc

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 950
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getVerticalScrollDuration()I

    move-result v3

    int-to-long v3, v3

    sget-wide v5, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mCheckFPSTime:J

    sub-long/2addr v3, v5

    .line 947
    invoke-virtual {v1, v2, v3, v4}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_77

    .line 953
    :cond_73
    const/4 v1, 0x0

    invoke-direct {p0, v1, p1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->releaseFPSGOControl(ZI)V

    .line 955
    :goto_77
    return-void
.end method

.method public blacklist releaseTargetFPS(Z)V
    .registers 7
    .param p1, "release"    # Z

    .line 1335
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mDisableScrollPolicy:Z

    const-string v1, "ScrollPolicy"

    if-eqz v0, :cond_c

    .line 1336
    const-string v0, "releaseTargetFPS scroll policy has been disable"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1337
    return-void

    .line 1339
    :cond_c
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->getRenderThreadTid()I

    move-result v0

    .line 1340
    .local v0, "renderThreadTid":I
    const/4 v2, -0x1

    if-ne v0, v2, :cond_19

    .line 1341
    const-string v2, "cannot found render thread"

    invoke-static {v1, v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogw(Ljava/lang/String;Ljava/lang/String;)V

    .line 1342
    return-void

    .line 1348
    :cond_19
    const/4 v1, 0x0

    if-eqz p1, :cond_29

    .line 1349
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    iget-object v3, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    .line 1350
    const/4 v4, 0x1

    invoke-virtual {v3, v4, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 1349
    invoke-virtual {v2, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_35

    .line 1353
    :cond_29
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    iget-object v3, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    .line 1354
    const/4 v4, 0x2

    invoke-virtual {v3, v4, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 1353
    invoke-virtual {v2, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->sendMessage(Landroid/os/Message;)Z

    .line 1357
    :goto_35
    return-void
.end method

.method public blacklist scrollHint(II)V
    .registers 10
    .param p1, "step"    # I
    .param p2, "specialAppDesign"    # I

    .line 391
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mDisableScrollPolicy:Z

    const-string v1, "ScrollPolicy"

    if-eqz v0, :cond_c

    .line 392
    const-string v0, "scroll policy has been disable"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 393
    return-void

    .line 395
    :cond_c
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_3c

    .line 396
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "scrollHint step="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " pageType"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " mCurrentScrollStep"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mCurrentScrollStep:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBeginAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 399
    :cond_3c
    iput p1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mCurrentScrollStep:I

    .line 400
    const/4 v0, 0x5

    const/16 v1, 0xf

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/16 v4, 0x10

    packed-switch p1, :pswitch_data_110

    goto/16 :goto_10c

    .line 402
    :pswitch_4a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iput-wide v5, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mLastUserDownTimeMS:J

    .line 403
    iput v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mIsAppMoving:I

    .line 404
    iput v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mAOSPHintCount:I

    .line 406
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_61

    .line 407
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->removeMessages(I)V

    .line 410
    :cond_61
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isEnableMoveBoost()Z

    move-result v0

    if-eqz v0, :cond_7b

    .line 412
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    invoke-virtual {v0, v4}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_74

    .line 413
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    invoke-virtual {v0, v4}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->removeMessages(I)V

    .line 415
    :cond_74
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    const-wide/16 v1, 0x6e

    invoke-virtual {v0, v4, v1, v2}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->sendEmptyMessageDelayed(IJ)Z

    .line 419
    :cond_7b
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->resetScrollerState()V

    .line 420
    goto/16 :goto_10c

    .line 466
    :pswitch_80
    iput p1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->scrollingFingStep:I

    .line 467
    sget v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mFlingPolicyExeCount:I

    if-nez v0, :cond_10c

    .line 468
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    .line 469
    const/16 v2, 0x8

    invoke-virtual {v1, v2, v3}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 468
    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->sendMessage(Landroid/os/Message;)Z

    goto/16 :goto_10c

    .line 448
    :pswitch_95
    iput v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mIsAppMoving:I

    .line 449
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_a5

    .line 450
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    const/16 v2, 0x13

    invoke-virtual {v1, v2, v3}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->removeMessages(ILjava/lang/Object;)V

    .line 452
    :cond_a5
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    invoke-virtual {v1, v0, v3}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->removeMessages(ILjava/lang/Object;)V

    .line 453
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    .line 454
    const/4 v2, 0x6

    invoke-virtual {v1, v2, v3}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 453
    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->sendMessage(Landroid/os/Message;)Z

    .line 457
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isEnableMoveBoost()Z

    move-result v0

    if-eqz v0, :cond_10c

    .line 459
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    invoke-virtual {v0, v4}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_10c

    .line 460
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    invoke-virtual {v0, v4}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->removeMessages(I)V

    goto :goto_10c

    .line 422
    :pswitch_ca
    sget-boolean v5, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->useFPSGo:Z

    if-eqz v5, :cond_d0

    .line 424
    sput-boolean v2, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->useFPSGo:Z

    .line 426
    :cond_d0
    sget v2, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mSpecialAppDesign:I

    const/4 v5, -0x1

    if-ne v2, v5, :cond_d7

    .line 427
    sput p2, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mSpecialAppDesign:I

    .line 430
    :cond_d7
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    invoke-virtual {v2, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->hasMessages(I)Z

    move-result v2

    if-eqz v2, :cond_e4

    .line 431
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    invoke-virtual {v2, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->removeMessages(I)V

    .line 433
    :cond_e4
    sget v1, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mPolicyExeCount:I

    if-nez v1, :cond_f3

    .line 434
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    .line 435
    invoke-virtual {v2, v0, v3}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 434
    invoke-virtual {v1, v0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->sendMessage(Landroid/os/Message;)Z

    .line 438
    :cond_f3
    iget v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mIsAppMoving:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mIsAppMoving:I

    .line 440
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isEnableMoveBoost()Z

    move-result v0

    if-eqz v0, :cond_10c

    .line 442
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    invoke-virtual {v0, v4}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_10c

    .line 443
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    invoke-virtual {v0, v4}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->removeMessages(I)V

    .line 476
    :cond_10c
    :goto_10c
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 477
    return-void

    :pswitch_data_110
    .packed-switch 0x0
        :pswitch_ca
        :pswitch_95
        :pswitch_80
        :pswitch_80
        :pswitch_4a
    .end packed-switch
.end method

.method public blacklist scrollHint(III)V
    .registers 9
    .param p1, "step"    # I
    .param p2, "specialAppDesign"    # I
    .param p3, "velocity"    # I

    .line 480
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mDisableScrollPolicy:Z

    const-string v1, "ScrollPolicy"

    if-eqz v0, :cond_c

    .line 481
    const-string v0, "scroll policy has been disable"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 482
    return-void

    .line 484
    :cond_c
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_46

    .line 485
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "scrollHintWithVelocity step="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " pageType "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " mCurrentScrollStep "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mCurrentScrollStep:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " velocity = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBeginAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 489
    :cond_46
    iput p1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mCurrentScrollStep:I

    .line 490
    packed-switch p1, :pswitch_data_66

    goto :goto_61

    .line 493
    :pswitch_4c
    iput p1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->scrollingFingStep:I

    .line 494
    sget v0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mFlingPolicyExeCount:I

    if-nez v0, :cond_61

    .line 495
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;

    .line 496
    const/16 v2, 0x8

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v1, v2, p3, v3, v4}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 495
    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy$WorkerHandler;->sendMessage(Landroid/os/Message;)Z

    .line 503
    :cond_61
    :goto_61
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 504
    return-void

    nop

    :pswitch_data_66
    .packed-switch 0x2
        :pswitch_4c
        :pswitch_4c
    .end packed-switch
.end method

.method public blacklist setScrollerDuration(I)V
    .registers 2
    .param p1, "duration"    # I

    .line 752
    iput p1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mScrollerDuration:I

    .line 753
    return-void
.end method

.method public blacklist switchToFPSGo(Z)V
    .registers 5
    .param p1, "enableFPSGo"    # Z

    .line 507
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mDisableScrollPolicy:Z

    const-string v1, "ScrollPolicy"

    if-eqz v0, :cond_c

    .line 508
    const-string v0, "switchToFPSGo scroll policy has been disable"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 509
    return-void

    .line 511
    :cond_c
    sput-boolean p1, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->useFPSGo:Z

    .line 514
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_2f

    .line 515
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "switchToFPSGo "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz p1, :cond_22

    const-string v2, "start"

    goto :goto_24

    :cond_22
    const-string v2, "stop"

    :goto_24
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBeginAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 517
    :cond_2f
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mIsRealAOSPPage:Z

    if-nez v0, :cond_43

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isAOSPPageDesign()Z

    move-result v0

    if-eqz v0, :cond_43

    .line 518
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mIsRealAOSPPage:Z

    .line 519
    iget v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mAOSPHintCount:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->mAOSPHintCount:I

    .line 521
    :cond_43
    if-eqz p1, :cond_49

    .line 522
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->disableMTKScrollingPolicy(Z)V

    .line 524
    :cond_49
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 525
    return-void
.end method
