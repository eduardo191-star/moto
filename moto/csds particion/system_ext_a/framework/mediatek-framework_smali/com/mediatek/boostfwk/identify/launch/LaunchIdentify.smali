.class public Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;
.super Lcom/mediatek/boostfwk/identify/BaseIdentify;
.source "LaunchIdentify.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify$WorkerHandler;
    }
.end annotation


# static fields
.field public static final blacklist HOSTTYPE_ACTIVITY:Ljava/lang/String; = "activity"

.field private static final blacklist TAG:Ljava/lang/String; = "SBE-LaunchIdentify"

.field public static final blacklist THREAD_NAME:Ljava/lang/String; = "launch"

.field private static blacklist lock:Ljava/lang/Object;

.field private static blacklist mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

.field private static blacklist sInstance:Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;


# instance fields
.field private blacklist mCount:I

.field private blacklist mInit:Z

.field private blacklist mIsBegin:Z

.field private blacklist mLaunchConfig:Lcom/mediatek/boostfwk/identify/launch/LaunchConfig;

.field private blacklist mLaunchPolicy:Lcom/mediatek/boostfwk/policy/launch/LaunchPolicy;

.field private blacklist mPkgName:Ljava/lang/String;

.field private blacklist mSpecialPkgNames:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mWorkerHandler:Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify$WorkerHandler;

.field private blacklist mWorkerThread:Landroid/os/HandlerThread;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 69
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->sInstance:Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;

    .line 70
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->lock:Ljava/lang/Object;

    .line 84
    invoke-static {}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->getInstance()Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    move-result-object v0

    sput-object v0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 3

    .line 115
    invoke-direct {p0}, Lcom/mediatek/boostfwk/identify/BaseIdentify;-><init>()V

    .line 71
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mWorkerThread:Landroid/os/HandlerThread;

    .line 72
    iput-object v0, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mWorkerHandler:Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify$WorkerHandler;

    .line 77
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mIsBegin:Z

    .line 78
    iput v0, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mCount:I

    .line 79
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mSpecialPkgNames:Ljava/util/List;

    .line 83
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mInit:Z

    .line 116
    new-instance v0, Lcom/mediatek/boostfwk/identify/launch/LaunchConfig;

    invoke-direct {v0}, Lcom/mediatek/boostfwk/identify/launch/LaunchConfig;-><init>()V

    iput-object v0, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mLaunchConfig:Lcom/mediatek/boostfwk/identify/launch/LaunchConfig;

    .line 117
    new-instance v0, Lcom/mediatek/boostfwk/policy/launch/LaunchPolicy;

    invoke-direct {v0}, Lcom/mediatek/boostfwk/policy/launch/LaunchPolicy;-><init>()V

    iput-object v0, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mLaunchPolicy:Lcom/mediatek/boostfwk/policy/launch/LaunchPolicy;

    .line 118
    invoke-virtual {p0}, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->initSpecialMap()V

    .line 119
    return-void
.end method

.method private blacklist getActivityCount(Ljava/lang/String;)I
    .registers 3
    .param p1, "pkgName"    # Ljava/lang/String;

    .line 342
    sget-object v0, Lcom/mediatek/boostfwk/identify/launch/LaunchConfig;->SPECIAL_MAP:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_15

    .line 343
    sget-object v0, Lcom/mediatek/boostfwk/identify/launch/LaunchConfig;->SPECIAL_MAP:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    return v0

    .line 345
    :cond_15
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist getInstance()Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;
    .registers 2

    .line 87
    sget-object v0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->sInstance:Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;

    if-nez v0, :cond_17

    .line 88
    sget-object v0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 89
    :try_start_7
    sget-object v1, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->sInstance:Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;

    if-nez v1, :cond_12

    .line 90
    new-instance v1, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;

    invoke-direct {v1}, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;-><init>()V

    sput-object v1, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->sInstance:Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;

    .line 92
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 94
    :cond_17
    :goto_17
    sget-object v0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->sInstance:Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;

    return-object v0
.end method

.method private blacklist initThread()V
    .registers 4

    .line 99
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mInit:Z

    const-string v1, "SBE-LaunchIdentify"

    if-nez v0, :cond_3e

    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mWorkerThread:Landroid/os/HandlerThread;

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mWorkerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mWorkerHandler:Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify$WorkerHandler;

    if-eqz v0, :cond_17

    goto :goto_3e

    .line 103
    :cond_17
    new-instance v0, Landroid/os/HandlerThread;

    const-string v2, "launch"

    invoke-direct {v0, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mWorkerThread:Landroid/os/HandlerThread;

    .line 104
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mWorkerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 105
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mWorkerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    .line 106
    .local v0, "looper":Landroid/os/Looper;
    if-nez v0, :cond_33

    .line 107
    const-string v2, "Thread looper is null"

    invoke-static {v1, v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogi(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3a

    .line 109
    :cond_33
    new-instance v1, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify$WorkerHandler;

    invoke-direct {v1, p0, v0}, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify$WorkerHandler;-><init>(Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mWorkerHandler:Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify$WorkerHandler;

    .line 111
    :goto_3a
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mInit:Z

    goto :goto_43

    .line 101
    .end local v0    # "looper":Landroid/os/Looper;
    :cond_3e
    :goto_3e
    const-string v0, "re-init"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 113
    :goto_43
    return-void
.end method

.method private blacklist isInSpecialList(Ljava/lang/String;)Z
    .registers 3
    .param p1, "pkgName"    # Ljava/lang/String;

    .line 334
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mSpecialPkgNames:Ljava/util/List;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mSpecialPkgNames:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 335
    const/4 v0, 0x1

    return v0

    .line 337
    :cond_e
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public blacklist boostEnd(Ljava/lang/String;)V
    .registers 5
    .param p1, "pkgName"    # Ljava/lang/String;

    .line 310
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mIsBegin:Z

    if-eqz v0, :cond_3a

    .line 311
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SBE boost:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " end"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SBE-LaunchIdentify"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 312
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mLaunchPolicy:Lcom/mediatek/boostfwk/policy/launch/LaunchPolicy;

    invoke-virtual {v0, p1}, Lcom/mediatek/boostfwk/policy/launch/LaunchPolicy;->boostEnd(Ljava/lang/String;)V

    .line 313
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mIsBegin:Z

    .line 314
    sget-object v1, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    iget-boolean v2, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mIsBegin:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->notifyColdLaunchState(Ljava/lang/Boolean;)V

    .line 315
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mPkgName:Ljava/lang/String;

    .line 316
    iput v0, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mCount:I

    .line 318
    :cond_3a
    return-void
.end method

.method public blacklist boostHintBegin(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .param p1, "hostingType"    # Ljava/lang/String;
    .param p2, "pkgName"    # Ljava/lang/String;

    .line 201
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v0

    const-string v1, "SBE-LaunchIdentify"

    if-eqz v0, :cond_28

    .line 202
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "boostHintBegin for hostingType= "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "; pkgName= "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    :cond_28
    if-eqz p1, :cond_67

    const-string v0, "activity"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_67

    invoke-static {p2}, Lcom/mediatek/boostfwk/utils/Util;->isSystemApp(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_67

    .line 208
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SBE boost:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " begin"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 209
    iput-object p2, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mPkgName:Ljava/lang/String;

    .line 210
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mIsBegin:Z

    .line 211
    sget-object v0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    iget-boolean v1, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mIsBegin:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->notifyColdLaunchState(Ljava/lang/Boolean;)V

    .line 212
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mCount:I

    .line 214
    :cond_67
    return-void
.end method

.method public blacklist boostHintEnd(Ljava/lang/String;Landroid/view/WindowManager$LayoutParams;)V
    .registers 8
    .param p1, "pkgName"    # Ljava/lang/String;
    .param p2, "attrs"    # Landroid/view/WindowManager$LayoutParams;

    .line 241
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v0

    const-string v1, "SBE-LaunchIdentify"

    if-eqz v0, :cond_54

    .line 242
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "boostHintEnd for pkgName = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", mPkgName = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mPkgName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", isGameApp = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 244
    invoke-static {p1}, Lcom/mediatek/boostfwk/utils/Util;->isGameApp(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", isSpecialApp = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 245
    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->isInSpecialList(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", isFullScreen = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 246
    invoke-static {p2}, Lcom/mediatek/boostfwk/utils/Util;->IsFullScreen(Landroid/view/WindowManager$LayoutParams;)Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 242
    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 252
    :cond_54
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mPkgName:Ljava/lang/String;

    if-eqz v0, :cond_e1

    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mPkgName:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e1

    invoke-static {p1}, Lcom/mediatek/boostfwk/utils/Util;->isSystemApp(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_e1

    .line 254
    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->isInSpecialList(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6d

    .line 255
    return-void

    .line 260
    :cond_6d
    invoke-static {p1}, Lcom/mediatek/boostfwk/utils/Util;->isGameApp(Ljava/lang/String;)Z

    move-result v0

    const-string v2, " end"

    const/4 v3, 0x0

    if-eqz v0, :cond_9e

    .line 262
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mIsBegin:Z

    .line 263
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SBE boost isGameApp:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 264
    sget-object v0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    iget-boolean v1, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mIsBegin:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->notifyColdLaunchState(Ljava/lang/Boolean;)V

    .line 265
    return-void

    .line 270
    :cond_9e
    if-eqz p2, :cond_ba

    invoke-static {p2}, Lcom/mediatek/boostfwk/utils/Util;->IsFullScreen(Landroid/view/WindowManager$LayoutParams;)Z

    move-result v0

    if-nez v0, :cond_ba

    .line 272
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mWorkerHandler:Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify$WorkerHandler;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify$WorkerHandler;->removeMessages(ILjava/lang/Object;)V

    .line 275
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mWorkerHandler:Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify$WorkerHandler;

    iget-object v2, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mWorkerHandler:Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify$WorkerHandler;

    .line 276
    invoke-virtual {v2, v1, p1}, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify$WorkerHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 275
    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify$WorkerHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_e1

    .line 280
    :cond_ba
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SBE boost IsFullScreen:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 281
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mIsBegin:Z

    .line 282
    sget-object v0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    iget-boolean v1, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mIsBegin:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->notifyColdLaunchState(Ljava/lang/Boolean;)V

    .line 285
    :cond_e1
    :goto_e1
    return-void
.end method

.method public blacklist boostHintEndForSpecial(Ljava/lang/String;Ljava/lang/String;)V
    .registers 8
    .param p1, "pkgName"    # Ljava/lang/String;
    .param p2, "activityName"    # Ljava/lang/String;

    .line 217
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v0

    if-eqz v0, :cond_36

    .line 218
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "boostHintResume for pkgName= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", activityName= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mLaunchConfig.isInSpecialList(pkgName) = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 221
    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->isInSpecialList(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 218
    const-string v1, "SBE-LaunchIdentify"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 224
    :cond_36
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mPkgName:Ljava/lang/String;

    if-eqz v0, :cond_67

    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mPkgName:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_67

    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->isInSpecialList(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_67

    .line 226
    iget v0, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mCount:I

    .line 227
    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->getActivityCount(Ljava/lang/String;)I

    move-result v0

    .line 229
    .local v0, "configCount":I
    iget v1, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mCount:I

    if-ne v1, v0, :cond_67

    .line 231
    iget-object v1, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mWorkerHandler:Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify$WorkerHandler;

    iget-object v2, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mWorkerHandler:Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify$WorkerHandler;

    .line 232
    const/4 v3, 0x2

    invoke-virtual {v2, v3, p1}, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify$WorkerHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 231
    const-wide/16 v3, 0x3e8

    invoke-virtual {v1, v2, v3, v4}, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify$WorkerHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 235
    const/4 v1, 0x0

    iput v1, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mCount:I

    .line 238
    .end local v0    # "configCount":I
    :cond_67
    return-void
.end method

.method public blacklist dispatchScenario(Lcom/mediatek/boostfwk/scenario/BasicScenario;)Z
    .registers 14
    .param p1, "basicScenario"    # Lcom/mediatek/boostfwk/scenario/BasicScenario;

    .line 133
    const-string v0, "SBE-LaunchIdentify"

    if-nez p1, :cond_b

    .line 134
    const-string v1, "No Launch scenario to dispatcher."

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogw(Ljava/lang/String;Ljava/lang/String;)V

    .line 135
    const/4 v0, 0x0

    return v0

    .line 137
    :cond_b
    move-object v1, p1

    check-cast v1, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;

    .line 138
    .local v1, "scenario":Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;
    invoke-virtual {v1}, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->getScenarioAction()I

    move-result v2

    .line 139
    .local v2, "action":I
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v3

    if-eqz v3, :cond_2e

    .line 140
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Launch action dispatcher to = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    :cond_2e
    packed-switch v2, :pswitch_data_96

    .line 162
    :pswitch_31
    const-string v3, "Not found dispatcher launch action."

    invoke-static {v0, v3}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogw(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_94

    .line 152
    :pswitch_37
    invoke-virtual {v1}, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->getActivity()Ljava/lang/ref/WeakReference;

    move-result-object v3

    .line 153
    .local v3, "weakReference":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Landroid/content/Context;>;"
    if-eqz v3, :cond_94

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_94

    .line 154
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v4

    if-eqz v4, :cond_63

    .line 155
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ACTIVITY_SWITCH set new context "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    :cond_63
    invoke-static {}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getInstance()Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v0

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/Context;

    invoke-virtual {v0, v4}, Lcom/mediatek/boostfwk/info/ActivityInfo;->setContext(Landroid/content/Context;)V

    .line 158
    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->clear()V

    goto :goto_94

    .line 145
    .end local v3    # "weakReference":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Landroid/content/Context;>;"
    :pswitch_74
    invoke-direct {p0}, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->initThread()V

    .line 146
    invoke-virtual {v1}, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->getBoostStatus()I

    move-result v6

    .line 147
    invoke-virtual {v1}, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->getHostingType()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1}, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->getPackageName()Ljava/lang/String;

    move-result-object v8

    .line 148
    invoke-virtual {v1}, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->getAttrs()Landroid/view/WindowManager$LayoutParams;

    move-result-object v9

    invoke-virtual {v1}, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->getActivityName()Ljava/lang/String;

    move-result-object v10

    .line 149
    invoke-virtual {v1}, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;->getIsComeFromIdle()Z

    move-result v11

    .line 146
    move-object v5, p0

    invoke-virtual/range {v5 .. v11}, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->launchHintCheck(ILjava/lang/String;Ljava/lang/String;Landroid/view/WindowManager$LayoutParams;Ljava/lang/String;Z)V

    .line 150
    nop

    .line 165
    :cond_94
    :goto_94
    const/4 v0, 0x1

    return v0

    :pswitch_data_96
    .packed-switch 0x1
        :pswitch_74
        :pswitch_31
        :pswitch_37
    .end packed-switch
.end method

.method public blacklist initSpecialMap()V
    .registers 5

    .line 322
    sget-object v0, Lcom/mediatek/boostfwk/identify/launch/LaunchConfig;->SPECIAL_MAP:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 323
    .local v0, "it":Ljava/util/Iterator;
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_22

    .line 324
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 327
    .local v1, "entry":Ljava/util/Map$Entry;
    iget-object v2, p0, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->mSpecialPkgNames:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 328
    .end local v1    # "entry":Ljava/util/Map$Entry;
    goto :goto_a

    .line 329
    :cond_22
    return-void
.end method

.method public blacklist isMainThreadOnly()Z
    .registers 2

    .line 123
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist launchHintCheck(ILjava/lang/String;Ljava/lang/String;Landroid/view/WindowManager$LayoutParams;Ljava/lang/String;Z)V
    .registers 9
    .param p1, "boostStaus"    # I
    .param p2, "hostingType"    # Ljava/lang/String;
    .param p3, "pkgName"    # Ljava/lang/String;
    .param p4, "attrs"    # Landroid/view/WindowManager$LayoutParams;
    .param p5, "activityName"    # Ljava/lang/String;
    .param p6, "isComeFromIdle"    # Z

    .line 183
    packed-switch p1, :pswitch_data_1a

    .line 195
    const-string v0, "SBE-LaunchIdentify"

    const-string v1, "Not found dispatcher launch action."

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogw(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_19

    .line 188
    :pswitch_b
    if-eqz p6, :cond_11

    .line 189
    invoke-virtual {p0, p3, p4}, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->boostHintEnd(Ljava/lang/String;Landroid/view/WindowManager$LayoutParams;)V

    goto :goto_19

    .line 191
    :cond_11
    invoke-virtual {p0, p3, p5}, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->boostHintEndForSpecial(Ljava/lang/String;Ljava/lang/String;)V

    .line 193
    goto :goto_19

    .line 185
    :pswitch_15
    invoke-virtual {p0, p2, p3}, Lcom/mediatek/boostfwk/identify/launch/LaunchIdentify;->boostHintBegin(Ljava/lang/String;Ljava/lang/String;)V

    .line 186
    nop

    .line 198
    :goto_19
    return-void

    :pswitch_data_1a
    .packed-switch 0x0
        :pswitch_15
        :pswitch_b
    .end packed-switch
.end method
