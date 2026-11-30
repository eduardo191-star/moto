.class public Lcom/android/server/am/AppProfiler;
.super Ljava/lang/Object;
.source "AppProfiler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/am/AppProfiler$RecordPssRunnable;,
        Lcom/android/server/am/AppProfiler$BgHandler;,
        Lcom/android/server/am/AppProfiler$CachedAppsWatermarkData;,
        Lcom/android/server/am/AppProfiler$ProfileData;,
        Lcom/android/server/am/AppProfiler$CpuBinder;,
        Lcom/android/server/am/AppProfiler$ProcessCpuThread;
    }
.end annotation


# static fields
.field private static final ACTION_HEAP_DUMP_FINISHED:Ljava/lang/String; = "com.android.internal.intent.action.HEAP_DUMP_FINISHED"

.field static final ACTIVITY_START_PSS_DEFER_CONFIG:Ljava/lang/String; = "activity_start_pss_defer"

.field static final BATTERY_STATS_TIME:J = 0x1b7740L

.field private static final EXTRA_HEAP_DUMP_IS_USER_INITIATED:Ljava/lang/String; = "com.android.internal.extra.heap_dump.IS_USER_INITIATED"

.field private static final EXTRA_HEAP_DUMP_PROCESS_NAME:Ljava/lang/String; = "com.android.internal.extra.heap_dump.PROCESS_NAME"

.field private static final EXTRA_HEAP_DUMP_REPORT_PACKAGE:Ljava/lang/String; = "com.android.internal.extra.heap_dump.REPORT_PACKAGE"

.field private static final EXTRA_HEAP_DUMP_SIZE_BYTES:Ljava/lang/String; = "com.android.internal.extra.heap_dump.SIZE_BYTES"

.field static final MONITOR_CPU_MAX_TIME:J = 0xfffffffL

.field static final MONITOR_CPU_MIN_TIME:J = 0x1388L

.field static final MONITOR_CPU_USAGE:Z = true

.field static final MONITOR_THREAD_CPU_USAGE:Z = false

.field private static final TAG:Ljava/lang/String; = "ActivityManager"

.field static final TAG_OOM_ADJ:Ljava/lang/String;

.field static final TAG_PSS:Ljava/lang/String;

.field static final TAG_RSS:Ljava/lang/String;


# instance fields
.field private final mActivityStartingNesting:Ljava/util/concurrent/atomic/AtomicInteger;

.field private mAllowLowerMemLevel:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation
.end field

.field private mAppAgentMap:Ljava/util/Map;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mBgHandler:Landroid/os/Handler;

.field final mCachedAppsWatermarkData:Lcom/android/server/am/AppProfiler$CachedAppsWatermarkData;

.field private mFullPssOrRssPending:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation
.end field

.field mHasHomeProcess:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation
.end field

.field mHasPreviousProcess:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation
.end field

.field private final mLastCpuTime:Ljava/util/concurrent/atomic/AtomicLong;

.field private mLastFullPssTime:J
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation
.end field

.field private mLastMemUsageReportTime:J
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation
.end field

.field private mLastMemoryLevel:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation
.end field

.field private mLastNumProcesses:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation
.end field

.field private volatile mLastWriteTime:J

.field private final mLowMemDetector:Lcom/android/server/am/LowMemDetector;

.field private mLowRamStartTime:J
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProcLock"
        }
    .end annotation
.end field

.field private mLowRamTimeSinceLastIdle:J
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProcLock"
        }
    .end annotation
.end field

.field private mMemFactorOverride:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation
.end field

.field private mMemWatchDumpPid:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation
.end field

.field private mMemWatchDumpProcName:Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation
.end field

.field private mMemWatchDumpUid:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation
.end field

.field private mMemWatchDumpUri:Landroid/net/Uri;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation
.end field

.field private mMemWatchIsUserInitiated:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation
.end field

.field private final mMemWatchProcesses:Lcom/android/internal/app/ProcessMap;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/internal/app/ProcessMap<",
            "Landroid/util/Pair<",
            "Ljava/lang/Long;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mPendingPssOrRssProfiles:Ljava/util/ArrayList;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/server/am/ProcessProfileRecord;",
            ">;"
        }
    .end annotation
.end field

.field final mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

.field private final mProcessCpuInitLatch:Ljava/util/concurrent/CountDownLatch;

.field private final mProcessCpuMutexFree:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mProcessCpuThread:Ljava/lang/Thread;

.field private final mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

.field private final mProcessesToGc:Ljava/util/ArrayList;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/server/am/ProcessRecord;",
            ">;"
        }
    .end annotation
.end field

.field private final mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation
.end field

.field private mProfileType:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation
.end field

.field final mProfilerLock:Ljava/lang/Object;

.field private volatile mPssDeferralTime:J

.field private final mPssDelayConfigListener:Landroid/provider/DeviceConfig$OnPropertiesChangedListener;

.field private final mService:Lcom/android/server/am/ActivityManagerService;

.field private volatile mTestPssOrRssMode:Z


# direct methods
.method public static synthetic $r8$lambda$5OBAsIN8AUD6oXr1UL23SzYui-A(Lcom/android/internal/os/ProcessCpuTracker$Stats;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/am/AppProfiler;->lambda$reportMemUsage$5(Lcom/android/internal/os/ProcessCpuTracker$Stats;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Mu4Mmv7nLKTnNFWY9SGxNTlQQHE(Lcom/android/internal/os/ProcessCpuTracker$Stats;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/am/AppProfiler;->lambda$collectRssInBackground$1(Lcom/android/internal/os/ProcessCpuTracker$Stats;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$O0KXijwG7-p0M_PB8ZuTBcOSGho(Lcom/android/server/am/ProcessRecord;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/am/AppProfiler;->lambda$updateLowMemStateLSP$3(Lcom/android/server/am/ProcessRecord;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Z9mDQXO9b6I541heYJg3Dye-gv4(Lcom/android/server/am/AppProfiler;Lcom/android/server/am/ProcessRecord;Ljava/util/ArrayList;JLcom/android/server/am/ProcessRecord;)V
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/server/am/AppProfiler;->lambda$doLowMemReportIfNeededLocked$4(Lcom/android/server/am/ProcessRecord;Ljava/util/ArrayList;JLcom/android/server/am/ProcessRecord;)V

    return-void
.end method

.method public static synthetic $r8$lambda$aB4rfrc1k-58zrhIodLdNJI2deY(Lcom/android/server/am/AppProfiler;ZZJLcom/android/server/am/ProcessRecord;)V
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/server/am/AppProfiler;->lambda$requestPssAllProcsLPr$2(ZZJLcom/android/server/am/ProcessRecord;)V

    return-void
.end method

.method public static synthetic $r8$lambda$bWbwHOlSw54MLlfLuHPQWGs2h6Y(Lcom/android/internal/os/ProcessCpuTracker$Stats;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/am/AppProfiler;->lambda$collectPssInBackground$0(Lcom/android/internal/os/ProcessCpuTracker$Stats;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$hjeAJXDhcV6uScFkM6n_Owtv5tE(Ljava/util/function/Predicate;Lcom/android/internal/os/ProcessCpuTracker$Stats;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/am/AppProfiler;->lambda$getCpuStats$6(Ljava/util/function/Predicate;Lcom/android/internal/os/ProcessCpuTracker$Stats;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastCpuTime(Lcom/android/server/am/AppProfiler;)Ljava/util/concurrent/atomic/AtomicLong;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/am/AppProfiler;->mLastCpuTime:Ljava/util/concurrent/atomic/AtomicLong;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastWriteTime(Lcom/android/server/am/AppProfiler;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Lcom/android/server/am/AppProfiler;->mLastWriteTime:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmProcessCpuInitLatch(Lcom/android/server/am/AppProfiler;)Ljava/util/concurrent/CountDownLatch;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/am/AppProfiler;->mProcessCpuInitLatch:Ljava/util/concurrent/CountDownLatch;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmProcessCpuMutexFree(Lcom/android/server/am/AppProfiler;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/am/AppProfiler;->mProcessCpuMutexFree:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmProcessCpuTracker(Lcom/android/server/am/AppProfiler;)Lcom/android/internal/os/ProcessCpuTracker;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPssDeferralTime(Lcom/android/server/am/AppProfiler;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Lcom/android/server/am/AppProfiler;->mPssDeferralTime:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmService(Lcom/android/server/am/AppProfiler;)Lcom/android/server/am/ActivityManagerService;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmPssDeferralTime(Lcom/android/server/am/AppProfiler;J)V
    .registers 3

    .line 0
    iput-wide p1, p0, Lcom/android/server/am/AppProfiler;->mPssDeferralTime:J

    return-void
.end method

.method static bridge synthetic -$$Nest$mabortHeapDump(Lcom/android/server/am/AppProfiler;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/am/AppProfiler;->abortHeapDump(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcollectPssInBackground(Lcom/android/server/am/AppProfiler;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/am/AppProfiler;->collectPssInBackground()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcollectRssInBackground(Lcom/android/server/am/AppProfiler;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/am/AppProfiler;->collectRssInBackground()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdeferPssForActivityStart(Lcom/android/server/am/AppProfiler;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/am/AppProfiler;->deferPssForActivityStart()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleMemoryPressureChangedLocked(Lcom/android/server/am/AppProfiler;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/am/AppProfiler;->handleMemoryPressureChangedLocked(II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopDeferPss(Lcom/android/server/am/AppProfiler;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/am/AppProfiler;->stopDeferPss()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 130
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ActivityManager"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/android/server/am/ActivityManagerDebugConfig;->POSTFIX_PSS:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/am/AppProfiler;->TAG_PSS:Ljava/lang/String;

    .line 131
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/android/server/am/ActivityManagerDebugConfig;->POSTFIX_RSS:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/am/AppProfiler;->TAG_RSS:Ljava/lang/String;

    .line 133
    sget-object v0, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    sput-object v0, Lcom/android/server/am/AppProfiler;->TAG_OOM_ADJ:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/android/server/am/ActivityManagerService;Landroid/os/Looper;Lcom/android/server/am/LowMemDetector;)V
    .registers 10
    .param p1, "service"    # Lcom/android/server/am/ActivityManagerService;
    .param p2, "bgLooper"    # Landroid/os/Looper;
    .param p3, "detector"    # Lcom/android/server/am/LowMemDetector;

    .line 2353
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 187
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/android/server/am/AppProfiler;->mPssDeferralTime:J

    .line 192
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/android/server/am/AppProfiler;->mPendingPssOrRssProfiles:Ljava/util/ArrayList;

    .line 198
    new-instance v2, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v2, p0, Lcom/android/server/am/AppProfiler;->mActivityStartingNesting:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 203
    nop

    .line 204
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/android/server/am/AppProfiler;->mLastFullPssTime:J

    .line 210
    iput-boolean v3, p0, Lcom/android/server/am/AppProfiler;->mFullPssOrRssPending:Z

    .line 218
    iput-boolean v3, p0, Lcom/android/server/am/AppProfiler;->mTestPssOrRssMode:Z

    .line 228
    iput-boolean v3, p0, Lcom/android/server/am/AppProfiler;->mAllowLowerMemLevel:Z

    .line 235
    iput v3, p0, Lcom/android/server/am/AppProfiler;->mLastMemoryLevel:I

    .line 238
    const/4 v2, -0x1

    iput v2, p0, Lcom/android/server/am/AppProfiler;->mMemFactorOverride:I

    .line 251
    iput-wide v0, p0, Lcom/android/server/am/AppProfiler;->mLowRamTimeSinceLastIdle:J

    .line 257
    iput-wide v0, p0, Lcom/android/server/am/AppProfiler;->mLowRamStartTime:J

    .line 263
    iput-wide v0, p0, Lcom/android/server/am/AppProfiler;->mLastMemUsageReportTime:J

    .line 269
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/android/server/am/AppProfiler;->mProcessesToGc:Ljava/util/ArrayList;

    .line 277
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/android/server/am/AppProfiler;->mAppAgentMap:Ljava/util/Map;

    .line 280
    iput v3, p0, Lcom/android/server/am/AppProfiler;->mProfileType:I

    .line 283
    new-instance v4, Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-direct {v4, p0, v2}, Lcom/android/server/am/AppProfiler$ProfileData;-><init>(Lcom/android/server/am/AppProfiler;Lcom/android/server/am/AppProfiler$ProfileData-IA;)V

    iput-object v4, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    .line 286
    new-instance v2, Lcom/android/internal/app/ProcessMap;

    invoke-direct {v2}, Lcom/android/internal/app/ProcessMap;-><init>()V

    iput-object v2, p0, Lcom/android/server/am/AppProfiler;->mMemWatchProcesses:Lcom/android/internal/app/ProcessMap;

    .line 317
    new-instance v2, Lcom/android/internal/os/ProcessCpuTracker;

    invoke-direct {v2, v3}, Lcom/android/internal/os/ProcessCpuTracker;-><init>(Z)V

    iput-object v2, p0, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    .line 319
    new-instance v2, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v2, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object v2, p0, Lcom/android/server/am/AppProfiler;->mLastCpuTime:Ljava/util/concurrent/atomic/AtomicLong;

    .line 320
    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v2, p0, Lcom/android/server/am/AppProfiler;->mProcessCpuMutexFree:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 321
    new-instance v2, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v2, v3}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v2, p0, Lcom/android/server/am/AppProfiler;->mProcessCpuInitLatch:Ljava/util/concurrent/CountDownLatch;

    .line 323
    iput-wide v0, p0, Lcom/android/server/am/AppProfiler;->mLastWriteTime:J

    .line 334
    new-instance v0, Lcom/android/server/am/AppProfiler$CachedAppsWatermarkData;

    invoke-direct {v0, p0}, Lcom/android/server/am/AppProfiler$CachedAppsWatermarkData;-><init>(Lcom/android/server/am/AppProfiler;)V

    iput-object v0, p0, Lcom/android/server/am/AppProfiler;->mCachedAppsWatermarkData:Lcom/android/server/am/AppProfiler$CachedAppsWatermarkData;

    .line 343
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfilerLock:Ljava/lang/Object;

    .line 350
    new-instance v0, Lcom/android/server/am/AppProfiler$1;

    invoke-direct {v0, p0}, Lcom/android/server/am/AppProfiler$1;-><init>(Lcom/android/server/am/AppProfiler;)V

    iput-object v0, p0, Lcom/android/server/am/AppProfiler;->mPssDelayConfigListener:Landroid/provider/DeviceConfig$OnPropertiesChangedListener;

    .line 2354
    iput-object p1, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    .line 2355
    iget-object v0, p1, Lcom/android/server/am/ActivityManagerService;->mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

    iput-object v0, p0, Lcom/android/server/am/AppProfiler;->mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

    .line 2356
    new-instance v0, Lcom/android/server/am/AppProfiler$BgHandler;

    invoke-direct {v0, p0, p2}, Lcom/android/server/am/AppProfiler$BgHandler;-><init>(Lcom/android/server/am/AppProfiler;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/server/am/AppProfiler;->mBgHandler:Landroid/os/Handler;

    .line 2357
    iput-object p3, p0, Lcom/android/server/am/AppProfiler;->mLowMemDetector:Lcom/android/server/am/LowMemDetector;

    .line 2358
    new-instance v0, Lcom/android/server/am/AppProfiler$ProcessCpuThread;

    const-string v1, "CpuTracker"

    invoke-direct {v0, p0, v1}, Lcom/android/server/am/AppProfiler$ProcessCpuThread;-><init>(Lcom/android/server/am/AppProfiler;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/server/am/AppProfiler;->mProcessCpuThread:Ljava/lang/Thread;

    .line 2359
    return-void
.end method

.method private abortHeapDump(Ljava/lang/String;)V
    .registers 4
    .param p1, "procName"    # Ljava/lang/String;

    .line 1176
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    const/16 v1, 0x33

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 1177
    .local v0, "msg":Landroid/os/Message;
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1178
    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 1179
    return-void
.end method

.method private addProcessToGcListLPf(Lcom/android/server/am/ProcessRecord;)V
    .registers 8
    .param p1, "proc"    # Lcom/android/server/am/ProcessRecord;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation

    .line 1592
    const/4 v0, 0x0

    .line 1593
    .local v0, "added":Z
    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mProcessesToGc:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_9
    if-ltz v1, :cond_2f

    .line 1594
    iget-object v2, p0, Lcom/android/server/am/AppProfiler;->mProcessesToGc:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/am/ProcessRecord;

    iget-object v2, v2, Lcom/android/server/am/ProcessRecord;->mProfile:Lcom/android/server/am/ProcessProfileRecord;

    invoke-virtual {v2}, Lcom/android/server/am/ProcessProfileRecord;->getLastRequestedGc()J

    move-result-wide v2

    iget-object v4, p1, Lcom/android/server/am/ProcessRecord;->mProfile:Lcom/android/server/am/ProcessProfileRecord;

    .line 1595
    invoke-virtual {v4}, Lcom/android/server/am/ProcessProfileRecord;->getLastRequestedGc()J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-gez v2, :cond_2c

    .line 1596
    const/4 v0, 0x1

    .line 1597
    iget-object v2, p0, Lcom/android/server/am/AppProfiler;->mProcessesToGc:Ljava/util/ArrayList;

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {v2, v3, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 1598
    goto :goto_2f

    .line 1593
    :cond_2c
    add-int/lit8 v1, v1, -0x1

    goto :goto_9

    .line 1601
    .end local v1    # "i":I
    :cond_2f
    :goto_2f
    if-nez v0, :cond_37

    .line 1602
    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mProcessesToGc:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 1604
    :cond_37
    return-void
.end method

.method private collectPssInBackground()V
    .registers 46

    .line 627
    move-object/from16 v15, p0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v17

    .line 628
    .local v17, "start":J
    const/4 v1, 0x0

    .line 629
    .local v1, "memInfo":Lcom/android/internal/util/MemInfoReader;
    iget-object v2, v15, Lcom/android/server/am/AppProfiler;->mProfilerLock:Ljava/lang/Object;

    monitor-enter v2

    .line 630
    :try_start_a
    iget-boolean v0, v15, Lcom/android/server/am/AppProfiler;->mFullPssOrRssPending:Z

    const/4 v13, 0x0

    if-eqz v0, :cond_1d

    .line 631
    iput-boolean v13, v15, Lcom/android/server/am/AppProfiler;->mFullPssOrRssPending:Z

    .line 632
    new-instance v0, Lcom/android/internal/util/MemInfoReader;

    invoke-direct {v0}, Lcom/android/internal/util/MemInfoReader;-><init>()V
    :try_end_16
    .catchall {:try_start_a .. :try_end_16} :catchall_1a

    move-object v1, v0

    move-object/from16 v19, v1

    goto :goto_1f

    .line 634
    :catchall_1a
    move-exception v0

    goto/16 :goto_33b

    .line 630
    :cond_1d
    move-object/from16 v19, v1

    .line 634
    .end local v1    # "memInfo":Lcom/android/internal/util/MemInfoReader;
    .local v19, "memInfo":Lcom/android/internal/util/MemInfoReader;
    :goto_1f
    :try_start_1f
    monitor-exit v2
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_338

    .line 635
    const/4 v0, 0x0

    if-eqz v19, :cond_e5

    .line 636
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/am/AppProfiler;->updateCpuStatsNow()V

    .line 637
    const-wide/16 v1, 0x0

    .line 639
    .local v1, "nativeTotalPss":J
    iget-object v3, v15, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    monitor-enter v3

    .line 640
    :try_start_2b
    iget-object v4, v15, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    new-instance v5, Lcom/android/server/am/AppProfiler$$ExternalSyntheticLambda2;

    invoke-direct {v5}, Lcom/android/server/am/AppProfiler$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v4, v5}, Lcom/android/internal/os/ProcessCpuTracker;->getStats(Lcom/android/internal/os/ProcessCpuTracker$FilterStats;)Ljava/util/List;

    move-result-object v4

    .line 643
    .local v4, "stats":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/os/ProcessCpuTracker$Stats;>;"
    monitor-exit v3
    :try_end_37
    .catchall {:try_start_2b .. :try_end_37} :catchall_e2

    .line 645
    iget-object v3, v15, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, v3, Lcom/android/server/am/ActivityManagerService;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-boolean v3, v3, Lcom/android/server/am/ActivityManagerConstants;->APP_PROFILER_PSS_PROFILING_DISABLED:Z

    if-nez v3, :cond_76

    .line 646
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v3

    .line 647
    .local v3, "numOfStats":I
    const/4 v5, 0x0

    .local v5, "j":I
    :goto_44
    if-ge v5, v3, :cond_74

    .line 648
    iget-object v6, v15, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v6, v6, Lcom/android/server/am/ActivityManagerService;->mPidsSelfLocked:Lcom/android/server/am/ActivityManagerService$PidMap;

    monitor-enter v6

    .line 649
    :try_start_4b
    iget-object v7, v15, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v7, v7, Lcom/android/server/am/ActivityManagerService;->mPidsSelfLocked:Lcom/android/server/am/ActivityManagerService$PidMap;

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/internal/os/ProcessCpuTracker$Stats;

    iget v8, v8, Lcom/android/internal/os/ProcessCpuTracker$Stats;->pid:I

    invoke-virtual {v7, v8}, Lcom/android/server/am/ActivityManagerService$PidMap;->indexOfKey(I)I

    move-result v7

    if-ltz v7, :cond_61

    .line 651
    monitor-exit v6

    goto :goto_6f

    .line 653
    :catchall_5f
    move-exception v0

    goto :goto_72

    :cond_61
    monitor-exit v6
    :try_end_62
    .catchall {:try_start_4b .. :try_end_62} :catchall_5f

    .line 654
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/internal/os/ProcessCpuTracker$Stats;

    iget v6, v6, Lcom/android/internal/os/ProcessCpuTracker$Stats;->pid:I

    invoke-static {v6, v0, v0}, Landroid/os/Debug;->getPss(I[J[J)J

    move-result-wide v6

    add-long/2addr v1, v6

    .line 647
    :goto_6f
    add-int/lit8 v5, v5, 0x1

    goto :goto_44

    .line 653
    :goto_72
    :try_start_72
    monitor-exit v6
    :try_end_73
    .catchall {:try_start_72 .. :try_end_73} :catchall_5f

    throw v0

    .line 647
    :cond_74
    move-wide v5, v1

    goto :goto_77

    .line 645
    .end local v3    # "numOfStats":I
    .end local v5    # "j":I
    :cond_76
    move-wide v5, v1

    .line 658
    .end local v1    # "nativeTotalPss":J
    .local v5, "nativeTotalPss":J
    :goto_77
    invoke-virtual/range {v19 .. v19}, Lcom/android/internal/util/MemInfoReader;->readMemInfo()V

    .line 659
    iget-object v1, v15, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mProcessStats:Lcom/android/server/am/ProcessStatsService;

    iget-object v7, v1, Lcom/android/server/am/ProcessStatsService;->mLock:Ljava/lang/Object;

    monitor-enter v7

    .line 660
    :try_start_81
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_PSS:Z

    if-eqz v1, :cond_aa

    .line 661
    sget-object v1, Lcom/android/server/am/AppProfiler;->TAG_PSS:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Collected native and kernel memory in "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 662
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    sub-long v8, v8, v17

    invoke-virtual {v2, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "ms"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 661
    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_aa

    .line 672
    :catchall_a8
    move-exception v0

    goto :goto_e0

    .line 664
    :cond_aa
    :goto_aa
    invoke-virtual/range {v19 .. v19}, Lcom/android/internal/util/MemInfoReader;->getCachedSizeKb()J

    move-result-wide v1

    .line 665
    .local v1, "cachedKb":J
    invoke-virtual/range {v19 .. v19}, Lcom/android/internal/util/MemInfoReader;->getFreeSizeKb()J

    move-result-wide v8

    .line 666
    .local v8, "freeKb":J
    invoke-virtual/range {v19 .. v19}, Lcom/android/internal/util/MemInfoReader;->getZramTotalSizeKb()J

    move-result-wide v10

    .line 667
    .local v10, "zramKb":J
    invoke-virtual/range {v19 .. v19}, Lcom/android/internal/util/MemInfoReader;->getKernelUsedSizeKb()J

    move-result-wide v20

    move-wide/from16 v31, v20

    .line 668
    .local v31, "kernelKb":J
    const-wide/16 v20, 0x400

    mul-long v33, v1, v20

    mul-long v35, v8, v20

    mul-long v37, v10, v20

    mul-long v39, v31, v20

    mul-long v41, v5, v20

    invoke-static/range {v33 .. v42}, Lcom/android/server/am/EventLogTags;->writeAmMeminfo(JJJJJ)V

    .line 670
    iget-object v3, v15, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, v3, Lcom/android/server/am/ActivityManagerService;->mProcessStats:Lcom/android/server/am/ProcessStatsService;

    move-object/from16 v20, v3

    move-wide/from16 v21, v1

    move-wide/from16 v23, v8

    move-wide/from16 v25, v10

    move-wide/from16 v27, v31

    move-wide/from16 v29, v5

    invoke-virtual/range {v20 .. v30}, Lcom/android/server/am/ProcessStatsService;->addSysMemUsageLocked(JJJJJ)V

    .line 672
    .end local v1    # "cachedKb":J
    .end local v8    # "freeKb":J
    .end local v10    # "zramKb":J
    .end local v31    # "kernelKb":J
    monitor-exit v7

    goto :goto_e5

    :goto_e0
    monitor-exit v7
    :try_end_e1
    .catchall {:try_start_81 .. :try_end_e1} :catchall_a8

    throw v0

    .line 643
    .end local v4    # "stats":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/os/ProcessCpuTracker$Stats;>;"
    .end local v5    # "nativeTotalPss":J
    .local v1, "nativeTotalPss":J
    :catchall_e2
    move-exception v0

    :try_start_e3
    monitor-exit v3
    :try_end_e4
    .catchall {:try_start_e3 .. :try_end_e4} :catchall_e2

    throw v0

    .line 675
    .end local v1    # "nativeTotalPss":J
    :cond_e5
    :goto_e5
    const/4 v1, 0x0

    .line 676
    .local v1, "num":I
    const/4 v2, 0x3

    new-array v14, v2, [J

    .line 681
    .local v14, "tmp":[J
    :goto_e9
    const/4 v2, -0x1

    .line 683
    .local v2, "pid":I
    iget-object v3, v15, Lcom/android/server/am/AppProfiler;->mProfilerLock:Ljava/lang/Object;

    monitor-enter v3

    .line 684
    :try_start_ed
    iget-object v4, v15, Lcom/android/server/am/AppProfiler;->mPendingPssOrRssProfiles:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4
    :try_end_f3
    .catchall {:try_start_ed .. :try_end_f3} :catchall_331

    if-gtz v4, :cond_134

    .line 685
    :try_start_f5
    iget-boolean v0, v15, Lcom/android/server/am/AppProfiler;->mTestPssOrRssMode:Z

    if-nez v0, :cond_fd

    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_PSS:Z

    if-eqz v0, :cond_12d

    :cond_fd
    goto :goto_103

    .line 712
    :catchall_fe
    move-exception v0

    move-object/from16 v32, v14

    goto/16 :goto_334

    .line 686
    :goto_103
    sget-object v0, Lcom/android/server/am/AppProfiler;->TAG_PSS:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Collected pss of "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " processes in "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 688
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    sub-long v5, v5, v17

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string/jumbo v5, "ms"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 686
    invoke-static {v0, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 690
    :cond_12d
    iget-object v0, v15, Lcom/android/server/am/AppProfiler;->mPendingPssOrRssProfiles:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 691
    monitor-exit v3
    :try_end_133
    .catchall {:try_start_f5 .. :try_end_133} :catchall_fe

    return-void

    .line 693
    :cond_134
    :try_start_134
    iget-object v4, v15, Lcom/android/server/am/AppProfiler;->mPendingPssOrRssProfiles:Ljava/util/ArrayList;

    invoke-virtual {v4, v13}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/am/ProcessProfileRecord;

    .line 694
    .local v4, "profile":Lcom/android/server/am/ProcessProfileRecord;
    invoke-virtual {v4}, Lcom/android/server/am/ProcessProfileRecord;->getPssProcState()I

    move-result v5

    move v10, v5

    .line 695
    .local v10, "procState":I
    invoke-virtual {v4}, Lcom/android/server/am/ProcessProfileRecord;->getPssStatType()I

    move-result v12

    .line 696
    .local v12, "statType":I
    invoke-virtual {v4}, Lcom/android/server/am/ProcessProfileRecord;->getLastPssTime()J

    move-result-wide v5

    move-wide/from16 v20, v5

    .line 697
    .local v20, "lastPssTime":J
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 698
    .local v5, "now":J
    invoke-virtual {v4}, Lcom/android/server/am/ProcessProfileRecord;->getThread()Landroid/app/IApplicationThread;

    move-result-object v7
    :try_end_153
    .catchall {:try_start_134 .. :try_end_153} :catchall_331

    const-wide/16 v8, 0x3e8

    if-eqz v7, :cond_16b

    :try_start_157
    invoke-virtual {v4}, Lcom/android/server/am/ProcessProfileRecord;->getSetProcState()I

    move-result v7

    if-ne v10, v7, :cond_16b

    add-long v22, v20, v8

    cmp-long v7, v22, v5

    if-gez v7, :cond_16b

    .line 700
    invoke-virtual {v4}, Lcom/android/server/am/ProcessProfileRecord;->getPid()I

    move-result v7
    :try_end_167
    .catchall {:try_start_157 .. :try_end_167} :catchall_fe

    move v2, v7

    move v13, v2

    move-object v11, v4

    goto :goto_19d

    .line 702
    :cond_16b
    :try_start_16b
    invoke-virtual {v4}, Lcom/android/server/am/ProcessProfileRecord;->abortNextPssTime()V

    .line 703
    sget-boolean v7, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_PSS:Z
    :try_end_170
    .catchall {:try_start_16b .. :try_end_170} :catchall_331

    if-eqz v7, :cond_199

    .line 704
    :try_start_172
    sget-object v7, Lcom/android/server/am/AppProfiler;->TAG_PSS:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Skipped pss collection of "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, ": still need "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-long v8, v20, v8

    sub-long/2addr v8, v5

    invoke-virtual {v11, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string/jumbo v8, "ms until safe"

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_199
    .catchall {:try_start_172 .. :try_end_199} :catchall_fe

    .line 709
    :cond_199
    const/4 v4, 0x0

    .line 710
    const/4 v2, 0x0

    move v13, v2

    move-object v11, v4

    .line 712
    .end local v2    # "pid":I
    .end local v4    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .end local v5    # "now":J
    .local v11, "profile":Lcom/android/server/am/ProcessProfileRecord;
    .local v13, "pid":I
    :goto_19d
    :try_start_19d
    monitor-exit v3
    :try_end_19e
    .catchall {:try_start_19d .. :try_end_19e} :catchall_32b

    .line 713
    if-eqz v11, :cond_31b

    .line 714
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v22

    .line 718
    .local v22, "startTime":J
    iget-object v2, v11, Lcom/android/server/am/ProcessProfileRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v2, v2, Lcom/android/server/am/ProcessRecord;->mOptRecord:Lcom/android/server/am/ProcessCachedOptimizerRecord;

    const/4 v3, 0x1

    nop

    if-eqz v2, :cond_1b6

    iget-object v2, v11, Lcom/android/server/am/ProcessProfileRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v2, v2, Lcom/android/server/am/ProcessRecord;->mOptRecord:Lcom/android/server/am/ProcessCachedOptimizerRecord;

    .line 720
    invoke-virtual {v2}, Lcom/android/server/am/ProcessCachedOptimizerRecord;->skipPSSCollectionBecauseFrozen()Z

    move-result v2

    if-nez v2, :cond_1cd

    :cond_1b6
    iget-object v2, v15, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v4, v11, Lcom/android/server/am/ProcessProfileRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget v4, v4, Lcom/android/server/am/ProcessRecord;->uid:I

    .line 721
    invoke-virtual {v2, v4}, Lcom/android/server/am/ActivityManagerService;->isCameraActiveForUid(I)Z

    move-result v2

    if-nez v2, :cond_1ca

    iget-object v2, v15, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v2, v2, Lcom/android/server/am/ActivityManagerService;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-boolean v2, v2, Lcom/android/server/am/ActivityManagerConstants;->APP_PROFILER_PSS_PROFILING_DISABLED:Z

    if-eqz v2, :cond_1cb

    :cond_1ca
    goto :goto_1cd

    :cond_1cb
    const/4 v2, 0x0

    goto :goto_1ce

    :cond_1cd
    :goto_1cd
    move v2, v3

    :goto_1ce
    move/from16 v24, v2

    .line 723
    .local v24, "skipPSSCollection":Z
    const-wide/16 v4, 0x0

    if-eqz v24, :cond_1d6

    move-wide v6, v4

    goto :goto_1da

    :cond_1d6
    invoke-static {v13, v14, v0}, Landroid/os/Debug;->getPss(I[J[J)J

    move-result-wide v6

    :goto_1da
    move-wide/from16 v25, v6

    .line 724
    .local v25, "pss":J
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v27

    .line 725
    .local v27, "endTime":J
    iget-object v8, v15, Lcom/android/server/am/AppProfiler;->mProfilerLock:Ljava/lang/Object;

    monitor-enter v8

    .line 726
    cmp-long v2, v25, v4

    if-eqz v2, :cond_281

    :try_start_1e7
    invoke-virtual {v11}, Lcom/android/server/am/ProcessProfileRecord;->getThread()Landroid/app/IApplicationThread;

    move-result-object v2

    if-eqz v2, :cond_281

    .line 727
    invoke-virtual {v11}, Lcom/android/server/am/ProcessProfileRecord;->getSetProcState()I

    move-result v2

    if-ne v2, v10, :cond_274

    .line 728
    invoke-virtual {v11}, Lcom/android/server/am/ProcessProfileRecord;->getPid()I

    move-result v2

    if-ne v2, v13, :cond_256

    invoke-virtual {v11}, Lcom/android/server/am/ProcessProfileRecord;->getLastPssTime()J

    move-result-wide v4
    :try_end_1fd
    .catchall {:try_start_1e7 .. :try_end_1fd} :catchall_263

    cmp-long v2, v4, v20

    if-nez v2, :cond_256

    .line 729
    add-int/lit8 v29, v1, 0x1

    .line 730
    .end local v1    # "num":I
    .local v29, "num":I
    :try_start_203
    invoke-virtual {v11}, Lcom/android/server/am/ProcessProfileRecord;->commitNextPssTime()V

    .line 731
    const/16 v16, 0x0

    aget-wide v6, v14, v16

    aget-wide v30, v14, v3

    const/4 v1, 0x2

    aget-wide v32, v14, v1

    sub-long v34, v27, v22

    .line 732
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v36
    :try_end_215
    .catchall {:try_start_203 .. :try_end_215} :catchall_243

    .line 731
    move-object/from16 v1, p0

    move-object v2, v11

    move v3, v10

    move-wide/from16 v4, v25

    move-object/from16 v38, v8

    move-wide/from16 v8, v30

    move/from16 v43, v10

    move-object/from16 v30, v11

    .end local v10    # "procState":I
    .end local v11    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .local v30, "profile":Lcom/android/server/am/ProcessProfileRecord;
    .local v43, "procState":I
    move-wide/from16 v10, v32

    move/from16 v44, v13

    move-object/from16 v32, v14

    move/from16 v31, v16

    .end local v13    # "pid":I
    .end local v14    # "tmp":[J
    .local v32, "tmp":[J
    .local v44, "pid":I
    move-wide/from16 v13, v34

    move-wide/from16 v15, v36

    :try_start_22f
    invoke-direct/range {v1 .. v16}, Lcom/android/server/am/AppProfiler;->recordPssSampleLPf(Lcom/android/server/am/ProcessProfileRecord;IJJJJIJJ)V
    :try_end_232
    .catchall {:try_start_22f .. :try_end_232} :catchall_23a

    move/from16 v1, v29

    move/from16 v5, v43

    move/from16 v4, v44

    goto/16 :goto_317

    .line 746
    :catchall_23a
    move-exception v0

    move/from16 v1, v29

    move/from16 v5, v43

    move/from16 v4, v44

    goto/16 :goto_319

    .end local v30    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .end local v32    # "tmp":[J
    .end local v43    # "procState":I
    .end local v44    # "pid":I
    .restart local v10    # "procState":I
    .restart local v11    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .restart local v13    # "pid":I
    .restart local v14    # "tmp":[J
    :catchall_243
    move-exception v0

    move-object/from16 v38, v8

    move/from16 v43, v10

    move-object/from16 v30, v11

    move/from16 v44, v13

    move-object/from16 v32, v14

    move/from16 v1, v29

    move/from16 v5, v43

    move/from16 v4, v44

    .end local v10    # "procState":I
    .end local v11    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .end local v13    # "pid":I
    .end local v14    # "tmp":[J
    .restart local v30    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .restart local v32    # "tmp":[J
    .restart local v43    # "procState":I
    .restart local v44    # "pid":I
    goto/16 :goto_319

    .line 728
    .end local v29    # "num":I
    .end local v30    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .end local v32    # "tmp":[J
    .end local v43    # "procState":I
    .end local v44    # "pid":I
    .restart local v1    # "num":I
    .restart local v10    # "procState":I
    .restart local v11    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .restart local v13    # "pid":I
    .restart local v14    # "tmp":[J
    :cond_256
    move-object/from16 v38, v8

    move/from16 v43, v10

    move-object/from16 v30, v11

    move/from16 v44, v13

    move-object/from16 v32, v14

    const/16 v31, 0x0

    .end local v10    # "procState":I
    .end local v11    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .end local v13    # "pid":I
    .end local v14    # "tmp":[J
    .restart local v30    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .restart local v32    # "tmp":[J
    .restart local v43    # "procState":I
    .restart local v44    # "pid":I
    goto :goto_28d

    .line 746
    .end local v30    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .end local v32    # "tmp":[J
    .end local v43    # "procState":I
    .end local v44    # "pid":I
    .restart local v10    # "procState":I
    .restart local v11    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .restart local v13    # "pid":I
    .restart local v14    # "tmp":[J
    :catchall_263
    move-exception v0

    move-object/from16 v38, v8

    move/from16 v43, v10

    move-object/from16 v30, v11

    move/from16 v44, v13

    move-object/from16 v32, v14

    move/from16 v5, v43

    move/from16 v4, v44

    .end local v10    # "procState":I
    .end local v11    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .end local v13    # "pid":I
    .end local v14    # "tmp":[J
    .restart local v30    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .restart local v32    # "tmp":[J
    .restart local v43    # "procState":I
    .restart local v44    # "pid":I
    goto/16 :goto_319

    .line 727
    .end local v30    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .end local v32    # "tmp":[J
    .end local v43    # "procState":I
    .end local v44    # "pid":I
    .restart local v10    # "procState":I
    .restart local v11    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .restart local v13    # "pid":I
    .restart local v14    # "tmp":[J
    :cond_274
    move-object/from16 v38, v8

    move/from16 v43, v10

    move-object/from16 v30, v11

    move/from16 v44, v13

    move-object/from16 v32, v14

    const/16 v31, 0x0

    .end local v10    # "procState":I
    .end local v11    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .end local v13    # "pid":I
    .end local v14    # "tmp":[J
    .restart local v30    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .restart local v32    # "tmp":[J
    .restart local v43    # "procState":I
    .restart local v44    # "pid":I
    goto :goto_28d

    .line 726
    .end local v30    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .end local v32    # "tmp":[J
    .end local v43    # "procState":I
    .end local v44    # "pid":I
    .restart local v10    # "procState":I
    .restart local v11    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .restart local v13    # "pid":I
    .restart local v14    # "tmp":[J
    :cond_281
    move-object/from16 v38, v8

    move/from16 v43, v10

    move-object/from16 v30, v11

    move/from16 v44, v13

    move-object/from16 v32, v14

    const/16 v31, 0x0

    .line 734
    .end local v10    # "procState":I
    .end local v11    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .end local v13    # "pid":I
    .end local v14    # "tmp":[J
    .restart local v30    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .restart local v32    # "tmp":[J
    .restart local v43    # "procState":I
    .restart local v44    # "pid":I
    :goto_28d
    :try_start_28d
    invoke-virtual/range {v30 .. v30}, Lcom/android/server/am/ProcessProfileRecord;->abortNextPssTime()V

    .line 735
    sget-boolean v2, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_PSS:Z

    if-eqz v2, :cond_313

    .line 736
    sget-object v2, Lcom/android/server/am/AppProfiler;->TAG_PSS:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Skipped pss collection of "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_2a0
    .catchall {:try_start_28d .. :try_end_2a0} :catchall_30d

    move/from16 v4, v44

    .end local v44    # "pid":I
    .local v4, "pid":I
    :try_start_2a2
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ": "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 737
    invoke-virtual/range {v30 .. v30}, Lcom/android/server/am/ProcessProfileRecord;->getThread()Landroid/app/IApplicationThread;

    move-result-object v5
    :try_end_2ae
    .catchall {:try_start_2a2 .. :try_end_2ae} :catchall_309

    if-nez v5, :cond_2b7

    :try_start_2b0
    const-string v5, "NO_THREAD "
    :try_end_2b2
    .catchall {:try_start_2b0 .. :try_end_2b2} :catchall_2b3

    goto :goto_2b9

    .line 746
    :catchall_2b3
    move-exception v0

    move/from16 v5, v43

    goto :goto_319

    .line 737
    :cond_2b7
    :try_start_2b7
    const-string v5, ""

    :goto_2b9
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_2bc
    .catchall {:try_start_2b7 .. :try_end_2bc} :catchall_309

    .line 738
    if-eqz v24, :cond_2c1

    :try_start_2be
    const-string v5, "SKIP_PSS_COLLECTION "
    :try_end_2c0
    .catchall {:try_start_2be .. :try_end_2c0} :catchall_2b3

    goto :goto_2c3

    :cond_2c1
    :try_start_2c1
    const-string v5, ""

    :goto_2c3
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 739
    invoke-virtual/range {v30 .. v30}, Lcom/android/server/am/ProcessProfileRecord;->getPid()I

    move-result v5
    :try_end_2ca
    .catchall {:try_start_2c1 .. :try_end_2ca} :catchall_309

    if-eq v5, v4, :cond_2cf

    :try_start_2cc
    const-string v5, "PID_CHANGED "
    :try_end_2ce
    .catchall {:try_start_2cc .. :try_end_2ce} :catchall_2b3

    goto :goto_2d1

    :cond_2cf
    :try_start_2cf
    const-string v5, ""

    :goto_2d1
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " initState="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_2d9
    .catchall {:try_start_2cf .. :try_end_2d9} :catchall_309

    move/from16 v5, v43

    .end local v43    # "procState":I
    .local v5, "procState":I
    :try_start_2db
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " curState="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 741
    invoke-virtual/range {v30 .. v30}, Lcom/android/server/am/ProcessProfileRecord;->getSetProcState()I

    move-result v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 742
    invoke-virtual/range {v30 .. v30}, Lcom/android/server/am/ProcessProfileRecord;->getLastPssTime()J

    move-result-wide v6

    cmp-long v6, v6, v20

    if-eqz v6, :cond_2fc

    .line 743
    const-string v6, "TIME_CHANGED"

    goto :goto_2fe

    .line 746
    :catchall_2fa
    move-exception v0

    goto :goto_319

    .line 743
    :cond_2fc
    const-string v6, ""

    :goto_2fe
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 736
    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_317

    .line 746
    .end local v5    # "procState":I
    .restart local v43    # "procState":I
    :catchall_309
    move-exception v0

    move/from16 v5, v43

    .end local v43    # "procState":I
    .restart local v5    # "procState":I
    goto :goto_319

    .end local v4    # "pid":I
    .end local v5    # "procState":I
    .restart local v43    # "procState":I
    .restart local v44    # "pid":I
    :catchall_30d
    move-exception v0

    move/from16 v5, v43

    move/from16 v4, v44

    .end local v43    # "procState":I
    .end local v44    # "pid":I
    .restart local v4    # "pid":I
    .restart local v5    # "procState":I
    goto :goto_319

    .line 735
    .end local v4    # "pid":I
    .end local v5    # "procState":I
    .restart local v43    # "procState":I
    .restart local v44    # "pid":I
    :cond_313
    move/from16 v5, v43

    move/from16 v4, v44

    .line 746
    .end local v43    # "procState":I
    .end local v44    # "pid":I
    .restart local v4    # "pid":I
    .restart local v5    # "procState":I
    :goto_317
    monitor-exit v38

    goto :goto_323

    :goto_319
    monitor-exit v38
    :try_end_31a
    .catchall {:try_start_2db .. :try_end_31a} :catchall_2fa

    throw v0

    .line 713
    .end local v4    # "pid":I
    .end local v5    # "procState":I
    .end local v22    # "startTime":J
    .end local v24    # "skipPSSCollection":Z
    .end local v25    # "pss":J
    .end local v27    # "endTime":J
    .end local v30    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .end local v32    # "tmp":[J
    .restart local v10    # "procState":I
    .restart local v11    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .restart local v13    # "pid":I
    .restart local v14    # "tmp":[J
    :cond_31b
    move v5, v10

    move-object/from16 v30, v11

    move v4, v13

    move-object/from16 v32, v14

    const/16 v31, 0x0

    .line 748
    .end local v10    # "procState":I
    .end local v11    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .end local v12    # "statType":I
    .end local v13    # "pid":I
    .end local v14    # "tmp":[J
    .end local v20    # "lastPssTime":J
    .restart local v32    # "tmp":[J
    :goto_323
    move-object/from16 v15, p0

    move/from16 v13, v31

    move-object/from16 v14, v32

    goto/16 :goto_e9

    .line 712
    .end local v32    # "tmp":[J
    .restart local v13    # "pid":I
    .restart local v14    # "tmp":[J
    :catchall_32b
    move-exception v0

    move v4, v13

    move-object/from16 v32, v14

    move v2, v4

    .end local v13    # "pid":I
    .end local v14    # "tmp":[J
    .restart local v4    # "pid":I
    .restart local v32    # "tmp":[J
    goto :goto_334

    .end local v4    # "pid":I
    .end local v32    # "tmp":[J
    .restart local v2    # "pid":I
    .restart local v14    # "tmp":[J
    :catchall_331
    move-exception v0

    move-object/from16 v32, v14

    .end local v14    # "tmp":[J
    .restart local v32    # "tmp":[J
    :goto_334
    :try_start_334
    monitor-exit v3
    :try_end_335
    .catchall {:try_start_334 .. :try_end_335} :catchall_336

    throw v0

    :catchall_336
    move-exception v0

    goto :goto_334

    .line 634
    .end local v1    # "num":I
    .end local v2    # "pid":I
    .end local v32    # "tmp":[J
    :catchall_338
    move-exception v0

    move-object/from16 v1, v19

    .end local v19    # "memInfo":Lcom/android/internal/util/MemInfoReader;
    .local v1, "memInfo":Lcom/android/internal/util/MemInfoReader;
    :goto_33b
    :try_start_33b
    monitor-exit v2
    :try_end_33c
    .catchall {:try_start_33b .. :try_end_33c} :catchall_1a

    throw v0
.end method

.method private collectRssInBackground()V
    .registers 42

    .line 761
    move-object/from16 v11, p0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v12

    .line 762
    .local v12, "start":J
    const/4 v1, 0x0

    .line 763
    .local v1, "memInfo":Lcom/android/internal/util/MemInfoReader;
    iget-object v2, v11, Lcom/android/server/am/AppProfiler;->mProfilerLock:Ljava/lang/Object;

    monitor-enter v2

    .line 764
    :try_start_a
    iget-boolean v0, v11, Lcom/android/server/am/AppProfiler;->mFullPssOrRssPending:Z
    :try_end_c
    .catchall {:try_start_a .. :try_end_c} :catchall_2fe

    const/4 v14, 0x0

    if-eqz v0, :cond_1e

    .line 765
    :try_start_f
    iput-boolean v14, v11, Lcom/android/server/am/AppProfiler;->mFullPssOrRssPending:Z

    .line 766
    new-instance v0, Lcom/android/internal/util/MemInfoReader;

    invoke-direct {v0}, Lcom/android/internal/util/MemInfoReader;-><init>()V
    :try_end_16
    .catchall {:try_start_f .. :try_end_16} :catchall_19

    move-object v1, v0

    move-object v15, v1

    goto :goto_1f

    .line 768
    :catchall_19
    move-exception v0

    move-wide/from16 v27, v12

    goto/16 :goto_301

    .line 764
    :cond_1e
    move-object v15, v1

    .line 768
    .end local v1    # "memInfo":Lcom/android/internal/util/MemInfoReader;
    .local v15, "memInfo":Lcom/android/internal/util/MemInfoReader;
    :goto_1f
    :try_start_1f
    monitor-exit v2
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_2f9

    .line 769
    const/4 v0, 0x0

    if-eqz v15, :cond_e6

    .line 770
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/am/AppProfiler;->updateCpuStatsNow()V

    .line 771
    const-wide/16 v1, 0x0

    .line 773
    .local v1, "nativeTotalRss":J
    iget-object v3, v11, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    monitor-enter v3

    .line 774
    :try_start_2b
    iget-object v4, v11, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    new-instance v5, Lcom/android/server/am/AppProfiler$$ExternalSyntheticLambda0;

    invoke-direct {v5}, Lcom/android/server/am/AppProfiler$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v4, v5}, Lcom/android/internal/os/ProcessCpuTracker;->getStats(Lcom/android/internal/os/ProcessCpuTracker$FilterStats;)Ljava/util/List;

    move-result-object v4

    .line 777
    .local v4, "stats":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/os/ProcessCpuTracker$Stats;>;"
    monitor-exit v3
    :try_end_37
    .catchall {:try_start_2b .. :try_end_37} :catchall_e3

    .line 781
    iget-object v3, v11, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, v3, Lcom/android/server/am/ActivityManagerService;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-boolean v3, v3, Lcom/android/server/am/ActivityManagerConstants;->APP_PROFILER_PSS_PROFILING_DISABLED:Z

    if-nez v3, :cond_76

    .line 782
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v3

    .line 783
    .local v3, "numOfStats":I
    const/4 v5, 0x0

    .local v5, "j":I
    :goto_44
    if-ge v5, v3, :cond_74

    .line 784
    iget-object v6, v11, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v6, v6, Lcom/android/server/am/ActivityManagerService;->mPidsSelfLocked:Lcom/android/server/am/ActivityManagerService$PidMap;

    monitor-enter v6

    .line 785
    :try_start_4b
    iget-object v7, v11, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v7, v7, Lcom/android/server/am/ActivityManagerService;->mPidsSelfLocked:Lcom/android/server/am/ActivityManagerService$PidMap;

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/internal/os/ProcessCpuTracker$Stats;

    iget v8, v8, Lcom/android/internal/os/ProcessCpuTracker$Stats;->pid:I

    invoke-virtual {v7, v8}, Lcom/android/server/am/ActivityManagerService$PidMap;->indexOfKey(I)I

    move-result v7

    if-ltz v7, :cond_61

    .line 787
    monitor-exit v6

    goto :goto_6f

    .line 789
    :catchall_5f
    move-exception v0

    goto :goto_72

    :cond_61
    monitor-exit v6
    :try_end_62
    .catchall {:try_start_4b .. :try_end_62} :catchall_5f

    .line 790
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/internal/os/ProcessCpuTracker$Stats;

    iget v6, v6, Lcom/android/internal/os/ProcessCpuTracker$Stats;->pid:I

    invoke-static {v6, v0}, Landroid/os/Debug;->getRss(I[J)J

    move-result-wide v6

    add-long/2addr v1, v6

    .line 783
    :goto_6f
    add-int/lit8 v5, v5, 0x1

    goto :goto_44

    .line 789
    :goto_72
    :try_start_72
    monitor-exit v6
    :try_end_73
    .catchall {:try_start_72 .. :try_end_73} :catchall_5f

    throw v0

    .line 783
    :cond_74
    move-wide v5, v1

    goto :goto_77

    .line 781
    .end local v3    # "numOfStats":I
    .end local v5    # "j":I
    :cond_76
    move-wide v5, v1

    .line 794
    .end local v1    # "nativeTotalRss":J
    .local v5, "nativeTotalRss":J
    :goto_77
    invoke-virtual {v15}, Lcom/android/internal/util/MemInfoReader;->readMemInfo()V

    .line 795
    iget-object v1, v11, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mProcessStats:Lcom/android/server/am/ProcessStatsService;

    iget-object v7, v1, Lcom/android/server/am/ProcessStatsService;->mLock:Ljava/lang/Object;

    monitor-enter v7

    .line 798
    :try_start_81
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_RSS:Z

    if-eqz v1, :cond_a9

    .line 799
    sget-object v1, Lcom/android/server/am/AppProfiler;->TAG_RSS:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Collected native and kernel memory in "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 800
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    sub-long/2addr v8, v12

    invoke-virtual {v2, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "ms"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 799
    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a9

    .line 812
    :catchall_a7
    move-exception v0

    goto :goto_e1

    .line 802
    :cond_a9
    :goto_a9
    invoke-virtual {v15}, Lcom/android/internal/util/MemInfoReader;->getCachedSizeKb()J

    move-result-wide v1

    .line 803
    .local v1, "cachedKb":J
    invoke-virtual {v15}, Lcom/android/internal/util/MemInfoReader;->getFreeSizeKb()J

    move-result-wide v8

    .line 804
    .local v8, "freeKb":J
    invoke-virtual {v15}, Lcom/android/internal/util/MemInfoReader;->getZramTotalSizeKb()J

    move-result-wide v16

    move-wide/from16 v27, v16

    .line 805
    .local v27, "zramKb":J
    invoke-virtual {v15}, Lcom/android/internal/util/MemInfoReader;->getKernelUsedSizeKb()J

    move-result-wide v16

    move-wide/from16 v29, v16

    .line 808
    .local v29, "kernelKb":J
    const-wide/16 v16, 0x400

    mul-long v31, v1, v16

    mul-long v33, v8, v16

    mul-long v35, v27, v16

    mul-long v37, v29, v16

    mul-long v39, v5, v16

    invoke-static/range {v31 .. v40}, Lcom/android/server/am/EventLogTags;->writeAmMeminfo(JJJJJ)V

    .line 810
    iget-object v3, v11, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, v3, Lcom/android/server/am/ActivityManagerService;->mProcessStats:Lcom/android/server/am/ProcessStatsService;

    move-object/from16 v16, v3

    move-wide/from16 v17, v1

    move-wide/from16 v19, v8

    move-wide/from16 v21, v27

    move-wide/from16 v23, v29

    move-wide/from16 v25, v5

    invoke-virtual/range {v16 .. v26}, Lcom/android/server/am/ProcessStatsService;->addSysMemUsageLocked(JJJJJ)V

    .line 812
    .end local v1    # "cachedKb":J
    .end local v8    # "freeKb":J
    .end local v27    # "zramKb":J
    .end local v29    # "kernelKb":J
    monitor-exit v7

    goto :goto_e6

    :goto_e1
    monitor-exit v7
    :try_end_e2
    .catchall {:try_start_81 .. :try_end_e2} :catchall_a7

    throw v0

    .line 777
    .end local v4    # "stats":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/os/ProcessCpuTracker$Stats;>;"
    .end local v5    # "nativeTotalRss":J
    .local v1, "nativeTotalRss":J
    :catchall_e3
    move-exception v0

    :try_start_e4
    monitor-exit v3
    :try_end_e5
    .catchall {:try_start_e4 .. :try_end_e5} :catchall_e3

    throw v0

    .line 817
    .end local v1    # "nativeTotalRss":J
    :cond_e6
    :goto_e6
    const/4 v1, 0x0

    .line 822
    .local v1, "num":I
    :goto_e7
    const/4 v2, -0x1

    .line 824
    .local v2, "pid":I
    iget-object v3, v11, Lcom/android/server/am/AppProfiler;->mProfilerLock:Ljava/lang/Object;

    monitor-enter v3

    .line 825
    :try_start_eb
    iget-object v4, v11, Lcom/android/server/am/AppProfiler;->mPendingPssOrRssProfiles:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4
    :try_end_f1
    .catchall {:try_start_eb .. :try_end_f1} :catchall_2f1

    if-gtz v4, :cond_132

    .line 826
    :try_start_f3
    iget-boolean v0, v11, Lcom/android/server/am/AppProfiler;->mTestPssOrRssMode:Z

    if-nez v0, :cond_fb

    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_RSS:Z

    if-eqz v0, :cond_12b

    :cond_fb
    goto :goto_102

    .line 853
    :catchall_fc
    move-exception v0

    move v14, v1

    move-wide/from16 v27, v12

    goto/16 :goto_2f5

    .line 827
    :goto_102
    sget-object v0, Lcom/android/server/am/AppProfiler;->TAG_RSS:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Collected rss of "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " processes in "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 829
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v12

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string/jumbo v5, "ms"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 827
    invoke-static {v0, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 831
    :cond_12b
    iget-object v0, v11, Lcom/android/server/am/AppProfiler;->mPendingPssOrRssProfiles:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 832
    monitor-exit v3
    :try_end_131
    .catchall {:try_start_f3 .. :try_end_131} :catchall_fc

    return-void

    .line 834
    :cond_132
    :try_start_132
    iget-object v4, v11, Lcom/android/server/am/AppProfiler;->mPendingPssOrRssProfiles:Ljava/util/ArrayList;

    invoke-virtual {v4, v14}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/am/ProcessProfileRecord;

    .line 835
    .local v4, "profile":Lcom/android/server/am/ProcessProfileRecord;
    invoke-virtual {v4}, Lcom/android/server/am/ProcessProfileRecord;->getPssProcState()I

    move-result v5

    move v9, v5

    .line 836
    .local v9, "procState":I
    invoke-virtual {v4}, Lcom/android/server/am/ProcessProfileRecord;->getPssStatType()I

    move-result v6

    .line 837
    .local v6, "statType":I
    invoke-virtual {v4}, Lcom/android/server/am/ProcessProfileRecord;->getLastPssTime()J

    move-result-wide v7

    move-wide/from16 v16, v7

    .line 838
    .local v16, "lastRssTime":J
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    .line 839
    .local v7, "now":J
    invoke-virtual {v4}, Lcom/android/server/am/ProcessProfileRecord;->getThread()Landroid/app/IApplicationThread;

    move-result-object v5
    :try_end_151
    .catchall {:try_start_132 .. :try_end_151} :catchall_2f1

    const-wide/16 v18, 0x3e8

    if-eqz v5, :cond_16a

    :try_start_155
    invoke-virtual {v4}, Lcom/android/server/am/ProcessProfileRecord;->getSetProcState()I

    move-result v5

    if-ne v9, v5, :cond_16a

    add-long v20, v16, v18

    cmp-long v5, v20, v7

    if-gez v5, :cond_16a

    .line 841
    invoke-virtual {v4}, Lcom/android/server/am/ProcessProfileRecord;->getPid()I

    move-result v5
    :try_end_165
    .catchall {:try_start_155 .. :try_end_165} :catchall_fc

    move v2, v5

    move v14, v1

    move v10, v2

    move-object v7, v4

    goto :goto_1ab

    .line 843
    :cond_16a
    :try_start_16a
    invoke-virtual {v4}, Lcom/android/server/am/ProcessProfileRecord;->abortNextPssTime()V

    .line 844
    sget-boolean v5, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_RSS:Z
    :try_end_16f
    .catchall {:try_start_16a .. :try_end_16f} :catchall_2f1

    if-eqz v5, :cond_1a6

    .line 845
    :try_start_171
    sget-object v5, Lcom/android/server/am/AppProfiler;->TAG_RSS:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Skipped rss collection of "

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, ": still need "

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_185
    .catchall {:try_start_171 .. :try_end_185} :catchall_1a0

    add-long v18, v16, v18

    move v14, v1

    .end local v1    # "num":I
    .local v14, "num":I
    sub-long v0, v18, v7

    :try_start_18a
    invoke-virtual {v10, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string/jumbo v0, "ms until safe"

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_19a
    .catchall {:try_start_18a .. :try_end_19a} :catchall_19b

    goto :goto_1a7

    .line 853
    .end local v4    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .end local v6    # "statType":I
    .end local v7    # "now":J
    .end local v9    # "procState":I
    .end local v16    # "lastRssTime":J
    :catchall_19b
    move-exception v0

    move-wide/from16 v27, v12

    goto/16 :goto_2f5

    .end local v14    # "num":I
    .restart local v1    # "num":I
    :catchall_1a0
    move-exception v0

    move v14, v1

    move-wide/from16 v27, v12

    .end local v1    # "num":I
    .restart local v14    # "num":I
    goto/16 :goto_2f5

    .line 844
    .end local v14    # "num":I
    .restart local v1    # "num":I
    .restart local v4    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .restart local v6    # "statType":I
    .restart local v7    # "now":J
    .restart local v9    # "procState":I
    .restart local v16    # "lastRssTime":J
    :cond_1a6
    move v14, v1

    .line 850
    .end local v1    # "num":I
    .restart local v14    # "num":I
    :goto_1a7
    const/4 v4, 0x0

    .line 851
    const/4 v0, 0x0

    .end local v2    # "pid":I
    .local v0, "pid":I
    move v10, v0

    move-object v7, v4

    .line 853
    .end local v0    # "pid":I
    .end local v4    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .local v7, "profile":Lcom/android/server/am/ProcessProfileRecord;
    .local v10, "pid":I
    :goto_1ab
    :try_start_1ab
    monitor-exit v3
    :try_end_1ac
    .catchall {:try_start_1ab .. :try_end_1ac} :catchall_2eb

    .line 854
    if-eqz v7, :cond_2dc

    .line 855
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v18

    .line 859
    .local v18, "startTime":J
    iget-object v0, v7, Lcom/android/server/am/ProcessProfileRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v0, v0, Lcom/android/server/am/ProcessRecord;->mOptRecord:Lcom/android/server/am/ProcessCachedOptimizerRecord;

    nop

    if-eqz v0, :cond_1c3

    iget-object v0, v7, Lcom/android/server/am/ProcessProfileRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v0, v0, Lcom/android/server/am/ProcessRecord;->mOptRecord:Lcom/android/server/am/ProcessCachedOptimizerRecord;

    .line 861
    invoke-virtual {v0}, Lcom/android/server/am/ProcessCachedOptimizerRecord;->skipPSSCollectionBecauseFrozen()Z

    move-result v0

    if-nez v0, :cond_1da

    :cond_1c3
    iget-object v0, v11, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v7, Lcom/android/server/am/ProcessProfileRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget v1, v1, Lcom/android/server/am/ProcessRecord;->uid:I

    .line 862
    invoke-virtual {v0, v1}, Lcom/android/server/am/ActivityManagerService;->isCameraActiveForUid(I)Z

    move-result v0

    if-nez v0, :cond_1d7

    iget-object v0, v11, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-boolean v0, v0, Lcom/android/server/am/ActivityManagerConstants;->APP_PROFILER_PSS_PROFILING_DISABLED:Z

    if-eqz v0, :cond_1d8

    :cond_1d7
    goto :goto_1da

    :cond_1d8
    const/4 v0, 0x0

    goto :goto_1db

    :cond_1da
    :goto_1da
    const/4 v0, 0x1

    :goto_1db
    move/from16 v22, v0

    .line 864
    .local v22, "skipRSSCollection":Z
    const-wide/16 v0, 0x0

    if-eqz v22, :cond_1e4

    move-wide v2, v0

    const/4 v8, 0x0

    goto :goto_1e9

    :cond_1e4
    const/4 v8, 0x0

    invoke-static {v10, v8}, Landroid/os/Debug;->getRss(I[J)J

    move-result-wide v2

    :goto_1e9
    move-wide/from16 v23, v2

    .line 865
    .local v23, "rss":J
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v25

    .line 866
    .local v25, "endTime":J
    iget-object v4, v11, Lcom/android/server/am/AppProfiler;->mProfilerLock:Ljava/lang/Object;

    monitor-enter v4

    .line 867
    cmp-long v0, v23, v0

    if-eqz v0, :cond_258

    :try_start_1f6
    invoke-virtual {v7}, Lcom/android/server/am/ProcessProfileRecord;->getThread()Landroid/app/IApplicationThread;

    move-result-object v0

    if-eqz v0, :cond_258

    .line 868
    invoke-virtual {v7}, Lcom/android/server/am/ProcessProfileRecord;->getSetProcState()I

    move-result v0

    if-ne v0, v9, :cond_24e

    .line 869
    invoke-virtual {v7}, Lcom/android/server/am/ProcessProfileRecord;->getPid()I

    move-result v0

    if-ne v0, v10, :cond_244

    invoke-virtual {v7}, Lcom/android/server/am/ProcessProfileRecord;->getLastPssTime()J

    move-result-wide v0

    cmp-long v0, v0, v16

    if-nez v0, :cond_244

    .line 870
    add-int/lit8 v14, v14, 0x1

    .line 871
    invoke-virtual {v7}, Lcom/android/server/am/ProcessProfileRecord;->commitNextPssTime()V

    .line 872
    sub-long v27, v25, v18

    .line 873
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v29
    :try_end_21b
    .catchall {:try_start_1f6 .. :try_end_21b} :catchall_238

    .line 872
    move-object/from16 v1, p0

    move-object v2, v7

    move v3, v9

    move-object/from16 v21, v4

    move-wide/from16 v4, v23

    move-object/from16 v31, v7

    move-object v0, v8

    .end local v7    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .local v31, "profile":Lcom/android/server/am/ProcessProfileRecord;
    move-wide/from16 v7, v27

    move v11, v9

    move-wide/from16 v27, v12

    move v12, v10

    .end local v9    # "procState":I
    .end local v10    # "pid":I
    .local v11, "procState":I
    .local v12, "pid":I
    .local v27, "start":J
    move-wide/from16 v9, v29

    :try_start_22e
    invoke-direct/range {v1 .. v10}, Lcom/android/server/am/AppProfiler;->recordRssSampleLPf(Lcom/android/server/am/ProcessProfileRecord;IJIJJ)V

    move v1, v14

    goto/16 :goto_2d7

    .line 887
    :catchall_234
    move-exception v0

    move v1, v14

    goto/16 :goto_2da

    .end local v11    # "procState":I
    .end local v27    # "start":J
    .end local v31    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .restart local v7    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .restart local v9    # "procState":I
    .restart local v10    # "pid":I
    .local v12, "start":J
    :catchall_238
    move-exception v0

    move-object/from16 v21, v4

    move-object/from16 v31, v7

    move v11, v9

    move-wide/from16 v27, v12

    move v12, v10

    move v1, v14

    .end local v7    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .end local v9    # "procState":I
    .end local v10    # "pid":I
    .restart local v11    # "procState":I
    .local v12, "pid":I
    .restart local v27    # "start":J
    .restart local v31    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    goto/16 :goto_2da

    .line 869
    .end local v11    # "procState":I
    .end local v27    # "start":J
    .end local v31    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .restart local v7    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .restart local v9    # "procState":I
    .restart local v10    # "pid":I
    .local v12, "start":J
    :cond_244
    move-object/from16 v21, v4

    move-object/from16 v31, v7

    move-object v0, v8

    move v11, v9

    move-wide/from16 v27, v12

    move v12, v10

    .end local v7    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .end local v9    # "procState":I
    .end local v10    # "pid":I
    .restart local v11    # "procState":I
    .local v12, "pid":I
    .restart local v27    # "start":J
    .restart local v31    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    goto :goto_261

    .line 868
    .end local v11    # "procState":I
    .end local v27    # "start":J
    .end local v31    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .restart local v7    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .restart local v9    # "procState":I
    .restart local v10    # "pid":I
    .local v12, "start":J
    :cond_24e
    move-object/from16 v21, v4

    move-object/from16 v31, v7

    move-object v0, v8

    move v11, v9

    move-wide/from16 v27, v12

    move v12, v10

    .end local v7    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .end local v9    # "procState":I
    .end local v10    # "pid":I
    .restart local v11    # "procState":I
    .local v12, "pid":I
    .restart local v27    # "start":J
    .restart local v31    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    goto :goto_261

    .line 867
    .end local v11    # "procState":I
    .end local v27    # "start":J
    .end local v31    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .restart local v7    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .restart local v9    # "procState":I
    .restart local v10    # "pid":I
    .local v12, "start":J
    :cond_258
    move-object/from16 v21, v4

    move-object/from16 v31, v7

    move-object v0, v8

    move v11, v9

    move-wide/from16 v27, v12

    move v12, v10

    .line 875
    .end local v7    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .end local v9    # "procState":I
    .end local v10    # "pid":I
    .restart local v11    # "procState":I
    .local v12, "pid":I
    .restart local v27    # "start":J
    .restart local v31    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    :goto_261
    invoke-virtual/range {v31 .. v31}, Lcom/android/server/am/ProcessProfileRecord;->abortNextPssTime()V

    .line 876
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_RSS:Z

    if-eqz v1, :cond_2d6

    .line 877
    sget-object v1, Lcom/android/server/am/AppProfiler;->TAG_RSS:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Skipped rss collection of "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 878
    invoke-virtual/range {v31 .. v31}, Lcom/android/server/am/ProcessProfileRecord;->getThread()Landroid/app/IApplicationThread;

    move-result-object v3

    nop

    if-nez v3, :cond_286

    const-string v3, "NO_THREAD "

    goto :goto_288

    :cond_286
    const-string v3, ""

    :goto_288
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 879
    nop

    nop

    if-eqz v22, :cond_292

    const-string v3, "SKIP_RSS_COLLECTION "

    goto :goto_294

    :cond_292
    const-string v3, ""

    :goto_294
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 880
    invoke-virtual/range {v31 .. v31}, Lcom/android/server/am/ProcessProfileRecord;->getPid()I

    move-result v3

    nop

    if-eq v3, v12, :cond_2a1

    const-string v3, "PID_CHANGED "

    goto :goto_2a3

    :cond_2a1
    const-string v3, ""

    :goto_2a3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " initState="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " curState="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 882
    invoke-virtual/range {v31 .. v31}, Lcom/android/server/am/ProcessProfileRecord;->getSetProcState()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 883
    invoke-virtual/range {v31 .. v31}, Lcom/android/server/am/ProcessProfileRecord;->getLastPssTime()J

    move-result-wide v3

    cmp-long v3, v3, v16

    if-eqz v3, :cond_2ca

    .line 884
    const-string v3, "TIME_CHANGED"

    goto :goto_2cc

    :cond_2ca
    const-string v3, ""

    :goto_2cc
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 877
    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2d6
    .catchall {:try_start_22e .. :try_end_2d6} :catchall_234

    .line 887
    :cond_2d6
    move v1, v14

    .end local v14    # "num":I
    .restart local v1    # "num":I
    :goto_2d7
    :try_start_2d7
    monitor-exit v21

    goto :goto_2e4

    :catchall_2d9
    move-exception v0

    :goto_2da
    monitor-exit v21
    :try_end_2db
    .catchall {:try_start_2d7 .. :try_end_2db} :catchall_2d9

    throw v0

    .line 854
    .end local v1    # "num":I
    .end local v11    # "procState":I
    .end local v18    # "startTime":J
    .end local v22    # "skipRSSCollection":Z
    .end local v23    # "rss":J
    .end local v25    # "endTime":J
    .end local v27    # "start":J
    .end local v31    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .restart local v7    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .restart local v9    # "procState":I
    .restart local v10    # "pid":I
    .local v12, "start":J
    .restart local v14    # "num":I
    :cond_2dc
    move-object/from16 v31, v7

    move v11, v9

    move-wide/from16 v27, v12

    const/4 v0, 0x0

    move v12, v10

    .end local v7    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .end local v9    # "procState":I
    .end local v10    # "pid":I
    .restart local v11    # "procState":I
    .local v12, "pid":I
    .restart local v27    # "start":J
    .restart local v31    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    move v1, v14

    .line 889
    .end local v6    # "statType":I
    .end local v11    # "procState":I
    .end local v12    # "pid":I
    .end local v14    # "num":I
    .end local v16    # "lastRssTime":J
    .end local v31    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .restart local v1    # "num":I
    :goto_2e4
    const/4 v14, 0x0

    move-object/from16 v11, p0

    move-wide/from16 v12, v27

    goto/16 :goto_e7

    .line 853
    .end local v1    # "num":I
    .end local v27    # "start":J
    .restart local v10    # "pid":I
    .local v12, "start":J
    .restart local v14    # "num":I
    :catchall_2eb
    move-exception v0

    move-wide/from16 v27, v12

    move v12, v10

    move v2, v12

    .end local v10    # "pid":I
    .local v12, "pid":I
    .restart local v27    # "start":J
    goto :goto_2f5

    .end local v14    # "num":I
    .end local v27    # "start":J
    .restart local v1    # "num":I
    .restart local v2    # "pid":I
    .local v12, "start":J
    :catchall_2f1
    move-exception v0

    move v14, v1

    move-wide/from16 v27, v12

    .end local v1    # "num":I
    .end local v12    # "start":J
    .restart local v14    # "num":I
    .restart local v27    # "start":J
    :goto_2f5
    :try_start_2f5
    monitor-exit v3
    :try_end_2f6
    .catchall {:try_start_2f5 .. :try_end_2f6} :catchall_2f7

    throw v0

    :catchall_2f7
    move-exception v0

    goto :goto_2f5

    .line 768
    .end local v2    # "pid":I
    .end local v14    # "num":I
    .end local v27    # "start":J
    .restart local v12    # "start":J
    :catchall_2f9
    move-exception v0

    move-wide/from16 v27, v12

    move-object v1, v15

    .end local v12    # "start":J
    .restart local v27    # "start":J
    goto :goto_301

    .end local v15    # "memInfo":Lcom/android/internal/util/MemInfoReader;
    .end local v27    # "start":J
    .local v1, "memInfo":Lcom/android/internal/util/MemInfoReader;
    .restart local v12    # "start":J
    :catchall_2fe
    move-exception v0

    move-wide/from16 v27, v12

    .end local v12    # "start":J
    .restart local v27    # "start":J
    :goto_301
    :try_start_301
    monitor-exit v2
    :try_end_302
    .catchall {:try_start_301 .. :try_end_302} :catchall_303

    throw v0

    :catchall_303
    move-exception v0

    goto :goto_301
.end method

.method private deferPssForActivityStart()V
    .registers 5

    .line 1236
    iget-wide v0, p0, Lcom/android/server/am/AppProfiler;->mPssDeferralTime:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_2b

    .line 1237
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_PSS:Z

    if-eqz v0, :cond_13

    .line 1238
    sget-object v0, Lcom/android/server/am/AppProfiler;->TAG_PSS:Ljava/lang/String;

    const-string v1, "Deferring PSS collection for activity start"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1240
    :cond_13
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfilerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1241
    :try_start_16
    invoke-direct {p0}, Lcom/android/server/am/AppProfiler;->deferPssIfNeededLPf()V

    .line 1242
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_16 .. :try_end_1a} :catchall_28

    .line 1243
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mActivityStartingNesting:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    .line 1244
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mBgHandler:Landroid/os/Handler;

    const/4 v1, 0x3

    iget-wide v2, p0, Lcom/android/server/am/AppProfiler;->mPssDeferralTime:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_2b

    .line 1242
    :catchall_28
    move-exception v1

    :try_start_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_29 .. :try_end_2a} :catchall_28

    throw v1

    .line 1246
    :cond_2b
    :goto_2b
    return-void
.end method

.method private deferPssIfNeededLPf()V
    .registers 5
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation

    .line 1229
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mPendingPssOrRssProfiles:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_15

    .line 1230
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mBgHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 1231
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mBgHandler:Landroid/os/Handler;

    iget-wide v2, p0, Lcom/android/server/am/AppProfiler;->mPssDeferralTime:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 1233
    :cond_15
    return-void
.end method

.method private handleMemoryPressureChangedLocked(II)V
    .registers 10
    .param p1, "oldMemFactor"    # I
    .param p2, "newMemFactor"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1988
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v0, Lcom/android/server/am/ActivityManagerService;->mServices:Lcom/android/server/am/ActiveServices;

    .line 1989
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 1988
    const-string/jumbo v4, "mem-pressure-event"

    move v2, p1

    move v3, p2

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/am/ActiveServices;->rescheduleServiceRestartOnMemoryPressureIfNeededLocked(IILjava/lang/String;J)V

    .line 1990
    return-void
.end method

.method private static synthetic lambda$collectPssInBackground$0(Lcom/android/internal/os/ProcessCpuTracker$Stats;)Z
    .registers 5
    .param p0, "st"    # Lcom/android/internal/os/ProcessCpuTracker$Stats;

    .line 641
    iget-wide v0, p0, Lcom/android/internal/os/ProcessCpuTracker$Stats;->vsize:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_10

    iget v0, p0, Lcom/android/internal/os/ProcessCpuTracker$Stats;->uid:I

    const/16 v1, 0x2710

    if-ge v0, v1, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method private static synthetic lambda$collectRssInBackground$1(Lcom/android/internal/os/ProcessCpuTracker$Stats;)Z
    .registers 5
    .param p0, "st"    # Lcom/android/internal/os/ProcessCpuTracker$Stats;

    .line 775
    iget-wide v0, p0, Lcom/android/internal/os/ProcessCpuTracker$Stats;->vsize:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_10

    iget v0, p0, Lcom/android/internal/os/ProcessCpuTracker$Stats;->uid:I

    const/16 v1, 0x2710

    if-ge v0, v1, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method private synthetic lambda$doLowMemReportIfNeededLocked$4(Lcom/android/server/am/ProcessRecord;Ljava/util/ArrayList;JLcom/android/server/am/ProcessRecord;)V
    .registers 15
    .param p1, "dyingProc"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "memInfos"    # Ljava/util/ArrayList;
    .param p3, "now"    # J
    .param p5, "rec"    # Lcom/android/server/am/ProcessRecord;

    .line 1626
    if-eq p5, p1, :cond_8

    invoke-virtual {p5}, Lcom/android/server/am/ProcessRecord;->getThread()Landroid/app/IApplicationThread;

    move-result-object v0

    if-nez v0, :cond_9

    :cond_8
    goto :goto_6b

    .line 1629
    :cond_9
    iget-object v0, p5, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 1630
    .local v0, "state":Lcom/android/server/am/ProcessStateRecord;
    if-eqz p2, :cond_2c

    .line 1631
    new-instance v8, Lcom/android/server/am/ProcessMemInfo;

    iget-object v2, p5, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    invoke-virtual {p5}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v3

    .line 1632
    invoke-virtual {v0}, Lcom/android/server/am/ProcessStateRecord;->getSetAdj()I

    move-result v4

    invoke-virtual {v0}, Lcom/android/server/am/ProcessStateRecord;->getSetProcState()I

    move-result v5

    .line 1633
    invoke-virtual {v0}, Lcom/android/server/am/ProcessStateRecord;->getAdjType()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0}, Lcom/android/server/am/ProcessStateRecord;->makeAdjReason()Ljava/lang/String;

    move-result-object v7

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Lcom/android/server/am/ProcessMemInfo;-><init>(Ljava/lang/String;IIILjava/lang/String;Ljava/lang/String;)V

    .line 1631
    invoke-virtual {p2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1635
    :cond_2c
    iget-object v1, p5, Lcom/android/server/am/ProcessRecord;->mProfile:Lcom/android/server/am/ProcessProfileRecord;

    .line 1636
    .local v1, "profile":Lcom/android/server/am/ProcessProfileRecord;
    invoke-virtual {v1}, Lcom/android/server/am/ProcessProfileRecord;->getLastLowMemory()J

    move-result-wide v2

    iget-object v4, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v4, v4, Lcom/android/server/am/ActivityManagerService;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v4, v4, Lcom/android/server/am/ActivityManagerConstants;->GC_MIN_INTERVAL:J

    add-long/2addr v2, v4

    cmp-long v2, v2, p3

    if-gtz v2, :cond_6a

    .line 1640
    iget-object v2, p0, Lcom/android/server/am/AppProfiler;->mProfilerLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1641
    :try_start_40
    invoke-virtual {v0}, Lcom/android/server/am/ProcessStateRecord;->getSetAdj()I

    move-result v3

    const/16 v4, 0x190

    if-gt v3, v4, :cond_50

    .line 1642
    const-wide/16 v3, 0x0

    invoke-virtual {v1, v3, v4}, Lcom/android/server/am/ProcessProfileRecord;->setLastRequestedGc(J)V

    goto :goto_57

    .line 1650
    :catchall_4e
    move-exception v3

    goto :goto_68

    .line 1644
    :cond_50
    invoke-virtual {v1}, Lcom/android/server/am/ProcessProfileRecord;->getLastLowMemory()J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Lcom/android/server/am/ProcessProfileRecord;->setLastRequestedGc(J)V

    .line 1646
    :goto_57
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Lcom/android/server/am/ProcessProfileRecord;->setReportLowMemory(Z)V

    .line 1647
    invoke-virtual {v1, p3, p4}, Lcom/android/server/am/ProcessProfileRecord;->setLastLowMemory(J)V

    .line 1648
    iget-object v3, p0, Lcom/android/server/am/AppProfiler;->mProcessesToGc:Ljava/util/ArrayList;

    invoke-virtual {v3, p5}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 1649
    invoke-direct {p0, p5}, Lcom/android/server/am/AppProfiler;->addProcessToGcListLPf(Lcom/android/server/am/ProcessRecord;)V

    .line 1650
    monitor-exit v2

    goto :goto_6a

    :goto_68
    monitor-exit v2
    :try_end_69
    .catchall {:try_start_40 .. :try_end_69} :catchall_4e

    throw v3

    .line 1652
    :cond_6a
    :goto_6a
    return-void

    .line 1627
    .end local v0    # "state":Lcom/android/server/am/ProcessStateRecord;
    .end local v1    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    :goto_6b
    return-void
.end method

.method private static synthetic lambda$getCpuStats$6(Ljava/util/function/Predicate;Lcom/android/internal/os/ProcessCpuTracker$Stats;)Z
    .registers 3
    .param p0, "predicate"    # Ljava/util/function/Predicate;
    .param p1, "st"    # Lcom/android/internal/os/ProcessCpuTracker$Stats;

    .line 2268
    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static synthetic lambda$reportMemUsage$5(Lcom/android/internal/os/ProcessCpuTracker$Stats;)Z
    .registers 5
    .param p0, "st"    # Lcom/android/internal/os/ProcessCpuTracker$Stats;

    .line 1673
    iget-wide v0, p0, Lcom/android/internal/os/ProcessCpuTracker$Stats;->vsize:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method private synthetic lambda$requestPssAllProcsLPr$2(ZZJLcom/android/server/am/ProcessRecord;)V
    .registers 15
    .param p1, "memLowered"    # Z
    .param p2, "always"    # Z
    .param p3, "now"    # J
    .param p5, "app"    # Lcom/android/server/am/ProcessRecord;

    .line 1290
    iget-object v6, p5, Lcom/android/server/am/ProcessRecord;->mProfile:Lcom/android/server/am/ProcessProfileRecord;

    .line 1291
    .local v6, "profile":Lcom/android/server/am/ProcessProfileRecord;
    invoke-virtual {v6}, Lcom/android/server/am/ProcessProfileRecord;->getThread()Landroid/app/IApplicationThread;

    move-result-object v0

    if-eqz v0, :cond_48

    .line 1292
    invoke-virtual {v6}, Lcom/android/server/am/ProcessProfileRecord;->getSetProcState()I

    move-result v0

    const/16 v1, 0x14

    if-ne v0, v1, :cond_11

    goto :goto_48

    .line 1295
    :cond_11
    invoke-virtual {v6}, Lcom/android/server/am/ProcessProfileRecord;->getLastStateTime()J

    move-result-wide v7

    .line 1296
    .local v7, "lastStateTime":J
    if-nez p1, :cond_28

    if-eqz p2, :cond_20

    const-wide/16 v0, 0x3e8

    add-long/2addr v0, v7

    cmp-long v0, p3, v0

    if-gtz v0, :cond_28

    :cond_20
    const-wide/32 v0, 0x124f80

    add-long/2addr v0, v7

    cmp-long v0, p3, v0

    if-lez v0, :cond_47

    .line 1299
    :cond_28
    invoke-virtual {v6}, Lcom/android/server/am/ProcessProfileRecord;->getSetProcState()I

    move-result v0

    invoke-virtual {v6, v0}, Lcom/android/server/am/ProcessProfileRecord;->setPssProcState(I)V

    .line 1300
    if-eqz p2, :cond_33

    const/4 v0, 0x2

    goto :goto_34

    .line 1301
    :cond_33
    const/4 v0, 0x1

    .line 1300
    :goto_34
    invoke-virtual {v6, v0}, Lcom/android/server/am/ProcessProfileRecord;->setPssStatType(I)V

    .line 1302
    invoke-virtual {v6}, Lcom/android/server/am/ProcessProfileRecord;->getSetProcState()I

    move-result v1

    const/4 v5, 0x1

    move-object v0, p0

    move-object v2, v6

    move-wide v3, p3

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/am/AppProfiler;->updateNextPssTimeLPf(ILcom/android/server/am/ProcessProfileRecord;JZ)V

    .line 1303
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mPendingPssOrRssProfiles:Ljava/util/ArrayList;

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1305
    :cond_47
    return-void

    .line 1293
    .end local v7    # "lastStateTime":J
    :cond_48
    :goto_48
    return-void
.end method

.method private static synthetic lambda$updateLowMemStateLSP$3(Lcom/android/server/am/ProcessRecord;)V
    .registers 7
    .param p0, "app"    # Lcom/android/server/am/ProcessRecord;

    .line 1432
    iget-object v0, p0, Lcom/android/server/am/ProcessRecord;->mProfile:Lcom/android/server/am/ProcessProfileRecord;

    .line 1434
    .local v0, "profile":Lcom/android/server/am/ProcessProfileRecord;
    iget-object v1, p0, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 1435
    .local v1, "state":Lcom/android/server/am/ProcessStateRecord;
    invoke-virtual {v1}, Lcom/android/server/am/ProcessStateRecord;->hasProcStateChanged()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_e

    .line 1436
    invoke-virtual {v1, v3}, Lcom/android/server/am/ProcessStateRecord;->setProcStateChanged(Z)V

    .line 1438
    :cond_e
    iget-object v2, p0, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v2}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v2

    .line 1439
    .local v2, "procState":I
    const/4 v4, 0x7

    if-lt v2, v4, :cond_1b

    const/16 v4, 0x10

    if-lt v2, v4, :cond_24

    :cond_1b
    iget-object v4, p0, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 1442
    invoke-virtual {v4}, Lcom/android/server/am/ProcessStateRecord;->isSystemNoUi()Z

    move-result v4

    nop

    if-eqz v4, :cond_3f

    :cond_24
    iget-object v4, p0, Lcom/android/server/am/ProcessRecord;->mProfile:Lcom/android/server/am/ProcessProfileRecord;

    .line 1443
    invoke-virtual {v4}, Lcom/android/server/am/ProcessProfileRecord;->hasPendingUiClean()Z

    move-result v4

    if-eqz v4, :cond_3f

    .line 1447
    invoke-virtual {p0}, Lcom/android/server/am/ProcessRecord;->getThread()Landroid/app/IApplicationThread;

    move-result-object v4

    move-object v5, v4

    .local v5, "thread":Landroid/app/IApplicationThread;
    if-eqz v4, :cond_3f

    .line 1449
    const/16 v4, 0x14

    :try_start_35
    invoke-interface {v5, v4}, Landroid/app/IApplicationThread;->scheduleTrimMemory(I)V

    .line 1451
    iget-object v4, p0, Lcom/android/server/am/ProcessRecord;->mProfile:Lcom/android/server/am/ProcessProfileRecord;

    invoke-virtual {v4, v3}, Lcom/android/server/am/ProcessProfileRecord;->setPendingUiClean(Z)V
    :try_end_3d
    .catch Landroid/os/RemoteException; {:try_start_35 .. :try_end_3d} :catch_3e

    .line 1454
    goto :goto_3f

    .line 1452
    :catch_3e
    move-exception v3

    .line 1457
    .end local v5    # "thread":Landroid/app/IApplicationThread;
    :cond_3f
    :goto_3f
    return-void
.end method

.method private static makeHeapDumpUri(Ljava/lang/String;)Landroid/net/Uri;
    .registers 3
    .param p0, "procName"    # Ljava/lang/String;

    .line 1196
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "content://com.android.shell.heapdump/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "_javaheap.bin"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method private performAppGcLPf(Lcom/android/server/am/ProcessRecord;)V
    .registers 5
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation

    .line 1500
    :try_start_0
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mProfile:Lcom/android/server/am/ProcessProfileRecord;

    .line 1501
    .local v0, "profile":Lcom/android/server/am/ProcessProfileRecord;
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/android/server/am/ProcessProfileRecord;->setLastRequestedGc(J)V

    .line 1502
    invoke-virtual {v0}, Lcom/android/server/am/ProcessProfileRecord;->getThread()Landroid/app/IApplicationThread;

    move-result-object v1

    .line 1503
    .local v1, "thread":Landroid/app/IApplicationThread;
    if-eqz v1, :cond_22

    .line 1504
    invoke-virtual {v0}, Lcom/android/server/am/ProcessProfileRecord;->getReportLowMemory()Z

    move-result v2

    if-eqz v2, :cond_1f

    .line 1505
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/android/server/am/ProcessProfileRecord;->setReportLowMemory(Z)V

    .line 1506
    invoke-interface {v1}, Landroid/app/IApplicationThread;->scheduleLowMemory()V

    goto :goto_22

    .line 1511
    .end local v0    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .end local v1    # "thread":Landroid/app/IApplicationThread;
    :catch_1d
    move-exception v0

    goto :goto_23

    .line 1508
    .restart local v0    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .restart local v1    # "thread":Landroid/app/IApplicationThread;
    :cond_1f
    invoke-interface {v1}, Landroid/app/IApplicationThread;->processInBackground()V
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_22} :catch_1d

    .line 1513
    .end local v0    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .end local v1    # "thread":Landroid/app/IApplicationThread;
    :cond_22
    :goto_22
    nop

    .line 1514
    :goto_23
    return-void
.end method

.method private performAppGcsLPf()V
    .registers 7
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation

    .line 1522
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProcessesToGc:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-gtz v0, :cond_9

    .line 1523
    return-void

    .line 1525
    :cond_9
    :goto_9
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProcessesToGc:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_4a

    .line 1526
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProcessesToGc:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/am/ProcessRecord;

    .line 1527
    .local v0, "proc":Lcom/android/server/am/ProcessRecord;
    iget-object v1, v0, Lcom/android/server/am/ProcessRecord;->mProfile:Lcom/android/server/am/ProcessProfileRecord;

    .line 1528
    .local v1, "profile":Lcom/android/server/am/ProcessProfileRecord;
    invoke-virtual {v1}, Lcom/android/server/am/ProcessProfileRecord;->getCurRawAdj()I

    move-result v2

    const/16 v3, 0xc8

    if-gt v2, v3, :cond_2c

    .line 1529
    invoke-virtual {v1}, Lcom/android/server/am/ProcessProfileRecord;->getReportLowMemory()Z

    move-result v2

    if-eqz v2, :cond_2b

    goto :goto_2c

    .line 1544
    .end local v0    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v1    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    :cond_2b
    goto :goto_9

    .line 1530
    .restart local v0    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v1    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    :cond_2c
    :goto_2c
    invoke-virtual {v1}, Lcom/android/server/am/ProcessProfileRecord;->getLastRequestedGc()J

    move-result-wide v2

    iget-object v4, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v4, v4, Lcom/android/server/am/ActivityManagerService;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v4, v4, Lcom/android/server/am/ActivityManagerConstants;->GC_MIN_INTERVAL:J

    add-long/2addr v2, v4

    .line 1531
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-gtz v2, :cond_46

    .line 1534
    invoke-direct {p0, v0}, Lcom/android/server/am/AppProfiler;->performAppGcLPf(Lcom/android/server/am/ProcessRecord;)V

    .line 1535
    invoke-virtual {p0}, Lcom/android/server/am/AppProfiler;->scheduleAppGcsLPf()V

    .line 1536
    return-void

    .line 1540
    :cond_46
    invoke-direct {p0, v0}, Lcom/android/server/am/AppProfiler;->addProcessToGcListLPf(Lcom/android/server/am/ProcessRecord;)V

    .line 1541
    nop

    .line 1546
    .end local v0    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v1    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    :cond_4a
    invoke-virtual {p0}, Lcom/android/server/am/AppProfiler;->scheduleAppGcsLPf()V

    .line 1547
    return-void
.end method

.method private recordPssSampleLPf(Lcom/android/server/am/ProcessProfileRecord;IJJJJIJJ)V
    .registers 49
    .param p1, "profile"    # Lcom/android/server/am/ProcessProfileRecord;
    .param p2, "procState"    # I
    .param p3, "pss"    # J
    .param p5, "uss"    # J
    .param p7, "swapPss"    # J
    .param p9, "rss"    # J
    .param p11, "statType"    # I
    .param p12, "pssDuration"    # J
    .param p14, "now"    # J
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation

    .line 916
    move-object/from16 v0, p0

    move-object/from16 v12, p1

    move-wide/from16 v13, p3

    move-wide/from16 v10, p7

    move-wide/from16 v8, p9

    iget-object v15, v12, Lcom/android/server/am/ProcessProfileRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    .line 917
    .local v15, "proc":Lcom/android/server/am/ProcessRecord;
    nop

    .line 918
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessProfileRecord;->getPid()I

    move-result v16

    iget v1, v15, Lcom/android/server/am/ProcessRecord;->uid:I

    iget-object v2, v15, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    const-wide/16 v31, 0x400

    mul-long v19, v13, v31

    mul-long v21, p5, v31

    mul-long v23, v10, v31

    mul-long v25, v8, v31

    .line 917
    move/from16 v17, v1

    move-object/from16 v18, v2

    move/from16 v27, p11

    move/from16 v28, p2

    move-wide/from16 v29, p12

    invoke-static/range {v16 .. v30}, Lcom/android/server/am/EventLogTags;->writeAmPss(IILjava/lang/String;JJJJIIJ)V

    .line 920
    move-wide/from16 v6, p14

    invoke-virtual {v12, v6, v7}, Lcom/android/server/am/ProcessProfileRecord;->setLastPssTime(J)V

    .line 921
    const/16 v16, 0x1

    move-object/from16 v1, p1

    move-wide/from16 v2, p3

    move-wide/from16 v4, p5

    move-wide/from16 v6, p9

    move/from16 v8, v16

    move/from16 v9, p11

    move-wide/from16 v10, p12

    invoke-virtual/range {v1 .. v11}, Lcom/android/server/am/ProcessProfileRecord;->addPss(JJJZIJ)V

    .line 922
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_PSS:Z

    if-eqz v1, :cond_83

    .line 923
    sget-object v1, Lcom/android/server/am/AppProfiler;->TAG_PSS:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "pss of "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 924
    invoke-virtual {v15}, Lcom/android/server/am/ProcessRecord;->toShortString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " lastPss="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 925
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessProfileRecord;->getLastPss()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " state="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 926
    invoke-static/range {p2 .. p2}, Lcom/android/server/am/ProcessList;->makeProcStateString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 923
    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 928
    :cond_83
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessProfileRecord;->getInitialIdlePssOrRss()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_90

    .line 929
    invoke-virtual {v12, v13, v14}, Lcom/android/server/am/ProcessProfileRecord;->setInitialIdlePssOrRss(J)V

    .line 931
    :cond_90
    invoke-virtual {v12, v13, v14}, Lcom/android/server/am/ProcessProfileRecord;->setLastPss(J)V

    .line 932
    move-wide/from16 v1, p7

    invoke-virtual {v12, v1, v2}, Lcom/android/server/am/ProcessProfileRecord;->setLastSwapPss(J)V

    .line 933
    const/16 v3, 0xe

    move/from16 v4, p2

    if-lt v4, v3, :cond_a4

    .line 934
    invoke-virtual {v12, v13, v14}, Lcom/android/server/am/ProcessProfileRecord;->setLastCachedPss(J)V

    .line 935
    invoke-virtual {v12, v1, v2}, Lcom/android/server/am/ProcessProfileRecord;->setLastCachedSwapPss(J)V

    .line 937
    :cond_a4
    move-wide/from16 v5, p9

    invoke-virtual {v12, v5, v6}, Lcom/android/server/am/ProcessProfileRecord;->setLastRss(J)V

    .line 939
    iget-object v3, v0, Lcom/android/server/am/AppProfiler;->mMemWatchProcesses:Lcom/android/internal/app/ProcessMap;

    .line 940
    invoke-virtual {v3}, Lcom/android/internal/app/ProcessMap;->getMap()Landroid/util/ArrayMap;

    move-result-object v3

    iget-object v7, v15, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    invoke-virtual {v3, v7}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/SparseArray;

    .line 941
    .local v3, "watchUids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;>;"
    const/4 v7, 0x0

    .line 942
    .local v7, "check":Ljava/lang/Long;
    const/4 v8, 0x0

    if-eqz v3, :cond_d3

    .line 943
    iget v9, v15, Lcom/android/server/am/ProcessRecord;->uid:I

    invoke-virtual {v3, v9}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/util/Pair;

    .line 944
    .local v9, "val":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;"
    if-nez v9, :cond_cc

    .line 945
    invoke-virtual {v3, v8}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v10

    move-object v9, v10

    check-cast v9, Landroid/util/Pair;

    .line 947
    :cond_cc
    if-eqz v9, :cond_d3

    .line 948
    iget-object v10, v9, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v7, v10

    check-cast v7, Ljava/lang/Long;

    .line 951
    .end local v9    # "val":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;"
    :cond_d3
    if-eqz v7, :cond_139

    .line 952
    mul-long v9, v13, v31

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v16

    cmp-long v9, v9, v16

    if-ltz v9, :cond_139

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessProfileRecord;->getThread()Landroid/app/IApplicationThread;

    move-result-object v9

    if-eqz v9, :cond_139

    iget-object v9, v0, Lcom/android/server/am/AppProfiler;->mMemWatchDumpProcName:Ljava/lang/String;

    if-nez v9, :cond_139

    .line 954
    sget-boolean v9, Landroid/os/Build;->IS_DEBUGGABLE:Z

    const-string v10, " exceeded pss limit "

    const-string v11, "Process "

    const-string v8, "ActivityManager"

    if-nez v9, :cond_f9

    invoke-virtual {v15}, Lcom/android/server/am/ProcessRecord;->isDebuggable()Z

    move-result v9

    if-eqz v9, :cond_fa

    :cond_f9
    goto :goto_118

    .line 958
    :cond_fa
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, ", but debugging not enabled"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_139

    .line 955
    :goto_118
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, "; reporting"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 956
    const/4 v8, 0x0

    invoke-virtual {v0, v12, v8}, Lcom/android/server/am/AppProfiler;->startHeapDumpLPf(Lcom/android/server/am/ProcessProfileRecord;Z)V

    .line 963
    :cond_139
    :goto_139
    return-void
.end method

.method private recordRssSampleLPf(Lcom/android/server/am/ProcessProfileRecord;IJIJJ)V
    .registers 43
    .param p1, "profile"    # Lcom/android/server/am/ProcessProfileRecord;
    .param p2, "procState"    # I
    .param p3, "rss"    # J
    .param p5, "statType"    # I
    .param p6, "rssDuration"    # J
    .param p8, "now"    # J
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation

    .line 978
    move-object/from16 v0, p0

    move-object/from16 v12, p1

    move-wide/from16 v13, p3

    iget-object v15, v12, Lcom/android/server/am/ProcessProfileRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    .line 983
    .local v15, "proc":Lcom/android/server/am/ProcessRecord;
    nop

    .line 984
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessProfileRecord;->getPid()I

    move-result v16

    iget v1, v15, Lcom/android/server/am/ProcessRecord;->uid:I

    iget-object v2, v15, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    const-wide/16 v31, 0x400

    mul-long v25, v13, v31

    .line 983
    const-wide/16 v19, 0x0

    const-wide/16 v21, 0x0

    const-wide/16 v23, 0x0

    move/from16 v17, v1

    move-object/from16 v18, v2

    move/from16 v27, p5

    move/from16 v28, p2

    move-wide/from16 v29, p6

    invoke-static/range {v16 .. v30}, Lcom/android/server/am/EventLogTags;->writeAmPss(IILjava/lang/String;JJJJIIJ)V

    .line 986
    move-wide/from16 v10, p8

    invoke-virtual {v12, v10, v11}, Lcom/android/server/am/ProcessProfileRecord;->setLastPssTime(J)V

    .line 988
    const-wide/16 v4, 0x0

    const/4 v8, 0x1

    const-wide/16 v2, 0x0

    move-object/from16 v1, p1

    move-wide/from16 v6, p3

    move/from16 v9, p5

    move-wide/from16 v10, p6

    invoke-virtual/range {v1 .. v11}, Lcom/android/server/am/ProcessProfileRecord;->addPss(JJJZIJ)V

    .line 989
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_RSS:Z

    if-eqz v1, :cond_7c

    .line 990
    sget-object v1, Lcom/android/server/am/AppProfiler;->TAG_RSS:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "rss of "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 991
    invoke-virtual {v15}, Lcom/android/server/am/ProcessRecord;->toShortString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " lastRss="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 992
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessProfileRecord;->getLastRss()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " state="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 993
    invoke-static/range {p2 .. p2}, Lcom/android/server/am/ProcessList;->makeProcStateString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 990
    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 995
    :cond_7c
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessProfileRecord;->getInitialIdlePssOrRss()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_89

    .line 996
    invoke-virtual {v12, v13, v14}, Lcom/android/server/am/ProcessProfileRecord;->setInitialIdlePssOrRss(J)V

    .line 998
    :cond_89
    invoke-virtual {v12, v13, v14}, Lcom/android/server/am/ProcessProfileRecord;->setLastRss(J)V

    .line 999
    const/16 v1, 0xe

    move/from16 v2, p2

    if-lt v2, v1, :cond_95

    .line 1000
    invoke-virtual {v12, v13, v14}, Lcom/android/server/am/ProcessProfileRecord;->setLastCachedRss(J)V

    .line 1003
    :cond_95
    iget-object v1, v0, Lcom/android/server/am/AppProfiler;->mMemWatchProcesses:Lcom/android/internal/app/ProcessMap;

    .line 1004
    invoke-virtual {v1}, Lcom/android/internal/app/ProcessMap;->getMap()Landroid/util/ArrayMap;

    move-result-object v1

    iget-object v3, v15, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/SparseArray;

    .line 1005
    .local v1, "watchUids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;>;"
    const/4 v3, 0x0

    .line 1006
    .local v3, "check":Ljava/lang/Long;
    const/4 v4, 0x0

    if-eqz v1, :cond_bf

    .line 1007
    iget v5, v15, Lcom/android/server/am/ProcessRecord;->uid:I

    invoke-virtual {v1, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/util/Pair;

    .line 1008
    .local v5, "val":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;"
    if-nez v5, :cond_b8

    .line 1009
    invoke-virtual {v1, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    move-object v5, v6

    check-cast v5, Landroid/util/Pair;

    .line 1011
    :cond_b8
    if-eqz v5, :cond_bf

    .line 1012
    iget-object v6, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v3, v6

    check-cast v3, Ljava/lang/Long;

    .line 1016
    .end local v5    # "val":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;"
    :cond_bf
    if-eqz v3, :cond_12d

    .line 1017
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessProfileRecord;->getPid()I

    move-result v5

    const/4 v6, 0x0

    invoke-static {v5, v6, v6}, Landroid/os/Debug;->getPss(I[J[J)J

    move-result-wide v5

    .line 1018
    .local v5, "pss":J
    mul-long v31, v31, v5

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    cmp-long v7, v31, v7

    if-ltz v7, :cond_12d

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessProfileRecord;->getThread()Landroid/app/IApplicationThread;

    move-result-object v7

    if-eqz v7, :cond_12d

    iget-object v7, v0, Lcom/android/server/am/AppProfiler;->mMemWatchDumpProcName:Ljava/lang/String;

    if-nez v7, :cond_12d

    .line 1020
    sget-boolean v7, Landroid/os/Build;->IS_DEBUGGABLE:Z

    const-string v8, " exceeded pss limit "

    const-string v9, "Process "

    const-string v10, "ActivityManager"

    if-nez v7, :cond_ee

    invoke-virtual {v15}, Lcom/android/server/am/ProcessRecord;->isDebuggable()Z

    move-result v7

    if-eqz v7, :cond_ef

    :cond_ee
    goto :goto_10d

    .line 1024
    :cond_ef
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, ", but debugging not enabled"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v10, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_12d

    .line 1021
    :goto_10d
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, "; reporting"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v10, v7}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1022
    invoke-virtual {v0, v12, v4}, Lcom/android/server/am/AppProfiler;->startHeapDumpLPf(Lcom/android/server/am/ProcessProfileRecord;Z)V

    .line 1029
    .end local v5    # "pss":J
    :cond_12d
    :goto_12d
    return-void
.end method

.method private requestPssLPf(Lcom/android/server/am/ProcessProfileRecord;I)Z
    .registers 10
    .param p1, "profile"    # Lcom/android/server/am/ProcessProfileRecord;
    .param p2, "procState"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation

    .line 1204
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mPendingPssOrRssProfiles:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    .line 1205
    return v1

    .line 1207
    :cond_a
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mPendingPssOrRssProfiles:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_51

    .line 1208
    iget-wide v3, p0, Lcom/android/server/am/AppProfiler;->mPssDeferralTime:J

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-lez v0, :cond_26

    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mActivityStartingNesting:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-lez v0, :cond_26

    .line 1209
    iget-wide v3, p0, Lcom/android/server/am/AppProfiler;->mPssDeferralTime:J

    goto :goto_27

    :cond_26
    move-wide v3, v5

    :goto_27
    nop

    .line 1210
    .local v3, "deferral":J
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_PSS:Z

    if-eqz v0, :cond_4c

    cmp-long v0, v3, v5

    if-lez v0, :cond_4c

    .line 1211
    sget-object v0, Lcom/android/server/am/AppProfiler;->TAG_PSS:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "requestPssLPf() deferring PSS request by "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, " ms"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1214
    :cond_4c
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mBgHandler:Landroid/os/Handler;

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 1216
    .end local v3    # "deferral":J
    :cond_51
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_PSS:Z

    if-eqz v0, :cond_6d

    sget-object v0, Lcom/android/server/am/AppProfiler;->TAG_PSS:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Requesting pss of: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p1, Lcom/android/server/am/ProcessProfileRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1217
    :cond_6d
    invoke-virtual {p1, p2}, Lcom/android/server/am/ProcessProfileRecord;->setPssProcState(I)V

    .line 1218
    invoke-virtual {p1, v1}, Lcom/android/server/am/ProcessProfileRecord;->setPssStatType(I)V

    .line 1219
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mPendingPssOrRssProfiles:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1220
    return v2
.end method

.method private scheduleTrimMemoryLSP(Lcom/android/server/am/ProcessRecord;ILjava/lang/String;)V
    .registers 8
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "level"    # I
    .param p3, "msg"    # Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 1476
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mProfile:Lcom/android/server/am/ProcessProfileRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessProfileRecord;->getTrimMemoryLevel()I

    move-result v0

    nop

    if-ge v0, p2, :cond_48

    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getThread()Landroid/app/IApplicationThread;

    move-result-object v0

    move-object v1, v0

    .local v1, "thread":Landroid/app/IApplicationThread;
    if-eqz v0, :cond_48

    .line 1478
    :try_start_10
    sget-boolean v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_SWITCH:Z

    if-nez v0, :cond_18

    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ:Z

    if-eqz v0, :cond_39

    :cond_18
    goto :goto_1b

    .line 1484
    :catch_19
    move-exception v0

    goto :goto_48

    .line 1479
    :goto_1b
    sget-object v0, Lcom/android/server/am/AppProfiler;->TAG_OOM_ADJ:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p1, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1481
    :cond_39
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mOomAdjuster:Lcom/android/server/am/OomAdjuster;

    iget-object v0, v0, Lcom/android/server/am/OomAdjuster;->mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;

    const/16 v2, 0xd

    invoke-virtual {v0, p1, v2}, Lcom/android/server/am/CachedAppOptimizer;->unfreezeTemporarily(Lcom/android/server/am/ProcessRecord;I)V

    .line 1483
    invoke-interface {v1, p2}, Landroid/app/IApplicationThread;->scheduleTrimMemory(I)V
    :try_end_47
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_47} :catch_19

    .line 1485
    nop

    .line 1487
    .end local v1    # "thread":Landroid/app/IApplicationThread;
    :cond_48
    :goto_48
    return-void
.end method

.method private stopDeferPss()V
    .registers 5

    .line 1249
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mActivityStartingNesting:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result v0

    .line 1250
    .local v0, "nesting":I
    if-gtz v0, :cond_31

    .line 1251
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_PSS:Z

    if-eqz v1, :cond_22

    .line 1252
    sget-object v1, Lcom/android/server/am/AppProfiler;->TAG_PSS:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "PSS activity start deferral interval ended; now "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1255
    :cond_22
    if-gez v0, :cond_4b

    .line 1256
    const-string v1, "ActivityManager"

    const-string v2, "Activity start nesting undercount!"

    invoke-static {v1, v2}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 1257
    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mActivityStartingNesting:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    goto :goto_4b

    .line 1260
    :cond_31
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_PSS:Z

    if-eqz v1, :cond_4b

    .line 1261
    sget-object v1, Lcom/android/server/am/AppProfiler;->TAG_PSS:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Still deferring PSS, nesting="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1264
    :cond_4b
    :goto_4b
    return-void
.end method

.method private stopProfilerLPf(Lcom/android/server/am/ProcessRecord;I)V
    .registers 7
    .param p1, "proc"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "profileType"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation

    .line 1994
    if-eqz p1, :cond_a

    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v0}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfileProc()Lcom/android/server/am/ProcessRecord;

    move-result-object v0

    if-ne p1, v0, :cond_15

    .line 1995
    :cond_a
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v0}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfileProc()Lcom/android/server/am/ProcessRecord;

    move-result-object p1

    .line 1996
    iget p2, p0, Lcom/android/server/am/AppProfiler;->mProfileType:I

    .line 1997
    invoke-virtual {p0}, Lcom/android/server/am/AppProfiler;->clearProfilerLPf()V

    .line 1999
    :cond_15
    if-nez p1, :cond_18

    .line 2000
    return-void

    .line 2002
    :cond_18
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mProfile:Lcom/android/server/am/ProcessProfileRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessProfileRecord;->getThread()Landroid/app/IApplicationThread;

    move-result-object v0

    .line 2003
    .local v0, "thread":Landroid/app/IApplicationThread;
    if-nez v0, :cond_21

    .line 2004
    return-void

    .line 2007
    :cond_21
    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_23
    invoke-interface {v0, v1, v2, p2}, Landroid/app/IApplicationThread;->profilerControl(ZLandroid/app/ProfilerInfo;I)V
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_23 .. :try_end_26} :catch_28

    .line 2010
    nop

    .line 2011
    return-void

    .line 2008
    :catch_28
    move-exception v1

    .line 2009
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Process disappeared"

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private trimMemoryUiHiddenIfNecessaryLSP(Lcom/android/server/am/ProcessRecord;)V
    .registers 4
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 1462
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v0

    const/4 v1, 0x7

    nop

    if-ge v0, v1, :cond_12

    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 1463
    invoke-virtual {v0}, Lcom/android/server/am/ProcessStateRecord;->isSystemNoUi()Z

    move-result v0

    if-eqz v0, :cond_27

    :cond_12
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mProfile:Lcom/android/server/am/ProcessProfileRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessProfileRecord;->hasPendingUiClean()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 1467
    const/16 v0, 0x14

    const-string v1, "Trimming memory of bg-ui "

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/am/AppProfiler;->scheduleTrimMemoryLSP(Lcom/android/server/am/ProcessRecord;ILjava/lang/String;)V

    .line 1469
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mProfile:Lcom/android/server/am/ProcessProfileRecord;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/server/am/ProcessProfileRecord;->setPendingUiClean(Z)V

    .line 1471
    :cond_27
    return-void
.end method


# virtual methods
.method clearProfilerLPf()V
    .registers 3
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation

    .line 2015
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v0}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfilerInfo()Landroid/app/ProfilerInfo;

    move-result-object v0

    nop

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    .line 2016
    invoke-virtual {v0}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfilerInfo()Landroid/app/ProfilerInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/app/ProfilerInfo;->profileFd:Landroid/os/ParcelFileDescriptor;

    if-eqz v0, :cond_20

    .line 2018
    :try_start_13
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v0}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfilerInfo()Landroid/app/ProfilerInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/app/ProfilerInfo;->profileFd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_1e} :catch_1f

    .line 2020
    goto :goto_20

    .line 2019
    :catch_1f
    move-exception v0

    .line 2022
    :cond_20
    :goto_20
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/server/am/AppProfiler$ProfileData;->setProfileApp(Ljava/lang/String;)V

    .line 2023
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v0, v1}, Lcom/android/server/am/AppProfiler$ProfileData;->setProfileProc(Lcom/android/server/am/ProcessRecord;)V

    .line 2024
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v0, v1}, Lcom/android/server/am/AppProfiler$ProfileData;->setProfilerInfo(Landroid/app/ProfilerInfo;)V

    .line 2025
    return-void
.end method

.method clearProfilerLPf(Lcom/android/server/am/ProcessRecord;)V
    .registers 3
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation

    .line 2029
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v0}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfileProc()Lcom/android/server/am/ProcessRecord;

    move-result-object v0

    nop

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    .line 2030
    invoke-virtual {v0}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfilerInfo()Landroid/app/ProfilerInfo;

    move-result-object v0

    nop

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    .line 2031
    invoke-virtual {v0}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfileProc()Lcom/android/server/am/ProcessRecord;

    move-result-object v0

    if-eq v0, p1, :cond_1b

    goto :goto_1f

    .line 2034
    :cond_1b
    invoke-virtual {p0}, Lcom/android/server/am/AppProfiler;->clearProfilerLPf()V

    .line 2035
    return-void

    .line 2032
    :cond_1f
    :goto_1f
    return-void
.end method

.method final doLowMemReportIfNeededLocked(Lcom/android/server/am/ProcessRecord;)V
    .registers 15
    .param p1, "dyingProc"    # Lcom/android/server/am/ProcessRecord;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1611
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mProcessList:Lcom/android/server/am/ProcessList;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessList;->haveBackgroundProcessLOSP()Z

    move-result v0

    if-nez v0, :cond_5a

    .line 1612
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    .line 1613
    .local v0, "doReport":Z
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    .line 1614
    .local v7, "now":J
    if-eqz v0, :cond_20

    .line 1615
    iget-wide v1, p0, Lcom/android/server/am/AppProfiler;->mLastMemUsageReportTime:J

    const-wide/32 v3, 0x493e0

    add-long/2addr v1, v3

    cmp-long v1, v7, v1

    if-gez v1, :cond_1e

    .line 1616
    const/4 v0, 0x0

    goto :goto_20

    .line 1618
    :cond_1e
    iput-wide v7, p0, Lcom/android/server/am/AppProfiler;->mLastMemUsageReportTime:J

    .line 1621
    :cond_20
    :goto_20
    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mProcessList:Lcom/android/server/am/ProcessList;

    invoke-virtual {v1}, Lcom/android/server/am/ProcessList;->getLruSizeLOSP()I

    move-result v9

    .line 1622
    .local v9, "lruSize":I
    if-eqz v0, :cond_30

    .line 1623
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v9}, Ljava/util/ArrayList;-><init>(I)V

    goto :goto_31

    :cond_30
    const/4 v1, 0x0

    :goto_31
    move-object v10, v1

    .line 1624
    .local v10, "memInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessMemInfo;>;"
    invoke-static {v9}, Lcom/android/server/am/EventLogTags;->writeAmLowMemory(I)V

    .line 1625
    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v11, v1, Lcom/android/server/am/ActivityManagerService;->mProcessList:Lcom/android/server/am/ProcessList;

    new-instance v12, Lcom/android/server/am/AppProfiler$$ExternalSyntheticLambda4;

    move-object v1, v12

    move-object v2, p0

    move-object v3, p1

    move-object v4, v10

    move-wide v5, v7

    invoke-direct/range {v1 .. v6}, Lcom/android/server/am/AppProfiler$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/am/AppProfiler;Lcom/android/server/am/ProcessRecord;Ljava/util/ArrayList;J)V

    const/4 v1, 0x0

    invoke-virtual {v11, v1, v12}, Lcom/android/server/am/ProcessList;->forEachLruProcessesLOSP(ZLjava/util/function/Consumer;)V

    .line 1653
    if-eqz v0, :cond_5a

    .line 1654
    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    const/16 v2, 0x21

    invoke-virtual {v1, v2, v10}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 1655
    .local v1, "msg":Landroid/os/Message;
    iget-object v2, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v2, v2, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 1658
    .end local v0    # "doReport":Z
    .end local v1    # "msg":Landroid/os/Message;
    .end local v7    # "now":J
    .end local v9    # "lruSize":I
    .end local v10    # "memInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessMemInfo;>;"
    :cond_5a
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfilerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1659
    :try_start_5d
    invoke-virtual {p0}, Lcom/android/server/am/AppProfiler;->scheduleAppGcsLPf()V

    .line 1660
    monitor-exit v0

    .line 1661
    return-void

    .line 1660
    :catchall_62
    move-exception v1

    monitor-exit v0
    :try_end_64
    .catchall {:try_start_5d .. :try_end_64} :catchall_62

    throw v1
.end method

.method dumpHeapFinished(Ljava/lang/String;I)V
    .registers 7
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "callerPid"    # I

    .line 1091
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfilerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1092
    :try_start_3
    iget v1, p0, Lcom/android/server/am/AppProfiler;->mMemWatchDumpPid:I

    if-eq p2, v1, :cond_2f

    .line 1093
    const-string v1, "ActivityManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "dumpHeapFinished: Calling pid "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " does not match last pid "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/android/server/am/AppProfiler;->mMemWatchDumpPid:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1095
    monitor-exit v0

    return-void

    .line 1108
    :catchall_2d
    move-exception v1

    goto :goto_8e

    .line 1097
    :cond_2f
    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mMemWatchDumpUri:Landroid/net/Uri;

    if-eqz v1, :cond_3f

    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mMemWatchDumpUri:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_40

    :cond_3f
    goto :goto_6c

    .line 1102
    :cond_40
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_PSS:Z

    if-eqz v1, :cond_5a

    sget-object v1, Lcom/android/server/am/AppProfiler;->TAG_PSS:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Dump heap finished for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1103
    :cond_5a
    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    const/16 v2, 0x32

    invoke-virtual {v1, v2}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 1107
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Runtime;->gc()V

    .line 1108
    monitor-exit v0

    .line 1109
    return-void

    .line 1098
    :goto_6c
    const-string v1, "ActivityManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "dumpHeapFinished: Calling path "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " does not match last path "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/am/AppProfiler;->mMemWatchDumpUri:Landroid/net/Uri;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1100
    monitor-exit v0

    return-void

    .line 1108
    :goto_8e
    monitor-exit v0
    :try_end_8f
    .catchall {:try_start_3 .. :try_end_8f} :catchall_2d

    throw v1
.end method

.method dumpLastMemoryLevelLocked(Ljava/io/PrintWriter;)V
    .registers 3
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 2575
    iget v0, p0, Lcom/android/server/am/AppProfiler;->mLastMemoryLevel:I

    packed-switch v0, :pswitch_data_2c

    .line 2589
    iget v0, p0, Lcom/android/server/am/AppProfiler;->mLastMemoryLevel:I

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(I)V

    .line 2590
    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_2b

    .line 2586
    :pswitch_10
    const-string v0, "critical)"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2587
    goto :goto_2b

    .line 2583
    :pswitch_16
    const-string/jumbo v0, "low)"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2584
    goto :goto_2b

    .line 2580
    :pswitch_1d
    const-string/jumbo v0, "moderate)"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2581
    goto :goto_2b

    .line 2577
    :pswitch_24
    const-string/jumbo v0, "normal)"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2578
    nop

    .line 2593
    :goto_2b
    return-void

    :pswitch_data_2c
    .packed-switch 0x0
        :pswitch_24
        :pswitch_1d
        :pswitch_16
        :pswitch_10
    .end packed-switch
.end method

.method dumpMemWatchProcessesLPf(Ljava/io/PrintWriter;Z)Z
    .registers 12
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "needSep"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation

    .line 2508
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mMemWatchProcesses:Lcom/android/internal/app/ProcessMap;

    invoke-virtual {v0}, Lcom/android/internal/app/ProcessMap;->getMap()Landroid/util/ArrayMap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v0

    if-lez v0, :cond_b9

    .line 2509
    const-string v0, "  Mem watch processes:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2510
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mMemWatchProcesses:Lcom/android/internal/app/ProcessMap;

    .line 2511
    invoke-virtual {v0}, Lcom/android/internal/app/ProcessMap;->getMap()Landroid/util/ArrayMap;

    move-result-object v0

    .line 2512
    .local v0, "procs":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;>;>;"
    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_1d
    if-ltz v1, :cond_86

    .line 2513
    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 2514
    .local v2, "proc":Ljava/lang/String;
    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/SparseArray;

    .line 2515
    .local v3, "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;>;"
    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    .local v4, "j":I
    :goto_31
    if-ltz v4, :cond_82

    .line 2516
    if-eqz p2, :cond_39

    .line 2517
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 2518
    const/4 p2, 0x0

    .line 2520
    :cond_39
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 2521
    .local v5, "sb":Ljava/lang/StringBuilder;
    const-string v6, "    "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v6, 0x2f

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2522
    invoke-virtual {v3, v4}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v6

    invoke-static {v5, v6}, Landroid/os/UserHandle;->formatUid(Ljava/lang/StringBuilder;I)V

    .line 2523
    invoke-virtual {v3, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/util/Pair;

    .line 2524
    .local v6, "val":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;"
    const-string v7, ": "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v6, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    invoke-static {v7, v8, v5}, Landroid/util/DebugUtils;->sizeValueToString(JLjava/lang/StringBuilder;)Ljava/lang/String;

    .line 2525
    iget-object v7, v6, Landroid/util/Pair;->second:Ljava/lang/Object;

    if-eqz v7, :cond_78

    .line 2526
    const-string v7, ", report to "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v6, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2528
    :cond_78
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2515
    .end local v5    # "sb":Ljava/lang/StringBuilder;
    .end local v6    # "val":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;"
    add-int/lit8 v4, v4, -0x1

    goto :goto_31

    :cond_82
    nop

    .line 2512
    .end local v2    # "proc":Ljava/lang/String;
    .end local v3    # "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;>;"
    .end local v4    # "j":I
    add-int/lit8 v1, v1, -0x1

    goto :goto_1d

    :cond_86
    nop

    .line 2531
    .end local v1    # "i":I
    const-string v1, "  mMemWatchDumpProcName="

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mMemWatchDumpProcName:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2532
    const-string v1, "  mMemWatchDumpUri="

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mMemWatchDumpUri:Landroid/net/Uri;

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 2533
    const-string v1, "  mMemWatchDumpPid="

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/am/AppProfiler;->mMemWatchDumpPid:I

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(I)V

    .line 2534
    const-string v1, "  mMemWatchDumpUid="

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/am/AppProfiler;->mMemWatchDumpUid:I

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(I)V

    .line 2535
    const-string v1, "  mMemWatchIsUserInitiated="

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/am/AppProfiler;->mMemWatchIsUserInitiated:Z

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Z)V

    .line 2537
    .end local v0    # "procs":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;>;>;"
    :cond_b9
    return p2
.end method

.method dumpMemoryLevelsLocked(Ljava/io/PrintWriter;)V
    .registers 4
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 2597
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mAllowLowerMemLevel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/am/AppProfiler;->mAllowLowerMemLevel:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " mLastMemoryLevel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/am/AppProfiler;->mLastMemoryLevel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mLastNumProcesses="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/am/AppProfiler;->mLastNumProcesses:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2600
    return-void
.end method

.method dumpProcessesToGc(Ljava/io/PrintWriter;ZLjava/lang/String;)Z
    .registers 13
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "needSep"    # Z
    .param p3, "dumpPackage"    # Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation

    .line 2732
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProcessesToGc:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_73

    .line 2733
    const/4 v0, 0x0

    .line 2734
    .local v0, "printed":Z
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 2735
    .local v1, "now":J
    const/4 v3, 0x0

    .local v3, "i":I
    iget-object v4, p0, Lcom/android/server/am/AppProfiler;->mProcessesToGc:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    .local v4, "size":I
    :goto_14
    if-ge v3, v4, :cond_73

    .line 2736
    iget-object v5, p0, Lcom/android/server/am/AppProfiler;->mProcessesToGc:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/am/ProcessRecord;

    .line 2737
    .local v5, "proc":Lcom/android/server/am/ProcessRecord;
    if-eqz p3, :cond_2b

    iget-object v6, v5, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget-object v6, v6, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p3, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2b

    .line 2738
    goto :goto_70

    .line 2740
    :cond_2b
    if-nez v0, :cond_39

    .line 2741
    if-eqz p2, :cond_32

    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 2742
    :cond_32
    const/4 p2, 0x1

    .line 2743
    const-string v6, "  Processes that are waiting to GC:"

    invoke-virtual {p1, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2744
    const/4 v0, 0x1

    .line 2746
    :cond_39
    const-string v6, "    Process "

    invoke-virtual {p1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p1, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 2747
    iget-object v6, v5, Lcom/android/server/am/ProcessRecord;->mProfile:Lcom/android/server/am/ProcessProfileRecord;

    .line 2748
    .local v6, "profile":Lcom/android/server/am/ProcessProfileRecord;
    const-string v7, "      lowMem="

    invoke-virtual {p1, v7}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {v6}, Lcom/android/server/am/ProcessProfileRecord;->getReportLowMemory()Z

    move-result v7

    invoke-virtual {p1, v7}, Ljava/io/PrintWriter;->print(Z)V

    .line 2749
    const-string v7, ", last gced="

    invoke-virtual {p1, v7}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2750
    invoke-virtual {v6}, Lcom/android/server/am/ProcessProfileRecord;->getLastRequestedGc()J

    move-result-wide v7

    sub-long v7, v1, v7

    invoke-virtual {p1, v7, v8}, Ljava/io/PrintWriter;->print(J)V

    .line 2751
    const-string v7, " ms ago, last lowMem="

    invoke-virtual {p1, v7}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2752
    invoke-virtual {v6}, Lcom/android/server/am/ProcessProfileRecord;->getLastLowMemory()J

    move-result-wide v7

    sub-long v7, v1, v7

    invoke-virtual {p1, v7, v8}, Ljava/io/PrintWriter;->print(J)V

    .line 2753
    const-string v7, " ms ago"

    invoke-virtual {p1, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2735
    .end local v5    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v6    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    :goto_70
    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    .line 2757
    .end local v0    # "printed":Z
    .end local v1    # "now":J
    .end local v3    # "i":I
    .end local v4    # "size":I
    :cond_73
    return p2
.end method

.method dumpProfileDataLocked(Ljava/io/PrintWriter;Ljava/lang/String;Z)Z
    .registers 6
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "dumpPackage"    # Ljava/lang/String;
    .param p3, "needSep"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 2542
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v0}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfileApp()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2e

    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v0}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfileProc()Lcom/android/server/am/ProcessRecord;

    move-result-object v0

    if-nez v0, :cond_2e

    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    .line 2543
    invoke-virtual {v0}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfilerInfo()Landroid/app/ProfilerInfo;

    move-result-object v0

    nop

    if-eqz v0, :cond_110

    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    .line 2544
    invoke-virtual {v0}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfilerInfo()Landroid/app/ProfilerInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/app/ProfilerInfo;->profileFile:Ljava/lang/String;

    nop

    if-nez v0, :cond_2e

    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    .line 2545
    invoke-virtual {v0}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfilerInfo()Landroid/app/ProfilerInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/app/ProfilerInfo;->profileFd:Landroid/os/ParcelFileDescriptor;

    if-eqz v0, :cond_110

    .line 2546
    :cond_2e
    if-eqz p2, :cond_3c

    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v0}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfileApp()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_110

    .line 2547
    :cond_3c
    if-eqz p3, :cond_42

    .line 2548
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 2549
    const/4 p3, 0x0

    .line 2551
    :cond_42
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mProfileApp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v1}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfileApp()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " mProfileProc="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    .line 2552
    invoke-virtual {v1}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfileProc()Lcom/android/server/am/ProcessRecord;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2551
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2553
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v0}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfilerInfo()Landroid/app/ProfilerInfo;

    move-result-object v0

    if-eqz v0, :cond_110

    .line 2554
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mProfileFile="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v1}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfilerInfo()Landroid/app/ProfilerInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/app/ProfilerInfo;->profileFile:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " mProfileFd="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    .line 2555
    invoke-virtual {v1}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfilerInfo()Landroid/app/ProfilerInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/app/ProfilerInfo;->profileFd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2554
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2556
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mSamplingInterval="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    .line 2557
    invoke-virtual {v1}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfilerInfo()Landroid/app/ProfilerInfo;

    move-result-object v1

    iget v1, v1, Landroid/app/ProfilerInfo;->samplingInterval:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mAutoStopProfiler="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    .line 2559
    invoke-virtual {v1}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfilerInfo()Landroid/app/ProfilerInfo;

    move-result-object v1

    iget-boolean v1, v1, Landroid/app/ProfilerInfo;->autoStopProfiler:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " mStreamingOutput="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    .line 2561
    invoke-virtual {v1}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfilerInfo()Landroid/app/ProfilerInfo;

    move-result-object v1

    iget-boolean v1, v1, Landroid/app/ProfilerInfo;->streamingOutput:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " mClockType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    .line 2563
    invoke-virtual {v1}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfilerInfo()Landroid/app/ProfilerInfo;

    move-result-object v1

    iget v1, v1, Landroid/app/ProfilerInfo;->clockType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mProfilerOutputVersion="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    .line 2565
    invoke-virtual {v1}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfilerInfo()Landroid/app/ProfilerInfo;

    move-result-object v1

    iget v1, v1, Landroid/app/ProfilerInfo;->profilerOutputVersion:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2556
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2566
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mProfileType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/am/AppProfiler;->mProfileType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2570
    :cond_110
    return p3
.end method

.method forAllCpuStats(Ljava/util/function/Consumer;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Lcom/android/internal/os/ProcessCpuTracker$Stats;",
            ">;)V"
        }
    .end annotation

    .line 2273
    .local p1, "consumer":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Lcom/android/internal/os/ProcessCpuTracker$Stats;>;"
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    monitor-enter v0

    .line 2274
    :try_start_3
    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    invoke-virtual {v1}, Lcom/android/internal/os/ProcessCpuTracker;->countStats()I

    move-result v1

    .line 2275
    .local v1, "numOfStats":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_a
    if-ge v2, v1, :cond_1a

    .line 2276
    iget-object v3, p0, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    invoke-virtual {v3, v2}, Lcom/android/internal/os/ProcessCpuTracker;->getStats(I)Lcom/android/internal/os/ProcessCpuTracker$Stats;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 2275
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 2278
    .end local v1    # "numOfStats":I
    .end local v2    # "i":I
    :catchall_18
    move-exception v1

    goto :goto_1d

    .line 2275
    .restart local v1    # "numOfStats":I
    .restart local v2    # "i":I
    :cond_1a
    nop

    .line 2278
    .end local v1    # "numOfStats":I
    .end local v2    # "i":I
    monitor-exit v0

    .line 2279
    return-void

    .line 2278
    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_18

    throw v1
.end method

.method getAppProfileStatsForDebugging(JI)Landroid/util/Pair;
    .registers 10
    .param p1, "time"    # J
    .param p3, "linesOfStats"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JI)",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2689
    const/4 v0, 0x0

    .line 2690
    .local v0, "cpuLoad":Ljava/lang/String;
    const/4 v1, 0x0

    .line 2691
    .local v1, "stats":Ljava/lang/String;
    iget-object v2, p0, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    monitor-enter v2

    .line 2692
    :try_start_5
    invoke-virtual {p0}, Lcom/android/server/am/AppProfiler;->updateCpuStatsNow()V

    .line 2693
    iget-object v3, p0, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    invoke-virtual {v3}, Lcom/android/internal/os/ProcessCpuTracker;->printCurrentLoad()Ljava/lang/String;

    move-result-object v3

    move-object v0, v3

    .line 2694
    iget-object v3, p0, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    invoke-virtual {v3, p1, p2}, Lcom/android/internal/os/ProcessCpuTracker;->printCurrentState(J)Ljava/lang/String;

    move-result-object v3

    move-object v1, v3

    .line 2695
    monitor-exit v2
    :try_end_17
    .catchall {:try_start_5 .. :try_end_17} :catchall_39

    .line 2697
    const/4 v2, 0x0

    .line 2698
    .local v2, "toIndex":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_19
    if-gt v3, p3, :cond_2e

    .line 2699
    const/16 v4, 0xa

    invoke-virtual {v1, v4, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v4

    .line 2700
    .local v4, "nextIndex":I
    const/4 v5, -0x1

    if-ne v4, v5, :cond_29

    .line 2701
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    .line 2702
    goto :goto_2e

    .line 2704
    :cond_29
    add-int/lit8 v2, v4, 0x1

    .line 2698
    .end local v4    # "nextIndex":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_19

    .line 2706
    .end local v3    # "i":I
    :cond_2e
    :goto_2e
    new-instance v3, Landroid/util/Pair;

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v0, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v3

    .line 2695
    .end local v2    # "toIndex":I
    :catchall_39
    move-exception v3

    :try_start_3a
    monitor-exit v2
    :try_end_3b
    .catchall {:try_start_3a .. :try_end_3b} :catchall_39

    throw v3
.end method

.method getCpuDelayTimeForPid(I)J
    .registers 4
    .param p1, "pid"    # I

    .line 2263
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    invoke-virtual {v0, p1}, Lcom/android/internal/os/ProcessCpuTracker;->getCpuDelayTimeForPid(I)J

    move-result-wide v0

    return-wide v0
.end method

.method getCpuStats(Ljava/util/function/Predicate;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "Lcom/android/internal/os/ProcessCpuTracker$Stats;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/android/internal/os/ProcessCpuTracker$Stats;",
            ">;"
        }
    .end annotation

    .line 2267
    .local p1, "predicate":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Lcom/android/internal/os/ProcessCpuTracker$Stats;>;"
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    monitor-enter v0

    .line 2268
    :try_start_3
    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    new-instance v2, Lcom/android/server/am/AppProfiler$$ExternalSyntheticLambda6;

    invoke-direct {v2, p1}, Lcom/android/server/am/AppProfiler$$ExternalSyntheticLambda6;-><init>(Ljava/util/function/Predicate;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/os/ProcessCpuTracker;->getStats(Lcom/android/internal/os/ProcessCpuTracker$FilterStats;)Ljava/util/List;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 2269
    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method getCpuTimeForPid(I)J
    .registers 4
    .param p1, "pid"    # I

    .line 2259
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    invoke-virtual {v0, p1}, Lcom/android/internal/os/ProcessCpuTracker;->getCpuTimeForPid(I)J

    move-result-wide v0

    return-wide v0
.end method

.method getLastMemoryLevelLocked()I
    .registers 3
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1329
    iget v0, p0, Lcom/android/server/am/AppProfiler;->mMemFactorOverride:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_8

    .line 1330
    iget v0, p0, Lcom/android/server/am/AppProfiler;->mMemFactorOverride:I

    return v0

    .line 1332
    :cond_8
    iget v0, p0, Lcom/android/server/am/AppProfiler;->mLastMemoryLevel:I

    return v0
.end method

.method getLowRamTimeSinceIdleLPr(J)J
    .registers 9
    .param p1, "now"    # J
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProcLock"
        }
    .end annotation

    .line 1491
    iget-wide v0, p0, Lcom/android/server/am/AppProfiler;->mLowRamTimeSinceLastIdle:J

    iget-wide v2, p0, Lcom/android/server/am/AppProfiler;->mLowRamStartTime:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_e

    iget-wide v2, p0, Lcom/android/server/am/AppProfiler;->mLowRamStartTime:J

    sub-long v4, p1, v2

    :cond_e
    add-long/2addr v0, v4

    return-wide v0
.end method

.method getTestPssMode()Z
    .registers 2

    .line 1324
    iget-boolean v0, p0, Lcom/android/server/am/AppProfiler;->mTestPssOrRssMode:Z

    return v0
.end method

.method handleAbortDumpHeap(Ljava/lang/String;)V
    .registers 4
    .param p1, "procName"    # Ljava/lang/String;

    .line 1182
    if-eqz p1, :cond_1e

    .line 1183
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfilerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1184
    :try_start_5
    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mMemWatchDumpProcName:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 1185
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/server/am/AppProfiler;->mMemWatchDumpProcName:Ljava/lang/String;

    .line 1186
    iput-object v1, p0, Lcom/android/server/am/AppProfiler;->mMemWatchDumpUri:Landroid/net/Uri;

    .line 1187
    const/4 v1, -0x1

    iput v1, p0, Lcom/android/server/am/AppProfiler;->mMemWatchDumpPid:I

    .line 1188
    iput v1, p0, Lcom/android/server/am/AppProfiler;->mMemWatchDumpUid:I

    goto :goto_1a

    .line 1190
    :catchall_18
    move-exception v1

    goto :goto_1c

    :cond_1a
    :goto_1a
    monitor-exit v0

    goto :goto_1e

    :goto_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_5 .. :try_end_1d} :catchall_18

    throw v1

    .line 1192
    :cond_1e
    :goto_1e
    return-void
.end method

.method handlePostDumpHeapNotification()V
    .registers 10

    .line 1117
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfilerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1118
    :try_start_3
    iget v1, p0, Lcom/android/server/am/AppProfiler;->mMemWatchDumpUid:I

    .line 1119
    .local v1, "uid":I
    iget-object v2, p0, Lcom/android/server/am/AppProfiler;->mMemWatchDumpProcName:Ljava/lang/String;

    .line 1120
    .local v2, "procName":Ljava/lang/String;
    iget-object v3, p0, Lcom/android/server/am/AppProfiler;->mMemWatchProcesses:Lcom/android/internal/app/ProcessMap;

    invoke-virtual {v3, v2, v1}, Lcom/android/internal/app/ProcessMap;->get(Ljava/lang/String;I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/Pair;

    .line 1121
    .local v3, "val":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;"
    if-nez v3, :cond_1e

    .line 1122
    iget-object v4, p0, Lcom/android/server/am/AppProfiler;->mMemWatchProcesses:Lcom/android/internal/app/ProcessMap;

    const/4 v5, 0x0

    invoke-virtual {v4, v2, v5}, Lcom/android/internal/app/ProcessMap;->get(Ljava/lang/String;I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/util/Pair;

    move-object v3, v4

    goto :goto_1e

    .line 1137
    .end local v1    # "uid":I
    .end local v2    # "procName":Ljava/lang/String;
    .end local v3    # "val":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;"
    :catchall_1c
    move-exception v1

    goto :goto_93

    .line 1124
    .restart local v1    # "uid":I
    .restart local v2    # "procName":Ljava/lang/String;
    .restart local v3    # "val":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;"
    :cond_1e
    :goto_1e
    if-eqz v3, :cond_2d

    .line 1125
    iget-object v4, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    .line 1126
    .local v4, "memLimit":J
    iget-object v6, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    .local v6, "reportPackage":Ljava/lang/String;
    goto :goto_30

    .line 1128
    .end local v4    # "memLimit":J
    .end local v6    # "reportPackage":Ljava/lang/String;
    :cond_2d
    const-wide/16 v4, 0x0

    .line 1129
    .restart local v4    # "memLimit":J
    const/4 v6, 0x0

    .line 1131
    .restart local v6    # "reportPackage":Ljava/lang/String;
    :goto_30
    iget-boolean v7, p0, Lcom/android/server/am/AppProfiler;->mMemWatchIsUserInitiated:Z

    .line 1133
    .local v7, "isUserInitiated":Z
    const/4 v8, 0x0

    iput-object v8, p0, Lcom/android/server/am/AppProfiler;->mMemWatchDumpUri:Landroid/net/Uri;

    .line 1134
    iput-object v8, p0, Lcom/android/server/am/AppProfiler;->mMemWatchDumpProcName:Ljava/lang/String;

    .line 1135
    const/4 v8, -0x1

    iput v8, p0, Lcom/android/server/am/AppProfiler;->mMemWatchDumpPid:I

    .line 1136
    iput v8, p0, Lcom/android/server/am/AppProfiler;->mMemWatchDumpUid:I

    .line 1137
    .end local v3    # "val":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;"
    monitor-exit v0
    :try_end_3d
    .catchall {:try_start_3 .. :try_end_3d} :catchall_1c

    .line 1138
    if-nez v2, :cond_40

    .line 1139
    return-void

    .line 1142
    :cond_40
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_PSS:Z

    if-eqz v0, :cond_62

    .line 1143
    sget-object v0, Lcom/android/server/am/AppProfiler;->TAG_PSS:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Showing dump heap notification from "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "/"

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1146
    :cond_62
    new-instance v0, Landroid/content/Intent;

    const-string v3, "com.android.internal.intent.action.HEAP_DUMP_FINISHED"

    invoke-direct {v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1148
    .local v0, "dumpFinishedIntent":Landroid/content/Intent;
    const-string v3, "com.android.shell"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 1149
    const-string v3, "android.intent.extra.UID"

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1150
    const-string v3, "com.android.internal.extra.heap_dump.IS_USER_INITIATED"

    invoke-virtual {v0, v3, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1151
    const-string v3, "com.android.internal.extra.heap_dump.SIZE_BYTES"

    invoke-virtual {v0, v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 1152
    const-string v3, "com.android.internal.extra.heap_dump.REPORT_PACKAGE"

    invoke-virtual {v0, v3, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1153
    const-string v3, "com.android.internal.extra.heap_dump.PROCESS_NAME"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1155
    iget-object v3, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, v3, Lcom/android/server/am/ActivityManagerService;->mContext:Landroid/content/Context;

    .line 1156
    invoke-static {v1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v8

    .line 1155
    invoke-virtual {v3, v0, v8}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 1157
    return-void

    .line 1137
    .end local v0    # "dumpFinishedIntent":Landroid/content/Intent;
    .end local v1    # "uid":I
    .end local v2    # "procName":Ljava/lang/String;
    .end local v4    # "memLimit":J
    .end local v6    # "reportPackage":Ljava/lang/String;
    .end local v7    # "isUserInitiated":Z
    :goto_93
    :try_start_93
    monitor-exit v0
    :try_end_94
    .catchall {:try_start_93 .. :try_end_94} :catchall_1c

    throw v1
.end method

.method isLastMemoryLevelNormal()Z
    .registers 5
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1337
    iget v0, p0, Lcom/android/server/am/AppProfiler;->mMemFactorOverride:I

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v1, :cond_d

    .line 1338
    iget v0, p0, Lcom/android/server/am/AppProfiler;->mMemFactorOverride:I

    if-gtz v0, :cond_c

    move v2, v3

    :cond_c
    return v2

    .line 1340
    :cond_d
    iget v0, p0, Lcom/android/server/am/AppProfiler;->mLastMemoryLevel:I

    if-gtz v0, :cond_12

    move v2, v3

    :cond_12
    return v2
.end method

.method isProfilingPss()Z
    .registers 2

    .line 752
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/os/Flags;->removeAppProfilerPssCollection()Z

    move-result v0

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-boolean v0, v0, Lcom/android/server/am/ActivityManagerConstants;->mForceEnablePssProfiling:Z

    if-eqz v0, :cond_f

    :cond_e
    goto :goto_11

    :cond_f
    const/4 v0, 0x0

    goto :goto_12

    :goto_11
    const/4 v0, 0x1

    :goto_12
    return v0
.end method

.method onActivityLaunched()V
    .registers 5

    .line 2389
    iget-wide v0, p0, Lcom/android/server/am/AppProfiler;->mPssDeferralTime:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_14

    .line 2390
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mBgHandler:Landroid/os/Handler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 2391
    .local v0, "msg":Landroid/os/Message;
    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mBgHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    .line 2393
    .end local v0    # "msg":Landroid/os/Message;
    :cond_14
    return-void
.end method

.method onActivityManagerInternalAdded()V
    .registers 4

    .line 2371
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProcessCpuThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 2376
    :try_start_5
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProcessCpuInitLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_a
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_a} :catch_c

    .line 2381
    nop

    .line 2382
    return-void

    .line 2377
    :catch_c
    move-exception v0

    .line 2378
    .local v0, "e":Ljava/lang/InterruptedException;
    const-string v1, "ActivityManager"

    const-string v2, "Interrupted wait during start"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2379
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 2380
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method onAppDiedLocked(Lcom/android/server/am/ProcessRecord;)V
    .registers 4
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 2499
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfilerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2500
    :try_start_3
    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v1}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfileProc()Lcom/android/server/am/ProcessRecord;

    move-result-object v1

    if-ne v1, p1, :cond_11

    .line 2501
    invoke-virtual {p0}, Lcom/android/server/am/AppProfiler;->clearProfilerLPf()V

    goto :goto_11

    .line 2503
    :catchall_f
    move-exception v1

    goto :goto_13

    :cond_11
    :goto_11
    monitor-exit v0

    .line 2504
    return-void

    .line 2503
    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_f

    throw v1
.end method

.method onCleanupApplicationRecordLocked(Lcom/android/server/am/ProcessRecord;)V
    .registers 5
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 2489
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfilerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2490
    :try_start_3
    iget-object v1, p1, Lcom/android/server/am/ProcessRecord;->mProfile:Lcom/android/server/am/ProcessProfileRecord;

    .line 2491
    .local v1, "profile":Lcom/android/server/am/ProcessProfileRecord;
    iget-object v2, p0, Lcom/android/server/am/AppProfiler;->mProcessesToGc:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 2492
    iget-object v2, p0, Lcom/android/server/am/AppProfiler;->mPendingPssOrRssProfiles:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 2493
    invoke-virtual {v1}, Lcom/android/server/am/ProcessProfileRecord;->abortNextPssTime()V

    .line 2494
    .end local v1    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    monitor-exit v0

    .line 2495
    return-void

    .line 2494
    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw v1
.end method

.method final performAppGcsIfAppropriateLocked()V
    .registers 3
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1554
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfilerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1555
    :try_start_3
    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v1}, Lcom/android/server/am/ActivityManagerService;->canGcNowLocked()Z

    move-result v1

    if-eqz v1, :cond_12

    .line 1556
    invoke-direct {p0}, Lcom/android/server/am/AppProfiler;->performAppGcsLPf()V

    .line 1557
    monitor-exit v0

    return-void

    .line 1561
    :catchall_10
    move-exception v1

    goto :goto_17

    .line 1560
    :cond_12
    invoke-virtual {p0}, Lcom/android/server/am/AppProfiler;->scheduleAppGcsLPf()V

    .line 1561
    monitor-exit v0

    .line 1562
    return-void

    .line 1561
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_10

    throw v1
.end method

.method printCurrentCpuState(Ljava/lang/StringBuilder;J)V
    .registers 7
    .param p1, "report"    # Ljava/lang/StringBuilder;
    .param p2, "time"    # J

    .line 2682
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    monitor-enter v0

    .line 2684
    :try_start_3
    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    const/16 v2, 0xa

    invoke-virtual {v1, p2, p3, v2}, Lcom/android/internal/os/ProcessCpuTracker;->printCurrentState(JI)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2685
    monitor-exit v0

    .line 2686
    return-void

    .line 2685
    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method profileControlLPf(Lcom/android/server/am/ProcessRecord;ZLandroid/app/ProfilerInfo;I)Z
    .registers 10
    .param p1, "proc"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "start"    # Z
    .param p3, "profilerInfo"    # Landroid/app/ProfilerInfo;
    .param p4, "profileType"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation

    .line 2041
    if-eqz p2, :cond_5b

    .line 2042
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_4
    invoke-direct {p0, v1, v0}, Lcom/android/server/am/AppProfiler;->stopProfilerLPf(Lcom/android/server/am/ProcessRecord;I)V

    .line 2043
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v2, p1, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget-object v3, p1, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    .line 2044
    iget-boolean v4, p1, Lcom/android/server/am/ProcessRecord;->isSdkSandbox:Z

    if-eqz v4, :cond_1b

    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getClientInfoForSdkSandbox()Landroid/content/pm/ApplicationInfo;

    move-result-object v4

    goto :goto_1c

    .line 2083
    :catchall_16
    move-exception v0

    goto/16 :goto_84

    .line 2080
    :catch_19
    move-exception v0

    goto :goto_7b

    .line 2044
    :cond_1b
    move-object v4, v1

    .line 2043
    :goto_1c
    invoke-virtual {v0, v2, v3, p3, v4}, Lcom/android/server/am/ActivityManagerService;->setProfileApp(Landroid/content/pm/ApplicationInfo;Ljava/lang/String;Landroid/app/ProfilerInfo;Landroid/content/pm/ApplicationInfo;)V

    .line 2045
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v0, p1}, Lcom/android/server/am/AppProfiler$ProfileData;->setProfileProc(Lcom/android/server/am/ProcessRecord;)V

    .line 2046
    iput p4, p0, Lcom/android/server/am/AppProfiler;->mProfileType:I

    .line 2047
    iget-object v0, p3, Landroid/app/ProfilerInfo;->profileFd:Landroid/os/ParcelFileDescriptor;
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_28} :catch_19
    .catchall {:try_start_4 .. :try_end_28} :catchall_16

    .line 2049
    .local v0, "fd":Landroid/os/ParcelFileDescriptor;
    :try_start_28
    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->dup()Landroid/os/ParcelFileDescriptor;

    move-result-object v2
    :try_end_2c
    .catch Ljava/io/IOException; {:try_start_28 .. :try_end_2c} :catch_2e
    .catch Landroid/os/RemoteException; {:try_start_28 .. :try_end_2c} :catch_19
    .catchall {:try_start_28 .. :try_end_2c} :catchall_16

    move-object v0, v2

    .line 2052
    goto :goto_30

    .line 2050
    :catch_2e
    move-exception v2

    .line 2051
    .local v2, "e":Ljava/io/IOException;
    const/4 v0, 0x0

    .line 2053
    .end local v2    # "e":Ljava/io/IOException;
    :goto_30
    :try_start_30
    iput-object v0, p3, Landroid/app/ProfilerInfo;->profileFd:Landroid/os/ParcelFileDescriptor;

    .line 2054
    iget-object v2, p1, Lcom/android/server/am/ProcessRecord;->mProfile:Lcom/android/server/am/ProcessProfileRecord;

    invoke-virtual {v2}, Lcom/android/server/am/ProcessProfileRecord;->getThread()Landroid/app/IApplicationThread;

    move-result-object v2

    invoke-interface {v2, p2, p3, p4}, Landroid/app/IApplicationThread;->profilerControl(ZLandroid/app/ProfilerInfo;I)V
    :try_end_3b
    .catch Landroid/os/RemoteException; {:try_start_30 .. :try_end_3b} :catch_19
    .catchall {:try_start_30 .. :try_end_3b} :catchall_16

    .line 2055
    const/4 v0, 0x0

    .line 2057
    :try_start_3c
    iget-object v2, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v2}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfilerInfo()Landroid/app/ProfilerInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/app/ProfilerInfo;->profileFd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v2}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_47
    .catch Ljava/io/IOException; {:try_start_3c .. :try_end_47} :catch_48
    .catch Landroid/os/RemoteException; {:try_start_3c .. :try_end_47} :catch_19
    .catchall {:try_start_3c .. :try_end_47} :catchall_16

    .line 2059
    goto :goto_49

    .line 2058
    :catch_48
    move-exception v2

    .line 2060
    :goto_49
    :try_start_49
    iget-object v2, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v2}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfilerInfo()Landroid/app/ProfilerInfo;

    move-result-object v2

    iput-object v1, v2, Landroid/app/ProfilerInfo;->profileFd:Landroid/os/ParcelFileDescriptor;

    .line 2062
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v1

    sget v2, Lcom/android/server/am/ActivityManagerService;->MY_PID:I

    if-ne v1, v2, :cond_5a

    .line 2067
    const/4 p3, 0x0

    .line 2069
    .end local v0    # "fd":Landroid/os/ParcelFileDescriptor;
    :cond_5a
    goto :goto_6b

    .line 2070
    :cond_5b
    invoke-direct {p0, p1, p4}, Lcom/android/server/am/AppProfiler;->stopProfilerLPf(Lcom/android/server/am/ProcessRecord;I)V

    .line 2071
    if-eqz p3, :cond_6b

    iget-object v0, p3, Landroid/app/ProfilerInfo;->profileFd:Landroid/os/ParcelFileDescriptor;
    :try_end_62
    .catch Landroid/os/RemoteException; {:try_start_49 .. :try_end_62} :catch_19
    .catchall {:try_start_49 .. :try_end_62} :catchall_16

    if-eqz v0, :cond_6b

    .line 2073
    :try_start_64
    iget-object v0, p3, Landroid/app/ProfilerInfo;->profileFd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_69
    .catch Ljava/io/IOException; {:try_start_64 .. :try_end_69} :catch_6a
    .catch Landroid/os/RemoteException; {:try_start_64 .. :try_end_69} :catch_19
    .catchall {:try_start_64 .. :try_end_69} :catchall_16

    .line 2075
    goto :goto_6b

    .line 2074
    :catch_6a
    move-exception v0

    .line 2079
    :cond_6b
    :goto_6b
    nop

    .line 2083
    if-eqz p3, :cond_79

    iget-object v0, p3, Landroid/app/ProfilerInfo;->profileFd:Landroid/os/ParcelFileDescriptor;

    if-eqz v0, :cond_79

    .line 2085
    :try_start_72
    iget-object v0, p3, Landroid/app/ProfilerInfo;->profileFd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_77
    .catch Ljava/io/IOException; {:try_start_72 .. :try_end_77} :catch_78

    .line 2087
    goto :goto_79

    .line 2086
    :catch_78
    move-exception v0

    .line 2079
    :cond_79
    :goto_79
    const/4 v0, 0x1

    return v0

    .line 2080
    :goto_7b
    nop

    .line 2081
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_7c
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Process disappeared"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/server/am/AppProfiler;
    .end local p1    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local p2    # "start":Z
    .end local p3    # "profilerInfo":Landroid/app/ProfilerInfo;
    .end local p4    # "profileType":I
    throw v1
    :try_end_84
    .catchall {:try_start_7c .. :try_end_84} :catchall_16

    .line 2083
    .end local v0    # "e":Landroid/os/RemoteException;
    .restart local p0    # "this":Lcom/android/server/am/AppProfiler;
    .restart local p1    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local p2    # "start":Z
    .restart local p3    # "profilerInfo":Landroid/app/ProfilerInfo;
    .restart local p4    # "profileType":I
    :goto_84
    if-eqz p3, :cond_91

    iget-object v1, p3, Landroid/app/ProfilerInfo;->profileFd:Landroid/os/ParcelFileDescriptor;

    if-eqz v1, :cond_91

    .line 2085
    :try_start_8a
    iget-object v1, p3, Landroid/app/ProfilerInfo;->profileFd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_8f
    .catch Ljava/io/IOException; {:try_start_8a .. :try_end_8f} :catch_90

    .line 2087
    goto :goto_91

    .line 2086
    :catch_90
    move-exception v1

    .line 2089
    :cond_91
    :goto_91
    throw v0
.end method

.method reportMemUsage(Ljava/util/ArrayList;)V
    .registers 68
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/server/am/ProcessMemInfo;",
            ">;)V"
        }
    .end annotation

    .line 1664
    .local p1, "memInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessMemInfo;>;"
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    new-instance v0, Landroid/util/SparseArray;

    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-direct {v0, v3}, Landroid/util/SparseArray;-><init>(I)V

    move-object v3, v0

    .line 1665
    .local v3, "infoMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/am/ProcessMemInfo;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->size()I

    move-result v4

    .local v4, "size":I
    :goto_13
    if-ge v0, v4, :cond_23

    .line 1666
    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/am/ProcessMemInfo;

    .line 1667
    .local v5, "mi":Lcom/android/server/am/ProcessMemInfo;
    iget v6, v5, Lcom/android/server/am/ProcessMemInfo;->pid:I

    invoke-virtual {v3, v6, v5}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1665
    .end local v5    # "mi":Lcom/android/server/am/ProcessMemInfo;
    add-int/lit8 v0, v0, 0x1

    goto :goto_13

    :cond_23
    nop

    .line 1669
    .end local v0    # "i":I
    .end local v4    # "size":I
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/am/AppProfiler;->updateCpuStatsNow()V

    .line 1670
    const/4 v0, 0x4

    new-array v4, v0, [J

    .line 1671
    .local v4, "memtrackTmp":[J
    const/4 v5, 0x2

    new-array v6, v5, [J

    .line 1673
    .local v6, "swaptrackTmp":[J
    new-instance v7, Lcom/android/server/am/AppProfiler$$ExternalSyntheticLambda3;

    invoke-direct {v7}, Lcom/android/server/am/AppProfiler$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {v1, v7}, Lcom/android/server/am/AppProfiler;->getCpuStats(Ljava/util/function/Predicate;)Ljava/util/List;

    move-result-object v7

    .line 1674
    .local v7, "stats":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/os/ProcessCpuTracker$Stats;>;"
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v8

    .line 1675
    .local v8, "statsCount":I
    const-wide/16 v9, 0x0

    .line 1676
    .local v9, "totalMemtrackGraphics":J
    const-wide/16 v11, 0x0

    .line 1677
    .local v11, "totalMemtrackGl":J
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_3f
    const-wide/16 v15, 0x0

    if-ge v13, v8, :cond_a3

    .line 1678
    invoke-interface {v7, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v5, v18

    check-cast v5, Lcom/android/internal/os/ProcessCpuTracker$Stats;

    .line 1679
    .local v5, "st":Lcom/android/internal/os/ProcessCpuTracker$Stats;
    iget v14, v5, Lcom/android/internal/os/ProcessCpuTracker$Stats;->pid:I

    invoke-static {v14, v6, v4}, Landroid/os/Debug;->getPss(I[J[J)J

    move-result-wide v0

    .line 1680
    .local v0, "pss":J
    cmp-long v14, v0, v15

    if-lez v14, :cond_96

    .line 1681
    iget v14, v5, Lcom/android/internal/os/ProcessCpuTracker$Stats;->pid:I

    invoke-virtual {v3, v14}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v14

    if-gez v14, :cond_91

    .line 1682
    new-instance v14, Lcom/android/server/am/ProcessMemInfo;

    iget-object v15, v5, Lcom/android/internal/os/ProcessCpuTracker$Stats;->name:Ljava/lang/String;

    move-object/from16 v28, v3

    .end local v3    # "infoMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/am/ProcessMemInfo;>;"
    .local v28, "infoMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/am/ProcessMemInfo;>;"
    iget v3, v5, Lcom/android/internal/os/ProcessCpuTracker$Stats;->pid:I

    const-string/jumbo v26, "native"

    const/16 v27, 0x0

    const/16 v24, -0x3e8

    const/16 v25, -0x1

    move-object/from16 v21, v14

    move-object/from16 v22, v15

    move/from16 v23, v3

    invoke-direct/range {v21 .. v27}, Lcom/android/server/am/ProcessMemInfo;-><init>(Ljava/lang/String;IIILjava/lang/String;Ljava/lang/String;)V

    move-object v3, v14

    .line 1684
    .local v3, "mi":Lcom/android/server/am/ProcessMemInfo;
    iput-wide v0, v3, Lcom/android/server/am/ProcessMemInfo;->pss:J

    .line 1685
    move-wide/from16 v20, v0

    const/4 v14, 0x1

    .end local v0    # "pss":J
    .local v20, "pss":J
    aget-wide v0, v6, v14

    iput-wide v0, v3, Lcom/android/server/am/ProcessMemInfo;->swapPss:J

    .line 1686
    const/4 v0, 0x0

    aget-wide v0, v4, v0

    iput-wide v0, v3, Lcom/android/server/am/ProcessMemInfo;->memtrack:J

    .line 1687
    aget-wide v0, v4, v14

    add-long/2addr v9, v0

    .line 1688
    const/4 v0, 0x2

    aget-wide v14, v4, v0

    add-long/2addr v11, v14

    .line 1689
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9a

    .line 1681
    .end local v20    # "pss":J
    .end local v28    # "infoMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/am/ProcessMemInfo;>;"
    .restart local v0    # "pss":J
    .local v3, "infoMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/am/ProcessMemInfo;>;"
    :cond_91
    move-wide/from16 v20, v0

    move-object/from16 v28, v3

    .end local v0    # "pss":J
    .end local v3    # "infoMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/am/ProcessMemInfo;>;"
    .restart local v20    # "pss":J
    .restart local v28    # "infoMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/am/ProcessMemInfo;>;"
    goto :goto_9a

    .line 1680
    .end local v20    # "pss":J
    .end local v28    # "infoMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/am/ProcessMemInfo;>;"
    .restart local v0    # "pss":J
    .restart local v3    # "infoMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/am/ProcessMemInfo;>;"
    :cond_96
    move-wide/from16 v20, v0

    move-object/from16 v28, v3

    .line 1677
    .end local v0    # "pss":J
    .end local v3    # "infoMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/am/ProcessMemInfo;>;"
    .end local v5    # "st":Lcom/android/internal/os/ProcessCpuTracker$Stats;
    .restart local v28    # "infoMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/am/ProcessMemInfo;>;"
    :goto_9a
    add-int/lit8 v13, v13, 0x1

    const/4 v0, 0x4

    const/4 v5, 0x2

    move-object/from16 v1, p0

    move-object/from16 v3, v28

    goto :goto_3f

    .end local v28    # "infoMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/am/ProcessMemInfo;>;"
    .restart local v3    # "infoMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/am/ProcessMemInfo;>;"
    :cond_a3
    move-object/from16 v28, v3

    .line 1694
    .end local v3    # "infoMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/am/ProcessMemInfo;>;"
    .end local v13    # "i":I
    .restart local v28    # "infoMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/am/ProcessMemInfo;>;"
    const-wide/16 v0, 0x0

    .line 1695
    .local v0, "totalPss":J
    const-wide/16 v13, 0x0

    .line 1696
    .local v13, "totalSwapPss":J
    const-wide/16 v21, 0x0

    .line 1697
    .local v21, "totalMemtrack":J
    const/4 v3, 0x0

    .local v3, "i":I
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->size()I

    move-result v5

    .local v5, "size":I
    :goto_b0
    if-ge v3, v5, :cond_f7

    .line 1698
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v23

    move-object/from16 v15, v23

    check-cast v15, Lcom/android/server/am/ProcessMemInfo;

    .line 1699
    .local v15, "mi":Lcom/android/server/am/ProcessMemInfo;
    move-object/from16 v16, v7

    move/from16 v23, v8

    .end local v7    # "stats":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/os/ProcessCpuTracker$Stats;>;"
    .end local v8    # "statsCount":I
    .local v16, "stats":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/os/ProcessCpuTracker$Stats;>;"
    .local v23, "statsCount":I
    iget-wide v7, v15, Lcom/android/server/am/ProcessMemInfo;->pss:J

    const-wide/16 v24, 0x0

    cmp-long v7, v7, v24

    if-nez v7, :cond_e2

    .line 1700
    iget v7, v15, Lcom/android/server/am/ProcessMemInfo;->pid:I

    invoke-static {v7, v6, v4}, Landroid/os/Debug;->getPss(I[J[J)J

    move-result-wide v7

    iput-wide v7, v15, Lcom/android/server/am/ProcessMemInfo;->pss:J

    .line 1701
    move v8, v3

    const/4 v7, 0x1

    .end local v3    # "i":I
    .local v8, "i":I
    aget-wide v2, v6, v7

    iput-wide v2, v15, Lcom/android/server/am/ProcessMemInfo;->swapPss:J

    .line 1702
    move v3, v8

    const/4 v2, 0x0

    .end local v8    # "i":I
    .restart local v3    # "i":I
    aget-wide v7, v4, v2

    iput-wide v7, v15, Lcom/android/server/am/ProcessMemInfo;->memtrack:J

    .line 1703
    const/4 v2, 0x1

    aget-wide v7, v4, v2

    add-long/2addr v9, v7

    .line 1704
    const/4 v2, 0x2

    aget-wide v7, v4, v2

    add-long/2addr v11, v7

    .line 1706
    :cond_e2
    iget-wide v7, v15, Lcom/android/server/am/ProcessMemInfo;->pss:J

    add-long/2addr v0, v7

    .line 1707
    iget-wide v7, v15, Lcom/android/server/am/ProcessMemInfo;->swapPss:J

    add-long/2addr v13, v7

    .line 1708
    iget-wide v7, v15, Lcom/android/server/am/ProcessMemInfo;->memtrack:J

    add-long v21, v21, v7

    .line 1697
    .end local v15    # "mi":Lcom/android/server/am/ProcessMemInfo;
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v2, p1

    move-object/from16 v7, v16

    move/from16 v8, v23

    const-wide/16 v15, 0x0

    goto :goto_b0

    .end local v16    # "stats":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/os/ProcessCpuTracker$Stats;>;"
    .end local v23    # "statsCount":I
    .restart local v7    # "stats":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/os/ProcessCpuTracker$Stats;>;"
    .local v8, "statsCount":I
    :cond_f7
    move-object/from16 v16, v7

    move/from16 v23, v8

    .line 1710
    .end local v3    # "i":I
    .end local v5    # "size":I
    .end local v7    # "stats":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/os/ProcessCpuTracker$Stats;>;"
    .end local v8    # "statsCount":I
    .restart local v16    # "stats":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/os/ProcessCpuTracker$Stats;>;"
    .restart local v23    # "statsCount":I
    new-instance v2, Lcom/android/server/am/AppProfiler$2;

    move-object/from16 v3, p0

    invoke-direct {v2, v3}, Lcom/android/server/am/AppProfiler$2;-><init>(Lcom/android/server/am/AppProfiler;)V

    move-object/from16 v5, p1

    invoke-static {v5, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1722
    new-instance v2, Ljava/lang/StringBuilder;

    const/16 v7, 0x80

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1723
    .local v2, "tag":Ljava/lang/StringBuilder;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v7}, Ljava/lang/StringBuilder;-><init>(I)V

    move-object v7, v8

    .line 1724
    .local v7, "stack":Ljava/lang/StringBuilder;
    const-string v8, "Low on memory -- "

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1725
    const-string/jumbo v8, "total"

    const/4 v15, 0x0

    invoke-static {v2, v0, v1, v8, v15}, Lcom/android/server/am/ActivityManagerService;->appendMemBucket(Ljava/lang/StringBuilder;JLjava/lang/String;Z)V

    .line 1726
    const-string/jumbo v8, "total"

    const/4 v15, 0x1

    invoke-static {v7, v0, v1, v8, v15}, Lcom/android/server/am/ActivityManagerService;->appendMemBucket(Ljava/lang/StringBuilder;JLjava/lang/String;Z)V

    .line 1728
    new-instance v8, Ljava/lang/StringBuilder;

    const/16 v15, 0x400

    invoke-direct {v8, v15}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1729
    .local v8, "fullNativeBuilder":Ljava/lang/StringBuilder;
    move-object/from16 v26, v4

    .end local v4    # "memtrackTmp":[J
    .local v26, "memtrackTmp":[J
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v15}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1730
    .local v4, "shortNativeBuilder":Ljava/lang/StringBuilder;
    move-object/from16 v27, v6

    .end local v6    # "swaptrackTmp":[J
    .local v27, "swaptrackTmp":[J
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v15}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1732
    .local v6, "fullJavaBuilder":Ljava/lang/StringBuilder;
    const/16 v29, 0x1

    .line 1733
    .local v29, "firstLine":Z
    const/high16 v30, -0x80000000

    .line 1734
    .local v30, "lastOomAdj":I
    const-wide/16 v31, 0x0

    .line 1735
    .local v31, "extraNativeRam":J
    const-wide/16 v33, 0x0

    .line 1736
    .local v33, "extraNativeMemtrack":J
    const-wide/16 v35, 0x0

    .line 1737
    .local v35, "cachedPss":J
    const/16 v37, 0x0

    .local v37, "i":I
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->size()I

    move-result v15

    move-wide/from16 v43, v13

    move/from16 v3, v30

    move-wide/from16 v39, v31

    move-wide/from16 v41, v33

    move/from16 v13, v37

    .end local v30    # "lastOomAdj":I
    .end local v31    # "extraNativeRam":J
    .end local v33    # "extraNativeMemtrack":J
    .end local v37    # "i":I
    .local v3, "lastOomAdj":I
    .local v13, "i":I
    .local v15, "size":I
    .local v39, "extraNativeRam":J
    .local v41, "extraNativeMemtrack":J
    .local v43, "totalSwapPss":J
    :goto_156
    if-ge v13, v15, :cond_270

    .line 1738
    invoke-virtual {v5, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v30

    move-object/from16 v14, v30

    check-cast v14, Lcom/android/server/am/ProcessMemInfo;

    .line 1740
    .local v14, "mi":Lcom/android/server/am/ProcessMemInfo;
    move-wide/from16 v45, v11

    .end local v11    # "totalMemtrackGl":J
    .local v45, "totalMemtrackGl":J
    iget v11, v14, Lcom/android/server/am/ProcessMemInfo;->oomAdj:I

    const/16 v12, 0x384

    if-lt v11, v12, :cond_16f

    .line 1741
    iget-wide v11, v14, Lcom/android/server/am/ProcessMemInfo;->pss:J

    add-long v35, v35, v11

    move-wide/from16 v11, v35

    goto :goto_171

    .line 1740
    :cond_16f
    move-wide/from16 v11, v35

    .line 1744
    .end local v35    # "cachedPss":J
    .local v11, "cachedPss":J
    :goto_171
    move-wide/from16 v47, v11

    .end local v11    # "cachedPss":J
    .local v47, "cachedPss":J
    iget v11, v14, Lcom/android/server/am/ProcessMemInfo;->oomAdj:I

    const/16 v12, -0x3e8

    if-eq v11, v12, :cond_223

    iget v11, v14, Lcom/android/server/am/ProcessMemInfo;->oomAdj:I

    const/16 v12, 0x1f4

    if-lt v11, v12, :cond_18b

    iget v11, v14, Lcom/android/server/am/ProcessMemInfo;->oomAdj:I

    const/16 v12, 0x258

    if-eq v11, v12, :cond_18b

    iget v11, v14, Lcom/android/server/am/ProcessMemInfo;->oomAdj:I

    const/16 v12, 0x2bc

    if-ne v11, v12, :cond_18c

    :cond_18b
    goto :goto_190

    :cond_18c
    move-wide/from16 v49, v9

    goto/16 :goto_225

    .line 1748
    :goto_190
    iget v11, v14, Lcom/android/server/am/ProcessMemInfo;->oomAdj:I

    if-eq v3, v11, :cond_1b8

    .line 1749
    iget v3, v14, Lcom/android/server/am/ProcessMemInfo;->oomAdj:I

    .line 1750
    iget v11, v14, Lcom/android/server/am/ProcessMemInfo;->oomAdj:I

    if-gtz v11, :cond_19f

    .line 1751
    const-string v11, " / "

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1753
    :cond_19f
    iget v11, v14, Lcom/android/server/am/ProcessMemInfo;->oomAdj:I

    if-ltz v11, :cond_1b2

    .line 1754
    if-eqz v29, :cond_1ac

    .line 1755
    const-string v11, ":"

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1756
    const/16 v29, 0x0

    .line 1758
    :cond_1ac
    const-string v11, "\n\t at "

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1c2

    .line 1760
    :cond_1b2
    const-string v11, "$"

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1c2

    .line 1763
    :cond_1b8
    const-string v11, " "

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1764
    const-string v11, "$"

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1766
    :goto_1c2
    iget v11, v14, Lcom/android/server/am/ProcessMemInfo;->oomAdj:I

    if-gtz v11, :cond_1d1

    .line 1767
    iget-wide v11, v14, Lcom/android/server/am/ProcessMemInfo;->pss:J

    move-wide/from16 v49, v9

    .end local v9    # "totalMemtrackGraphics":J
    .local v49, "totalMemtrackGraphics":J
    iget-object v9, v14, Lcom/android/server/am/ProcessMemInfo;->name:Ljava/lang/String;

    const/4 v10, 0x0

    invoke-static {v2, v11, v12, v9, v10}, Lcom/android/server/am/ActivityManagerService;->appendMemBucket(Ljava/lang/StringBuilder;JLjava/lang/String;Z)V

    goto :goto_1d3

    .line 1766
    .end local v49    # "totalMemtrackGraphics":J
    .restart local v9    # "totalMemtrackGraphics":J
    :cond_1d1
    move-wide/from16 v49, v9

    .line 1769
    .end local v9    # "totalMemtrackGraphics":J
    .restart local v49    # "totalMemtrackGraphics":J
    :goto_1d3
    iget-wide v9, v14, Lcom/android/server/am/ProcessMemInfo;->pss:J

    iget-object v11, v14, Lcom/android/server/am/ProcessMemInfo;->name:Ljava/lang/String;

    const/4 v12, 0x1

    invoke-static {v7, v9, v10, v11, v12}, Lcom/android/server/am/ActivityManagerService;->appendMemBucket(Ljava/lang/StringBuilder;JLjava/lang/String;Z)V

    .line 1770
    iget v9, v14, Lcom/android/server/am/ProcessMemInfo;->oomAdj:I

    nop

    if-ltz v9, :cond_220

    add-int/lit8 v9, v13, 0x1

    nop

    if-ge v9, v15, :cond_1f1

    add-int/lit8 v9, v13, 0x1

    .line 1771
    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/server/am/ProcessMemInfo;

    iget v9, v9, Lcom/android/server/am/ProcessMemInfo;->oomAdj:I

    if-eq v9, v3, :cond_220

    .line 1772
    :cond_1f1
    const-string v9, "("

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1773
    const/4 v9, 0x0

    .local v9, "k":I
    :goto_1f7
    sget-object v10, Lcom/android/server/am/ActivityManagerService;->DUMP_MEM_OOM_ADJ:[I

    array-length v10, v10

    if-ge v9, v10, :cond_21a

    .line 1774
    sget-object v10, Lcom/android/server/am/ActivityManagerService;->DUMP_MEM_OOM_ADJ:[I

    aget v10, v10, v9

    iget v11, v14, Lcom/android/server/am/ProcessMemInfo;->oomAdj:I

    if-ne v10, v11, :cond_217

    .line 1775
    sget-object v10, Lcom/android/server/am/ActivityManagerService;->DUMP_MEM_OOM_LABEL:[Ljava/lang/String;

    aget-object v10, v10, v9

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1776
    const-string v10, ":"

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1777
    sget-object v10, Lcom/android/server/am/ActivityManagerService;->DUMP_MEM_OOM_ADJ:[I

    aget v10, v10, v9

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1773
    :cond_217
    add-int/lit8 v9, v9, 0x1

    goto :goto_1f7

    :cond_21a
    nop

    .line 1780
    .end local v9    # "k":I
    const-string v9, ")"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1784
    :cond_220
    move/from16 v9, v29

    goto :goto_227

    .line 1744
    .end local v49    # "totalMemtrackGraphics":J
    .local v9, "totalMemtrackGraphics":J
    :cond_223
    move-wide/from16 v49, v9

    .line 1784
    :goto_225
    move/from16 v9, v29

    .end local v29    # "firstLine":Z
    .local v9, "firstLine":Z
    .restart local v49    # "totalMemtrackGraphics":J
    :goto_227
    invoke-static {v8, v14}, Lcom/android/server/am/ActivityManagerService;->appendMemInfo(Ljava/lang/StringBuilder;Lcom/android/server/am/ProcessMemInfo;)V

    .line 1785
    iget v10, v14, Lcom/android/server/am/ProcessMemInfo;->oomAdj:I

    const/16 v11, -0x3e8

    if-ne v10, v11, :cond_245

    .line 1787
    iget-wide v10, v14, Lcom/android/server/am/ProcessMemInfo;->pss:J

    const-wide/16 v29, 0x200

    cmp-long v10, v10, v29

    if-ltz v10, :cond_23c

    .line 1788
    invoke-static {v4, v14}, Lcom/android/server/am/ActivityManagerService;->appendMemInfo(Ljava/lang/StringBuilder;Lcom/android/server/am/ProcessMemInfo;)V

    goto :goto_264

    .line 1790
    :cond_23c
    iget-wide v10, v14, Lcom/android/server/am/ProcessMemInfo;->pss:J

    add-long v39, v39, v10

    .line 1791
    iget-wide v10, v14, Lcom/android/server/am/ProcessMemInfo;->memtrack:J

    add-long v41, v41, v10

    goto :goto_264

    .line 1796
    :cond_245
    const-wide/16 v10, 0x0

    cmp-long v12, v39, v10

    if-lez v12, :cond_261

    .line 1797
    const/16 v31, -0x1

    const-string v36, "(Other native)"

    const/16 v30, -0x3e8

    move-object/from16 v29, v4

    move-wide/from16 v32, v39

    move-wide/from16 v34, v41

    invoke-static/range {v29 .. v36}, Lcom/android/server/am/ActivityManagerService;->appendBasicMemEntry(Ljava/lang/StringBuilder;IIJJLjava/lang/String;)V

    .line 1799
    const/16 v10, 0xa

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1800
    const-wide/16 v39, 0x0

    .line 1802
    :cond_261
    invoke-static {v6, v14}, Lcom/android/server/am/ActivityManagerService;->appendMemInfo(Ljava/lang/StringBuilder;Lcom/android/server/am/ProcessMemInfo;)V

    .line 1737
    .end local v14    # "mi":Lcom/android/server/am/ProcessMemInfo;
    :goto_264
    add-int/lit8 v13, v13, 0x1

    move/from16 v29, v9

    move-wide/from16 v11, v45

    move-wide/from16 v35, v47

    move-wide/from16 v9, v49

    goto/16 :goto_156

    .end local v45    # "totalMemtrackGl":J
    .end local v47    # "cachedPss":J
    .end local v49    # "totalMemtrackGraphics":J
    .local v9, "totalMemtrackGraphics":J
    .local v11, "totalMemtrackGl":J
    .restart local v29    # "firstLine":Z
    .restart local v35    # "cachedPss":J
    :cond_270
    move-wide/from16 v49, v9

    move-wide/from16 v45, v11

    .line 1806
    .end local v9    # "totalMemtrackGraphics":J
    .end local v11    # "totalMemtrackGl":J
    .end local v13    # "i":I
    .end local v15    # "size":I
    .restart local v45    # "totalMemtrackGl":J
    .restart local v49    # "totalMemtrackGraphics":J
    const-string v9, "           "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1807
    invoke-static {v6, v0, v1}, Lcom/android/server/am/ProcessList;->appendRamKb(Ljava/lang/StringBuilder;J)V

    .line 1808
    const-string v9, ": TOTAL"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1809
    const-wide/16 v9, 0x0

    cmp-long v11, v21, v9

    if-lez v11, :cond_298

    .line 1810
    const-string v9, " ("

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1811
    invoke-static/range {v21 .. v22}, Lcom/android/server/am/ActivityManagerService;->stringifyKBSize(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1812
    const-string v9, " memtrack)"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1814
    :cond_298
    const-string v9, "\n"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1816
    new-instance v9, Lcom/android/internal/util/MemInfoReader;

    invoke-direct {v9}, Lcom/android/internal/util/MemInfoReader;-><init>()V

    .line 1817
    .local v9, "memInfo":Lcom/android/internal/util/MemInfoReader;
    invoke-virtual {v9}, Lcom/android/internal/util/MemInfoReader;->readMemInfo()V

    .line 1818
    invoke-virtual {v9}, Lcom/android/internal/util/MemInfoReader;->getRawInfo()[J

    move-result-object v10

    .line 1820
    .local v10, "infos":[J
    new-instance v11, Ljava/lang/StringBuilder;

    const/16 v12, 0x400

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1821
    .local v11, "memInfoBuilder":Ljava/lang/StringBuilder;
    invoke-static {v10}, Landroid/os/Debug;->getMemInfo([J)V

    .line 1822
    const-string v12, "  MemInfo: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1823
    const/4 v12, 0x5

    aget-wide v12, v10, v12

    invoke-static {v12, v13}, Lcom/android/server/am/ActivityManagerService;->stringifyKBSize(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " slab, "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1824
    const/4 v12, 0x4

    aget-wide v12, v10, v12

    invoke-static {v12, v13}, Lcom/android/server/am/ActivityManagerService;->stringifyKBSize(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " shmem, "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1825
    const/16 v12, 0xc

    aget-wide v12, v10, v12

    invoke-static {v12, v13}, Lcom/android/server/am/ActivityManagerService;->stringifyKBSize(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " vm alloc, "

    .line 1826
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1827
    const/16 v12, 0xd

    aget-wide v12, v10, v12

    invoke-static {v12, v13}, Lcom/android/server/am/ActivityManagerService;->stringifyKBSize(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " page tables "

    .line 1828
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1829
    const/16 v12, 0xe

    aget-wide v12, v10, v12

    invoke-static {v12, v13}, Lcom/android/server/am/ActivityManagerService;->stringifyKBSize(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " kernel stack\n"

    .line 1830
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1831
    const-string v12, "           "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1832
    const/4 v12, 0x2

    aget-wide v13, v10, v12

    invoke-static {v13, v14}, Lcom/android/server/am/ActivityManagerService;->stringifyKBSize(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " buffers, "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1833
    const/4 v12, 0x3

    aget-wide v13, v10, v12

    invoke-static {v13, v14}, Lcom/android/server/am/ActivityManagerService;->stringifyKBSize(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " cached, "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1834
    const/16 v13, 0xb

    aget-wide v13, v10, v13

    invoke-static {v13, v14}, Lcom/android/server/am/ActivityManagerService;->stringifyKBSize(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " mapped, "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1835
    const/4 v13, 0x1

    aget-wide v14, v10, v13

    invoke-static {v14, v15}, Lcom/android/server/am/ActivityManagerService;->stringifyKBSize(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " free\n"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1836
    const/16 v13, 0xa

    aget-wide v14, v10, v13

    const-wide/16 v24, 0x0

    cmp-long v14, v14, v24

    if-eqz v14, :cond_385

    .line 1837
    const-string v14, "  ZRAM: "

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1838
    aget-wide v14, v10, v13

    invoke-static {v14, v15}, Lcom/android/server/am/ActivityManagerService;->stringifyKBSize(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1839
    const-string v13, " RAM, "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1840
    const/16 v13, 0x8

    aget-wide v13, v10, v13

    invoke-static {v13, v14}, Lcom/android/server/am/ActivityManagerService;->stringifyKBSize(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1841
    const-string v13, " swap total, "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1842
    const/16 v13, 0x9

    aget-wide v13, v10, v13

    invoke-static {v13, v14}, Lcom/android/server/am/ActivityManagerService;->stringifyKBSize(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1843
    const-string v13, " swap free\n"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1845
    :cond_385
    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->getKsmInfo()[J

    move-result-object v13

    .line 1846
    .local v13, "ksm":[J
    const/4 v14, 0x1

    aget-wide v30, v13, v14

    const-wide/16 v14, 0x0

    cmp-long v17, v30, v14

    if-nez v17, :cond_3a8

    const/16 v17, 0x0

    aget-wide v24, v13, v17

    cmp-long v17, v24, v14

    if-nez v17, :cond_3a8

    const/16 v17, 0x2

    aget-wide v24, v13, v17

    cmp-long v17, v24, v14

    if-nez v17, :cond_3a8

    aget-wide v24, v13, v12

    cmp-long v17, v24, v14

    if-eqz v17, :cond_3e8

    .line 1848
    :cond_3a8
    const-string v14, "  KSM: "

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1849
    const/4 v14, 0x1

    aget-wide v14, v13, v14

    invoke-static {v14, v15}, Lcom/android/server/am/ActivityManagerService;->stringifyKBSize(J)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1850
    const-string v14, " saved from shared "

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1851
    const/4 v14, 0x0

    aget-wide v30, v13, v14

    invoke-static/range {v30 .. v31}, Lcom/android/server/am/ActivityManagerService;->stringifyKBSize(J)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1852
    const-string v14, "\n       "

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1853
    const/4 v14, 0x2

    aget-wide v14, v13, v14

    invoke-static {v14, v15}, Lcom/android/server/am/ActivityManagerService;->stringifyKBSize(J)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1854
    const-string v14, " unshared; "

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1855
    aget-wide v14, v13, v12

    invoke-static {v14, v15}, Lcom/android/server/am/ActivityManagerService;->stringifyKBSize(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1856
    const-string v12, " volatile\n"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1858
    :cond_3e8
    const-string v12, "  Free RAM: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1859
    invoke-virtual {v9}, Lcom/android/internal/util/MemInfoReader;->getCachedSizeKb()J

    move-result-wide v14

    add-long v14, v35, v14

    .line 1860
    invoke-virtual {v9}, Lcom/android/internal/util/MemInfoReader;->getFreeSizeKb()J

    move-result-wide v19

    add-long v14, v14, v19

    .line 1859
    invoke-static {v14, v15}, Lcom/android/server/am/ActivityManagerService;->stringifyKBSize(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1861
    const-string v12, "\n"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1862
    invoke-virtual {v9}, Lcom/android/internal/util/MemInfoReader;->getKernelUsedSizeKb()J

    move-result-wide v14

    .line 1863
    .local v14, "kernelUsed":J
    invoke-static {}, Landroid/os/Debug;->getIonHeapsSizeKb()J

    move-result-wide v19

    .line 1864
    .local v19, "ionHeap":J
    invoke-static {}, Landroid/os/Debug;->getIonPoolsSizeKb()J

    move-result-wide v30

    .line 1865
    .local v30, "ionPool":J
    invoke-static {}, Landroid/os/Debug;->getDmabufMappedSizeKb()J

    move-result-wide v32

    .line 1866
    .local v32, "dmabufMapped":J
    const-wide/16 v24, 0x0

    cmp-long v12, v19, v24

    if-ltz v12, :cond_43b

    cmp-long v12, v30, v24

    if-ltz v12, :cond_43b

    .line 1867
    sub-long v47, v19, v32

    .line 1868
    .local v47, "ionUnmapped":J
    const-string v12, "       ION: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1869
    add-long v51, v19, v30

    invoke-static/range {v51 .. v52}, Lcom/android/server/am/ActivityManagerService;->stringifyKBSize(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1870
    const-string v12, "\n"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1871
    add-long v14, v14, v47

    .line 1875
    sub-long v0, v0, v49

    .line 1876
    add-long v0, v0, v32

    .line 1877
    .end local v47    # "ionUnmapped":J
    goto :goto_494

    .line 1878
    :cond_43b
    invoke-static {}, Landroid/os/Debug;->getDmabufTotalExportedKb()J

    move-result-wide v47

    .line 1879
    .local v47, "totalExportedDmabuf":J
    const-wide/16 v24, 0x0

    cmp-long v12, v47, v24

    if-ltz v12, :cond_45e

    .line 1880
    sub-long v51, v47, v32

    .line 1881
    .local v51, "dmabufUnmapped":J
    const-string v12, "DMA-BUF: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1882
    invoke-static/range {v47 .. v48}, Lcom/android/server/am/ActivityManagerService;->stringifyKBSize(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1883
    const-string v12, "\n"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1885
    add-long v14, v14, v51

    .line 1887
    sub-long v0, v0, v49

    .line 1888
    add-long v0, v0, v32

    .line 1892
    .end local v51    # "dmabufUnmapped":J
    :cond_45e
    invoke-static {}, Landroid/os/Debug;->getDmabufHeapTotalExportedKb()J

    move-result-wide v51

    .line 1893
    .local v51, "totalExportedDmabufHeap":J
    const-wide/16 v24, 0x0

    cmp-long v12, v51, v24

    if-ltz v12, :cond_479

    .line 1894
    const-string v12, "DMA-BUF Heap: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1895
    invoke-static/range {v51 .. v52}, Lcom/android/server/am/ActivityManagerService;->stringifyKBSize(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1896
    const-string v12, "\n"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1899
    :cond_479
    invoke-static {}, Landroid/os/Debug;->getDmabufHeapPoolsSizeKb()J

    move-result-wide v53

    .line 1900
    .local v53, "totalDmabufHeapPool":J
    const-wide/16 v24, 0x0

    cmp-long v12, v53, v24

    if-ltz v12, :cond_494

    .line 1901
    const-string v12, "DMA-BUF Heaps pool: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1902
    invoke-static/range {v53 .. v54}, Lcom/android/server/am/ActivityManagerService;->stringifyKBSize(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1903
    const-string v12, "\n"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1907
    .end local v47    # "totalExportedDmabuf":J
    .end local v51    # "totalExportedDmabufHeap":J
    .end local v53    # "totalDmabufHeapPool":J
    :cond_494
    :goto_494
    invoke-static {}, Landroid/os/Debug;->getGpuTotalUsageKb()J

    move-result-wide v47

    .line 1908
    .local v47, "gpuUsage":J
    const-wide/16 v24, 0x0

    cmp-long v12, v47, v24

    if-ltz v12, :cond_4ea

    .line 1909
    invoke-static {}, Landroid/os/Debug;->getGpuPrivateMemoryKb()J

    move-result-wide v51

    .line 1910
    .local v51, "gpuPrivateUsage":J
    cmp-long v12, v51, v24

    if-ltz v12, :cond_4d9

    .line 1911
    sub-long v24, v47, v51

    .line 1912
    .local v24, "gpuDmaBufUsage":J
    const-string v12, "      GPU: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1913
    invoke-static/range {v47 .. v48}, Lcom/android/server/am/ActivityManagerService;->stringifyKBSize(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1914
    const-string v12, " ("

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1915
    invoke-static/range {v24 .. v25}, Lcom/android/server/am/ActivityManagerService;->stringifyKBSize(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1916
    const-string v12, " dmabuf + "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1917
    invoke-static/range {v51 .. v52}, Lcom/android/server/am/ActivityManagerService;->stringifyKBSize(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1918
    const-string v12, " private)\n"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1921
    sub-long v0, v0, v45

    .line 1922
    add-long v14, v14, v51

    .line 1923
    .end local v24    # "gpuDmaBufUsage":J
    move-wide/from16 v24, v14

    move-wide v14, v0

    goto :goto_4ed

    .line 1924
    :cond_4d9
    const-string v12, "       GPU: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1925
    invoke-static/range {v47 .. v48}, Lcom/android/server/am/ActivityManagerService;->stringifyKBSize(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1926
    const-string v12, "\n"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1930
    .end local v51    # "gpuPrivateUsage":J
    :cond_4ea
    move-wide/from16 v24, v14

    move-wide v14, v0

    .end local v0    # "totalPss":J
    .local v14, "totalPss":J
    .local v24, "kernelUsed":J
    :goto_4ed
    const-string v0, "  Used RAM: "

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1931
    sub-long v0, v14, v35

    add-long v0, v0, v24

    invoke-static {v0, v1}, Lcom/android/server/am/ActivityManagerService;->stringifyKBSize(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1933
    const-string v0, "\n"

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1937
    const-string v0, "  Lost RAM: "

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1938
    invoke-virtual {v9}, Lcom/android/internal/util/MemInfoReader;->getTotalSizeKb()J

    move-result-wide v0

    sub-long v51, v14, v43

    sub-long v0, v0, v51

    .line 1939
    invoke-virtual {v9}, Lcom/android/internal/util/MemInfoReader;->getFreeSizeKb()J

    move-result-wide v51

    sub-long v0, v0, v51

    invoke-virtual {v9}, Lcom/android/internal/util/MemInfoReader;->getCachedSizeKb()J

    move-result-wide v51

    sub-long v0, v0, v51

    sub-long v0, v0, v24

    .line 1940
    invoke-virtual {v9}, Lcom/android/internal/util/MemInfoReader;->getZramTotalSizeKb()J

    move-result-wide v51

    sub-long v0, v0, v51

    .line 1938
    invoke-static {v0, v1}, Lcom/android/server/am/ActivityManagerService;->stringifyKBSize(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1941
    const-string v0, "\n"

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1942
    const-string v0, "ActivityManager"

    const-string v1, "Low on memory:"

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1943
    const-string v0, "ActivityManager"

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1944
    const-string v0, "ActivityManager"

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1945
    const-string v0, "ActivityManager"

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1947
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x400

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    move-object v1, v0

    .line 1948
    .local v1, "dropBuilder":Ljava/lang/StringBuilder;
    const-string v0, "Low on memory:"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1949
    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 1950
    const/16 v0, 0xa

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1951
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 1952
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 1953
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1954
    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 1955
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1956
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    move-object v12, v0

    .line 1957
    .local v12, "catSw":Ljava/io/StringWriter;
    move/from16 v17, v3

    move-object/from16 v34, v4

    move-object/from16 v3, p0

    .end local v3    # "lastOomAdj":I
    .end local v4    # "shortNativeBuilder":Ljava/lang/StringBuilder;
    .local v17, "lastOomAdj":I
    .local v34, "shortNativeBuilder":Ljava/lang/StringBuilder;
    iget-object v4, v3, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v4

    .line 1958
    :try_start_587
    new-instance v0, Lcom/android/internal/util/FastPrintWriter;
    :try_end_589
    .catchall {:try_start_587 .. :try_end_589} :catchall_674

    const/16 v5, 0x100

    move-object/from16 v37, v6

    const/4 v6, 0x0

    .end local v6    # "fullJavaBuilder":Ljava/lang/StringBuilder;
    .local v37, "fullJavaBuilder":Ljava/lang/StringBuilder;
    :try_start_58e
    invoke-direct {v0, v12, v6, v5}, Lcom/android/internal/util/FastPrintWriter;-><init>(Ljava/io/Writer;ZI)V

    move-object/from16 v53, v0

    .line 1959
    .local v53, "catPw":Ljava/io/PrintWriter;
    new-array v0, v6, [Ljava/lang/String;

    move-object/from16 v54, v0

    .line 1960
    .local v54, "emptyArgs":[Ljava/lang/String;
    invoke-virtual/range {v53 .. v53}, Ljava/io/PrintWriter;->println()V

    .line 1961
    iget-object v5, v3, Lcom/android/server/am/AppProfiler;->mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForProcLockedSection()V

    monitor-enter v5
    :try_end_5a0
    .catchall {:try_start_58e .. :try_end_5a0} :catchall_660

    .line 1962
    :try_start_5a0
    iget-object v0, v3, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mProcessList:Lcom/android/server/am/ProcessList;

    const/16 v57, 0x0

    const/16 v58, -0x1

    const/16 v52, 0x0

    const/16 v55, 0x0

    const/16 v56, 0x0

    move-object/from16 v51, v0

    invoke-virtual/range {v51 .. v58}, Lcom/android/server/am/ProcessList;->dumpProcessesLSP(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;IZLjava/lang/String;I)V

    .line 1963
    monitor-exit v5
    :try_end_5b4
    .catchall {:try_start_5a0 .. :try_end_5b4} :catchall_666

    :try_start_5b4
    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    .line 1964
    invoke-virtual/range {v53 .. v53}, Ljava/io/PrintWriter;->println()V

    .line 1965
    iget-object v0, v3, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mServices:Lcom/android/server/am/ActiveServices;

    const/16 v60, 0x0

    const/16 v61, 0x0

    const/16 v56, 0x0

    const/16 v59, 0x0

    move-object/from16 v55, v0

    move-object/from16 v57, v53

    move-object/from16 v58, v54

    invoke-virtual/range {v55 .. v61}, Lcom/android/server/am/ActiveServices;->newServiceDumperLocked(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;IZLjava/lang/String;)Lcom/android/server/am/ActiveServices$ServiceDumper;

    move-result-object v0

    .line 1966
    invoke-virtual {v0}, Lcom/android/server/am/ActiveServices$ServiceDumper;->dumpLocked()V

    .line 1967
    invoke-virtual/range {v53 .. v53}, Ljava/io/PrintWriter;->println()V

    .line 1968
    iget-object v0, v3, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mAtmInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    const-string v56, "activities"

    const/16 v63, 0x0

    const/16 v64, -0x1

    const/16 v57, 0x0

    const/16 v60, 0x0

    const/16 v61, 0x0

    const/16 v62, 0x0

    move-object/from16 v55, v0

    move-object/from16 v58, v53

    move-object/from16 v59, v54

    invoke-virtual/range {v55 .. v64}, Lcom/android/server/wm/ActivityTaskManagerInternal;->dump(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;IZZLjava/lang/String;I)V

    .line 1970
    invoke-virtual/range {v53 .. v53}, Ljava/io/PrintWriter;->flush()V

    .line 1971
    .end local v53    # "catPw":Ljava/io/PrintWriter;
    .end local v54    # "emptyArgs":[Ljava/lang/String;
    monitor-exit v4
    :try_end_5f5
    .catchall {:try_start_5b4 .. :try_end_5f5} :catchall_660

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .line 1972
    invoke-virtual {v12}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1973
    const/16 v0, 0x51

    invoke-static {v0}, Lcom/android/internal/util/FrameworkStatsLog;->write(I)V

    .line 1974
    iget-object v0, v3, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    const-string/jumbo v52, "lowmem"

    const-string/jumbo v54, "system_server"

    .line 1975
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v58

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v59

    .line 1974
    const/16 v53, 0x0

    const/16 v55, 0x0

    const/16 v56, 0x0

    const/16 v57, 0x0

    const/16 v60, 0x0

    const/16 v61, 0x0

    const/16 v62, 0x0

    const/16 v63, 0x0

    const/16 v64, 0x0

    const/16 v65, 0x0

    move-object/from16 v51, v0

    invoke-virtual/range {v51 .. v65}, Lcom/android/server/am/ActivityManagerService;->addErrorToDropBox(Ljava/lang/String;Lcom/android/server/am/ProcessRecord;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/am/ProcessRecord;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Landroid/app/ApplicationErrorReport$CrashInfo;Ljava/lang/Float;Landroid/os/incremental/IncrementalMetrics;Ljava/util/UUID;Lcom/android/server/am/ActivityManagerService$VolatileDropboxEntryStates;)V

    .line 1977
    iget-object v5, v3, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v5

    .line 1978
    :try_start_633
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v51
    :try_end_637
    .catchall {:try_start_633 .. :try_end_637} :catchall_656

    move-wide/from16 v53, v51

    .line 1979
    .local v53, "now":J
    move-object v6, v1

    .end local v1    # "dropBuilder":Ljava/lang/StringBuilder;
    .local v6, "dropBuilder":Ljava/lang/StringBuilder;
    :try_start_63a
    iget-wide v0, v3, Lcom/android/server/am/AppProfiler;->mLastMemUsageReportTime:J
    :try_end_63c
    .catchall {:try_start_63a .. :try_end_63c} :catchall_650

    move-object/from16 v38, v6

    move-object/from16 v18, v7

    move-wide/from16 v6, v53

    .end local v7    # "stack":Ljava/lang/StringBuilder;
    .end local v53    # "now":J
    .local v6, "now":J
    .local v18, "stack":Ljava/lang/StringBuilder;
    .local v38, "dropBuilder":Ljava/lang/StringBuilder;
    cmp-long v0, v0, v6

    if-gez v0, :cond_64b

    .line 1980
    :try_start_646
    iput-wide v6, v3, Lcom/android/server/am/AppProfiler;->mLastMemUsageReportTime:J

    goto :goto_64b

    .line 1982
    .end local v6    # "now":J
    :catchall_649
    move-exception v0

    goto :goto_65b

    :cond_64b
    :goto_64b
    monitor-exit v5
    :try_end_64c
    .catchall {:try_start_646 .. :try_end_64c} :catchall_649

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .line 1983
    return-void

    .line 1982
    .end local v18    # "stack":Ljava/lang/StringBuilder;
    .end local v38    # "dropBuilder":Ljava/lang/StringBuilder;
    .local v6, "dropBuilder":Ljava/lang/StringBuilder;
    .restart local v7    # "stack":Ljava/lang/StringBuilder;
    :catchall_650
    move-exception v0

    move-object/from16 v38, v6

    move-object/from16 v18, v7

    .end local v6    # "dropBuilder":Ljava/lang/StringBuilder;
    .end local v7    # "stack":Ljava/lang/StringBuilder;
    .restart local v18    # "stack":Ljava/lang/StringBuilder;
    .restart local v38    # "dropBuilder":Ljava/lang/StringBuilder;
    goto :goto_65b

    .end local v18    # "stack":Ljava/lang/StringBuilder;
    .end local v38    # "dropBuilder":Ljava/lang/StringBuilder;
    .restart local v1    # "dropBuilder":Ljava/lang/StringBuilder;
    .restart local v7    # "stack":Ljava/lang/StringBuilder;
    :catchall_656
    move-exception v0

    move-object/from16 v38, v1

    move-object/from16 v18, v7

    .end local v1    # "dropBuilder":Ljava/lang/StringBuilder;
    .end local v7    # "stack":Ljava/lang/StringBuilder;
    .restart local v18    # "stack":Ljava/lang/StringBuilder;
    .restart local v38    # "dropBuilder":Ljava/lang/StringBuilder;
    :goto_65b
    :try_start_65b
    monitor-exit v5
    :try_end_65c
    .catchall {:try_start_65b .. :try_end_65c} :catchall_649

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v0

    .line 1971
    .end local v18    # "stack":Ljava/lang/StringBuilder;
    .end local v38    # "dropBuilder":Ljava/lang/StringBuilder;
    .restart local v1    # "dropBuilder":Ljava/lang/StringBuilder;
    .restart local v7    # "stack":Ljava/lang/StringBuilder;
    :catchall_660
    move-exception v0

    move-object/from16 v38, v1

    move-object/from16 v18, v7

    .end local v1    # "dropBuilder":Ljava/lang/StringBuilder;
    .end local v7    # "stack":Ljava/lang/StringBuilder;
    .restart local v18    # "stack":Ljava/lang/StringBuilder;
    .restart local v38    # "dropBuilder":Ljava/lang/StringBuilder;
    goto :goto_67b

    .line 1963
    .end local v18    # "stack":Ljava/lang/StringBuilder;
    .end local v38    # "dropBuilder":Ljava/lang/StringBuilder;
    .restart local v1    # "dropBuilder":Ljava/lang/StringBuilder;
    .restart local v7    # "stack":Ljava/lang/StringBuilder;
    .local v53, "catPw":Ljava/io/PrintWriter;
    .restart local v54    # "emptyArgs":[Ljava/lang/String;
    :catchall_666
    move-exception v0

    move-object/from16 v38, v1

    move-object/from16 v18, v7

    .end local v1    # "dropBuilder":Ljava/lang/StringBuilder;
    .end local v7    # "stack":Ljava/lang/StringBuilder;
    .restart local v18    # "stack":Ljava/lang/StringBuilder;
    .restart local v38    # "dropBuilder":Ljava/lang/StringBuilder;
    :goto_66b
    :try_start_66b
    monitor-exit v5
    :try_end_66c
    .catchall {:try_start_66b .. :try_end_66c} :catchall_672

    :try_start_66c
    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    .end local v2    # "tag":Ljava/lang/StringBuilder;
    .end local v8    # "fullNativeBuilder":Ljava/lang/StringBuilder;
    .end local v9    # "memInfo":Lcom/android/internal/util/MemInfoReader;
    .end local v10    # "infos":[J
    .end local v11    # "memInfoBuilder":Ljava/lang/StringBuilder;
    .end local v12    # "catSw":Ljava/io/StringWriter;
    .end local v13    # "ksm":[J
    .end local v14    # "totalPss":J
    .end local v16    # "stats":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/os/ProcessCpuTracker$Stats;>;"
    .end local v17    # "lastOomAdj":I
    .end local v18    # "stack":Ljava/lang/StringBuilder;
    .end local v19    # "ionHeap":J
    .end local v21    # "totalMemtrack":J
    .end local v23    # "statsCount":I
    .end local v24    # "kernelUsed":J
    .end local v26    # "memtrackTmp":[J
    .end local v27    # "swaptrackTmp":[J
    .end local v28    # "infoMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/am/ProcessMemInfo;>;"
    .end local v29    # "firstLine":Z
    .end local v30    # "ionPool":J
    .end local v32    # "dmabufMapped":J
    .end local v34    # "shortNativeBuilder":Ljava/lang/StringBuilder;
    .end local v35    # "cachedPss":J
    .end local v37    # "fullJavaBuilder":Ljava/lang/StringBuilder;
    .end local v38    # "dropBuilder":Ljava/lang/StringBuilder;
    .end local v39    # "extraNativeRam":J
    .end local v41    # "extraNativeMemtrack":J
    .end local v43    # "totalSwapPss":J
    .end local v45    # "totalMemtrackGl":J
    .end local v47    # "gpuUsage":J
    .end local v49    # "totalMemtrackGraphics":J
    .end local p0    # "this":Lcom/android/server/am/AppProfiler;
    .end local p1    # "memInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessMemInfo;>;"
    throw v0

    .line 1971
    .end local v53    # "catPw":Ljava/io/PrintWriter;
    .end local v54    # "emptyArgs":[Ljava/lang/String;
    .restart local v2    # "tag":Ljava/lang/StringBuilder;
    .restart local v8    # "fullNativeBuilder":Ljava/lang/StringBuilder;
    .restart local v9    # "memInfo":Lcom/android/internal/util/MemInfoReader;
    .restart local v10    # "infos":[J
    .restart local v11    # "memInfoBuilder":Ljava/lang/StringBuilder;
    .restart local v12    # "catSw":Ljava/io/StringWriter;
    .restart local v13    # "ksm":[J
    .restart local v14    # "totalPss":J
    .restart local v16    # "stats":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/os/ProcessCpuTracker$Stats;>;"
    .restart local v17    # "lastOomAdj":I
    .restart local v18    # "stack":Ljava/lang/StringBuilder;
    .restart local v19    # "ionHeap":J
    .restart local v21    # "totalMemtrack":J
    .restart local v23    # "statsCount":I
    .restart local v24    # "kernelUsed":J
    .restart local v26    # "memtrackTmp":[J
    .restart local v27    # "swaptrackTmp":[J
    .restart local v28    # "infoMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/am/ProcessMemInfo;>;"
    .restart local v29    # "firstLine":Z
    .restart local v30    # "ionPool":J
    .restart local v32    # "dmabufMapped":J
    .restart local v34    # "shortNativeBuilder":Ljava/lang/StringBuilder;
    .restart local v35    # "cachedPss":J
    .restart local v37    # "fullJavaBuilder":Ljava/lang/StringBuilder;
    .restart local v38    # "dropBuilder":Ljava/lang/StringBuilder;
    .restart local v39    # "extraNativeRam":J
    .restart local v41    # "extraNativeMemtrack":J
    .restart local v43    # "totalSwapPss":J
    .restart local v45    # "totalMemtrackGl":J
    .restart local v47    # "gpuUsage":J
    .restart local v49    # "totalMemtrackGraphics":J
    .restart local p0    # "this":Lcom/android/server/am/AppProfiler;
    .restart local p1    # "memInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessMemInfo;>;"
    :catchall_670
    move-exception v0

    goto :goto_67b

    .line 1963
    .restart local v53    # "catPw":Ljava/io/PrintWriter;
    .restart local v54    # "emptyArgs":[Ljava/lang/String;
    :catchall_672
    move-exception v0

    goto :goto_66b

    .line 1971
    .end local v18    # "stack":Ljava/lang/StringBuilder;
    .end local v37    # "fullJavaBuilder":Ljava/lang/StringBuilder;
    .end local v38    # "dropBuilder":Ljava/lang/StringBuilder;
    .end local v53    # "catPw":Ljava/io/PrintWriter;
    .end local v54    # "emptyArgs":[Ljava/lang/String;
    .restart local v1    # "dropBuilder":Ljava/lang/StringBuilder;
    .local v6, "fullJavaBuilder":Ljava/lang/StringBuilder;
    .restart local v7    # "stack":Ljava/lang/StringBuilder;
    :catchall_674
    move-exception v0

    move-object/from16 v38, v1

    move-object/from16 v37, v6

    move-object/from16 v18, v7

    .end local v1    # "dropBuilder":Ljava/lang/StringBuilder;
    .end local v6    # "fullJavaBuilder":Ljava/lang/StringBuilder;
    .end local v7    # "stack":Ljava/lang/StringBuilder;
    .restart local v18    # "stack":Ljava/lang/StringBuilder;
    .restart local v37    # "fullJavaBuilder":Ljava/lang/StringBuilder;
    .restart local v38    # "dropBuilder":Ljava/lang/StringBuilder;
    :goto_67b
    monitor-exit v4
    :try_end_67c
    .catchall {:try_start_66c .. :try_end_67c} :catchall_670

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v0
.end method

.method requestPssAllProcsLPr(JZZ)V
    .registers 15
    .param p1, "now"    # J
    .param p3, "always"    # Z
    .param p4, "memLowered"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProcLock"
        }
    .end annotation

    .line 1271
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfilerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1272
    if-nez p3, :cond_20

    .line 1273
    :try_start_5
    iget-wide v1, p0, Lcom/android/server/am/AppProfiler;->mLastFullPssTime:J

    .line 1274
    if-eqz p4, :cond_13

    iget-object v3, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, v3, Lcom/android/server/am/ActivityManagerService;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v3, v3, Lcom/android/server/am/ActivityManagerConstants;->FULL_PSS_LOWERED_INTERVAL:J

    goto :goto_19

    .line 1309
    :catchall_10
    move-exception v1

    goto/16 :goto_8a

    .line 1275
    :cond_13
    iget-object v3, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, v3, Lcom/android/server/am/ActivityManagerService;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v3, v3, Lcom/android/server/am/ActivityManagerConstants;->FULL_PSS_MIN_INTERVAL:J

    :goto_19
    add-long/2addr v1, v3

    cmp-long v1, p1, v1

    if-gez v1, :cond_20

    .line 1276
    monitor-exit v0

    return-void

    .line 1279
    :cond_20
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_PSS:Z

    if-eqz v1, :cond_3a

    .line 1280
    sget-object v1, Lcom/android/server/am/AppProfiler;->TAG_PSS:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Requesting pss of all procs!  memLowered="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1282
    :cond_3a
    iput-wide p1, p0, Lcom/android/server/am/AppProfiler;->mLastFullPssTime:J

    .line 1283
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/server/am/AppProfiler;->mFullPssOrRssPending:Z

    .line 1284
    iget-object v2, p0, Lcom/android/server/am/AppProfiler;->mPendingPssOrRssProfiles:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v1

    .local v2, "i":I
    :goto_46
    if-ltz v2, :cond_56

    .line 1285
    iget-object v3, p0, Lcom/android/server/am/AppProfiler;->mPendingPssOrRssProfiles:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/am/ProcessProfileRecord;

    invoke-virtual {v3}, Lcom/android/server/am/ProcessProfileRecord;->abortNextPssTime()V

    .line 1284
    add-int/lit8 v2, v2, -0x1

    goto :goto_46

    :cond_56
    nop

    .line 1287
    .end local v2    # "i":I
    iget-object v2, p0, Lcom/android/server/am/AppProfiler;->mPendingPssOrRssProfiles:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, v3, Lcom/android/server/am/ActivityManagerService;->mProcessList:Lcom/android/server/am/ProcessList;

    invoke-virtual {v3}, Lcom/android/server/am/ProcessList;->getLruSizeLOSP()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->ensureCapacity(I)V

    .line 1288
    iget-object v2, p0, Lcom/android/server/am/AppProfiler;->mPendingPssOrRssProfiles:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 1289
    iget-object v2, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v2, v2, Lcom/android/server/am/ActivityManagerService;->mProcessList:Lcom/android/server/am/ProcessList;

    new-instance v9, Lcom/android/server/am/AppProfiler$$ExternalSyntheticLambda5;

    move-object v3, v9

    move-object v4, p0

    move v5, p4

    move v6, p3

    move-wide v7, p1

    invoke-direct/range {v3 .. v8}, Lcom/android/server/am/AppProfiler$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/am/AppProfiler;ZZJ)V

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v9}, Lcom/android/server/am/ProcessList;->forEachLruProcessesLOSP(ZLjava/util/function/Consumer;)V

    .line 1306
    iget-object v2, p0, Lcom/android/server/am/AppProfiler;->mBgHandler:Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v2

    if-nez v2, :cond_88

    .line 1307
    iget-object v2, p0, Lcom/android/server/am/AppProfiler;->mBgHandler:Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 1309
    :cond_88
    monitor-exit v0

    .line 1310
    return-void

    .line 1309
    :goto_8a
    monitor-exit v0
    :try_end_8b
    .catchall {:try_start_5 .. :try_end_8b} :catchall_10

    throw v1
.end method

.method retrieveSettings()V
    .registers 6

    .line 2362
    const-string v0, "activity_start_pss_defer"

    const-wide/16 v1, 0x0

    const-string v3, "activity_manager"

    invoke-static {v3, v0, v1, v2}, Landroid/provider/DeviceConfig;->getLong(Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v0

    .line 2364
    .local v0, "pssDeferralMs":J
    nop

    .line 2365
    invoke-static {}, Landroid/app/ActivityThread;->currentApplication()Landroid/app/Application;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Application;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v2

    iget-object v4, p0, Lcom/android/server/am/AppProfiler;->mPssDelayConfigListener:Landroid/provider/DeviceConfig$OnPropertiesChangedListener;

    .line 2364
    invoke-static {v3, v2, v4}, Landroid/provider/DeviceConfig;->addOnPropertiesChangedListener(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/provider/DeviceConfig$OnPropertiesChangedListener;)V

    .line 2367
    iput-wide v0, p0, Lcom/android/server/am/AppProfiler;->mPssDeferralTime:J

    .line 2368
    return-void
.end method

.method final scheduleAppGcsLPf()V
    .registers 9
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation

    .line 1569
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 1571
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProcessesToGc:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_4c

    .line 1573
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProcessesToGc:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/am/ProcessRecord;

    .line 1574
    .local v0, "proc":Lcom/android/server/am/ProcessRecord;
    iget-object v2, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v2, v2, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 1576
    .local v1, "msg":Landroid/os/Message;
    iget-object v2, v0, Lcom/android/server/am/ProcessRecord;->mProfile:Lcom/android/server/am/ProcessProfileRecord;

    invoke-virtual {v2}, Lcom/android/server/am/ProcessProfileRecord;->getLastRequestedGc()J

    move-result-wide v2

    iget-object v4, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v4, v4, Lcom/android/server/am/ActivityManagerService;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v4, v4, Lcom/android/server/am/ActivityManagerConstants;->GC_MIN_INTERVAL:J

    add-long/2addr v2, v4

    .line 1577
    .local v2, "when":J
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 1578
    .local v4, "now":J
    iget-object v6, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v6, v6, Lcom/android/server/am/ActivityManagerService;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v6, v6, Lcom/android/server/am/ActivityManagerConstants;->GC_TIMEOUT:J

    add-long/2addr v6, v4

    cmp-long v6, v2, v6

    if-gez v6, :cond_45

    .line 1579
    iget-object v6, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v6, v6, Lcom/android/server/am/ActivityManagerService;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v6, v6, Lcom/android/server/am/ActivityManagerConstants;->GC_TIMEOUT:J

    add-long v2, v4, v6

    .line 1581
    :cond_45
    iget-object v6, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v6, v6, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    invoke-virtual {v6, v1, v2, v3}, Landroid/os/Handler;->sendMessageAtTime(Landroid/os/Message;J)Z

    .line 1583
    .end local v0    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v1    # "msg":Landroid/os/Message;
    .end local v2    # "when":J
    .end local v4    # "now":J
    :cond_4c
    return-void
.end method

.method setAgentAppLPf(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "agent"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation

    .line 2115
    if-nez p2, :cond_17

    .line 2116
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mAppAgentMap:Ljava/util/Map;

    if-eqz v0, :cond_50

    .line 2117
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mAppAgentMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2118
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mAppAgentMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_50

    .line 2119
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/am/AppProfiler;->mAppAgentMap:Ljava/util/Map;

    goto :goto_50

    .line 2123
    :cond_17
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mAppAgentMap:Ljava/util/Map;

    if-nez v0, :cond_22

    .line 2124
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/AppProfiler;->mAppAgentMap:Ljava/util/Map;

    .line 2126
    :cond_22
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mAppAgentMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    const/16 v1, 0x64

    if-lt v0, v1, :cond_4b

    .line 2128
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "App agent map has too many entries, cannot add "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ActivityManager"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2130
    return-void

    .line 2132
    :cond_4b
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mAppAgentMap:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2134
    :cond_50
    :goto_50
    return-void
.end method

.method setAllowLowerMemLevelLocked(Z)V
    .registers 2
    .param p1, "allowLowerMemLevel"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1353
    iput-boolean p1, p0, Lcom/android/server/am/AppProfiler;->mAllowLowerMemLevel:Z

    .line 1354
    return-void
.end method

.method setCpuInfoService()V
    .registers 5

    .line 2348
    new-instance v0, Lcom/android/server/am/AppProfiler$CpuBinder;

    invoke-direct {v0, p0}, Lcom/android/server/am/AppProfiler$CpuBinder;-><init>(Lcom/android/server/am/AppProfiler;)V

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "cpuinfo"

    invoke-static {v3, v0, v1, v2}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;ZI)V

    .line 2351
    return-void
.end method

.method setDumpHeapDebugLimit(Ljava/lang/String;IJLjava/lang/String;)V
    .registers 10
    .param p1, "processName"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .param p3, "maxMemSize"    # J
    .param p5, "reportPackage"    # Ljava/lang/String;

    .line 1161
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfilerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1162
    const-wide/16 v1, 0x0

    cmp-long v1, p3, v1

    if-lez v1, :cond_1a

    .line 1163
    :try_start_9
    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mMemWatchProcesses:Lcom/android/internal/app/ProcessMap;

    new-instance v2, Landroid/util/Pair;

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-direct {v2, v3, p5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, p1, p2, v2}, Lcom/android/internal/app/ProcessMap;->put(Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_2b

    .line 1171
    :catchall_18
    move-exception v1

    goto :goto_2d

    .line 1165
    :cond_1a
    if-eqz p2, :cond_22

    .line 1166
    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mMemWatchProcesses:Lcom/android/internal/app/ProcessMap;

    invoke-virtual {v1, p1, p2}, Lcom/android/internal/app/ProcessMap;->remove(Ljava/lang/String;I)Ljava/lang/Object;

    goto :goto_2b

    .line 1168
    :cond_22
    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mMemWatchProcesses:Lcom/android/internal/app/ProcessMap;

    invoke-virtual {v1}, Lcom/android/internal/app/ProcessMap;->getMap()Landroid/util/ArrayMap;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1171
    :goto_2b
    monitor-exit v0

    .line 1172
    return-void

    .line 1171
    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_9 .. :try_end_2e} :catchall_18

    throw v1
.end method

.method setMemFactorOverrideLocked(I)V
    .registers 2
    .param p1, "factor"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1358
    iput p1, p0, Lcom/android/server/am/AppProfiler;->mMemFactorOverride:I

    .line 1359
    return-void
.end method

.method setProfileAppLPf(Ljava/lang/String;Landroid/app/ProfilerInfo;)V
    .registers 5
    .param p1, "processName"    # Ljava/lang/String;
    .param p2, "profilerInfo"    # Landroid/app/ProfilerInfo;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation

    .line 2094
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v0, p1}, Lcom/android/server/am/AppProfiler$ProfileData;->setProfileApp(Ljava/lang/String;)V

    .line 2096
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v0}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfilerInfo()Landroid/app/ProfilerInfo;

    move-result-object v0

    if-eqz v0, :cond_24

    .line 2097
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v0}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfilerInfo()Landroid/app/ProfilerInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/app/ProfilerInfo;->profileFd:Landroid/os/ParcelFileDescriptor;

    if-eqz v0, :cond_24

    .line 2099
    :try_start_17
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v0}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfilerInfo()Landroid/app/ProfilerInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/app/ProfilerInfo;->profileFd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_22} :catch_23

    .line 2101
    goto :goto_24

    .line 2100
    :catch_23
    move-exception v0

    .line 2104
    :cond_24
    :goto_24
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    new-instance v1, Landroid/app/ProfilerInfo;

    invoke-direct {v1, p2}, Landroid/app/ProfilerInfo;-><init>(Landroid/app/ProfilerInfo;)V

    invoke-virtual {v0, v1}, Lcom/android/server/am/AppProfiler$ProfileData;->setProfilerInfo(Landroid/app/ProfilerInfo;)V

    .line 2105
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/am/AppProfiler;->mProfileType:I

    .line 2106
    return-void
.end method

.method setProfileProcLPf(Lcom/android/server/am/ProcessRecord;)V
    .registers 3
    .param p1, "proc"    # Lcom/android/server/am/ProcessRecord;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation

    .line 2110
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v0, p1}, Lcom/android/server/am/AppProfiler$ProfileData;->setProfileProc(Lcom/android/server/am/ProcessRecord;)V

    .line 2111
    return-void
.end method

.method setTestPssMode(Z)V
    .registers 6
    .param p1, "enabled"    # Z

    .line 1313
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForProcLockedSection()V

    monitor-enter v0

    .line 1314
    :try_start_6
    iput-boolean p1, p0, Lcom/android/server/am/AppProfiler;->mTestPssOrRssMode:Z

    .line 1315
    if-eqz p1, :cond_15

    .line 1318
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    const/4 v3, 0x1

    invoke-virtual {p0, v1, v2, v3, v3}, Lcom/android/server/am/AppProfiler;->requestPssAllProcsLPr(JZZ)V

    goto :goto_15

    .line 1320
    :catchall_13
    move-exception v1

    goto :goto_1a

    :cond_15
    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_6 .. :try_end_16} :catchall_13

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    .line 1321
    return-void

    .line 1320
    :goto_1a
    :try_start_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_1a .. :try_end_1b} :catchall_13

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    throw v1
.end method

.method setupProfilerInfoLocked(Landroid/app/IApplicationThread;Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/ActiveInstrumentation;)Landroid/app/ProfilerInfo;
    .registers 26
    .param p1, "thread"    # Landroid/app/IApplicationThread;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p3, "instr"    # Lcom/android/server/am/ActiveInstrumentation;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2398
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    const/4 v5, 0x0

    .line 2399
    .local v5, "profilerInfo":Landroid/app/ProfilerInfo;
    const/4 v6, 0x0

    .line 2400
    .local v6, "preBindAgent":Ljava/lang/String;
    iget-object v7, v3, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    .line 2401
    .local v7, "processName":Ljava/lang/String;
    iget-object v8, v1, Lcom/android/server/am/AppProfiler;->mProfilerLock:Ljava/lang/Object;

    monitor-enter v8

    .line 2402
    :try_start_f
    iget-object v0, v1, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v0}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfileApp()Ljava/lang/String;

    move-result-object v0

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-eqz v0, :cond_72

    iget-object v0, v1, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    .line 2403
    invoke-virtual {v0}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfileApp()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_72

    .line 2404
    iget-object v0, v1, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v0, v3}, Lcom/android/server/am/AppProfiler$ProfileData;->setProfileProc(Lcom/android/server/am/ProcessRecord;)V

    .line 2405
    iget-object v0, v1, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v0}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfilerInfo()Landroid/app/ProfilerInfo;

    move-result-object v0

    if-eqz v0, :cond_8e

    .line 2408
    iget-object v0, v1, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v0}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfilerInfo()Landroid/app/ProfilerInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/app/ProfilerInfo;->profileFile:Ljava/lang/String;

    if-nez v0, :cond_4c

    iget-object v0, v1, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    .line 2409
    invoke-virtual {v0}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfilerInfo()Landroid/app/ProfilerInfo;

    move-result-object v0

    iget-boolean v0, v0, Landroid/app/ProfilerInfo;->attachAgentDuringBind:Z

    if-eqz v0, :cond_47

    goto :goto_4c

    :cond_47
    move v0, v9

    goto :goto_4d

    .line 2443
    :catchall_49
    move-exception v0

    goto/16 :goto_197

    .line 2409
    :cond_4c
    :goto_4c
    move v0, v10

    :goto_4d
    nop

    .line 2410
    .local v0, "needsInfo":Z
    if-eqz v0, :cond_5c

    .line 2411
    new-instance v11, Landroid/app/ProfilerInfo;

    iget-object v12, v1, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v12}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfilerInfo()Landroid/app/ProfilerInfo;

    move-result-object v12

    invoke-direct {v11, v12}, Landroid/app/ProfilerInfo;-><init>(Landroid/app/ProfilerInfo;)V

    goto :goto_5d

    :cond_5c
    const/4 v11, 0x0

    :goto_5d
    move-object v5, v11

    .line 2412
    iget-object v11, v1, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v11}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfilerInfo()Landroid/app/ProfilerInfo;

    move-result-object v11

    iget-object v11, v11, Landroid/app/ProfilerInfo;->agent:Ljava/lang/String;

    if-eqz v11, :cond_71

    .line 2413
    iget-object v11, v1, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v11}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfilerInfo()Landroid/app/ProfilerInfo;

    move-result-object v11

    iget-object v11, v11, Landroid/app/ProfilerInfo;->agent:Ljava/lang/String;

    move-object v6, v11

    .line 2415
    .end local v0    # "needsInfo":Z
    :cond_71
    goto :goto_8e

    .line 2416
    :cond_72
    if-eqz v4, :cond_8e

    iget-object v0, v4, Lcom/android/server/am/ActiveInstrumentation;->mProfileFile:Ljava/lang/String;

    if-eqz v0, :cond_8e

    .line 2417
    new-instance v0, Landroid/app/ProfilerInfo;

    iget-object v12, v4, Lcom/android/server/am/ActiveInstrumentation;->mProfileFile:Ljava/lang/String;

    const/16 v19, 0x0

    const/16 v20, 0x1

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object v11, v0

    invoke-direct/range {v11 .. v20}, Landroid/app/ProfilerInfo;-><init>(Ljava/lang/String;Landroid/os/ParcelFileDescriptor;IZZLjava/lang/String;ZII)V

    move-object v5, v0

    .line 2420
    :cond_8e
    :goto_8e
    iget-object v0, v1, Lcom/android/server/am/AppProfiler;->mAppAgentMap:Ljava/util/Map;

    if-eqz v0, :cond_db

    iget-object v0, v1, Lcom/android/server/am/AppProfiler;->mAppAgentMap:Ljava/util/Map;

    invoke-interface {v0, v7}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_db

    .line 2423
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/am/ProcessRecord;->isDebuggable()Z

    move-result v0

    if-eqz v0, :cond_db

    .line 2424
    iget-object v0, v1, Lcom/android/server/am/AppProfiler;->mAppAgentMap:Ljava/util/Map;

    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 2426
    .local v0, "agent":Ljava/lang/String;
    if-nez v5, :cond_ca

    .line 2427
    new-instance v21, Landroid/app/ProfilerInfo;

    iget-object v11, v1, Lcom/android/server/am/AppProfiler;->mAppAgentMap:Ljava/util/Map;

    .line 2428
    invoke-interface {v11, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    move-object/from16 v17, v11

    check-cast v17, Ljava/lang/String;

    const/16 v19, 0x0

    const/16 v20, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v18, 0x1

    move-object/from16 v11, v21

    invoke-direct/range {v11 .. v20}, Landroid/app/ProfilerInfo;-><init>(Ljava/lang/String;Landroid/os/ParcelFileDescriptor;IZZLjava/lang/String;ZII)V

    move-object/from16 v5, v21

    goto :goto_db

    .line 2430
    :cond_ca
    iget-object v11, v5, Landroid/app/ProfilerInfo;->agent:Ljava/lang/String;

    if-nez v11, :cond_db

    .line 2431
    iget-object v11, v1, Lcom/android/server/am/AppProfiler;->mAppAgentMap:Ljava/util/Map;

    invoke-interface {v11, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v5, v11, v10}, Landroid/app/ProfilerInfo;->setAgent(Ljava/lang/String;Z)Landroid/app/ProfilerInfo;

    move-result-object v11

    move-object v5, v11

    .line 2436
    .end local v0    # "agent":Ljava/lang/String;
    :cond_db
    :goto_db
    if-eqz v5, :cond_100

    iget-object v0, v5, Landroid/app/ProfilerInfo;->profileFd:Landroid/os/ParcelFileDescriptor;

    if-eqz v0, :cond_100

    .line 2437
    iget-object v0, v5, Landroid/app/ProfilerInfo;->profileFd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->dup()Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    iput-object v0, v5, Landroid/app/ProfilerInfo;->profileFd:Landroid/os/ParcelFileDescriptor;

    .line 2438
    iget-object v0, v1, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v0}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfileApp()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v7}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_100

    iget-object v0, v1, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    .line 2439
    invoke-virtual {v0}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfilerInfo()Landroid/app/ProfilerInfo;

    move-result-object v0

    if-eqz v0, :cond_100

    .line 2440
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/am/AppProfiler;->clearProfilerLPf()V

    .line 2443
    :cond_100
    monitor-exit v8
    :try_end_101
    .catchall {:try_start_f .. :try_end_101} :catchall_49

    .line 2449
    iget-object v0, v1, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mActiveInstrumentation:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_184

    if-nez v4, :cond_184

    .line 2450
    iget-object v0, v1, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mActiveInstrumentation:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v10

    move v8, v0

    .line 2451
    .local v8, "i":I
    :goto_117
    if-ltz v8, :cond_184

    invoke-virtual/range {p2 .. p2}, Lcom/android/server/am/ProcessRecord;->getActiveInstrumentation()Lcom/android/server/am/ActiveInstrumentation;

    move-result-object v0

    if-nez v0, :cond_184

    .line 2452
    iget-object v0, v1, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mActiveInstrumentation:Ljava/util/ArrayList;

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/android/server/am/ActiveInstrumentation;

    .line 2453
    .local v10, "aInstr":Lcom/android/server/am/ActiveInstrumentation;
    iget-boolean v0, v10, Lcom/android/server/am/ActiveInstrumentation;->mFinished:Z

    if-nez v0, :cond_181

    iget-object v0, v10, Lcom/android/server/am/ActiveInstrumentation;->mTargetInfo:Landroid/content/pm/ApplicationInfo;

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    iget v11, v3, Lcom/android/server/am/ProcessRecord;->uid:I

    if-ne v0, v11, :cond_181

    .line 2454
    iget-object v11, v1, Lcom/android/server/am/AppProfiler;->mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForProcLockedSection()V

    monitor-enter v11

    .line 2455
    :try_start_13c
    iget-object v0, v10, Lcom/android/server/am/ActiveInstrumentation;->mTargetProcesses:[Ljava/lang/String;

    array-length v0, v0

    if-nez v0, :cond_15a

    .line 2458
    iget-object v0, v10, Lcom/android/server/am/ActiveInstrumentation;->mTargetInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iget-object v12, v3, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget-object v12, v12, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_177

    .line 2459
    invoke-virtual {v3, v10}, Lcom/android/server/am/ProcessRecord;->setActiveInstrumentation(Lcom/android/server/am/ActiveInstrumentation;)V

    .line 2460
    iget-object v0, v10, Lcom/android/server/am/ActiveInstrumentation;->mRunningProcesses:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_177

    .line 2471
    :catchall_158
    move-exception v0

    goto :goto_17c

    .line 2463
    :cond_15a
    iget-object v0, v10, Lcom/android/server/am/ActiveInstrumentation;->mTargetProcesses:[Ljava/lang/String;

    array-length v12, v0

    move v13, v9

    :goto_15e
    if-ge v13, v12, :cond_177

    aget-object v14, v0, v13

    .line 2464
    .local v14, "proc":Ljava/lang/String;
    iget-object v15, v3, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    invoke-virtual {v14, v15}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_173

    .line 2465
    invoke-virtual {v3, v10}, Lcom/android/server/am/ProcessRecord;->setActiveInstrumentation(Lcom/android/server/am/ActiveInstrumentation;)V

    .line 2466
    iget-object v0, v10, Lcom/android/server/am/ActiveInstrumentation;->mRunningProcesses:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2467
    goto :goto_177

    .line 2464
    :cond_173
    nop

    .line 2463
    .end local v14    # "proc":Ljava/lang/String;
    add-int/lit8 v13, v13, 0x1

    goto :goto_15e

    .line 2471
    :cond_177
    :goto_177
    monitor-exit v11
    :try_end_178
    .catchall {:try_start_13c .. :try_end_178} :catchall_158

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    goto :goto_181

    :goto_17c
    :try_start_17c
    monitor-exit v11
    :try_end_17d
    .catchall {:try_start_17c .. :try_end_17d} :catchall_158

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    throw v0

    .line 2451
    .end local v10    # "aInstr":Lcom/android/server/am/ActiveInstrumentation;
    :cond_181
    :goto_181
    add-int/lit8 v8, v8, -0x1

    goto :goto_117

    .line 2478
    .end local v8    # "i":I
    :cond_184
    if-eqz v6, :cond_189

    .line 2479
    invoke-interface {v2, v6}, Landroid/app/IApplicationThread;->attachAgent(Ljava/lang/String;)V

    .line 2481
    :cond_189
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/am/ProcessRecord;->isDebuggable()Z

    move-result v0

    if-eqz v0, :cond_196

    .line 2482
    iget-object v0, v3, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    invoke-interface {v2, v0}, Landroid/app/IApplicationThread;->attachStartupAgents(Ljava/lang/String;)V

    .line 2484
    :cond_196
    return-object v5

    .line 2443
    :goto_197
    :try_start_197
    monitor-exit v8
    :try_end_198
    .catchall {:try_start_197 .. :try_end_198} :catchall_49

    throw v0
.end method

.method startHeapDumpLPf(Lcom/android/server/am/ProcessProfileRecord;Z)V
    .registers 9
    .param p1, "profile"    # Lcom/android/server/am/ProcessProfileRecord;
    .param p2, "isUserInitiated"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation

    .line 1073
    iget-object v0, p1, Lcom/android/server/am/ProcessProfileRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    .line 1074
    .local v0, "proc":Lcom/android/server/am/ProcessRecord;
    iget-object v1, v0, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    iput-object v1, p0, Lcom/android/server/am/AppProfiler;->mMemWatchDumpProcName:Ljava/lang/String;

    .line 1075
    iget-object v1, v0, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    invoke-static {v1}, Lcom/android/server/am/AppProfiler;->makeHeapDumpUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/am/AppProfiler;->mMemWatchDumpUri:Landroid/net/Uri;

    .line 1076
    invoke-virtual {p1}, Lcom/android/server/am/ProcessProfileRecord;->getPid()I

    move-result v1

    iput v1, p0, Lcom/android/server/am/AppProfiler;->mMemWatchDumpPid:I

    .line 1077
    iget v1, v0, Lcom/android/server/am/ProcessRecord;->uid:I

    iput v1, p0, Lcom/android/server/am/AppProfiler;->mMemWatchDumpUid:I

    .line 1078
    iput-boolean p2, p0, Lcom/android/server/am/AppProfiler;->mMemWatchIsUserInitiated:Z

    .line 1081
    :try_start_1a
    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mContext:Landroid/content/Context;

    const-string v2, "android"

    iget v3, p0, Lcom/android/server/am/AppProfiler;->mMemWatchDumpUid:I

    .line 1082
    invoke-static {v3}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v3

    .line 1081
    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Landroid/content/Context;->createPackageContextAsUser(Ljava/lang/String;ILandroid/os/UserHandle;)Landroid/content/Context;

    move-result-object v1
    :try_end_2b
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1a .. :try_end_2b} :catch_3f

    .line 1085
    .local v1, "ctx":Landroid/content/Context;
    nop

    .line 1086
    invoke-static {}, Lcom/android/internal/os/BackgroundThread;->getHandler()Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/android/server/am/AppProfiler$RecordPssRunnable;

    iget-object v4, p0, Lcom/android/server/am/AppProfiler;->mMemWatchDumpUri:Landroid/net/Uri;

    .line 1087
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-direct {v3, p0, p1, v4, v5}, Lcom/android/server/am/AppProfiler$RecordPssRunnable;-><init>(Lcom/android/server/am/AppProfiler;Lcom/android/server/am/ProcessProfileRecord;Landroid/net/Uri;Landroid/content/ContentResolver;)V

    .line 1086
    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1088
    return-void

    .line 1083
    .end local v1    # "ctx":Landroid/content/Context;
    :catch_3f
    move-exception v1

    .line 1084
    .local v1, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    new-instance v2, Ljava/lang/RuntimeException;

    const-string v3, "android package not found."

    invoke-direct {v2, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method updateCpuStats()V
    .registers 7

    .line 2137
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 2138
    .local v0, "now":J
    iget-object v2, p0, Lcom/android/server/am/AppProfiler;->mLastCpuTime:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    const-wide/16 v4, 0x1388

    sub-long v4, v0, v4

    cmp-long v2, v2, v4

    if-ltz v2, :cond_13

    .line 2139
    return-void

    .line 2141
    :cond_13
    iget-object v2, p0, Lcom/android/server/am/AppProfiler;->mProcessCpuMutexFree:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v2

    if-eqz v2, :cond_2a

    .line 2142
    iget-object v2, p0, Lcom/android/server/am/AppProfiler;->mProcessCpuThread:Ljava/lang/Thread;

    monitor-enter v2

    .line 2143
    :try_start_20
    iget-object v3, p0, Lcom/android/server/am/AppProfiler;->mProcessCpuThread:Ljava/lang/Thread;

    invoke-virtual {v3}, Ljava/lang/Object;->notify()V

    .line 2144
    monitor-exit v2

    goto :goto_2a

    :catchall_27
    move-exception v3

    monitor-exit v2
    :try_end_29
    .catchall {:try_start_20 .. :try_end_29} :catchall_27

    throw v3

    .line 2146
    :cond_2a
    :goto_2a
    return-void
.end method

.method updateCpuStatsNow()V
    .registers 47

    .line 2149
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-boolean v0, v0, Lcom/android/server/am/ActivityManagerService;->mSystemReady:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_18

    iget-object v0, v1, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mContext:Landroid/content/Context;

    const-string/jumbo v3, "settings_enable_monitor_phantom_procs"

    invoke-static {v0, v3}, Landroid/util/FeatureFlagUtils;->isEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 v0, 0x1

    goto :goto_19

    :cond_18
    move v0, v2

    :goto_19
    move v3, v0

    .line 2151
    .local v3, "monitorPhantomProcs":Z
    iget-object v4, v1, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    monitor-enter v4

    .line 2152
    :try_start_1d
    iget-object v0, v1, Lcom/android/server/am/AppProfiler;->mProcessCpuMutexFree:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 2153
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 2154
    .local v5, "now":J
    const/4 v0, 0x0

    .line 2156
    .local v0, "haveNewCpuStats":Z
    iget-object v2, v1, Lcom/android/server/am/AppProfiler;->mLastCpuTime:Ljava/util/concurrent/atomic/AtomicLong;

    .line 2157
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v7
    :try_end_2d
    .catchall {:try_start_1d .. :try_end_2d} :catchall_306

    const-wide/16 v9, 0x1388

    sub-long v9, v5, v9

    cmp-long v2, v7, v9

    if-gez v2, :cond_aa

    .line 2158
    :try_start_35
    iget-object v2, v1, Lcom/android/server/am/AppProfiler;->mLastCpuTime:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2, v5, v6}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    .line 2159
    iget-object v2, v1, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    invoke-virtual {v2}, Lcom/android/internal/os/ProcessCpuTracker;->update()V

    .line 2160
    iget-object v2, v1, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    invoke-virtual {v2}, Lcom/android/internal/os/ProcessCpuTracker;->hasGoodLastStats()Z

    move-result v2

    if-eqz v2, :cond_aa

    .line 2161
    const/4 v0, 0x1

    .line 2167
    const-string/jumbo v2, "true"

    const-string v7, "events.cpu"

    invoke-static {v7}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_aa

    .line 2168
    iget-object v2, v1, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    invoke-virtual {v2}, Lcom/android/internal/os/ProcessCpuTracker;->getLastUserTime()I

    move-result v2

    .line 2169
    .local v2, "user":I
    iget-object v7, v1, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    invoke-virtual {v7}, Lcom/android/internal/os/ProcessCpuTracker;->getLastSystemTime()I

    move-result v7

    .line 2170
    .local v7, "system":I
    iget-object v8, v1, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    invoke-virtual {v8}, Lcom/android/internal/os/ProcessCpuTracker;->getLastIoWaitTime()I

    move-result v8

    .line 2171
    .local v8, "iowait":I
    iget-object v9, v1, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    invoke-virtual {v9}, Lcom/android/internal/os/ProcessCpuTracker;->getLastIrqTime()I

    move-result v9

    .line 2172
    .local v9, "irq":I
    iget-object v10, v1, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    invoke-virtual {v10}, Lcom/android/internal/os/ProcessCpuTracker;->getLastSoftIrqTime()I

    move-result v10

    .line 2173
    .local v10, "softIrq":I
    iget-object v11, v1, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    invoke-virtual {v11}, Lcom/android/internal/os/ProcessCpuTracker;->getLastIdleTime()I

    move-result v11

    .line 2175
    .local v11, "idle":I
    add-int v12, v2, v7

    add-int/2addr v12, v8

    add-int/2addr v12, v9

    add-int/2addr v12, v10

    add-int/2addr v12, v11

    .line 2176
    .local v12, "total":I
    if-nez v12, :cond_84

    const/4 v12, 0x1

    .line 2178
    :cond_84
    add-int v13, v2, v7

    add-int/2addr v13, v8

    add-int/2addr v13, v9

    add-int/2addr v13, v10

    mul-int/lit8 v13, v13, 0x64

    div-int v14, v13, v12

    mul-int/lit8 v13, v2, 0x64

    div-int v15, v13, v12

    mul-int/lit8 v13, v7, 0x64

    div-int v16, v13, v12

    mul-int/lit8 v13, v8, 0x64

    div-int v17, v13, v12

    mul-int/lit8 v13, v9, 0x64

    div-int v18, v13, v12

    mul-int/lit8 v13, v10, 0x64

    div-int v19, v13, v12

    invoke-static/range {v14 .. v19}, Lcom/android/server/am/EventLogTags;->writeCpu(IIIIII)V

    goto :goto_aa

    .line 2255
    .end local v0    # "haveNewCpuStats":Z
    .end local v2    # "user":I
    .end local v5    # "now":J
    .end local v7    # "system":I
    .end local v8    # "iowait":I
    .end local v9    # "irq":I
    .end local v10    # "softIrq":I
    .end local v11    # "idle":I
    .end local v12    # "total":I
    :catchall_a5
    move-exception v0

    move/from16 v25, v3

    goto/16 :goto_309

    .line 2189
    .restart local v0    # "haveNewCpuStats":Z
    .restart local v5    # "now":J
    :cond_aa
    :goto_aa
    move v2, v0

    .end local v0    # "haveNewCpuStats":Z
    .local v2, "haveNewCpuStats":Z
    if-eqz v3, :cond_b8

    if-eqz v2, :cond_b8

    .line 2190
    iget-object v0, v1, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mPhantomProcessList:Lcom/android/server/am/PhantomProcessList;

    iget-object v7, v1, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    invoke-virtual {v0, v7}, Lcom/android/server/am/PhantomProcessList;->updateProcessCpuStatesLocked(Lcom/android/internal/os/ProcessCpuTracker;)V
    :try_end_b8
    .catchall {:try_start_35 .. :try_end_b8} :catchall_a5

    .line 2193
    :cond_b8
    :try_start_b8
    iget-object v0, v1, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mBatteryStatsService:Lcom/android/server/am/BatteryStatsService;

    invoke-virtual {v0}, Lcom/android/server/am/BatteryStatsService;->getActiveStatistics()Lcom/android/server/power/stats/BatteryStatsImpl;

    move-result-object v0

    move-object/from16 v23, v0

    .line 2194
    .local v23, "bstats":Lcom/android/server/power/stats/BatteryStatsImpl;
    monitor-enter v23
    :try_end_c3
    .catchall {:try_start_b8 .. :try_end_c3} :catchall_306

    .line 2195
    if-eqz v2, :cond_2db

    .line 2196
    :try_start_c5
    invoke-virtual/range {v23 .. v23}, Lcom/android/server/power/stats/BatteryStatsImpl;->startAddingCpuStatsLocked()Z

    move-result v0

    if-eqz v0, :cond_2d1

    .line 2197
    const/4 v0, 0x0

    .line 2198
    .local v0, "totalUTime":I
    const/4 v7, 0x0

    .line 2199
    .local v7, "totalSTime":I
    iget-object v8, v1, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    invoke-virtual {v8}, Lcom/android/internal/os/ProcessCpuTracker;->countStats()I

    move-result v8

    move v15, v8

    .line 2200
    .local v15, "statsCount":I
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    .line 2201
    .local v10, "elapsedRealtime":J
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v12

    .line 2202
    .local v12, "uptime":J
    iget-object v8, v1, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v14, v8, Lcom/android/server/am/ActivityManagerService;->mPidsSelfLocked:Lcom/android/server/am/ActivityManagerService$PidMap;

    monitor-enter v14
    :try_end_e1
    .catchall {:try_start_c5 .. :try_end_e1} :catchall_2c7

    .line 2203
    const/4 v8, 0x0

    move/from16 v45, v7

    move v7, v0

    move v0, v8

    move/from16 v8, v45

    .local v0, "i":I
    .local v7, "totalUTime":I
    .local v8, "totalSTime":I
    :goto_e8
    if-ge v0, v15, :cond_285

    .line 2204
    :try_start_ea
    iget-object v9, v1, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    invoke-virtual {v9, v0}, Lcom/android/internal/os/ProcessCpuTracker;->getStats(I)Lcom/android/internal/os/ProcessCpuTracker$Stats;

    move-result-object v9
    :try_end_f0
    .catchall {:try_start_ea .. :try_end_f0} :catchall_276

    .line 2205
    .local v9, "st":Lcom/android/internal/os/ProcessCpuTracker$Stats;
    move/from16 v24, v2

    .end local v2    # "haveNewCpuStats":Z
    .local v24, "haveNewCpuStats":Z
    :try_start_f2
    iget-boolean v2, v9, Lcom/android/internal/os/ProcessCpuTracker$Stats;->working:Z

    if-nez v2, :cond_103

    .line 2206
    move/from16 v25, v3

    move-wide/from16 v27, v5

    move-wide/from16 v41, v10

    move-wide/from16 v43, v12

    move-object v9, v14

    move/from16 v29, v15

    goto/16 :goto_213

    .line 2208
    :cond_103
    iget-object v2, v1, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v2, v2, Lcom/android/server/am/ActivityManagerService;->mPidsSelfLocked:Lcom/android/server/am/ActivityManagerService$PidMap;
    :try_end_107
    .catchall {:try_start_f2 .. :try_end_107} :catchall_269

    move/from16 v25, v3

    .end local v3    # "monitorPhantomProcs":Z
    .local v25, "monitorPhantomProcs":Z
    :try_start_109
    iget v3, v9, Lcom/android/internal/os/ProcessCpuTracker$Stats;->pid:I

    invoke-virtual {v2, v3}, Lcom/android/server/am/ActivityManagerService$PidMap;->get(I)Lcom/android/server/am/ProcessRecord;

    move-result-object v2

    .line 2209
    .local v2, "pr":Lcom/android/server/am/ProcessRecord;
    iget v3, v9, Lcom/android/internal/os/ProcessCpuTracker$Stats;->rel_utime:I
    :try_end_111
    .catchall {:try_start_109 .. :try_end_111} :catchall_25d

    add-int/2addr v3, v7

    .line 2210
    .end local v7    # "totalUTime":I
    .local v3, "totalUTime":I
    :try_start_112
    iget v7, v9, Lcom/android/internal/os/ProcessCpuTracker$Stats;->rel_stime:I
    :try_end_114
    .catchall {:try_start_112 .. :try_end_114} :catchall_24d

    add-int v21, v8, v7

    .line 2211
    .end local v8    # "totalSTime":I
    .local v21, "totalSTime":I
    if-eqz v2, :cond_1b6

    .line 2212
    :try_start_118
    iget-object v7, v2, Lcom/android/server/am/ProcessRecord;->mProfile:Lcom/android/server/am/ProcessProfileRecord;

    move-object v8, v7

    .line 2213
    .local v8, "profile":Lcom/android/server/am/ProcessProfileRecord;
    invoke-virtual {v8}, Lcom/android/server/am/ProcessProfileRecord;->getCurProcBatteryStats()Lcom/android/server/power/stats/BatteryStatsImpl$Uid$Proc;

    move-result-object v7
    :try_end_11f
    .catchall {:try_start_118 .. :try_end_11f} :catchall_1a4

    move-object/from16 v16, v7

    .line 2214
    .local v16, "ps":Lcom/android/server/power/stats/BatteryStatsImpl$Uid$Proc;
    if-eqz v16, :cond_129

    :try_start_123
    invoke-virtual/range {v16 .. v16}, Lcom/android/server/power/stats/BatteryStatsImpl$Uid$Proc;->isActive()Z

    move-result v7
    :try_end_127
    .catchall {:try_start_123 .. :try_end_127} :catchall_135

    if-nez v7, :cond_12a

    :cond_129
    goto :goto_144

    :cond_12a
    move-object/from16 v26, v2

    move/from16 v22, v3

    move-wide/from16 v27, v5

    move-object v2, v8

    move-object v5, v9

    move-object/from16 v3, v16

    goto :goto_164

    .line 2236
    .end local v0    # "i":I
    .end local v2    # "pr":Lcom/android/server/am/ProcessRecord;
    .end local v8    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .end local v9    # "st":Lcom/android/internal/os/ProcessCpuTracker$Stats;
    .end local v16    # "ps":Lcom/android/server/power/stats/BatteryStatsImpl$Uid$Proc;
    :catchall_135
    move-exception v0

    move v7, v3

    move-wide/from16 v27, v5

    move-wide/from16 v41, v10

    move-wide/from16 v43, v12

    move-object v9, v14

    move/from16 v29, v15

    move/from16 v8, v21

    goto/16 :goto_2c5

    .line 2215
    .restart local v0    # "i":I
    .restart local v2    # "pr":Lcom/android/server/am/ProcessRecord;
    .restart local v8    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .restart local v9    # "st":Lcom/android/internal/os/ProcessCpuTracker$Stats;
    .restart local v16    # "ps":Lcom/android/server/power/stats/BatteryStatsImpl$Uid$Proc;
    :goto_144
    :try_start_144
    iget-object v7, v2, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget v7, v7, Landroid/content/pm/ApplicationInfo;->uid:I
    :try_end_148
    .catchall {:try_start_144 .. :try_end_148} :catchall_1a4

    move/from16 v22, v3

    .end local v3    # "totalUTime":I
    .local v22, "totalUTime":I
    :try_start_14a
    iget-object v3, v2, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;
    :try_end_14c
    .catchall {:try_start_14a .. :try_end_14c} :catchall_194

    .line 2216
    move/from16 v17, v7

    move-object/from16 v7, v23

    move-object/from16 v26, v2

    move-object v2, v8

    .end local v8    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .local v2, "profile":Lcom/android/server/am/ProcessProfileRecord;
    .local v26, "pr":Lcom/android/server/am/ProcessRecord;
    move/from16 v8, v17

    move-wide/from16 v27, v5

    move-object v5, v9

    .end local v9    # "st":Lcom/android/internal/os/ProcessCpuTracker$Stats;
    .local v5, "st":Lcom/android/internal/os/ProcessCpuTracker$Stats;
    .local v27, "now":J
    move-object v9, v3

    :try_start_159
    invoke-virtual/range {v7 .. v13}, Lcom/android/server/power/stats/BatteryStatsImpl;->getProcessStatsLocked(ILjava/lang/String;JJ)Lcom/android/server/power/stats/BatteryStatsImpl$Uid$Proc;

    move-result-object v3

    move-object/from16 v16, v3

    .line 2215
    invoke-virtual {v2, v3}, Lcom/android/server/am/ProcessProfileRecord;->setCurProcBatteryStats(Lcom/android/server/power/stats/BatteryStatsImpl$Uid$Proc;)V

    move-object/from16 v3, v16

    .line 2220
    .end local v16    # "ps":Lcom/android/server/power/stats/BatteryStatsImpl$Uid$Proc;
    .local v3, "ps":Lcom/android/server/power/stats/BatteryStatsImpl$Uid$Proc;
    :goto_164
    iget v6, v5, Lcom/android/internal/os/ProcessCpuTracker$Stats;->rel_utime:I

    iget v7, v5, Lcom/android/internal/os/ProcessCpuTracker$Stats;->rel_stime:I

    invoke-virtual {v3, v6, v7}, Lcom/android/server/power/stats/BatteryStatsImpl$Uid$Proc;->addCpuTimeLocked(II)V

    .line 2221
    iget-object v6, v2, Lcom/android/server/am/ProcessProfileRecord;->mCurCpuTime:Ljava/util/concurrent/atomic/AtomicLong;

    iget v7, v5, Lcom/android/internal/os/ProcessCpuTracker$Stats;->rel_utime:I

    iget v8, v5, Lcom/android/internal/os/ProcessCpuTracker$Stats;->rel_stime:I

    add-int/2addr v7, v8

    int-to-long v7, v7

    invoke-virtual {v6, v7, v8}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    move-result-wide v6

    .line 2223
    .local v6, "curCpuTime":J
    iget-object v8, v2, Lcom/android/server/am/ProcessProfileRecord;->mLastCpuTime:Ljava/util/concurrent/atomic/AtomicLong;

    move-object v9, v2

    move-object/from16 v16, v3

    .end local v2    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .end local v3    # "ps":Lcom/android/server/power/stats/BatteryStatsImpl$Uid$Proc;
    .local v9, "profile":Lcom/android/server/am/ProcessProfileRecord;
    .restart local v16    # "ps":Lcom/android/server/power/stats/BatteryStatsImpl$Uid$Proc;
    const-wide/16 v2, 0x0

    invoke-virtual {v8, v2, v3, v6, v7}, Ljava/util/concurrent/atomic/AtomicLong;->compareAndSet(JJ)Z
    :try_end_181
    .catchall {:try_start_159 .. :try_end_181} :catchall_186

    .line 2224
    move-object v9, v14

    move/from16 v29, v15

    .end local v6    # "curCpuTime":J
    .end local v9    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    .end local v16    # "ps":Lcom/android/server/power/stats/BatteryStatsImpl$Uid$Proc;
    goto/16 :goto_1ec

    .line 2236
    .end local v0    # "i":I
    .end local v5    # "st":Lcom/android/internal/os/ProcessCpuTracker$Stats;
    .end local v26    # "pr":Lcom/android/server/am/ProcessRecord;
    :catchall_186
    move-exception v0

    move-wide/from16 v41, v10

    move-wide/from16 v43, v12

    move-object v9, v14

    move/from16 v29, v15

    move/from16 v8, v21

    move/from16 v7, v22

    goto/16 :goto_2c5

    .end local v27    # "now":J
    .local v5, "now":J
    :catchall_194
    move-exception v0

    move-wide/from16 v27, v5

    move-wide/from16 v41, v10

    move-wide/from16 v43, v12

    move-object v9, v14

    move/from16 v29, v15

    move/from16 v8, v21

    move/from16 v7, v22

    .end local v5    # "now":J
    .restart local v27    # "now":J
    goto/16 :goto_2c5

    .end local v22    # "totalUTime":I
    .end local v27    # "now":J
    .local v3, "totalUTime":I
    .restart local v5    # "now":J
    :catchall_1a4
    move-exception v0

    move/from16 v22, v3

    move-wide/from16 v27, v5

    move-wide/from16 v41, v10

    move-wide/from16 v43, v12

    move-object v9, v14

    move/from16 v29, v15

    move/from16 v8, v21

    move/from16 v7, v22

    .end local v3    # "totalUTime":I
    .end local v5    # "now":J
    .restart local v22    # "totalUTime":I
    .restart local v27    # "now":J
    goto/16 :goto_2c5

    .line 2225
    .end local v22    # "totalUTime":I
    .end local v27    # "now":J
    .restart local v0    # "i":I
    .local v2, "pr":Lcom/android/server/am/ProcessRecord;
    .restart local v3    # "totalUTime":I
    .restart local v5    # "now":J
    .local v9, "st":Lcom/android/internal/os/ProcessCpuTracker$Stats;
    :cond_1b6
    move-object/from16 v26, v2

    move/from16 v22, v3

    move-wide/from16 v27, v5

    move-object v5, v9

    .end local v2    # "pr":Lcom/android/server/am/ProcessRecord;
    .end local v3    # "totalUTime":I
    .end local v9    # "st":Lcom/android/internal/os/ProcessCpuTracker$Stats;
    .local v5, "st":Lcom/android/internal/os/ProcessCpuTracker$Stats;
    .restart local v22    # "totalUTime":I
    .restart local v26    # "pr":Lcom/android/server/am/ProcessRecord;
    .restart local v27    # "now":J
    :try_start_1bd
    iget-object v2, v5, Lcom/android/internal/os/ProcessCpuTracker$Stats;->batteryStats:Landroid/os/BatteryStats$Uid$Proc;

    check-cast v2, Lcom/android/server/power/stats/BatteryStatsImpl$Uid$Proc;
    :try_end_1c1
    .catchall {:try_start_1bd .. :try_end_1c1} :catchall_23f

    .line 2227
    .local v2, "ps":Lcom/android/server/power/stats/BatteryStatsImpl$Uid$Proc;
    if-eqz v2, :cond_1c9

    :try_start_1c3
    invoke-virtual {v2}, Lcom/android/server/power/stats/BatteryStatsImpl$Uid$Proc;->isActive()Z

    move-result v3
    :try_end_1c7
    .catchall {:try_start_1c3 .. :try_end_1c7} :catchall_186

    if-nez v3, :cond_1ca

    :cond_1c9
    goto :goto_1ce

    :cond_1ca
    move-object v9, v14

    move/from16 v29, v15

    goto :goto_1e5

    .line 2228
    :goto_1ce
    :try_start_1ce
    iget v3, v5, Lcom/android/internal/os/ProcessCpuTracker$Stats;->uid:I

    iget-object v6, v5, Lcom/android/internal/os/ProcessCpuTracker$Stats;->name:Ljava/lang/String;
    :try_end_1d2
    .catchall {:try_start_1ce .. :try_end_1d2} :catchall_23f

    move-object v9, v14

    move-object/from16 v14, v23

    move/from16 v29, v15

    .end local v15    # "statsCount":I
    .local v29, "statsCount":I
    move v15, v3

    move-object/from16 v16, v6

    move-wide/from16 v17, v10

    move-wide/from16 v19, v12

    :try_start_1de
    invoke-virtual/range {v14 .. v20}, Lcom/android/server/power/stats/BatteryStatsImpl;->getProcessStatsLocked(ILjava/lang/String;JJ)Lcom/android/server/power/stats/BatteryStatsImpl$Uid$Proc;

    move-result-object v3

    move-object v2, v3

    iput-object v3, v5, Lcom/android/internal/os/ProcessCpuTracker$Stats;->batteryStats:Landroid/os/BatteryStats$Uid$Proc;

    .line 2231
    :goto_1e5
    iget v3, v5, Lcom/android/internal/os/ProcessCpuTracker$Stats;->rel_utime:I

    iget v6, v5, Lcom/android/internal/os/ProcessCpuTracker$Stats;->rel_stime:I

    invoke-virtual {v2, v3, v6}, Lcom/android/server/power/stats/BatteryStatsImpl$Uid$Proc;->addCpuTimeLocked(II)V

    .line 2233
    .end local v2    # "ps":Lcom/android/server/power/stats/BatteryStatsImpl$Uid$Proc;
    :goto_1ec
    iget v2, v5, Lcom/android/internal/os/ProcessCpuTracker$Stats;->pid:I

    int-to-long v2, v2

    iget v6, v5, Lcom/android/internal/os/ProcessCpuTracker$Stats;->uid:I

    int-to-long v6, v6

    iget-object v8, v5, Lcom/android/internal/os/ProcessCpuTracker$Stats;->baseName:Ljava/lang/String;

    iget-wide v14, v5, Lcom/android/internal/os/ProcessCpuTracker$Stats;->rel_uptime:J
    :try_end_1f6
    .catchall {:try_start_1de .. :try_end_1f6} :catchall_234

    move-wide/from16 v41, v10

    .end local v10    # "elapsedRealtime":J
    .local v41, "elapsedRealtime":J
    :try_start_1f8
    iget v10, v5, Lcom/android/internal/os/ProcessCpuTracker$Stats;->rel_utime:I
    :try_end_1fa
    .catchall {:try_start_1f8 .. :try_end_1fa} :catchall_22b

    int-to-long v10, v10

    move-wide/from16 v43, v12

    .end local v12    # "uptime":J
    .local v43, "uptime":J
    :try_start_1fd
    iget v12, v5, Lcom/android/internal/os/ProcessCpuTracker$Stats;->rel_stime:I

    int-to-long v12, v12

    move-wide/from16 v30, v2

    move-wide/from16 v32, v6

    move-object/from16 v34, v8

    move-wide/from16 v35, v14

    move-wide/from16 v37, v10

    move-wide/from16 v39, v12

    invoke-static/range {v30 .. v40}, Lcom/android/server/am/EventLogTags;->writeAmCpu(JJLjava/lang/String;JJJ)V
    :try_end_20f
    .catchall {:try_start_1fd .. :try_end_20f} :catchall_224

    move/from16 v8, v21

    move/from16 v7, v22

    .line 2203
    .end local v5    # "st":Lcom/android/internal/os/ProcessCpuTracker$Stats;
    .end local v21    # "totalSTime":I
    .end local v22    # "totalUTime":I
    .end local v26    # "pr":Lcom/android/server/am/ProcessRecord;
    .restart local v7    # "totalUTime":I
    .local v8, "totalSTime":I
    :goto_213
    add-int/lit8 v0, v0, 0x1

    move-object v14, v9

    move/from16 v2, v24

    move/from16 v3, v25

    move-wide/from16 v5, v27

    move/from16 v15, v29

    move-wide/from16 v10, v41

    move-wide/from16 v12, v43

    goto/16 :goto_e8

    .line 2236
    .end local v0    # "i":I
    .end local v7    # "totalUTime":I
    .end local v8    # "totalSTime":I
    .restart local v21    # "totalSTime":I
    .restart local v22    # "totalUTime":I
    :catchall_224
    move-exception v0

    move/from16 v8, v21

    move/from16 v7, v22

    goto/16 :goto_2c5

    .end local v43    # "uptime":J
    .restart local v12    # "uptime":J
    :catchall_22b
    move-exception v0

    move-wide/from16 v43, v12

    move/from16 v8, v21

    move/from16 v7, v22

    .end local v12    # "uptime":J
    .restart local v43    # "uptime":J
    goto/16 :goto_2c5

    .end local v41    # "elapsedRealtime":J
    .end local v43    # "uptime":J
    .restart local v10    # "elapsedRealtime":J
    .restart local v12    # "uptime":J
    :catchall_234
    move-exception v0

    move-wide/from16 v41, v10

    move-wide/from16 v43, v12

    move/from16 v8, v21

    move/from16 v7, v22

    .end local v10    # "elapsedRealtime":J
    .end local v12    # "uptime":J
    .restart local v41    # "elapsedRealtime":J
    .restart local v43    # "uptime":J
    goto/16 :goto_2c5

    .end local v29    # "statsCount":I
    .end local v41    # "elapsedRealtime":J
    .end local v43    # "uptime":J
    .restart local v10    # "elapsedRealtime":J
    .restart local v12    # "uptime":J
    .restart local v15    # "statsCount":I
    :catchall_23f
    move-exception v0

    move-wide/from16 v41, v10

    move-wide/from16 v43, v12

    move-object v9, v14

    move/from16 v29, v15

    move/from16 v8, v21

    move/from16 v7, v22

    .end local v10    # "elapsedRealtime":J
    .end local v12    # "uptime":J
    .end local v15    # "statsCount":I
    .restart local v29    # "statsCount":I
    .restart local v41    # "elapsedRealtime":J
    .restart local v43    # "uptime":J
    goto/16 :goto_2c5

    .end local v21    # "totalSTime":I
    .end local v22    # "totalUTime":I
    .end local v27    # "now":J
    .end local v29    # "statsCount":I
    .end local v41    # "elapsedRealtime":J
    .end local v43    # "uptime":J
    .restart local v3    # "totalUTime":I
    .local v5, "now":J
    .restart local v8    # "totalSTime":I
    .restart local v10    # "elapsedRealtime":J
    .restart local v12    # "uptime":J
    .restart local v15    # "statsCount":I
    :catchall_24d
    move-exception v0

    move/from16 v22, v3

    move-wide/from16 v27, v5

    move-wide/from16 v41, v10

    move-wide/from16 v43, v12

    move-object v9, v14

    move/from16 v29, v15

    move/from16 v7, v22

    .end local v3    # "totalUTime":I
    .end local v5    # "now":J
    .end local v10    # "elapsedRealtime":J
    .end local v12    # "uptime":J
    .end local v15    # "statsCount":I
    .restart local v22    # "totalUTime":I
    .restart local v27    # "now":J
    .restart local v29    # "statsCount":I
    .restart local v41    # "elapsedRealtime":J
    .restart local v43    # "uptime":J
    goto/16 :goto_2c5

    .end local v22    # "totalUTime":I
    .end local v27    # "now":J
    .end local v29    # "statsCount":I
    .end local v41    # "elapsedRealtime":J
    .end local v43    # "uptime":J
    .restart local v5    # "now":J
    .restart local v7    # "totalUTime":I
    .restart local v10    # "elapsedRealtime":J
    .restart local v12    # "uptime":J
    .restart local v15    # "statsCount":I
    :catchall_25d
    move-exception v0

    move-wide/from16 v27, v5

    move-wide/from16 v41, v10

    move-wide/from16 v43, v12

    move-object v9, v14

    move/from16 v29, v15

    .end local v5    # "now":J
    .end local v10    # "elapsedRealtime":J
    .end local v12    # "uptime":J
    .end local v15    # "statsCount":I
    .restart local v27    # "now":J
    .restart local v29    # "statsCount":I
    .restart local v41    # "elapsedRealtime":J
    .restart local v43    # "uptime":J
    goto/16 :goto_2c5

    .end local v25    # "monitorPhantomProcs":Z
    .end local v27    # "now":J
    .end local v29    # "statsCount":I
    .end local v41    # "elapsedRealtime":J
    .end local v43    # "uptime":J
    .local v3, "monitorPhantomProcs":Z
    .restart local v5    # "now":J
    .restart local v10    # "elapsedRealtime":J
    .restart local v12    # "uptime":J
    .restart local v15    # "statsCount":I
    :catchall_269
    move-exception v0

    move/from16 v25, v3

    move-wide/from16 v27, v5

    move-wide/from16 v41, v10

    move-wide/from16 v43, v12

    move-object v9, v14

    move/from16 v29, v15

    .end local v3    # "monitorPhantomProcs":Z
    .end local v5    # "now":J
    .end local v10    # "elapsedRealtime":J
    .end local v12    # "uptime":J
    .end local v15    # "statsCount":I
    .restart local v25    # "monitorPhantomProcs":Z
    .restart local v27    # "now":J
    .restart local v29    # "statsCount":I
    .restart local v41    # "elapsedRealtime":J
    .restart local v43    # "uptime":J
    goto :goto_2c5

    .end local v24    # "haveNewCpuStats":Z
    .end local v25    # "monitorPhantomProcs":Z
    .end local v27    # "now":J
    .end local v29    # "statsCount":I
    .end local v41    # "elapsedRealtime":J
    .end local v43    # "uptime":J
    .local v2, "haveNewCpuStats":Z
    .restart local v3    # "monitorPhantomProcs":Z
    .restart local v5    # "now":J
    .restart local v10    # "elapsedRealtime":J
    .restart local v12    # "uptime":J
    .restart local v15    # "statsCount":I
    :catchall_276
    move-exception v0

    move/from16 v24, v2

    move/from16 v25, v3

    move-wide/from16 v27, v5

    move-wide/from16 v41, v10

    move-wide/from16 v43, v12

    move-object v9, v14

    move/from16 v29, v15

    .end local v2    # "haveNewCpuStats":Z
    .end local v3    # "monitorPhantomProcs":Z
    .end local v5    # "now":J
    .end local v10    # "elapsedRealtime":J
    .end local v12    # "uptime":J
    .end local v15    # "statsCount":I
    .restart local v24    # "haveNewCpuStats":Z
    .restart local v25    # "monitorPhantomProcs":Z
    .restart local v27    # "now":J
    .restart local v29    # "statsCount":I
    .restart local v41    # "elapsedRealtime":J
    .restart local v43    # "uptime":J
    goto :goto_2c5

    .line 2203
    .end local v24    # "haveNewCpuStats":Z
    .end local v25    # "monitorPhantomProcs":Z
    .end local v27    # "now":J
    .end local v29    # "statsCount":I
    .end local v41    # "elapsedRealtime":J
    .end local v43    # "uptime":J
    .restart local v0    # "i":I
    .restart local v2    # "haveNewCpuStats":Z
    .restart local v3    # "monitorPhantomProcs":Z
    .restart local v5    # "now":J
    .restart local v10    # "elapsedRealtime":J
    .restart local v12    # "uptime":J
    .restart local v15    # "statsCount":I
    :cond_285
    move/from16 v24, v2

    move/from16 v25, v3

    move-wide/from16 v27, v5

    move-wide/from16 v41, v10

    move-wide/from16 v43, v12

    move-object v9, v14

    move/from16 v29, v15

    .line 2236
    .end local v0    # "i":I
    .end local v2    # "haveNewCpuStats":Z
    .end local v3    # "monitorPhantomProcs":Z
    .end local v5    # "now":J
    .end local v10    # "elapsedRealtime":J
    .end local v12    # "uptime":J
    .end local v15    # "statsCount":I
    .restart local v24    # "haveNewCpuStats":Z
    .restart local v25    # "monitorPhantomProcs":Z
    .restart local v27    # "now":J
    .restart local v29    # "statsCount":I
    .restart local v41    # "elapsedRealtime":J
    .restart local v43    # "uptime":J
    :try_start_292
    monitor-exit v9
    :try_end_293
    .catchall {:try_start_292 .. :try_end_293} :catchall_2c4

    .line 2238
    :try_start_293
    iget-object v0, v1, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    invoke-virtual {v0}, Lcom/android/internal/os/ProcessCpuTracker;->getLastUserTime()I

    move-result v17

    .line 2239
    .local v17, "userTime":I
    iget-object v0, v1, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    invoke-virtual {v0}, Lcom/android/internal/os/ProcessCpuTracker;->getLastSystemTime()I

    move-result v18

    .line 2240
    .local v18, "systemTime":I
    iget-object v0, v1, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    invoke-virtual {v0}, Lcom/android/internal/os/ProcessCpuTracker;->getLastIoWaitTime()I

    move-result v19

    .line 2241
    .local v19, "iowaitTime":I
    iget-object v0, v1, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    invoke-virtual {v0}, Lcom/android/internal/os/ProcessCpuTracker;->getLastIrqTime()I

    move-result v20

    .line 2242
    .local v20, "irqTime":I
    iget-object v0, v1, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    invoke-virtual {v0}, Lcom/android/internal/os/ProcessCpuTracker;->getLastSoftIrqTime()I

    move-result v21

    .line 2243
    .local v21, "softIrqTime":I
    iget-object v0, v1, Lcom/android/server/am/AppProfiler;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    invoke-virtual {v0}, Lcom/android/internal/os/ProcessCpuTracker;->getLastIdleTime()I

    move-result v22

    .line 2244
    .local v22, "idleTime":I
    move-object/from16 v14, v23

    move v15, v7

    move/from16 v16, v8

    invoke-virtual/range {v14 .. v22}, Lcom/android/server/power/stats/BatteryStatsImpl;->addCpuStatsLocked(IIIIIIII)V
    :try_end_2bf
    .catchall {:try_start_293 .. :try_end_2bf} :catchall_2c0

    goto :goto_2d7

    .line 2254
    .end local v7    # "totalUTime":I
    .end local v8    # "totalSTime":I
    .end local v17    # "userTime":I
    .end local v18    # "systemTime":I
    .end local v19    # "iowaitTime":I
    .end local v20    # "irqTime":I
    .end local v21    # "softIrqTime":I
    .end local v22    # "idleTime":I
    .end local v29    # "statsCount":I
    .end local v41    # "elapsedRealtime":J
    .end local v43    # "uptime":J
    :catchall_2c0
    move-exception v0

    move-wide/from16 v2, v27

    goto :goto_304

    .line 2236
    .restart local v7    # "totalUTime":I
    .restart local v8    # "totalSTime":I
    .restart local v29    # "statsCount":I
    .restart local v41    # "elapsedRealtime":J
    .restart local v43    # "uptime":J
    :catchall_2c4
    move-exception v0

    :goto_2c5
    :try_start_2c5
    monitor-exit v9
    :try_end_2c6
    .catchall {:try_start_2c5 .. :try_end_2c6} :catchall_2c4

    .end local v23    # "bstats":Lcom/android/server/power/stats/BatteryStatsImpl;
    .end local v24    # "haveNewCpuStats":Z
    .end local v25    # "monitorPhantomProcs":Z
    .end local v27    # "now":J
    .end local p0    # "this":Lcom/android/server/am/AppProfiler;
    :try_start_2c6
    throw v0

    .line 2254
    .end local v7    # "totalUTime":I
    .end local v8    # "totalSTime":I
    .end local v29    # "statsCount":I
    .end local v41    # "elapsedRealtime":J
    .end local v43    # "uptime":J
    .restart local v2    # "haveNewCpuStats":Z
    .restart local v3    # "monitorPhantomProcs":Z
    .restart local v5    # "now":J
    .restart local v23    # "bstats":Lcom/android/server/power/stats/BatteryStatsImpl;
    .restart local p0    # "this":Lcom/android/server/am/AppProfiler;
    :catchall_2c7
    move-exception v0

    move/from16 v24, v2

    move/from16 v25, v3

    move-wide/from16 v27, v5

    move-wide/from16 v2, v27

    .end local v2    # "haveNewCpuStats":Z
    .end local v3    # "monitorPhantomProcs":Z
    .end local v5    # "now":J
    .restart local v24    # "haveNewCpuStats":Z
    .restart local v25    # "monitorPhantomProcs":Z
    .restart local v27    # "now":J
    goto :goto_304

    .line 2196
    .end local v24    # "haveNewCpuStats":Z
    .end local v25    # "monitorPhantomProcs":Z
    .end local v27    # "now":J
    .restart local v2    # "haveNewCpuStats":Z
    .restart local v3    # "monitorPhantomProcs":Z
    .restart local v5    # "now":J
    :cond_2d1
    move/from16 v24, v2

    move/from16 v25, v3

    move-wide/from16 v27, v5

    .line 2247
    .end local v2    # "haveNewCpuStats":Z
    .end local v3    # "monitorPhantomProcs":Z
    .end local v5    # "now":J
    .restart local v24    # "haveNewCpuStats":Z
    .restart local v25    # "monitorPhantomProcs":Z
    .restart local v27    # "now":J
    :goto_2d7
    invoke-virtual/range {v23 .. v23}, Lcom/android/server/power/stats/BatteryStatsImpl;->finishAddingCpuStatsLocked()V
    :try_end_2da
    .catchall {:try_start_2c6 .. :try_end_2da} :catchall_2c0

    goto :goto_2e1

    .line 2195
    .end local v24    # "haveNewCpuStats":Z
    .end local v25    # "monitorPhantomProcs":Z
    .end local v27    # "now":J
    .restart local v2    # "haveNewCpuStats":Z
    .restart local v3    # "monitorPhantomProcs":Z
    .restart local v5    # "now":J
    :cond_2db
    move/from16 v24, v2

    move/from16 v25, v3

    move-wide/from16 v27, v5

    .line 2250
    .end local v2    # "haveNewCpuStats":Z
    .end local v3    # "monitorPhantomProcs":Z
    .end local v5    # "now":J
    .restart local v24    # "haveNewCpuStats":Z
    .restart local v25    # "monitorPhantomProcs":Z
    .restart local v27    # "now":J
    :goto_2e1
    :try_start_2e1
    iget-wide v2, v1, Lcom/android/server/am/AppProfiler;->mLastWriteTime:J
    :try_end_2e3
    .catchall {:try_start_2e1 .. :try_end_2e3} :catchall_301

    const-wide/32 v5, 0x1b7740

    sub-long v5, v27, v5

    cmp-long v0, v2, v5

    if-gez v0, :cond_2fa

    .line 2251
    move-wide/from16 v2, v27

    .end local v27    # "now":J
    .local v2, "now":J
    :try_start_2ee
    iput-wide v2, v1, Lcom/android/server/am/AppProfiler;->mLastWriteTime:J

    .line 2252
    iget-object v0, v1, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mBatteryStatsService:Lcom/android/server/am/BatteryStatsService;

    invoke-virtual {v0}, Lcom/android/server/am/BatteryStatsService;->scheduleWriteToDisk()V

    goto :goto_2fc

    .line 2254
    :catchall_2f8
    move-exception v0

    goto :goto_304

    .line 2250
    .end local v2    # "now":J
    .restart local v27    # "now":J
    :cond_2fa
    move-wide/from16 v2, v27

    .line 2254
    .end local v27    # "now":J
    .restart local v2    # "now":J
    :goto_2fc
    monitor-exit v23
    :try_end_2fd
    .catchall {:try_start_2ee .. :try_end_2fd} :catchall_2f8

    .line 2255
    .end local v2    # "now":J
    .end local v23    # "bstats":Lcom/android/server/power/stats/BatteryStatsImpl;
    .end local v24    # "haveNewCpuStats":Z
    :try_start_2fd
    monitor-exit v4
    :try_end_2fe
    .catchall {:try_start_2fd .. :try_end_2fe} :catchall_2ff

    .line 2256
    return-void

    .line 2255
    :catchall_2ff
    move-exception v0

    goto :goto_309

    .line 2254
    .restart local v23    # "bstats":Lcom/android/server/power/stats/BatteryStatsImpl;
    .restart local v24    # "haveNewCpuStats":Z
    .restart local v27    # "now":J
    :catchall_301
    move-exception v0

    move-wide/from16 v2, v27

    .end local v27    # "now":J
    .restart local v2    # "now":J
    :goto_304
    :try_start_304
    monitor-exit v23
    :try_end_305
    .catchall {:try_start_304 .. :try_end_305} :catchall_2f8

    .end local v25    # "monitorPhantomProcs":Z
    .end local p0    # "this":Lcom/android/server/am/AppProfiler;
    :try_start_305
    throw v0

    .line 2255
    .end local v2    # "now":J
    .end local v23    # "bstats":Lcom/android/server/power/stats/BatteryStatsImpl;
    .end local v24    # "haveNewCpuStats":Z
    .restart local v3    # "monitorPhantomProcs":Z
    .restart local p0    # "this":Lcom/android/server/am/AppProfiler;
    :catchall_306
    move-exception v0

    move/from16 v25, v3

    .end local v3    # "monitorPhantomProcs":Z
    .restart local v25    # "monitorPhantomProcs":Z
    :goto_309
    monitor-exit v4
    :try_end_30a
    .catchall {:try_start_305 .. :try_end_30a} :catchall_2ff

    throw v0
.end method

.method updateLowMemStateLSP(IIIJ)V
    .registers 14
    .param p1, "numCached"    # I
    .param p2, "numEmpty"    # I
    .param p3, "numTrimming"    # I
    .param p4, "now"    # J
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 1364
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mLowMemDetector:Lcom/android/server/am/LowMemDetector;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mLowMemDetector:Lcom/android/server/am/LowMemDetector;

    invoke-virtual {v0}, Lcom/android/server/am/LowMemDetector;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 1365
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mLowMemDetector:Lcom/android/server/am/LowMemDetector;

    invoke-virtual {v0}, Lcom/android/server/am/LowMemDetector;->getMemFactor()I

    move-result v0

    .local v0, "memFactor":I
    goto :goto_35

    .line 1373
    .end local v0    # "memFactor":I
    :cond_13
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget v0, v0, Lcom/android/server/am/ActivityManagerConstants;->CUR_TRIM_CACHED_PROCESSES:I

    if-gt p1, v0, :cond_34

    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget v0, v0, Lcom/android/server/am/ActivityManagerConstants;->CUR_TRIM_EMPTY_PROCESSES:I

    if-gt p2, v0, :cond_34

    .line 1375
    add-int v0, p1, p2

    .line 1376
    .local v0, "numCachedAndEmpty":I
    const/4 v1, 0x3

    if-gt v0, v1, :cond_2b

    .line 1377
    const/4 v1, 0x3

    move v0, v1

    .local v1, "memFactor":I
    goto :goto_33

    .line 1378
    .end local v1    # "memFactor":I
    :cond_2b
    const/4 v1, 0x5

    if-gt v0, v1, :cond_31

    .line 1379
    const/4 v1, 0x2

    move v0, v1

    .restart local v1    # "memFactor":I
    goto :goto_33

    .line 1381
    .end local v1    # "memFactor":I
    :cond_31
    const/4 v1, 0x1

    move v0, v1

    .line 1383
    .local v0, "memFactor":I
    :goto_33
    goto :goto_35

    .line 1384
    .end local v0    # "memFactor":I
    :cond_34
    const/4 v0, 0x0

    .line 1390
    .restart local v0    # "memFactor":I
    :goto_35
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ:Z

    if-eqz v1, :cond_88

    .line 1391
    sget-object v1, Lcom/android/server/am/AppProfiler;->TAG_OOM_ADJ:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "oom: memFactor="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " override="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/android/server/am/AppProfiler;->mMemFactorOverride:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " last="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/android/server/am/AppProfiler;->mLastMemoryLevel:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " allowLow="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/android/server/am/AppProfiler;->mAllowLowerMemLevel:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " numProcs="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, v3, Lcom/android/server/am/ActivityManagerService;->mProcessList:Lcom/android/server/am/ProcessList;

    .line 1393
    invoke-virtual {v3}, Lcom/android/server/am/ProcessList;->getLruSizeLOSP()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " last="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/android/server/am/AppProfiler;->mLastNumProcesses:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1391
    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1397
    :cond_88
    iget v1, p0, Lcom/android/server/am/AppProfiler;->mMemFactorOverride:I

    const/4 v2, -0x1

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v1, v2, :cond_91

    move v1, v4

    goto :goto_92

    :cond_91
    move v1, v3

    :goto_92
    move v2, v1

    .local v2, "override":Z
    if-eqz v1, :cond_97

    .line 1398
    iget v0, p0, Lcom/android/server/am/AppProfiler;->mMemFactorOverride:I

    .line 1400
    :cond_97
    iget v1, p0, Lcom/android/server/am/AppProfiler;->mLastMemoryLevel:I

    if-le v0, v1, :cond_bd

    .line 1401
    nop

    nop

    if-nez v2, :cond_bd

    iget-boolean v1, p0, Lcom/android/server/am/AppProfiler;->mAllowLowerMemLevel:Z

    nop

    if-eqz v1, :cond_b0

    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mProcessList:Lcom/android/server/am/ProcessList;

    .line 1402
    invoke-virtual {v1}, Lcom/android/server/am/ProcessList;->getLruSizeLOSP()I

    move-result v1

    iget v5, p0, Lcom/android/server/am/AppProfiler;->mLastNumProcesses:I

    if-lt v1, v5, :cond_bd

    .line 1403
    :cond_b0
    iget v0, p0, Lcom/android/server/am/AppProfiler;->mLastMemoryLevel:I

    .line 1404
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ:Z

    if-eqz v1, :cond_bd

    sget-object v1, Lcom/android/server/am/AppProfiler;->TAG_OOM_ADJ:Ljava/lang/String;

    const-string v5, "Keeping last mem factor!"

    invoke-static {v1, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1407
    :cond_bd
    iget v1, p0, Lcom/android/server/am/AppProfiler;->mLastMemoryLevel:I

    if-eq v0, v1, :cond_d7

    .line 1408
    iget v1, p0, Lcom/android/server/am/AppProfiler;->mLastMemoryLevel:I

    invoke-static {v0, v1}, Lcom/android/server/am/EventLogTags;->writeAmMemFactor(II)V

    .line 1409
    const/16 v1, 0xf

    invoke-static {v1, v0}, Lcom/android/internal/util/FrameworkStatsLog;->write(II)V

    .line 1410
    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mBgHandler:Landroid/os/Handler;

    const/4 v5, 0x4

    iget v6, p0, Lcom/android/server/am/AppProfiler;->mLastMemoryLevel:I

    invoke-virtual {v1, v5, v6, v0}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    .line 1411
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 1414
    :cond_d7
    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mCachedAppsWatermarkData:Lcom/android/server/am/AppProfiler$CachedAppsWatermarkData;

    add-int v5, p1, p2

    invoke-virtual {v1, v5, p4, p5}, Lcom/android/server/am/AppProfiler$CachedAppsWatermarkData;->updateCachedAppsHighWatermarkIfNecessaryLocked(IJ)V

    .line 1418
    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mProcessStats:Lcom/android/server/am/ProcessStatsService;

    iget-object v1, v1, Lcom/android/server/am/ProcessStatsService;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1419
    :try_start_e5
    iget-object v5, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v5, v5, Lcom/android/server/am/ActivityManagerService;->mProcessStats:Lcom/android/server/am/ProcessStatsService;

    iget-object v6, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v6, v6, Lcom/android/server/am/ActivityManagerService;->mAtmInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    if-eqz v6, :cond_fc

    iget-object v6, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v6, v6, Lcom/android/server/am/ActivityManagerService;->mAtmInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    .line 1420
    invoke-virtual {v6}, Lcom/android/server/wm/ActivityTaskManagerInternal;->isSleeping()Z

    move-result v6

    if-nez v6, :cond_fd

    goto :goto_fc

    .line 1423
    :catchall_fa
    move-exception v3

    goto :goto_127

    .line 1420
    :cond_fc
    :goto_fc
    move v3, v4

    .line 1421
    :cond_fd
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    .line 1419
    invoke-virtual {v5, v0, v3, v6, v7}, Lcom/android/server/am/ProcessStatsService;->setMemFactorLocked(IZJ)Z

    move-result v3

    .line 1422
    .local v3, "allChanged":Z
    iget-object v5, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v5, v5, Lcom/android/server/am/ActivityManagerService;->mProcessStats:Lcom/android/server/am/ProcessStatsService;

    invoke-virtual {v5}, Lcom/android/server/am/ProcessStatsService;->getMemFactorLocked()I

    move-result v5

    .line 1423
    .local v5, "trackerMemFactor":I
    monitor-exit v1
    :try_end_10e
    .catchall {:try_start_e5 .. :try_end_10e} :catchall_fa

    .line 1425
    iput v0, p0, Lcom/android/server/am/AppProfiler;->mLastMemoryLevel:I

    .line 1426
    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mProcessList:Lcom/android/server/am/ProcessList;

    invoke-virtual {v1}, Lcom/android/server/am/ProcessList;->getLruSizeLOSP()I

    move-result v1

    iput v1, p0, Lcom/android/server/am/AppProfiler;->mLastNumProcesses:I

    .line 1429
    iget-object v1, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mProcessList:Lcom/android/server/am/ProcessList;

    new-instance v6, Lcom/android/server/am/AppProfiler$$ExternalSyntheticLambda1;

    invoke-direct {v6}, Lcom/android/server/am/AppProfiler$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v1, v4, v6}, Lcom/android/server/am/ProcessList;->forEachLruProcessesLOSP(ZLjava/util/function/Consumer;)V

    .line 1458
    return-void

    .line 1423
    .end local v3    # "allChanged":Z
    .end local v5    # "trackerMemFactor":I
    :goto_127
    :try_start_127
    monitor-exit v1
    :try_end_128
    .catchall {:try_start_127 .. :try_end_128} :catchall_fa

    throw v3
.end method

.method updateLowRamTimestampLPr(J)V
    .registers 7
    .param p1, "now"    # J
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProcLock"
        }
    .end annotation

    .line 1345
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/android/server/am/AppProfiler;->mLowRamTimeSinceLastIdle:J

    .line 1346
    iget-wide v2, p0, Lcom/android/server/am/AppProfiler;->mLowRamStartTime:J

    cmp-long v0, v2, v0

    if-eqz v0, :cond_c

    .line 1347
    iput-wide p1, p0, Lcom/android/server/am/AppProfiler;->mLowRamStartTime:J

    .line 1349
    :cond_c
    return-void
.end method

.method updateNextPssTimeLPf(ILcom/android/server/am/ProcessProfileRecord;JZ)V
    .registers 13
    .param p1, "procState"    # I
    .param p2, "profile"    # Lcom/android/server/am/ProcessProfileRecord;
    .param p3, "now"    # J
    .param p5, "forceUpdate"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation

    .line 895
    if-nez p5, :cond_2d

    .line 896
    invoke-virtual {p2}, Lcom/android/server/am/ProcessProfileRecord;->getNextPssTime()J

    move-result-wide v0

    cmp-long v0, p3, v0

    if-gtz v0, :cond_26

    invoke-virtual {p2}, Lcom/android/server/am/ProcessProfileRecord;->getLastPssTime()J

    move-result-wide v0

    const-wide/32 v2, 0x36ee80

    add-long/2addr v0, v2

    .line 897
    invoke-virtual {p2}, Lcom/android/server/am/ProcessProfileRecord;->getLastStateTime()J

    move-result-wide v2

    iget-boolean v4, p0, Lcom/android/server/am/AppProfiler;->mTestPssOrRssMode:Z

    .line 898
    invoke-static {v4}, Lcom/android/server/am/ProcessList;->minTimeFromStateChange(Z)J

    move-result-wide v4

    add-long/2addr v2, v4

    .line 896
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    cmp-long v0, p3, v0

    if-gtz v0, :cond_26

    .line 900
    return-void

    .line 902
    :cond_26
    invoke-direct {p0, p2, p1}, Lcom/android/server/am/AppProfiler;->requestPssLPf(Lcom/android/server/am/ProcessProfileRecord;I)Z

    move-result v0

    if-nez v0, :cond_2d

    .line 903
    return-void

    .line 906
    :cond_2d
    iget-boolean v3, p0, Lcom/android/server/am/AppProfiler;->mTestPssOrRssMode:Z

    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mAtmInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    .line 907
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerInternal;->isSleeping()Z

    move-result v4

    .line 906
    move-object v1, p2

    move v2, p1

    move-wide v5, p3

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/am/ProcessProfileRecord;->computeNextPssTime(IZZJ)J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lcom/android/server/am/ProcessProfileRecord;->setNextPssTime(J)V

    .line 908
    return-void
.end method

.method writeMemWatchProcessToProtoLPf(Landroid/util/proto/ProtoOutputStream;)V
    .registers 19
    .param p1, "proto"    # Landroid/util/proto/ProtoOutputStream;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation

    .line 2604
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/android/server/am/AppProfiler;->mMemWatchProcesses:Lcom/android/internal/app/ProcessMap;

    invoke-virtual {v2}, Lcom/android/internal/app/ProcessMap;->getMap()Landroid/util/ArrayMap;

    move-result-object v2

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    if-lez v2, :cond_e1

    .line 2605
    const-wide v2, 0x10b00000020L

    invoke-virtual {v1, v2, v3}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v2

    .line 2607
    .local v2, "token":J
    iget-object v4, v0, Lcom/android/server/am/AppProfiler;->mMemWatchProcesses:Lcom/android/internal/app/ProcessMap;

    invoke-virtual {v4}, Lcom/android/internal/app/ProcessMap;->getMap()Landroid/util/ArrayMap;

    move-result-object v4

    .line 2608
    .local v4, "procs":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;>;>;"
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_20
    invoke-virtual {v4}, Landroid/util/ArrayMap;->size()I

    move-result v6

    const-wide v7, 0x10900000001L

    if-ge v5, v6, :cond_9e

    .line 2609
    invoke-virtual {v4, v5}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 2610
    .local v6, "proc":Ljava/lang/String;
    invoke-virtual {v4, v5}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/util/SparseArray;

    .line 2611
    .local v9, "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;>;"
    const-wide v10, 0x20b00000001L

    invoke-virtual {v1, v10, v11}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v10

    .line 2613
    .local v10, "ptoken":J
    invoke-virtual {v1, v7, v8, v6}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 2615
    invoke-virtual {v9}, Landroid/util/SparseArray;->size()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    .local v7, "j":I
    :goto_49
    if-ltz v7, :cond_96

    .line 2616
    const-wide v12, 0x20b00000002L

    invoke-virtual {v1, v12, v13}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v12

    .line 2618
    .local v12, "utoken":J
    invoke-virtual {v9, v7}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/util/Pair;

    .line 2619
    .local v8, "val":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;"
    nop

    .line 2620
    invoke-virtual {v9, v7}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v14

    .line 2619
    move-wide v15, v2

    .end local v2    # "token":J
    .local v15, "token":J
    const-wide v2, 0x10500000001L

    invoke-virtual {v1, v2, v3, v14}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 2621
    iget-object v2, v8, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Long;

    .line 2623
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2, v3, v14}, Landroid/util/DebugUtils;->sizeValueToString(JLjava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v2

    .line 2621
    move-object v14, v4

    .end local v4    # "procs":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;>;>;"
    .local v14, "procs":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;>;>;"
    const-wide v3, 0x10900000002L

    invoke-virtual {v1, v3, v4, v2}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 2624
    iget-object v2, v8, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    const-wide v3, 0x10900000003L

    invoke-virtual {v1, v3, v4, v2}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 2626
    invoke-virtual {v1, v12, v13}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 2615
    .end local v8    # "val":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;"
    .end local v12    # "utoken":J
    add-int/lit8 v7, v7, -0x1

    move-object v4, v14

    move-wide v2, v15

    goto :goto_49

    .end local v14    # "procs":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;>;>;"
    .end local v15    # "token":J
    .restart local v2    # "token":J
    .restart local v4    # "procs":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;>;>;"
    :cond_96
    move-wide v15, v2

    move-object v14, v4

    .line 2628
    .end local v2    # "token":J
    .end local v4    # "procs":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;>;>;"
    .end local v7    # "j":I
    .restart local v14    # "procs":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;>;>;"
    .restart local v15    # "token":J
    invoke-virtual {v1, v10, v11}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 2608
    .end local v6    # "proc":Ljava/lang/String;
    .end local v9    # "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;>;"
    .end local v10    # "ptoken":J
    add-int/lit8 v5, v5, 0x1

    goto :goto_20

    .end local v14    # "procs":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;>;>;"
    .end local v15    # "token":J
    .restart local v2    # "token":J
    .restart local v4    # "procs":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;>;>;"
    :cond_9e
    move-wide v15, v2

    move-object v14, v4

    .line 2631
    .end local v2    # "token":J
    .end local v4    # "procs":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;>;>;"
    .end local v5    # "i":I
    .restart local v14    # "procs":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;>;>;"
    .restart local v15    # "token":J
    const-wide v2, 0x10b00000002L

    invoke-virtual {v1, v2, v3}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v2

    .line 2633
    .local v2, "dtoken":J
    iget-object v4, v0, Lcom/android/server/am/AppProfiler;->mMemWatchDumpProcName:Ljava/lang/String;

    invoke-virtual {v1, v7, v8, v4}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 2635
    iget-object v4, v0, Lcom/android/server/am/AppProfiler;->mMemWatchDumpUri:Landroid/net/Uri;

    .line 2636
    invoke-virtual {v4}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2635
    const-wide v5, 0x10900000006L

    invoke-virtual {v1, v5, v6, v4}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 2637
    const-wide v4, 0x10500000003L

    iget v6, v0, Lcom/android/server/am/AppProfiler;->mMemWatchDumpPid:I

    invoke-virtual {v1, v4, v5, v6}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 2639
    const-wide v4, 0x10500000004L

    iget v6, v0, Lcom/android/server/am/AppProfiler;->mMemWatchDumpUid:I

    invoke-virtual {v1, v4, v5, v6}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 2641
    const-wide v4, 0x10800000005L

    iget-boolean v6, v0, Lcom/android/server/am/AppProfiler;->mMemWatchIsUserInitiated:Z

    invoke-virtual {v1, v4, v5, v6}, Landroid/util/proto/ProtoOutputStream;->write(JZ)V

    .line 2644
    invoke-virtual {v1, v2, v3}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 2646
    move-wide v4, v15

    .end local v15    # "token":J
    .local v4, "token":J
    invoke-virtual {v1, v4, v5}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 2648
    .end local v2    # "dtoken":J
    .end local v4    # "token":J
    .end local v14    # "procs":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/String;>;>;>;"
    :cond_e1
    return-void
.end method

.method writeMemoryLevelsToProtoLocked(Landroid/util/proto/ProtoOutputStream;)V
    .registers 5
    .param p1, "proto"    # Landroid/util/proto/ProtoOutputStream;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 2675
    const-wide v0, 0x10800000037L

    iget-boolean v2, p0, Lcom/android/server/am/AppProfiler;->mAllowLowerMemLevel:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/util/proto/ProtoOutputStream;->write(JZ)V

    .line 2677
    const-wide v0, 0x10500000038L

    iget v2, p0, Lcom/android/server/am/AppProfiler;->mLastMemoryLevel:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 2678
    const-wide v0, 0x10500000039L

    iget v2, p0, Lcom/android/server/am/AppProfiler;->mLastNumProcesses:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 2679
    return-void
.end method

.method writeProcessesToGcToProto(Landroid/util/proto/ProtoOutputStream;JLjava/lang/String;)V
    .registers 20
    .param p1, "proto"    # Landroid/util/proto/ProtoOutputStream;
    .param p2, "fieldId"    # J
    .param p4, "dumpPackage"    # Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProfilerLock"
        }
    .end annotation

    .line 2711
    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p4

    iget-object v3, v0, Lcom/android/server/am/AppProfiler;->mProcessesToGc:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lez v3, :cond_6f

    .line 2712
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 2713
    .local v3, "now":J
    const/4 v5, 0x0

    .local v5, "i":I
    iget-object v6, v0, Lcom/android/server/am/AppProfiler;->mProcessesToGc:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    .local v6, "size":I
    :goto_18
    if-ge v5, v6, :cond_6f

    .line 2714
    iget-object v7, v0, Lcom/android/server/am/AppProfiler;->mProcessesToGc:Ljava/util/ArrayList;

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/am/ProcessRecord;

    .line 2715
    .local v7, "r":Lcom/android/server/am/ProcessRecord;
    if-eqz v2, :cond_2f

    iget-object v8, v7, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget-object v8, v8, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_2f

    .line 2716
    goto :goto_6c

    .line 2718
    :cond_2f
    invoke-virtual/range {p1 .. p3}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v8

    .line 2719
    .local v8, "token":J
    iget-object v10, v7, Lcom/android/server/am/ProcessRecord;->mProfile:Lcom/android/server/am/ProcessProfileRecord;

    .line 2720
    .local v10, "profile":Lcom/android/server/am/ProcessProfileRecord;
    const-wide v11, 0x10b00000001L

    invoke-virtual {v7, v1, v11, v12}, Lcom/android/server/am/ProcessRecord;->dumpDebug(Landroid/util/proto/ProtoOutputStream;J)V

    .line 2721
    invoke-virtual {v10}, Lcom/android/server/am/ProcessProfileRecord;->getReportLowMemory()Z

    move-result v11

    const-wide v12, 0x10800000002L

    invoke-virtual {v1, v12, v13, v11}, Landroid/util/proto/ProtoOutputStream;->write(JZ)V

    .line 2722
    const-wide v11, 0x10300000003L

    invoke-virtual {v1, v11, v12, v3, v4}, Landroid/util/proto/ProtoOutputStream;->write(JJ)V

    .line 2723
    const-wide v11, 0x10300000004L

    invoke-virtual {v10}, Lcom/android/server/am/ProcessProfileRecord;->getLastRequestedGc()J

    move-result-wide v13

    invoke-virtual {v1, v11, v12, v13, v14}, Landroid/util/proto/ProtoOutputStream;->write(JJ)V

    .line 2724
    const-wide v11, 0x10300000005L

    invoke-virtual {v10}, Lcom/android/server/am/ProcessProfileRecord;->getLastLowMemory()J

    move-result-wide v13

    invoke-virtual {v1, v11, v12, v13, v14}, Landroid/util/proto/ProtoOutputStream;->write(JJ)V

    .line 2725
    invoke-virtual {v1, v8, v9}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 2713
    .end local v7    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v8    # "token":J
    .end local v10    # "profile":Lcom/android/server/am/ProcessProfileRecord;
    :goto_6c
    add-int/lit8 v5, v5, 0x1

    goto :goto_18

    .line 2728
    .end local v3    # "now":J
    .end local v5    # "i":I
    .end local v6    # "size":I
    :cond_6f
    return-void
.end method

.method writeProfileDataToProtoLocked(Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;)V
    .registers 8
    .param p1, "proto"    # Landroid/util/proto/ProtoOutputStream;
    .param p2, "dumpPackage"    # Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 2652
    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v0}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfileApp()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2e

    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v0}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfileProc()Lcom/android/server/am/ProcessRecord;

    move-result-object v0

    if-nez v0, :cond_2e

    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    .line 2653
    invoke-virtual {v0}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfilerInfo()Landroid/app/ProfilerInfo;

    move-result-object v0

    nop

    if-eqz v0, :cond_84

    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    .line 2654
    invoke-virtual {v0}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfilerInfo()Landroid/app/ProfilerInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/app/ProfilerInfo;->profileFile:Ljava/lang/String;

    nop

    if-nez v0, :cond_2e

    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    .line 2655
    invoke-virtual {v0}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfilerInfo()Landroid/app/ProfilerInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/app/ProfilerInfo;->profileFd:Landroid/os/ParcelFileDescriptor;

    if-eqz v0, :cond_84

    .line 2656
    :cond_2e
    if-eqz p2, :cond_3c

    iget-object v0, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v0}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfileApp()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_84

    .line 2657
    :cond_3c
    const-wide v0, 0x10b00000022L

    invoke-virtual {p1, v0, v1}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v0

    .line 2658
    .local v0, "token":J
    iget-object v2, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    .line 2659
    invoke-virtual {v2}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfileApp()Ljava/lang/String;

    move-result-object v2

    .line 2658
    const-wide v3, 0x10900000001L

    invoke-virtual {p1, v3, v4, v2}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 2660
    iget-object v2, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v2}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfileProc()Lcom/android/server/am/ProcessRecord;

    move-result-object v2

    const-wide v3, 0x10b00000002L

    invoke-virtual {v2, p1, v3, v4}, Lcom/android/server/am/ProcessRecord;->dumpDebug(Landroid/util/proto/ProtoOutputStream;J)V

    .line 2662
    iget-object v2, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v2}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfilerInfo()Landroid/app/ProfilerInfo;

    move-result-object v2

    if-eqz v2, :cond_81

    .line 2663
    iget-object v2, p0, Lcom/android/server/am/AppProfiler;->mProfileData:Lcom/android/server/am/AppProfiler$ProfileData;

    invoke-virtual {v2}, Lcom/android/server/am/AppProfiler$ProfileData;->getProfilerInfo()Landroid/app/ProfilerInfo;

    move-result-object v2

    const-wide v3, 0x10b00000003L

    invoke-virtual {v2, p1, v3, v4}, Landroid/app/ProfilerInfo;->dumpDebug(Landroid/util/proto/ProtoOutputStream;J)V

    .line 2665
    const-wide v2, 0x10500000004L

    iget v4, p0, Lcom/android/server/am/AppProfiler;->mProfileType:I

    invoke-virtual {p1, v2, v3, v4}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 2668
    :cond_81
    invoke-virtual {p1, v0, v1}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 2671
    .end local v0    # "token":J
    :cond_84
    return-void
.end method
