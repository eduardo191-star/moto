.class public final Lcom/android/server/cpu/CpuMonitorService;
.super Lcom/android/server/SystemService;
.source "CpuMonitorService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;,
        Lcom/android/server/cpu/CpuMonitorService$CpuMonitorBinder;,
        Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;
    }
.end annotation


# static fields
.field private static final CACHE_DURATION_MILLISECONDS:J

.field static final DEBUG:Z

.field private static final DEBUG_MONITORING_INTERVAL_MILLISECONDS:J

.field static final DEFAULT_MONITORING_INTERVAL_MILLISECONDS:J = -0x1L

.field private static final LATEST_AVAILABILITY_DURATION_MILLISECONDS:J

.field private static final NORMAL_MONITORING_INTERVAL_MILLISECONDS:J

.field static final TAG:Ljava/lang/String;


# instance fields
.field private final mAvailabilityCallbackInfosByCallbacksByCpuset:Landroid/util/SparseArrayMap;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArrayMap<",
            "Lcom/android/server/cpu/CpuMonitorInternal$CpuAvailabilityCallback;",
            "Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final mContext:Landroid/content/Context;

.field private final mCpuInfoReader:Lcom/android/server/cpu/CpuInfoReader;

.field private final mCpusetInfosByCpuset:Landroid/util/SparseArray;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mCurrentMonitoringIntervalMillis:J
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private final mDebugMonitoringIntervalMillis:J

.field private mHandler:Landroid/os/Handler;

.field private final mHandlerThread:Landroid/os/HandlerThread;

.field private final mLatestAvailabilityDurationMillis:J

.field private final mLocalService:Lcom/android/server/cpu/CpuMonitorInternal;

.field private final mLock:Ljava/lang/Object;

.field private final mMonitorCpuStats:Ljava/lang/Runnable;

.field private final mNormalMonitoringIntervalMillis:J

.field private final mShouldDebugMonitor:Z


# direct methods
.method public static synthetic $r8$lambda$5b7hWobM0wDK4hsjD37skajm2e8(Lcom/android/server/cpu/CpuMonitorService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/cpu/CpuMonitorService;->monitorCpuStats()V

    return-void
.end method

.method public static synthetic $r8$lambda$ZrAUpsL5BBUfUZsvSODNmsNBcQE(Landroid/util/IndentingPrintWriter;Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/cpu/CpuMonitorService;->lambda$doDump$0(Landroid/util/IndentingPrintWriter;Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmAvailabilityCallbackInfosByCallbacksByCpuset(Lcom/android/server/cpu/CpuMonitorService;)Landroid/util/SparseArrayMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/cpu/CpuMonitorService;->mAvailabilityCallbackInfosByCallbacksByCpuset:Landroid/util/SparseArrayMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/cpu/CpuMonitorService;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/cpu/CpuMonitorService;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/cpu/CpuMonitorService;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/cpu/CpuMonitorService;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$masyncNotifyMonitoringIntervalChangeToClient(Lcom/android/server/cpu/CpuMonitorService;Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/cpu/CpuMonitorService;->asyncNotifyMonitoringIntervalChangeToClient(Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcheckAndStopMonitoringLocked(Lcom/android/server/cpu/CpuMonitorService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/cpu/CpuMonitorService;->checkAndStopMonitoringLocked()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdoDump(Lcom/android/server/cpu/CpuMonitorService;Landroid/util/IndentingPrintWriter;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/cpu/CpuMonitorService;->doDump(Landroid/util/IndentingPrintWriter;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnewCallbackInfoLocked(Lcom/android/server/cpu/CpuMonitorService;Lcom/android/server/cpu/CpuAvailabilityMonitoringConfig;Lcom/android/server/cpu/CpuMonitorInternal$CpuAvailabilityCallback;Ljava/util/concurrent/Executor;)Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/cpu/CpuMonitorService;->newCallbackInfoLocked(Lcom/android/server/cpu/CpuAvailabilityMonitoringConfig;Lcom/android/server/cpu/CpuMonitorInternal$CpuAvailabilityCallback;Ljava/util/concurrent/Executor;)Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetCACHE_DURATION_MILLISECONDS()J
    .registers 2

    .line 0
    sget-wide v0, Lcom/android/server/cpu/CpuMonitorService;->CACHE_DURATION_MILLISECONDS:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$smcontainsCpuset(II)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/cpu/CpuMonitorService;->containsCpuset(II)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 5

    .line 59
    const-class v0, Lcom/android/server/cpu/CpuMonitorService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    .line 60
    sget-object v0, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Lcom/android/server/cpu/CpuMonitorService;->DEBUG:Z

    .line 65
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 66
    const-wide/16 v1, 0x5

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lcom/android/server/cpu/CpuMonitorService;->NORMAL_MONITORING_INTERVAL_MILLISECONDS:J

    .line 71
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lcom/android/server/cpu/CpuMonitorService;->DEBUG_MONITORING_INTERVAL_MILLISECONDS:J

    .line 78
    sget-boolean v0, Landroid/os/Build;->IS_USERDEBUG:Z

    const-wide/16 v1, 0x1e

    if-nez v0, :cond_2f

    sget-boolean v0, Landroid/os/Build;->IS_ENG:Z

    if-eqz v0, :cond_30

    :cond_2f
    goto :goto_39

    .line 79
    :cond_30
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0xa

    invoke-virtual {v0, v3, v4}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v3

    goto :goto_3f

    :goto_39
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v3

    :goto_3f
    sput-wide v3, Lcom/android/server/cpu/CpuMonitorService;->CACHE_DURATION_MILLISECONDS:J

    .line 83
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 84
    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lcom/android/server/cpu/CpuMonitorService;->LATEST_AVAILABILITY_DURATION_MILLISECONDS:J

    .line 83
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 13
    .param p1, "context"    # Landroid/content/Context;

    .line 153
    new-instance v2, Lcom/android/server/cpu/CpuInfoReader;

    invoke-direct {v2}, Lcom/android/server/cpu/CpuInfoReader;-><init>()V

    new-instance v3, Lcom/android/server/ServiceThread;

    sget-object v0, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    const/16 v1, 0xa

    const/4 v4, 0x1

    invoke-direct {v3, v0, v1, v4}, Lcom/android/server/ServiceThread;-><init>(Ljava/lang/String;IZ)V

    sget-boolean v0, Landroid/os/Build;->IS_USERDEBUG:Z

    if-nez v0, :cond_17

    sget-boolean v0, Landroid/os/Build;->IS_ENG:Z

    if-eqz v0, :cond_18

    :cond_17
    goto :goto_1a

    :cond_18
    const/4 v0, 0x0

    move v4, v0

    :goto_1a
    sget-wide v5, Lcom/android/server/cpu/CpuMonitorService;->NORMAL_MONITORING_INTERVAL_MILLISECONDS:J

    sget-wide v7, Lcom/android/server/cpu/CpuMonitorService;->DEBUG_MONITORING_INTERVAL_MILLISECONDS:J

    sget-wide v9, Lcom/android/server/cpu/CpuMonitorService;->LATEST_AVAILABILITY_DURATION_MILLISECONDS:J

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v10}, Lcom/android/server/cpu/CpuMonitorService;-><init>(Landroid/content/Context;Lcom/android/server/cpu/CpuInfoReader;Landroid/os/HandlerThread;ZJJJ)V

    .line 157
    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/server/cpu/CpuInfoReader;Landroid/os/HandlerThread;ZJJJ)V
    .registers 15
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "cpuInfoReader"    # Lcom/android/server/cpu/CpuInfoReader;
    .param p3, "handlerThread"    # Landroid/os/HandlerThread;
    .param p4, "shouldDebugMonitor"    # Z
    .param p5, "normalMonitoringIntervalMillis"    # J
    .param p7, "debugMonitoringIntervalMillis"    # J
    .param p9, "latestAvailabilityDurationMillis"    # J
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 163
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 93
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/cpu/CpuMonitorService;->mLock:Ljava/lang/Object;

    .line 99
    new-instance v0, Lcom/android/server/cpu/CpuMonitorService$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/server/cpu/CpuMonitorService$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/cpu/CpuMonitorService;)V

    iput-object v0, p0, Lcom/android/server/cpu/CpuMonitorService;->mMonitorCpuStats:Ljava/lang/Runnable;

    .line 101
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/android/server/cpu/CpuMonitorService;->mCurrentMonitoringIntervalMillis:J

    .line 105
    new-instance v0, Lcom/android/server/cpu/CpuMonitorService$1;

    invoke-direct {v0, p0}, Lcom/android/server/cpu/CpuMonitorService$1;-><init>(Lcom/android/server/cpu/CpuMonitorService;)V

    iput-object v0, p0, Lcom/android/server/cpu/CpuMonitorService;->mLocalService:Lcom/android/server/cpu/CpuMonitorInternal;

    .line 164
    iput-object p1, p0, Lcom/android/server/cpu/CpuMonitorService;->mContext:Landroid/content/Context;

    .line 165
    iput-object p3, p0, Lcom/android/server/cpu/CpuMonitorService;->mHandlerThread:Landroid/os/HandlerThread;

    .line 166
    iput-boolean p4, p0, Lcom/android/server/cpu/CpuMonitorService;->mShouldDebugMonitor:Z

    .line 167
    iput-wide p5, p0, Lcom/android/server/cpu/CpuMonitorService;->mNormalMonitoringIntervalMillis:J

    .line 168
    iput-wide p7, p0, Lcom/android/server/cpu/CpuMonitorService;->mDebugMonitoringIntervalMillis:J

    .line 169
    iput-wide p9, p0, Lcom/android/server/cpu/CpuMonitorService;->mLatestAvailabilityDurationMillis:J

    .line 170
    iput-object p2, p0, Lcom/android/server/cpu/CpuMonitorService;->mCpuInfoReader:Lcom/android/server/cpu/CpuInfoReader;

    .line 171
    new-instance v0, Landroid/util/SparseArray;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/cpu/CpuMonitorService;->mCpusetInfosByCpuset:Landroid/util/SparseArray;

    .line 172
    iget-object v0, p0, Lcom/android/server/cpu/CpuMonitorService;->mCpusetInfosByCpuset:Landroid/util/SparseArray;

    new-instance v2, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;-><init>(I)V

    invoke-virtual {v0, v3, v2}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 173
    iget-object v0, p0, Lcom/android/server/cpu/CpuMonitorService;->mCpusetInfosByCpuset:Landroid/util/SparseArray;

    new-instance v2, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;

    invoke-direct {v2, v1}, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;-><init>(I)V

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 174
    new-instance v0, Landroid/util/SparseArrayMap;

    invoke-direct {v0}, Landroid/util/SparseArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/cpu/CpuMonitorService;->mAvailabilityCallbackInfosByCallbacksByCpuset:Landroid/util/SparseArrayMap;

    .line 175
    return-void
.end method

.method private asyncNotifyCpuAvailabilityToClient(Lcom/android/server/cpu/CpuAvailabilityInfo;Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;)V
    .registers 5
    .param p1, "availabilityInfo"    # Lcom/android/server/cpu/CpuAvailabilityInfo;
    .param p2, "callbackInfo"    # Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;

    .line 334
    iget-object v0, p2, Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;->notifyCpuAvailabilityChangeRunnable:Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo$NotifyCpuAvailabilityChangeRunnable;

    invoke-virtual {v0, p1}, Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo$NotifyCpuAvailabilityChangeRunnable;->prepare(Lcom/android/server/cpu/CpuAvailabilityInfo;)V

    .line 335
    iget-object v0, p2, Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;->executor:Ljava/util/concurrent/Executor;

    if-nez v0, :cond_11

    .line 336
    iget-object v0, p0, Lcom/android/server/cpu/CpuMonitorService;->mHandler:Landroid/os/Handler;

    iget-object v1, p2, Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;->notifyCpuAvailabilityChangeRunnable:Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo$NotifyCpuAvailabilityChangeRunnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_18

    .line 338
    :cond_11
    iget-object v0, p2, Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;->executor:Ljava/util/concurrent/Executor;

    iget-object v1, p2, Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;->notifyCpuAvailabilityChangeRunnable:Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo$NotifyCpuAvailabilityChangeRunnable;

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 340
    :goto_18
    return-void
.end method

.method private asyncNotifyMonitoringIntervalChangeToClient(Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;)V
    .registers 4
    .param p1, "callbackInfo"    # Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;

    .line 325
    iget-object v0, p1, Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;->executor:Ljava/util/concurrent/Executor;

    if-nez v0, :cond_c

    .line 326
    iget-object v0, p0, Lcom/android/server/cpu/CpuMonitorService;->mHandler:Landroid/os/Handler;

    iget-object v1, p1, Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;->notifyMonitoringIntervalChangeRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_13

    .line 328
    :cond_c
    iget-object v0, p1, Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;->executor:Ljava/util/concurrent/Executor;

    iget-object v1, p1, Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;->notifyMonitoringIntervalChangeRunnable:Ljava/lang/Runnable;

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 330
    :goto_13
    return-void
.end method

.method private checkAndStopMonitoringLocked()V
    .registers 3
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 376
    invoke-direct {p0}, Lcom/android/server/cpu/CpuMonitorService;->hasClientCallbacksLocked()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 377
    return-void

    .line 379
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/cpu/CpuMonitorService;->mShouldDebugMonitor:Z

    if-eqz v0, :cond_1b

    .line 380
    sget-boolean v0, Lcom/android/server/cpu/CpuMonitorService;->DEBUG:Z

    if-eqz v0, :cond_16

    .line 381
    sget-object v0, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    const-string v1, "Switching to debug monitoring"

    invoke-static {v0, v1}, Lcom/android/server/utils/Slogf;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 383
    :cond_16
    iget-wide v0, p0, Lcom/android/server/cpu/CpuMonitorService;->mDebugMonitoringIntervalMillis:J

    iput-wide v0, p0, Lcom/android/server/cpu/CpuMonitorService;->mCurrentMonitoringIntervalMillis:J

    goto :goto_1e

    .line 385
    :cond_1b
    invoke-direct {p0}, Lcom/android/server/cpu/CpuMonitorService;->stopMonitoringCpuStatsLocked()V

    .line 387
    :goto_1e
    return-void
.end method

.method private checkClientThresholdsAndNotifyLocked(Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;)V
    .registers 9
    .param p1, "cpusetInfo"    # Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 296
    invoke-virtual {p1}, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->getPrevCpuAvailabilityPercent()I

    move-result v0

    .line 297
    .local v0, "prevAvailabilityPercent":I
    invoke-virtual {p1}, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->getLatestCpuAvailabilityInfo()Lcom/android/server/cpu/CpuAvailabilityInfo;

    move-result-object v1

    .line 298
    .local v1, "latestAvailabilityInfo":Lcom/android/server/cpu/CpuAvailabilityInfo;
    if-eqz v1, :cond_54

    if-ltz v0, :cond_54

    iget-object v2, p0, Lcom/android/server/cpu/CpuMonitorService;->mAvailabilityCallbackInfosByCallbacksByCpuset:Landroid/util/SparseArrayMap;

    iget v3, p1, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->cpuset:I

    .line 299
    invoke-virtual {v2, v3}, Landroid/util/SparseArrayMap;->numElementsForKey(I)I

    move-result v2

    if-nez v2, :cond_17

    goto :goto_54

    .line 306
    :cond_17
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_18
    iget-object v3, p0, Lcom/android/server/cpu/CpuMonitorService;->mAvailabilityCallbackInfosByCallbacksByCpuset:Landroid/util/SparseArrayMap;

    invoke-virtual {v3}, Landroid/util/SparseArrayMap;->numMaps()I

    move-result v3

    if-ge v2, v3, :cond_52

    .line 307
    const/4 v3, 0x0

    .local v3, "j":I
    :goto_21
    iget-object v4, p0, Lcom/android/server/cpu/CpuMonitorService;->mAvailabilityCallbackInfosByCallbacksByCpuset:Landroid/util/SparseArrayMap;

    invoke-virtual {v4, v2}, Landroid/util/SparseArrayMap;->numElementsForKeyAt(I)I

    move-result v4

    if-ge v3, v4, :cond_4e

    .line 309
    iget-object v4, p0, Lcom/android/server/cpu/CpuMonitorService;->mAvailabilityCallbackInfosByCallbacksByCpuset:Landroid/util/SparseArrayMap;

    .line 310
    invoke-virtual {v4, v2, v3}, Landroid/util/SparseArrayMap;->valueAt(II)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;

    .line 311
    .local v4, "callbackInfo":Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;
    iget-object v5, v4, Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;->config:Lcom/android/server/cpu/CpuAvailabilityMonitoringConfig;

    iget v5, v5, Lcom/android/server/cpu/CpuAvailabilityMonitoringConfig;->cpuset:I

    iget v6, p1, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->cpuset:I

    if-eq v5, v6, :cond_3a

    .line 312
    goto :goto_4b

    .line 314
    :cond_3a
    iget v5, v1, Lcom/android/server/cpu/CpuAvailabilityInfo;->latestAvgAvailabilityPercent:I

    iget-object v6, v4, Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;->config:Lcom/android/server/cpu/CpuAvailabilityMonitoringConfig;

    .line 316
    invoke-virtual {v6}, Lcom/android/server/cpu/CpuAvailabilityMonitoringConfig;->getThresholds()Landroid/util/IntArray;

    move-result-object v6

    .line 314
    invoke-static {v0, v5, v6}, Lcom/android/server/cpu/CpuMonitorService;->didCrossAnyThreshold(IILandroid/util/IntArray;)Z

    move-result v5

    if-eqz v5, :cond_4b

    .line 317
    invoke-direct {p0, v1, v4}, Lcom/android/server/cpu/CpuMonitorService;->asyncNotifyCpuAvailabilityToClient(Lcom/android/server/cpu/CpuAvailabilityInfo;Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;)V

    .line 308
    .end local v4    # "callbackInfo":Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;
    :cond_4b
    :goto_4b
    add-int/lit8 v3, v3, 0x1

    goto :goto_21

    .line 307
    :cond_4e
    nop

    .line 306
    .end local v3    # "j":I
    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    :cond_52
    nop

    .line 321
    .end local v2    # "i":I
    return-void

    .line 304
    :cond_54
    :goto_54
    return-void
.end method

.method private static containsCpuset(II)Z
    .registers 6
    .param p0, "cpusetCategories"    # I
    .param p1, "expectedCpuset"    # I

    .line 412
    const/4 v0, 0x1

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_24

    .line 418
    sget-object v0, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "Provided invalid expectedCpuset %d"

    invoke-static {v0, v3, v2}, Lcom/android/server/utils/Slogf;->wtf(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 420
    return v1

    .line 416
    :pswitch_15
    and-int/lit8 v2, p0, 0x2

    if-eqz v2, :cond_1a

    goto :goto_1b

    :cond_1a
    move v0, v1

    :goto_1b
    return v0

    .line 414
    :pswitch_1c
    and-int/lit8 v2, p0, 0x1

    if-eqz v2, :cond_21

    goto :goto_22

    :cond_21
    move v0, v1

    :goto_22
    return v0

    nop

    :pswitch_data_24
    .packed-switch 0x1
        :pswitch_1c
        :pswitch_15
    .end packed-switch
.end method

.method private static didCrossAnyThreshold(IILandroid/util/IntArray;)Z
    .registers 7
    .param p0, "prevAvailabilityPercent"    # I
    .param p1, "curAvailabilityPercent"    # I
    .param p2, "thresholds"    # Landroid/util/IntArray;

    .line 425
    const/4 v0, 0x0

    if-ne p0, p1, :cond_4

    .line 426
    return v0

    .line 428
    :cond_4
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_5
    invoke-virtual {p2}, Landroid/util/IntArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1d

    .line 429
    invoke-virtual {p2, v1}, Landroid/util/IntArray;->get(I)I

    move-result v2

    .line 437
    .local v2, "threshold":I
    const/4 v3, 0x1

    if-ge p0, v2, :cond_15

    if-lt p1, v2, :cond_15

    .line 438
    return v3

    .line 440
    :cond_15
    if-lt p0, v2, :cond_1a

    if-ge p1, v2, :cond_1a

    .line 441
    return v3

    .line 428
    .end local v2    # "threshold":I
    :cond_1a
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_1d
    nop

    .line 444
    .end local v1    # "i":I
    return v0
.end method

.method private doDump(Landroid/util/IndentingPrintWriter;)V
    .registers 6
    .param p1, "writer"    # Landroid/util/IndentingPrintWriter;

    .line 211
    const-string v0, "*%s*\n"

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/util/IndentingPrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 212
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 213
    iget-object v0, p0, Lcom/android/server/cpu/CpuMonitorService;->mCpuInfoReader:Lcom/android/server/cpu/CpuInfoReader;

    invoke-virtual {v0, p1}, Lcom/android/server/cpu/CpuInfoReader;->dump(Landroid/util/IndentingPrintWriter;)V

    .line 214
    const-string/jumbo v0, "mShouldDebugMonitor = %s\n"

    iget-boolean v1, p0, Lcom/android/server/cpu/CpuMonitorService;->mShouldDebugMonitor:Z

    if-eqz v1, :cond_23

    const-string v1, "Yes"

    goto :goto_25

    :cond_23
    const-string v1, "No"

    :goto_25
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/util/IndentingPrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 215
    const-string/jumbo v0, "mNormalMonitoringIntervalMillis = %d\n"

    iget-wide v1, p0, Lcom/android/server/cpu/CpuMonitorService;->mNormalMonitoringIntervalMillis:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/util/IndentingPrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 216
    const-string/jumbo v0, "mDebugMonitoringIntervalMillis = %d\n"

    iget-wide v1, p0, Lcom/android/server/cpu/CpuMonitorService;->mDebugMonitoringIntervalMillis:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/util/IndentingPrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 217
    const-string/jumbo v0, "mLatestAvailabilityDurationMillis = %d\n"

    iget-wide v1, p0, Lcom/android/server/cpu/CpuMonitorService;->mLatestAvailabilityDurationMillis:J

    .line 218
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 217
    invoke-virtual {p1, v0, v1}, Landroid/util/IndentingPrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 219
    iget-object v0, p0, Lcom/android/server/cpu/CpuMonitorService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 220
    :try_start_5f
    const-string/jumbo v1, "mCurrentMonitoringIntervalMillis = %d\n"

    iget-wide v2, p0, Lcom/android/server/cpu/CpuMonitorService;->mCurrentMonitoringIntervalMillis:J

    .line 221
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 220
    invoke-virtual {p1, v1, v2}, Landroid/util/IndentingPrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 222
    invoke-direct {p0}, Lcom/android/server/cpu/CpuMonitorService;->hasClientCallbacksLocked()Z

    move-result v1

    if-eqz v1, :cond_8d

    .line 223
    const-string v1, "CPU availability change callbacks:"

    invoke-virtual {p1, v1}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 224
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 225
    iget-object v1, p0, Lcom/android/server/cpu/CpuMonitorService;->mAvailabilityCallbackInfosByCallbacksByCpuset:Landroid/util/SparseArrayMap;

    new-instance v2, Lcom/android/server/cpu/CpuMonitorService$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1}, Lcom/android/server/cpu/CpuMonitorService$$ExternalSyntheticLambda0;-><init>(Landroid/util/IndentingPrintWriter;)V

    invoke-virtual {v1, v2}, Landroid/util/SparseArrayMap;->forEach(Ljava/util/function/Consumer;)V

    .line 227
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    goto :goto_8d

    .line 237
    :catchall_8b
    move-exception v1

    goto :goto_c1

    .line 229
    :cond_8d
    :goto_8d
    iget-object v1, p0, Lcom/android/server/cpu/CpuMonitorService;->mCpusetInfosByCpuset:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-lez v1, :cond_bc

    .line 230
    const-string v1, "Cpuset infos:"

    invoke-virtual {p1, v1}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 231
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 232
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_9e
    iget-object v2, p0, Lcom/android/server/cpu/CpuMonitorService;->mCpusetInfosByCpuset:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_b8

    .line 233
    const-string v2, "%s\n"

    iget-object v3, p0, Lcom/android/server/cpu/CpuMonitorService;->mCpusetInfosByCpuset:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p1, v2, v3}, Landroid/util/IndentingPrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 232
    add-int/lit8 v1, v1, 0x1

    goto :goto_9e

    :cond_b8
    nop

    .line 235
    .end local v1    # "i":I
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 237
    :cond_bc
    monitor-exit v0
    :try_end_bd
    .catchall {:try_start_5f .. :try_end_bd} :catchall_8b

    .line 238
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 239
    return-void

    .line 237
    :goto_c1
    :try_start_c1
    monitor-exit v0
    :try_end_c2
    .catchall {:try_start_c1 .. :try_end_c2} :catchall_8b

    throw v1
.end method

.method private hasClientCallbacksLocked()Z
    .registers 3
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 391
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget-object v1, p0, Lcom/android/server/cpu/CpuMonitorService;->mAvailabilityCallbackInfosByCallbacksByCpuset:Landroid/util/SparseArrayMap;

    invoke-virtual {v1}, Landroid/util/SparseArrayMap;->numMaps()I

    move-result v1

    if-ge v0, v1, :cond_16

    .line 392
    iget-object v1, p0, Lcom/android/server/cpu/CpuMonitorService;->mAvailabilityCallbackInfosByCallbacksByCpuset:Landroid/util/SparseArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/SparseArrayMap;->numElementsForKeyAt(I)I

    move-result v1

    if-lez v1, :cond_13

    .line 393
    const/4 v1, 0x1

    return v1

    .line 391
    :cond_13
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_16
    nop

    .line 396
    .end local v0    # "i":I
    const/4 v0, 0x0

    return v0
.end method

.method private static synthetic lambda$doDump$0(Landroid/util/IndentingPrintWriter;Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;)V
    .registers 4
    .param p0, "writer"    # Landroid/util/IndentingPrintWriter;
    .param p1, "callbackInfo"    # Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;

    .line 226
    const-string v0, "%s\n"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/util/IndentingPrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    return-void
.end method

.method private monitorCpuStats()V
    .registers 9

    .line 242
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 247
    .local v0, "uptimeMillis":J
    iget-object v2, p0, Lcom/android/server/cpu/CpuMonitorService;->mHandler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/android/server/cpu/CpuMonitorService;->mMonitorCpuStats:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 248
    iget-object v2, p0, Lcom/android/server/cpu/CpuMonitorService;->mCpuInfoReader:Lcom/android/server/cpu/CpuInfoReader;

    invoke-virtual {v2}, Lcom/android/server/cpu/CpuInfoReader;->readCpuInfos()Landroid/util/SparseArray;

    move-result-object v2

    .line 249
    .local v2, "cpuInfosByCoreId":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$CpuInfo;>;"
    if-nez v2, :cond_25

    .line 252
    sget-object v3, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    const-string v4, "Failed to read CPU info from device"

    invoke-static {v3, v4}, Lcom/android/server/utils/Slogf;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 253
    iget-object v3, p0, Lcom/android/server/cpu/CpuMonitorService;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 254
    :try_start_1d
    invoke-direct {p0}, Lcom/android/server/cpu/CpuMonitorService;->stopMonitoringCpuStatsLocked()V

    .line 255
    monitor-exit v3

    .line 258
    return-void

    .line 255
    :catchall_22
    move-exception v4

    monitor-exit v3
    :try_end_24
    .catchall {:try_start_1d .. :try_end_24} :catchall_22

    throw v4

    .line 261
    :cond_25
    iget-object v3, p0, Lcom/android/server/cpu/CpuMonitorService;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 263
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_29
    :try_start_29
    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v5

    if-ge v4, v5, :cond_52

    .line 264
    invoke-virtual {v2, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/cpu/CpuInfoReader$CpuInfo;

    .line 265
    .local v5, "cpuInfo":Lcom/android/server/cpu/CpuInfoReader$CpuInfo;
    const/4 v6, 0x0

    .local v6, "j":I
    :goto_36
    iget-object v7, p0, Lcom/android/server/cpu/CpuMonitorService;->mCpusetInfosByCpuset:Landroid/util/SparseArray;

    invoke-virtual {v7}, Landroid/util/SparseArray;->size()I

    move-result v7

    if-ge v6, v7, :cond_4e

    .line 266
    iget-object v7, p0, Lcom/android/server/cpu/CpuMonitorService;->mCpusetInfosByCpuset:Landroid/util/SparseArray;

    invoke-virtual {v7, v6}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;

    invoke-virtual {v7, v0, v1, v5}, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->appendCpuInfo(JLcom/android/server/cpu/CpuInfoReader$CpuInfo;)V

    .line 265
    add-int/lit8 v6, v6, 0x1

    goto :goto_36

    .line 291
    .end local v4    # "i":I
    .end local v5    # "cpuInfo":Lcom/android/server/cpu/CpuInfoReader$CpuInfo;
    .end local v6    # "j":I
    :catchall_4c
    move-exception v4

    goto :goto_92

    .line 265
    .restart local v4    # "i":I
    .restart local v5    # "cpuInfo":Lcom/android/server/cpu/CpuInfoReader$CpuInfo;
    .restart local v6    # "j":I
    :cond_4e
    nop

    .line 263
    .end local v5    # "cpuInfo":Lcom/android/server/cpu/CpuInfoReader$CpuInfo;
    .end local v6    # "j":I
    add-int/lit8 v4, v4, 0x1

    goto :goto_29

    :cond_52
    nop

    .line 272
    .end local v4    # "i":I
    const/4 v4, 0x0

    .restart local v4    # "i":I
    :goto_54
    iget-object v5, p0, Lcom/android/server/cpu/CpuMonitorService;->mCpusetInfosByCpuset:Landroid/util/SparseArray;

    invoke-virtual {v5}, Landroid/util/SparseArray;->size()I

    move-result v5

    if-ge v4, v5, :cond_6f

    .line 273
    iget-object v5, p0, Lcom/android/server/cpu/CpuMonitorService;->mCpusetInfosByCpuset:Landroid/util/SparseArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;

    .line 274
    .local v5, "cpusetInfo":Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;
    iget-wide v6, p0, Lcom/android/server/cpu/CpuMonitorService;->mLatestAvailabilityDurationMillis:J

    invoke-virtual {v5, v0, v1, v6, v7}, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->populateLatestCpuAvailabilityInfo(JJ)V

    .line 276
    invoke-direct {p0, v5}, Lcom/android/server/cpu/CpuMonitorService;->checkClientThresholdsAndNotifyLocked(Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;)V

    .line 272
    .end local v5    # "cpusetInfo":Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;
    add-int/lit8 v4, v4, 0x1

    goto :goto_54

    :cond_6f
    nop

    .line 284
    .end local v4    # "i":I
    iget-wide v4, p0, Lcom/android/server/cpu/CpuMonitorService;->mCurrentMonitoringIntervalMillis:J

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-lez v4, :cond_8d

    .line 285
    invoke-direct {p0}, Lcom/android/server/cpu/CpuMonitorService;->hasClientCallbacksLocked()Z

    move-result v4

    if-nez v4, :cond_82

    iget-boolean v4, p0, Lcom/android/server/cpu/CpuMonitorService;->mShouldDebugMonitor:Z

    if-eqz v4, :cond_8d

    .line 286
    :cond_82
    iget-object v4, p0, Lcom/android/server/cpu/CpuMonitorService;->mHandler:Landroid/os/Handler;

    iget-object v5, p0, Lcom/android/server/cpu/CpuMonitorService;->mMonitorCpuStats:Ljava/lang/Runnable;

    iget-wide v6, p0, Lcom/android/server/cpu/CpuMonitorService;->mCurrentMonitoringIntervalMillis:J

    add-long/2addr v6, v0

    invoke-virtual {v4, v5, v6, v7}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    goto :goto_90

    .line 289
    :cond_8d
    invoke-direct {p0}, Lcom/android/server/cpu/CpuMonitorService;->stopMonitoringCpuStatsLocked()V

    .line 291
    :goto_90
    monitor-exit v3

    .line 292
    return-void

    .line 291
    :goto_92
    monitor-exit v3
    :try_end_93
    .catchall {:try_start_29 .. :try_end_93} :catchall_4c

    throw v4
.end method

.method private newCallbackInfoLocked(Lcom/android/server/cpu/CpuAvailabilityMonitoringConfig;Lcom/android/server/cpu/CpuMonitorInternal$CpuAvailabilityCallback;Ljava/util/concurrent/Executor;)Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;
    .registers 11
    .param p1, "config"    # Lcom/android/server/cpu/CpuAvailabilityMonitoringConfig;
    .param p2, "callback"    # Lcom/android/server/cpu/CpuMonitorInternal$CpuAvailabilityCallback;
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 346
    new-instance v0, Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;-><init>(Lcom/android/server/cpu/CpuMonitorService;Lcom/android/server/cpu/CpuAvailabilityMonitoringConfig;Lcom/android/server/cpu/CpuMonitorInternal$CpuAvailabilityCallback;Ljava/util/concurrent/Executor;)V

    .line 348
    .local v0, "callbackInfo":Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;
    iget-object v1, v0, Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;->config:Lcom/android/server/cpu/CpuAvailabilityMonitoringConfig;

    iget v1, v1, Lcom/android/server/cpu/CpuAvailabilityMonitoringConfig;->cpuset:I

    invoke-static {v1}, Lcom/android/server/cpu/CpuAvailabilityMonitoringConfig;->toCpusetString(I)Ljava/lang/String;

    move-result-object v1

    .line 350
    .local v1, "cpusetStr":Ljava/lang/String;
    iget-object v2, p0, Lcom/android/server/cpu/CpuMonitorService;->mCpusetInfosByCpuset:Landroid/util/SparseArray;

    iget-object v3, v0, Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;->config:Lcom/android/server/cpu/CpuAvailabilityMonitoringConfig;

    iget v3, v3, Lcom/android/server/cpu/CpuAvailabilityMonitoringConfig;->cpuset:I

    invoke-virtual {v2, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;

    .line 351
    .local v2, "cpusetInfo":Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;
    if-eqz v2, :cond_1d

    const/4 v3, 0x1

    goto :goto_1e

    :cond_1d
    const/4 v3, 0x0

    :goto_1e
    const-string v4, "Missing cpuset info for cpuset %s"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lcom/android/internal/util/Preconditions;->checkState(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 353
    invoke-direct {p0}, Lcom/android/server/cpu/CpuMonitorService;->hasClientCallbacksLocked()Z

    move-result v3

    .line 354
    .local v3, "hasExistingClientCallbacks":Z
    iget-object v4, p0, Lcom/android/server/cpu/CpuMonitorService;->mAvailabilityCallbackInfosByCallbacksByCpuset:Landroid/util/SparseArrayMap;

    iget-object v5, v0, Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;->config:Lcom/android/server/cpu/CpuAvailabilityMonitoringConfig;

    iget v5, v5, Lcom/android/server/cpu/CpuAvailabilityMonitoringConfig;->cpuset:I

    iget-object v6, v0, Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;->callback:Lcom/android/server/cpu/CpuMonitorInternal$CpuAvailabilityCallback;

    invoke-virtual {v4, v5, v6, v0}, Landroid/util/SparseArrayMap;->add(ILjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 356
    sget-boolean v4, Lcom/android/server/cpu/CpuMonitorService;->DEBUG:Z

    if-eqz v4, :cond_45

    .line 357
    sget-object v4, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    const-string v5, "Added a CPU availability callback: %s"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v4, v5, v6}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 359
    :cond_45
    invoke-virtual {v2}, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->getLatestCpuAvailabilityInfo()Lcom/android/server/cpu/CpuAvailabilityInfo;

    move-result-object v4

    .line 360
    .local v4, "latestInfo":Lcom/android/server/cpu/CpuAvailabilityInfo;
    if-eqz v4, :cond_4e

    .line 361
    invoke-direct {p0, v4, v0}, Lcom/android/server/cpu/CpuMonitorService;->asyncNotifyCpuAvailabilityToClient(Lcom/android/server/cpu/CpuAvailabilityInfo;Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;)V

    .line 363
    :cond_4e
    if-eqz v3, :cond_5b

    iget-object v5, p0, Lcom/android/server/cpu/CpuMonitorService;->mHandler:Landroid/os/Handler;

    iget-object v6, p0, Lcom/android/server/cpu/CpuMonitorService;->mMonitorCpuStats:Ljava/lang/Runnable;

    invoke-virtual {v5, v6}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v5

    if-eqz v5, :cond_5b

    .line 364
    return-object v0

    .line 368
    :cond_5b
    iget-object v5, p0, Lcom/android/server/cpu/CpuMonitorService;->mHandler:Landroid/os/Handler;

    iget-object v6, p0, Lcom/android/server/cpu/CpuMonitorService;->mMonitorCpuStats:Ljava/lang/Runnable;

    invoke-virtual {v5, v6}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 369
    iget-wide v5, p0, Lcom/android/server/cpu/CpuMonitorService;->mNormalMonitoringIntervalMillis:J

    iput-wide v5, p0, Lcom/android/server/cpu/CpuMonitorService;->mCurrentMonitoringIntervalMillis:J

    .line 370
    iget-object v5, p0, Lcom/android/server/cpu/CpuMonitorService;->mHandler:Landroid/os/Handler;

    iget-object v6, p0, Lcom/android/server/cpu/CpuMonitorService;->mMonitorCpuStats:Ljava/lang/Runnable;

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 371
    return-object v0
.end method

.method private stopMonitoringCpuStatsLocked()V
    .registers 3
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 401
    iget-object v0, p0, Lcom/android/server/cpu/CpuMonitorService;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/server/cpu/CpuMonitorService;->mMonitorCpuStats:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 402
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/android/server/cpu/CpuMonitorService;->mCurrentMonitoringIntervalMillis:J

    .line 405
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_c
    iget-object v1, p0, Lcom/android/server/cpu/CpuMonitorService;->mCpusetInfosByCpuset:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_22

    .line 406
    iget-object v1, p0, Lcom/android/server/cpu/CpuMonitorService;->mCpusetInfosByCpuset:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;

    invoke-virtual {v1}, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->clear()V

    .line 405
    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_22
    nop

    .line 408
    .end local v0    # "i":I
    return-void
.end method


# virtual methods
.method getCurrentMonitoringIntervalMillis()J
    .registers 4
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 205
    iget-object v0, p0, Lcom/android/server/cpu/CpuMonitorService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 206
    :try_start_3
    iget-wide v1, p0, Lcom/android/server/cpu/CpuMonitorService;->mCurrentMonitoringIntervalMillis:J

    monitor-exit v0

    return-wide v1

    .line 207
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public onStart()V
    .registers 5

    .line 181
    iget-object v0, p0, Lcom/android/server/cpu/CpuMonitorService;->mCpuInfoReader:Lcom/android/server/cpu/CpuInfoReader;

    invoke-virtual {v0}, Lcom/android/server/cpu/CpuInfoReader;->init()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/android/server/cpu/CpuMonitorService;->mCpuInfoReader:Lcom/android/server/cpu/CpuInfoReader;

    invoke-virtual {v0}, Lcom/android/server/cpu/CpuInfoReader;->readCpuInfos()Landroid/util/SparseArray;

    move-result-object v0

    if-nez v0, :cond_11

    :cond_10
    goto :goto_6a

    .line 188
    :cond_11
    iget-object v0, p0, Lcom/android/server/cpu/CpuMonitorService;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 189
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/server/cpu/CpuMonitorService;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/server/cpu/CpuMonitorService;->mHandler:Landroid/os/Handler;

    .line 190
    const-class v0, Lcom/android/server/cpu/CpuMonitorInternal;

    iget-object v1, p0, Lcom/android/server/cpu/CpuMonitorService;->mLocalService:Lcom/android/server/cpu/CpuMonitorInternal;

    invoke-virtual {p0, v0, v1}, Lcom/android/server/SystemService;->publishLocalService(Ljava/lang/Class;Ljava/lang/Object;)V

    .line 191
    const-string v0, "cpu_monitor"

    new-instance v1, Lcom/android/server/cpu/CpuMonitorService$CpuMonitorBinder;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/android/server/cpu/CpuMonitorService$CpuMonitorBinder;-><init>(Lcom/android/server/cpu/CpuMonitorService;Lcom/android/server/cpu/CpuMonitorService$CpuMonitorBinder-IA;)V

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;ZI)V

    .line 193
    invoke-static {}, Lcom/android/server/Watchdog;->getInstance()Lcom/android/server/Watchdog;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/cpu/CpuMonitorService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Lcom/android/server/Watchdog;->addThread(Landroid/os/Handler;)V

    .line 194
    iget-object v0, p0, Lcom/android/server/cpu/CpuMonitorService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 195
    :try_start_43
    iget-boolean v1, p0, Lcom/android/server/cpu/CpuMonitorService;->mShouldDebugMonitor:Z

    if-eqz v1, :cond_66

    iget-object v1, p0, Lcom/android/server/cpu/CpuMonitorService;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/server/cpu/CpuMonitorService;->mMonitorCpuStats:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v1

    if-nez v1, :cond_66

    .line 196
    iget-wide v1, p0, Lcom/android/server/cpu/CpuMonitorService;->mDebugMonitoringIntervalMillis:J

    iput-wide v1, p0, Lcom/android/server/cpu/CpuMonitorService;->mCurrentMonitoringIntervalMillis:J

    .line 197
    sget-object v1, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    const-string v2, "Starting debug monitoring"

    invoke-static {v1, v2}, Lcom/android/server/utils/Slogf;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    iget-object v1, p0, Lcom/android/server/cpu/CpuMonitorService;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/server/cpu/CpuMonitorService;->mMonitorCpuStats:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_66

    .line 200
    :catchall_64
    move-exception v1

    goto :goto_68

    :cond_66
    :goto_66
    monitor-exit v0

    .line 201
    return-void

    .line 200
    :goto_68
    monitor-exit v0
    :try_end_69
    .catchall {:try_start_43 .. :try_end_69} :catchall_64

    throw v1

    .line 182
    :goto_6a
    sget-object v0, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    const-string v1, "Failed to initialize CPU info reader. This happens when the CPU frequency stats are not available or the sysfs interface has changed in the Kernel. Cannot monitor CPU without these stats. Terminating CPU monitor service"

    invoke-static {v0, v1}, Lcom/android/server/utils/Slogf;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    return-void
.end method
