.class public Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;
.super Ljava/lang/Object;
.source "TouchPolicy.java"

# interfaces
.implements Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;
.implements Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;
.implements Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/boostfwk/policy/touch/TouchPolicy$WorkerHandler;
    }
.end annotation


# static fields
.field private static final blacklist ENABLE_TOUCH_POLICY_FOR_ALL:Z = false

.field private static final blacklist LOCK:Ljava/lang/Object;

.field public static final blacklist LONG_TIME_PAGES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist PERF_RES_SCHED_SBB_ACTIVE_RATIO:I = 0x1444600

.field private static final blacklist PERF_RES_SCHED_SBB_GROUP_SET:I = 0x1444200

.field private static final blacklist PERF_RES_SCHED_SBB_GROUP_UNSET:I = 0x1444300

.field private static final blacklist PERF_RES_SCHED_UCLAMP_MIN_TA:I = 0x1408300

.field private static final blacklist TAG:Ljava/lang/String; = "TouchPolicy"

.field private static final blacklist THREAD_NAME:Ljava/lang/String; = "TouchPolicy"

.field private static blacklist mInstance:Lcom/mediatek/boostfwk/policy/touch/TouchPolicy; = null

.field private static final blacklist sDEFAULT_ACTIVE_RATIO:I = 0x46

.field private static final blacklist sDEFAULT_UCLAMP_TA:I = 0x19


# instance fields
.field private blacklist mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

.field private blacklist mActivityStr:Ljava/lang/String;

.field private blacklist mIsLongTimePages:Z

.field private blacklist mIsSBBTrigger:Z

.field private blacklist mLastTouchDownTime:J

.field private blacklist mLastTriggerTime:J

.field private blacklist mPid:I

.field private blacklist mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

.field private blacklist mPowerHandle:I

.field private blacklist mReleaseDuration:I

.field private final blacklist mResetBufferTimeMS:J

.field private blacklist mWorkerHandler:Lcom/mediatek/boostfwk/policy/touch/TouchPolicy$WorkerHandler;

.field private blacklist mWorkerThread:Landroid/os/HandlerThread;


# direct methods
.method static bridge synthetic blacklist -$$Nest$menableSBBInternal(Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->enableSBBInternal(I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mresetSBBInternal(Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->resetSBBInternal(Z)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 89
    new-instance v0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy$1;

    invoke-direct {v0}, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy$1;-><init>()V

    sput-object v0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->LONG_TIME_PAGES:Ljava/util/Map;

    .line 95
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mInstance:Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;

    .line 96
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->LOCK:Ljava/lang/Object;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 4

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mWorkerThread:Landroid/os/HandlerThread;

    .line 68
    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/touch/TouchPolicy$WorkerHandler;

    .line 70
    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 71
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mIsSBBTrigger:Z

    .line 72
    invoke-static {}, Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;->getInstance()Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;->makePowerHalMgr()Lcom/mediatek/powerhalmgr/PowerHalMgr;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    .line 73
    iput v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mPowerHandle:I

    .line 74
    const-string v1, ""

    iput-object v1, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mActivityStr:Ljava/lang/String;

    .line 75
    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mLastTriggerTime:J

    .line 76
    iput-wide v1, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mLastTouchDownTime:J

    .line 77
    const/4 v1, -0x1

    iput v1, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mReleaseDuration:I

    .line 78
    const-wide/16 v1, 0x64

    iput-wide v1, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mResetBufferTimeMS:J

    .line 80
    const/high16 v1, -0x80000000

    iput v1, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mPid:I

    .line 88
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mIsLongTimePages:Z

    .line 110
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->initThread()V

    .line 111
    invoke-static {}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->getInstance()Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->registerTouchEventListener(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$TouchEventListener;)V

    .line 112
    invoke-static {p0}, Lcom/mediatek/boostfwk/info/ScrollState;->registerScrollStateListener(Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;)V

    .line 113
    return-void
.end method

.method private blacklist acquirePowerhal([II)V
    .registers 5
    .param p1, "perf_lock_rsc"    # [I
    .param p2, "duration"    # I

    .line 313
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    if-eqz v0, :cond_e

    .line 314
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    iget v1, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mPowerHandle:I

    invoke-virtual {v0, v1, p2, p1}, Lcom/mediatek/powerhalmgr/PowerHalMgr;->perfLockAcquire(II[I)I

    move-result v0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mPowerHandle:I

    .line 317
    :cond_e
    return-void
.end method

.method private blacklist enableSBB()V
    .registers 4

    .line 192
    iget v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mPid:I

    const/high16 v1, -0x80000000

    if-ne v0, v1, :cond_c

    .line 193
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mPid:I

    .line 195
    :cond_c
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mLastTriggerTime:J

    .line 196
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/touch/TouchPolicy$WorkerHandler;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy$WorkerHandler;->removeMessages(ILjava/lang/Object;)V

    .line 197
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/touch/TouchPolicy$WorkerHandler;

    invoke-virtual {v0, v2}, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy$WorkerHandler;->sendEmptyMessage(I)Z

    .line 198
    return-void
.end method

.method private blacklist enableSBBInternal(I)V
    .registers 12
    .param p1, "duration"    # I

    .line 201
    iget v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mReleaseDuration:I

    if-gez v0, :cond_b

    .line 202
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->generateNewDuration()J

    move-result-wide v0

    long-to-int v0, v0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mReleaseDuration:I

    .line 204
    :cond_b
    if-gtz p1, :cond_10

    iget v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mReleaseDuration:I

    goto :goto_11

    :cond_10
    move v0, p1

    .line 205
    .local v0, "enableDuration":I
    :goto_11
    sget-boolean v1, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v1, :cond_47

    .line 206
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "enableSBB for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mActivityStr:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " with duration="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mReleaseDuration:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " pid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mPid:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TouchPolicy"

    invoke-static {v2, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 210
    :cond_47
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v1

    const/4 v2, 0x3

    const/4 v3, 0x1

    if-lt v1, v2, :cond_62

    .line 211
    iget-boolean v1, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mIsLongTimePages:Z

    if-eqz v1, :cond_8d

    .line 212
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mIsSBBTrigger:Z

    .line 213
    const v1, 0x1408300

    const/16 v2, 0x19

    filled-new-array {v1, v2}, [I

    move-result-object v1

    .line 214
    .local v1, "perf_lock_rsc":[I
    invoke-direct {p0, v1, v0}, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->acquirePowerhal([II)V

    goto :goto_8d

    .line 217
    .end local v1    # "perf_lock_rsc":[I
    :cond_62
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mIsSBBTrigger:Z

    .line 218
    iget-boolean v1, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mIsLongTimePages:Z

    if-eqz v1, :cond_7c

    .line 219
    iget v5, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mPid:I

    const v8, 0x1408300

    const/16 v9, 0x19

    const v4, 0x1444200

    const v6, 0x1444600

    const/16 v7, 0x46

    filled-new-array/range {v4 .. v9}, [I

    move-result-object v1

    .restart local v1    # "perf_lock_rsc":[I
    goto :goto_8a

    .line 223
    .end local v1    # "perf_lock_rsc":[I
    :cond_7c
    iget v1, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mPid:I

    const v2, 0x1444600

    const/16 v4, 0x46

    const v5, 0x1444200

    filled-new-array {v5, v1, v2, v4}, [I

    move-result-object v1

    .line 226
    .restart local v1    # "perf_lock_rsc":[I
    :goto_8a
    invoke-direct {p0, v1, v0}, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->acquirePowerhal([II)V

    .line 229
    .end local v1    # "perf_lock_rsc":[I
    :cond_8d
    :goto_8d
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/touch/TouchPolicy$WorkerHandler;

    const/4 v2, 0x0

    const/4 v4, 0x2

    invoke-virtual {v1, v4, v2}, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy$WorkerHandler;->removeMessages(ILjava/lang/Object;)V

    .line 230
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/touch/TouchPolicy$WorkerHandler;

    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/touch/TouchPolicy$WorkerHandler;

    .line 231
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v2, v4, v3}, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy$WorkerHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    int-to-long v3, v0

    .line 230
    invoke-virtual {v1, v2, v3, v4}, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy$WorkerHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 232
    return-void
.end method

.method private blacklist generateNewDuration()J
    .registers 7

    .line 235
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getTouchDuration()I

    move-result v0

    int-to-long v0, v0

    .line 236
    .local v0, "duration":J
    sget-object v2, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->LONG_TIME_PAGES:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    .line 237
    .local v2, "list":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_34

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 238
    .local v4, "activity":Ljava/lang/String;
    iget-object v5, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mActivityStr:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_33

    .line 239
    sget-object v3, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->LONG_TIME_PAGES:Ljava/util/Map;

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 240
    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mIsLongTimePages:Z

    .line 241
    goto :goto_34

    .line 243
    .end local v4    # "activity":Ljava/lang/String;
    :cond_33
    goto :goto_f

    .line 244
    :cond_34
    :goto_34
    return-wide v0
.end method

.method public static blacklist getInstance()Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;
    .registers 2

    .line 99
    sget-object v0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mInstance:Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;

    if-nez v0, :cond_17

    .line 100
    sget-object v0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 101
    :try_start_7
    sget-object v1, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mInstance:Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;

    if-nez v1, :cond_12

    .line 102
    new-instance v1, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;

    invoke-direct {v1}, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;-><init>()V

    sput-object v1, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mInstance:Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;

    .line 104
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 106
    :cond_17
    :goto_17
    sget-object v0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mInstance:Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;

    return-object v0
.end method

.method private blacklist initThread()V
    .registers 4

    .line 116
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mWorkerThread:Landroid/os/HandlerThread;

    const-string v1, "TouchPolicy"

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mWorkerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/touch/TouchPolicy$WorkerHandler;

    if-eqz v0, :cond_1e

    .line 118
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v0

    if-eqz v0, :cond_3f

    .line 119
    const-string v0, "re-init"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogi(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3f

    .line 122
    :cond_1e
    new-instance v0, Landroid/os/HandlerThread;

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mWorkerThread:Landroid/os/HandlerThread;

    .line 123
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mWorkerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 124
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mWorkerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    .line 125
    .local v0, "looper":Landroid/os/Looper;
    if-nez v0, :cond_38

    .line 126
    const-string v2, "Thread looper is null"

    invoke-static {v1, v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3f

    .line 128
    :cond_38
    new-instance v1, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy$WorkerHandler;

    invoke-direct {v1, p0, v0}, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy$WorkerHandler;-><init>(Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/touch/TouchPolicy$WorkerHandler;

    .line 131
    .end local v0    # "looper":Landroid/os/Looper;
    :cond_3f
    :goto_3f
    return-void
.end method

.method private blacklist releasePowerHandle()V
    .registers 4

    .line 320
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    if-eqz v0, :cond_1e

    iget v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mPid:I

    const/high16 v1, -0x80000000

    if-eq v0, v1, :cond_1e

    .line 321
    const v0, 0x1444300

    iget v1, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mPid:I

    filled-new-array {v0, v1}, [I

    move-result-object v0

    .line 322
    .local v0, "perf_lock_rsc":[I
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->acquirePowerhal([II)V

    .line 323
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mPowerHalService:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    iget v2, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mPowerHandle:I

    invoke-virtual {v1, v2}, Lcom/mediatek/powerhalmgr/PowerHalMgr;->perfLockRelease(I)V

    .line 325
    .end local v0    # "perf_lock_rsc":[I
    :cond_1e
    return-void
.end method

.method private blacklist resetSBB()V
    .registers 4

    .line 280
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mIsSBBTrigger:Z

    if-eqz v0, :cond_16

    .line 281
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/touch/TouchPolicy$WorkerHandler;

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-virtual {v0, v2, v1}, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy$WorkerHandler;->removeMessages(ILjava/lang/Object;)V

    .line 282
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/touch/TouchPolicy$WorkerHandler;

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mWorkerHandler:Lcom/mediatek/boostfwk/policy/touch/TouchPolicy$WorkerHandler;

    .line 283
    invoke-virtual {v1, v2}, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy$WorkerHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 282
    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy$WorkerHandler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    .line 285
    :cond_16
    return-void
.end method

.method private blacklist resetSBBInternal(Z)V
    .registers 13
    .param p1, "continueSbb"    # Z

    .line 248
    const-wide/16 v0, 0x0

    .line 250
    .local v0, "diff":J
    const-string v2, "TouchPolicy"

    const-wide/16 v3, 0x0

    if-eqz p1, :cond_38

    iget-boolean v5, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mIsLongTimePages:Z

    if-nez v5, :cond_24

    iget-wide v5, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mLastTouchDownTime:J

    cmp-long v5, v5, v3

    if-lez v5, :cond_38

    .line 252
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iget-wide v7, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mLastTouchDownTime:J

    sub-long/2addr v5, v7

    move-wide v0, v5

    iget v7, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mReleaseDuration:I

    int-to-long v7, v7

    const-wide/16 v9, 0x64

    sub-long/2addr v7, v9

    cmp-long v5, v5, v7

    if-gez v5, :cond_38

    .line 254
    :cond_24
    const-string v3, "continueSBB"

    invoke-static {v2, v3}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 255
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mLastTriggerTime:J

    .line 256
    iget v2, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mReleaseDuration:I

    int-to-long v2, v2

    sub-long/2addr v2, v0

    long-to-int v2, v2

    invoke-direct {p0, v2}, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->enableSBBInternal(I)V

    goto :goto_5e

    .line 258
    :cond_38
    sget-boolean v5, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v5, :cond_54

    .line 259
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "resetSBB for "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mActivityStr:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 261
    :cond_54
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->releasePowerHandle()V

    .line 262
    iput-wide v3, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mLastTriggerTime:J

    .line 263
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mIsSBBTrigger:Z

    .line 264
    iput-boolean v2, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mIsLongTimePages:Z

    .line 266
    :goto_5e
    return-void
.end method


# virtual methods
.method public blacklist onAllActivityPaused(Landroid/content/Context;)V
    .registers 4
    .param p1, "c"    # Landroid/content/Context;

    .line 305
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_28

    .line 306
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onAllActivityPause for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mActivityStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TouchPolicy"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 308
    :cond_28
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->resetSBB()V

    .line 309
    const-string v0, ""

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mActivityStr:Ljava/lang/String;

    .line 310
    return-void
.end method

.method public blacklist onChange(Landroid/content/Context;)V
    .registers 4
    .param p1, "c"    # Landroid/content/Context;

    .line 289
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_28

    .line 290
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onChange for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mActivityStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TouchPolicy"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 292
    :cond_28
    if-eqz p1, :cond_4c

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mActivityStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4c

    .line 293
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mActivityStr:Ljava/lang/String;

    .line 294
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->resetSBB()V

    .line 295
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mReleaseDuration:I

    .line 296
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->generateNewDuration()J

    .line 297
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mIsLongTimePages:Z

    if-eqz v0, :cond_4c

    .line 298
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->enableSBB()V

    .line 301
    :cond_4c
    return-void
.end method

.method public blacklist onScroll(Z)V
    .registers 4
    .param p1, "scrolling"    # Z

    .line 270
    if-eqz p1, :cond_31

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mIsLongTimePages:Z

    if-nez v0, :cond_31

    .line 271
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_2e

    .line 272
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onScroll for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mActivityStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " with scrolling="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TouchPolicy"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 275
    :cond_2e
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->resetSBB()V

    .line 277
    :cond_31
    return-void
.end method

.method public blacklist onTouchEvent(Landroid/view/MotionEvent;)V
    .registers 6
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 158
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isEnableTouchPolicy()Z

    move-result v0

    if-eqz v0, :cond_83

    .line 159
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_f

    goto/16 :goto_83

    .line 163
    :cond_f
    invoke-static {}, Lcom/mediatek/boostfwk/info/ScrollState;->getRefreshRate()F

    move-result v0

    const/high16 v1, 0x42740000    # 61.0f

    cmpg-float v0, v0, v1

    if-lez v0, :cond_82

    .line 164
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_82

    invoke-static {}, Lcom/mediatek/boostfwk/utils/Util;->isMainThread()Z

    move-result v0

    if-nez v0, :cond_26

    goto :goto_82

    .line 168
    :cond_26
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    if-nez v0, :cond_35

    .line 169
    invoke-static {}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getInstance()Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 170
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v0, p0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->registerActivityListener(Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;)V

    .line 174
    :cond_35
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getPageType()I

    .line 176
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 177
    invoke-virtual {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isSpecialPageDesign()Z

    move-result v0

    if-eqz v0, :cond_81

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mIsLongTimePages:Z

    if-nez v0, :cond_81

    .line 179
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mLastTriggerTime:J

    sub-long/2addr v0, v2

    .line 180
    .local v0, "diff":J
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mLastTouchDownTime:J

    .line 181
    iget v2, p0, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->mReleaseDuration:I

    int-to-long v2, v2

    cmp-long v2, v0, v2

    if-gez v2, :cond_7e

    .line 182
    sget-boolean v2, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v2, :cond_7d

    .line 183
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onTouchEvent for return"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "TouchPolicy"

    invoke-static {v3, v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 185
    :cond_7d
    return-void

    .line 187
    :cond_7e
    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/touch/TouchPolicy;->enableSBB()V

    .line 189
    .end local v0    # "diff":J
    :cond_81
    return-void

    .line 165
    :cond_82
    :goto_82
    return-void

    .line 160
    :cond_83
    :goto_83
    return-void
.end method
