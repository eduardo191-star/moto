.class public Landroid/os/health/SystemHealthManager;
.super Ljava/lang/Object;
.source "SystemHealthManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/os/health/SystemHealthManager$PendingUidSnapshots;
    }
.end annotation


# static fields
.field private static final blacklist POWER_MONITOR_COMPARATOR:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Landroid/os/PowerMonitor;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist TAKE_UID_SNAPSHOT_TIMEOUT_MILLIS:J = 0x2710L


# instance fields
.field private final greylist-max-o mBatteryStats:Lcom/android/internal/app/IBatteryStats;

.field private final blacklist mPendingUidSnapshots:Landroid/os/health/SystemHealthManager$PendingUidSnapshots;

.field private blacklist mPowerMonitorsInfo:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/os/PowerMonitor;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mPowerMonitorsLock:Ljava/lang/Object;

.field private final blacklist mPowerStats:Landroid/os/IPowerStatsService;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmPowerMonitorsLock(Landroid/os/health/SystemHealthManager;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Landroid/os/health/SystemHealthManager;->mPowerMonitorsLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmPowerMonitorsInfo(Landroid/os/health/SystemHealthManager;Ljava/util/List;)V
    .registers 2

    iput-object p1, p0, Landroid/os/health/SystemHealthManager;->mPowerMonitorsInfo:Ljava/util/List;

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 275
    new-instance v0, Landroid/os/health/SystemHealthManager$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Landroid/os/health/SystemHealthManager$$ExternalSyntheticLambda1;-><init>()V

    .line 276
    invoke-static {v0}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object v0

    sput-object v0, Landroid/os/health/SystemHealthManager;->POWER_MONITOR_COMPARATOR:Ljava/util/Comparator;

    .line 275
    return-void
.end method

.method public constructor greylist-max-r <init>()V
    .registers 3

    .line 89
    const-string v0, "batterystats"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/app/IBatteryStats$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/internal/app/IBatteryStats;

    move-result-object v0

    .line 91
    const-string/jumbo v1, "powerstats"

    invoke-static {v1}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    .line 90
    invoke-static {v1}, Landroid/os/IPowerStatsService$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IPowerStatsService;

    move-result-object v1

    .line 89
    invoke-direct {p0, v0, v1}, Landroid/os/health/SystemHealthManager;-><init>(Lcom/android/internal/app/IBatteryStats;Landroid/os/IPowerStatsService;)V

    .line 92
    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/app/IBatteryStats;Landroid/os/IPowerStatsService;)V
    .registers 5
    .param p1, "batteryStats"    # Lcom/android/internal/app/IBatteryStats;
    .param p2, "powerStats"    # Landroid/os/IPowerStatsService;

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/os/health/SystemHealthManager;->mPowerMonitorsLock:Ljava/lang/Object;

    .line 80
    new-instance v0, Landroid/os/health/SystemHealthManager$PendingUidSnapshots;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/os/health/SystemHealthManager$PendingUidSnapshots;-><init>(Landroid/os/health/SystemHealthManager$PendingUidSnapshots-IA;)V

    iput-object v0, p0, Landroid/os/health/SystemHealthManager;->mPendingUidSnapshots:Landroid/os/health/SystemHealthManager$PendingUidSnapshots;

    .line 97
    iput-object p1, p0, Landroid/os/health/SystemHealthManager;->mBatteryStats:Lcom/android/internal/app/IBatteryStats;

    .line 98
    iput-object p2, p0, Landroid/os/health/SystemHealthManager;->mPowerStats:Landroid/os/IPowerStatsService;

    .line 99
    return-void
.end method

.method public static greylist-max-p from(Landroid/content/Context;)Landroid/os/health/SystemHealthManager;
    .registers 2
    .param p0, "context"    # Landroid/content/Context;

    .line 108
    const-string/jumbo v0, "systemhealth"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/health/SystemHealthManager;

    return-object v0
.end method

.method static synthetic blacklist lambda$getPowerMonitorReadings$2(Landroid/os/OutcomeReceiver;Ljava/lang/IllegalArgumentException;)V
    .registers 2
    .param p0, "onResult"    # Landroid/os/OutcomeReceiver;
    .param p1, "error"    # Ljava/lang/IllegalArgumentException;

    .line 295
    invoke-interface {p0, p1}, Landroid/os/OutcomeReceiver;->onError(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic blacklist lambda$getSupportedPowerMonitors$0(Ljava/util/function/Consumer;Ljava/util/List;)V
    .registers 2
    .param p0, "onResult"    # Ljava/util/function/Consumer;
    .param p1, "result"    # Ljava/util/List;

    .line 247
    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic blacklist lambda$static$1(Landroid/os/PowerMonitor;)I
    .registers 2
    .param p0, "pm"    # Landroid/os/PowerMonitor;

    .line 276
    iget v0, p0, Landroid/os/PowerMonitor;->index:I

    return v0
.end method


# virtual methods
.method public whitelist getPowerMonitorReadings(Ljava/util/List;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 14
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/os/PowerMonitor;",
            ">;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Landroid/os/PowerMonitorReadings;",
            "Ljava/lang/RuntimeException;",
            ">;)V"
        }
    .end annotation

    .line 291
    .local p1, "powerMonitors":Ljava/util/List;, "Ljava/util/List<Landroid/os/PowerMonitor;>;"
    .local p3, "onResult":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Landroid/os/PowerMonitorReadings;Ljava/lang/RuntimeException;>;"
    iget-object v0, p0, Landroid/os/health/SystemHealthManager;->mPowerStats:Landroid/os/IPowerStatsService;

    if-nez v0, :cond_1a

    .line 292
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Unsupported power monitor"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 294
    .local v0, "error":Ljava/lang/IllegalArgumentException;
    if-eqz p2, :cond_16

    .line 295
    new-instance v1, Landroid/os/health/SystemHealthManager$$ExternalSyntheticLambda2;

    invoke-direct {v1, p3, v0}, Landroid/os/health/SystemHealthManager$$ExternalSyntheticLambda2;-><init>(Landroid/os/OutcomeReceiver;Ljava/lang/IllegalArgumentException;)V

    invoke-interface {p2, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_19

    .line 297
    :cond_16
    invoke-interface {p3, v0}, Landroid/os/OutcomeReceiver;->onError(Ljava/lang/Throwable;)V

    .line 299
    :goto_19
    return-void

    .line 302
    .end local v0    # "error":Ljava/lang/IllegalArgumentException;
    :cond_1a
    nop

    .line 303
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Landroid/os/PowerMonitor;

    invoke-interface {p1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/os/PowerMonitor;

    .line 304
    .local v0, "powerMonitorsArray":[Landroid/os/PowerMonitor;
    sget-object v1, Landroid/os/health/SystemHealthManager;->POWER_MONITOR_COMPARATOR:Ljava/util/Comparator;

    invoke-static {v0, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 305
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    new-array v7, v1, [I

    .line 306
    .local v7, "indices":[I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_33
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_42

    .line 307
    aget-object v2, v0, v1

    iget v2, v2, Landroid/os/PowerMonitor;->index:I

    aput v2, v7, v1

    .line 306
    add-int/lit8 v1, v1, 0x1

    goto :goto_33

    .line 310
    .end local v1    # "i":I
    :cond_42
    :try_start_42
    iget-object v8, p0, Landroid/os/health/SystemHealthManager;->mPowerStats:Landroid/os/IPowerStatsService;

    new-instance v9, Landroid/os/health/SystemHealthManager$2;

    const/4 v3, 0x0

    move-object v1, v9

    move-object v2, p0

    move-object v4, v0

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v1 .. v6}, Landroid/os/health/SystemHealthManager$2;-><init>(Landroid/os/health/SystemHealthManager;Landroid/os/Handler;[Landroid/os/PowerMonitor;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    invoke-interface {v8, v7, v9}, Landroid/os/IPowerStatsService;->getPowerMonitorReadings([ILandroid/os/ResultReceiver;)V
    :try_end_52
    .catch Landroid/os/RemoteException; {:try_start_42 .. :try_end_52} :catch_54

    .line 340
    nop

    .line 341
    return-void

    .line 338
    :catch_54
    move-exception v1

    .line 339
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method

.method public whitelist getSupportedPowerMonitors(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 7
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/util/List<",
            "Landroid/os/PowerMonitor;",
            ">;>;)V"
        }
    .end annotation

    .line 235
    .local p2, "onResult":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/util/List<Landroid/os/PowerMonitor;>;>;"
    iget-object v0, p0, Landroid/os/health/SystemHealthManager;->mPowerMonitorsLock:Ljava/lang/Object;

    monitor-enter v0

    .line 236
    :try_start_3
    iget-object v1, p0, Landroid/os/health/SystemHealthManager;->mPowerMonitorsInfo:Ljava/util/List;

    if-eqz v1, :cond_a

    .line 237
    iget-object v1, p0, Landroid/os/health/SystemHealthManager;->mPowerMonitorsInfo:Ljava/util/List;

    .local v1, "result":Ljava/util/List;, "Ljava/util/List<Landroid/os/PowerMonitor;>;"
    goto :goto_18

    .line 238
    .end local v1    # "result":Ljava/util/List;, "Ljava/util/List<Landroid/os/PowerMonitor;>;"
    :cond_a
    iget-object v1, p0, Landroid/os/health/SystemHealthManager;->mPowerStats:Landroid/os/IPowerStatsService;

    if-nez v1, :cond_17

    .line 239
    invoke-static {}, Ljava/util/List;->of()Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Landroid/os/health/SystemHealthManager;->mPowerMonitorsInfo:Ljava/util/List;

    .line 240
    iget-object v1, p0, Landroid/os/health/SystemHealthManager;->mPowerMonitorsInfo:Ljava/util/List;

    .restart local v1    # "result":Ljava/util/List;, "Ljava/util/List<Landroid/os/PowerMonitor;>;"
    goto :goto_18

    .line 242
    .end local v1    # "result":Ljava/util/List;, "Ljava/util/List<Landroid/os/PowerMonitor;>;"
    :cond_17
    const/4 v1, 0x0

    .line 244
    .restart local v1    # "result":Ljava/util/List;, "Ljava/util/List<Landroid/os/PowerMonitor;>;"
    :goto_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_3d

    .line 245
    if-eqz v1, :cond_2a

    .line 246
    if-eqz p1, :cond_26

    .line 247
    new-instance v0, Landroid/os/health/SystemHealthManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p2, v1}, Landroid/os/health/SystemHealthManager$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/Consumer;Ljava/util/List;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_29

    .line 249
    :cond_26
    invoke-interface {p2, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 251
    :goto_29
    return-void

    .line 254
    :cond_2a
    :try_start_2a
    iget-object v0, p0, Landroid/os/health/SystemHealthManager;->mPowerStats:Landroid/os/IPowerStatsService;

    new-instance v2, Landroid/os/health/SystemHealthManager$1;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3, p1, p2}, Landroid/os/health/SystemHealthManager$1;-><init>(Landroid/os/health/SystemHealthManager;Landroid/os/Handler;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    invoke-interface {v0, v2}, Landroid/os/IPowerStatsService;->getSupportedPowerMonitors(Landroid/os/ResultReceiver;)V
    :try_end_35
    .catch Landroid/os/RemoteException; {:try_start_2a .. :try_end_35} :catch_37

    .line 272
    nop

    .line 273
    return-void

    .line 270
    :catch_37
    move-exception v0

    .line 271
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 244
    .end local v0    # "e":Landroid/os/RemoteException;
    .end local v1    # "result":Ljava/util/List;, "Ljava/util/List<Landroid/os/PowerMonitor;>;"
    :catchall_3d
    move-exception v1

    :try_start_3e
    monitor-exit v0
    :try_end_3f
    .catchall {:try_start_3e .. :try_end_3f} :catchall_3d

    throw v1
.end method

.method public whitelist takeMyUidSnapshot()Landroid/os/health/HealthStats;
    .registers 2

    .line 149
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/os/health/SystemHealthManager;->takeUidSnapshot(I)Landroid/os/health/HealthStats;

    move-result-object v0

    return-object v0
.end method

.method public whitelist takeUidSnapshot(I)Landroid/os/health/HealthStats;
    .registers 5
    .param p1, "uid"    # I

    .line 125
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/com/android/server/power/optimization/Flags;->onewayBatteryStatsService()Z

    move-result v0

    if-nez v0, :cond_17

    .line 127
    :try_start_6
    iget-object v0, p0, Landroid/os/health/SystemHealthManager;->mBatteryStats:Lcom/android/internal/app/IBatteryStats;

    invoke-interface {v0, p1}, Lcom/android/internal/app/IBatteryStats;->takeUidSnapshot(I)Landroid/os/health/HealthStatsParceler;

    move-result-object v0

    .line 128
    .local v0, "parceler":Landroid/os/health/HealthStatsParceler;
    invoke-virtual {v0}, Landroid/os/health/HealthStatsParceler;->getHealthStats()Landroid/os/health/HealthStats;

    move-result-object v1
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_10} :catch_11

    return-object v1

    .line 129
    .end local v0    # "parceler":Landroid/os/health/HealthStatsParceler;
    :catch_11
    move-exception v0

    .line 130
    .local v0, "ex":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 133
    .end local v0    # "ex":Landroid/os/RemoteException;
    :cond_17
    filled-new-array {p1}, [I

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/os/health/SystemHealthManager;->takeUidSnapshots([I)[Landroid/os/health/HealthStats;

    move-result-object v0

    .line 134
    .local v0, "result":[Landroid/os/health/HealthStats;
    if-eqz v0, :cond_29

    array-length v1, v0

    const/4 v2, 0x1

    if-lt v1, v2, :cond_29

    .line 135
    const/4 v1, 0x0

    aget-object v1, v0, v1

    return-object v1

    .line 137
    :cond_29
    const/4 v1, 0x0

    return-object v1
.end method

.method public whitelist takeUidSnapshots([I)[Landroid/os/health/HealthStats;
    .registers 8
    .param p1, "uids"    # [I

    .line 165
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/com/android/server/power/optimization/Flags;->onewayBatteryStatsService()Z

    move-result v0

    if-nez v0, :cond_24

    .line 167
    :try_start_6
    iget-object v0, p0, Landroid/os/health/SystemHealthManager;->mBatteryStats:Lcom/android/internal/app/IBatteryStats;

    invoke-interface {v0, p1}, Lcom/android/internal/app/IBatteryStats;->takeUidSnapshots([I)[Landroid/os/health/HealthStatsParceler;

    move-result-object v0

    .line 168
    .local v0, "parcelers":[Landroid/os/health/HealthStatsParceler;
    array-length v1, p1

    .line 169
    .local v1, "count":I
    new-array v2, v1, [Landroid/os/health/HealthStats;

    .line 170
    .local v2, "results":[Landroid/os/health/HealthStats;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_10
    if-ge v3, v1, :cond_1d

    .line 171
    aget-object v4, v0, v3

    invoke-virtual {v4}, Landroid/os/health/HealthStatsParceler;->getHealthStats()Landroid/os/health/HealthStats;

    move-result-object v4

    aput-object v4, v2, v3
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_1a} :catch_1e

    .line 170
    add-int/lit8 v3, v3, 0x1

    goto :goto_10

    .line 173
    .end local v3    # "i":I
    :cond_1d
    return-object v2

    .line 174
    .end local v0    # "parcelers":[Landroid/os/health/HealthStatsParceler;
    .end local v1    # "count":I
    .end local v2    # "results":[Landroid/os/health/HealthStats;
    :catch_1e
    move-exception v0

    .line 175
    .local v0, "ex":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 180
    .end local v0    # "ex":Landroid/os/RemoteException;
    :cond_24
    iget-object v0, p0, Landroid/os/health/SystemHealthManager;->mPendingUidSnapshots:Landroid/os/health/SystemHealthManager$PendingUidSnapshots;

    monitor-enter v0

    .line 181
    :try_start_27
    iget-object v1, p0, Landroid/os/health/SystemHealthManager;->mPendingUidSnapshots:Landroid/os/health/SystemHealthManager$PendingUidSnapshots;

    iget-object v1, v1, Landroid/os/health/SystemHealthManager$PendingUidSnapshots;->uids:[I

    invoke-static {v1, p1}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v1

    if-eqz v1, :cond_36

    .line 182
    iget-object v1, p0, Landroid/os/health/SystemHealthManager;->mPendingUidSnapshots:Landroid/os/health/SystemHealthManager$PendingUidSnapshots;

    iget-object v1, v1, Landroid/os/health/SystemHealthManager$PendingUidSnapshots;->resultReceiver:Landroid/os/SynchronousResultReceiver;

    .local v1, "resultReceiver":Landroid/os/SynchronousResultReceiver;
    goto :goto_52

    .line 184
    .end local v1    # "resultReceiver":Landroid/os/SynchronousResultReceiver;
    :cond_36
    iget-object v1, p0, Landroid/os/health/SystemHealthManager;->mPendingUidSnapshots:Landroid/os/health/SystemHealthManager$PendingUidSnapshots;

    array-length v2, p1

    invoke-static {p1, v2}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v2

    iput-object v2, v1, Landroid/os/health/SystemHealthManager$PendingUidSnapshots;->uids:[I

    .line 185
    iget-object v1, p0, Landroid/os/health/SystemHealthManager;->mPendingUidSnapshots:Landroid/os/health/SystemHealthManager$PendingUidSnapshots;

    new-instance v2, Landroid/os/SynchronousResultReceiver;

    const-string/jumbo v3, "takeUidSnapshots"

    invoke-direct {v2, v3}, Landroid/os/SynchronousResultReceiver;-><init>(Ljava/lang/String;)V

    move-object v3, v2

    .local v3, "resultReceiver":Landroid/os/SynchronousResultReceiver;
    iput-object v2, v1, Landroid/os/health/SystemHealthManager$PendingUidSnapshots;->resultReceiver:Landroid/os/SynchronousResultReceiver;
    :try_end_4c
    .catchall {:try_start_27 .. :try_end_4c} :catchall_bf

    .line 188
    :try_start_4c
    iget-object v1, p0, Landroid/os/health/SystemHealthManager;->mBatteryStats:Lcom/android/internal/app/IBatteryStats;

    invoke-interface {v1, p1, v3}, Lcom/android/internal/app/IBatteryStats;->takeUidSnapshotsAsync([ILandroid/os/ResultReceiver;)V
    :try_end_51
    .catch Landroid/os/RemoteException; {:try_start_4c .. :try_end_51} :catch_b9
    .catchall {:try_start_4c .. :try_end_51} :catchall_bf

    .line 191
    move-object v1, v3

    .line 193
    .end local v3    # "resultReceiver":Landroid/os/SynchronousResultReceiver;
    .restart local v1    # "resultReceiver":Landroid/os/SynchronousResultReceiver;
    :goto_52
    :try_start_52
    monitor-exit v0
    :try_end_53
    .catchall {:try_start_52 .. :try_end_53} :catchall_bf

    .line 197
    const-wide/16 v2, 0x2710

    const/4 v0, 0x0

    :try_start_56
    invoke-virtual {v1, v2, v3}, Landroid/os/SynchronousResultReceiver;->awaitResult(J)Landroid/os/SynchronousResultReceiver$Result;

    move-result-object v2
    :try_end_5a
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_56 .. :try_end_5a} :catch_9c
    .catchall {:try_start_56 .. :try_end_5a} :catchall_9a

    .line 201
    .local v2, "result":Landroid/os/SynchronousResultReceiver$Result;
    iget-object v3, p0, Landroid/os/health/SystemHealthManager;->mPendingUidSnapshots:Landroid/os/health/SystemHealthManager$PendingUidSnapshots;

    monitor-enter v3

    .line 202
    :try_start_5d
    iget-object v4, p0, Landroid/os/health/SystemHealthManager;->mPendingUidSnapshots:Landroid/os/health/SystemHealthManager$PendingUidSnapshots;

    iget-object v4, v4, Landroid/os/health/SystemHealthManager$PendingUidSnapshots;->resultReceiver:Landroid/os/SynchronousResultReceiver;

    if-ne v4, v1, :cond_6b

    .line 203
    iget-object v4, p0, Landroid/os/health/SystemHealthManager;->mPendingUidSnapshots:Landroid/os/health/SystemHealthManager$PendingUidSnapshots;

    iput-object v0, v4, Landroid/os/health/SystemHealthManager$PendingUidSnapshots;->uids:[I

    .line 204
    iget-object v4, p0, Landroid/os/health/SystemHealthManager;->mPendingUidSnapshots:Landroid/os/health/SystemHealthManager$PendingUidSnapshots;

    iput-object v0, v4, Landroid/os/health/SystemHealthManager$PendingUidSnapshots;->resultReceiver:Landroid/os/SynchronousResultReceiver;

    .line 206
    :cond_6b
    monitor-exit v3
    :try_end_6c
    .catchall {:try_start_5d .. :try_end_6c} :catchall_97

    .line 207
    nop

    .line 209
    array-length v0, p1

    new-array v0, v0, [Landroid/os/health/HealthStats;

    .line 210
    .local v0, "results":[Landroid/os/health/HealthStats;
    iget-object v3, v2, Landroid/os/SynchronousResultReceiver$Result;->bundle:Landroid/os/Bundle;

    if-eqz v3, :cond_96

    .line 211
    iget-object v3, v2, Landroid/os/SynchronousResultReceiver$Result;->bundle:Landroid/os/Bundle;

    const-string/jumbo v4, "uid_snapshots"

    const-class v5, Landroid/os/health/HealthStatsParceler;

    invoke-virtual {v3, v4, v5}, Landroid/os/Bundle;->getParcelableArray(Ljava/lang/String;Ljava/lang/Class;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Landroid/os/health/HealthStatsParceler;

    .line 213
    .local v3, "parcelers":[Landroid/os/health/HealthStatsParceler;
    if-eqz v3, :cond_96

    array-length v4, v3

    array-length v5, p1

    if-ne v4, v5, :cond_96

    .line 214
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_88
    array-length v5, v3

    if-ge v4, v5, :cond_96

    .line 215
    aget-object v5, v3, v4

    invoke-virtual {v5}, Landroid/os/health/HealthStatsParceler;->getHealthStats()Landroid/os/health/HealthStats;

    move-result-object v5

    aput-object v5, v0, v4

    .line 214
    add-int/lit8 v4, v4, 0x1

    goto :goto_88

    .line 219
    .end local v3    # "parcelers":[Landroid/os/health/HealthStatsParceler;
    .end local v4    # "i":I
    :cond_96
    return-object v0

    .line 206
    .end local v0    # "results":[Landroid/os/health/HealthStats;
    :catchall_97
    move-exception v0

    :try_start_98
    monitor-exit v3
    :try_end_99
    .catchall {:try_start_98 .. :try_end_99} :catchall_97

    throw v0

    .line 201
    .end local v2    # "result":Landroid/os/SynchronousResultReceiver$Result;
    :catchall_9a
    move-exception v2

    goto :goto_a3

    .line 198
    :catch_9c
    move-exception v2

    .line 199
    .local v2, "e":Ljava/util/concurrent/TimeoutException;
    :try_start_9d
    new-instance v3, Ljava/lang/RuntimeException;

    invoke-direct {v3, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .end local v1    # "resultReceiver":Landroid/os/SynchronousResultReceiver;
    .end local p0    # "this":Landroid/os/health/SystemHealthManager;
    .end local p1    # "uids":[I
    throw v3
    :try_end_a3
    .catchall {:try_start_9d .. :try_end_a3} :catchall_9a

    .line 201
    .end local v2    # "e":Ljava/util/concurrent/TimeoutException;
    .restart local v1    # "resultReceiver":Landroid/os/SynchronousResultReceiver;
    .restart local p0    # "this":Landroid/os/health/SystemHealthManager;
    .restart local p1    # "uids":[I
    :goto_a3
    iget-object v3, p0, Landroid/os/health/SystemHealthManager;->mPendingUidSnapshots:Landroid/os/health/SystemHealthManager$PendingUidSnapshots;

    monitor-enter v3

    .line 202
    :try_start_a6
    iget-object v4, p0, Landroid/os/health/SystemHealthManager;->mPendingUidSnapshots:Landroid/os/health/SystemHealthManager$PendingUidSnapshots;

    iget-object v4, v4, Landroid/os/health/SystemHealthManager$PendingUidSnapshots;->resultReceiver:Landroid/os/SynchronousResultReceiver;

    if-ne v4, v1, :cond_b4

    .line 203
    iget-object v4, p0, Landroid/os/health/SystemHealthManager;->mPendingUidSnapshots:Landroid/os/health/SystemHealthManager$PendingUidSnapshots;

    iput-object v0, v4, Landroid/os/health/SystemHealthManager$PendingUidSnapshots;->uids:[I

    .line 204
    iget-object v4, p0, Landroid/os/health/SystemHealthManager;->mPendingUidSnapshots:Landroid/os/health/SystemHealthManager$PendingUidSnapshots;

    iput-object v0, v4, Landroid/os/health/SystemHealthManager$PendingUidSnapshots;->resultReceiver:Landroid/os/SynchronousResultReceiver;

    .line 206
    :cond_b4
    monitor-exit v3
    :try_end_b5
    .catchall {:try_start_a6 .. :try_end_b5} :catchall_b6

    .line 207
    throw v2

    .line 206
    :catchall_b6
    move-exception v0

    :try_start_b7
    monitor-exit v3
    :try_end_b8
    .catchall {:try_start_b7 .. :try_end_b8} :catchall_b6

    throw v0

    .line 189
    .end local v1    # "resultReceiver":Landroid/os/SynchronousResultReceiver;
    .local v3, "resultReceiver":Landroid/os/SynchronousResultReceiver;
    :catch_b9
    move-exception v1

    .line 190
    .local v1, "ex":Landroid/os/RemoteException;
    :try_start_ba
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    .end local p0    # "this":Landroid/os/health/SystemHealthManager;
    .end local p1    # "uids":[I
    throw v2

    .line 193
    .end local v1    # "ex":Landroid/os/RemoteException;
    .end local v3    # "resultReceiver":Landroid/os/SynchronousResultReceiver;
    .restart local p0    # "this":Landroid/os/health/SystemHealthManager;
    .restart local p1    # "uids":[I
    :catchall_bf
    move-exception v1

    monitor-exit v0
    :try_end_c1
    .catchall {:try_start_ba .. :try_end_c1} :catchall_bf

    throw v1
.end method
