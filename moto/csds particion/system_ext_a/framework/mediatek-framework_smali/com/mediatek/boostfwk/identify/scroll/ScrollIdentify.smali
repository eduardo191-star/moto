.class public Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;
.super Lcom/mediatek/boostfwk/identify/BaseIdentify;
.source "ScrollIdentify.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollGestureListener;,
        Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ActivityListener;,
        Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;,
        Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollEventListener;
    }
.end annotation


# static fields
.field private static final blacklist DISPLAY_RATE_60:F = 60.0f

.field public static final blacklist NO_CHECKED_STATUS:I = -0x1

.field private static final blacklist SCROLL_LOCK:Ljava/lang/Object;

.field private static final blacklist SCROLL_TYPE_SCROLLER:I = -0x2

.field private static final blacklist TAG:Ljava/lang/String; = "ScrollIdentify"

.field private static blacklist lock:Ljava/lang/Object; = null

.field private static blacklist mIsSpecialPageDesign:I = 0x0

.field private static final blacklist sAUTO_SWITCH_FPSGO:Z = true

.field private static blacklist sInstance:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;


# instance fields
.field private final blacklist APP_TYPE_GAME:I

.field private final blacklist APP_TYPE_MAP:I

.field private final blacklist APP_TYPE_NORMAL:I

.field private final blacklist APP_TYPE_READER:I

.field private final blacklist APP_TYPE_STRICT_MODE:I

.field private final blacklist APP_TYPE_SYSTEM:I

.field protected final blacklist FLING_DISTANCE_HORIZONTAL_DP:I

.field protected final blacklist FLING_DISTANCE_VERTICAL_DP:F

.field protected final blacklist FLING_SPEED_HORIZONTAL_DP:I

.field protected final blacklist FLING_SPEED_VERTICAL_DP:I

.field private blacklist activityChangeListener:Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;

.field private blacklist mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

.field private blacklist mApplicationType:I

.field private blacklist mCurrentMotionEvent:Landroid/view/MotionEvent;

.field private blacklist mDispatcherPkgName:Ljava/lang/String;

.field private blacklist mFrameIntervalMs:J

.field private blacklist mGestureDetector:Landroid/view/GestureDetector;

.field private blacklist mHaveMoveEvent:Z

.field private blacklist mInputPkgName:Ljava/lang/String;

.field private blacklist mIsInput:Z

.field private blacklist mIsInputLockAcquired:Z

.field private blacklist mIsScrollLockAcquired:Z

.field private blacklist mIsScrolling:Z

.field private blacklist mIsSystemApp:Z

.field private blacklist mIsUserTouched:Z

.field private blacklist mLastScrollerEnd:Z

.field private blacklist mLimitVsyncTime:J

.field protected blacklist mMoveDistanceThreshold:F

.field private blacklist mRefreshRate:F

.field private blacklist mScrollEventListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollEventListener;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mTouchEventListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mTouchPolicy:Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;

.field private blacklist minTouchDistanceHorizontal:F

.field private blacklist minTouchDistanceVertical:F

.field private blacklist minVelocityHorizontal:F

.field private blacklist minVelocityVertical:F

.field private blacklist scrollerLock:Ljava/lang/Object;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmActivityInfo(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;)Lcom/mediatek/boostfwk/info/ActivityInfo;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmActivityInfo(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;Lcom/mediatek/boostfwk/info/ActivityInfo;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmHaveMoveEvent(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mHaveMoveEvent:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputscrollerLock(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;Ljava/lang/Object;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->scrollerLock:Ljava/lang/Object;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mcheckSpecialPageType(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->checkSpecialPageType()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$minitMinValuesIfNeeded(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->initMinValuesIfNeeded()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msbeHint(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;IFLjava/lang/String;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->sbeHint(IFLjava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msbeHint(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;ILjava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->sbeHint(ILjava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetmIsSpecialPageDesign()I
    .registers 1

    sget v0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsSpecialPageDesign:I

    return v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetsInstance()Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;
    .registers 1

    sget-object v0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->sInstance:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 69
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->sInstance:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    .line 70
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->lock:Ljava/lang/Object;

    .line 71
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->SCROLL_LOCK:Ljava/lang/Object;

    .line 108
    const/4 v0, -0x1

    sput v0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsSpecialPageDesign:I

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 5

    .line 157
    invoke-direct {p0}, Lcom/mediatek/boostfwk/identify/BaseIdentify;-><init>()V

    .line 72
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->scrollerLock:Ljava/lang/Object;

    .line 74
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsInput:Z

    .line 75
    iput-object v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mDispatcherPkgName:Ljava/lang/String;

    .line 76
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsSystemApp:Z

    .line 77
    const-string v2, ""

    iput-object v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mInputPkgName:Ljava/lang/String;

    .line 78
    const/4 v2, 0x0

    iput v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mRefreshRate:F

    .line 79
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mFrameIntervalMs:J

    .line 80
    iput-wide v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mLimitVsyncTime:J

    .line 82
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getMoveThreshold()I

    move-result v2

    int-to-float v2, v2

    iput v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mMoveDistanceThreshold:F

    .line 83
    const/high16 v2, 0x428c0000    # 70.0f

    iput v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->FLING_DISTANCE_VERTICAL_DP:F

    .line 85
    const/16 v2, 0x30

    iput v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->FLING_DISTANCE_HORIZONTAL_DP:I

    .line 86
    const/16 v2, 0x15e

    iput v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->FLING_SPEED_VERTICAL_DP:I

    .line 88
    const/16 v2, 0x190

    iput v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->FLING_SPEED_HORIZONTAL_DP:I

    .line 90
    const/high16 v2, -0x40800000    # -1.0f

    iput v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->minVelocityHorizontal:F

    .line 91
    iput v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->minVelocityVertical:F

    .line 92
    iput v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->minTouchDistanceHorizontal:F

    .line 93
    iput v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->minTouchDistanceVertical:F

    .line 96
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mHaveMoveEvent:Z

    .line 98
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsInputLockAcquired:Z

    .line 100
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsScrollLockAcquired:Z

    .line 101
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsScrolling:Z

    .line 102
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsUserTouched:Z

    .line 103
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mLastScrollerEnd:Z

    .line 111
    const/4 v1, -0x1

    iput v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mApplicationType:I

    .line 112
    const/4 v1, 0x1

    iput v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->APP_TYPE_GAME:I

    .line 113
    const/4 v1, 0x2

    iput v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->APP_TYPE_READER:I

    .line 114
    const/4 v1, 0x3

    iput v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->APP_TYPE_MAP:I

    .line 115
    const/4 v1, 0x4

    iput v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->APP_TYPE_SYSTEM:I

    .line 116
    const/4 v1, 0x5

    iput v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->APP_TYPE_STRICT_MODE:I

    .line 117
    const/4 v1, 0x6

    iput v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->APP_TYPE_NORMAL:I

    .line 119
    iput-object v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 120
    iput-object v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mTouchPolicy:Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;

    .line 122
    iput-object v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mCurrentMotionEvent:Landroid/view/MotionEvent;

    .line 129
    iput-object v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->activityChangeListener:Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;

    .line 130
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mTouchEventListeners:Ljava/util/List;

    .line 131
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mScrollEventListeners:Ljava/util/List;

    .line 159
    return-void
.end method

.method private blacklist boostBeginEndCheck(I)Z
    .registers 5
    .param p1, "action"    # I

    .line 602
    const/4 v0, 0x0

    .line 603
    .local v0, "isBegin":Z
    packed-switch p1, :pswitch_data_12

    .line 611
    const-string v1, "ScrollIdentify"

    const-string v2, "Unknown define action inputed, exit now."

    invoke-static {v1, v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLoge(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_10

    .line 608
    :pswitch_c
    const/4 v0, 0x0

    .line 609
    goto :goto_10

    .line 605
    :pswitch_e
    const/4 v0, 0x1

    .line 606
    nop

    .line 614
    :goto_10
    return v0

    nop

    :pswitch_data_12
    .packed-switch 0x0
        :pswitch_e
        :pswitch_c
    .end packed-switch
.end method

.method private blacklist checkAppType(Ljava/lang/String;)V
    .registers 5
    .param p1, "packageName"    # Ljava/lang/String;

    .line 636
    const-string v0, "APP_TYPE_NORMAL"

    .line 637
    .local v0, "log":Ljava/lang/String;
    invoke-static {p1}, Lcom/mediatek/boostfwk/utils/TasksUtil;->isAPPInStrictMode(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 638
    const/4 v1, 0x5

    iput v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mApplicationType:I

    .line 639
    const-string v0, "APP_TYPE_STRICT_MODE"

    goto :goto_31

    .line 640
    :cond_e
    invoke-static {p1}, Lcom/mediatek/boostfwk/utils/TasksUtil;->isGameAPP(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_22

    sget-object v1, Lcom/mediatek/boostfwk/utils/Config;->GAME_FILTER_LIST:Ljava/util/ArrayList;

    .line 641
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    .line 642
    const/4 v1, 0x1

    iput v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mApplicationType:I

    .line 643
    const-string v0, "APP_TYPE_GAME"

    goto :goto_31

    .line 644
    :cond_22
    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->isSystemApp(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2e

    .line 645
    const/4 v1, 0x4

    iput v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mApplicationType:I

    .line 646
    const-string v0, "APP_TYPE_SYSTEM"

    goto :goto_31

    .line 653
    :cond_2e
    const/4 v1, 0x6

    iput v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mApplicationType:I

    .line 655
    :goto_31
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v1

    if-eqz v1, :cond_4f

    .line 656
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onScroll -- "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ScrollIdentify"

    invoke-static {v2, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 658
    :cond_4f
    return-void
.end method

.method private blacklist checkScroller(ZLjava/lang/Object;)Z
    .registers 6
    .param p1, "shouldBoost"    # Z
    .param p2, "obj"    # Ljava/lang/Object;

    .line 672
    const/4 v0, 0x0

    if-nez p2, :cond_4

    .line 673
    return v0

    .line 675
    :cond_4
    const/4 v1, 0x1

    if-eqz p1, :cond_e

    .line 676
    iget-object v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->scrollerLock:Ljava/lang/Object;

    if-nez v2, :cond_1a

    .line 677
    iput-object p2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->scrollerLock:Ljava/lang/Object;

    .line 678
    return v1

    .line 681
    :cond_e
    iget-object v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->scrollerLock:Ljava/lang/Object;

    if-eqz v2, :cond_1a

    iget-object v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->scrollerLock:Ljava/lang/Object;

    if-ne v2, p2, :cond_1a

    .line 682
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->scrollerLock:Ljava/lang/Object;

    .line 683
    return v1

    .line 686
    :cond_1a
    return v0
.end method

.method private blacklist checkSpecialPageType()V
    .registers 3

    .line 622
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getPageType()I

    move-result v0

    sput v0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsSpecialPageDesign:I

    .line 623
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isAOSPPageDesign()Z

    move-result v0

    if-nez v0, :cond_1a

    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 624
    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 625
    :cond_1a
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    const/4 v1, 0x3

    if-gt v0, v1, :cond_48

    :cond_21
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 626
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v0

    if-nez v0, :cond_48

    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 627
    const/16 v1, 0x400

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v0

    if-nez v0, :cond_48

    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 628
    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v0

    if-nez v0, :cond_48

    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 629
    const/16 v1, 0x40

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 631
    :cond_48
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsInputLockAcquired:Z

    .line 633
    :cond_4b
    return-void
.end method

.method private blacklist checkSystemAPP(Ljava/lang/String;)Z
    .registers 4
    .param p1, "pkgName"    # Ljava/lang/String;

    .line 690
    const/4 v0, 0x0

    .line 691
    .local v0, "isSystemApp":Z
    iget-object v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mDispatcherPkgName:Ljava/lang/String;

    if-nez v1, :cond_f

    iget-object v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mDispatcherPkgName:Ljava/lang/String;

    if-eq v1, p1, :cond_f

    .line 692
    invoke-static {p1}, Lcom/mediatek/boostfwk/utils/Util;->isSystemApp(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsSystemApp:Z

    .line 695
    :cond_f
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsSystemApp:Z

    .line 696
    return v0
.end method

.method public static blacklist getInstance()Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;
    .registers 2

    .line 147
    sget-object v0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->sInstance:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    if-nez v0, :cond_17

    .line 148
    sget-object v0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 149
    :try_start_7
    sget-object v1, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->sInstance:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    if-nez v1, :cond_12

    .line 150
    new-instance v1, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    invoke-direct {v1}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;-><init>()V

    sput-object v1, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->sInstance:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    .line 152
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 154
    :cond_17
    :goto_17
    sget-object v0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->sInstance:Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    return-object v0
.end method

.method private blacklist inertialScrollHint(ZLjava/lang/String;)V
    .registers 5
    .param p1, "enable"    # Z
    .param p2, "pkgName"    # Ljava/lang/String;

    .line 571
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    const/4 v1, 0x3

    if-gt v0, v1, :cond_2a

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsInput:Z

    if-nez v0, :cond_2a

    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mInputPkgName:Ljava/lang/String;

    .line 572
    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mInputPkgName:Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2a

    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 573
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 574
    invoke-direct {p0, v1}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->resetInputFlag(Z)V

    .line 575
    return-void

    .line 579
    :cond_2a
    invoke-static {}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->getInstance()Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->switchToFPSGo(Z)V

    .line 581
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_54

    .line 582
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "update state to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz p1, :cond_45

    const-string v1, "fling"

    goto :goto_47

    :cond_45
    const-string v1, "finish"

    :goto_47
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ScrollIdentify"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 584
    :cond_54
    invoke-static {p1}, Lcom/mediatek/boostfwk/info/ScrollState;->setFling(Z)V

    .line 585
    invoke-static {}, Lcom/mediatek/boostfwk/info/ScrollState;->setVertical()V

    .line 586
    invoke-static {}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->getInstance()Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->setFling(Z)V

    .line 587
    invoke-static {}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->getInstance()Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->releaseTargetFPS(Z)V

    .line 588
    xor-int/lit8 v0, p1, 0x1

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->resetInputFlag(Z)V

    .line 589
    return-void
.end method

.method private blacklist initMinValuesIfNeeded()V
    .registers 4

    .line 387
    iget v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->minVelocityHorizontal:F

    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_1a

    iget v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->minTouchDistanceHorizontal:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_1a

    iget v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->minTouchDistanceVertical:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_1a

    iget v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->minVelocityVertical:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_a0

    .line 389
    :cond_1a
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getDensity()F

    move-result v0

    .line 390
    .local v0, "density":F
    const/4 v1, 0x0

    cmpl-float v2, v0, v1

    if-lez v2, :cond_29

    const/high16 v2, 0x43c80000    # 400.0f

    mul-float/2addr v2, v0

    goto :goto_2b

    :cond_29
    const/high16 v2, 0x44960000    # 1200.0f

    :goto_2b
    iput v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->minVelocityHorizontal:F

    .line 391
    nop

    .line 392
    cmpl-float v2, v0, v1

    if-lez v2, :cond_36

    const/high16 v2, 0x42400000    # 48.0f

    mul-float/2addr v2, v0

    goto :goto_38

    :cond_36
    const/high16 v2, 0x43160000    # 150.0f

    :goto_38
    iput v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->minTouchDistanceHorizontal:F

    .line 393
    cmpl-float v2, v0, v1

    if-lez v2, :cond_42

    const/high16 v2, 0x43af0000    # 350.0f

    mul-float/2addr v2, v0

    goto :goto_44

    :cond_42
    const/high16 v2, 0x447a0000    # 1000.0f

    :goto_44
    iput v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->minVelocityVertical:F

    .line 394
    cmpl-float v1, v0, v1

    if-lez v1, :cond_4e

    const/high16 v1, 0x428c0000    # 70.0f

    mul-float/2addr v1, v0

    goto :goto_50

    :cond_4e
    const/high16 v1, 0x43480000    # 200.0f

    :goto_50
    iput v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->minTouchDistanceVertical:F

    .line 395
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v1

    if-eqz v1, :cond_a0

    .line 396
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onFling density="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " minTouchDistanceVertical="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->minTouchDistanceVertical:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " minVelocityVertical="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->minVelocityVertical:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " minVelocityHorizontal="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->minVelocityHorizontal:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "minTouchDistanceHorizontal="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->minTouchDistanceHorizontal:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ScrollIdentify"

    invoke-static {v2, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 402
    .end local v0    # "density":F
    :cond_a0
    return-void
.end method

.method private blacklist inputDrawCheck(ILjava/lang/String;)V
    .registers 8
    .param p1, "action"    # I
    .param p2, "pkgName"    # Ljava/lang/String;

    .line 504
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mLastScrollerEnd:Z

    if-nez v0, :cond_c

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mHaveMoveEvent:Z

    if-eqz v0, :cond_54

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsInputLockAcquired:Z

    if-nez v0, :cond_54

    .line 505
    :cond_c
    iget-wide v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mFrameIntervalMs:J

    const/4 v2, 0x1

    shr-long/2addr v0, v2

    iput-wide v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mLimitVsyncTime:J

    .line 506
    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->boostBeginEndCheck(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsInput:Z

    .line 507
    iput-object p2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mInputPkgName:Ljava/lang/String;

    .line 508
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v0

    if-eqz v0, :cond_50

    .line 509
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Vendor::inputDrawCheck begin, pkgName = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", refresh rate = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mRefreshRate:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mFrameIntervalMs = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v3, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mFrameIntervalMs:J

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ScrollIdentify"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 513
    :cond_50
    iput-boolean v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsInputLockAcquired:Z

    .line 514
    iput-boolean v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsUserTouched:Z

    .line 516
    :cond_54
    return-void
.end method

.method private blacklist inputEventCheck(ILandroid/view/MotionEvent;)V
    .registers 13
    .param p1, "status"    # I
    .param p2, "motionEvent"    # Landroid/view/MotionEvent;

    .line 412
    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->boostBeginEndCheck(I)Z

    move-result v0

    .line 413
    .local v0, "begin":Z
    const/4 v1, 0x1

    if-eqz v0, :cond_2f

    .line 416
    invoke-virtual {p2}, Landroid/view/MotionEvent;->copy()Landroid/view/MotionEvent;

    move-result-object v2

    iput-object v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mCurrentMotionEvent:Landroid/view/MotionEvent;

    .line 417
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    if-nez v2, :cond_db

    .line 418
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsUserTouched:Z

    .line 420
    iget-object v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mTouchEventListeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;

    .line 421
    .local v2, "touchEventListener":Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;
    iget-object v3, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mCurrentMotionEvent:Landroid/view/MotionEvent;

    invoke-interface {v2, v3}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;->preTouchEvent(Landroid/view/MotionEvent;)V

    .line 422
    .end local v2    # "touchEventListener":Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;
    goto :goto_1b

    :cond_2d
    goto/16 :goto_db

    .line 427
    :cond_2f
    move-object v2, p2

    .line 428
    .local v2, "event":Landroid/view/MotionEvent;
    invoke-virtual {v2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v3

    .line 429
    .local v3, "action":I
    iget-object v4, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mCurrentMotionEvent:Landroid/view/MotionEvent;

    const/4 v5, 0x3

    if-eqz v4, :cond_46

    .line 430
    iget-object v4, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mCurrentMotionEvent:Landroid/view/MotionEvent;

    invoke-virtual {v4}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v4

    .line 431
    .local v4, "actionCur":I
    if-eq v3, v4, :cond_46

    if-ne v3, v5, :cond_46

    .line 432
    iget-object v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mCurrentMotionEvent:Landroid/view/MotionEvent;

    .line 433
    move v3, v4

    .line 436
    .end local v4    # "actionCur":I
    :cond_46
    const/4 v4, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x0

    packed-switch v3, :pswitch_data_dc

    :pswitch_4c
    goto :goto_ac

    .line 453
    :pswitch_4d
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v8

    if-eqz v8, :cond_5a

    .line 454
    const-string v8, "ScrollIdentify"

    const-string v9, "touch up/cancel "

    invoke-static {v8, v9}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 456
    :cond_5a
    iget-boolean v8, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mHaveMoveEvent:Z

    if-eqz v8, :cond_76

    .line 457
    iput-boolean v7, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mHaveMoveEvent:Z

    .line 458
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Boost when up/cancel "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {p0, v1, v8}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->sbeHint(ILjava/lang/String;)V

    .line 460
    :cond_76
    iput-boolean v7, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsInputLockAcquired:Z

    .line 461
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v8

    if-le v8, v6, :cond_85

    .line 464
    invoke-static {}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->getInstance()Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    move-result-object v6

    .line 465
    invoke-virtual {v6, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->disableMTKScrollingFlingPolicyIfNeeded(Z)V

    .line 467
    :cond_85
    invoke-static {}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->getInstance()Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    move-result-object v6

    invoke-virtual {v6, v7}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->disableAndLockSFP(Z)V

    .line 468
    goto :goto_ac

    .line 438
    :pswitch_8d
    iput-boolean v7, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mLastScrollerEnd:Z

    .line 439
    iget-boolean v8, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsScrollLockAcquired:Z

    if-eqz v8, :cond_9b

    iget-object v8, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->scrollerLock:Ljava/lang/Object;

    if-eqz v8, :cond_9b

    .line 442
    iput-object v4, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->scrollerLock:Ljava/lang/Object;

    .line 443
    iput-boolean v7, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsScrollLockAcquired:Z

    .line 445
    :cond_9b
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsUserTouched:Z

    .line 446
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v7

    if-le v7, v6, :cond_ac

    .line 448
    invoke-static {}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->getInstance()Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    move-result-object v6

    const/4 v7, 0x4

    const/4 v8, -0x1

    invoke-virtual {v6, v7, v8}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->scrollHint(II)V

    .line 473
    :cond_ac
    :goto_ac
    iget-object v6, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mGestureDetector:Landroid/view/GestureDetector;

    if-eqz v6, :cond_b5

    .line 474
    iget-object v6, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mGestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v6, v2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 477
    :cond_b5
    iget-object v6, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mTouchPolicy:Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;

    if-nez v6, :cond_bf

    .line 478
    invoke-static {}, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->getInstance()Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;

    move-result-object v6

    iput-object v6, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mTouchPolicy:Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;

    .line 482
    :cond_bf
    iget-object v6, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mTouchEventListeners:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_c5
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_d5

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;

    .line 483
    .local v7, "touchEventListener":Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;
    invoke-interface {v7, v2}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;->onTouchEvent(Landroid/view/MotionEvent;)V

    .line 484
    .end local v7    # "touchEventListener":Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;
    goto :goto_c5

    .line 486
    :cond_d5
    if-eq v3, v1, :cond_d9

    if-ne v3, v5, :cond_db

    .line 489
    :cond_d9
    iput-object v4, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mCurrentMotionEvent:Landroid/view/MotionEvent;

    .line 492
    .end local v2    # "event":Landroid/view/MotionEvent;
    .end local v3    # "action":I
    :cond_db
    :goto_db
    return-void

    :pswitch_data_dc
    .packed-switch 0x0
        :pswitch_8d
        :pswitch_4d
        :pswitch_4c
        :pswitch_4d
    .end packed-switch
.end method

.method private blacklist isSystemApp(Ljava/lang/String;)Z
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;

    .line 661
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-le v0, v1, :cond_22

    .line 663
    sget-object v0, Lcom/mediatek/boostfwk/utils/Config;->SYSTEM_PACKAGE_ARRAY:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_20

    .line 664
    invoke-static {}, Landroid/os/Process;->myProcessName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "system_server"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    goto :goto_20

    :cond_1e
    move v2, v3

    goto :goto_21

    :cond_20
    :goto_20
    nop

    .line 663
    :goto_21
    return v2

    .line 666
    :cond_22
    const-string v0, "android"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 667
    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->checkSystemAPP(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_31

    goto :goto_32

    :cond_31
    move v2, v3

    .line 666
    :goto_32
    return v2
.end method

.method private blacklist resetInputFlag(Z)V
    .registers 4
    .param p1, "reset"    # Z

    .line 593
    if-eqz p1, :cond_b

    .line 594
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsInput:Z

    .line 595
    const-string v1, ""

    iput-object v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mInputPkgName:Ljava/lang/String;

    .line 596
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsUserTouched:Z

    .line 598
    :cond_b
    iput-boolean p1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mLastScrollerEnd:Z

    .line 599
    return-void
.end method

.method private blacklist sbeHint(IFLjava/lang/String;)V
    .registers 7
    .param p1, "whichStep"    # I
    .param p2, "velocity"    # F
    .param p3, "logStr"    # Ljava/lang/String;

    .line 704
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v0

    if-eqz v0, :cond_36

    if-eqz p3, :cond_36

    .line 705
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "step="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mIsInputLockAcquired = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsInputLockAcquired:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ScrollIdentify"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 708
    :cond_36
    const/4 v0, 0x2

    if-eq p1, v0, :cond_3c

    const/4 v0, 0x3

    if-ne p1, v0, :cond_5a

    :cond_3c
    sget v0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsSpecialPageDesign:I

    if-eqz v0, :cond_5a

    .line 711
    const/4 v0, 0x0

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_50

    .line 712
    invoke-static {}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->getInstance()Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    move-result-object v0

    sget v1, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsSpecialPageDesign:I

    float-to-int v2, p2

    invoke-virtual {v0, p1, v1, v2}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->scrollHint(III)V

    goto :goto_59

    .line 715
    :cond_50
    invoke-static {}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->getInstance()Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    move-result-object v0

    sget v1, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsSpecialPageDesign:I

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->scrollHint(II)V

    .line 717
    :goto_59
    return-void

    .line 720
    :cond_5a
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsInputLockAcquired:Z

    if-eqz v0, :cond_67

    .line 721
    invoke-static {}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->getInstance()Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    move-result-object v0

    sget v1, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsSpecialPageDesign:I

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->scrollHint(II)V

    .line 724
    :cond_67
    return-void
.end method

.method private blacklist sbeHint(ILjava/lang/String;)V
    .registers 4
    .param p1, "whichStep"    # I
    .param p2, "logStr"    # Ljava/lang/String;

    .line 700
    const/high16 v0, -0x40800000    # -1.0f

    invoke-direct {p0, p1, v0, p2}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->sbeHint(IFLjava/lang/String;)V

    .line 701
    return-void
.end method

.method private blacklist updateRefreshRate()V
    .registers 4

    .line 282
    invoke-static {}, Lcom/mediatek/boostfwk/info/ScrollState;->getRefreshRate()F

    move-result v0

    .line 283
    .local v0, "refreshRate":F
    iget v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mRefreshRate:F

    cmpl-float v1, v0, v1

    if-nez v1, :cond_b

    .line 284
    return-void

    .line 286
    :cond_b
    iput v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mRefreshRate:F

    .line 287
    const/high16 v1, 0x447a0000    # 1000.0f

    iget v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mRefreshRate:F

    div-float/2addr v1, v2

    float-to-long v1, v1

    iput-wide v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mFrameIntervalMs:J

    .line 288
    return-void
.end method


# virtual methods
.method public blacklist disableForSpecialRate()Z
    .registers 4

    .line 294
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkScrollIdentifyOn60hz()Z

    move-result v0

    if-eqz v0, :cond_10

    iget v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mRefreshRate:F

    const/high16 v1, 0x42700000    # 60.0f

    cmpl-float v0, v0, v1

    if-nez v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    .line 296
    .local v0, "result":Z
    :goto_11
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v1

    if-eqz v1, :cond_33

    if-eqz v0, :cond_33

    .line 297
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "filter specila rate when scrolling: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mRefreshRate:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ScrollIdentify"

    invoke-static {v2, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 299
    :cond_33
    return v0
.end method

.method public blacklist dispatchScenario(Lcom/mediatek/boostfwk/scenario/BasicScenario;)Z
    .registers 16
    .param p1, "basicScenario"    # Lcom/mediatek/boostfwk/scenario/BasicScenario;

    .line 168
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkScrollIdentify()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_135

    if-eqz p1, :cond_135

    .line 169
    move-object v0, p1

    check-cast v0, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;

    .line 170
    .local v0, "scenario":Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;
    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->getScenarioAction()I

    move-result v2

    .line 171
    .local v2, "action":I
    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->getBoostStatus()I

    move-result v3

    .line 172
    .local v3, "status":I
    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->getScenarioInputEvent()Landroid/view/MotionEvent;

    move-result-object v4

    .line 173
    .local v4, "event":Landroid/view/MotionEvent;
    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->getScenarioObj()Ljava/lang/Object;

    move-result-object v5

    .line 174
    .local v5, "object":Ljava/lang/Object;
    const/4 v6, 0x0

    .line 175
    .local v6, "packageName":Ljava/lang/String;
    const/4 v7, 0x0

    .line 177
    .local v7, "viewContext":Landroid/content/Context;
    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->getScenarioContext()Landroid/content/Context;

    move-result-object v8

    if-eqz v8, :cond_28

    .line 178
    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->getScenarioContext()Landroid/content/Context;

    move-result-object v7

    .line 180
    :cond_28
    if-nez v7, :cond_2b

    .line 181
    return v1

    .line 184
    :cond_2b
    iget-object v8, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    if-nez v8, :cond_35

    .line 185
    invoke-static {}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getInstance()Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v8

    iput-object v8, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 188
    :cond_35
    iget-object v8, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v8}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getPackageName()Ljava/lang/String;

    move-result-object v6

    .line 189
    if-nez v6, :cond_41

    .line 190
    invoke-virtual {v7}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    .line 193
    :cond_41
    if-nez v6, :cond_44

    .line 194
    return v1

    .line 198
    :cond_44
    iget-object v8, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mDispatcherPkgName:Ljava/lang/String;

    const/4 v9, -0x1

    if-eqz v8, :cond_51

    iget-object v8, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mDispatcherPkgName:Ljava/lang/String;

    invoke-virtual {v8, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_53

    .line 199
    :cond_51
    iput v9, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mApplicationType:I

    .line 202
    :cond_53
    iget v8, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mApplicationType:I

    if-ne v8, v9, :cond_5a

    .line 203
    invoke-direct {p0, v6}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->checkAppType(Ljava/lang/String;)V

    .line 206
    :cond_5a
    iget v8, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mApplicationType:I

    const/4 v9, 0x1

    if-eq v8, v9, :cond_132

    iget v8, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mApplicationType:I

    const/4 v10, 0x4

    if-eq v8, v10, :cond_132

    iget v8, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mApplicationType:I

    const/4 v11, 0x5

    if-ne v8, v11, :cond_6b

    goto/16 :goto_132

    .line 214
    :cond_6b
    iget-object v8, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mGestureDetector:Landroid/view/GestureDetector;

    const/4 v11, 0x0

    const-string v12, "ScrollIdentify"

    if-nez v8, :cond_8e

    .line 216
    :try_start_72
    new-instance v8, Landroid/view/GestureDetector;

    new-instance v13, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollGestureListener;

    invoke-direct {v13, p0}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollGestureListener;-><init>(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;)V

    invoke-direct {v8, v7, v13}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v8, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mGestureDetector:Landroid/view/GestureDetector;
    :try_end_7e
    .catch Ljava/lang/Exception; {:try_start_72 .. :try_end_7e} :catch_7f

    .line 225
    goto :goto_8e

    .line 218
    :catch_7f
    move-exception v8

    .line 219
    .local v8, "e":Ljava/lang/Exception;
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v9

    if-eqz v9, :cond_8b

    .line 220
    const-string v9, "layout not inflate, cannot create GestureDetector,try to next time."

    invoke-static {v12, v9}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLoge(Ljava/lang/String;Ljava/lang/String;)V

    .line 223
    :cond_8b
    iput-object v11, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mGestureDetector:Landroid/view/GestureDetector;

    .line 224
    return v1

    .line 228
    .end local v8    # "e":Ljava/lang/Exception;
    :cond_8e
    :goto_8e
    iget-object v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->activityChangeListener:Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;

    if-nez v1, :cond_a0

    .line 229
    new-instance v1, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ActivityListener;

    invoke-direct {v1, v11}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ActivityListener;-><init>(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ActivityListener-IA;)V

    iput-object v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->activityChangeListener:Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;

    .line 230
    iget-object v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    iget-object v8, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->activityChangeListener:Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;

    invoke-virtual {v1, v8}, Lcom/mediatek/boostfwk/info/ActivityInfo;->registerActivityListener(Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;)V

    .line 234
    :cond_a0
    invoke-direct {p0}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->updateRefreshRate()V

    .line 235
    iput-object v6, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mDispatcherPkgName:Ljava/lang/String;

    .line 237
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v1

    if-eqz v1, :cond_d9

    .line 238
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v8, ", Scroll action dispatcher to = "

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v8, " status = "

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v8, ", viewContext = "

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v12, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 242
    :cond_d9
    sget-boolean v1, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->PRE_ANIM_ENABLE:Z

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->setSFPEnable(Z)Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;

    .line 244
    packed-switch v2, :pswitch_data_136

    .line 273
    const-string v1, "Not found dispatcher scroll action."

    invoke-static {v12, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogw(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_131

    .line 259
    :pswitch_e7
    iget-boolean v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mHaveMoveEvent:Z

    if-eqz v1, :cond_131

    .line 260
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v1

    if-eqz v1, :cond_10b

    .line 261
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "using scroller when HORIZONTAL scroll Duration = "

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 262
    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->getDuration()I

    move-result v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 261
    invoke-static {v12, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 266
    :cond_10b
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v1

    if-ge v1, v10, :cond_115

    .line 267
    const/4 v1, -0x2

    invoke-virtual {p0, v1, v6, v5}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->inertialScrollCheck(ILjava/lang/String;Ljava/lang/Object;)V

    .line 269
    :cond_115
    invoke-static {}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->getInstance()Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    move-result-object v1

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;->getDuration()I

    move-result v8

    invoke-virtual {v1, v8}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->setScrollerDuration(I)V

    goto :goto_131

    .line 256
    :pswitch_121
    invoke-virtual {p0, v3, v6, v5}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->inertialScrollCheck(ILjava/lang/String;Ljava/lang/Object;)V

    .line 257
    goto :goto_131

    .line 251
    :pswitch_125
    invoke-direct {p0, v3, v6}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->inputDrawCheck(ILjava/lang/String;)V

    .line 253
    invoke-virtual {p0}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->notifyScrollEvent()V

    .line 254
    goto :goto_131

    .line 246
    :pswitch_12c
    if-eqz v4, :cond_131

    .line 247
    invoke-direct {p0, v3, v4}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->inputEventCheck(ILandroid/view/MotionEvent;)V

    .line 276
    :cond_131
    :goto_131
    return v9

    .line 209
    :cond_132
    :goto_132
    iput-object v6, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mDispatcherPkgName:Ljava/lang/String;

    .line 210
    return v1

    .line 278
    .end local v0    # "scenario":Lcom/mediatek/boostfwk/scenario/scroll/ScrollScenario;
    .end local v2    # "action":I
    .end local v3    # "status":I
    .end local v4    # "event":Landroid/view/MotionEvent;
    .end local v5    # "object":Ljava/lang/Object;
    .end local v6    # "packageName":Ljava/lang/String;
    .end local v7    # "viewContext":Landroid/content/Context;
    :cond_135
    return v1

    :pswitch_data_136
    .packed-switch 0x0
        :pswitch_12c
        :pswitch_125
        :pswitch_121
        :pswitch_e7
    .end packed-switch
.end method

.method public blacklist inertialScrollCheck(ILjava/lang/String;Ljava/lang/Object;)V
    .registers 9
    .param p1, "action"    # I
    .param p2, "pkgName"    # Ljava/lang/String;
    .param p3, "obj"    # Ljava/lang/Object;

    .line 527
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsUserTouched:Z

    const-string v1, "ScrollIdentify"

    if-eqz v0, :cond_7f

    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    const/16 v2, 0x80

    invoke-virtual {v0, v2}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_7f

    .line 537
    :cond_11
    const/4 v0, -0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne p1, v0, :cond_20

    .line 539
    invoke-static {}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->getInstance()Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/mediatek/boostfwk/policy/scroll/ScrollPolicy;->switchToFPSGo(Z)V

    .line 541
    iput-boolean v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsScrollLockAcquired:Z

    .line 542
    return-void

    .line 545
    :cond_20
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v0

    if-eqz v0, :cond_5c

    .line 546
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "inertialScrollCheck action="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " pkgName="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " obj="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v4, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->scrollerLock:Ljava/lang/Object;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 549
    :cond_5c
    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->boostBeginEndCheck(I)Z

    move-result v0

    .line 551
    .local v0, "shouldBoost":Z
    invoke-direct {p0, v0, p3}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->checkScroller(ZLjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_67

    .line 552
    return-void

    .line 555
    :cond_67
    iget-boolean v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsScrollLockAcquired:Z

    if-nez v1, :cond_73

    if-eqz v0, :cond_73

    .line 556
    invoke-direct {p0, v3, p2}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->inertialScrollHint(ZLjava/lang/String;)V

    .line 557
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsScrollLockAcquired:Z

    goto :goto_7e

    .line 558
    :cond_73
    iget-boolean v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsScrollLockAcquired:Z

    if-eqz v1, :cond_7e

    if-nez v0, :cond_7e

    .line 559
    invoke-direct {p0, v2, p2}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->inertialScrollHint(ZLjava/lang/String;)V

    .line 560
    iput-boolean v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsScrollLockAcquired:Z

    .line 562
    :cond_7e
    :goto_7e
    return-void

    .line 529
    .end local v0    # "shouldBoost":Z
    :cond_7f
    :goto_7f
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v0

    if-eqz v0, :cond_a9

    .line 530
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "inertialScrollCheck mIsUserTouched="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsUserTouched:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " mIsSpecialPageDesign="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v2, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsSpecialPageDesign:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 533
    :cond_a9
    return-void
.end method

.method public blacklist isScroll()Z
    .registers 3

    .line 727
    sget-object v0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->SCROLL_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 728
    :try_start_3
    iget-boolean v1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsScrolling:Z

    monitor-exit v0

    return v1

    .line 729
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public blacklist notifyScrollEvent()V
    .registers 3

    .line 768
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mScrollEventListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollEventListener;

    .line 769
    .local v1, "scrollEventListener":Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollEventListener;
    invoke-interface {v1}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollEventListener;->onScrollEvent()V

    .line 770
    .end local v1    # "scrollEventListener":Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollEventListener;
    goto :goto_6

    .line 771
    :cond_16
    return-void
.end method

.method public blacklist registerScrollEventListener(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollEventListener;)V
    .registers 3
    .param p1, "listener"    # Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ScrollEventListener;

    .line 760
    if-nez p1, :cond_3

    .line 761
    return-void

    .line 763
    :cond_3
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mScrollEventListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 764
    return-void
.end method

.method public blacklist registerTouchEventListener(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;)V
    .registers 3
    .param p1, "listener"    # Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;

    .line 749
    if-nez p1, :cond_3

    .line 750
    return-void

    .line 752
    :cond_3
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mTouchEventListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 753
    return-void
.end method

.method public blacklist setScrolling(ZLjava/lang/String;)V
    .registers 7
    .param p1, "scrolling"    # Z
    .param p2, "msg"    # Ljava/lang/String;

    .line 733
    sget-object v0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->SCROLL_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 734
    :try_start_3
    iput-boolean p1, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsScrolling:Z

    .line 735
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v1

    if-eqz v1, :cond_30

    .line 736
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " curScrollingState="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->mIsScrolling:Z

    .line 737
    invoke-static {v2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 736
    const-wide/16 v2, 0x8

    invoke-static {v2, v3, v1}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 738
    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 740
    :cond_30
    monitor-exit v0

    .line 741
    return-void

    .line 740
    :catchall_32
    move-exception v1

    monitor-exit v0
    :try_end_34
    .catchall {:try_start_3 .. :try_end_34} :catchall_32

    throw v1
.end method
