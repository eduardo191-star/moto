.class public Lcom/android/server/perf/TnThermalPolicyManager;
.super Ljava/lang/Object;
.source "TnThermalPolicyManager.java"


# static fields
.field private static final DEBUG:Z

.field private static final TAG:Ljava/lang/String; = "TnThermalPolicyManager"


# instance fields
.field private CAMERA_OPT:Lcom/android/server/perf/config/PerfConfig$Optimization;

.field private IDLE_OPT:Lcom/android/server/perf/config/PerfConfig$Optimization;

.field private SCREENOFF_OPT:Lcom/android/server/perf/config/PerfConfig$Optimization;

.field private mBgHandler:Landroid/os/Handler;

.field private mCamStateMonitor:Lcom/android/server/perf/monitor/CameraStateMonitor;

.field private mCameraOpen:Z

.field private mConfig:Lcom/android/server/perf/config/PerfConfig;

.field private mContext:Landroid/content/Context;

.field private mIsScreenOff:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mLock:Ljava/lang/Object;

.field private final mScreenOffRunnalbe:Ljava/lang/Runnable;

.field private final mService:Lcom/android/server/perf/TnPerformanceService;

.field private mTopAppMonitor:Lcom/android/server/perf/monitor/TopAppMonitor;

.field private mTopPackage:Ljava/lang/String;

.field private final mUpdateThermalRunnable:Ljava/lang/Runnable;

.field private pid:I


# direct methods
.method public static synthetic $r8$lambda$Enh4OpFuQ2xDKwrPiVde9bqQGRs(Lcom/android/server/perf/TnThermalPolicyManager;Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/server/perf/TnThermalPolicyManager;->lambda$onSystemReady$1(Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$OnhMbJKG1dviL5CtvI-MmXkpfFU(Lcom/android/server/perf/TnThermalPolicyManager;Lcom/android/server/perf/monitor/TopAppMonitor$AppState;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/server/perf/TnThermalPolicyManager;->lambda$onSystemReady$0(Lcom/android/server/perf/monitor/TopAppMonitor$AppState;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ROmWGO-emBhCymVRkA7T6CjAn2s(Lcom/android/server/perf/TnThermalPolicyManager;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/server/perf/TnThermalPolicyManager;->lambda$new$3()V

    return-void
.end method

.method public static synthetic $r8$lambda$YXDYGebt3IzeSLdJyXtc0v59ZZE(Lcom/android/server/perf/TnThermalPolicyManager;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/server/perf/TnThermalPolicyManager;->lambda$new$2()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmBgHandler(Lcom/android/server/perf/TnThermalPolicyManager;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mBgHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsScreenOff(Lcom/android/server/perf/TnThermalPolicyManager;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .registers 1

    iget-object p0, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mIsScreenOff:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmScreenOffRunnalbe(Lcom/android/server/perf/TnThermalPolicyManager;)Ljava/lang/Runnable;
    .registers 1

    iget-object p0, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mScreenOffRunnalbe:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetDEBUG()Z
    .registers 1

    sget-boolean v0, Lcom/android/server/perf/TnThermalPolicyManager;->DEBUG:Z

    return v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 34
    sget-boolean v0, Lcom/android/server/perf/TnPerformanceService;->DEBUG:Z

    sput-boolean v0, Lcom/android/server/perf/TnThermalPolicyManager;->DEBUG:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/perf/TnPerformanceService;Lcom/android/server/perf/config/PerfConfig;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "service"    # Lcom/android/server/perf/TnPerformanceService;
    .param p3, "config"    # Lcom/android/server/perf/config/PerfConfig;

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mLock:Ljava/lang/Object;

    .line 139
    new-instance v0, Lcom/android/server/perf/TnThermalPolicyManager$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/android/server/perf/TnThermalPolicyManager$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/perf/TnThermalPolicyManager;)V

    iput-object v0, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mScreenOffRunnalbe:Ljava/lang/Runnable;

    .line 156
    new-instance v0, Lcom/android/server/perf/TnThermalPolicyManager$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/android/server/perf/TnThermalPolicyManager$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/perf/TnThermalPolicyManager;)V

    iput-object v0, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mUpdateThermalRunnable:Ljava/lang/Runnable;

    .line 63
    iput-object p1, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mContext:Landroid/content/Context;

    .line 64
    iput-object p2, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mService:Lcom/android/server/perf/TnPerformanceService;

    .line 65
    iput-object p3, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mConfig:Lcom/android/server/perf/config/PerfConfig;

    .line 66
    if-eqz p3, :cond_38

    .line 67
    const-string v0, "base_app"

    invoke-virtual {p3, v0}, Lcom/android/server/perf/config/PerfConfig;->findOptimization(Ljava/lang/String;)Lcom/android/server/perf/config/PerfConfig$Optimization;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/perf/TnThermalPolicyManager;->IDLE_OPT:Lcom/android/server/perf/config/PerfConfig$Optimization;

    .line 68
    const-string v0, "camera_mode"

    invoke-virtual {p3, v0}, Lcom/android/server/perf/config/PerfConfig;->findOptimization(Ljava/lang/String;)Lcom/android/server/perf/config/PerfConfig$Optimization;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/perf/TnThermalPolicyManager;->CAMERA_OPT:Lcom/android/server/perf/config/PerfConfig$Optimization;

    .line 69
    const-string v0, "screenoff_mode"

    invoke-virtual {p3, v0}, Lcom/android/server/perf/config/PerfConfig;->findOptimization(Ljava/lang/String;)Lcom/android/server/perf/config/PerfConfig$Optimization;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/perf/TnThermalPolicyManager;->SCREENOFF_OPT:Lcom/android/server/perf/config/PerfConfig$Optimization;

    .line 71
    :cond_38
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mIsScreenOff:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 72
    invoke-static {}, Lcom/android/internal/os/BackgroundThread;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mBgHandler:Landroid/os/Handler;

    .line 73
    invoke-static {}, Lcom/android/server/perf/monitor/TopAppMonitor;->getInstance()Lcom/android/server/perf/monitor/TopAppMonitor;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mTopAppMonitor:Lcom/android/server/perf/monitor/TopAppMonitor;

    .line 74
    invoke-static {}, Lcom/android/server/perf/monitor/CameraStateMonitor;->getInstance()Lcom/android/server/perf/monitor/CameraStateMonitor;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mCamStateMonitor:Lcom/android/server/perf/monitor/CameraStateMonitor;

    .line 75
    return-void
.end method

.method private synthetic lambda$new$2()V
    .registers 5

    .line 140
    iget-object v0, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mIsScreenOff:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_55

    .line 141
    sget-boolean v0, Lcom/android/server/perf/TnThermalPolicyManager;->DEBUG:Z

    if-eqz v0, :cond_2a

    .line 142
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Check Thermal update: ScreenOff- thermal_type:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/perf/TnThermalPolicyManager;->SCREENOFF_OPT:Lcom/android/server/perf/config/PerfConfig$Optimization;

    invoke-virtual {v1}, Lcom/android/server/perf/config/PerfConfig$Optimization;->getThermalPolicy()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TnThermalPolicyManager"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    :cond_2a
    iget-object v0, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mContext:Landroid/content/Context;

    const-class v1, Landroid/os/PowerManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 145
    .local v0, "pm":Landroid/os/PowerManager;
    if-eqz v0, :cond_55

    .line 146
    const/4 v1, 0x1

    const-string v2, "TN:TnThermalPolicyManager"

    invoke-virtual {v0, v1, v2}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v1

    .line 147
    .local v1, "lock":Landroid/os/PowerManager$WakeLock;
    const-wide/16 v2, 0x3e8

    invoke-virtual {v1, v2, v3}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    .line 148
    invoke-static {}, Lcom/android/server/perf/boost/TnPerfBoost;->getRequest()Lcom/android/server/perf/boost/TnPerfBoost$Request;

    move-result-object v2

    .line 149
    .local v2, "request":Lcom/android/server/perf/boost/TnPerfBoost$Request;
    iget-object v3, p0, Lcom/android/server/perf/TnThermalPolicyManager;->SCREENOFF_OPT:Lcom/android/server/perf/config/PerfConfig$Optimization;

    invoke-virtual {v3}, Lcom/android/server/perf/config/PerfConfig$Optimization;->getThermalPolicy()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/android/server/perf/boost/TnPerfBoost$Request;->setThermalPolicy(I)Lcom/android/server/perf/boost/TnPerfBoost$Request;

    .line 150
    invoke-virtual {v2}, Lcom/android/server/perf/boost/TnPerfBoost$Request;->apply()V

    .line 151
    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 154
    .end local v0    # "pm":Landroid/os/PowerManager;
    .end local v1    # "lock":Landroid/os/PowerManager$WakeLock;
    .end local v2    # "request":Lcom/android/server/perf/boost/TnPerfBoost$Request;
    :cond_55
    return-void
.end method

.method private synthetic lambda$new$3()V
    .registers 8

    .line 157
    iget-object v0, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mIsScreenOff:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 158
    sget-boolean v0, Lcom/android/server/perf/TnThermalPolicyManager;->DEBUG:Z

    if-eqz v0, :cond_13

    .line 159
    const-string v0, "TnThermalPolicyManager"

    const-string v1, "Disable Thermal in screen_off"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    :cond_13
    return-void

    .line 164
    :cond_14
    const/4 v0, 0x0

    .line 168
    .local v0, "opt":Lcom/android/server/perf/config/PerfConfig$Optimization;
    iget-object v1, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 169
    :try_start_18
    iget-object v2, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mTopPackage:Ljava/lang/String;

    .line 170
    .local v2, "topApp":Ljava/lang/String;
    iget-boolean v3, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mCameraOpen:Z

    .line 171
    .local v3, "camOpen":Z
    monitor-exit v1
    :try_end_1d
    .catchall {:try_start_18 .. :try_end_1d} :catchall_c1

    .line 174
    if-eqz v3, :cond_22

    .line 175
    iget-object v0, p0, Lcom/android/server/perf/TnThermalPolicyManager;->CAMERA_OPT:Lcom/android/server/perf/config/PerfConfig$Optimization;

    goto :goto_28

    .line 177
    :cond_22
    iget-object v1, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mConfig:Lcom/android/server/perf/config/PerfConfig;

    invoke-virtual {v1, v2}, Lcom/android/server/perf/config/PerfConfig;->findOptimization(Ljava/lang/String;)Lcom/android/server/perf/config/PerfConfig$Optimization;

    move-result-object v0

    .line 180
    :goto_28
    sget-boolean v1, Lcom/android/server/perf/TnThermalPolicyManager;->DEBUG:Z

    if-eqz v1, :cond_5e

    .line 181
    const-string v1, "TnThermalPolicyManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Check Thermal update:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mTopPackage:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " camOpen:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-boolean v5, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mCameraOpen:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "-pid "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p0, Lcom/android/server/perf/TnThermalPolicyManager;->pid:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    :cond_5e
    invoke-static {}, Lcom/android/server/perf/boost/TnPerfBoost;->getRequest()Lcom/android/server/perf/boost/TnPerfBoost$Request;

    move-result-object v1

    .line 185
    .local v1, "request":Lcom/android/server/perf/boost/TnPerfBoost$Request;
    if-eqz v0, :cond_8f

    .line 186
    sget-boolean v4, Lcom/android/server/perf/TnThermalPolicyManager;->DEBUG:Z

    if-eqz v4, :cond_84

    .line 187
    const-string v4, "TnThermalPolicyManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Check Thermal update: -thermal_type:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0}, Lcom/android/server/perf/config/PerfConfig$Optimization;->getThermalPolicy()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 189
    :cond_84
    invoke-virtual {v0}, Lcom/android/server/perf/config/PerfConfig$Optimization;->getThermalPolicy()I

    move-result v4

    invoke-virtual {v1, v4}, Lcom/android/server/perf/boost/TnPerfBoost$Request;->setThermalPolicy(I)Lcom/android/server/perf/boost/TnPerfBoost$Request;

    .line 190
    invoke-virtual {v1}, Lcom/android/server/perf/boost/TnPerfBoost$Request;->apply()V

    goto :goto_c0

    .line 192
    :cond_8f
    invoke-virtual {v1}, Lcom/android/server/perf/boost/TnPerfBoost$Request;->release()V

    .line 195
    sget-boolean v4, Lcom/android/server/perf/TnThermalPolicyManager;->DEBUG:Z

    if-eqz v4, :cond_b4

    .line 196
    const-string v4, "TnThermalPolicyManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Check Thermal update: thermal_type:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/android/server/perf/TnThermalPolicyManager;->IDLE_OPT:Lcom/android/server/perf/config/PerfConfig$Optimization;

    invoke-virtual {v6}, Lcom/android/server/perf/config/PerfConfig$Optimization;->getThermalPolicy()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    :cond_b4
    iget-object v4, p0, Lcom/android/server/perf/TnThermalPolicyManager;->IDLE_OPT:Lcom/android/server/perf/config/PerfConfig$Optimization;

    invoke-virtual {v4}, Lcom/android/server/perf/config/PerfConfig$Optimization;->getThermalPolicy()I

    move-result v4

    invoke-virtual {v1, v4}, Lcom/android/server/perf/boost/TnPerfBoost$Request;->setThermalPolicy(I)Lcom/android/server/perf/boost/TnPerfBoost$Request;

    .line 199
    invoke-virtual {v1}, Lcom/android/server/perf/boost/TnPerfBoost$Request;->apply()V

    .line 201
    :goto_c0
    return-void

    .line 171
    .end local v1    # "request":Lcom/android/server/perf/boost/TnPerfBoost$Request;
    .end local v2    # "topApp":Ljava/lang/String;
    .end local v3    # "camOpen":Z
    :catchall_c1
    move-exception v2

    :try_start_c2
    monitor-exit v1
    :try_end_c3
    .catchall {:try_start_c2 .. :try_end_c3} :catchall_c1

    throw v2
.end method

.method private synthetic lambda$onSystemReady$0(Lcom/android/server/perf/monitor/TopAppMonitor$AppState;)V
    .registers 4
    .param p1, "appState"    # Lcom/android/server/perf/monitor/TopAppMonitor$AppState;

    .line 85
    invoke-direct {p0, p1}, Lcom/android/server/perf/TnThermalPolicyManager;->mtkGameModeEnable(Lcom/android/server/perf/monitor/TopAppMonitor$AppState;)V

    .line 87
    iget-boolean v0, p1, Lcom/android/server/perf/monitor/TopAppMonitor$AppState;->isTop:Z

    if-nez v0, :cond_8

    .line 88
    return-void

    .line 90
    :cond_8
    iget-object v0, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 91
    :try_start_b
    iget-object v1, p1, Lcom/android/server/perf/monitor/TopAppMonitor$AppState;->packageName:Ljava/lang/String;

    iput-object v1, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mTopPackage:Ljava/lang/String;

    .line 92
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_b .. :try_end_10} :catchall_22

    .line 93
    iget-object v0, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mBgHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mUpdateThermalRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v0

    if-nez v0, :cond_21

    .line 94
    iget-object v0, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mBgHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mUpdateThermalRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 96
    :cond_21
    return-void

    .line 92
    :catchall_22
    move-exception v1

    :try_start_23
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_23 .. :try_end_24} :catchall_22

    throw v1
.end method

.method private synthetic lambda$onSystemReady$1(Ljava/lang/String;I)V
    .registers 6
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "state"    # I

    .line 99
    const/4 v0, 0x0

    .line 100
    .local v0, "updatState":Z
    iget-object v1, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 101
    if-nez p2, :cond_d

    .line 102
    const/4 v2, 0x1

    :try_start_7
    iput-boolean v2, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mCameraOpen:Z

    .line 103
    const/4 v0, 0x1

    goto :goto_14

    .line 108
    :catchall_b
    move-exception v2

    goto :goto_29

    .line 104
    :cond_d
    const/4 v2, 0x3

    if-ne p2, v2, :cond_14

    .line 105
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mCameraOpen:Z

    .line 106
    const/4 v0, 0x1

    .line 108
    :cond_14
    :goto_14
    monitor-exit v1
    :try_end_15
    .catchall {:try_start_7 .. :try_end_15} :catchall_b

    .line 110
    if-eqz v0, :cond_28

    iget-object v1, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mBgHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mUpdateThermalRunnable:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v1

    if-nez v1, :cond_28

    .line 111
    iget-object v1, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mBgHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mUpdateThermalRunnable:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 113
    :cond_28
    return-void

    .line 108
    :goto_29
    :try_start_29
    monitor-exit v1
    :try_end_2a
    .catchall {:try_start_29 .. :try_end_2a} :catchall_b

    throw v2
.end method

.method private mtkGameModeEnable(Lcom/android/server/perf/monitor/TopAppMonitor$AppState;)V
    .registers 6
    .param p1, "appState"    # Lcom/android/server/perf/monitor/TopAppMonitor$AppState;

    .line 205
    sget-boolean v0, Lcom/android/server/perf/TnThermalPolicyManager;->DEBUG:Z

    if-eqz v0, :cond_36

    .line 206
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mtkGameModeEnable:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p1, Lcom/android/server/perf/monitor/TopAppMonitor$AppState;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " istop:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p1, Lcom/android/server/perf/monitor/TopAppMonitor$AppState;->isTop:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " pid:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lcom/android/server/perf/monitor/TopAppMonitor$AppState;->pid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TnThermalPolicyManager"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 208
    :cond_36
    const/4 v0, 0x0

    .line 210
    .local v0, "opt":Lcom/android/server/perf/config/PerfConfig$Optimization;
    invoke-static {}, Lcom/android/server/perf/boost/TnPerfBoost;->getRequest()Lcom/android/server/perf/boost/TnPerfBoost$Request;

    move-result-object v1

    .line 211
    .local v1, "request":Lcom/android/server/perf/boost/TnPerfBoost$Request;
    iget-object v2, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mConfig:Lcom/android/server/perf/config/PerfConfig;

    iget-object v3, p1, Lcom/android/server/perf/monitor/TopAppMonitor$AppState;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/android/server/perf/config/PerfConfig;->findOptimization(Ljava/lang/String;)Lcom/android/server/perf/config/PerfConfig$Optimization;

    move-result-object v0

    .line 213
    if-eqz v0, :cond_56

    .line 214
    iget-boolean v2, p1, Lcom/android/server/perf/monitor/TopAppMonitor$AppState;->isTop:Z

    if-eqz v2, :cond_50

    .line 215
    const/4 v2, 0x1

    iget v3, p1, Lcom/android/server/perf/monitor/TopAppMonitor$AppState;->pid:I

    invoke-virtual {v1, v2, v3}, Lcom/android/server/perf/boost/TnPerfBoost$Request;->mtkGameModeEnable(II)V

    goto :goto_56

    .line 217
    :cond_50
    const/4 v2, 0x0

    iget v3, p1, Lcom/android/server/perf/monitor/TopAppMonitor$AppState;->pid:I

    invoke-virtual {v1, v2, v3}, Lcom/android/server/perf/boost/TnPerfBoost$Request;->mtkGameModeEnable(II)V

    .line 220
    :cond_56
    :goto_56
    return-void
.end method


# virtual methods
.method public onSystemReady()V
    .registers 4

    .line 78
    sget-boolean v0, Lcom/journey/system/JourneyCustomFeature;->THERMAL_POLICY_SWITCH_ENABLED:Z

    const-string v1, "TnThermalPolicyManager"

    if-nez v0, :cond_c

    .line 79
    const-string v0, "Thermal policy switch disabled!!!"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    return-void

    .line 82
    :cond_c
    const-string v0, "Thermal policy switch enabled!!!"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    iget-object v0, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mConfig:Lcom/android/server/perf/config/PerfConfig;

    if-eqz v0, :cond_42

    .line 84
    iget-object v0, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mTopAppMonitor:Lcom/android/server/perf/monitor/TopAppMonitor;

    new-instance v1, Lcom/android/server/perf/TnThermalPolicyManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/perf/TnThermalPolicyManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/perf/TnThermalPolicyManager;)V

    invoke-virtual {v0, v1}, Lcom/android/server/perf/monitor/TopAppMonitor;->addListener(Ljava/lang/Object;)V

    .line 98
    iget-object v0, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mCamStateMonitor:Lcom/android/server/perf/monitor/CameraStateMonitor;

    new-instance v1, Lcom/android/server/perf/TnThermalPolicyManager$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/server/perf/TnThermalPolicyManager$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/perf/TnThermalPolicyManager;)V

    invoke-virtual {v0, v1}, Lcom/android/server/perf/monitor/CameraStateMonitor;->addListener(Ljava/lang/Object;)V

    .line 115
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 116
    .local v0, "screenFilter":Landroid/content/IntentFilter;
    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 117
    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 118
    iget-object v1, p0, Lcom/android/server/perf/TnThermalPolicyManager;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/android/server/perf/TnThermalPolicyManager$1;

    invoke-direct {v2, p0}, Lcom/android/server/perf/TnThermalPolicyManager$1;-><init>(Lcom/android/server/perf/TnThermalPolicyManager;)V

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 137
    .end local v0    # "screenFilter":Landroid/content/IntentFilter;
    :cond_42
    return-void
.end method
