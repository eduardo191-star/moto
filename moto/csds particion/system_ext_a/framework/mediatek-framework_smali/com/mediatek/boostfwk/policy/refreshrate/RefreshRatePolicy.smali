.class public Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;
.super Ljava/lang/Object;
.source "RefreshRatePolicy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$VariableRefreshRateListener;,
        Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$WorkerHandler;
    }
.end annotation


# static fields
.field private static final blacklist DEFAULT_FRAME_ID:I = 0x0

.field private static final blacklist DEFAULT_MIN_REFRESHRATE_CHANGE_VALUE:I = 0x3e8

.field private static final blacklist FLING_STOP_PROGRESS_THRESHOLED:F = 0.99f

.field private static final blacklist IDLE_DELAY_TIME:I = 0x7d0

.field private static final blacklist INVALID_FRAME_ID:I = -0x1

.field private static final blacklist LIST_FINISH_THRESHOLED:I = 0x96

.field private static final blacklist LIST_STATE_FLING_FINISH:I = 0x2

.field private static final blacklist LIST_STATE_FLING_START:I = 0x0

.field private static final blacklist LIST_STATE_FLING_UPDATE:I = 0x1

.field private static final blacklist LIST_STATE_SCROLLER_INIT:I = 0x3

.field private static final blacklist MIN_REFRESH_RATE_SUPPORT_IN_FLING:I = 0x3c

.field private static final blacklist MIN_VELOCITY:F = 1.0f

.field private static final blacklist MOTION_EVENT_ACTION_DEFAULT:I = -0x1

.field private static final blacklist MOTION_EVENT_ACTION_DOWN:I = 0x0

.field private static final blacklist MOTION_EVENT_ACTION_MOVE:I = 0x1

.field private static final blacklist MOTION_EVENT_ACTION_UP:I = 0x2

.field private static final blacklist MSG_ENTER_IDLE:I = 0x0

.field private static final blacklist REFRESH_RATE_IDLE:I = 0x3e8

.field private static final blacklist REFRESH_RATE_TOUCH_SCROLL_DOWN:I = 0x3e9

.field private static final blacklist REFRESH_RATE_TOUCH_SCROLL_UP:I = 0x3e8

.field private static final blacklist SCENARIO_ACTION_DEFAULT:I = 0x0

.field private static final blacklist SCENARIO_ACTION_HIDE:I = 0x2

.field private static final blacklist SCENARIO_ACTION_SHOW:I = 0x1

.field private static final blacklist SCENARIO_TYPE_DEFAULT:I = 0x0

.field private static final blacklist SCENARIO_TYPE_FRAMEID:I = 0x3

.field private static final blacklist SCENARIO_TYPE_IME:I = 0x1

.field private static final blacklist SCENARIO_TYPE_VOICE:I = 0x2

.field private static final blacklist TAG:Ljava/lang/String; = "M-ProMotion"

.field private static final blacklist TOUCH_SCROLL_STATE_HIGH_SPEED:I = 0x0

.field private static final blacklist TOUCH_SCROLL_STATE_INVALID_SPEED:I = -0x1

.field private static final blacklist TOUCH_SCROLL_STATE_LOW_SPEED:I = 0x1

.field private static blacklist mRefreshRateListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$VariableRefreshRateListener;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private blacklist mActiveReEventScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;

.field private blacklist mActiveRefreshScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

.field private blacklist mClassLoader:Ldalvik/system/PathClassLoader;

.field private blacklist mCurrentTouchState:I

.field private blacklist mFlingRefreshRateChangeGap:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mFlingRefreshRateTimeOffset:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mFlingRefreshRateVsyncTime:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mFlingSupportRefreshRateCount:I

.field private blacklist mFlingSupportedRefreshRate:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mFlingVelocityThreshhold:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mImeWindow:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/Window;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mIsDataInited:Z

.field private blacklist mIsRealTouchMove:Z

.field private blacklist mIsTouchDownToBeHandled:Z

.field private blacklist mIsTouchUpToBeHandled:Z

.field private blacklist mLastRefreshChangeTime:J

.field private blacklist mLastTouchMovePointerY:F

.field private blacklist mLowSpeedRefreshRateIndex:I

.field private blacklist mMSyncSupportedByProcess:Z

.field private blacklist mMarkRefreshRateChange:Z

.field private blacklist mRefreshRateInfo:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;

.field private blacklist mRefreshRatePolicyExt:Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;

.field private blacklist mSplinePositionCount:I

.field private blacklist mTouchDownPointerY:F

.field private blacklist mTouchDownTime:J

.field private blacklist mTouchDuration:J

.field private blacklist mTouchScrollSpeed:I

.field private blacklist mVelocityTracker:Landroid/view/VelocityTracker;

.field private blacklist mWorkerHandler:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$WorkerHandler;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmActiveRefreshScenario(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mActiveRefreshScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmClassLoader(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Ldalvik/system/PathClassLoader;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mClassLoader:Ldalvik/system/PathClassLoader;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmFlingSupportedRefreshRate(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Ljava/util/ArrayList;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingSupportedRefreshRate:Ljava/util/ArrayList;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmFlingVelocityThreshhold(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Ljava/util/ArrayList;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingVelocityThreshhold:Ljava/util/ArrayList;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsDataInited(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mIsDataInited:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmMSyncSupportedByProcess(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mMSyncSupportedByProcess:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRefreshRateInfo(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRateInfo:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRefreshRatePolicyExt(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRatePolicyExt:Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmVelocityTracker(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Landroid/view/VelocityTracker;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mVelocityTracker:Landroid/view/VelocityTracker;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmActiveReEventScenario(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mActiveReEventScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmActiveRefreshScenario(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mActiveRefreshScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmClassLoader(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;Ldalvik/system/PathClassLoader;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mClassLoader:Ldalvik/system/PathClassLoader;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmFlingRefreshRateChangeGap(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;Ljava/util/ArrayList;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingRefreshRateChangeGap:Ljava/util/ArrayList;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmFlingRefreshRateTimeOffset(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;Ljava/util/ArrayList;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingRefreshRateTimeOffset:Ljava/util/ArrayList;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmFlingRefreshRateVsyncTime(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;Ljava/util/ArrayList;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingRefreshRateVsyncTime:Ljava/util/ArrayList;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmFlingSupportRefreshRateCount(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingSupportRefreshRateCount:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmFlingSupportedRefreshRate(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;Ljava/util/ArrayList;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingSupportedRefreshRate:Ljava/util/ArrayList;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmFlingVelocityThreshhold(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;Ljava/util/ArrayList;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingVelocityThreshhold:Ljava/util/ArrayList;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmIsDataInited(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mIsDataInited:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmLowSpeedRefreshRateIndex(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mLowSpeedRefreshRateIndex:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmRefreshRatePolicyExt(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRatePolicyExt:Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmVelocityTracker(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;Landroid/view/VelocityTracker;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mVelocityTracker:Landroid/view/VelocityTracker;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mcheckIfActivityStopped(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;)Z
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->checkIfActivityStopped(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$mupdateRefreshRateWhenFling(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;ILcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;)Z
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->updateRefreshRateWhenFling(ILcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;)Z

    move-result p0

    return p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 149
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    sput-object v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRateListeners:Ljava/util/ArrayList;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 6

    .line 176
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mActiveRefreshScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 78
    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mActiveReEventScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;

    .line 79
    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRateInfo:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;

    .line 80
    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$WorkerHandler;

    .line 81
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mIsDataInited:Z

    .line 82
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mMSyncSupportedByProcess:Z

    .line 83
    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRatePolicyExt:Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;

    .line 104
    iput v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mTouchScrollSpeed:I

    .line 105
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mLastRefreshChangeTime:J

    .line 106
    const/4 v4, -0x1

    iput v4, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mCurrentTouchState:I

    .line 107
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mIsRealTouchMove:Z

    .line 108
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mIsTouchDownToBeHandled:Z

    .line 109
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mIsTouchUpToBeHandled:Z

    .line 110
    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 111
    iput-wide v2, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mTouchDownTime:J

    .line 112
    iput-wide v2, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mTouchDuration:J

    .line 115
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mMarkRefreshRateChange:Z

    .line 116
    iput v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mLowSpeedRefreshRateIndex:I

    .line 177
    new-instance v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;

    invoke-direct {v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;-><init>()V

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRateInfo:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;

    .line 178
    invoke-virtual {p0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->registerActivityListener()V

    .line 179
    new-instance v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$WorkerHandler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$WorkerHandler;-><init>(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$WorkerHandler;

    .line 180
    return-void
.end method

.method private blacklist adjustCurrentTime(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;)J
    .registers 13
    .param p1, "refreshRateScenario"    # Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 639
    invoke-virtual {p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getCurrentRefreshrate()I

    move-result v0

    .line 640
    .local v0, "currentRefreshRate":I
    invoke-virtual {p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getCurrentTime()J

    move-result-wide v1

    .line 641
    .local v1, "currentTime":J
    invoke-virtual {p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getLastOriginTime()J

    move-result-wide v3

    .line 642
    .local v3, "lastOriginTime":J
    invoke-virtual {p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getFlingRefreshRateChangeIndex()I

    move-result v5

    .line 644
    .local v5, "flingRefreshRateChangeIndex":I
    sget-boolean v6, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    const-string v7, "M-ProMotion"

    if-eqz v6, :cond_5b

    .line 645
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "adjustCurrentTime currentRefreshRate = "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " currentTime = "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " flingRefreshRateChangeIndex = "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " mFlingSupportRefreshRateCount = "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v8, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingSupportRefreshRateCount:I

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " realRefreshRate = "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 649
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Util;->getRefreshRate()F

    move-result v8

    float-to-int v8, v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 645
    invoke-static {v7, v6}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 653
    :cond_5b
    iget v6, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingSupportRefreshRateCount:I

    if-ge v5, v6, :cond_ed

    add-int/lit8 v6, v5, -0x1

    if-gez v6, :cond_65

    goto/16 :goto_ed

    .line 658
    :cond_65
    iget-object v6, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingRefreshRateTimeOffset:Ljava/util/ArrayList;

    add-int/lit8 v8, v5, -0x1

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    .line 659
    .local v6, "timeOffset":F
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Util;->getRefreshRate()F

    move-result v8

    float-to-int v8, v8

    if-eq v0, v8, :cond_c1

    sub-long v8, v1, v3

    long-to-float v8, v8

    iget-object v9, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingRefreshRateVsyncTime:Ljava/util/ArrayList;

    .line 661
    invoke-virtual {v9, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Float;

    invoke-virtual {v9}, Ljava/lang/Float;->floatValue()F

    move-result v9

    const/high16 v10, 0x40000000    # 2.0f

    div-float v10, v6, v10

    sub-float/2addr v9, v10

    cmpg-float v8, v8, v9

    if-gez v8, :cond_c1

    .line 662
    invoke-virtual {p1, v6}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setCurrentOffsetTime(F)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 663
    invoke-virtual {p1, v6}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->increaseTotalOffsetTime(F)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 664
    sget-boolean v8, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v8, :cond_c5

    .line 665
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "realAdjustCurrentTime timeOffset  = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " TotalOffsetTime = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 666
    invoke-virtual {p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getTotalOffsetTime()F

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 665
    invoke-static {v7, v8}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_c5

    .line 669
    :cond_c1
    const/4 v8, 0x0

    invoke-virtual {p1, v8}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setIsChangingRefreshRate(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 672
    :cond_c5
    :goto_c5
    invoke-virtual {p1, v1, v2}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setLastOriginTime(J)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 673
    long-to-float v8, v1

    invoke-virtual {p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getTotalOffsetTime()F

    move-result v9

    add-float/2addr v8, v9

    float-to-long v1, v8

    .line 674
    invoke-virtual {p1, v1, v2}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setCurrentTime(J)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 676
    sget-boolean v8, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v8, :cond_ec

    .line 677
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "adjustCurrentTime newCurrentTime  = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 680
    :cond_ec
    return-wide v1

    .line 655
    .end local v6    # "timeOffset":F
    :cond_ed
    :goto_ed
    return-wide v1
.end method

.method private blacklist adjustVelocity(F)F
    .registers 12
    .param p1, "velocity"    # F

    .line 477
    move v0, p1

    .line 478
    .local v0, "newVelocity":F
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mTouchDownTime:J

    sub-long/2addr v1, v3

    .line 479
    .local v1, "touchScrollTime":J
    iget v3, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mTouchDownPointerY:F

    iget v4, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mLastTouchMovePointerY:F

    sub-float/2addr v3, v4

    .line 480
    .local v3, "deltaY":F
    long-to-float v4, v1

    div-float v4, v3, v4

    const/high16 v5, 0x447a0000    # 1000.0f

    mul-float/2addr v4, v5

    div-float v4, p1, v4

    .line 482
    .local v4, "deltaV":F
    sget-boolean v6, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v6, :cond_4f

    .line 483
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "adjustVelocity  velocity = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " touchScrollTime = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " deltaY = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " result = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "M-ProMotion"

    invoke-static {v7, v6}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 489
    :cond_4f
    const-wide/16 v6, 0xc8

    cmp-long v6, v1, v6

    if-gez v6, :cond_77

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const/high16 v7, 0x43c80000    # 400.0f

    cmpg-float v6, v6, v7

    if-gez v6, :cond_77

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v6

    float-to-double v6, v6

    const-wide/high16 v8, 0x4004000000000000L    # 2.5

    cmpl-double v6, v6, v8

    if-lez v6, :cond_77

    .line 490
    long-to-float v6, v1

    div-float v6, v3, v6

    mul-float/2addr v6, v5

    float-to-double v5, v6

    mul-double/2addr v5, v8

    double-to-float v5, v5

    invoke-static {p1}, Ljava/lang/Math;->signum(F)F

    move-result v6

    mul-float v0, v5, v6

    .line 492
    :cond_77
    return v0
.end method

.method private blacklist boostToMaxRefreshRate(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;I)V
    .registers 5
    .param p1, "refreshRateScenario"    # Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .param p2, "refreshRate"    # I

    .line 750
    const/4 v0, 0x0

    const/4 v1, 0x3

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->updateRefreshInternal(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;III)Z

    .line 752
    return-void
.end method

.method private blacklist calculateRefreshRateIndex(FI)I
    .registers 7
    .param p1, "velocity"    # F
    .param p2, "lowSpeedRefreshRateIndex"    # I

    .line 457
    move v0, p1

    .line 458
    .local v0, "tempVelocity":F
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingVelocityThreshhold:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 460
    .local v1, "count":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_8
    if-ge v2, v1, :cond_23

    .line 461
    iget-object v3, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingVelocityThreshhold:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    cmpl-float v3, v0, v3

    if-lez v3, :cond_20

    .line 462
    if-le v2, p2, :cond_1e

    move v3, p2

    goto :goto_1f

    :cond_1e
    move v3, v2

    :goto_1f
    return v3

    .line 460
    :cond_20
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 465
    .end local v2    # "i":I
    :cond_23
    return p2
.end method

.method private blacklist checkIfActivityStopped(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;)Z
    .registers 5
    .param p1, "refreshRateScenario"    # Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 614
    invoke-virtual {p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getRefreshRateChangeEnabledWhenFling()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_19

    .line 615
    const-string v0, "M-ProMotion"

    const-string v2, "checkActivityStopped true"

    invoke-static {v0, v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 616
    const/16 v0, 0x3e8

    const/4 v2, 0x3

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->updateRefreshInternal(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;III)Z

    .line 618
    invoke-virtual {p1, v1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setRefreshRateChangeEnabledWhenFling(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 619
    const/4 v0, 0x1

    return v0

    .line 621
    :cond_19
    return v1
.end method

.method private blacklist dealWithDownEvent()V
    .registers 3

    .line 986
    const-string v0, "M-ProMotion"

    const-string v1, "dealWithDownEvent"

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 987
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mActiveRefreshScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    const/16 v1, 0x3e9

    if-eqz v0, :cond_13

    .line 988
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mActiveRefreshScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    invoke-direct {p0, v0, v1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->updateScrollAction(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;I)V

    goto :goto_16

    .line 990
    :cond_13
    invoke-direct {p0, v1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->updateRefreshRateWhenTouchScroll(I)Z

    .line 992
    :goto_16
    return-void
.end method

.method private blacklist getIMEWindow()Landroid/view/Window;
    .registers 2

    .line 1041
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mImeWindow:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_6

    .line 1042
    const/4 v0, 0x0

    return-object v0

    .line 1044
    :cond_6
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mImeWindow:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/Window;

    return-object v0
.end method

.method private blacklist getTouchScrollState()I
    .registers 4

    .line 941
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Util;->getRefreshRate()F

    move-result v0

    float-to-int v0, v0

    .line 942
    .local v0, "currentRefreshRate":I
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRateInfo:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;

    invoke-virtual {v1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->getSlowScrollRefreshRate()I

    move-result v1

    if-ge v0, v1, :cond_f

    .line 943
    const/4 v1, -0x1

    return v1

    .line 945
    :cond_f
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingSupportedRefreshRate:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v1

    return v1
.end method

.method private blacklist hasVideoWhenFlingUpdate(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;I)Z
    .registers 5
    .param p1, "refreshRateScenario"    # Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .param p2, "flingRefreshRateChangeIndex"    # I

    .line 627
    invoke-virtual {p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->hasVideo()Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 628
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingSupportedRefreshRate:Ljava/util/ArrayList;

    add-int/lit8 v1, p2, 0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRateInfo:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;

    .line 629
    invoke-virtual {v1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->getVideoFloorRefreshRate()I

    move-result v1

    if-ge v0, v1, :cond_3c

    .line 630
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "List with video, min support refresh rate is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRateInfo:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;

    .line 631
    invoke-virtual {v1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->getVideoFloorRefreshRate()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 630
    const-string v1, "M-ProMotion"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 632
    const/4 v0, 0x1

    return v0

    .line 635
    :cond_3c
    const/4 v0, 0x0

    return v0
.end method

.method private blacklist isPipModeOrMultiWindowMode(Landroid/content/Context;)Z
    .registers 5
    .param p1, "Context"    # Landroid/content/Context;

    .line 469
    move-object v0, p1

    check-cast v0, Landroid/app/Activity;

    .line 470
    .local v0, "activity":Landroid/app/Activity;
    const/4 v1, 0x0

    if-eqz v0, :cond_14

    .line 471
    invoke-virtual {v0}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result v2

    if-nez v2, :cond_12

    invoke-virtual {v0}, Landroid/app/Activity;->isInPictureInPictureMode()Z

    move-result v2

    if-eqz v2, :cond_13

    :cond_12
    const/4 v1, 0x1

    :cond_13
    return v1

    .line 473
    :cond_14
    return v1
.end method

.method private static declared-synchronized blacklist notifyRefreshRateChangedIfNeeded(I)V
    .registers 4
    .param p0, "refreshRate"    # I

    const-class v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    monitor-enter v0

    .line 169
    :try_start_3
    sget-object v1, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRateListeners:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_19

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$VariableRefreshRateListener;

    .line 170
    .local v2, "listener":Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$VariableRefreshRateListener;
    invoke-interface {v2, p0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$VariableRefreshRateListener;->onVariableRefreshRateChanged(I)V
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_1b

    .line 171
    .end local v2    # "listener":Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$VariableRefreshRateListener;
    goto :goto_9

    .line 172
    :cond_19
    monitor-exit v0

    return-void

    .line 168
    .end local p0    # "refreshRate":I
    :catchall_1b
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private blacklist onListFlingFinished(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;)V
    .registers 9
    .param p1, "refreshRateScenario"    # Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 684
    invoke-virtual {p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getCurrentFlingState()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq v0, v2, :cond_c

    .line 685
    invoke-virtual {p1, v1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setCurrentFlingState(I)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 686
    return-void

    .line 689
    :cond_c
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    invoke-virtual {p1, v3, v4}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setLastFlingFinishTime(J)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 690
    invoke-virtual {p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getDistanceCoef()F

    move-result v0

    const v3, 0x3f7d70a4    # 0.99f

    cmpl-float v0, v0, v3

    const-string v3, "M-ProMotion"

    const/4 v4, 0x0

    if-lez v0, :cond_3d

    .line 691
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mActiveRefreshScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    if-eqz v0, :cond_37

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mActiveRefreshScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    if-eq v0, p1, :cond_37

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mActiveRefreshScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 693
    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getCurrentFlingState()I

    move-result v0

    if-ne v0, v2, :cond_37

    .line 694
    const-string v0, "Another list is fling update"

    invoke-static {v3, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4e

    .line 696
    :cond_37
    const/16 v0, 0x3e8

    invoke-direct {p0, v0, p1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->updateRefreshRateWhenFling(ILcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;)Z

    goto :goto_4e

    .line 700
    :cond_3d
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$WorkerHandler;

    invoke-virtual {v0, v4}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$WorkerHandler;->removeMessages(I)V

    .line 701
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$WorkerHandler;

    const-wide/16 v5, 0x96

    invoke-virtual {v0, v4, v5, v6}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$WorkerHandler;->sendEmptyMessageDelayed(IJ)Z

    .line 702
    const-string v0, "onListFlingFinished List stop by other reason"

    invoke-static {v3, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 705
    :goto_4e
    invoke-virtual {p1, v1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setCurrentFlingState(I)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    move-result-object v0

    .line 706
    invoke-virtual {v0, v4}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setFlingRefreshRateChangeIndex(I)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    move-result-object v0

    .line 707
    invoke-virtual {v0, v4}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setRefreshRateChangeEnabledWhenFling(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    move-result-object v0

    .line 708
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setDistanceCoef(F)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    move-result-object v0

    .line 709
    invoke-virtual {v0, v4}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setRefreshRateChangeNotFinish(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    move-result-object v0

    .line 710
    invoke-virtual {v0, v4}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setIsChangingRefreshRate(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 711
    const/4 v0, -0x1

    invoke-static {v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->notifyRefreshRateChangedIfNeeded(I)V

    .line 712
    return-void
.end method

.method private blacklist onListFlingStart(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;)V
    .registers 23
    .param p1, "refreshRateScenario"    # Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 336
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "List fling start"

    const-string v3, "M-ProMotion"

    invoke-static {v3, v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogi(Ljava/lang/String;Ljava/lang/String;)V

    .line 339
    iget-object v2, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mActiveRefreshScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    const/4 v4, 0x0

    if-eqz v2, :cond_1a

    .line 340
    iget-object v2, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mActiveRefreshScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    invoke-virtual {v2, v4}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setRefreshRateChangeEnabledWhenFling(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 341
    iget-object v2, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$WorkerHandler;

    invoke-virtual {v2, v4}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$WorkerHandler;->removeMessages(I)V

    .line 346
    :cond_1a
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isMSync3SmoothFlingEnabled()Z

    move-result v2

    const/4 v5, 0x1

    if-eqz v2, :cond_37

    iget-object v2, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRatePolicyExt:Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;

    if-eqz v2, :cond_37

    .line 347
    iget-object v2, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRatePolicyExt:Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;

    .line 348
    invoke-interface {v2}, Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;->getSmoothFlingSplinePosition()[F

    move-result-object v2

    .line 347
    invoke-virtual {v1, v2}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setRealSplinePosition([F)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 349
    iget-object v2, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRatePolicyExt:Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;

    invoke-interface {v2}, Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;->getSmoothFlingSplinePositionCount()I

    move-result v2

    iput v2, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mSplinePositionCount:I

    goto :goto_47

    .line 351
    :cond_37
    nop

    .line 352
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getOriginalSplinePosition()[F

    move-result-object v2

    .line 351
    invoke-virtual {v1, v2}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setRealSplinePosition([F)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 353
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getOriginalSplinePosition()[F

    move-result-object v2

    array-length v2, v2

    sub-int/2addr v2, v5

    iput v2, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mSplinePositionCount:I

    .line 356
    :goto_47
    iput-object v1, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mActiveRefreshScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 358
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getCurrentVelocity()F

    move-result v2

    .line 360
    .local v2, "velocity":F
    invoke-virtual {v1, v4}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setCurrentFlingState(I)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    move-result-object v6

    .line 361
    invoke-virtual {v6}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->resetTotalOffsetTime()Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    move-result-object v6

    .line 362
    invoke-virtual {v6, v4}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setRefreshRateChangeNotFinish(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    move-result-object v6

    .line 363
    invoke-virtual {v6, v4}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setIsChangingRefreshRate(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 365
    iget-object v6, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mActiveReEventScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;

    if-eqz v6, :cond_65

    .line 366
    iget-object v6, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mActiveReEventScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;

    invoke-virtual {v6, v4}, Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;->setIsMarked(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;

    .line 369
    :cond_65
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->getTouchScrollState()I

    move-result v6

    .line 370
    .local v6, "touchScrollState":I
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v7

    iget v8, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mLowSpeedRefreshRateIndex:I

    invoke-direct {v0, v7, v8}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->calculateRefreshRateIndex(FI)I

    move-result v7

    .line 371
    .local v7, "velocityIndex":I
    if-ge v7, v6, :cond_77

    move v8, v7

    goto :goto_78

    :cond_77
    move v8, v6

    .line 373
    .local v8, "refreshrateIndex":I
    :goto_78
    const/4 v9, 0x0

    .line 374
    .local v9, "refreshRateByTouch":I
    const/4 v10, -0x1

    if-eq v6, v10, :cond_88

    .line 375
    iget-object v11, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingSupportedRefreshRate:Ljava/util/ArrayList;

    invoke-virtual {v11, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v9

    .line 378
    :cond_88
    const/4 v11, 0x0

    if-eq v6, v10, :cond_cb

    .line 379
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v10

    const/high16 v12, 0x447a0000    # 1000.0f

    cmpg-float v10, v10, v12

    if-ltz v10, :cond_cb

    const/16 v10, 0x3c

    if-gt v9, v10, :cond_9a

    goto :goto_cb

    .line 389
    :cond_9a
    invoke-virtual {v1, v8}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setFlingRefreshRateChangeIndex(I)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    move-result-object v10

    .line 390
    invoke-virtual {v10, v9}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setCurrentRefreshrate(I)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    move-result-object v10

    .line 391
    invoke-virtual {v10, v5}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setRefreshRateChangeEnabledWhenFling(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 392
    invoke-direct {v0, v1, v9}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->boostToMaxRefreshRate(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;I)V

    .line 393
    invoke-static {v9}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->notifyRefreshRateChangedIfNeeded(I)V

    .line 396
    iget-object v5, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRateInfo:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;

    invoke-virtual {v5}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->getIsCustomerFlingPolicy()Z

    move-result v5

    if-eqz v5, :cond_fc

    .line 397
    iget-object v5, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingRefreshRateTimeOffset:Ljava/util/ArrayList;

    .line 398
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getFlingRefreshRateChangeIndex()I

    move-result v10

    .line 397
    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Float;

    .line 398
    invoke-virtual {v5}, Ljava/lang/Float;->doubleValue()D

    move-result-wide v12

    .line 397
    invoke-virtual {v1, v12, v13}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setCurrentDeltaTime(D)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    move-result-object v5

    .line 399
    invoke-virtual {v5, v11}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setDistanceCoef(F)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    goto :goto_fc

    .line 382
    :cond_cb
    :goto_cb
    invoke-virtual {v1, v4}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setRefreshRateChangeEnabledWhenFling(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 383
    sget-boolean v5, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v5, :cond_fc

    .line 384
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Do igonre refresh rate change when fling  touchScrollState = "

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v10, ", velocity = "

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v10, ", refreshRateByTouch = "

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 404
    :cond_fc
    :goto_fc
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getScenarioContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v0, v5}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->isPipModeOrMultiWindowMode(Landroid/content/Context;)Z

    move-result v5

    if-eqz v5, :cond_112

    .line 405
    invoke-virtual {v1, v4}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setRefreshRateChangeEnabledWhenFling(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 406
    sget-boolean v4, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v4, :cond_112

    .line 407
    const-string v4, "PIP Mode or MultiWindow Mode"

    invoke-static {v3, v4}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 412
    :cond_112
    cmpl-float v4, v2, v11

    if-eqz v4, :cond_1d2

    iget-object v4, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRateInfo:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;

    invoke-virtual {v4}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->getIsCustomerFlingPolicy()Z

    move-result v4

    if-nez v4, :cond_1d2

    .line 413
    invoke-direct {v0, v2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->adjustVelocity(F)F

    move-result v4

    invoke-virtual {v1, v4}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setCurrentVelocity(F)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 415
    iget-object v4, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRatePolicyExt:Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;

    if-eqz v4, :cond_1d2

    .line 416
    iget-object v12, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRatePolicyExt:Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;

    iget-object v4, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRateInfo:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;

    .line 417
    invoke-virtual {v4}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->getInflextion()F

    move-result v13

    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getCurrentVelocity()F

    move-result v14

    .line 418
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getFlingFriction()F

    move-result v15

    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getPhysicalCoeff()F

    move-result v16

    iget-object v4, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRateInfo:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;

    .line 419
    invoke-virtual {v4}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->getMaximumVelocity()F

    move-result v17

    iget v4, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mSplinePositionCount:I

    .line 420
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getRealSplinePosition()[F

    move-result-object v19

    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isMSync3SmoothFlingEnabled()Z

    move-result v20

    .line 416
    move/from16 v18, v4

    invoke-interface/range {v12 .. v20}, Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;->getSplineFlingDuration(FFFFFI[FZ)I

    move-result v4

    .line 423
    .local v4, "splineDuration":I
    iget-object v12, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRatePolicyExt:Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;

    iget-object v5, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRateInfo:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;

    .line 424
    invoke-virtual {v5}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->getInflextion()F

    move-result v13

    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getCurrentVelocity()F

    move-result v14

    .line 425
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getFlingFriction()F

    move-result v15

    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getPhysicalCoeff()F

    move-result v16

    iget-object v5, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRateInfo:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;

    .line 426
    invoke-virtual {v5}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->getMaximumVelocity()F

    move-result v17

    iget v5, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mSplinePositionCount:I

    .line 427
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getRealSplinePosition()[F

    move-result-object v19

    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isMSync3SmoothFlingEnabled()Z

    move-result v20

    .line 423
    move/from16 v18, v5

    invoke-interface/range {v12 .. v20}, Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;->getSplineFlingDistance(FFFFFI[FZ)D

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    .line 429
    .local v5, "splineFlingDistance":Ljava/lang/Double;
    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v12

    invoke-static {v2}, Ljava/lang/Math;->signum(F)F

    move-result v10

    float-to-double v14, v10

    mul-double/2addr v12, v14

    double-to-int v10, v12

    .line 431
    .local v10, "splineDistance":I
    invoke-virtual {v1, v4}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setSplineDuration(I)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    move-result-object v12

    .line 432
    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v13

    invoke-virtual {v12, v13, v14}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setSplineFlingDistance(D)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    move-result-object v12

    .line 433
    invoke-virtual {v12, v10}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setSplineDistance(I)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    move-result-object v12

    .line 434
    invoke-virtual {v12, v11}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setDistanceCoef(F)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 436
    sget-boolean v11, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v11, :cond_1d2

    .line 437
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "FLING START splineDuration = "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " splineDistance ="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " velocity = "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v3, v11}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 440
    const-wide/16 v11, 0x0

    invoke-virtual {v1, v11, v12}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setLastCurrentTime(J)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 445
    .end local v4    # "splineDuration":I
    .end local v5    # "splineFlingDistance":Ljava/lang/Double;
    .end local v10    # "splineDistance":I
    :cond_1d2
    sget-boolean v4, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v4, :cond_224

    .line 446
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onListFlingStart action = FLING_START velocity = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " mSplineDuration = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 448
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getSplineDuration()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " mSplineFlingDistance = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 449
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getSplineFlingDistance()D

    move-result-wide v10

    invoke-virtual {v4, v10, v11}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " mSplineDistance = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 450
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getSplineDistance()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " isEnabled = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 451
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getRefreshRateChangeEnabledWhenFling()Z

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 446
    invoke-static {v3, v4}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 453
    :cond_224
    return-void
.end method

.method private blacklist onListFlingUpdate(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;)V
    .registers 38
    .param p1, "refreshRateScenario"    # Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 537
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setCurrentFlingState(I)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 539
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getCurrentTime()J

    move-result-wide v3

    .line 540
    .local v3, "currentTime":J
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getSplineDuration()I

    move-result v15

    .line 541
    .local v15, "splineDuration":I
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getSplineDistance()I

    move-result v13

    .line 542
    .local v13, "splineDistance":I
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getRealSplinePosition()[F

    move-result-object v19

    .line 543
    .local v19, "realSplinePosition":[F
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getFlingRefreshRateChangeIndex()I

    move-result v14

    .line 544
    .local v14, "flingRefreshRateChangeIndex":I
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getCurrentRefreshrate()I

    move-result v20

    .line 547
    .local v20, "currentRefreshRate":I
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getRefreshRateChangeNotFinish()Z

    move-result v5

    if-eqz v5, :cond_30

    .line 548
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isEnableFramePrefetcher()Z

    move-result v5

    if-nez v5, :cond_30

    .line 549
    invoke-direct/range {p0 .. p1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->adjustCurrentTime(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;)J

    move-result-wide v3

    .line 553
    :cond_30
    long-to-float v5, v3

    int-to-long v6, v15

    const-wide/32 v8, 0xf4240

    mul-long/2addr v6, v8

    long-to-float v6, v6

    div-float v21, v5, v6

    .line 554
    .local v21, "t":F
    iget v5, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mSplinePositionCount:I

    int-to-float v5, v5

    mul-float v5, v5, v21

    float-to-int v11, v5

    .line 555
    .local v11, "index":I
    const/high16 v5, 0x3f800000    # 1.0f

    .line 556
    .local v5, "distanceCoef":F
    const/4 v6, 0x0

    .line 557
    .local v6, "velocityCoef":F
    iget v7, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mSplinePositionCount:I

    if-ge v11, v7, :cond_67

    .line 558
    int-to-float v7, v11

    iget v8, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mSplinePositionCount:I

    int-to-float v8, v8

    div-float/2addr v7, v8

    .line 559
    .local v7, "t_inf":F
    add-int/lit8 v8, v11, 0x1

    int-to-float v8, v8

    iget v9, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mSplinePositionCount:I

    int-to-float v9, v9

    div-float/2addr v8, v9

    .line 560
    .local v8, "t_sup":F
    aget v9, v19, v11

    .line 561
    .local v9, "d_inf":F
    add-int/lit8 v10, v11, 0x1

    aget v10, v19, v10

    .line 562
    .local v10, "d_sup":F
    sub-float v12, v10, v9

    sub-float v16, v8, v7

    div-float v6, v12, v16

    .line 563
    sub-float v12, v21, v7

    mul-float/2addr v12, v6

    add-float v5, v9, v12

    move v12, v5

    move/from16 v22, v6

    goto :goto_6a

    .line 557
    .end local v7    # "t_inf":F
    .end local v8    # "t_sup":F
    .end local v9    # "d_inf":F
    .end local v10    # "d_sup":F
    :cond_67
    move v12, v5

    move/from16 v22, v6

    .line 565
    .end local v5    # "distanceCoef":F
    .end local v6    # "velocityCoef":F
    .local v12, "distanceCoef":F
    .local v22, "velocityCoef":F
    :goto_6a
    int-to-float v5, v13

    mul-float/2addr v5, v12

    float-to-double v9, v5

    .line 566
    .local v9, "currentDistance":D
    int-to-float v5, v13

    mul-float v5, v5, v22

    int-to-float v6, v15

    div-float/2addr v5, v6

    const/high16 v6, 0x447a0000    # 1000.0f

    mul-float v8, v5, v6

    .line 568
    .local v8, "currentVelocity":F
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getCurrentDistance()D

    move-result-wide v23

    .line 569
    .local v23, "lastDistance":D
    invoke-virtual {v1, v9, v10}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setCurrentDistance(D)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    move-result-object v5

    .line 570
    invoke-virtual {v5, v8}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setCurrentVelocity(F)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    move-result-object v5

    .line 571
    invoke-virtual {v5, v12}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setDistanceCoef(F)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 573
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getRefreshRateChangeEnabledWhenFling()Z

    move-result v5

    if-eqz v5, :cond_1f5

    iget v5, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingSupportRefreshRateCount:I

    sub-int/2addr v5, v2

    if-ge v14, v5, :cond_1f5

    .line 575
    invoke-direct {v0, v1, v14}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->hasVideoWhenFlingUpdate(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;I)Z

    move-result v5

    if-eqz v5, :cond_a8

    move v2, v8

    move-wide v7, v9

    move/from16 v32, v11

    move/from16 v33, v12

    move/from16 v27, v13

    move v9, v14

    move/from16 v28, v15

    move-object/from16 v35, v1

    move-object v1, v0

    move-object/from16 v0, v35

    goto/16 :goto_205

    .line 577
    :cond_a8
    iget-object v5, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRatePolicyExt:Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;

    if-eqz v5, :cond_1e4

    .line 578
    const-wide/16 v25, 0x0

    .line 579
    .local v25, "stepGap":D
    iget-object v5, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRatePolicyExt:Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;

    .line 580
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getCurrentRefreshrate()I

    move-result v16

    invoke-static {}, Lcom/mediatek/boostfwk/utils/Util;->getRefreshRate()F

    move-result v6

    float-to-int v6, v6

    iget-object v7, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingSupportedRefreshRate:Ljava/util/ArrayList;

    .line 581
    invoke-virtual {v7, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v17

    iget-object v7, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingRefreshRateVsyncTime:Ljava/util/ArrayList;

    .line 582
    invoke-virtual {v7, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->doubleValue()D

    move-result-wide v27

    iget-object v7, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingRefreshRateTimeOffset:Ljava/util/ArrayList;

    .line 583
    invoke-virtual {v7, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->doubleValue()D

    move-result-wide v29

    iget v7, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mSplinePositionCount:I

    .line 579
    move/from16 v18, v6

    move/from16 v31, v7

    move-wide v6, v3

    move v2, v8

    .end local v8    # "currentVelocity":F
    .local v2, "currentVelocity":F
    move/from16 v8, v16

    move-wide v0, v9

    .end local v9    # "currentDistance":D
    .local v0, "currentDistance":D
    move/from16 v9, v18

    move/from16 v10, v17

    move/from16 v32, v11

    move/from16 v33, v12

    .end local v11    # "index":I
    .end local v12    # "distanceCoef":F
    .local v32, "index":I
    .local v33, "distanceCoef":F
    move-wide/from16 v11, v27

    move/from16 v27, v13

    move/from16 v34, v14

    .end local v13    # "splineDistance":I
    .end local v14    # "flingRefreshRateChangeIndex":I
    .local v27, "splineDistance":I
    .local v34, "flingRefreshRateChangeIndex":I
    move-wide/from16 v13, v29

    move/from16 v28, v15

    .end local v15    # "splineDuration":I
    .local v28, "splineDuration":I
    move/from16 v16, v27

    move/from16 v17, v31

    move-object/from16 v18, v19

    invoke-interface/range {v5 .. v18}, Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;->calculateGap(JIIIDDIII[F)D

    move-result-wide v5

    .line 586
    .end local v25    # "stepGap":D
    .local v5, "stepGap":D
    sget-boolean v7, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v7, :cond_19e

    .line 587
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "dis = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " currentTime = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " deltaDistance ="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    sub-double v9, v0, v23

    invoke-virtual {v7, v9, v10}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " deltaTime = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 589
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getLastCurrentTime()J

    move-result-wide v8

    sub-long v8, v3, v8

    long-to-float v8, v8

    const v9, 0x49742400    # 1000000.0f

    div-float/2addr v8, v9

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " deltaGap = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " velocity = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " realVelocity = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    sub-double v10, v0, v23

    .line 593
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getLastCurrentTime()J

    move-result-wide v12

    sub-long v12, v3, v12

    long-to-float v8, v12

    div-float/2addr v8, v9

    float-to-double v8, v8

    div-double/2addr v10, v8

    invoke-virtual {v7, v10, v11}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 587
    const-string v8, "M-ProMotion"

    invoke-static {v8, v7}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 595
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "onListFlingUpdate stepGap = "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, " flingRefreshRateChangeIndex = "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    move/from16 v9, v34

    .end local v34    # "flingRefreshRateChangeIndex":I
    .local v9, "flingRefreshRateChangeIndex":I
    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v7}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 597
    move-wide v7, v0

    move-object/from16 v0, p1

    .end local v0    # "currentDistance":D
    .local v7, "currentDistance":D
    invoke-virtual {v0, v3, v4}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setLastCurrentTime(J)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    goto :goto_1a3

    .line 586
    .end local v7    # "currentDistance":D
    .end local v9    # "flingRefreshRateChangeIndex":I
    .restart local v0    # "currentDistance":D
    .restart local v34    # "flingRefreshRateChangeIndex":I
    :cond_19e
    move-wide v7, v0

    move/from16 v9, v34

    move-object/from16 v0, p1

    .line 600
    .end local v0    # "currentDistance":D
    .end local v34    # "flingRefreshRateChangeIndex":I
    .restart local v7    # "currentDistance":D
    .restart local v9    # "flingRefreshRateChangeIndex":I
    :goto_1a3
    move-object/from16 v1, p0

    iget v10, v1, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingSupportRefreshRateCount:I

    if-ge v9, v10, :cond_1f4

    iget-object v10, v1, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingRefreshRateChangeGap:Ljava/util/ArrayList;

    .line 601
    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Float;

    invoke-virtual {v10}, Ljava/lang/Float;->floatValue()F

    move-result v10

    float-to-double v10, v10

    cmpg-double v10, v5, v10

    if-gtz v10, :cond_1f4

    const-wide/16 v10, 0x0

    cmpl-double v10, v5, v10

    if-lez v10, :cond_1f4

    .line 603
    iget-object v10, v1, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingSupportedRefreshRate:Ljava/util/ArrayList;

    add-int/lit8 v14, v9, 0x1

    invoke-virtual {v10, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    .line 604
    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    .line 603
    invoke-direct {v1, v10, v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->updateRefreshRateWhenFling(ILcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;)Z

    move-result v10

    if-eqz v10, :cond_1f4

    .line 605
    const/4 v10, 0x1

    invoke-virtual {v0, v10}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setRefreshRateChangeNotFinish(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    move-result-object v11

    .line 606
    invoke-virtual {v11, v10}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setIsChangingRefreshRate(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 607
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getCurrentRefreshrate()I

    move-result v10

    invoke-static {v10}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->notifyRefreshRateChangedIfNeeded(I)V

    goto :goto_1f4

    .line 577
    .end local v2    # "currentVelocity":F
    .end local v5    # "stepGap":D
    .end local v7    # "currentDistance":D
    .end local v27    # "splineDistance":I
    .end local v28    # "splineDuration":I
    .end local v32    # "index":I
    .end local v33    # "distanceCoef":F
    .restart local v8    # "currentVelocity":F
    .local v9, "currentDistance":D
    .restart local v11    # "index":I
    .restart local v12    # "distanceCoef":F
    .restart local v13    # "splineDistance":I
    .restart local v14    # "flingRefreshRateChangeIndex":I
    .restart local v15    # "splineDuration":I
    :cond_1e4
    move v2, v8

    move-wide v7, v9

    move/from16 v32, v11

    move/from16 v33, v12

    move/from16 v27, v13

    move v9, v14

    move/from16 v28, v15

    move-object/from16 v35, v1

    move-object v1, v0

    move-object/from16 v0, v35

    .line 611
    .end local v8    # "currentVelocity":F
    .end local v11    # "index":I
    .end local v12    # "distanceCoef":F
    .end local v13    # "splineDistance":I
    .end local v14    # "flingRefreshRateChangeIndex":I
    .end local v15    # "splineDuration":I
    .restart local v2    # "currentVelocity":F
    .restart local v7    # "currentDistance":D
    .local v9, "flingRefreshRateChangeIndex":I
    .restart local v27    # "splineDistance":I
    .restart local v28    # "splineDuration":I
    .restart local v32    # "index":I
    .restart local v33    # "distanceCoef":F
    :cond_1f4
    :goto_1f4
    return-void

    .line 573
    .end local v2    # "currentVelocity":F
    .end local v7    # "currentDistance":D
    .end local v27    # "splineDistance":I
    .end local v28    # "splineDuration":I
    .end local v32    # "index":I
    .end local v33    # "distanceCoef":F
    .restart local v8    # "currentVelocity":F
    .local v9, "currentDistance":D
    .restart local v11    # "index":I
    .restart local v12    # "distanceCoef":F
    .restart local v13    # "splineDistance":I
    .restart local v14    # "flingRefreshRateChangeIndex":I
    .restart local v15    # "splineDuration":I
    :cond_1f5
    move v2, v8

    move-wide v7, v9

    move/from16 v32, v11

    move/from16 v33, v12

    move/from16 v27, v13

    move v9, v14

    move/from16 v28, v15

    move-object/from16 v35, v1

    move-object v1, v0

    move-object/from16 v0, v35

    .line 575
    .end local v8    # "currentVelocity":F
    .end local v11    # "index":I
    .end local v12    # "distanceCoef":F
    .end local v13    # "splineDistance":I
    .end local v14    # "flingRefreshRateChangeIndex":I
    .end local v15    # "splineDuration":I
    .restart local v2    # "currentVelocity":F
    .restart local v7    # "currentDistance":D
    .local v9, "flingRefreshRateChangeIndex":I
    .restart local v27    # "splineDistance":I
    .restart local v28    # "splineDuration":I
    .restart local v32    # "index":I
    .restart local v33    # "distanceCoef":F
    :goto_205
    return-void
.end method

.method private blacklist onListFlingUpdateWithCustomerPolicy(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;)V
    .registers 22
    .param p1, "refreshRateScenario"    # Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 497
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setCurrentFlingState(I)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 498
    const-wide/16 v3, 0x0

    .line 499
    .local v3, "stepGap":D
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getCurrentDistance()D

    move-result-wide v13

    .line 500
    .local v13, "currentDistance":D
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getCurrentDeltaDistance()D

    move-result-wide v11

    .line 501
    .local v11, "currentDeltaDistance":D
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getFlingRefreshRateChangeIndex()I

    move-result v15

    .line 503
    .local v15, "flingRefreshRateChangeIndex":I
    sget-boolean v5, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v5, :cond_3c

    .line 504
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onListFlingUpdateWithCustomerPolicy  currentDistance = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v13, v14}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " currentDeltaDistance = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v11, v12}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "M-ProMotion"

    invoke-static {v6, v5}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 509
    :cond_3c
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getRefreshRateChangeEnabledWhenFling()Z

    move-result v5

    if-eqz v5, :cond_bc

    iget v5, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingSupportRefreshRateCount:I

    sub-int/2addr v5, v2

    if-ge v15, v5, :cond_bc

    .line 511
    invoke-direct {v0, v1, v15}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->hasVideoWhenFlingUpdate(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;I)Z

    move-result v5

    if-eqz v5, :cond_51

    move-wide/from16 v18, v11

    goto/16 :goto_be

    .line 513
    :cond_51
    iget-object v5, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRatePolicyExt:Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;

    if-eqz v5, :cond_af

    .line 514
    iget-object v5, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRatePolicyExt:Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;

    iget v10, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingSupportRefreshRateCount:I

    iget-object v6, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingRefreshRateChangeGap:Ljava/util/ArrayList;

    .line 516
    invoke-virtual {v6, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v16

    .line 514
    move-wide v6, v13

    move-wide v8, v11

    move/from16 v17, v10

    move v10, v15

    move-wide/from16 v18, v11

    .end local v11    # "currentDeltaDistance":D
    .local v18, "currentDeltaDistance":D
    move/from16 v11, v17

    move/from16 v12, v16

    invoke-interface/range {v5 .. v12}, Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;->checkIfRefreshRateChangeNeeded(DDIIF)Z

    move-result v5

    if-eqz v5, :cond_b1

    .line 517
    iget-object v5, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingSupportedRefreshRate:Ljava/util/ArrayList;

    add-int/lit8 v6, v15, 0x1

    .line 518
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 517
    invoke-direct {v0, v5, v1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->updateRefreshRateWhenFling(ILcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;)Z

    move-result v5

    if-eqz v5, :cond_b1

    .line 521
    iget-object v5, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingRefreshRateTimeOffset:Ljava/util/ArrayList;

    .line 522
    invoke-virtual {v5, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Float;

    invoke-virtual {v5}, Ljava/lang/Float;->doubleValue()D

    move-result-wide v5

    .line 521
    invoke-virtual {v1, v5, v6}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setCurrentDeltaTime(D)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    move-result-object v5

    .line 523
    invoke-virtual {v5, v2}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setIsChangingRefreshRate(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 524
    iget-object v2, v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingSupportedRefreshRate:Ljava/util/ArrayList;

    add-int/lit8 v5, v15, 0x1

    .line 525
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 524
    invoke-static {v2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->notifyRefreshRateChangedIfNeeded(I)V

    goto :goto_b1

    .line 513
    .end local v18    # "currentDeltaDistance":D
    .restart local v11    # "currentDeltaDistance":D
    :cond_af
    move-wide/from16 v18, v11

    .line 531
    .end local v11    # "currentDeltaDistance":D
    .restart local v18    # "currentDeltaDistance":D
    :cond_b1
    :goto_b1
    double-to-float v2, v13

    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getSplineDistance()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v2, v5

    .line 532
    .local v2, "distanceCoef":F
    invoke-virtual {v1, v2}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setDistanceCoef(F)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 533
    return-void

    .line 509
    .end local v2    # "distanceCoef":F
    .end local v18    # "currentDeltaDistance":D
    .restart local v11    # "currentDeltaDistance":D
    :cond_bc
    move-wide/from16 v18, v11

    .line 511
    .end local v11    # "currentDeltaDistance":D
    .restart local v18    # "currentDeltaDistance":D
    :goto_be
    return-void
.end method

.method private blacklist onListScrollerInit(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;)V
    .registers 4
    .param p1, "refreshRateScenario"    # Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 325
    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setCurrentFlingState(I)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    move-result-object v0

    .line 326
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isVariableRefreshRateSupported()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setVariableRefreshRateEnabled(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    move-result-object v0

    .line 327
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isMSync3SmoothFlingEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setSmoothFlingEnabled(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    move-result-object v0

    .line 328
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setListScrollStateListening(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingRefreshRateTimeOffset:Ljava/util/ArrayList;

    .line 329
    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setFlingRefreshRateChangeTimeOffset(Ljava/util/ArrayList;)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingRefreshRateVsyncTime:Ljava/util/ArrayList;

    .line 330
    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setFlingRefreshRateVSyncTime(Ljava/util/ArrayList;)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 332
    const-string v0, "M-ProMotion"

    const-string v1, "onListScrollerInit action = SCROLL_INIT"

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 333
    return-void
.end method

.method private blacklist onViewEventUpdate(Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;)V
    .registers 4
    .param p1, "eventScenario"    # Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;

    .line 716
    iput-object p1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mActiveReEventScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;

    .line 717
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mActiveRefreshScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    const/4 v1, 0x1

    if-eqz v0, :cond_14

    .line 718
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mActiveRefreshScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getCurrentFlingState()I

    move-result v0

    if-ne v0, v1, :cond_14

    .line 719
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mActiveRefreshScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setHasVideo(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 722
    :cond_14
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mActiveReEventScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;->setIsMarked(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;

    .line 723
    return-void
.end method

.method public static blacklist registerVariableRefreshRateListener(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$VariableRefreshRateListener;)V
    .registers 2
    .param p0, "listener"    # Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$VariableRefreshRateListener;

    .line 155
    if-nez p0, :cond_3

    .line 156
    return-void

    .line 158
    :cond_3
    sget-object v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRateListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 159
    return-void
.end method

.method public static blacklist unregisterVariableRefreshRateListener(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$VariableRefreshRateListener;)V
    .registers 2
    .param p0, "listener"    # Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$VariableRefreshRateListener;

    .line 162
    if-nez p0, :cond_3

    .line 163
    return-void

    .line 165
    :cond_3
    sget-object v0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRateListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 166
    return-void
.end method

.method private blacklist updateIMERefreshRate(ILandroid/view/Window;)V
    .registers 5
    .param p1, "action"    # I
    .param p2, "window"    # Landroid/view/Window;

    .line 1060
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Update IME Action = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "M-ProMotion"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBeginAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1062
    invoke-virtual {p2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 1067
    .local v0, "windowLayoutParams":Landroid/view/WindowManager$LayoutParams;
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 1068
    return-void
.end method

.method private blacklist updateRefreshInternal(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;III)Z
    .registers 7
    .param p1, "refreshRateScenario"    # Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .param p2, "refreshRate"    # I
    .param p3, "scenarioAction"    # I
    .param p4, "scenarioType"    # I

    .line 899
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateRefreshInternal RefreshRate = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "M-ProMotion"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 902
    if-eqz p1, :cond_1f

    .line 903
    invoke-virtual {p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getScenarioContext()Landroid/content/Context;

    move-result-object v0

    .local v0, "activityContext":Landroid/content/Context;
    goto :goto_27

    .line 905
    .end local v0    # "activityContext":Landroid/content/Context;
    :cond_1f
    invoke-static {}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getInstance()Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 908
    .restart local v0    # "activityContext":Landroid/content/Context;
    :goto_27
    if-eqz v0, :cond_2c

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->isPipModeOrMultiWindowMode(Landroid/content/Context;)Z

    :cond_2c
    const/4 v1, 0x0

    return v1
.end method

.method private blacklist updateRefreshRateWhenFling(ILcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;)Z
    .registers 9
    .param p1, "refreshRate"    # I
    .param p2, "refreshRateScenario"    # Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 732
    const/16 v0, 0x3e8

    if-ne p1, v0, :cond_9

    .line 733
    const-wide/16 v0, 0x0

    invoke-virtual {p2, v0, v1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setFrameId(J)V

    .line 736
    :cond_9
    invoke-virtual {p2}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getCurrentRefreshrate()I

    move-result v0

    const/4 v1, 0x0

    if-eq v0, p1, :cond_31

    .line 737
    invoke-virtual {p2}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getFrameId()J

    move-result-wide v2

    const-wide/16 v4, -0x1

    cmp-long v0, v2, v4

    if-nez v0, :cond_1b

    goto :goto_31

    .line 739
    :cond_1b
    nop

    .line 740
    invoke-virtual {p2}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getFrameId()J

    move-result-wide v2

    long-to-int v0, v2

    .line 739
    const/4 v2, 0x3

    invoke-direct {p0, p2, p1, v0, v2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->updateRefreshInternal(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;III)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 741
    invoke-virtual {p2, p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setCurrentRefreshrate(I)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 742
    invoke-virtual {p2}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->increaseFlingRefreshRateChangeIndex()Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 743
    const/4 v0, 0x1

    return v0

    .line 745
    :cond_30
    return v1

    .line 737
    :cond_31
    :goto_31
    return v1
.end method

.method private blacklist updateRefreshRateWhenScroll(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;I)V
    .registers 5
    .param p1, "refreshRateScenario"    # Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .param p2, "refreshRate"    # I

    .line 833
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateRefreshRateWhenScroll oldRefreshRate = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 834
    invoke-virtual {p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getCurrentRefreshrate()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " New RefreshRate = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 833
    const-string v1, "M-ProMotion"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 836
    const/4 v0, 0x0

    const/4 v1, 0x3

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->updateRefreshInternal(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;III)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 838
    invoke-virtual {p1, p2}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setCurrentRefreshrate(I)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 840
    :cond_31
    return-void
.end method

.method private blacklist updateRefreshRateWhenTouchScroll(I)Z
    .registers 5
    .param p1, "refreshRate"    # I

    .line 844
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateRefreshRateWhenScroll refreshRate = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "M-ProMotion"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 846
    const/4 v0, 0x3

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {p0, v1, p1, v2, v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->updateRefreshInternal(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;III)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 848
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mActiveRefreshScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    if-eqz v0, :cond_2a

    .line 849
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mActiveRefreshScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    invoke-virtual {v0, p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setCurrentRefreshrate(I)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 851
    :cond_2a
    const/4 v0, 0x1

    return v0

    .line 853
    :cond_2c
    return v2
.end method

.method private blacklist updateScrollAction(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;I)V
    .registers 5
    .param p1, "refreshRateScenario"    # Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .param p2, "refreshRate"    # I

    .line 893
    const/4 v0, 0x0

    const/4 v1, 0x3

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->updateRefreshInternal(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;III)Z

    .line 895
    return-void
.end method

.method private blacklist updateVoiceDialogRefreshRate(I)V
    .registers 4
    .param p1, "scenarioAction"    # I

    .line 1010
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Voice Action="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "M-ProMotion"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBeginAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1012
    invoke-static {}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getInstance()Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1013
    .local v0, "activityContext":Landroid/content/Context;
    if-eqz v0, :cond_32

    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_32

    .line 1014
    move-object v1, v0

    check-cast v1, Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 1015
    .local v1, "window":Landroid/view/Window;
    if-eqz v1, :cond_32

    .line 1016
    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    .line 1022
    .end local v1    # "window":Landroid/view/Window;
    :cond_32
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 1023
    return-void
.end method


# virtual methods
.method public blacklist dispatchEvent(Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;)V
    .registers 5
    .param p1, "eventScenario"    # Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;

    .line 308
    invoke-virtual {p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;->getScenarioAction()I

    move-result v0

    .line 309
    .local v0, "action":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Dispatch View Event Action = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "M-ProMotion"

    invoke-static {v2, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBeginAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 311
    packed-switch v0, :pswitch_data_2c

    goto :goto_28

    .line 314
    :pswitch_20
    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->onViewEventUpdate(Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;)V

    .line 315
    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;->setVariableRefreshRateEnabled(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;

    .line 316
    nop

    .line 321
    :goto_28
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 322
    return-void

    :pswitch_data_2c
    .packed-switch 0x0
        :pswitch_20
        :pswitch_20
    .end packed-switch
.end method

.method public blacklist dispatchScenario(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;)V
    .registers 5
    .param p1, "refreshRateScenario"    # Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 275
    invoke-virtual {p1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getScenarioAction()I

    move-result v0

    .line 276
    .local v0, "action":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Dispatch Scenario Action ="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "M-ProMotion"

    invoke-static {v2, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBeginAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 278
    packed-switch v0, :pswitch_data_50

    goto :goto_4b

    .line 280
    :pswitch_20
    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->onListScrollerInit(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;)V

    .line 281
    goto :goto_4b

    .line 287
    :pswitch_24
    iget-boolean v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mIsDataInited:Z

    if-nez v1, :cond_29

    return-void

    .line 288
    :cond_29
    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->onListFlingFinished(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;)V

    .line 289
    goto :goto_4b

    .line 291
    :pswitch_2d
    iget-boolean v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mIsDataInited:Z

    if-nez v1, :cond_32

    return-void

    .line 292
    :cond_32
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRateInfo:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;

    invoke-virtual {v1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->getIsCustomerFlingPolicy()Z

    move-result v1

    if-eqz v1, :cond_3e

    .line 294
    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->onListFlingUpdateWithCustomerPolicy(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;)V

    goto :goto_4b

    .line 297
    :cond_3e
    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->onListFlingUpdate(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;)V

    .line 299
    goto :goto_4b

    .line 283
    :pswitch_42
    iget-boolean v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mIsDataInited:Z

    if-nez v1, :cond_47

    return-void

    .line 284
    :cond_47
    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->onListFlingStart(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;)V

    .line 285
    nop

    .line 304
    :goto_4b
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 305
    return-void

    nop

    :pswitch_data_50
    .packed-switch 0x0
        :pswitch_42
        :pswitch_2d
        :pswitch_24
        :pswitch_20
    .end packed-switch
.end method

.method public blacklist onFrameStateChange(J)V
    .registers 5
    .param p1, "frameId"    # J

    .line 1073
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mActiveRefreshScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mActiveRefreshScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 1074
    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->getCurrentFlingState()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_12

    .line 1075
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mActiveRefreshScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setFrameId(J)V

    .line 1077
    :cond_12
    return-void
.end method

.method public blacklist onIMEInit(Landroid/view/Window;)V
    .registers 4
    .param p1, "window"    # Landroid/view/Window;

    .line 1030
    if-nez p1, :cond_3

    return-void

    .line 1032
    :cond_3
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mImeWindow:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_c

    .line 1033
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mImeWindow:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    .line 1035
    :cond_c
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mImeWindow:Ljava/lang/ref/WeakReference;

    .line 1037
    const-string v0, "M-ProMotion"

    const-string v1, "IME init"

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1038
    return-void
.end method

.method public blacklist onIMEVisibilityChange(Z)V
    .registers 5
    .param p1, "isIMEShow"    # Z

    .line 1048
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->getIMEWindow()Landroid/view/Window;

    move-result-object v0

    .line 1049
    .local v0, "imeWindow":Landroid/view/Window;
    if-eqz v0, :cond_29

    .line 1050
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "IME show = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "M-ProMotion"

    invoke-static {v2, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogi(Ljava/lang/String;Ljava/lang/String;)V

    .line 1051
    if-eqz p1, :cond_25

    .line 1052
    const/4 v1, 0x1

    invoke-direct {p0, v1, v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->updateIMERefreshRate(ILandroid/view/Window;)V

    goto :goto_29

    .line 1054
    :cond_25
    const/4 v1, 0x2

    invoke-direct {p0, v1, v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->updateIMERefreshRate(ILandroid/view/Window;)V

    .line 1057
    :cond_29
    :goto_29
    return-void
.end method

.method public blacklist onScrollEvent()V
    .registers 5

    .line 950
    iget v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mCurrentTouchState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_7

    .line 951
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mIsRealTouchMove:Z

    .line 955
    :cond_7
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mIsTouchDownToBeHandled:Z

    if-eqz v0, :cond_18

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mIsRealTouchMove:Z

    if-eqz v0, :cond_18

    .line 956
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->dealWithDownEvent()V

    .line 957
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mIsTouchDownToBeHandled:Z

    .line 958
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mIsTouchUpToBeHandled:Z

    .line 959
    return-void

    .line 962
    :cond_18
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    const-string v2, "M-ProMotion"

    if-eqz v0, :cond_4e

    .line 963
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onScrollEvent  mCurrentTouchState ="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mCurrentTouchState:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " mTouchScrollSpeed = "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mTouchScrollSpeed:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " mIsRealTouchMove = "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v3, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mIsRealTouchMove:Z

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 969
    :cond_4e
    iget v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mCurrentTouchState:I

    if-ne v0, v1, :cond_a0

    iget v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mTouchScrollSpeed:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_a0

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRatePolicyExt:Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;

    if-eqz v0, :cond_a0

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRatePolicyExt:Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;

    .line 972
    invoke-interface {v0}, Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;->isRefreshRateMarkerSet()Z

    move-result v0

    if-eqz v0, :cond_a0

    .line 973
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingSupportedRefreshRate:Ljava/util/ArrayList;

    iget v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mTouchScrollSpeed:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 974
    .local v0, "refreshRate":I
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRateInfo:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;

    invoke-virtual {v1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->getSlowScrollRefreshRate()I

    move-result v1

    if-ge v0, v1, :cond_7f

    .line 975
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRateInfo:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;

    invoke-virtual {v1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->getSlowScrollRefreshRate()I

    move-result v0

    .line 977
    :cond_7f
    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->updateRefreshRateWhenTouchScroll(I)Z

    move-result v1

    if-eqz v1, :cond_a0

    .line 978
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRatePolicyExt:Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;

    invoke-interface {v1}, Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;->resetRefreshRateMarker()V

    .line 979
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onScrollEvent,Refresh rate change to "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 982
    .end local v0    # "refreshRate":I
    :cond_a0
    return-void
.end method

.method public blacklist onScrollStateChange(IF)V
    .registers 7
    .param p1, "scrollState"    # I
    .param p2, "velocity"    # F

    .line 857
    const/16 v0, 0x3e8

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_44

    goto :goto_43

    .line 870
    :pswitch_7
    goto :goto_43

    .line 873
    :pswitch_8
    iget-boolean v2, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mIsTouchUpToBeHandled:Z

    if-eqz v2, :cond_43

    .line 875
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mActiveRefreshScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    if-eqz v2, :cond_20

    .line 876
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v3, 0x42c80000    # 100.0f

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_23

    .line 877
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mActiveRefreshScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    invoke-direct {p0, v2, v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->updateScrollAction(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;I)V

    goto :goto_23

    .line 880
    :cond_20
    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->updateRefreshRateWhenTouchScroll(I)Z

    .line 882
    :cond_23
    :goto_23
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mIsTouchUpToBeHandled:Z

    goto :goto_43

    .line 859
    :pswitch_26
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mActiveRefreshScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    if-eqz v2, :cond_39

    .line 860
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mActiveRefreshScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    invoke-virtual {v2, v1}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setRefreshRateChangeEnabledWhenFling(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 861
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$WorkerHandler;

    invoke-virtual {v2, v1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$WorkerHandler;->removeMessages(I)V

    .line 862
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mActiveRefreshScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    invoke-direct {p0, v2, v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->updateScrollAction(Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;I)V

    .line 865
    :cond_39
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mLastRefreshChangeTime:J

    .line 866
    iput v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mTouchScrollSpeed:I

    .line 867
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mIsTouchDownToBeHandled:Z

    .line 868
    nop

    .line 889
    :cond_43
    :goto_43
    return-void

    :pswitch_data_44
    .packed-switch 0x0
        :pswitch_26
        :pswitch_8
        :pswitch_7
        :pswitch_8
    .end packed-switch
.end method

.method public blacklist onTouchEvent(Landroid/view/MotionEvent;)V
    .registers 8
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 758
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-nez v0, :cond_a

    .line 760
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 763
    :cond_a
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    const/16 v2, 0x64

    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_96

    goto/16 :goto_95

    .line 781
    :pswitch_17
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 782
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, v2}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 783
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mTouchDownTime:J

    sub-long/2addr v2, v4

    iput-wide v2, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mTouchDuration:J

    .line 784
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v0

    iget-wide v2, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mTouchDuration:J

    invoke-virtual {p0, v0, v2, v3}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->onVelocityChange(FJ)V

    .line 785
    iput v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mCurrentTouchState:I

    .line 786
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mLastTouchMovePointerY:F

    .line 787
    goto :goto_95

    .line 790
    :pswitch_3e
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 791
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, v2}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 792
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v0

    invoke-virtual {p0, v1, v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->onScrollStateChange(IF)V

    .line 793
    const/4 v0, 0x2

    iput v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mCurrentTouchState:I

    .line 794
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mTouchScrollSpeed:I

    .line 795
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mLastTouchMovePointerY:F

    .line 796
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRatePolicyExt:Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;

    if-eqz v0, :cond_66

    .line 797
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRatePolicyExt:Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;

    invoke-interface {v0}, Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;->resetRefreshRateMarker()V

    .line 799
    :cond_66
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mIsRealTouchMove:Z

    .line 800
    goto :goto_95

    .line 766
    :pswitch_69
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->clear()V

    .line 768
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 769
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mTouchDownTime:J

    .line 770
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mTouchDownPointerY:F

    .line 771
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mLastTouchMovePointerY:F

    .line 772
    invoke-virtual {p0, v3, v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->onScrollStateChange(IF)V

    .line 773
    iput v3, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mCurrentTouchState:I

    .line 774
    iput v3, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mTouchScrollSpeed:I

    .line 775
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRatePolicyExt:Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;

    if-eqz v0, :cond_92

    .line 776
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRatePolicyExt:Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;

    invoke-interface {v0}, Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;->resetRefreshRateMarker()V

    .line 778
    :cond_92
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mIsRealTouchMove:Z

    .line 779
    nop

    .line 804
    :goto_95
    return-void

    :pswitch_data_96
    .packed-switch 0x0
        :pswitch_69
        :pswitch_3e
        :pswitch_17
        :pswitch_3e
    .end packed-switch
.end method

.method public blacklist onVelocityChange(FJ)V
    .registers 14
    .param p1, "velocity"    # F
    .param p2, "duration"    # J

    .line 807
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mIsRealTouchMove:Z

    const-string v1, "M-ProMotion"

    if-eqz v0, :cond_72

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v2

    if-ltz v0, :cond_72

    invoke-static {}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getInstance()Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_72

    .line 808
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isMSync3TouchScrollEnabled()Z

    move-result v0

    if-nez v0, :cond_21

    goto :goto_72

    .line 813
    :cond_21
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_45

    .line 814
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onVelocityChange velocity = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " duration = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 817
    :cond_45
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mRefreshRatePolicyExt:Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;

    iget-wide v6, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mLastRefreshChangeTime:J

    iget v8, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mLowSpeedRefreshRateIndex:I

    iget v9, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mTouchScrollSpeed:I

    move v3, p1

    move-wide v4, p2

    invoke-interface/range {v2 .. v9}, Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;->getRefreshRateIndex(FJJII)I

    move-result v0

    .line 820
    .local v0, "tempTouchScrollSpeed":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_71

    .line 821
    iput-wide p2, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mLastRefreshChangeTime:J

    .line 822
    iput v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mTouchScrollSpeed:I

    .line 823
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mActiveRefreshScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    if-eqz v1, :cond_71

    .line 824
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mActiveRefreshScenario:Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mFlingSupportedRefreshRate:Ljava/util/ArrayList;

    iget v3, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mTouchScrollSpeed:I

    .line 825
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 824
    invoke-virtual {v1, v2}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setCurrentRefreshrate(I)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 828
    :cond_71
    return-void

    .line 809
    .end local v0    # "tempTouchScrollSpeed":I
    :cond_72
    :goto_72
    const-string v0, "Activity is null or touch scroll is disabled"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 810
    return-void
.end method

.method public blacklist onVoiceDialogEvent(Z)V
    .registers 4
    .param p1, "isVoiceShow"    # Z

    .line 1000
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Voice Dialog Show = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "M-ProMotion"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogi(Ljava/lang/String;Ljava/lang/String;)V

    .line 1002
    if-eqz p1, :cond_1f

    .line 1003
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->updateVoiceDialogRefreshRate(I)V

    goto :goto_23

    .line 1005
    :cond_1f
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->updateVoiceDialogRefreshRate(I)V

    .line 1007
    :goto_23
    return-void
.end method

.method public blacklist registerActivityListener()V
    .registers 3

    .line 183
    invoke-static {}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getInstance()Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v0

    new-instance v1, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;

    invoke-direct {v1, p0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;-><init>(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)V

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/info/ActivityInfo;->registerActivityListener(Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;)V

    .line 244
    return-void
.end method

.method public blacklist setVeriableRefreshRateSupported(Z)V
    .registers 2
    .param p1, "isSupport"    # Z

    .line 247
    iput-boolean p1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->mMSyncSupportedByProcess:Z

    .line 248
    return-void
.end method
