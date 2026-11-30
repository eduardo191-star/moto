.class public Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;
.super Ljava/lang/Object;
.source "BaseFramePolicy.java"

# interfaces
.implements Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;,
        Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$ScrollListener;
    }
.end annotation


# static fields
.field static final blacklist DEFAULT_CHECK_POINT:F = 0.5f

.field static final blacklist TAG:Ljava/lang/String; = "FramePolicy"

.field static final blacklist THREAD_NAME:Ljava/lang/String; = "FramePolicy"

.field static blacklist mDisableFrameRescue:Z

.field static blacklist mListenFrameHint:Z


# instance fields
.field blacklist mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

.field blacklist mCheckPoint:F

.field blacklist mCoreServiceReady:Z

.field blacklist mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

.field blacklist mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

.field blacklist mPowerHandle:I

.field blacklist mScrollStateListener:Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;

.field blacklist mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

.field blacklist mWorkerThread:Landroid/os/HandlerThread;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 70
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mListenFrameHint:Z

    .line 71
    const/4 v0, 0x1

    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mDisableFrameRescue:Z

    return-void
.end method

.method constructor blacklist <init>()V
    .registers 3

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    .line 63
    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    .line 64
    const/4 v1, 0x0

    iput v1, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mPowerHandle:I

    .line 67
    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mWorkerThread:Landroid/os/HandlerThread;

    .line 68
    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    .line 72
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mCoreServiceReady:Z

    .line 74
    const/high16 v1, 0x3f000000    # 0.5f

    iput v1, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mCheckPoint:F

    .line 76
    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mScrollStateListener:Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;

    .line 77
    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 87
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->initThread()V

    .line 88
    new-instance v1, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$ScrollListener;

    invoke-direct {v1, p0, v0}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$ScrollListener;-><init>(Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$ScrollListener-IA;)V

    iput-object v1, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mScrollStateListener:Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;

    .line 89
    invoke-static {}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getInstance()Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 90
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v0, p0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->registerActivityListener(Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;)V

    .line 91
    return-void
.end method

.method private blacklist initThread()V
    .registers 5

    .line 94
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mWorkerThread:Landroid/os/HandlerThread;

    const-string v1, "FramePolicy"

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mWorkerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    if-eqz v0, :cond_18

    .line 96
    const-string v0, "re-init"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_44

    .line 98
    :cond_18
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    const/4 v2, 0x2

    if-le v0, v2, :cond_21

    .line 99
    const/4 v0, -0x2

    goto :goto_22

    .line 101
    :cond_21
    const/4 v0, 0x0

    :goto_22
    nop

    .line 102
    .local v0, "priority":I
    new-instance v2, Landroid/os/HandlerThread;

    invoke-direct {v2, v1, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    iput-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mWorkerThread:Landroid/os/HandlerThread;

    .line 103
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mWorkerThread:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->start()V

    .line 104
    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mWorkerThread:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    .line 105
    .local v2, "looper":Landroid/os/Looper;
    if-nez v2, :cond_3d

    .line 106
    const-string v3, "Thread looper is null"

    invoke-static {v1, v3}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_44

    .line 108
    :cond_3d
    new-instance v1, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    invoke-direct {v1, p0, v2}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;-><init>(Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    .line 111
    .end local v0    # "priority":I
    .end local v2    # "looper":Landroid/os/Looper;
    :goto_44
    return-void
.end method

.method private blacklist initialPolicy(Landroid/content/Context;)V
    .registers 4
    .param p1, "c"    # Landroid/content/Context;

    .line 183
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mCoreServiceReady:Z

    if-nez v0, :cond_17

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    .line 184
    const/16 v1, -0x3e8

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->hasMessages(I)Z

    move-result v0

    if-nez v0, :cond_17

    .line 185
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy$WorkerHandler;->sendEmptyMessage(I)Z

    .line 187
    :cond_17
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getRescueCheckPoint()F

    move-result v0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mCheckPoint:F

    .line 188
    return-void
.end method


# virtual methods
.method public blacklist doFrameHint(ZJJ)V
    .registers 6
    .param p1, "isBegin"    # Z
    .param p2, "frameId"    # J
    .param p4, "vsyncWakeUpTime"    # J

    .line 124
    return-void
.end method

.method public blacklist doFrameHint(ZJJJ)V
    .registers 8
    .param p1, "isBegin"    # Z
    .param p2, "frameId"    # J
    .param p4, "vsyncWakeUpTime"    # J
    .param p6, "vsyncDeadlineNanos"    # J

    .line 128
    invoke-virtual/range {p0 .. p5}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->doFrameHint(ZJJ)V

    .line 129
    return-void
.end method

.method public blacklist doFrameStepHint(ZI)V
    .registers 3
    .param p1, "isBegin"    # Z
    .param p2, "step"    # I

    .line 121
    return-void
.end method

.method public blacklist getThreadedRenderer()Landroid/view/ThreadedRenderer;
    .registers 2

    .line 132
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_c

    :cond_6
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getThreadedRenderer()Landroid/view/ThreadedRenderer;

    move-result-object v0

    :goto_c
    return-object v0
.end method

.method protected blacklist handleMessageInternal(Landroid/os/Message;)V
    .registers 2
    .param p1, "msg"    # Landroid/os/Message;

    .line 155
    return-void
.end method

.method protected blacklist initCoreServiceInternal()V
    .registers 2

    .line 148
    invoke-static {}, Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;->getInstance()Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;->makePowerHalMgr()Lcom/mediatek/powerhalmgr/PowerHalMgr;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    .line 149
    invoke-static {}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->getInstance()Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    .line 150
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mScrollStateListener:Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;

    invoke-static {v0}, Lcom/mediatek/boostfwk/info/ScrollState;->registerScrollStateListener(Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;)V

    .line 151
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mCoreServiceReady:Z

    .line 152
    return-void
.end method

.method public blacklist initLimitTime(F)Z
    .registers 3
    .param p1, "frameIntervalTime"    # F

    .line 114
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist onAllActivityPaused(Landroid/content/Context;)V
    .registers 2
    .param p1, "c"    # Landroid/content/Context;

    .line 192
    return-void
.end method

.method public blacklist onChange(Landroid/content/Context;)V
    .registers 2
    .param p1, "c"    # Landroid/content/Context;

    .line 177
    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->initialPolicy(Landroid/content/Context;)V

    .line 178
    return-void
.end method

.method public blacklist onRequestNextVsync()V
    .registers 1

    .line 118
    return-void
.end method

.method protected blacklist onScrollStateChange(Z)V
    .registers 4
    .param p1, "scrolling"    # Z

    .line 136
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    const/4 v1, 0x3

    if-le v0, v1, :cond_1d

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mCoreServiceReady:Z

    if-nez v0, :cond_1d

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 138
    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 139
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->initialPolicy(Landroid/content/Context;)V

    .line 141
    :cond_1d
    xor-int/lit8 v0, p1, 0x1

    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mDisableFrameRescue:Z

    .line 142
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mDisableFrameRescue:Z

    if-nez v0, :cond_28

    .line 143
    const/4 v0, 0x1

    sput-boolean v0, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->mListenFrameHint:Z

    .line 145
    :cond_28
    return-void
.end method
