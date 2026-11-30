.class public Lcom/android/server/am/OomAdjuster;
.super Ljava/lang/Object;
.source "OomAdjuster.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/am/OomAdjuster$Injector;,
        Lcom/android/server/am/OomAdjuster$ComputeOomAdjWindowCallback;
    }
.end annotation


# static fields
.field static final CAMERA_MICROPHONE_CAPABILITY_CHANGE_ID:J = 0x81e8a55L

.field private static final NO_FOLLOW_UP_TIME:J = 0x7fffffffffffffffL

.field static final PROCESS_CAPABILITY_CHANGE_ID:J = 0x81f62a4L

.field static final TAG:Ljava/lang/String; = "OomAdjuster"

.field static final USE_SHORT_FGS_USAGE_INTERACTION_TIME:J = 0xaf7340dL

.field public static mFreezerList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field mActiveUids:Lcom/android/server/am/ActiveUids;
    .annotation build Lcom/android/internal/annotations/CompositeRWLock;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation
.end field

.field mAdjSeq:I

.field mCacheOomRanker:Lcom/android/server/am/CacheOomRanker;

.field mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;

.field mConstants:Lcom/android/server/am/ActivityManagerConstants;

.field private final mFollowUpUpdateSet:Landroid/util/ArraySet;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Lcom/android/server/am/ProcessRecord;",
            ">;"
        }
    .end annotation
.end field

.field final mInjector:Lcom/android/server/am/OomAdjuster$Injector;

.field private mLastFreeSwapPercent:D

.field protected mLastReason:I

.field private final mLogger:Lcom/android/server/am/OomAdjusterDebugLogger;

.field mNewNumAServiceProcs:I

.field mNewNumServiceProcs:I

.field private mNextFollowUpUpdateUptimeMs:J
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation
.end field

.field private mNextNoKillDebugMessageTime:J

.field mNumCachedHiddenProcs:I

.field mNumNonCachedProcs:I

.field mNumServiceProcs:I

.field private final mNumSlots:I

.field private mOomAdjUpdateOngoing:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation
.end field

.field private mPendingFullOomAdjUpdate:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation
.end field

.field protected final mPendingProcessSet:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Lcom/android/server/am/ProcessRecord;",
            ">;"
        }
    .end annotation
.end field

.field final mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

.field private final mProcessGroupHandler:Landroid/os/Handler;

.field final mProcessList:Lcom/android/server/am/ProcessList;

.field protected mProcessStateCurTop:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation
.end field

.field protected final mProcessesInCycle:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Lcom/android/server/am/ProcessRecord;",
            ">;"
        }
    .end annotation
.end field

.field protected final mProcsToOomAdj:Ljava/util/ArrayList;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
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

.field final mService:Lcom/android/server/am/ActivityManagerService;

.field protected final mTmpBecameIdle:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/server/am/UidRecord;",
            ">;"
        }
    .end annotation
.end field

.field protected final mTmpComputeOomAdjWindowCallback:Lcom/android/server/am/OomAdjuster$ComputeOomAdjWindowCallback;

.field final mTmpLong:[J

.field protected final mTmpProcessList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/server/am/ProcessRecord;",
            ">;"
        }
    .end annotation
.end field

.field protected final mTmpProcessList2:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/server/am/ProcessRecord;",
            ">;"
        }
    .end annotation
.end field

.field protected final mTmpProcessSet:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Lcom/android/server/am/ProcessRecord;",
            ">;"
        }
    .end annotation
.end field

.field protected final mTmpQueue:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lcom/android/server/am/ProcessRecord;",
            ">;"
        }
    .end annotation
.end field

.field protected final mTmpSchedGroup:[I

.field protected final mTmpUidRecords:Lcom/android/server/am/ActiveUids;

.field public mTnPerfService:Lcom/android/server/perf/ITnPerformanceService;


# direct methods
.method public static synthetic $r8$lambda$9F-hNbXzRFxc_BBmKMXasg6rCRI(Lcom/android/server/am/OomAdjuster;Lcom/android/server/am/ProcessRecord;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/am/OomAdjuster;->updateKeepWarmIfNecessaryForProcessLocked(Lcom/android/server/am/ProcessRecord;)V

    return-void
.end method

.method public static synthetic $r8$lambda$HE3RR_IDk_ZVk05ZPt838QkiYKw(Lcom/android/server/am/OomAdjuster;Lcom/android/server/am/ProcessRecord;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/am/OomAdjuster;->lambda$applyOomAdjLSP$1(Lcom/android/server/am/ProcessRecord;)V

    return-void
.end method

.method public static synthetic $r8$lambda$WdlWDnyVtMFVApq1sSUGD1QBVaM(Landroid/os/Message;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/am/OomAdjuster;->lambda$new$0(Landroid/os/Message;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 429
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/android/server/am/OomAdjuster;->mFreezerList:Ljava/util/List;

    return-void
.end method

.method constructor <init>(Lcom/android/server/am/ActivityManagerService;Lcom/android/server/am/ProcessList;Lcom/android/server/am/ActiveUids;)V
    .registers 5
    .param p1, "service"    # Lcom/android/server/am/ActivityManagerService;
    .param p2, "processList"    # Lcom/android/server/am/ProcessList;
    .param p3, "activeUids"    # Lcom/android/server/am/ActiveUids;

    .line 467
    invoke-static {}, Lcom/android/server/am/OomAdjuster;->createAdjusterThread()Lcom/android/server/ServiceThread;

    move-result-object v0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/android/server/am/OomAdjuster;-><init>(Lcom/android/server/am/ActivityManagerService;Lcom/android/server/am/ProcessList;Lcom/android/server/am/ActiveUids;Lcom/android/server/ServiceThread;)V

    .line 468
    return-void
.end method

.method constructor <init>(Lcom/android/server/am/ActivityManagerService;Lcom/android/server/am/ProcessList;Lcom/android/server/am/ActiveUids;Lcom/android/server/ServiceThread;)V
    .registers 11
    .param p1, "service"    # Lcom/android/server/am/ActivityManagerService;
    .param p2, "processList"    # Lcom/android/server/am/ProcessList;
    .param p3, "activeUids"    # Lcom/android/server/am/ActiveUids;
    .param p4, "adjusterThread"    # Lcom/android/server/ServiceThread;

    .line 481
    new-instance v5, Lcom/android/server/am/OomAdjuster$Injector;

    invoke-direct {v5}, Lcom/android/server/am/OomAdjuster$Injector;-><init>()V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/android/server/am/OomAdjuster;-><init>(Lcom/android/server/am/ActivityManagerService;Lcom/android/server/am/ProcessList;Lcom/android/server/am/ActiveUids;Lcom/android/server/ServiceThread;Lcom/android/server/am/OomAdjuster$Injector;)V

    .line 482
    return-void
.end method

.method constructor <init>(Lcom/android/server/am/ActivityManagerService;Lcom/android/server/am/ProcessList;Lcom/android/server/am/ActiveUids;Lcom/android/server/ServiceThread;Lcom/android/server/am/OomAdjuster$Injector;)V
    .registers 11
    .param p1, "service"    # Lcom/android/server/am/ActivityManagerService;
    .param p2, "processList"    # Lcom/android/server/am/ProcessList;
    .param p3, "activeUids"    # Lcom/android/server/am/ActiveUids;
    .param p4, "adjusterThread"    # Lcom/android/server/ServiceThread;
    .param p5, "injector"    # Lcom/android/server/am/OomAdjuster$Injector;

    .line 490
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 341
    const/4 v0, 0x3

    new-array v0, v0, [J

    iput-object v0, p0, Lcom/android/server/am/OomAdjuster;->mTmpLong:[J

    .line 346
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    .line 352
    iput v0, p0, Lcom/android/server/am/OomAdjuster;->mNumServiceProcs:I

    .line 353
    iput v0, p0, Lcom/android/server/am/OomAdjuster;->mNewNumAServiceProcs:I

    .line 354
    iput v0, p0, Lcom/android/server/am/OomAdjuster;->mNewNumServiceProcs:I

    .line 360
    iput v0, p0, Lcom/android/server/am/OomAdjuster;->mNumNonCachedProcs:I

    .line 366
    iput v0, p0, Lcom/android/server/am/OomAdjuster;->mNumCachedHiddenProcs:I

    .line 378
    const/4 v1, 0x1

    new-array v2, v1, [I

    iput-object v2, p0, Lcom/android/server/am/OomAdjuster;->mTmpSchedGroup:[I

    .line 388
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/android/server/am/OomAdjuster;->mTmpProcessList:Ljava/util/ArrayList;

    .line 389
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/android/server/am/OomAdjuster;->mTmpProcessList2:Ljava/util/ArrayList;

    .line 390
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/android/server/am/OomAdjuster;->mTmpBecameIdle:Ljava/util/ArrayList;

    .line 393
    new-instance v2, Landroid/util/ArraySet;

    invoke-direct {v2}, Landroid/util/ArraySet;-><init>()V

    iput-object v2, p0, Lcom/android/server/am/OomAdjuster;->mTmpProcessSet:Landroid/util/ArraySet;

    .line 394
    new-instance v2, Landroid/util/ArraySet;

    invoke-direct {v2}, Landroid/util/ArraySet;-><init>()V

    iput-object v2, p0, Lcom/android/server/am/OomAdjuster;->mPendingProcessSet:Landroid/util/ArraySet;

    .line 395
    new-instance v2, Landroid/util/ArraySet;

    invoke-direct {v2}, Landroid/util/ArraySet;-><init>()V

    iput-object v2, p0, Lcom/android/server/am/OomAdjuster;->mProcessesInCycle:Landroid/util/ArraySet;

    .line 401
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/android/server/am/OomAdjuster;->mProcsToOomAdj:Ljava/util/ArrayList;

    .line 411
    iput-boolean v0, p0, Lcom/android/server/am/OomAdjuster;->mOomAdjUpdateOngoing:Z

    .line 417
    iput-boolean v0, p0, Lcom/android/server/am/OomAdjuster;->mPendingFullOomAdjUpdate:Z

    .line 434
    const/4 v2, 0x2

    iput v2, p0, Lcom/android/server/am/OomAdjuster;->mProcessStateCurTop:I

    .line 437
    new-instance v2, Landroid/util/ArraySet;

    invoke-direct {v2}, Landroid/util/ArraySet;-><init>()V

    iput-object v2, p0, Lcom/android/server/am/OomAdjuster;->mFollowUpUpdateSet:Landroid/util/ArraySet;

    .line 441
    const-wide v2, 0x7fffffffffffffffL

    iput-wide v2, p0, Lcom/android/server/am/OomAdjuster;->mNextFollowUpUpdateUptimeMs:J

    .line 1308
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    iput-wide v2, p0, Lcom/android/server/am/OomAdjuster;->mLastFreeSwapPercent:D

    .line 1672
    new-instance v2, Lcom/android/server/am/OomAdjuster$ComputeOomAdjWindowCallback;

    invoke-direct {v2, p0}, Lcom/android/server/am/OomAdjuster$ComputeOomAdjWindowCallback;-><init>(Lcom/android/server/am/OomAdjuster;)V

    iput-object v2, p0, Lcom/android/server/am/OomAdjuster;->mTmpComputeOomAdjWindowCallback:Lcom/android/server/am/OomAdjuster$ComputeOomAdjWindowCallback;

    .line 491
    iput-object p1, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    .line 492
    iput-object p5, p0, Lcom/android/server/am/OomAdjuster;->mInjector:Lcom/android/server/am/OomAdjuster$Injector;

    .line 493
    iput-object p2, p0, Lcom/android/server/am/OomAdjuster;->mProcessList:Lcom/android/server/am/ProcessList;

    .line 494
    iget-object v2, p1, Lcom/android/server/am/ActivityManagerService;->mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

    iput-object v2, p0, Lcom/android/server/am/OomAdjuster;->mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

    .line 495
    iput-object p3, p0, Lcom/android/server/am/OomAdjuster;->mActiveUids:Lcom/android/server/am/ActiveUids;

    .line 497
    iget-object v2, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v2, v2, Lcom/android/server/am/ActivityManagerService;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iput-object v2, p0, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    .line 498
    new-instance v2, Lcom/android/server/am/CachedAppOptimizer;

    iget-object v3, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-direct {v2, v3}, Lcom/android/server/am/CachedAppOptimizer;-><init>(Lcom/android/server/am/ActivityManagerService;)V

    iput-object v2, p0, Lcom/android/server/am/OomAdjuster;->mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;

    .line 499
    new-instance v2, Lcom/android/server/am/CacheOomRanker;

    invoke-direct {v2, p1}, Lcom/android/server/am/CacheOomRanker;-><init>(Lcom/android/server/am/ActivityManagerService;)V

    iput-object v2, p0, Lcom/android/server/am/OomAdjuster;->mCacheOomRanker:Lcom/android/server/am/CacheOomRanker;

    .line 501
    new-instance v2, Lcom/android/server/am/OomAdjusterDebugLogger;

    iget-object v3, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, v3, Lcom/android/server/am/ActivityManagerService;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    invoke-direct {v2, p0, v3}, Lcom/android/server/am/OomAdjusterDebugLogger;-><init>(Lcom/android/server/am/OomAdjuster;Lcom/android/server/am/ActivityManagerConstants;)V

    iput-object v2, p0, Lcom/android/server/am/OomAdjuster;->mLogger:Lcom/android/server/am/OomAdjusterDebugLogger;

    .line 503
    new-instance v2, Landroid/os/Handler;

    invoke-virtual {p4}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v3

    new-instance v4, Lcom/android/server/am/OomAdjuster$$ExternalSyntheticLambda0;

    invoke-direct {v4}, Lcom/android/server/am/OomAdjuster$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {v2, v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v2, p0, Lcom/android/server/am/OomAdjuster;->mProcessGroupHandler:Landroid/os/Handler;

    .line 528
    new-instance v2, Lcom/android/server/am/ActiveUids;

    invoke-direct {v2, p1, v0}, Lcom/android/server/am/ActiveUids;-><init>(Lcom/android/server/am/ActivityManagerService;Z)V

    iput-object v2, p0, Lcom/android/server/am/OomAdjuster;->mTmpUidRecords:Lcom/android/server/am/ActiveUids;

    .line 529
    new-instance v0, Ljava/util/ArrayDeque;

    iget-object v2, p0, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget v2, v2, Lcom/android/server/am/ActivityManagerConstants;->CUR_MAX_CACHED_PROCESSES:I

    shl-int/lit8 v1, v2, 0x1

    invoke-direct {v0, v1}, Ljava/util/ArrayDeque;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/am/OomAdjuster;->mTmpQueue:Ljava/util/ArrayDeque;

    .line 530
    const/16 v0, 0xa

    iput v0, p0, Lcom/android/server/am/OomAdjuster;->mNumSlots:I

    .line 533
    iget-object v0, p1, Lcom/android/server/am/ActivityManagerService;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/server/TnServiceExFactory;->getTnPerformanceService(Landroid/content/Context;)Lcom/android/server/perf/ITnPerformanceService;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/am/OomAdjuster;->mTnPerfService:Lcom/android/server/perf/ITnPerformanceService;

    .line 535
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x107007e

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/android/server/am/OomAdjuster;->mFreezerList:Ljava/util/List;

    .line 536
    sget-boolean v0, Lcom/journey/system/JourneyCustomFeature;->ADJ_FREEZE_ENABLED:Z

    const-string v1, "OomAdjuster"

    if-nez v0, :cond_f4

    .line 537
    sget-object v0, Lcom/android/server/am/OomAdjuster;->mFreezerList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 538
    const-string/jumbo v0, "freeze app whitelist disabled!!!"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_fa

    .line 540
    :cond_f4
    const-string/jumbo v0, "freeze app whitelist enabled!!!"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 543
    :goto_fa
    return-void
.end method

.method constructor <init>(Lcom/android/server/am/ActivityManagerService;Lcom/android/server/am/ProcessList;Lcom/android/server/am/ActiveUids;Lcom/android/server/am/OomAdjuster$Injector;)V
    .registers 11
    .param p1, "service"    # Lcom/android/server/am/ActivityManagerService;
    .param p2, "processList"    # Lcom/android/server/am/ProcessList;
    .param p3, "activeUids"    # Lcom/android/server/am/ActiveUids;
    .param p4, "injector"    # Lcom/android/server/am/OomAdjuster$Injector;

    .line 486
    invoke-static {}, Lcom/android/server/am/OomAdjuster;->createAdjusterThread()Lcom/android/server/ServiceThread;

    move-result-object v4

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/android/server/am/OomAdjuster;-><init>(Lcom/android/server/am/ActivityManagerService;Lcom/android/server/am/ProcessList;Lcom/android/server/am/ActiveUids;Lcom/android/server/ServiceThread;Lcom/android/server/am/OomAdjuster$Injector;)V

    .line 487
    return-void
.end method

.method private checkAndEnqueueOomAdjTargetLocked(Lcom/android/server/am/ProcessRecord;)Z
    .registers 4
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 868
    iget-boolean v0, p0, Lcom/android/server/am/OomAdjuster;->mOomAdjUpdateOngoing:Z

    if-nez v0, :cond_6

    .line 869
    const/4 v0, 0x0

    return v0

    .line 871
    :cond_6
    const/4 v0, 0x1

    if-eqz p1, :cond_f

    .line 872
    iget-object v1, p0, Lcom/android/server/am/OomAdjuster;->mPendingProcessSet:Landroid/util/ArraySet;

    invoke-virtual {v1, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    goto :goto_11

    .line 874
    :cond_f
    iput-boolean v0, p0, Lcom/android/server/am/OomAdjuster;->mPendingFullOomAdjUpdate:Z

    .line 876
    :goto_11
    return v0
.end method

.method static createAdjusterThread()Lcom/android/server/ServiceThread;
    .registers 4

    .line 473
    new-instance v0, Lcom/android/server/ServiceThread;

    const/16 v1, -0xa

    const/4 v2, 0x0

    const-string v3, "OomAdjuster"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/server/ServiceThread;-><init>(Ljava/lang/String;IZ)V

    .line 475
    .local v0, "adjusterThread":Lcom/android/server/ServiceThread;
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 476
    return-object v0
.end method

.method private evaluateConnectionPrelude(Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/ProcessRecord;)Z
    .registers 5
    .param p1, "client"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "app"    # Lcom/android/server/am/ProcessRecord;

    .line 4090
    const/4 v0, 0x1

    if-eqz p1, :cond_5

    if-nez p2, :cond_6

    :cond_5
    goto :goto_1e

    .line 4093
    :cond_6
    iget-boolean v1, p2, Lcom/android/server/am/ProcessRecord;->isSdkSandbox:Z

    if-nez v1, :cond_1a

    iget-boolean v1, p2, Lcom/android/server/am/ProcessRecord;->isolated:Z

    if-nez v1, :cond_1a

    invoke-virtual {p2}, Lcom/android/server/am/ProcessRecord;->isKilledByAm()Z

    move-result v1

    if-nez v1, :cond_1a

    invoke-virtual {p2}, Lcom/android/server/am/ProcessRecord;->isKilled()Z

    move-result v1

    if-eqz v1, :cond_1b

    :cond_1a
    goto :goto_1d

    .line 4097
    :cond_1b
    const/4 v0, 0x0

    return v0

    .line 4095
    :goto_1d
    return v0

    .line 4091
    :goto_1e
    return v0
.end method

.method private static getFreeSwapPercent()D
    .registers 2

    .line 1311
    invoke-static {}, Lcom/android/server/am/CachedAppOptimizer;->getFreeSwapPercent()D

    move-result-wide v0

    return-wide v0
.end method

.method private isScreenOnOrAnimatingLocked(Lcom/android/server/am/ProcessStateRecord;)Z
    .registers 4
    .param p1, "state"    # Lcom/android/server/am/ProcessStateRecord;

    .line 1802
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mWakefulness:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_14

    .line 1803
    invoke-virtual {p1}, Lcom/android/server/am/ProcessStateRecord;->isRunningRemoteAnimation()Z

    move-result v0

    if-eqz v0, :cond_12

    goto :goto_14

    :cond_12
    const/4 v1, 0x0

    goto :goto_15

    :cond_14
    :goto_14
    nop

    .line 1802
    :goto_15
    return v1
.end method

.method private synthetic lambda$applyOomAdjLSP$1(Lcom/android/server/am/ProcessRecord;)V
    .registers 6
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;

    .line 3607
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v0

    .line 3608
    :try_start_6
    iget-object v1, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mServices:Lcom/android/server/am/ActiveServices;

    iget v2, p1, Lcom/android/server/am/ProcessRecord;->uid:I

    iget-object v3, p1, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget-object v3, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lcom/android/server/am/ActiveServices;->stopAllForegroundServicesLocked(ILjava/lang/String;)V

    .line 3610
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_6 .. :try_end_14} :catchall_18

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .line 3611
    return-void

    .line 3610
    :catchall_18
    move-exception v1

    :try_start_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_18

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v1
.end method

.method private static synthetic lambda$new$0(Landroid/os/Message;)Z
    .registers 12
    .param p0, "msg"    # Landroid/os/Message;

    .line 504
    iget v0, p0, Landroid/os/Message;->arg1:I

    .line 505
    .local v0, "pid":I
    iget v1, p0, Landroid/os/Message;->arg2:I

    .line 506
    .local v1, "group":I
    sget v2, Lcom/android/server/am/ActivityManagerService;->MY_PID:I

    const/4 v3, 0x1

    if-ne v0, v2, :cond_a

    .line 508
    return v3

    .line 510
    :cond_a
    const-wide/16 v4, 0x40

    invoke-static {v4, v5}, Landroid/os/Trace;->isTagEnabled(J)Z

    move-result v2

    .line 511
    .local v2, "traceEnabled":Z
    const-string v6, " to "

    if-eqz v2, :cond_31

    .line 512
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "setProcessGroup "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v5, v7}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 516
    :cond_31
    :try_start_31
    invoke-static {v0, v1}, Landroid/os/Process;->setProcessGroup(II)V
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_34} :catch_3c
    .catchall {:try_start_31 .. :try_end_34} :catchall_3a

    .line 522
    if-eqz v2, :cond_60

    .line 523
    :goto_36
    invoke-static {v4, v5}, Landroid/os/Trace;->traceEnd(J)V

    goto :goto_60

    .line 522
    :catchall_3a
    move-exception v3

    goto :goto_61

    .line 517
    :catch_3c
    move-exception v7

    .line 518
    .local v7, "e":Ljava/lang/Exception;
    :try_start_3d
    sget-boolean v8, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ALL:Z

    if-eqz v8, :cond_5d

    .line 519
    const-string v8, "OomAdjuster"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Failed setting process group of "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v8, v6, v7}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_5d
    .catchall {:try_start_3d .. :try_end_5d} :catchall_3a

    .line 522
    .end local v7    # "e":Ljava/lang/Exception;
    :cond_5d
    if-eqz v2, :cond_60

    .line 523
    goto :goto_36

    .line 526
    :cond_60
    :goto_60
    return v3

    .line 522
    :goto_61
    if-eqz v2, :cond_66

    .line 523
    invoke-static {v4, v5}, Landroid/os/Trace;->traceEnd(J)V

    .line 525
    :cond_66
    throw v3
.end method

.method private maybeSetProcessFollowUpUpdateLocked(Lcom/android/server/am/ProcessRecord;JJ)V
    .registers 6
    .param p1, "proc"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "updateUptimeMs"    # J
    .param p4, "now"    # J
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 4103
    invoke-static {}, Lcom/android/server/am/Flags;->followUpOomadjUpdates()Z

    .line 4104
    return-void
.end method

.method private maybeUpdateLastTopTime(Lcom/android/server/am/ProcessStateRecord;J)V
    .registers 6
    .param p1, "state"    # Lcom/android/server/am/ProcessStateRecord;
    .param p2, "nowUptime"    # J

    .line 3776
    invoke-virtual {p1}, Lcom/android/server/am/ProcessStateRecord;->getSetProcState()I

    move-result v0

    const/4 v1, 0x2

    if-gt v0, v1, :cond_10

    .line 3777
    invoke-virtual {p1}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v0

    if-le v0, v1, :cond_10

    .line 3778
    invoke-virtual {p1, p2, p3}, Lcom/android/server/am/ProcessStateRecord;->setLastTopTime(J)V

    .line 3780
    :cond_10
    return-void
.end method

.method private maybeUpdateUsageStatsLSP(Lcom/android/server/am/ProcessRecord;J)V
    .registers 21
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "nowElapsed"    # J
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 3721
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    iget-object v4, v1, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 3722
    .local v4, "state":Lcom/android/server/am/ProcessStateRecord;
    sget-boolean v5, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_USAGE_STATS:Z

    if-eqz v5, :cond_42

    .line 3723
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Checking proc ["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getPackageList()[Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "] state changes: old = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3724
    invoke-virtual {v4}, Lcom/android/server/am/ProcessStateRecord;->getSetProcState()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", new = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3725
    invoke-virtual {v4}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 3723
    const-string v6, "OomAdjuster"

    invoke-static {v6, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3727
    :cond_42
    iget-object v5, v0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v5, v5, Lcom/android/server/am/ActivityManagerService;->mUsageStatsService:Landroid/app/usage/UsageStatsManagerInternal;

    if-nez v5, :cond_49

    .line 3728
    return-void

    .line 3730
    :cond_49
    const/4 v5, 0x2

    invoke-virtual {v4, v5}, Lcom/android/server/am/ProcessStateRecord;->getCachedCompatChange(I)Z

    move-result v5

    .line 3736
    .local v5, "fgsInteractionChangeEnabled":Z
    invoke-virtual {v4}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v6

    invoke-static {v6}, Landroid/app/ActivityManager;->isProcStateConsideredInteraction(I)Z

    move-result v6

    const/4 v7, 0x6

    const-wide/16 v8, 0x0

    if-eqz v6, :cond_60

    .line 3737
    const/4 v6, 0x1

    .line 3738
    .local v6, "isInteraction":Z
    invoke-virtual {v4, v8, v9}, Lcom/android/server/am/ProcessStateRecord;->setFgInteractionTime(J)V

    goto :goto_9a

    .line 3739
    .end local v6    # "isInteraction":Z
    :cond_60
    invoke-virtual {v4}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v6

    const/4 v10, 0x4

    const/4 v11, 0x0

    const/4 v12, 0x1

    if-gt v6, v10, :cond_8e

    .line 3740
    invoke-virtual {v4}, Lcom/android/server/am/ProcessStateRecord;->getFgInteractionTime()J

    move-result-wide v13

    cmp-long v6, v13, v8

    if-nez v6, :cond_76

    .line 3741
    invoke-virtual {v4, v2, v3}, Lcom/android/server/am/ProcessStateRecord;->setFgInteractionTime(J)V

    .line 3742
    const/4 v6, 0x0

    .restart local v6    # "isInteraction":Z
    goto :goto_9a

    .line 3744
    .end local v6    # "isInteraction":Z
    :cond_76
    if-eqz v5, :cond_7d

    .line 3745
    iget-object v6, v0, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v13, v6, Lcom/android/server/am/ActivityManagerConstants;->SERVICE_USAGE_INTERACTION_TIME_POST_S:J

    goto :goto_81

    .line 3746
    :cond_7d
    iget-object v6, v0, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v13, v6, Lcom/android/server/am/ActivityManagerConstants;->SERVICE_USAGE_INTERACTION_TIME_PRE_S:J

    :goto_81
    nop

    .line 3747
    .local v13, "interactionTime":J
    invoke-virtual {v4}, Lcom/android/server/am/ProcessStateRecord;->getFgInteractionTime()J

    move-result-wide v15

    add-long/2addr v15, v13

    cmp-long v6, v2, v15

    if-lez v6, :cond_8c

    move v11, v12

    :cond_8c
    move v6, v11

    .line 3748
    .end local v13    # "interactionTime":J
    .restart local v6    # "isInteraction":Z
    goto :goto_9a

    .line 3750
    .end local v6    # "isInteraction":Z
    :cond_8e
    nop

    .line 3751
    invoke-virtual {v4}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v6

    if-gt v6, v7, :cond_96

    move v11, v12

    :cond_96
    move v6, v11

    .line 3752
    .restart local v6    # "isInteraction":Z
    invoke-virtual {v4, v8, v9}, Lcom/android/server/am/ProcessStateRecord;->setFgInteractionTime(J)V

    .line 3754
    :goto_9a
    if-eqz v5, :cond_a1

    .line 3755
    iget-object v10, v0, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v10, v10, Lcom/android/server/am/ActivityManagerConstants;->USAGE_STATS_INTERACTION_INTERVAL_POST_S:J

    goto :goto_a5

    .line 3756
    :cond_a1
    iget-object v10, v0, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v10, v10, Lcom/android/server/am/ActivityManagerConstants;->USAGE_STATS_INTERACTION_INTERVAL_PRE_S:J

    :goto_a5
    nop

    .line 3757
    .local v10, "interactionThreshold":J
    if-eqz v6, :cond_d5

    .line 3758
    invoke-virtual {v4}, Lcom/android/server/am/ProcessStateRecord;->hasReportedInteraction()Z

    move-result v12

    if-eqz v12, :cond_b8

    .line 3759
    invoke-virtual {v4}, Lcom/android/server/am/ProcessStateRecord;->getInteractionEventTime()J

    move-result-wide v12

    sub-long v12, v2, v12

    cmp-long v12, v12, v10

    if-lez v12, :cond_d5

    .line 3760
    :cond_b8
    invoke-virtual {v4, v2, v3}, Lcom/android/server/am/ProcessStateRecord;->setInteractionEventTime(J)V

    .line 3761
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getPackageList()[Ljava/lang/String;

    move-result-object v12

    .line 3762
    .local v12, "packages":[Ljava/lang/String;
    if-eqz v12, :cond_d5

    .line 3763
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_c2
    array-length v14, v12

    if-ge v13, v14, :cond_d5

    .line 3764
    iget-object v14, v0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v14, v14, Lcom/android/server/am/ActivityManagerService;->mUsageStatsService:Landroid/app/usage/UsageStatsManagerInternal;

    aget-object v15, v12, v13

    iget v8, v1, Lcom/android/server/am/ProcessRecord;->userId:I

    invoke-virtual {v14, v15, v8, v7}, Landroid/app/usage/UsageStatsManagerInternal;->reportEvent(Ljava/lang/String;II)V

    .line 3763
    add-int/lit8 v13, v13, 0x1

    const-wide/16 v8, 0x0

    goto :goto_c2

    .line 3769
    .end local v12    # "packages":[Ljava/lang/String;
    .end local v13    # "i":I
    :cond_d5
    invoke-virtual {v4, v6}, Lcom/android/server/am/ProcessStateRecord;->setReportedInteraction(Z)V

    .line 3770
    if-nez v6, :cond_df

    .line 3771
    const-wide/16 v7, 0x0

    invoke-virtual {v4, v7, v8}, Lcom/android/server/am/ProcessStateRecord;->setInteractionEventTime(J)V

    .line 3773
    :cond_df
    return-void
.end method

.method public static final oomAdjReasonToProto(I)I
    .registers 2
    .param p0, "oomReason"    # I

    .line 186
    packed-switch p0, :pswitch_data_46

    .line 236
    const/4 v0, -0x1

    return v0

    .line 234
    :pswitch_5
    const/16 v0, 0x17

    return v0

    .line 232
    :pswitch_8
    const/16 v0, 0x16

    return v0

    .line 230
    :pswitch_b
    const/16 v0, 0x15

    return v0

    .line 228
    :pswitch_e
    const/16 v0, 0x14

    return v0

    .line 226
    :pswitch_11
    const/16 v0, 0x13

    return v0

    .line 224
    :pswitch_14
    const/16 v0, 0x12

    return v0

    .line 222
    :pswitch_17
    const/16 v0, 0x11

    return v0

    .line 220
    :pswitch_1a
    const/16 v0, 0x10

    return v0

    .line 218
    :pswitch_1d
    const/16 v0, 0xf

    return v0

    .line 216
    :pswitch_20
    const/16 v0, 0xe

    return v0

    .line 214
    :pswitch_23
    const/16 v0, 0xd

    return v0

    .line 212
    :pswitch_26
    const/16 v0, 0xc

    return v0

    .line 210
    :pswitch_29
    const/16 v0, 0xb

    return v0

    .line 208
    :pswitch_2c
    const/16 v0, 0xa

    return v0

    .line 206
    :pswitch_2f
    const/16 v0, 0x9

    return v0

    .line 204
    :pswitch_32
    const/16 v0, 0x8

    return v0

    .line 202
    :pswitch_35
    const/4 v0, 0x7

    return v0

    .line 200
    :pswitch_37
    const/4 v0, 0x6

    return v0

    .line 198
    :pswitch_39
    const/4 v0, 0x5

    return v0

    .line 196
    :pswitch_3b
    const/4 v0, 0x4

    return v0

    .line 194
    :pswitch_3d
    const/4 v0, 0x3

    return v0

    .line 192
    :pswitch_3f
    const/4 v0, 0x2

    return v0

    .line 190
    :pswitch_41
    const/4 v0, 0x1

    return v0

    .line 188
    :pswitch_43
    const/4 v0, 0x0

    return v0

    nop

    :pswitch_data_46
    .packed-switch 0x0
        :pswitch_43
        :pswitch_41
        :pswitch_3f
        :pswitch_3d
        :pswitch_3b
        :pswitch_39
        :pswitch_37
        :pswitch_35
        :pswitch_32
        :pswitch_2f
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
        :pswitch_17
        :pswitch_14
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method

.method public static final oomAdjReasonToString(I)Ljava/lang/String;
    .registers 3
    .param p0, "oomReason"    # I

    .line 241
    const-string/jumbo v0, "updateOomAdj"

    .line 242
    .local v0, "OOM_ADJ_REASON_METHOD":Ljava/lang/String;
    packed-switch p0, :pswitch_data_6a

    .line 292
    const-string v1, "_unknown"

    return-object v1

    .line 290
    :pswitch_9
    const-string/jumbo v1, "updateOomAdj_followUp"

    return-object v1

    .line 288
    :pswitch_d
    const-string/jumbo v1, "updateOomAdj_componentDisabled"

    return-object v1

    .line 286
    :pswitch_11
    const-string/jumbo v1, "updateOomAdj_restrictionChange"

    return-object v1

    .line 284
    :pswitch_15
    const-string/jumbo v1, "updateOomAdj_executingService"

    return-object v1

    .line 282
    :pswitch_19
    const-string/jumbo v1, "updateOomAdj_stopService"

    return-object v1

    .line 280
    :pswitch_1d
    const-string/jumbo v1, "updateOomAdj_uidIdle"

    return-object v1

    .line 278
    :pswitch_21
    const-string/jumbo v1, "updateOomAdj_removeTask"

    return-object v1

    .line 276
    :pswitch_25
    const-string/jumbo v1, "updateOomAdj_shell"

    return-object v1

    .line 274
    :pswitch_29
    const-string/jumbo v1, "updateOomAdj_backup"

    return-object v1

    .line 272
    :pswitch_2d
    const-string/jumbo v1, "updateOomAdj_systemInit"

    return-object v1

    .line 270
    :pswitch_31
    const-string/jumbo v1, "updateOomAdj_shortFgs"

    return-object v1

    .line 268
    :pswitch_35
    const-string/jumbo v1, "updateOomAdj_processEnd"

    return-object v1

    .line 266
    :pswitch_39
    const-string/jumbo v1, "updateOomAdj_processBegin"

    return-object v1

    .line 264
    :pswitch_3d
    const-string/jumbo v1, "updateOomAdj_allowlistChange"

    return-object v1

    .line 262
    :pswitch_41
    const-string/jumbo v1, "updateOomAdj_uiVisibility"

    return-object v1

    .line 260
    :pswitch_45
    const-string/jumbo v1, "updateOomAdj_removeProvider"

    return-object v1

    .line 258
    :pswitch_49
    const-string/jumbo v1, "updateOomAdj_getProvider"

    return-object v1

    .line 256
    :pswitch_4d
    const-string/jumbo v1, "updateOomAdj_startService"

    return-object v1

    .line 254
    :pswitch_51
    const-string/jumbo v1, "updateOomAdj_unbindService"

    return-object v1

    .line 252
    :pswitch_55
    const-string/jumbo v1, "updateOomAdj_bindService"

    return-object v1

    .line 250
    :pswitch_59
    const-string/jumbo v1, "updateOomAdj_startReceiver"

    return-object v1

    .line 248
    :pswitch_5d
    const-string/jumbo v1, "updateOomAdj_finishReceiver"

    return-object v1

    .line 246
    :pswitch_61
    const-string/jumbo v1, "updateOomAdj_activityChange"

    return-object v1

    .line 244
    :pswitch_65
    const-string/jumbo v1, "updateOomAdj_meh"

    return-object v1

    nop

    :pswitch_data_6a
    .packed-switch 0x0
        :pswitch_65
        :pswitch_61
        :pswitch_5d
        :pswitch_59
        :pswitch_55
        :pswitch_51
        :pswitch_4d
        :pswitch_49
        :pswitch_45
        :pswitch_41
        :pswitch_3d
        :pswitch_39
        :pswitch_35
        :pswitch_31
        :pswitch_2d
        :pswitch_29
        :pswitch_25
        :pswitch_21
        :pswitch_1d
        :pswitch_19
        :pswitch_15
        :pswitch_11
        :pswitch_d
        :pswitch_9
    .end packed-switch
.end method

.method private resetUidRecordsLsp(Lcom/android/server/am/ActiveUids;)V
    .registers 7
    .param p1, "activeUids"    # Lcom/android/server/am/ActiveUids;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 1095
    invoke-virtual {p1}, Lcom/android/server/am/ActiveUids;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_6
    if-ltz v0, :cond_2c

    .line 1096
    invoke-virtual {p1, v0}, Lcom/android/server/am/ActiveUids;->valueAt(I)Lcom/android/server/am/UidRecord;

    move-result-object v1

    .line 1097
    .local v1, "uidRec":Lcom/android/server/am/UidRecord;
    sget-boolean v2, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_UID_OBSERVERS:Z

    if-eqz v2, :cond_26

    .line 1098
    sget-object v2, Lcom/android/server/am/ActivityManagerService;->TAG_UID_OBSERVERS:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Starting update of "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1100
    :cond_26
    invoke-virtual {v1}, Lcom/android/server/am/UidRecord;->reset()V

    .line 1095
    .end local v1    # "uidRec":Lcom/android/server/am/UidRecord;
    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    :cond_2c
    nop

    .line 1102
    .end local v0    # "i":I
    return-void
.end method

.method private scheduleFollowUpOomAdjusterUpdateLocked(JJ)V
    .registers 9
    .param p1, "updateUptimeMs"    # J
    .param p3, "now"    # J
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 4121
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v0, v0, Lcom/android/server/am/ActivityManagerConstants;->FOLLOW_UP_OOMADJ_UPDATE_WAIT_DURATION:J

    add-long/2addr v0, p1

    iget-wide v2, p0, Lcom/android/server/am/OomAdjuster;->mNextFollowUpUpdateUptimeMs:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_c

    .line 4124
    return-void

    .line 4126
    :cond_c
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v0, v0, Lcom/android/server/am/ActivityManagerConstants;->FOLLOW_UP_OOMADJ_UPDATE_WAIT_DURATION:J

    add-long/2addr v0, p3

    cmp-long v0, p1, v0

    if-gez v0, :cond_1b

    .line 4129
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v0, v0, Lcom/android/server/am/ActivityManagerConstants;->FOLLOW_UP_OOMADJ_UPDATE_WAIT_DURATION:J

    add-long p1, p3, v0

    .line 4134
    :cond_1b
    iput-wide p1, p0, Lcom/android/server/am/OomAdjuster;->mNextFollowUpUpdateUptimeMs:J

    .line 4135
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    const/16 v1, 0x56

    iget-wide v2, p0, Lcom/android/server/am/OomAdjuster;->mNextFollowUpUpdateUptimeMs:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageAtTime(IJ)Z

    .line 4137
    return-void
.end method

.method private shouldKillExcessiveProcesses(J)Z
    .registers 11
    .param p1, "nowUptime"    # J

    .line 1657
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mUserController:Lcom/android/server/am/UserController;

    invoke-virtual {v0}, Lcom/android/server/am/UserController;->getLastUserUnlockingUptime()J

    move-result-wide v0

    .line 1659
    .local v0, "lastUserUnlockingUptime":J
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    const/4 v3, 0x1

    if-nez v2, :cond_15

    .line 1661
    iget-object v2, p0, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-boolean v2, v2, Lcom/android/server/am/ActivityManagerConstants;->mNoKillCachedProcessesUntilBootCompleted:Z

    xor-int/2addr v2, v3

    return v2

    .line 1663
    :cond_15
    iget-object v2, p0, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v4, v2, Lcom/android/server/am/ActivityManagerConstants;->mNoKillCachedProcessesPostBootCompletedDurationMillis:J

    .line 1665
    .local v4, "noKillCachedProcessesPostBootCompletedDurationMillis":J
    add-long v6, v0, v4

    cmp-long v2, v6, p1

    if-lez v2, :cond_21

    .line 1667
    const/4 v2, 0x0

    return v2

    .line 1669
    :cond_21
    return v3
.end method

.method private shouldSkipDueToCycle(Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/ProcessStateRecord;IIZ)Z
    .registers 10
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "client"    # Lcom/android/server/am/ProcessStateRecord;
    .param p3, "procState"    # I
    .param p4, "adj"    # I
    .param p5, "cycleReEval"    # Z

    .line 3335
    invoke-virtual {p2}, Lcom/android/server/am/ProcessStateRecord;->containsCycle()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3b

    .line 3339
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/android/server/am/ProcessStateRecord;->setContainsCycle(Z)V

    .line 3340
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mProcessesInCycle:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 3343
    invoke-virtual {p2}, Lcom/android/server/am/ProcessStateRecord;->getCompletedAdjSeq()I

    move-result v0

    iget v3, p0, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    if-ge v0, v3, :cond_3b

    .line 3344
    if-eqz p5, :cond_3a

    .line 3347
    invoke-virtual {p2}, Lcom/android/server/am/ProcessStateRecord;->getCurRawProcState()I

    move-result v0

    if-lt v0, p3, :cond_3b

    .line 3348
    invoke-virtual {p2}, Lcom/android/server/am/ProcessStateRecord;->getCurRawAdj()I

    move-result v0

    if-lt v0, p4, :cond_3b

    .line 3349
    invoke-virtual {p2}, Lcom/android/server/am/ProcessStateRecord;->getCurCapability()I

    move-result v0

    iget-object v3, p1, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v3}, Lcom/android/server/am/ProcessStateRecord;->getCurCapability()I

    move-result v3

    and-int/2addr v0, v3

    .line 3350
    invoke-virtual {p2}, Lcom/android/server/am/ProcessStateRecord;->getCurCapability()I

    move-result v3

    if-ne v0, v3, :cond_3b

    .line 3351
    return v2

    .line 3356
    :cond_3a
    return v1

    .line 3360
    :cond_3b
    return v1
.end method

.method private updateAndTrimProcessLSP(JJJLcom/android/server/am/ActiveUids;IZ)V
    .registers 48
    .param p1, "now"    # J
    .param p3, "nowElapsed"    # J
    .param p5, "oldTime"    # J
    .param p7, "activeUids"    # Lcom/android/server/am/ActiveUids;
    .param p8, "oomAdjReason"    # I
    .param p9, "doingAll"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 1318
    move-object/from16 v9, p0

    iget-object v0, v9, Lcom/android/server/am/OomAdjuster;->mProcessList:Lcom/android/server/am/ProcessList;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessList;->getLruProcessesLOSP()Ljava/util/ArrayList;

    move-result-object v10

    .line 1319
    .local v10, "lruList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v11

    .line 1321
    .local v11, "numLru":I
    invoke-direct/range {p0 .. p2}, Lcom/android/server/am/OomAdjuster;->shouldKillExcessiveProcesses(J)Z

    move-result v12

    .line 1322
    .local v12, "doKillExcessiveProcesses":Z
    if-nez v12, :cond_25

    .line 1323
    iget-wide v0, v9, Lcom/android/server/am/OomAdjuster;->mNextNoKillDebugMessageTime:J

    cmp-long v0, v0, p1

    if-gez v0, :cond_25

    .line 1324
    const-string v0, "OomAdjuster"

    const-string v1, "Not killing cached processes"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1325
    const-wide/16 v0, 0x1388

    add-long v0, p1, v0

    iput-wide v0, v9, Lcom/android/server/am/OomAdjuster;->mNextNoKillDebugMessageTime:J

    .line 1328
    :cond_25
    const v0, 0x7fffffff

    if-eqz v12, :cond_2f

    .line 1329
    iget-object v1, v9, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget v1, v1, Lcom/android/server/am/ActivityManagerConstants;->CUR_MAX_EMPTY_PROCESSES:I

    goto :goto_30

    :cond_2f
    move v1, v0

    :goto_30
    move v13, v1

    .line 1330
    .local v13, "emptyProcessLimit":I
    if-eqz v12, :cond_39

    .line 1331
    iget-object v0, v9, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget v0, v0, Lcom/android/server/am/ActivityManagerConstants;->CUR_MAX_CACHED_PROCESSES:I

    sub-int/2addr v0, v13

    goto :goto_3a

    :cond_39
    nop

    :goto_3a
    move v14, v0

    .line 1332
    .local v14, "cachedProcessLimit":I
    const/4 v0, 0x0

    .line 1333
    .local v0, "lastCachedGroup":I
    const/4 v1, 0x0

    .line 1334
    .local v1, "lastCachedGroupUid":I
    const/4 v2, 0x0

    .line 1335
    .local v2, "numCached":I
    const/4 v3, 0x0

    .line 1336
    .local v3, "numCachedExtraGroup":I
    const/4 v4, 0x0

    .line 1337
    .local v4, "numEmpty":I
    const/4 v5, 0x0

    .line 1339
    .local v5, "numTrimming":I
    sget-boolean v15, Lcom/android/server/am/ActivityManagerConstants;->PROACTIVE_KILLS_ENABLED:Z

    .line 1340
    .local v15, "proactiveKillsEnabled":Z
    sget v6, Lcom/android/server/am/ActivityManagerConstants;->LOW_SWAP_THRESHOLD_PERCENT:F

    float-to-double v7, v6

    .line 1341
    .local v7, "lowSwapThresholdPercent":D
    if-eqz v15, :cond_4d

    invoke-static {}, Lcom/android/server/am/OomAdjuster;->getFreeSwapPercent()D

    move-result-wide v16

    goto :goto_4f

    :cond_4d
    const-wide/high16 v16, 0x3ff0000000000000L    # 1.0

    :goto_4f
    move-wide/from16 v18, v16

    .line 1342
    .local v18, "freeSwapPercent":D
    const/4 v6, 0x0

    .line 1344
    .local v6, "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    add-int/lit8 v16, v11, -0x1

    move/from16 v17, v3

    move v3, v4

    move/from16 v20, v5

    move-object v4, v6

    move v5, v0

    move v6, v1

    move/from16 v37, v16

    move/from16 v16, v2

    move/from16 v2, v37

    .end local v0    # "lastCachedGroup":I
    .end local v1    # "lastCachedGroupUid":I
    .local v2, "i":I
    .local v3, "numEmpty":I
    .local v4, "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    .local v5, "lastCachedGroup":I
    .local v6, "lastCachedGroupUid":I
    .local v16, "numCached":I
    .local v17, "numCachedExtraGroup":I
    .local v20, "numTrimming":I
    :goto_62
    if-ltz v2, :cond_225

    .line 1345
    invoke-virtual {v10, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v21

    move-wide/from16 v22, v7

    .end local v7    # "lowSwapThresholdPercent":D
    .local v22, "lowSwapThresholdPercent":D
    move-object/from16 v8, v21

    check-cast v8, Lcom/android/server/am/ProcessRecord;

    .line 1346
    .local v8, "app":Lcom/android/server/am/ProcessRecord;
    iget-object v7, v8, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 1347
    .local v7, "state":Lcom/android/server/am/ProcessStateRecord;
    invoke-virtual {v8}, Lcom/android/server/am/ProcessRecord;->isKilledByAm()Z

    move-result v21

    if-nez v21, :cond_20a

    invoke-virtual {v8}, Lcom/android/server/am/ProcessRecord;->getThread()Landroid/app/IApplicationThread;

    move-result-object v21

    if-eqz v21, :cond_20a

    .line 1349
    invoke-virtual {v7}, Lcom/android/server/am/ProcessStateRecord;->getCompletedAdjSeq()I

    move-result v0

    iget v1, v9, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    if-ne v0, v1, :cond_ab

    .line 1350
    const/16 v25, 0x1

    const/4 v1, 0x1

    move-object/from16 v0, p0

    move-object/from16 v21, v10

    move v10, v1

    .end local v10    # "lruList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .local v21, "lruList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    move-object v1, v8

    move/from16 v28, v2

    .end local v2    # "i":I
    .local v28, "i":I
    move/from16 v2, p9

    move/from16 v29, v3

    move-object/from16 v30, v4

    .end local v3    # "numEmpty":I
    .end local v4    # "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    .local v29, "numEmpty":I
    .local v30, "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    move-wide/from16 v3, p1

    move/from16 v31, v5

    move/from16 v32, v6

    .end local v5    # "lastCachedGroup":I
    .end local v6    # "lastCachedGroupUid":I
    .local v31, "lastCachedGroup":I
    .local v32, "lastCachedGroupUid":I
    move-wide/from16 v5, p3

    move-object/from16 v35, v7

    move-wide/from16 v33, v22

    .end local v7    # "state":Lcom/android/server/am/ProcessStateRecord;
    .end local v22    # "lowSwapThresholdPercent":D
    .local v33, "lowSwapThresholdPercent":D
    .local v35, "state":Lcom/android/server/am/ProcessStateRecord;
    move/from16 v7, p8

    move-object/from16 v36, v8

    .end local v8    # "app":Lcom/android/server/am/ProcessRecord;
    .local v36, "app":Lcom/android/server/am/ProcessRecord;
    move/from16 v8, v25

    invoke-virtual/range {v0 .. v8}, Lcom/android/server/am/OomAdjuster;->applyOomAdjLSP(Lcom/android/server/am/ProcessRecord;ZJJIZ)Z

    goto :goto_be

    .line 1349
    .end local v21    # "lruList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .end local v28    # "i":I
    .end local v29    # "numEmpty":I
    .end local v30    # "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    .end local v31    # "lastCachedGroup":I
    .end local v32    # "lastCachedGroupUid":I
    .end local v33    # "lowSwapThresholdPercent":D
    .end local v35    # "state":Lcom/android/server/am/ProcessStateRecord;
    .end local v36    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v2    # "i":I
    .restart local v3    # "numEmpty":I
    .restart local v4    # "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    .restart local v5    # "lastCachedGroup":I
    .restart local v6    # "lastCachedGroupUid":I
    .restart local v7    # "state":Lcom/android/server/am/ProcessStateRecord;
    .restart local v8    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v10    # "lruList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .restart local v22    # "lowSwapThresholdPercent":D
    :cond_ab
    move/from16 v28, v2

    move/from16 v29, v3

    move-object/from16 v30, v4

    move/from16 v31, v5

    move/from16 v32, v6

    move-object/from16 v35, v7

    move-object/from16 v36, v8

    move-object/from16 v21, v10

    move-wide/from16 v33, v22

    const/4 v10, 0x1

    .line 1353
    .end local v2    # "i":I
    .end local v3    # "numEmpty":I
    .end local v4    # "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    .end local v5    # "lastCachedGroup":I
    .end local v6    # "lastCachedGroupUid":I
    .end local v7    # "state":Lcom/android/server/am/ProcessStateRecord;
    .end local v8    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v10    # "lruList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .end local v22    # "lowSwapThresholdPercent":D
    .restart local v21    # "lruList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .restart local v28    # "i":I
    .restart local v29    # "numEmpty":I
    .restart local v30    # "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    .restart local v31    # "lastCachedGroup":I
    .restart local v32    # "lastCachedGroupUid":I
    .restart local v33    # "lowSwapThresholdPercent":D
    .restart local v35    # "state":Lcom/android/server/am/ProcessStateRecord;
    .restart local v36    # "app":Lcom/android/server/am/ProcessRecord;
    :goto_be
    invoke-virtual/range {v36 .. v36}, Lcom/android/server/am/ProcessRecord;->isPendingFinishAttach()Z

    move-result v0

    if-eqz v0, :cond_d1

    .line 1357
    move-object/from16 v0, v36

    .end local v36    # "app":Lcom/android/server/am/ProcessRecord;
    .local v0, "app":Lcom/android/server/am/ProcessRecord;
    invoke-direct {v9, v0}, Lcom/android/server/am/OomAdjuster;->updateAppUidRecLSP(Lcom/android/server/am/ProcessRecord;)V

    .line 1358
    move/from16 v6, v29

    move/from16 v8, v31

    move/from16 v7, v32

    goto/16 :goto_218

    .line 1361
    .end local v0    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v36    # "app":Lcom/android/server/am/ProcessRecord;
    :cond_d1
    move-object/from16 v0, v36

    .end local v36    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v0    # "app":Lcom/android/server/am/ProcessRecord;
    iget-object v1, v0, Lcom/android/server/am/ProcessRecord;->mServices:Lcom/android/server/am/ProcessServiceRecord;

    .line 1363
    .local v1, "psr":Lcom/android/server/am/ProcessServiceRecord;
    invoke-virtual/range {v35 .. v35}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v2

    packed-switch v2, :pswitch_data_27c

    .line 1416
    :pswitch_dc
    iget v2, v9, Lcom/android/server/am/OomAdjuster;->mNumNonCachedProcs:I

    add-int/2addr v2, v10

    iput v2, v9, Lcom/android/server/am/OomAdjuster;->mNumNonCachedProcs:I

    move/from16 v6, v29

    goto :goto_121

    .line 1394
    :pswitch_e4
    iget-object v2, v9, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget v2, v2, Lcom/android/server/am/ActivityManagerConstants;->CUR_TRIM_EMPTY_PROCESSES:I

    move/from16 v6, v29

    .end local v29    # "numEmpty":I
    .local v6, "numEmpty":I
    if-le v6, v2, :cond_12a

    .line 1395
    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->getLastActivityTime()J

    move-result-wide v2

    cmp-long v2, v2, p5

    if-gez v2, :cond_12a

    .line 1396
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "empty for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1397
    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->getLastActivityTime()J

    move-result-wide v3

    sub-long v3, p1, v3

    const-wide/16 v7, 0x3e8

    div-long/2addr v3, v7

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "s"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v23

    .line 1396
    const-string v24, "empty for too long"

    const/16 v25, 0xd

    const/16 v26, 0x4

    const/16 v27, 0x1

    move-object/from16 v22, v0

    invoke-virtual/range {v22 .. v27}, Lcom/android/server/am/ProcessRecord;->killLocked(Ljava/lang/String;Ljava/lang/String;IIZ)V

    .line 1422
    .end local v6    # "numEmpty":I
    .restart local v29    # "numEmpty":I
    :goto_121
    move v3, v6

    move-object/from16 v4, v30

    move/from16 v5, v31

    move/from16 v6, v32

    .end local v29    # "numEmpty":I
    .restart local v6    # "numEmpty":I
    goto/16 :goto_1c0

    .line 1403
    :cond_12a
    add-int/lit8 v3, v6, 0x1

    .line 1404
    .end local v6    # "numEmpty":I
    .restart local v3    # "numEmpty":I
    if-le v3, v13, :cond_14e

    .line 1405
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "empty #"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v23

    const/16 v26, 0x3

    const/16 v27, 0x1

    const-string/jumbo v24, "too many empty"

    const/16 v25, 0xd

    move-object/from16 v22, v0

    invoke-virtual/range {v22 .. v27}, Lcom/android/server/am/ProcessRecord;->killLocked(Ljava/lang/String;Ljava/lang/String;IIZ)V

    goto :goto_157

    .line 1410
    :cond_14e
    if-eqz v15, :cond_157

    .line 1411
    move-object v4, v0

    move/from16 v5, v31

    move/from16 v6, v32

    .end local v30    # "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    .restart local v4    # "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    goto/16 :goto_1c0

    .line 1422
    .end local v4    # "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    .restart local v30    # "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    :cond_157
    :goto_157
    move-object/from16 v4, v30

    move/from16 v5, v31

    move/from16 v6, v32

    goto/16 :goto_1c0

    .line 1366
    .end local v3    # "numEmpty":I
    .restart local v29    # "numEmpty":I
    :pswitch_15f
    move/from16 v6, v29

    .end local v29    # "numEmpty":I
    .restart local v6    # "numEmpty":I
    iget v2, v9, Lcom/android/server/am/OomAdjuster;->mNumCachedHiddenProcs:I

    add-int/2addr v2, v10

    iput v2, v9, Lcom/android/server/am/OomAdjuster;->mNumCachedHiddenProcs:I

    .line 1367
    add-int/lit8 v2, v16, 0x1

    .line 1368
    .end local v16    # "numCached":I
    .local v2, "numCached":I
    invoke-virtual {v1}, Lcom/android/server/am/ProcessServiceRecord;->getConnectionGroup()I

    move-result v3

    .line 1369
    .local v3, "connectionGroup":I
    if-eqz v3, :cond_187

    .line 1370
    iget-object v4, v0, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget v4, v4, Landroid/content/pm/ApplicationInfo;->uid:I

    move/from16 v7, v32

    .end local v32    # "lastCachedGroupUid":I
    .local v7, "lastCachedGroupUid":I
    if-ne v7, v4, :cond_17f

    move/from16 v8, v31

    .end local v31    # "lastCachedGroup":I
    .local v8, "lastCachedGroup":I
    if-ne v8, v3, :cond_181

    .line 1375
    add-int/lit8 v17, v17, 0x1

    move v4, v7

    move v5, v8

    goto :goto_18d

    .line 1370
    .end local v8    # "lastCachedGroup":I
    .restart local v31    # "lastCachedGroup":I
    :cond_17f
    move/from16 v8, v31

    .line 1377
    .end local v31    # "lastCachedGroup":I
    .restart local v8    # "lastCachedGroup":I
    :cond_181
    iget-object v4, v0, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget v4, v4, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 1378
    .end local v7    # "lastCachedGroupUid":I
    .local v4, "lastCachedGroupUid":I
    move v5, v3

    .end local v8    # "lastCachedGroup":I
    .restart local v5    # "lastCachedGroup":I
    goto :goto_18d

    .line 1381
    .end local v4    # "lastCachedGroupUid":I
    .end local v5    # "lastCachedGroup":I
    .restart local v31    # "lastCachedGroup":I
    .restart local v32    # "lastCachedGroupUid":I
    :cond_187
    move/from16 v8, v31

    move/from16 v7, v32

    .end local v31    # "lastCachedGroup":I
    .end local v32    # "lastCachedGroupUid":I
    .restart local v7    # "lastCachedGroupUid":I
    .restart local v8    # "lastCachedGroup":I
    const/4 v4, 0x0

    move v5, v4

    .line 1383
    .end local v7    # "lastCachedGroupUid":I
    .end local v8    # "lastCachedGroup":I
    .restart local v4    # "lastCachedGroupUid":I
    .restart local v5    # "lastCachedGroup":I
    :goto_18d
    sub-int v7, v2, v17

    if-le v7, v14, :cond_1b1

    .line 1384
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "cached #"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v23

    const/16 v26, 0x2

    const/16 v27, 0x1

    const-string/jumbo v24, "too many cached"

    const/16 v25, 0xd

    move-object/from16 v22, v0

    invoke-virtual/range {v22 .. v27}, Lcom/android/server/am/ProcessRecord;->killLocked(Ljava/lang/String;Ljava/lang/String;IIZ)V

    goto :goto_1ba

    .line 1389
    :cond_1b1
    if-eqz v15, :cond_1ba

    .line 1390
    move-object v7, v0

    move/from16 v16, v2

    move v3, v6

    move v6, v4

    move-object v4, v7

    .end local v30    # "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    .local v7, "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    goto :goto_1c0

    .line 1422
    .end local v3    # "connectionGroup":I
    .end local v7    # "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    .restart local v30    # "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    :cond_1ba
    :goto_1ba
    move/from16 v16, v2

    move v3, v6

    move v6, v4

    move-object/from16 v4, v30

    .end local v2    # "numCached":I
    .end local v30    # "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    .local v3, "numEmpty":I
    .local v4, "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    .local v6, "lastCachedGroupUid":I
    .restart local v16    # "numCached":I
    :goto_1c0
    iget-boolean v2, v0, Lcom/android/server/am/ProcessRecord;->isolated:Z

    if-eqz v2, :cond_1db

    invoke-virtual {v1}, Lcom/android/server/am/ProcessServiceRecord;->numberOfRunningServices()I

    move-result v2

    if-gtz v2, :cond_1db

    .line 1423
    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->getIsolatedEntryPoint()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1db

    .line 1431
    const-string/jumbo v2, "isolated not needed"

    const/16 v7, 0x11

    const/16 v8, 0xd

    invoke-virtual {v0, v2, v8, v7, v10}, Lcom/android/server/am/ProcessRecord;->killLocked(Ljava/lang/String;IIZ)V

    goto :goto_1f9

    .line 1433
    :cond_1db
    iget-boolean v2, v0, Lcom/android/server/am/ProcessRecord;->isSdkSandbox:Z

    if-eqz v2, :cond_1f6

    invoke-virtual {v1}, Lcom/android/server/am/ProcessServiceRecord;->numberOfRunningServices()I

    move-result v2

    if-gtz v2, :cond_1f6

    .line 1434
    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->getActiveInstrumentation()Lcom/android/server/am/ActiveInstrumentation;

    move-result-object v2

    if-nez v2, :cond_1f6

    .line 1438
    const-string/jumbo v2, "sandbox not needed"

    const/16 v7, 0x1c

    const/16 v8, 0xd

    invoke-virtual {v0, v2, v8, v7, v10}, Lcom/android/server/am/ProcessRecord;->killLocked(Ljava/lang/String;IIZ)V

    goto :goto_1f9

    .line 1442
    :cond_1f6
    invoke-direct {v9, v0}, Lcom/android/server/am/OomAdjuster;->updateAppUidRecLSP(Lcom/android/server/am/ProcessRecord;)V

    .line 1445
    :goto_1f9
    invoke-virtual/range {v35 .. v35}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v2

    const/16 v7, 0xe

    if-lt v2, v7, :cond_21d

    .line 1446
    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->isKilledByAm()Z

    move-result v2

    if-nez v2, :cond_21d

    .line 1447
    add-int/lit8 v20, v20, 0x1

    goto :goto_21d

    .line 1347
    .end local v0    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v1    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .end local v21    # "lruList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .end local v28    # "i":I
    .end local v33    # "lowSwapThresholdPercent":D
    .end local v35    # "state":Lcom/android/server/am/ProcessStateRecord;
    .local v2, "i":I
    .local v7, "state":Lcom/android/server/am/ProcessStateRecord;
    .local v8, "app":Lcom/android/server/am/ProcessRecord;
    .restart local v10    # "lruList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .restart local v22    # "lowSwapThresholdPercent":D
    :cond_20a
    move/from16 v28, v2

    move-object/from16 v30, v4

    move-object/from16 v35, v7

    move-object v0, v8

    move-object/from16 v21, v10

    move-wide/from16 v33, v22

    move v8, v5

    move v7, v6

    move v6, v3

    .line 1344
    .end local v2    # "i":I
    .end local v3    # "numEmpty":I
    .end local v4    # "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    .end local v5    # "lastCachedGroup":I
    .end local v6    # "lastCachedGroupUid":I
    .end local v7    # "state":Lcom/android/server/am/ProcessStateRecord;
    .end local v8    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v10    # "lruList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .end local v22    # "lowSwapThresholdPercent":D
    .restart local v21    # "lruList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .restart local v28    # "i":I
    .restart local v29    # "numEmpty":I
    .restart local v30    # "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    .restart local v31    # "lastCachedGroup":I
    .restart local v32    # "lastCachedGroupUid":I
    .restart local v33    # "lowSwapThresholdPercent":D
    :goto_218
    move v3, v6

    move v6, v7

    move v5, v8

    move-object/from16 v4, v30

    .end local v29    # "numEmpty":I
    .end local v30    # "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    .end local v31    # "lastCachedGroup":I
    .end local v32    # "lastCachedGroupUid":I
    .restart local v3    # "numEmpty":I
    .restart local v4    # "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    .restart local v5    # "lastCachedGroup":I
    .restart local v6    # "lastCachedGroupUid":I
    :cond_21d
    :goto_21d
    add-int/lit8 v2, v28, -0x1

    move-object/from16 v10, v21

    move-wide/from16 v7, v33

    .end local v28    # "i":I
    .restart local v2    # "i":I
    goto/16 :goto_62

    .end local v21    # "lruList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .end local v33    # "lowSwapThresholdPercent":D
    .local v7, "lowSwapThresholdPercent":D
    .restart local v10    # "lruList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    :cond_225
    move/from16 v28, v2

    move-object/from16 v30, v4

    move-wide/from16 v33, v7

    move-object/from16 v21, v10

    const/4 v10, 0x1

    move v8, v5

    move v7, v6

    move v6, v3

    .line 1452
    .end local v2    # "i":I
    .end local v3    # "numEmpty":I
    .end local v4    # "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    .end local v5    # "lastCachedGroup":I
    .end local v10    # "lruList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .local v6, "numEmpty":I
    .local v7, "lastCachedGroupUid":I
    .local v8, "lastCachedGroup":I
    .restart local v21    # "lruList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .restart local v30    # "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    .restart local v33    # "lowSwapThresholdPercent":D
    iget-object v0, v9, Lcom/android/server/am/OomAdjuster;->mProcsToOomAdj:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_243

    .line 1453
    iget-object v0, v9, Lcom/android/server/am/OomAdjuster;->mProcsToOomAdj:Ljava/util/ArrayList;

    invoke-static {v0}, Lcom/android/server/am/ProcessList;->batchSetOomAdj(Ljava/util/ArrayList;)V

    .line 1454
    iget-object v0, v9, Lcom/android/server/am/OomAdjuster;->mProcsToOomAdj:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 1457
    :cond_243
    if-eqz v15, :cond_264

    if-eqz v12, :cond_264

    move-wide/from16 v4, v18

    .end local v18    # "freeSwapPercent":D
    .local v4, "freeSwapPercent":D
    cmpg-double v0, v4, v33

    if-gez v0, :cond_261

    move-object/from16 v3, v30

    .end local v30    # "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    .local v3, "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    if-eqz v3, :cond_268

    iget-wide v0, v9, Lcom/android/server/am/OomAdjuster;->mLastFreeSwapPercent:D

    cmpg-double v0, v4, v0

    if-gez v0, :cond_268

    .line 1463
    const-string/jumbo v0, "swap low and too many cached"

    const/4 v1, 0x2

    const/16 v2, 0xd

    invoke-virtual {v3, v0, v2, v1, v10}, Lcom/android/server/am/ProcessRecord;->killLocked(Ljava/lang/String;IIZ)V

    goto :goto_268

    .line 1457
    .end local v3    # "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    .restart local v30    # "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    :cond_261
    move-object/from16 v3, v30

    .end local v30    # "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    .restart local v3    # "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    goto :goto_268

    .end local v3    # "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    .end local v4    # "freeSwapPercent":D
    .restart local v18    # "freeSwapPercent":D
    .restart local v30    # "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    :cond_264
    move-wide/from16 v4, v18

    move-object/from16 v3, v30

    .line 1469
    .end local v18    # "freeSwapPercent":D
    .end local v30    # "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    .restart local v3    # "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    .restart local v4    # "freeSwapPercent":D
    :cond_268
    :goto_268
    iput-wide v4, v9, Lcom/android/server/am/OomAdjuster;->mLastFreeSwapPercent:D

    .line 1471
    iget-object v0, v9, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mAppProfiler:Lcom/android/server/am/AppProfiler;

    move/from16 v1, v16

    move v2, v6

    move-object v10, v3

    .end local v3    # "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    .local v10, "lruCachedApp":Lcom/android/server/am/ProcessRecord;
    move/from16 v3, v20

    move-wide/from16 v18, v4

    .end local v4    # "freeSwapPercent":D
    .restart local v18    # "freeSwapPercent":D
    move-wide/from16 v4, p1

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/am/AppProfiler;->updateLowMemStateLSP(IIIJ)V

    .line 1472
    return-void

    :pswitch_data_27c
    .packed-switch 0x10
        :pswitch_15f
        :pswitch_15f
        :pswitch_dc
        :pswitch_e4
    .end packed-switch
.end method

.method private updateAppUidRecLSP(Lcom/android/server/am/ProcessRecord;)V
    .registers 6
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 1489
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getUidRecord()Lcom/android/server/am/UidRecord;

    move-result-object v0

    .line 1490
    .local v0, "uidRec":Lcom/android/server/am/UidRecord;
    if-eqz v0, :cond_3a

    .line 1491
    iget-object v1, p1, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 1492
    .local v1, "state":Lcom/android/server/am/ProcessStateRecord;
    iget-object v2, p1, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v2}, Landroid/content/pm/ApplicationInfo;->isInstantApp()Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/server/am/UidRecord;->setEphemeral(Z)V

    .line 1493
    invoke-virtual {v0}, Lcom/android/server/am/UidRecord;->getCurProcState()I

    move-result v2

    invoke-virtual {v1}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v3

    if-le v2, v3, :cond_22

    .line 1494
    invoke-virtual {v1}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/server/am/UidRecord;->setCurProcState(I)V

    .line 1496
    :cond_22
    iget-object v2, p1, Lcom/android/server/am/ProcessRecord;->mServices:Lcom/android/server/am/ProcessServiceRecord;

    invoke-virtual {v2}, Lcom/android/server/am/ProcessServiceRecord;->hasForegroundServices()Z

    move-result v2

    if-eqz v2, :cond_2e

    .line 1497
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/android/server/am/UidRecord;->setForegroundServices(Z)V

    .line 1499
    :cond_2e
    invoke-virtual {v0}, Lcom/android/server/am/UidRecord;->getCurCapability()I

    move-result v2

    invoke-virtual {v1}, Lcom/android/server/am/ProcessStateRecord;->getCurCapability()I

    move-result v3

    or-int/2addr v2, v3

    invoke-virtual {v0, v2}, Lcom/android/server/am/UidRecord;->setCurCapability(I)V

    .line 1501
    .end local v1    # "state":Lcom/android/server/am/ProcessStateRecord;
    :cond_3a
    return-void
.end method

.method private updateKeepWarmIfNecessaryForProcessLocked(Lcom/android/server/am/ProcessRecord;)V
    .registers 8
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 573
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerConstants;->KEEP_WARMING_SERVICES:Landroid/util/ArraySet;

    .line 574
    .local v0, "warmServices":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Landroid/content/ComponentName;>;"
    const/4 v1, 0x0

    .line 575
    .local v1, "includeWarmPkg":Z
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getPkgList()Lcom/android/server/am/PackageList;

    move-result-object v2

    .line 576
    .local v2, "pkgList":Lcom/android/server/am/PackageList;
    invoke-virtual {v0}, Landroid/util/ArraySet;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    .local v3, "j":I
    :goto_11
    if-ltz v3, :cond_28

    .line 577
    invoke-virtual {v0, v3}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/ComponentName;

    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/android/server/am/PackageList;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_25

    .line 578
    const/4 v1, 0x1

    .line 579
    goto :goto_28

    .line 576
    :cond_25
    add-int/lit8 v3, v3, -0x1

    goto :goto_11

    .line 582
    .end local v3    # "j":I
    :cond_28
    :goto_28
    if-nez v1, :cond_2b

    .line 583
    return-void

    .line 585
    :cond_2b
    iget-object v3, p1, Lcom/android/server/am/ProcessRecord;->mServices:Lcom/android/server/am/ProcessServiceRecord;

    .line 586
    .local v3, "psr":Lcom/android/server/am/ProcessServiceRecord;
    invoke-virtual {v3}, Lcom/android/server/am/ProcessServiceRecord;->numberOfRunningServices()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    .local v4, "j":I
    :goto_33
    if-ltz v4, :cond_3f

    .line 587
    invoke-virtual {v3, v4}, Lcom/android/server/am/ProcessServiceRecord;->getRunningServiceAt(I)Lcom/android/server/am/ServiceRecord;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/server/am/ServiceRecord;->updateKeepWarmLocked()V

    .line 586
    add-int/lit8 v4, v4, -0x1

    goto :goto_33

    :cond_3f
    nop

    .line 589
    .end local v4    # "j":I
    return-void
.end method

.method private updateOomAdjInnerLSP(ILcom/android/server/am/ProcessRecord;Ljava/util/ArrayList;Lcom/android/server/am/ActiveUids;ZZ)V
    .registers 39
    .param p1, "oomAdjReason"    # I
    .param p2, "topApp"    # Lcom/android/server/am/ProcessRecord;
    .param p4, "uids"    # Lcom/android/server/am/ActiveUids;
    .param p5, "potentialCycles"    # Z
    .param p6, "startProfiling"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/android/server/am/ProcessRecord;",
            "Ljava/util/ArrayList<",
            "Lcom/android/server/am/ProcessRecord;",
            ">;",
            "Lcom/android/server/am/ActiveUids;",
            "ZZ)V"
        }
    .end annotation

    .line 978
    .local p3, "processes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    move-object/from16 v11, p0

    move/from16 v12, p1

    const/4 v13, 0x0

    const/4 v0, 0x1

    if-nez p3, :cond_a

    move v1, v0

    goto :goto_b

    :cond_a
    move v1, v13

    :goto_b
    move v14, v1

    .line 979
    .local v14, "fullUpdate":Z
    if-eqz v14, :cond_15

    .line 980
    iget-object v1, v11, Lcom/android/server/am/OomAdjuster;->mProcessList:Lcom/android/server/am/ProcessList;

    invoke-virtual {v1}, Lcom/android/server/am/ProcessList;->getLruProcessesLOSP()Ljava/util/ArrayList;

    move-result-object v1

    goto :goto_17

    :cond_15
    move-object/from16 v1, p3

    :goto_17
    move-object v15, v1

    .line 981
    .local v15, "activeProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    move-object/from16 v1, p4

    .line 982
    .local v1, "activeUids":Lcom/android/server/am/ActiveUids;
    if-nez v1, :cond_3c

    .line 983
    iget-object v2, v11, Lcom/android/server/am/OomAdjuster;->mActiveUids:Lcom/android/server/am/ActiveUids;

    invoke-virtual {v2}, Lcom/android/server/am/ActiveUids;->size()I

    move-result v2

    .line 984
    .local v2, "numUids":I
    iget-object v1, v11, Lcom/android/server/am/OomAdjuster;->mTmpUidRecords:Lcom/android/server/am/ActiveUids;

    .line 985
    invoke-virtual {v1}, Lcom/android/server/am/ActiveUids;->clear()V

    .line 986
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_28
    if-ge v3, v2, :cond_3a

    .line 987
    iget-object v4, v11, Lcom/android/server/am/OomAdjuster;->mActiveUids:Lcom/android/server/am/ActiveUids;

    invoke-virtual {v4, v3}, Lcom/android/server/am/ActiveUids;->valueAt(I)Lcom/android/server/am/UidRecord;

    move-result-object v4

    .line 988
    .local v4, "uidRec":Lcom/android/server/am/UidRecord;
    invoke-virtual {v4}, Lcom/android/server/am/UidRecord;->getUid()I

    move-result v5

    invoke-virtual {v1, v5, v4}, Lcom/android/server/am/ActiveUids;->put(ILcom/android/server/am/UidRecord;)V

    .line 986
    .end local v4    # "uidRec":Lcom/android/server/am/UidRecord;
    add-int/lit8 v3, v3, 0x1

    goto :goto_28

    :cond_3a
    move-object v10, v1

    goto :goto_3d

    .line 982
    .end local v2    # "numUids":I
    .end local v3    # "i":I
    :cond_3c
    move-object v10, v1

    .line 992
    .end local v1    # "activeUids":Lcom/android/server/am/ActiveUids;
    .local v10, "activeUids":Lcom/android/server/am/ActiveUids;
    :goto_3d
    iput v12, v11, Lcom/android/server/am/OomAdjuster;->mLastReason:I

    .line 993
    const-wide/16 v8, 0x40

    if-eqz p6, :cond_4a

    .line 994
    invoke-static/range {p1 .. p1}, Lcom/android/server/am/OomAdjuster;->oomAdjReasonToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v8, v9, v1}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 996
    :cond_4a
    iget-object v1, v11, Lcom/android/server/am/OomAdjuster;->mInjector:Lcom/android/server/am/OomAdjuster$Injector;

    invoke-virtual {v1}, Lcom/android/server/am/OomAdjuster$Injector;->getUptimeMillis()J

    move-result-wide v16

    .line 997
    .local v16, "now":J
    iget-object v1, v11, Lcom/android/server/am/OomAdjuster;->mInjector:Lcom/android/server/am/OomAdjuster$Injector;

    invoke-virtual {v1}, Lcom/android/server/am/OomAdjuster$Injector;->getElapsedRealtimeMillis()J

    move-result-wide v18

    .line 998
    .local v18, "nowElapsed":J
    iget-object v1, v11, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v1, v1, Lcom/android/server/am/ActivityManagerConstants;->mMaxEmptyTimeMillis:J

    sub-long v20, v16, v1

    .line 999
    .local v20, "oldTime":J
    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v7

    .line 1001
    .local v7, "numProc":I
    iget v1, v11, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    add-int/2addr v1, v0

    iput v1, v11, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    .line 1002
    if-eqz v14, :cond_6b

    .line 1003
    iput v13, v11, Lcom/android/server/am/OomAdjuster;->mNewNumServiceProcs:I

    .line 1004
    iput v13, v11, Lcom/android/server/am/OomAdjuster;->mNewNumAServiceProcs:I

    .line 1008
    :cond_6b
    invoke-direct {v11, v10}, Lcom/android/server/am/OomAdjuster;->resetUidRecordsLsp(Lcom/android/server/am/ActiveUids;)V

    .line 1010
    const/4 v1, 0x0

    .line 1011
    .local v1, "retryCycles":Z
    if-nez v14, :cond_73

    if-eqz p5, :cond_74

    :cond_73
    goto :goto_75

    :cond_74
    move v0, v13

    :goto_75
    move/from16 v22, v0

    .line 1014
    .local v22, "computeClients":Z
    add-int/lit8 v0, v7, -0x1

    .local v0, "i":I
    :goto_79
    if-ltz v0, :cond_a7

    .line 1015
    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/am/ProcessRecord;

    .line 1016
    .local v2, "app":Lcom/android/server/am/ProcessRecord;
    iget-object v3, v2, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 1017
    .local v3, "state":Lcom/android/server/am/ProcessStateRecord;
    invoke-virtual {v3, v13}, Lcom/android/server/am/ProcessStateRecord;->setReachable(Z)V

    .line 1019
    invoke-virtual {v3}, Lcom/android/server/am/ProcessStateRecord;->getAdjSeq()I

    move-result v4

    iget v5, v11, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    if-eq v4, v5, :cond_a4

    .line 1020
    invoke-virtual {v3, v13}, Lcom/android/server/am/ProcessStateRecord;->setContainsCycle(Z)V

    .line 1021
    const/16 v4, 0x13

    invoke-virtual {v3, v4}, Lcom/android/server/am/ProcessStateRecord;->setCurRawProcState(I)V

    .line 1022
    const/16 v4, 0x3e9

    invoke-virtual {v3, v4}, Lcom/android/server/am/ProcessStateRecord;->setCurRawAdj(I)V

    .line 1023
    invoke-virtual {v3, v13}, Lcom/android/server/am/ProcessStateRecord;->setSetCapability(I)V

    .line 1024
    invoke-virtual {v3}, Lcom/android/server/am/ProcessStateRecord;->resetCachedInfo()V

    .line 1025
    invoke-virtual {v3, v13}, Lcom/android/server/am/ProcessStateRecord;->setCurBoundByNonBgRestrictedApp(Z)V

    .line 1014
    .end local v2    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v3    # "state":Lcom/android/server/am/ProcessStateRecord;
    :cond_a4
    add-int/lit8 v0, v0, -0x1

    goto :goto_79

    :cond_a7
    nop

    .line 1028
    .end local v0    # "i":I
    iget-object v0, v11, Lcom/android/server/am/OomAdjuster;->mProcessesInCycle:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->clear()V

    .line 1029
    add-int/lit8 v0, v7, -0x1

    move v5, v0

    move/from16 v23, v1

    .end local v1    # "retryCycles":Z
    .local v5, "i":I
    .local v23, "retryCycles":Z
    :goto_b2
    if-ltz v5, :cond_118

    .line 1030
    invoke-virtual {v15, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/android/server/am/ProcessRecord;

    .line 1031
    .local v6, "app":Lcom/android/server/am/ProcessRecord;
    iget-object v4, v6, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 1032
    .local v4, "state":Lcom/android/server/am/ProcessStateRecord;
    invoke-virtual {v6}, Lcom/android/server/am/ProcessRecord;->isKilledByAm()Z

    move-result v0

    if-nez v0, :cond_105

    invoke-virtual {v6}, Lcom/android/server/am/ProcessRecord;->getThread()Landroid/app/IApplicationThread;

    move-result-object v0

    if-eqz v0, :cond_105

    .line 1033
    invoke-virtual {v4, v13}, Lcom/android/server/am/ProcessStateRecord;->setProcStateChanged(Z)V

    .line 1034
    iget-object v0, v6, Lcom/android/server/am/ProcessRecord;->mOptRecord:Lcom/android/server/am/ProcessCachedOptimizerRecord;

    invoke-virtual {v0, v12}, Lcom/android/server/am/ProcessCachedOptimizerRecord;->setLastOomAdjChangeReason(I)V

    .line 1036
    const/16 v24, 0x0

    const/16 v25, 0x1

    const/16 v2, 0x3e9

    move-object/from16 v0, p0

    move-object v1, v6

    move-object/from16 v3, p2

    move-object/from16 v26, v4

    .end local v4    # "state":Lcom/android/server/am/ProcessStateRecord;
    .local v26, "state":Lcom/android/server/am/ProcessStateRecord;
    move v4, v14

    move/from16 v27, v5

    move-object/from16 v28, v6

    .end local v5    # "i":I
    .end local v6    # "app":Lcom/android/server/am/ProcessRecord;
    .local v27, "i":I
    .local v28, "app":Lcom/android/server/am/ProcessRecord;
    move-wide/from16 v5, v16

    move v13, v7

    .end local v7    # "numProc":I
    .local v13, "numProc":I
    move/from16 v7, v24

    move-wide/from16 v30, v8

    move/from16 v8, v22

    move/from16 v9, p1

    move-object/from16 v24, v10

    .end local v10    # "activeUids":Lcom/android/server/am/ActiveUids;
    .local v24, "activeUids":Lcom/android/server/am/ActiveUids;
    move/from16 v10, v25

    invoke-virtual/range {v0 .. v10}, Lcom/android/server/am/OomAdjuster;->computeOomAdjLSP(Lcom/android/server/am/ProcessRecord;ILcom/android/server/am/ProcessRecord;ZJZZIZ)Z

    .line 1039
    invoke-virtual/range {v26 .. v26}, Lcom/android/server/am/ProcessStateRecord;->containsCycle()Z

    move-result v0

    or-int v0, v23, v0

    .line 1041
    .end local v23    # "retryCycles":Z
    .local v0, "retryCycles":Z
    iget v1, v11, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    move-object/from16 v2, v26

    .end local v26    # "state":Lcom/android/server/am/ProcessStateRecord;
    .local v2, "state":Lcom/android/server/am/ProcessStateRecord;
    invoke-virtual {v2, v1}, Lcom/android/server/am/ProcessStateRecord;->setCompletedAdjSeq(I)V

    move/from16 v23, v0

    goto :goto_10f

    .line 1032
    .end local v0    # "retryCycles":Z
    .end local v2    # "state":Lcom/android/server/am/ProcessStateRecord;
    .end local v13    # "numProc":I
    .end local v24    # "activeUids":Lcom/android/server/am/ActiveUids;
    .end local v27    # "i":I
    .end local v28    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v4    # "state":Lcom/android/server/am/ProcessStateRecord;
    .restart local v5    # "i":I
    .restart local v6    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v7    # "numProc":I
    .restart local v10    # "activeUids":Lcom/android/server/am/ActiveUids;
    .restart local v23    # "retryCycles":Z
    :cond_105
    move-object v2, v4

    move/from16 v27, v5

    move-object/from16 v28, v6

    move v13, v7

    move-wide/from16 v30, v8

    move-object/from16 v24, v10

    .line 1029
    .end local v4    # "state":Lcom/android/server/am/ProcessStateRecord;
    .end local v5    # "i":I
    .end local v6    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v7    # "numProc":I
    .end local v10    # "activeUids":Lcom/android/server/am/ActiveUids;
    .restart local v13    # "numProc":I
    .restart local v24    # "activeUids":Lcom/android/server/am/ActiveUids;
    .restart local v27    # "i":I
    :goto_10f
    add-int/lit8 v5, v27, -0x1

    move v7, v13

    move-object/from16 v10, v24

    move-wide/from16 v8, v30

    const/4 v13, 0x0

    .end local v27    # "i":I
    .restart local v5    # "i":I
    goto :goto_b2

    .end local v13    # "numProc":I
    .end local v24    # "activeUids":Lcom/android/server/am/ActiveUids;
    .restart local v7    # "numProc":I
    .restart local v10    # "activeUids":Lcom/android/server/am/ActiveUids;
    :cond_118
    move/from16 v27, v5

    move v13, v7

    move-wide/from16 v30, v8

    move-object/from16 v24, v10

    .line 1045
    .end local v5    # "i":I
    .end local v7    # "numProc":I
    .end local v10    # "activeUids":Lcom/android/server/am/ActiveUids;
    .restart local v13    # "numProc":I
    .restart local v24    # "activeUids":Lcom/android/server/am/ActiveUids;
    iget-object v0, v11, Lcom/android/server/am/OomAdjuster;->mCacheOomRanker:Lcom/android/server/am/CacheOomRanker;

    invoke-virtual {v0}, Lcom/android/server/am/CacheOomRanker;->useOomReranking()Z

    move-result v0

    if-eqz v0, :cond_138

    .line 1046
    iget-object v0, v11, Lcom/android/server/am/OomAdjuster;->mCacheOomRanker:Lcom/android/server/am/CacheOomRanker;

    iget-object v1, v11, Lcom/android/server/am/OomAdjuster;->mProcessList:Lcom/android/server/am/ProcessList;

    invoke-virtual {v1}, Lcom/android/server/am/ProcessList;->getLruProcessesLSP()Ljava/util/ArrayList;

    move-result-object v1

    iget-object v2, v11, Lcom/android/server/am/OomAdjuster;->mProcessList:Lcom/android/server/am/ProcessList;

    .line 1047
    invoke-virtual {v2}, Lcom/android/server/am/ProcessList;->getLruProcessServiceStartLOSP()I

    move-result v2

    .line 1046
    invoke-virtual {v0, v1, v2}, Lcom/android/server/am/CacheOomRanker;->reRankLruCachedAppsLSP(Ljava/util/ArrayList;I)V

    .line 1050
    :cond_138
    if-eqz v22, :cond_1bf

    .line 1055
    const/4 v0, 0x0

    .line 1056
    .local v0, "cycleCount":I
    :goto_13b
    if-eqz v23, :cond_1bf

    const/16 v1, 0xa

    if-ge v0, v1, :cond_1bf

    .line 1057
    add-int/lit8 v25, v0, 0x1

    .line 1058
    .end local v0    # "cycleCount":I
    .local v25, "cycleCount":I
    const/4 v0, 0x0

    .line 1060
    .end local v23    # "retryCycles":Z
    .local v0, "retryCycles":Z
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_145
    if-ge v1, v13, :cond_16a

    .line 1061
    invoke-virtual {v15, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/am/ProcessRecord;

    .line 1062
    .local v2, "app":Lcom/android/server/am/ProcessRecord;
    iget-object v3, v2, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 1063
    .restart local v3    # "state":Lcom/android/server/am/ProcessStateRecord;
    invoke-virtual {v2}, Lcom/android/server/am/ProcessRecord;->isKilledByAm()Z

    move-result v4

    if-nez v4, :cond_167

    invoke-virtual {v2}, Lcom/android/server/am/ProcessRecord;->getThread()Landroid/app/IApplicationThread;

    move-result-object v4

    if-eqz v4, :cond_167

    invoke-virtual {v3}, Lcom/android/server/am/ProcessStateRecord;->containsCycle()Z

    move-result v4

    if-eqz v4, :cond_167

    .line 1064
    invoke-virtual {v3}, Lcom/android/server/am/ProcessStateRecord;->decAdjSeq()V

    .line 1065
    invoke-virtual {v3}, Lcom/android/server/am/ProcessStateRecord;->decCompletedAdjSeq()V

    .line 1060
    .end local v2    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v3    # "state":Lcom/android/server/am/ProcessStateRecord;
    :cond_167
    add-int/lit8 v1, v1, 0x1

    goto :goto_145

    :cond_16a
    nop

    .line 1069
    .end local v1    # "i":I
    const/4 v1, 0x0

    move/from16 v23, v0

    move v10, v1

    .end local v0    # "retryCycles":Z
    .local v10, "i":I
    .restart local v23    # "retryCycles":Z
    :goto_16f
    if-ge v10, v13, :cond_1b9

    .line 1070
    invoke-virtual {v15, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/android/server/am/ProcessRecord;

    .line 1071
    .local v9, "app":Lcom/android/server/am/ProcessRecord;
    iget-object v8, v9, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 1072
    .local v8, "state":Lcom/android/server/am/ProcessStateRecord;
    invoke-virtual {v9}, Lcom/android/server/am/ProcessRecord;->isKilledByAm()Z

    move-result v0

    if-nez v0, :cond_1b0

    invoke-virtual {v9}, Lcom/android/server/am/ProcessRecord;->getThread()Landroid/app/IApplicationThread;

    move-result-object v0

    if-eqz v0, :cond_1b0

    invoke-virtual {v8}, Lcom/android/server/am/ProcessStateRecord;->containsCycle()Z

    move-result v0

    if-eqz v0, :cond_1b0

    .line 1073
    const/16 v26, 0x1

    const/16 v27, 0x1

    const/16 v2, 0x3e9

    const/4 v4, 0x1

    const/4 v7, 0x1

    move-object/from16 v0, p0

    move-object v1, v9

    move-object/from16 v3, p2

    move-wide/from16 v5, v16

    move-object/from16 v28, v8

    .end local v8    # "state":Lcom/android/server/am/ProcessStateRecord;
    .local v28, "state":Lcom/android/server/am/ProcessStateRecord;
    move/from16 v8, v26

    move-object/from16 v26, v9

    .end local v9    # "app":Lcom/android/server/am/ProcessRecord;
    .local v26, "app":Lcom/android/server/am/ProcessRecord;
    move/from16 v9, p1

    move/from16 v29, v10

    .end local v10    # "i":I
    .local v29, "i":I
    move/from16 v10, v27

    invoke-virtual/range {v0 .. v10}, Lcom/android/server/am/OomAdjuster;->computeOomAdjLSP(Lcom/android/server/am/ProcessRecord;ILcom/android/server/am/ProcessRecord;ZJZZIZ)Z

    move-result v0

    if-eqz v0, :cond_1b6

    .line 1075
    const/16 v23, 0x1

    goto :goto_1b6

    .line 1072
    .end local v26    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v28    # "state":Lcom/android/server/am/ProcessStateRecord;
    .end local v29    # "i":I
    .restart local v8    # "state":Lcom/android/server/am/ProcessStateRecord;
    .restart local v9    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v10    # "i":I
    :cond_1b0
    move-object/from16 v28, v8

    move-object/from16 v26, v9

    move/from16 v29, v10

    .line 1069
    .end local v8    # "state":Lcom/android/server/am/ProcessStateRecord;
    .end local v9    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v10    # "i":I
    .restart local v29    # "i":I
    :cond_1b6
    :goto_1b6
    add-int/lit8 v10, v29, 0x1

    .end local v29    # "i":I
    .restart local v10    # "i":I
    goto :goto_16f

    :cond_1b9
    move/from16 v29, v10

    .end local v10    # "i":I
    .restart local v29    # "i":I
    move/from16 v0, v25

    .end local v29    # "i":I
    goto/16 :goto_13b

    .line 1081
    .end local v25    # "cycleCount":I
    :cond_1bf
    iget-object v0, v11, Lcom/android/server/am/OomAdjuster;->mProcessesInCycle:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->clear()V

    .line 1083
    iget-object v0, v11, Lcom/android/server/am/OomAdjuster;->mProcessList:Lcom/android/server/am/ProcessList;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessList;->getLruProcessesLOSP()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v11, v0}, Lcom/android/server/am/OomAdjuster;->assignCachedAdjIfNecessary(Ljava/util/ArrayList;)V

    .line 1085
    const/4 v9, 0x1

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, v24

    move-wide/from16 v3, v16

    move-wide/from16 v5, v18

    move-wide/from16 v7, v20

    invoke-virtual/range {v0 .. v9}, Lcom/android/server/am/OomAdjuster;->postUpdateOomAdjInnerLSP(ILcom/android/server/am/ActiveUids;JJJZ)V

    .line 1087
    if-eqz p6, :cond_1e2

    .line 1088
    invoke-static/range {v30 .. v31}, Landroid/os/Trace;->traceEnd(J)V

    .line 1090
    :cond_1e2
    return-void
.end method

.method private updateOomAdjLSP(I)V
    .registers 4
    .param p1, "oomAdjReason"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 603
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/server/am/OomAdjuster;->checkAndEnqueueOomAdjTargetLocked(Lcom/android/server/am/ProcessRecord;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 605
    return-void

    .line 608
    :cond_8
    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_a
    iput-boolean v0, p0, Lcom/android/server/am/OomAdjuster;->mOomAdjUpdateOngoing:Z

    .line 609
    invoke-virtual {p0, p1}, Lcom/android/server/am/OomAdjuster;->performUpdateOomAdjLSP(I)V
    :try_end_f
    .catchall {:try_start_a .. :try_end_f} :catchall_16

    .line 612
    iput-boolean v1, p0, Lcom/android/server/am/OomAdjuster;->mOomAdjUpdateOngoing:Z

    .line 613
    invoke-virtual {p0, p1}, Lcom/android/server/am/OomAdjuster;->updateOomAdjPendingTargetsLocked(I)V

    .line 614
    nop

    .line 615
    return-void

    .line 612
    :catchall_16
    move-exception v0

    iput-boolean v1, p0, Lcom/android/server/am/OomAdjuster;->mOomAdjUpdateOngoing:Z

    .line 613
    invoke-virtual {p0, p1}, Lcom/android/server/am/OomAdjuster;->updateOomAdjPendingTargetsLocked(I)V

    .line 614
    throw v0
.end method

.method private updateOomAdjLSP(Lcom/android/server/am/ProcessRecord;I)Z
    .registers 5
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "oomAdjReason"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 644
    const/4 v0, 0x1

    if-eqz p1, :cond_9

    iget-object v1, p0, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-boolean v1, v1, Lcom/android/server/am/ActivityManagerConstants;->OOMADJ_UPDATE_QUICK:Z

    if-nez v1, :cond_a

    :cond_9
    goto :goto_25

    .line 649
    :cond_a
    invoke-direct {p0, p1}, Lcom/android/server/am/OomAdjuster;->checkAndEnqueueOomAdjTargetLocked(Lcom/android/server/am/ProcessRecord;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 651
    return v0

    .line 655
    :cond_11
    const/4 v1, 0x0

    :try_start_12
    iput-boolean v0, p0, Lcom/android/server/am/OomAdjuster;->mOomAdjUpdateOngoing:Z

    .line 656
    invoke-virtual {p0, p1, p2}, Lcom/android/server/am/OomAdjuster;->performUpdateOomAdjLSP(Lcom/android/server/am/ProcessRecord;I)Z

    move-result v0
    :try_end_18
    .catchall {:try_start_12 .. :try_end_18} :catchall_1e

    .line 659
    iput-boolean v1, p0, Lcom/android/server/am/OomAdjuster;->mOomAdjUpdateOngoing:Z

    .line 660
    invoke-virtual {p0, p2}, Lcom/android/server/am/OomAdjuster;->updateOomAdjPendingTargetsLocked(I)V

    .line 656
    return v0

    .line 659
    :catchall_1e
    move-exception v0

    iput-boolean v1, p0, Lcom/android/server/am/OomAdjuster;->mOomAdjUpdateOngoing:Z

    .line 660
    invoke-virtual {p0, p2}, Lcom/android/server/am/OomAdjuster;->updateOomAdjPendingTargetsLocked(I)V

    .line 661
    throw v0

    .line 645
    :goto_25
    invoke-direct {p0, p2}, Lcom/android/server/am/OomAdjuster;->updateOomAdjLSP(I)V

    .line 646
    return v0
.end method


# virtual methods
.method protected applyOomAdjLSP(Lcom/android/server/am/ProcessRecord;ZJJI)Z
    .registers 17
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "doingAll"    # Z
    .param p3, "now"    # J
    .param p5, "nowElapsed"    # J
    .param p7, "oomAdjReason"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 3382
    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-wide v3, p3

    move-wide v5, p5

    move/from16 v7, p7

    invoke-virtual/range {v0 .. v8}, Lcom/android/server/am/OomAdjuster;->applyOomAdjLSP(Lcom/android/server/am/ProcessRecord;ZJJIZ)Z

    move-result v0

    return v0
.end method

.method protected applyOomAdjLSP(Lcom/android/server/am/ProcessRecord;ZJJIZ)Z
    .registers 35
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "doingAll"    # Z
    .param p3, "now"    # J
    .param p5, "nowElapsed"    # J
    .param p7, "oomAdjReson"    # I
    .param p8, "isBatchingOomAdj"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 3389
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-wide/from16 v9, p3

    move-wide/from16 v11, p5

    const/4 v3, 0x1

    .line 3390
    .local v3, "success":Z
    iget-object v13, v2, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 3391
    .local v13, "state":Lcom/android/server/am/ProcessStateRecord;
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getUidRecord()Lcom/android/server/am/UidRecord;

    move-result-object v14

    .line 3393
    .local v14, "uidRec":Lcom/android/server/am/UidRecord;
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getCurRawAdj()I

    move-result v0

    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getSetRawAdj()I

    move-result v4

    if-eq v0, v4, :cond_20

    .line 3394
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getCurRawAdj()I

    move-result v0

    invoke-virtual {v13, v0}, Lcom/android/server/am/ProcessStateRecord;->setSetRawAdj(I)V

    .line 3397
    :cond_20
    const/4 v4, 0x0

    .line 3399
    .local v4, "changes":I
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getCurAdj()I

    move-result v0

    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getSetAdj()I

    move-result v5

    if-eq v0, v5, :cond_38

    .line 3400
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;

    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getSetAdj()I

    move-result v5

    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getCurAdj()I

    move-result v6

    invoke-virtual {v0, v5, v6, v2}, Lcom/android/server/am/CachedAppOptimizer;->onOomAdjustChanged(IILcom/android/server/am/ProcessRecord;)V

    .line 3403
    :cond_38
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getSetAdj()I

    move-result v15

    .line 3404
    .local v15, "oldOomAdj":I
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getCurAdj()I

    move-result v0

    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getSetAdj()I

    move-result v5

    if-eq v0, v5, :cond_c0

    .line 3405
    if-eqz p8, :cond_54

    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-boolean v0, v0, Lcom/android/server/am/ActivityManagerConstants;->ENABLE_BATCHING_OOM_ADJ:Z

    if-eqz v0, :cond_54

    .line 3406
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mProcsToOomAdj:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_61

    .line 3408
    :cond_54
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v0

    iget v5, v2, Lcom/android/server/am/ProcessRecord;->uid:I

    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getCurAdj()I

    move-result v6

    invoke-static {v0, v5, v6}, Lcom/android/server/am/ProcessList;->setOomAdj(III)V

    .line 3411
    :goto_61
    sget-boolean v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_SWITCH:Z

    if-nez v0, :cond_73

    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ:Z

    if-nez v0, :cond_73

    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget v0, v0, Lcom/android/server/am/ActivityManagerService;->mCurOomAdjUid:I

    iget-object v5, v2, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget v5, v5, Landroid/content/pm/ApplicationInfo;->uid:I

    if-ne v0, v5, :cond_af

    .line 3412
    :cond_73
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Set "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v2, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " adj "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3413
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getCurAdj()I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ": "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getAdjType()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3414
    .local v0, "msg":Ljava/lang/String;
    sget-object v5, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    invoke-virtual {v1, v5, v0}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 3416
    .end local v0    # "msg":Ljava/lang/String;
    :cond_af
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getCurAdj()I

    move-result v0

    invoke-virtual {v13, v0}, Lcom/android/server/am/ProcessStateRecord;->setSetAdj(I)V

    .line 3417
    if-eqz v14, :cond_bb

    .line 3418
    invoke-virtual {v14}, Lcom/android/server/am/UidRecord;->noteProcAdjChanged()V

    .line 3420
    :cond_bb
    const/16 v0, -0x2710

    invoke-virtual {v13, v0}, Lcom/android/server/am/ProcessStateRecord;->setVerifiedAdj(I)V

    .line 3423
    :cond_c0
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getCurrentSchedulingGroup()I

    move-result v8

    .line 3424
    .local v8, "curSchedGroup":I
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getWaitingToKill()Ljava/lang/String;

    move-result-object v0

    const/16 v6, 0xa

    const/4 v7, 0x1

    if-eqz v0, :cond_f6

    iget-object v0, v2, Lcom/android/server/am/ProcessRecord;->mReceivers:Lcom/android/server/am/ProcessReceiverRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessReceiverRecord;->numberOfCurReceivers()I

    move-result v0

    if-nez v0, :cond_f6

    .line 3425
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v0

    invoke-static {v0}, Landroid/app/ActivityManager;->isProcStateBackground(I)Z

    move-result v0

    if-eqz v0, :cond_f6

    .line 3426
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->hasStartedServices()Z

    move-result v0

    if-nez v0, :cond_f6

    .line 3427
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getWaitingToKill()Ljava/lang/String;

    move-result-object v0

    const/16 v5, 0x16

    invoke-virtual {v2, v0, v6, v5, v7}, Lcom/android/server/am/ProcessRecord;->killLocked(Ljava/lang/String;IIZ)V

    .line 3429
    const/4 v3, 0x0

    move-object/from16 v22, v14

    move/from16 v20, v15

    move v14, v3

    goto/16 :goto_1fe

    .line 3430
    :cond_f6
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getSetSchedGroup()I

    move-result v0

    if-eq v0, v8, :cond_1f6

    .line 3431
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getSetSchedGroup()I

    move-result v5

    .line 3432
    .local v5, "oldSchedGroup":I
    invoke-virtual {v13, v8}, Lcom/android/server/am/ProcessStateRecord;->setSetSchedGroup(I)V

    .line 3433
    sget-boolean v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_SWITCH:Z

    if-nez v0, :cond_113

    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ:Z

    if-nez v0, :cond_113

    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget v0, v0, Lcom/android/server/am/ActivityManagerService;->mCurOomAdjUid:I

    iget v6, v2, Lcom/android/server/am/ProcessRecord;->uid:I

    if-ne v0, v6, :cond_13f

    .line 3434
    :cond_113
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Setting sched group of "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v2, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " to "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ": "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3435
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getAdjType()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3436
    .restart local v0    # "msg":Ljava/lang/String;
    sget-object v6, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    invoke-virtual {v1, v6, v0}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 3439
    .end local v0    # "msg":Ljava/lang/String;
    :cond_13f
    packed-switch v8, :pswitch_data_55c

    .line 3451
    :pswitch_142
    const/4 v0, -0x1

    move v6, v0

    .local v0, "processGroup":I
    goto :goto_14d

    .line 3445
    .end local v0    # "processGroup":I
    :pswitch_145
    const/4 v0, 0x5

    .line 3446
    .restart local v0    # "processGroup":I
    move v6, v0

    goto :goto_14d

    .line 3448
    .end local v0    # "processGroup":I
    :pswitch_148
    const/4 v0, 0x7

    .line 3449
    .restart local v0    # "processGroup":I
    move v6, v0

    goto :goto_14d

    .line 3441
    .end local v0    # "processGroup":I
    :pswitch_14b
    const/4 v0, 0x0

    .line 3442
    .restart local v0    # "processGroup":I
    move v6, v0

    .line 3454
    .end local v0    # "processGroup":I
    .local v6, "processGroup":I
    :goto_14d
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mProcessGroupHandler:Landroid/os/Handler;

    iget-object v7, v1, Lcom/android/server/am/OomAdjuster;->mProcessGroupHandler:Landroid/os/Handler;

    .line 3455
    move/from16 v19, v3

    .end local v3    # "success":Z
    .local v19, "success":Z
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v3

    move/from16 v20, v15

    .end local v15    # "oldOomAdj":I
    .local v20, "oldOomAdj":I
    iget-object v15, v2, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    .line 3454
    move-object/from16 v22, v14

    const/4 v14, 0x0

    .end local v14    # "uidRec":Lcom/android/server/am/UidRecord;
    .local v22, "uidRec":Lcom/android/server/am/UidRecord;
    invoke-virtual {v7, v14, v3, v6, v15}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 3457
    :try_start_165
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getRenderThreadTid()I

    move-result v0

    move v3, v0

    .line 3458
    .local v3, "renderThreadTid":I
    const/4 v0, 0x3

    if-ne v8, v0, :cond_1a5

    .line 3460
    if-eq v5, v0, :cond_1a3

    .line 3461
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getWindowProcessController()Lcom/android/server/wm/WindowProcessController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wm/WindowProcessController;->onTopProcChanged()V

    .line 3462
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->useFifoUiScheduling()Z

    move-result v0

    if-eqz v0, :cond_191

    .line 3464
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->getThreadPriority(I)I

    move-result v0

    invoke-virtual {v13, v0}, Lcom/android/server/am/ProcessStateRecord;->setSavedPriority(I)V
    :try_end_187
    .catch Ljava/lang/Exception; {:try_start_165 .. :try_end_187} :catch_18e

    .line 3465
    const/4 v7, 0x1

    :try_start_188
    invoke-static {v2, v7}, Lcom/android/server/am/ActivityManagerService;->setFifoPriority(Lcom/android/server/am/ProcessRecord;Z)V

    goto :goto_1d5

    .line 3495
    .end local v3    # "renderThreadTid":I
    :catch_18c
    move-exception v0

    goto :goto_1d6

    :catch_18e
    move-exception v0

    const/4 v7, 0x1

    goto :goto_1d6

    .line 3468
    .restart local v3    # "renderThreadTid":I
    :cond_191
    const/4 v7, 0x1

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v0

    const/16 v14, -0xa

    invoke-static {v0, v14}, Landroid/os/Process;->setThreadPriority(II)V
    :try_end_19b
    .catch Ljava/lang/Exception; {:try_start_188 .. :try_end_19b} :catch_18c

    .line 3469
    if-eqz v3, :cond_1d5

    .line 3471
    :try_start_19d
    invoke-static {v3, v14}, Landroid/os/Process;->setThreadPriority(II)V
    :try_end_1a0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_19d .. :try_end_1a0} :catch_1a1
    .catch Ljava/lang/Exception; {:try_start_19d .. :try_end_1a0} :catch_18c

    .line 3475
    :goto_1a0
    goto :goto_1d5

    .line 3473
    :catch_1a1
    move-exception v0

    goto :goto_1a0

    .line 3460
    :cond_1a3
    const/4 v7, 0x1

    goto :goto_1d5

    .line 3479
    :cond_1a5
    const/4 v7, 0x1

    if-ne v5, v0, :cond_1d5

    if-eq v8, v0, :cond_1d5

    .line 3481
    :try_start_1aa
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getWindowProcessController()Lcom/android/server/wm/WindowProcessController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wm/WindowProcessController;->onTopProcChanged()V

    .line 3482
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->useFifoUiScheduling()Z

    move-result v0

    if-eqz v0, :cond_1c7

    .line 3484
    const/4 v14, 0x0

    invoke-static {v2, v14}, Lcom/android/server/am/ActivityManagerService;->setFifoPriority(Lcom/android/server/am/ProcessRecord;Z)V

    .line 3485
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v0

    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getSavedPriority()I

    move-result v14

    invoke-static {v0, v14}, Landroid/os/Process;->setThreadPriority(II)V

    goto :goto_1cf

    .line 3488
    :cond_1c7
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v0

    const/4 v14, 0x0

    invoke-static {v0, v14}, Landroid/os/Process;->setThreadPriority(II)V

    .line 3491
    :goto_1cf
    if-eqz v3, :cond_1d5

    .line 3492
    const/4 v0, -0x4

    invoke-static {v3, v0}, Landroid/os/Process;->setThreadPriority(II)V
    :try_end_1d5
    .catch Ljava/lang/Exception; {:try_start_1aa .. :try_end_1d5} :catch_18c

    .line 3499
    .end local v3    # "renderThreadTid":I
    :cond_1d5
    :goto_1d5
    goto :goto_1fc

    .line 3495
    :goto_1d6
    nop

    .line 3496
    .local v0, "e":Ljava/lang/Exception;
    sget-boolean v3, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ALL:Z

    if-eqz v3, :cond_1fc

    .line 3497
    const-string v3, "OomAdjuster"

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Failed setting thread priority of "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v3, v14, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1fc

    .line 3430
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v5    # "oldSchedGroup":I
    .end local v6    # "processGroup":I
    .end local v19    # "success":Z
    .end local v20    # "oldOomAdj":I
    .end local v22    # "uidRec":Lcom/android/server/am/UidRecord;
    .local v3, "success":Z
    .restart local v14    # "uidRec":Lcom/android/server/am/UidRecord;
    .restart local v15    # "oldOomAdj":I
    :cond_1f6
    move/from16 v19, v3

    move-object/from16 v22, v14

    move/from16 v20, v15

    .line 3501
    .end local v3    # "success":Z
    .end local v14    # "uidRec":Lcom/android/server/am/UidRecord;
    .end local v15    # "oldOomAdj":I
    .restart local v19    # "success":Z
    .restart local v20    # "oldOomAdj":I
    .restart local v22    # "uidRec":Lcom/android/server/am/UidRecord;
    :cond_1fc
    :goto_1fc
    move/from16 v14, v19

    .end local v19    # "success":Z
    .local v14, "success":Z
    :goto_1fe
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->hasRepForegroundActivities()Z

    move-result v0

    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->hasForegroundActivities()Z

    move-result v3

    if-eq v0, v3, :cond_213

    .line 3502
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->hasForegroundActivities()Z

    move-result v0

    invoke-virtual {v13, v0}, Lcom/android/server/am/ProcessStateRecord;->setRepForegroundActivities(Z)V

    .line 3503
    or-int/lit8 v4, v4, 0x1

    move v15, v4

    goto :goto_214

    .line 3501
    :cond_213
    move v15, v4

    .line 3506
    .end local v4    # "changes":I
    .local v15, "changes":I
    :goto_214
    move/from16 v6, p7

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v6, v5}, Lcom/android/server/am/OomAdjuster;->updateAppFreezeStateLSP(Lcom/android/server/am/ProcessRecord;IZ)V

    .line 3508
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getReportedProcState()I

    move-result v0

    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v3

    if-eq v0, v3, :cond_23e

    .line 3509
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v0

    invoke-virtual {v13, v0}, Lcom/android/server/am/ProcessStateRecord;->setReportedProcState(I)V

    .line 3510
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getThread()Landroid/app/IApplicationThread;

    move-result-object v0

    if-eqz v0, :cond_23e

    .line 3517
    :try_start_231
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getThread()Landroid/app/IApplicationThread;

    move-result-object v0

    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getReportedProcState()I

    move-result v3

    invoke-interface {v0, v3}, Landroid/app/IApplicationThread;->setProcessState(I)V
    :try_end_23c
    .catch Landroid/os/RemoteException; {:try_start_231 .. :try_end_23c} :catch_23d

    .line 3519
    goto :goto_23e

    .line 3518
    :catch_23d
    move-exception v0

    .line 3522
    :cond_23e
    :goto_23e
    const/4 v0, 0x0

    .line 3523
    .local v0, "forceUpdatePssTime":Z
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getSetProcState()I

    move-result v3

    const/16 v4, 0x14

    if-eq v3, v4, :cond_25b

    .line 3525
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v3

    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getSetProcState()I

    move-result v4

    .line 3524
    invoke-static {v3, v4}, Lcom/android/server/am/ProcessList;->procStatesDifferForMem(II)Z

    move-result v3

    if-eqz v3, :cond_256

    goto :goto_25b

    :cond_256
    move/from16 v24, v0

    move/from16 v21, v8

    goto :goto_2b0

    .line 3526
    :cond_25b
    :goto_25b
    invoke-virtual {v13, v9, v10}, Lcom/android/server/am/ProcessStateRecord;->setLastStateTime(J)V

    .line 3527
    const/4 v0, 0x1

    .line 3528
    sget-boolean v3, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_PSS:Z

    if-eqz v3, :cond_2ac

    .line 3529
    sget-object v3, Lcom/android/server/am/AppProfiler;->TAG_PSS:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Process state change from "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3530
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getSetProcState()I

    move-result v5

    invoke-static {v5}, Lcom/android/server/am/ProcessList;->makeProcStateString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " to "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3531
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v5

    invoke-static {v5}, Lcom/android/server/am/ProcessList;->makeProcStateString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " next pss in "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v2, Lcom/android/server/am/ProcessRecord;->mProfile:Lcom/android/server/am/ProcessProfileRecord;

    .line 3532
    invoke-virtual {v5}, Lcom/android/server/am/ProcessProfileRecord;->getNextPssTime()J

    move-result-wide v18

    move/from16 v21, v8

    .end local v8    # "curSchedGroup":I
    .local v21, "curSchedGroup":I
    sub-long v7, v18, v9

    invoke-virtual {v4, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, ": "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 3529
    invoke-static {v3, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2ae

    .line 3528
    .end local v21    # "curSchedGroup":I
    .restart local v8    # "curSchedGroup":I
    :cond_2ac
    move/from16 v21, v8

    .line 3535
    .end local v8    # "curSchedGroup":I
    .restart local v21    # "curSchedGroup":I
    :goto_2ae
    move/from16 v24, v0

    .end local v0    # "forceUpdatePssTime":Z
    .local v24, "forceUpdatePssTime":Z
    :goto_2b0
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mAppProfiler:Lcom/android/server/am/AppProfiler;

    iget-object v8, v0, Lcom/android/server/am/AppProfiler;->mProfilerLock:Ljava/lang/Object;

    monitor-enter v8

    .line 3536
    :try_start_2b7
    iget-object v0, v2, Lcom/android/server/am/ProcessRecord;->mProfile:Lcom/android/server/am/ProcessProfileRecord;

    iget-object v3, v2, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v0, v3}, Lcom/android/server/am/ProcessProfileRecord;->updateProcState(Lcom/android/server/am/ProcessStateRecord;)V

    .line 3537
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, v0, Lcom/android/server/am/ActivityManagerService;->mAppProfiler:Lcom/android/server/am/AppProfiler;

    .line 3538
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v4

    iget-object v5, v2, Lcom/android/server/am/ProcessRecord;->mProfile:Lcom/android/server/am/ProcessProfileRecord;
    :try_end_2c8
    .catchall {:try_start_2b7 .. :try_end_2c8} :catchall_54e

    .line 3537
    const/4 v7, 0x0

    move/from16 v25, v14

    const/16 v14, 0xa

    .end local v14    # "success":Z
    .local v25, "success":Z
    move-wide/from16 v6, p3

    move-object/from16 v16, v8

    move/from16 v23, v21

    .end local v21    # "curSchedGroup":I
    .local v23, "curSchedGroup":I
    move/from16 v8, v24

    :try_start_2d5
    invoke-virtual/range {v3 .. v8}, Lcom/android/server/am/AppProfiler;->updateNextPssTimeLPf(ILcom/android/server/am/ProcessProfileRecord;JZ)V

    .line 3539
    monitor-exit v16
    :try_end_2d9
    .catchall {:try_start_2d5 .. :try_end_2d9} :catchall_549

    .line 3540
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getSetProcState()I

    move-result v3

    .line 3541
    .local v3, "oldProcState":I
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getSetProcState()I

    move-result v0

    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v4

    if-eq v0, v4, :cond_394

    .line 3542
    sget-boolean v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_SWITCH:Z

    if-nez v0, :cond_2f7

    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ:Z

    if-nez v0, :cond_2f7

    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget v0, v0, Lcom/android/server/am/ActivityManagerService;->mCurOomAdjUid:I

    iget v4, v2, Lcom/android/server/am/ProcessRecord;->uid:I

    if-ne v0, v4, :cond_337

    .line 3543
    :cond_2f7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Proc state change of "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v2, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " to "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3544
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v4

    invoke-static {v4}, Lcom/android/server/am/ProcessList;->makeProcStateString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " ("

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3545
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "): "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getAdjType()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3546
    .local v0, "msg":Ljava/lang/String;
    sget-object v4, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    invoke-virtual {v1, v4, v0}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 3548
    .end local v0    # "msg":Ljava/lang/String;
    :cond_337
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getSetProcState()I

    move-result v0

    if-ge v0, v14, :cond_33f

    const/4 v7, 0x1

    goto :goto_340

    :cond_33f
    const/4 v7, 0x0

    :goto_340
    move v4, v7

    .line 3549
    .local v4, "setImportant":Z
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v0

    if-ge v0, v14, :cond_349

    const/4 v7, 0x1

    goto :goto_34a

    :cond_349
    const/4 v7, 0x0

    :goto_34a
    move v5, v7

    .line 3550
    .local v5, "curImportant":Z
    if-eqz v4, :cond_35b

    if-nez v5, :cond_35b

    .line 3554
    invoke-virtual {v13, v9, v10}, Lcom/android/server/am/ProcessStateRecord;->setWhenUnimportant(J)V

    .line 3555
    iget-object v0, v2, Lcom/android/server/am/ProcessRecord;->mProfile:Lcom/android/server/am/ProcessProfileRecord;

    iget-object v0, v0, Lcom/android/server/am/ProcessProfileRecord;->mLastCpuTime:Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v6, 0x0

    invoke-virtual {v0, v6, v7}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    .line 3559
    :cond_35b
    invoke-direct {v1, v2, v11, v12}, Lcom/android/server/am/OomAdjuster;->maybeUpdateUsageStatsLSP(Lcom/android/server/am/ProcessRecord;J)V

    .line 3561
    invoke-direct {v1, v13, v9, v10}, Lcom/android/server/am/OomAdjuster;->maybeUpdateLastTopTime(Lcom/android/server/am/ProcessStateRecord;J)V

    .line 3563
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v0

    invoke-virtual {v13, v0}, Lcom/android/server/am/ProcessStateRecord;->setSetProcState(I)V

    .line 3564
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getSetProcState()I

    move-result v0

    const/16 v6, 0xe

    if-lt v0, v6, :cond_374

    .line 3565
    const/4 v6, 0x0

    invoke-virtual {v13, v6}, Lcom/android/server/am/ProcessStateRecord;->setNotCachedSinceIdle(Z)V

    .line 3567
    :cond_374
    if-nez p2, :cond_38f

    .line 3568
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mProcessStats:Lcom/android/server/am/ProcessStatsService;

    iget-object v6, v0, Lcom/android/server/am/ProcessStatsService;->mLock:Ljava/lang/Object;

    monitor-enter v6

    .line 3569
    :try_start_37d
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v7, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v7, v7, Lcom/android/server/am/ActivityManagerService;->mProcessStats:Lcom/android/server/am/ProcessStatsService;

    .line 3570
    invoke-virtual {v7}, Lcom/android/server/am/ProcessStatsService;->getMemFactorLocked()I

    move-result v7

    .line 3569
    invoke-virtual {v0, v2, v7}, Lcom/android/server/am/ActivityManagerService;->setProcessTrackerStateLOSP(Lcom/android/server/am/ProcessRecord;I)V

    .line 3571
    monitor-exit v6

    goto :goto_393

    :catchall_38c
    move-exception v0

    monitor-exit v6
    :try_end_38e
    .catchall {:try_start_37d .. :try_end_38e} :catchall_38c

    throw v0

    .line 3573
    :cond_38f
    const/4 v6, 0x1

    invoke-virtual {v13, v6}, Lcom/android/server/am/ProcessStateRecord;->setProcStateChanged(Z)V

    .line 3575
    .end local v4    # "setImportant":Z
    .end local v5    # "curImportant":Z
    :goto_393
    goto :goto_3d6

    :cond_394
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->hasReportedInteraction()Z

    move-result v0

    const/4 v4, 0x2

    if-eqz v0, :cond_3b9

    .line 3576
    invoke-virtual {v13, v4}, Lcom/android/server/am/ProcessStateRecord;->getCachedCompatChange(I)Z

    move-result v0

    .line 3578
    .local v0, "fgsInteractionChangeEnabled":Z
    if-eqz v0, :cond_3a6

    .line 3579
    iget-object v4, v1, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v4, v4, Lcom/android/server/am/ActivityManagerConstants;->USAGE_STATS_INTERACTION_INTERVAL_POST_S:J

    goto :goto_3aa

    .line 3580
    :cond_3a6
    iget-object v4, v1, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v4, v4, Lcom/android/server/am/ActivityManagerConstants;->USAGE_STATS_INTERACTION_INTERVAL_PRE_S:J

    :goto_3aa
    nop

    .line 3583
    .local v4, "interactionThreshold":J
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getInteractionEventTime()J

    move-result-wide v6

    sub-long v6, v11, v6

    cmp-long v6, v6, v4

    if-lez v6, :cond_3b8

    .line 3584
    invoke-direct {v1, v2, v11, v12}, Lcom/android/server/am/OomAdjuster;->maybeUpdateUsageStatsLSP(Lcom/android/server/am/ProcessRecord;J)V

    .line 3586
    .end local v0    # "fgsInteractionChangeEnabled":Z
    .end local v4    # "interactionThreshold":J
    :cond_3b8
    goto :goto_3d6

    .line 3587
    :cond_3b9
    invoke-virtual {v13, v4}, Lcom/android/server/am/ProcessStateRecord;->getCachedCompatChange(I)Z

    move-result v0

    .line 3589
    .restart local v0    # "fgsInteractionChangeEnabled":Z
    if-eqz v0, :cond_3c4

    .line 3590
    iget-object v4, v1, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v4, v4, Lcom/android/server/am/ActivityManagerConstants;->SERVICE_USAGE_INTERACTION_TIME_POST_S:J

    goto :goto_3c8

    .line 3591
    :cond_3c4
    iget-object v4, v1, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v4, v4, Lcom/android/server/am/ActivityManagerConstants;->SERVICE_USAGE_INTERACTION_TIME_PRE_S:J

    :goto_3c8
    nop

    .line 3593
    .restart local v4    # "interactionThreshold":J
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getFgInteractionTime()J

    move-result-wide v6

    sub-long v6, v11, v6

    cmp-long v6, v6, v4

    if-lez v6, :cond_3d6

    .line 3594
    invoke-direct {v1, v2, v11, v12}, Lcom/android/server/am/OomAdjuster;->maybeUpdateUsageStatsLSP(Lcom/android/server/am/ProcessRecord;J)V

    .line 3598
    .end local v0    # "fgsInteractionChangeEnabled":Z
    .end local v4    # "interactionThreshold":J
    :cond_3d6
    :goto_3d6
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getCurCapability()I

    move-result v0

    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getSetCapability()I

    move-result v4

    if-eq v0, v4, :cond_3e7

    .line 3599
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getCurCapability()I

    move-result v0

    invoke-virtual {v13, v0}, Lcom/android/server/am/ProcessStateRecord;->setSetCapability(I)V

    .line 3602
    :cond_3e7
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->isCurBoundByNonBgRestrictedApp()Z

    move-result v0

    .line 3603
    .local v0, "curBoundByNonBgRestrictedApp":Z
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->isSetBoundByNonBgRestrictedApp()Z

    move-result v4

    if-eq v0, v4, :cond_408

    .line 3604
    invoke-virtual {v13, v0}, Lcom/android/server/am/ProcessStateRecord;->setSetBoundByNonBgRestrictedApp(Z)V

    .line 3605
    if-nez v0, :cond_408

    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->isBackgroundRestricted()Z

    move-result v4

    if-eqz v4, :cond_408

    .line 3606
    iget-object v4, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v4, v4, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    new-instance v5, Lcom/android/server/am/OomAdjuster$$ExternalSyntheticLambda1;

    invoke-direct {v5, v1, v2}, Lcom/android/server/am/OomAdjuster$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/am/OomAdjuster;Lcom/android/server/am/ProcessRecord;)V

    invoke-virtual {v4, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3615
    :cond_408
    if-eqz v15, :cond_4ac

    .line 3616
    sget-boolean v4, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_PROCESS_OBSERVERS:Z

    if-eqz v4, :cond_42c

    sget-object v4, Lcom/android/server/am/ProcessList;->TAG_PROCESS_OBSERVERS:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Changes in "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, ": "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3618
    :cond_42c
    iget-object v4, v1, Lcom/android/server/am/OomAdjuster;->mProcessList:Lcom/android/server/am/ProcessList;

    .line 3619
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v5

    iget-object v6, v2, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget v6, v6, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-virtual {v4, v5, v6}, Lcom/android/server/am/ProcessList;->enqueueProcessChangeItemLocked(II)Lcom/android/server/am/ActivityManagerService$ProcessChangeItem;

    move-result-object v4

    .line 3620
    .local v4, "item":Lcom/android/server/am/ActivityManagerService$ProcessChangeItem;
    iget v5, v4, Lcom/android/server/am/ActivityManagerService$ProcessChangeItem;->changes:I

    or-int/2addr v5, v15

    iput v5, v4, Lcom/android/server/am/ActivityManagerService$ProcessChangeItem;->changes:I

    .line 3621
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->hasRepForegroundActivities()Z

    move-result v5

    iput-boolean v5, v4, Lcom/android/server/am/ActivityManagerService$ProcessChangeItem;->foregroundActivities:Z

    .line 3622
    sget-boolean v5, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_PROCESS_OBSERVERS:Z

    nop

    if-eqz v5, :cond_4ac

    sget-object v5, Lcom/android/server/am/ProcessList;->TAG_PROCESS_OBSERVERS:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Item "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3623
    invoke-static {v4}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3624
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->toShortString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ": changes="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v4, Lcom/android/server/am/ActivityManagerService$ProcessChangeItem;->changes:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " foreground="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v7, v4, Lcom/android/server/am/ActivityManagerService$ProcessChangeItem;->foregroundActivities:Z

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v7, " type="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3626
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getAdjType()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " source="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getAdjSource()Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, " target="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3627
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getAdjTarget()Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 3622
    invoke-static {v5, v6}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3630
    .end local v4    # "item":Lcom/android/server/am/ActivityManagerService$ProcessChangeItem;
    :cond_4ac
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->isCached()Z

    move-result v4

    if-eqz v4, :cond_500

    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->shouldNotKillOnBgRestrictedAndIdle()Z

    move-result v4

    if-nez v4, :cond_500

    .line 3633
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->isSetCached()Z

    move-result v4

    if-eqz v4, :cond_4c4

    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->isSetNoKillOnBgRestrictedAndIdle()Z

    move-result v4

    if-eqz v4, :cond_500

    .line 3636
    :cond_4c4
    invoke-virtual {v13, v11, v12}, Lcom/android/server/am/ProcessStateRecord;->setLastCanKillOnBgRestrictedAndIdleTime(J)V

    .line 3638
    iget-object v4, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-boolean v4, v4, Lcom/android/server/am/ActivityManagerService;->mDeterministicUidIdle:Z

    const/16 v5, 0x3a

    nop

    if-nez v4, :cond_4da

    iget-object v4, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v4, v4, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    .line 3639
    invoke-virtual {v4, v5}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v4

    if-nez v4, :cond_500

    .line 3640
    :cond_4da
    iget-object v4, v1, Lcom/android/server/am/OomAdjuster;->mLogger:Lcom/android/server/am/OomAdjusterDebugLogger;

    iget v6, v2, Lcom/android/server/am/ProcessRecord;->uid:I

    invoke-virtual {v4, v6}, Lcom/android/server/am/OomAdjusterDebugLogger;->shouldLog(I)Z

    move-result v4

    if-eqz v4, :cond_4f5

    .line 3641
    iget-object v4, v1, Lcom/android/server/am/OomAdjuster;->mLogger:Lcom/android/server/am/OomAdjusterDebugLogger;

    .line 3642
    invoke-virtual/range {v22 .. v22}, Lcom/android/server/am/UidRecord;->getUid()I

    move-result v6

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v7

    iget-object v8, v1, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v8, v8, Lcom/android/server/am/ActivityManagerConstants;->mKillBgRestrictedAndCachedIdleSettleTimeMs:J

    .line 3641
    invoke-virtual {v4, v6, v7, v8, v9}, Lcom/android/server/am/OomAdjusterDebugLogger;->logScheduleUidIdle2(IIJ)V

    .line 3645
    :cond_4f5
    iget-object v4, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v4, v4, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    iget-object v6, v1, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v6, v6, Lcom/android/server/am/ActivityManagerConstants;->mKillBgRestrictedAndCachedIdleSettleTimeMs:J

    invoke-virtual {v4, v5, v6, v7}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 3650
    :cond_500
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->isCached()Z

    move-result v4

    invoke-virtual {v13, v4}, Lcom/android/server/am/ProcessStateRecord;->setSetCached(Z)V

    .line 3651
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->shouldNotKillOnBgRestrictedAndIdle()Z

    move-result v4

    invoke-virtual {v13, v4}, Lcom/android/server/am/ProcessStateRecord;->setSetNoKillOnBgRestrictedAndIdle(Z)V

    .line 3652
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getSetProcState()I

    move-result v4

    if-ne v3, v4, :cond_51f

    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getSetAdj()I

    move-result v4

    move/from16 v5, v20

    .end local v20    # "oldOomAdj":I
    .local v5, "oldOomAdj":I
    if-eq v5, v4, :cond_51d

    goto :goto_521

    :cond_51d
    move v7, v15

    goto :goto_548

    .end local v5    # "oldOomAdj":I
    .restart local v20    # "oldOomAdj":I
    :cond_51f
    move/from16 v5, v20

    .end local v20    # "oldOomAdj":I
    .restart local v5    # "oldOomAdj":I
    :goto_521
    iget-object v4, v1, Lcom/android/server/am/OomAdjuster;->mLogger:Lcom/android/server/am/OomAdjusterDebugLogger;

    iget v6, v2, Lcom/android/server/am/ProcessRecord;->uid:I

    .line 3653
    invoke-virtual {v4, v6}, Lcom/android/server/am/OomAdjusterDebugLogger;->shouldLog(I)Z

    move-result v4

    if-eqz v4, :cond_547

    .line 3654
    iget-object v4, v1, Lcom/android/server/am/OomAdjuster;->mLogger:Lcom/android/server/am/OomAdjusterDebugLogger;

    iget v6, v2, Lcom/android/server/am/ProcessRecord;->uid:I

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v17

    .line 3655
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getSetProcState()I

    move-result v18

    .line 3656
    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getSetAdj()I

    move-result v20

    .line 3654
    move v7, v15

    .end local v15    # "changes":I
    .local v7, "changes":I
    move-object v15, v4

    move/from16 v16, v6

    move/from16 v19, v3

    move/from16 v21, v5

    invoke-virtual/range {v15 .. v21}, Lcom/android/server/am/OomAdjusterDebugLogger;->logProcStateChanged(IIIIII)V

    goto :goto_548

    .line 3653
    .end local v7    # "changes":I
    .restart local v15    # "changes":I
    :cond_547
    move v7, v15

    .line 3659
    .end local v15    # "changes":I
    .restart local v7    # "changes":I
    :goto_548
    return v25

    .line 3539
    .end local v0    # "curBoundByNonBgRestrictedApp":Z
    .end local v3    # "oldProcState":I
    .end local v5    # "oldOomAdj":I
    .end local v7    # "changes":I
    .restart local v15    # "changes":I
    .restart local v20    # "oldOomAdj":I
    :catchall_549
    move-exception v0

    move v7, v15

    move/from16 v5, v20

    .end local v15    # "changes":I
    .end local v20    # "oldOomAdj":I
    .restart local v5    # "oldOomAdj":I
    .restart local v7    # "changes":I
    goto :goto_558

    .end local v5    # "oldOomAdj":I
    .end local v7    # "changes":I
    .end local v23    # "curSchedGroup":I
    .end local v25    # "success":Z
    .restart local v14    # "success":Z
    .restart local v15    # "changes":I
    .restart local v20    # "oldOomAdj":I
    .restart local v21    # "curSchedGroup":I
    :catchall_54e
    move-exception v0

    move-object/from16 v16, v8

    move/from16 v25, v14

    move v7, v15

    move/from16 v5, v20

    move/from16 v23, v21

    .end local v14    # "success":Z
    .end local v15    # "changes":I
    .end local v20    # "oldOomAdj":I
    .end local v21    # "curSchedGroup":I
    .restart local v5    # "oldOomAdj":I
    .restart local v7    # "changes":I
    .restart local v23    # "curSchedGroup":I
    .restart local v25    # "success":Z
    :goto_558
    :try_start_558
    monitor-exit v16
    :try_end_559
    .catchall {:try_start_558 .. :try_end_559} :catchall_55a

    throw v0

    :catchall_55a
    move-exception v0

    goto :goto_558

    :pswitch_data_55c
    .packed-switch 0x0
        :pswitch_14b
        :pswitch_148
        :pswitch_142
        :pswitch_145
        :pswitch_145
    .end packed-switch
.end method

.method protected assignCachedAdjIfNecessary(Ljava/util/ArrayList;)V
    .registers 31
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/server/am/ProcessRecord;",
            ">;)V"
        }
    .end annotation

    .line 1146
    .local p1, "lruList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    .line 1147
    .local v2, "numLru":I
    iget-object v3, v0, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-boolean v3, v3, Lcom/android/server/am/ActivityManagerConstants;->USE_TIERED_CACHED_ADJ:Z

    const/16 v4, 0x3e9

    if-eqz v3, :cond_71

    .line 1148
    iget-object v3, v0, Lcom/android/server/am/OomAdjuster;->mInjector:Lcom/android/server/am/OomAdjuster$Injector;

    invoke-virtual {v3}, Lcom/android/server/am/OomAdjuster$Injector;->getUptimeMillis()J

    move-result-wide v5

    .line 1149
    .local v5, "now":J
    add-int/lit8 v3, v2, -0x1

    .local v3, "i":I
    :goto_18
    if-ltz v3, :cond_6c

    .line 1150
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/am/ProcessRecord;

    .line 1151
    .local v7, "app":Lcom/android/server/am/ProcessRecord;
    iget-object v8, v7, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 1152
    .local v8, "state":Lcom/android/server/am/ProcessStateRecord;
    iget-object v9, v7, Lcom/android/server/am/ProcessRecord;->mOptRecord:Lcom/android/server/am/ProcessCachedOptimizerRecord;

    .line 1153
    .local v9, "opt":Lcom/android/server/am/ProcessCachedOptimizerRecord;
    invoke-virtual {v7}, Lcom/android/server/am/ProcessRecord;->isKilledByAm()Z

    move-result v10

    if-nez v10, :cond_69

    invoke-virtual {v7}, Lcom/android/server/am/ProcessRecord;->getThread()Landroid/app/IApplicationThread;

    move-result-object v10

    if-eqz v10, :cond_69

    invoke-virtual {v8}, Lcom/android/server/am/ProcessStateRecord;->getCurAdj()I

    move-result v10

    if-lt v10, v4, :cond_69

    .line 1155
    iget-object v10, v7, Lcom/android/server/am/ProcessRecord;->mServices:Lcom/android/server/am/ProcessServiceRecord;

    .line 1156
    .local v10, "psr":Lcom/android/server/am/ProcessServiceRecord;
    const/16 v11, 0x384

    .line 1158
    .local v11, "targetAdj":I
    if-eqz v9, :cond_45

    invoke-virtual {v9}, Lcom/android/server/am/ProcessCachedOptimizerRecord;->isFreezeExempt()Z

    move-result v12

    if-eqz v12, :cond_45

    .line 1160
    add-int/lit8 v11, v11, 0x0

    goto :goto_5f

    .line 1161
    :cond_45
    invoke-virtual {v8}, Lcom/android/server/am/ProcessStateRecord;->getSetAdj()I

    move-result v12

    const/16 v13, 0x384

    if-lt v12, v13, :cond_5d

    .line 1162
    invoke-virtual {v8}, Lcom/android/server/am/ProcessStateRecord;->getLastStateTime()J

    move-result-wide v12

    iget-object v14, v0, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v14, v14, Lcom/android/server/am/ActivityManagerConstants;->TIERED_CACHED_ADJ_DECAY_TIME:J

    add-long/2addr v12, v14

    cmp-long v12, v12, v5

    if-gez v12, :cond_5d

    .line 1165
    add-int/lit8 v11, v11, 0x32

    goto :goto_5f

    .line 1168
    :cond_5d
    add-int/lit8 v11, v11, 0xa

    .line 1170
    :goto_5f
    invoke-virtual {v8, v11}, Lcom/android/server/am/ProcessStateRecord;->setCurRawAdj(I)V

    .line 1171
    invoke-virtual {v10, v11}, Lcom/android/server/am/ProcessServiceRecord;->modifyRawOomAdj(I)I

    move-result v12

    invoke-virtual {v8, v12}, Lcom/android/server/am/ProcessStateRecord;->setCurAdj(I)V

    .line 1149
    .end local v7    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v8    # "state":Lcom/android/server/am/ProcessStateRecord;
    .end local v9    # "opt":Lcom/android/server/am/ProcessCachedOptimizerRecord;
    .end local v10    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .end local v11    # "targetAdj":I
    :cond_69
    add-int/lit8 v3, v3, -0x1

    goto :goto_18

    :cond_6c
    nop

    .line 1174
    .end local v3    # "i":I
    .end local v5    # "now":J
    move/from16 v17, v2

    goto/16 :goto_24d

    .line 1177
    :cond_71
    const/16 v3, 0x384

    .line 1178
    .local v3, "curCachedAdj":I
    add-int/lit8 v5, v3, 0xa

    .line 1179
    .local v5, "nextCachedAdj":I
    const/4 v6, 0x0

    .line 1180
    .local v6, "curCachedImpAdj":I
    const/16 v7, 0x389

    .line 1181
    .local v7, "curEmptyAdj":I
    add-int/lit8 v8, v7, 0xa

    .line 1183
    .local v8, "nextEmptyAdj":I
    iget-object v9, v0, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget v9, v9, Lcom/android/server/am/ActivityManagerConstants;->CUR_MAX_EMPTY_PROCESSES:I

    .line 1184
    .local v9, "emptyProcessLimit":I
    iget-object v10, v0, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget v10, v10, Lcom/android/server/am/ActivityManagerConstants;->CUR_MAX_CACHED_PROCESSES:I

    sub-int/2addr v10, v9

    .line 1190
    .local v10, "cachedProcessLimit":I
    iget v11, v0, Lcom/android/server/am/OomAdjuster;->mNumNonCachedProcs:I

    sub-int v11, v2, v11

    iget v12, v0, Lcom/android/server/am/OomAdjuster;->mNumCachedHiddenProcs:I

    sub-int/2addr v11, v12

    .line 1191
    .local v11, "numEmptyProcs":I
    if-le v11, v10, :cond_8d

    .line 1198
    move v11, v10

    .line 1200
    :cond_8d
    iget v12, v0, Lcom/android/server/am/OomAdjuster;->mNumCachedHiddenProcs:I

    const/4 v13, 0x1

    if-lez v12, :cond_99

    .line 1201
    iget v12, v0, Lcom/android/server/am/OomAdjuster;->mNumCachedHiddenProcs:I

    iget v14, v0, Lcom/android/server/am/OomAdjuster;->mNumSlots:I

    add-int/2addr v12, v14

    sub-int/2addr v12, v13

    goto :goto_9a

    :cond_99
    move v12, v13

    :goto_9a
    iget v14, v0, Lcom/android/server/am/OomAdjuster;->mNumSlots:I

    div-int/2addr v12, v14

    .line 1203
    .local v12, "cachedFactor":I
    if-ge v12, v13, :cond_a0

    const/4 v12, 0x1

    .line 1205
    :cond_a0
    iget v14, v0, Lcom/android/server/am/OomAdjuster;->mNumSlots:I

    add-int/2addr v14, v11

    sub-int/2addr v14, v13

    iget v15, v0, Lcom/android/server/am/OomAdjuster;->mNumSlots:I

    div-int/2addr v14, v15

    .line 1206
    .local v14, "emptyFactor":I
    if-ge v14, v13, :cond_aa

    const/4 v14, 0x1

    .line 1208
    :cond_aa
    const/4 v13, -0x1

    .line 1209
    .local v13, "stepCached":I
    const/4 v15, -0x1

    .line 1210
    .local v15, "stepEmpty":I
    const/16 v16, 0x0

    .line 1211
    .local v16, "lastCachedGroup":I
    const/16 v17, 0x0

    .line 1212
    .local v17, "lastCachedGroupImportance":I
    const/16 v18, 0x0

    .line 1215
    .local v18, "lastCachedGroupUid":I
    add-int/lit8 v19, v2, -0x1

    move/from16 v20, v16

    move/from16 v21, v17

    move/from16 v22, v18

    move/from16 v4, v19

    .end local v16    # "lastCachedGroup":I
    .end local v17    # "lastCachedGroupImportance":I
    .end local v18    # "lastCachedGroupUid":I
    .local v4, "i":I
    .local v20, "lastCachedGroup":I
    .local v21, "lastCachedGroupImportance":I
    .local v22, "lastCachedGroupUid":I
    :goto_bc
    if-ltz v4, :cond_23b

    .line 1216
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v0, v17

    check-cast v0, Lcom/android/server/am/ProcessRecord;

    .line 1217
    .local v0, "app":Lcom/android/server/am/ProcessRecord;
    iget-object v1, v0, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 1220
    .local v1, "state":Lcom/android/server/am/ProcessStateRecord;
    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->isKilledByAm()Z

    move-result v17

    if-nez v17, :cond_20d

    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->getThread()Landroid/app/IApplicationThread;

    move-result-object v17

    if-eqz v17, :cond_20d

    move/from16 v17, v2

    .end local v2    # "numLru":I
    .local v17, "numLru":I
    invoke-virtual {v1}, Lcom/android/server/am/ProcessStateRecord;->getCurAdj()I

    move-result v2

    move/from16 v18, v9

    const/16 v9, 0x3e9

    .end local v9    # "emptyProcessLimit":I
    .local v18, "emptyProcessLimit":I
    if-lt v2, v9, :cond_1fc

    .line 1222
    iget-object v2, v0, Lcom/android/server/am/ProcessRecord;->mServices:Lcom/android/server/am/ProcessServiceRecord;

    .line 1223
    .local v2, "psr":Lcom/android/server/am/ProcessServiceRecord;
    invoke-virtual {v1}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v16

    const-string v9, ")"

    move/from16 v23, v10

    .end local v10    # "cachedProcessLimit":I
    .local v23, "cachedProcessLimit":I
    const-string v10, " adj: "

    move/from16 v24, v11

    .end local v11    # "numEmptyProcs":I
    .local v24, "numEmptyProcs":I
    const/16 v11, 0x3e7

    packed-switch v16, :pswitch_data_24e

    .line 1276
    if-eq v7, v8, :cond_101

    .line 1277
    add-int/lit8 v15, v15, 0x1

    .line 1278
    if-lt v15, v14, :cond_101

    .line 1279
    const/4 v15, 0x0

    .line 1280
    move v7, v8

    .line 1281
    add-int/lit8 v8, v8, 0xa

    .line 1282
    if-le v8, v11, :cond_101

    .line 1283
    const/16 v8, 0x3e7

    .line 1292
    :cond_101
    invoke-virtual {v1, v7}, Lcom/android/server/am/ProcessStateRecord;->setCurRawAdj(I)V

    .line 1293
    invoke-virtual {v2, v7}, Lcom/android/server/am/ProcessServiceRecord;->modifyRawOomAdj(I)I

    move-result v11

    invoke-virtual {v1, v11}, Lcom/android/server/am/ProcessStateRecord;->setCurAdj(I)V

    .line 1294
    sget-boolean v11, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_LRU:Z

    if-eqz v11, :cond_13f

    .line 1295
    sget-object v11, Lcom/android/server/am/ActivityManagerService;->TAG_LRU:Ljava/lang/String;

    move/from16 v16, v8

    .end local v8    # "nextEmptyAdj":I
    .local v16, "nextEmptyAdj":I
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v25, v14

    .end local v14    # "emptyFactor":I
    .local v25, "emptyFactor":I
    const-string v14, "Assigning empty LRU #"

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1296
    invoke-virtual {v1}, Lcom/android/server/am/ProcessStateRecord;->getCurAdj()I

    move-result v10

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " (curEmptyAdj="

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 1295
    invoke-static {v11, v8}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_143

    .line 1294
    .end local v16    # "nextEmptyAdj":I
    .end local v25    # "emptyFactor":I
    .restart local v8    # "nextEmptyAdj":I
    .restart local v14    # "emptyFactor":I
    :cond_13f
    move/from16 v16, v8

    move/from16 v25, v14

    .line 1215
    .end local v0    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v1    # "state":Lcom/android/server/am/ProcessStateRecord;
    .end local v2    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .end local v8    # "nextEmptyAdj":I
    .end local v14    # "emptyFactor":I
    .restart local v16    # "nextEmptyAdj":I
    .restart local v25    # "emptyFactor":I
    :goto_143
    move/from16 v8, v16

    goto/16 :goto_229

    .line 1228
    .end local v16    # "nextEmptyAdj":I
    .end local v25    # "emptyFactor":I
    .restart local v0    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v1    # "state":Lcom/android/server/am/ProcessStateRecord;
    .restart local v2    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .restart local v8    # "nextEmptyAdj":I
    .restart local v14    # "emptyFactor":I
    :pswitch_147
    move/from16 v25, v14

    .end local v14    # "emptyFactor":I
    .restart local v25    # "emptyFactor":I
    const/4 v14, 0x0

    .line 1229
    .local v14, "inGroup":Z
    invoke-virtual {v2}, Lcom/android/server/am/ProcessServiceRecord;->getConnectionGroup()I

    move-result v11

    .line 1230
    .local v11, "connectionGroup":I
    if-eqz v11, :cond_18e

    .line 1231
    move/from16 v26, v7

    .end local v7    # "curEmptyAdj":I
    .local v26, "curEmptyAdj":I
    invoke-virtual {v2}, Lcom/android/server/am/ProcessServiceRecord;->getConnectionImportance()I

    move-result v7

    .line 1232
    .local v7, "connectionImportance":I
    move/from16 v27, v8

    .end local v8    # "nextEmptyAdj":I
    .local v27, "nextEmptyAdj":I
    iget v8, v0, Lcom/android/server/am/ProcessRecord;->uid:I

    move/from16 v28, v14

    move/from16 v14, v22

    .end local v22    # "lastCachedGroupUid":I
    .local v14, "lastCachedGroupUid":I
    .local v28, "inGroup":Z
    if-ne v14, v8, :cond_181

    move/from16 v8, v20

    .end local v20    # "lastCachedGroup":I
    .local v8, "lastCachedGroup":I
    if-ne v8, v11, :cond_17c

    .line 1236
    move/from16 v20, v8

    move/from16 v8, v21

    .end local v21    # "lastCachedGroupImportance":I
    .local v8, "lastCachedGroupImportance":I
    .restart local v20    # "lastCachedGroup":I
    if-le v7, v8, :cond_175

    .line 1237
    move/from16 v21, v7

    .line 1238
    .end local v8    # "lastCachedGroupImportance":I
    .restart local v21    # "lastCachedGroupImportance":I
    if-ge v3, v5, :cond_177

    const/16 v8, 0x3e7

    if-ge v3, v8, :cond_177

    .line 1240
    add-int/lit8 v6, v6, 0x1

    goto :goto_177

    .line 1236
    .end local v21    # "lastCachedGroupImportance":I
    .restart local v8    # "lastCachedGroupImportance":I
    :cond_175
    move/from16 v21, v8

    .line 1243
    .end local v8    # "lastCachedGroupImportance":I
    .restart local v21    # "lastCachedGroupImportance":I
    :cond_177
    :goto_177
    const/4 v8, 0x1

    move/from16 v22, v14

    move v14, v8

    .end local v28    # "inGroup":Z
    .local v8, "inGroup":Z
    goto :goto_19a

    .line 1232
    .end local v20    # "lastCachedGroup":I
    .local v8, "lastCachedGroup":I
    .restart local v28    # "inGroup":Z
    :cond_17c
    move/from16 v20, v8

    move/from16 v8, v21

    .end local v21    # "lastCachedGroupImportance":I
    .local v8, "lastCachedGroupImportance":I
    .restart local v20    # "lastCachedGroup":I
    goto :goto_183

    .end local v8    # "lastCachedGroupImportance":I
    .restart local v21    # "lastCachedGroupImportance":I
    :cond_181
    move/from16 v8, v21

    .line 1245
    .end local v21    # "lastCachedGroupImportance":I
    .restart local v8    # "lastCachedGroupImportance":I
    :goto_183
    iget v14, v0, Lcom/android/server/am/ProcessRecord;->uid:I

    .line 1246
    move/from16 v20, v11

    .line 1247
    move/from16 v21, v7

    move/from16 v22, v14

    move/from16 v14, v28

    .end local v8    # "lastCachedGroupImportance":I
    .restart local v21    # "lastCachedGroupImportance":I
    goto :goto_19a

    .line 1230
    .end local v26    # "curEmptyAdj":I
    .end local v27    # "nextEmptyAdj":I
    .end local v28    # "inGroup":Z
    .local v7, "curEmptyAdj":I
    .local v8, "nextEmptyAdj":I
    .local v14, "inGroup":Z
    .restart local v22    # "lastCachedGroupUid":I
    :cond_18e
    move/from16 v26, v7

    move/from16 v27, v8

    move/from16 v28, v14

    move/from16 v8, v21

    move/from16 v14, v22

    .end local v7    # "curEmptyAdj":I
    .end local v21    # "lastCachedGroupImportance":I
    .end local v22    # "lastCachedGroupUid":I
    .local v8, "lastCachedGroupImportance":I
    .local v14, "lastCachedGroupUid":I
    .restart local v26    # "curEmptyAdj":I
    .restart local v27    # "nextEmptyAdj":I
    .restart local v28    # "inGroup":Z
    move/from16 v14, v28

    .line 1250
    .end local v8    # "lastCachedGroupImportance":I
    .end local v28    # "inGroup":Z
    .local v14, "inGroup":Z
    .restart local v21    # "lastCachedGroupImportance":I
    .restart local v22    # "lastCachedGroupUid":I
    :goto_19a
    if-nez v14, :cond_1ad

    if-eq v3, v5, :cond_1ad

    .line 1251
    add-int/lit8 v13, v13, 0x1

    .line 1252
    const/4 v6, 0x0

    .line 1253
    if-lt v13, v12, :cond_1ad

    .line 1254
    const/4 v13, 0x0

    .line 1255
    move v3, v5

    .line 1256
    add-int/lit8 v5, v5, 0xa

    .line 1257
    const/16 v7, 0x3e7

    if-le v5, v7, :cond_1ad

    .line 1258
    const/16 v5, 0x3e7

    .line 1265
    :cond_1ad
    add-int v7, v3, v6

    invoke-virtual {v1, v7}, Lcom/android/server/am/ProcessStateRecord;->setCurRawAdj(I)V

    .line 1266
    add-int v7, v3, v6

    invoke-virtual {v2, v7}, Lcom/android/server/am/ProcessServiceRecord;->modifyRawOomAdj(I)I

    move-result v7

    invoke-virtual {v1, v7}, Lcom/android/server/am/ProcessStateRecord;->setCurAdj(I)V

    .line 1267
    sget-boolean v7, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_LRU:Z

    if-eqz v7, :cond_1f5

    .line 1268
    sget-object v7, Lcom/android/server/am/ActivityManagerService;->TAG_LRU:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v0

    .end local v0    # "app":Lcom/android/server/am/ProcessRecord;
    .local v16, "app":Lcom/android/server/am/ProcessRecord;
    const-string v0, "Assigning activity LRU #"

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1269
    invoke-virtual {v1}, Lcom/android/server/am/ProcessStateRecord;->getCurAdj()I

    move-result v0

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " (curCachedAdj="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " curCachedImpAdj="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1268
    invoke-static {v7, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1f7

    .line 1267
    .end local v16    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v0    # "app":Lcom/android/server/am/ProcessRecord;
    :cond_1f5
    move-object/from16 v16, v0

    .line 1215
    .end local v0    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v1    # "state":Lcom/android/server/am/ProcessStateRecord;
    .end local v2    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .end local v11    # "connectionGroup":I
    .end local v14    # "inGroup":Z
    :goto_1f7
    move/from16 v7, v26

    move/from16 v8, v27

    goto :goto_229

    .line 1220
    .end local v23    # "cachedProcessLimit":I
    .end local v24    # "numEmptyProcs":I
    .end local v25    # "emptyFactor":I
    .end local v26    # "curEmptyAdj":I
    .end local v27    # "nextEmptyAdj":I
    .restart local v0    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v1    # "state":Lcom/android/server/am/ProcessStateRecord;
    .restart local v7    # "curEmptyAdj":I
    .local v8, "nextEmptyAdj":I
    .restart local v10    # "cachedProcessLimit":I
    .local v11, "numEmptyProcs":I
    .local v14, "emptyFactor":I
    :cond_1fc
    move-object/from16 v16, v0

    move/from16 v26, v7

    move/from16 v27, v8

    move/from16 v23, v10

    move/from16 v24, v11

    move/from16 v25, v14

    move/from16 v8, v21

    move/from16 v14, v22

    .end local v0    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v7    # "curEmptyAdj":I
    .end local v10    # "cachedProcessLimit":I
    .end local v11    # "numEmptyProcs":I
    .end local v21    # "lastCachedGroupImportance":I
    .end local v22    # "lastCachedGroupUid":I
    .local v8, "lastCachedGroupImportance":I
    .local v14, "lastCachedGroupUid":I
    .restart local v16    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v23    # "cachedProcessLimit":I
    .restart local v24    # "numEmptyProcs":I
    .restart local v25    # "emptyFactor":I
    .restart local v26    # "curEmptyAdj":I
    .restart local v27    # "nextEmptyAdj":I
    goto :goto_221

    .end local v16    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v17    # "numLru":I
    .end local v18    # "emptyProcessLimit":I
    .end local v23    # "cachedProcessLimit":I
    .end local v24    # "numEmptyProcs":I
    .end local v25    # "emptyFactor":I
    .end local v26    # "curEmptyAdj":I
    .end local v27    # "nextEmptyAdj":I
    .restart local v0    # "app":Lcom/android/server/am/ProcessRecord;
    .local v2, "numLru":I
    .restart local v7    # "curEmptyAdj":I
    .local v8, "nextEmptyAdj":I
    .restart local v9    # "emptyProcessLimit":I
    .restart local v10    # "cachedProcessLimit":I
    .restart local v11    # "numEmptyProcs":I
    .local v14, "emptyFactor":I
    .restart local v21    # "lastCachedGroupImportance":I
    .restart local v22    # "lastCachedGroupUid":I
    :cond_20d
    move-object/from16 v16, v0

    move/from16 v17, v2

    move/from16 v26, v7

    move/from16 v27, v8

    move/from16 v18, v9

    move/from16 v23, v10

    move/from16 v24, v11

    move/from16 v25, v14

    move/from16 v8, v21

    move/from16 v14, v22

    .line 1215
    .end local v0    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v1    # "state":Lcom/android/server/am/ProcessStateRecord;
    .end local v2    # "numLru":I
    .end local v7    # "curEmptyAdj":I
    .end local v9    # "emptyProcessLimit":I
    .end local v10    # "cachedProcessLimit":I
    .end local v11    # "numEmptyProcs":I
    .end local v21    # "lastCachedGroupImportance":I
    .end local v22    # "lastCachedGroupUid":I
    .local v8, "lastCachedGroupImportance":I
    .local v14, "lastCachedGroupUid":I
    .restart local v17    # "numLru":I
    .restart local v18    # "emptyProcessLimit":I
    .restart local v23    # "cachedProcessLimit":I
    .restart local v24    # "numEmptyProcs":I
    .restart local v25    # "emptyFactor":I
    .restart local v26    # "curEmptyAdj":I
    .restart local v27    # "nextEmptyAdj":I
    :goto_221
    move/from16 v21, v8

    move/from16 v22, v14

    move/from16 v7, v26

    move/from16 v8, v27

    .end local v14    # "lastCachedGroupUid":I
    .end local v26    # "curEmptyAdj":I
    .end local v27    # "nextEmptyAdj":I
    .restart local v7    # "curEmptyAdj":I
    .local v8, "nextEmptyAdj":I
    .restart local v21    # "lastCachedGroupImportance":I
    .restart local v22    # "lastCachedGroupUid":I
    :goto_229
    add-int/lit8 v4, v4, -0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v17

    move/from16 v9, v18

    move/from16 v10, v23

    move/from16 v11, v24

    move/from16 v14, v25

    goto/16 :goto_bc

    .end local v17    # "numLru":I
    .end local v18    # "emptyProcessLimit":I
    .end local v23    # "cachedProcessLimit":I
    .end local v24    # "numEmptyProcs":I
    .end local v25    # "emptyFactor":I
    .restart local v2    # "numLru":I
    .restart local v9    # "emptyProcessLimit":I
    .restart local v10    # "cachedProcessLimit":I
    .restart local v11    # "numEmptyProcs":I
    .local v14, "emptyFactor":I
    :cond_23b
    move/from16 v17, v2

    move/from16 v26, v7

    move/from16 v27, v8

    move/from16 v18, v9

    move/from16 v23, v10

    move/from16 v24, v11

    move/from16 v25, v14

    move/from16 v8, v21

    move/from16 v14, v22

    .line 1305
    .end local v2    # "numLru":I
    .end local v3    # "curCachedAdj":I
    .end local v4    # "i":I
    .end local v5    # "nextCachedAdj":I
    .end local v6    # "curCachedImpAdj":I
    .end local v7    # "curEmptyAdj":I
    .end local v8    # "nextEmptyAdj":I
    .end local v9    # "emptyProcessLimit":I
    .end local v10    # "cachedProcessLimit":I
    .end local v11    # "numEmptyProcs":I
    .end local v12    # "cachedFactor":I
    .end local v13    # "stepCached":I
    .end local v14    # "emptyFactor":I
    .end local v15    # "stepEmpty":I
    .end local v20    # "lastCachedGroup":I
    .end local v21    # "lastCachedGroupImportance":I
    .end local v22    # "lastCachedGroupUid":I
    .restart local v17    # "numLru":I
    :goto_24d
    return-void

    :pswitch_data_24e
    .packed-switch 0x10
        :pswitch_147
        :pswitch_147
        :pswitch_147
    .end packed-switch
.end method

.method protected collectReachableProcessesLocked(Landroid/util/ArraySet;Ljava/util/ArrayList;Lcom/android/server/am/ActiveUids;)Z
    .registers 25
    .param p3, "uids"    # Lcom/android/server/am/ActiveUids;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/ArraySet<",
            "Lcom/android/server/am/ProcessRecord;",
            ">;",
            "Ljava/util/ArrayList<",
            "Lcom/android/server/am/ProcessRecord;",
            ">;",
            "Lcom/android/server/am/ActiveUids;",
            ")Z"
        }
    .end annotation

    .line 724
    .local p1, "apps":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/am/ProcessRecord;>;"
    .local p2, "processes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    iget-object v2, v0, Lcom/android/server/am/OomAdjuster;->mTmpQueue:Ljava/util/ArrayDeque;

    .line 725
    .local v2, "queue":Ljava/util/ArrayDeque;, "Ljava/util/ArrayDeque<Lcom/android/server/am/ProcessRecord;>;"
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->clear()V

    .line 726
    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->clear()V

    .line 727
    const/4 v3, 0x0

    .local v3, "i":I
    invoke-virtual/range {p1 .. p1}, Landroid/util/ArraySet;->size()I

    move-result v4

    .local v4, "size":I
    :goto_11
    const/4 v5, 0x1

    if-ge v3, v4, :cond_27

    .line 728
    move-object/from16 v6, p1

    invoke-virtual {v6, v3}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/am/ProcessRecord;

    .line 729
    .local v7, "app":Lcom/android/server/am/ProcessRecord;
    iget-object v8, v7, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v8, v5}, Lcom/android/server/am/ProcessStateRecord;->setReachable(Z)V

    .line 730
    invoke-virtual {v2, v7}, Ljava/util/ArrayDeque;->offer(Ljava/lang/Object;)Z

    .line 727
    .end local v7    # "app":Lcom/android/server/am/ProcessRecord;
    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    :cond_27
    move-object/from16 v6, p1

    .line 733
    .end local v3    # "i":I
    .end local v4    # "size":I
    invoke-virtual/range {p3 .. p3}, Lcom/android/server/am/ActiveUids;->clear()V

    .line 736
    const/4 v3, 0x0

    .line 738
    .local v3, "containsCycle":Z
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/am/ProcessRecord;

    .local v4, "pr":Lcom/android/server/am/ProcessRecord;
    :goto_33
    if-eqz v4, :cond_1e9

    .line 739
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 740
    invoke-virtual {v4}, Lcom/android/server/am/ProcessRecord;->getUidRecord()Lcom/android/server/am/UidRecord;

    move-result-object v8

    .line 741
    .local v8, "uidRec":Lcom/android/server/am/UidRecord;
    if-eqz v8, :cond_48

    .line 742
    invoke-virtual {v8}, Lcom/android/server/am/UidRecord;->getUid()I

    move-result v9

    move-object/from16 v10, p3

    invoke-virtual {v10, v9, v8}, Lcom/android/server/am/ActiveUids;->put(ILcom/android/server/am/UidRecord;)V

    goto :goto_4a

    .line 741
    :cond_48
    move-object/from16 v10, p3

    .line 744
    :goto_4a
    iget-object v9, v4, Lcom/android/server/am/ProcessRecord;->mServices:Lcom/android/server/am/ProcessServiceRecord;

    .line 745
    .local v9, "psr":Lcom/android/server/am/ProcessServiceRecord;
    invoke-virtual {v9}, Lcom/android/server/am/ProcessServiceRecord;->numberOfConnections()I

    move-result v11

    sub-int/2addr v11, v5

    .local v11, "i":I
    :goto_51
    const/16 v12, -0x384

    if-ltz v11, :cond_b1

    .line 746
    invoke-virtual {v9, v11}, Lcom/android/server/am/ProcessServiceRecord;->getConnectionAt(I)Lcom/android/server/am/ConnectionRecord;

    move-result-object v13

    .line 747
    .local v13, "cr":Lcom/android/server/am/ConnectionRecord;
    const/4 v14, 0x2

    invoke-virtual {v13, v14}, Lcom/android/server/am/ConnectionRecord;->hasFlag(I)Z

    move-result v14

    if-eqz v14, :cond_67

    .line 748
    iget-object v14, v13, Lcom/android/server/am/ConnectionRecord;->binding:Lcom/android/server/am/AppBindRecord;

    iget-object v14, v14, Lcom/android/server/am/AppBindRecord;->service:Lcom/android/server/am/ServiceRecord;

    iget-object v14, v14, Lcom/android/server/am/ServiceRecord;->isolationHostProc:Lcom/android/server/am/ProcessRecord;

    goto :goto_6d

    :cond_67
    iget-object v14, v13, Lcom/android/server/am/ConnectionRecord;->binding:Lcom/android/server/am/AppBindRecord;

    iget-object v14, v14, Lcom/android/server/am/AppBindRecord;->service:Lcom/android/server/am/ServiceRecord;

    iget-object v14, v14, Lcom/android/server/am/ServiceRecord;->app:Lcom/android/server/am/ProcessRecord;

    .line 749
    .local v14, "service":Lcom/android/server/am/ProcessRecord;
    :goto_6d
    if-eqz v14, :cond_ae

    if-eq v14, v4, :cond_ae

    iget-object v15, v14, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 750
    invoke-virtual {v15}, Lcom/android/server/am/ProcessStateRecord;->getMaxAdj()I

    move-result v15

    nop

    if-lt v15, v12, :cond_83

    iget-object v12, v14, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 751
    invoke-virtual {v12}, Lcom/android/server/am/ProcessStateRecord;->getMaxAdj()I

    move-result v12

    if-gez v12, :cond_83

    .line 752
    goto :goto_ae

    .line 754
    :cond_83
    iget-object v12, v14, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v12}, Lcom/android/server/am/ProcessStateRecord;->isReachable()Z

    move-result v12

    or-int/2addr v3, v12

    .line 755
    iget-object v12, v14, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v12}, Lcom/android/server/am/ProcessStateRecord;->isReachable()Z

    move-result v12

    if-eqz v12, :cond_93

    .line 756
    goto :goto_ae

    .line 758
    :cond_93
    const/16 v12, 0x20

    invoke-virtual {v13, v12}, Lcom/android/server/am/ConnectionRecord;->hasFlag(I)Z

    move-result v12

    nop

    if-eqz v12, :cond_a6

    .line 759
    const v12, 0x8000080

    invoke-virtual {v13, v12}, Lcom/android/server/am/ConnectionRecord;->notHasFlag(I)Z

    move-result v12

    if-eqz v12, :cond_a6

    .line 761
    goto :goto_ae

    .line 763
    :cond_a6
    invoke-virtual {v2, v14}, Ljava/util/ArrayDeque;->offer(Ljava/lang/Object;)Z

    .line 764
    iget-object v12, v14, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v12, v5}, Lcom/android/server/am/ProcessStateRecord;->setReachable(Z)V

    .line 745
    .end local v13    # "cr":Lcom/android/server/am/ConnectionRecord;
    .end local v14    # "service":Lcom/android/server/am/ProcessRecord;
    :cond_ae
    :goto_ae
    add-int/lit8 v11, v11, -0x1

    goto :goto_51

    :cond_b1
    nop

    .line 766
    .end local v11    # "i":I
    iget-object v11, v4, Lcom/android/server/am/ProcessRecord;->mProviders:Lcom/android/server/am/ProcessProviderRecord;

    .line 767
    .local v11, "ppr":Lcom/android/server/am/ProcessProviderRecord;
    invoke-virtual {v11}, Lcom/android/server/am/ProcessProviderRecord;->numberOfProviderConnections()I

    move-result v13

    sub-int/2addr v13, v5

    .local v13, "i":I
    :goto_b9
    if-ltz v13, :cond_f4

    .line 768
    invoke-virtual {v11, v13}, Lcom/android/server/am/ProcessProviderRecord;->getProviderConnectionAt(I)Lcom/android/server/am/ContentProviderConnection;

    move-result-object v14

    .line 769
    .local v14, "cpc":Lcom/android/server/am/ContentProviderConnection;
    iget-object v15, v14, Lcom/android/server/am/ContentProviderConnection;->provider:Lcom/android/server/am/ContentProviderRecord;

    iget-object v15, v15, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;

    .line 770
    .local v15, "provider":Lcom/android/server/am/ProcessRecord;
    if-eqz v15, :cond_f1

    if-eq v15, v4, :cond_f1

    iget-object v7, v15, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 771
    invoke-virtual {v7}, Lcom/android/server/am/ProcessStateRecord;->getMaxAdj()I

    move-result v7

    nop

    if-lt v7, v12, :cond_d9

    iget-object v7, v15, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 772
    invoke-virtual {v7}, Lcom/android/server/am/ProcessStateRecord;->getMaxAdj()I

    move-result v7

    if-gez v7, :cond_d9

    .line 773
    goto :goto_f1

    .line 775
    :cond_d9
    iget-object v7, v15, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v7}, Lcom/android/server/am/ProcessStateRecord;->isReachable()Z

    move-result v7

    or-int/2addr v3, v7

    .line 776
    iget-object v7, v15, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v7}, Lcom/android/server/am/ProcessStateRecord;->isReachable()Z

    move-result v7

    if-eqz v7, :cond_e9

    .line 777
    goto :goto_f1

    .line 779
    :cond_e9
    invoke-virtual {v2, v15}, Ljava/util/ArrayDeque;->offer(Ljava/lang/Object;)Z

    .line 780
    iget-object v7, v15, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v7, v5}, Lcom/android/server/am/ProcessStateRecord;->setReachable(Z)V

    .line 767
    .end local v14    # "cpc":Lcom/android/server/am/ContentProviderConnection;
    .end local v15    # "provider":Lcom/android/server/am/ProcessRecord;
    :cond_f1
    :goto_f1
    add-int/lit8 v13, v13, -0x1

    goto :goto_b9

    :cond_f4
    nop

    .line 784
    .end local v13    # "i":I
    iget-object v7, v0, Lcom/android/server/am/OomAdjuster;->mProcessList:Lcom/android/server/am/ProcessList;

    iget v13, v4, Lcom/android/server/am/ProcessRecord;->uid:I

    .line 785
    invoke-virtual {v7, v13}, Lcom/android/server/am/ProcessList;->getSdkSandboxProcessesForAppLocked(I)Ljava/util/List;

    move-result-object v7

    .line 786
    .local v7, "sdkSandboxes":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/am/ProcessRecord;>;"
    if-eqz v7, :cond_104

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v13

    goto :goto_105

    :cond_104
    const/4 v13, 0x0

    .line 787
    .local v13, "numSdkSandboxes":I
    :goto_105
    add-int/lit8 v14, v13, -0x1

    .local v14, "i":I
    :goto_107
    if-ltz v14, :cond_12c

    .line 788
    invoke-interface {v7, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/android/server/am/ProcessRecord;

    .line 789
    .local v15, "sdkSandbox":Lcom/android/server/am/ProcessRecord;
    iget-object v12, v15, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v12}, Lcom/android/server/am/ProcessStateRecord;->isReachable()Z

    move-result v12

    or-int/2addr v3, v12

    .line 790
    iget-object v12, v15, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v12}, Lcom/android/server/am/ProcessStateRecord;->isReachable()Z

    move-result v12

    if-eqz v12, :cond_11f

    .line 791
    goto :goto_127

    .line 793
    :cond_11f
    invoke-virtual {v2, v15}, Ljava/util/ArrayDeque;->offer(Ljava/lang/Object;)Z

    .line 794
    iget-object v12, v15, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v12, v5}, Lcom/android/server/am/ProcessStateRecord;->setReachable(Z)V

    .line 787
    .end local v15    # "sdkSandbox":Lcom/android/server/am/ProcessRecord;
    :goto_127
    add-int/lit8 v14, v14, -0x1

    const/16 v12, -0x384

    goto :goto_107

    :cond_12c
    nop

    .line 797
    .end local v14    # "i":I
    iget-boolean v12, v4, Lcom/android/server/am/ProcessRecord;->isSdkSandbox:Z

    if-eqz v12, :cond_1d4

    .line 798
    invoke-virtual {v9}, Lcom/android/server/am/ProcessServiceRecord;->numberOfRunningServices()I

    move-result v12

    sub-int/2addr v12, v5

    .local v12, "is":I
    :goto_136
    if-ltz v12, :cond_1ce

    .line 799
    invoke-virtual {v9, v12}, Lcom/android/server/am/ProcessServiceRecord;->getRunningServiceAt(I)Lcom/android/server/am/ServiceRecord;

    move-result-object v14

    .line 800
    .local v14, "s":Lcom/android/server/am/ServiceRecord;
    nop

    .line 801
    invoke-virtual {v14}, Lcom/android/server/am/ServiceRecord;->getConnections()Landroid/util/ArrayMap;

    move-result-object v15

    .line 802
    .local v15, "serviceConnections":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;>;"
    invoke-virtual {v15}, Landroid/util/ArrayMap;->size()I

    move-result v16

    add-int/lit8 v16, v16, -0x1

    move/from16 v5, v16

    .local v5, "conni":I
    :goto_149
    if-ltz v5, :cond_1be

    .line 803
    invoke-virtual {v15, v5}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v0, v16

    check-cast v0, Ljava/util/ArrayList;

    .line 804
    .local v0, "clist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;"
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v16

    const/16 v17, 0x1

    add-int/lit8 v16, v16, -0x1

    move/from16 v18, v3

    move/from16 v3, v16

    .local v3, "i":I
    .local v18, "containsCycle":Z
    :goto_15f
    if-ltz v3, :cond_1ae

    .line 805
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v19, v0

    .end local v0    # "clist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;"
    .local v19, "clist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;"
    move-object/from16 v0, v16

    check-cast v0, Lcom/android/server/am/ConnectionRecord;

    .line 806
    .local v0, "cr":Lcom/android/server/am/ConnectionRecord;
    iget-object v6, v0, Lcom/android/server/am/ConnectionRecord;->binding:Lcom/android/server/am/AppBindRecord;

    iget-object v6, v6, Lcom/android/server/am/AppBindRecord;->attributedClient:Lcom/android/server/am/ProcessRecord;

    .line 807
    .local v6, "attributedApp":Lcom/android/server/am/ProcessRecord;
    if-eqz v6, :cond_1a0

    if-eq v6, v4, :cond_1a0

    move-object/from16 v16, v0

    .end local v0    # "cr":Lcom/android/server/am/ConnectionRecord;
    .local v16, "cr":Lcom/android/server/am/ConnectionRecord;
    iget-object v0, v6, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 808
    invoke-virtual {v0}, Lcom/android/server/am/ProcessStateRecord;->getMaxAdj()I

    move-result v0

    move-object/from16 v20, v4

    const/16 v4, -0x384

    .end local v4    # "pr":Lcom/android/server/am/ProcessRecord;
    .local v20, "pr":Lcom/android/server/am/ProcessRecord;
    nop

    if-lt v0, v4, :cond_18c

    iget-object v0, v6, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 809
    invoke-virtual {v0}, Lcom/android/server/am/ProcessStateRecord;->getMaxAdj()I

    move-result v0

    if-gez v0, :cond_18c

    .line 810
    const/4 v4, 0x1

    goto :goto_1a5

    .line 812
    :cond_18c
    iget-object v0, v6, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessStateRecord;->isReachable()Z

    move-result v0

    if-eqz v0, :cond_196

    .line 813
    const/4 v4, 0x1

    goto :goto_1a5

    .line 815
    :cond_196
    invoke-virtual {v2, v6}, Ljava/util/ArrayDeque;->offer(Ljava/lang/Object;)Z

    .line 816
    iget-object v0, v6, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Lcom/android/server/am/ProcessStateRecord;->setReachable(Z)V

    goto :goto_1a5

    .line 807
    .end local v16    # "cr":Lcom/android/server/am/ConnectionRecord;
    .end local v20    # "pr":Lcom/android/server/am/ProcessRecord;
    .restart local v0    # "cr":Lcom/android/server/am/ConnectionRecord;
    .restart local v4    # "pr":Lcom/android/server/am/ProcessRecord;
    :cond_1a0
    move-object/from16 v16, v0

    move-object/from16 v20, v4

    const/4 v4, 0x1

    .line 804
    .end local v0    # "cr":Lcom/android/server/am/ConnectionRecord;
    .end local v4    # "pr":Lcom/android/server/am/ProcessRecord;
    .end local v6    # "attributedApp":Lcom/android/server/am/ProcessRecord;
    .restart local v20    # "pr":Lcom/android/server/am/ProcessRecord;
    :goto_1a5
    add-int/lit8 v3, v3, -0x1

    move-object/from16 v6, p1

    move-object/from16 v0, v19

    move-object/from16 v4, v20

    goto :goto_15f

    .end local v19    # "clist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;"
    .end local v20    # "pr":Lcom/android/server/am/ProcessRecord;
    .local v0, "clist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;"
    .restart local v4    # "pr":Lcom/android/server/am/ProcessRecord;
    :cond_1ae
    move-object/from16 v19, v0

    move-object/from16 v20, v4

    const/4 v4, 0x1

    .line 802
    .end local v0    # "clist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;"
    .end local v3    # "i":I
    .end local v4    # "pr":Lcom/android/server/am/ProcessRecord;
    .restart local v20    # "pr":Lcom/android/server/am/ProcessRecord;
    add-int/lit8 v5, v5, -0x1

    move-object/from16 v0, p0

    move-object/from16 v6, p1

    move/from16 v3, v18

    move-object/from16 v4, v20

    goto :goto_149

    .end local v18    # "containsCycle":Z
    .end local v20    # "pr":Lcom/android/server/am/ProcessRecord;
    .local v3, "containsCycle":Z
    .restart local v4    # "pr":Lcom/android/server/am/ProcessRecord;
    :cond_1be
    move/from16 v18, v3

    move-object/from16 v20, v4

    const/4 v4, 0x1

    .line 798
    .end local v3    # "containsCycle":Z
    .end local v4    # "pr":Lcom/android/server/am/ProcessRecord;
    .end local v5    # "conni":I
    .end local v14    # "s":Lcom/android/server/am/ServiceRecord;
    .end local v15    # "serviceConnections":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;>;"
    .restart local v18    # "containsCycle":Z
    .restart local v20    # "pr":Lcom/android/server/am/ProcessRecord;
    add-int/lit8 v12, v12, -0x1

    move-object/from16 v0, p0

    move-object/from16 v6, p1

    move v5, v4

    move-object/from16 v4, v20

    goto/16 :goto_136

    .end local v18    # "containsCycle":Z
    .end local v20    # "pr":Lcom/android/server/am/ProcessRecord;
    .restart local v3    # "containsCycle":Z
    .restart local v4    # "pr":Lcom/android/server/am/ProcessRecord;
    :cond_1ce
    move/from16 v18, v3

    move-object/from16 v20, v4

    move v4, v5

    .end local v3    # "containsCycle":Z
    .end local v4    # "pr":Lcom/android/server/am/ProcessRecord;
    .restart local v18    # "containsCycle":Z
    .restart local v20    # "pr":Lcom/android/server/am/ProcessRecord;
    goto :goto_1d9

    .line 797
    .end local v12    # "is":I
    .end local v18    # "containsCycle":Z
    .end local v20    # "pr":Lcom/android/server/am/ProcessRecord;
    .restart local v3    # "containsCycle":Z
    .restart local v4    # "pr":Lcom/android/server/am/ProcessRecord;
    :cond_1d4
    move/from16 v18, v3

    move-object/from16 v20, v4

    move v4, v5

    .line 738
    .end local v3    # "containsCycle":Z
    .end local v4    # "pr":Lcom/android/server/am/ProcessRecord;
    .end local v7    # "sdkSandboxes":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/am/ProcessRecord;>;"
    .end local v8    # "uidRec":Lcom/android/server/am/UidRecord;
    .end local v9    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .end local v11    # "ppr":Lcom/android/server/am/ProcessProviderRecord;
    .end local v13    # "numSdkSandboxes":I
    .restart local v18    # "containsCycle":Z
    .restart local v20    # "pr":Lcom/android/server/am/ProcessRecord;
    :goto_1d9
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/am/ProcessRecord;

    move-object/from16 v6, p1

    move v5, v4

    move/from16 v3, v18

    move-object v4, v0

    move-object/from16 v0, p0

    .end local v20    # "pr":Lcom/android/server/am/ProcessRecord;
    .local v0, "pr":Lcom/android/server/am/ProcessRecord;
    goto/16 :goto_33

    .end local v0    # "pr":Lcom/android/server/am/ProcessRecord;
    .end local v18    # "containsCycle":Z
    .restart local v3    # "containsCycle":Z
    .restart local v4    # "pr":Lcom/android/server/am/ProcessRecord;
    :cond_1e9
    move-object/from16 v10, p3

    move-object/from16 v20, v4

    .line 823
    .end local v4    # "pr":Lcom/android/server/am/ProcessRecord;
    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 824
    .local v0, "size":I
    if-lez v0, :cond_21a

    .line 826
    const/4 v4, 0x0

    .local v4, "l":I
    add-int/lit8 v5, v0, -0x1

    .local v5, "r":I
    :goto_1f6
    if-ge v4, v5, :cond_21a

    .line 827
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/am/ProcessRecord;

    .line 828
    .local v6, "t":Lcom/android/server/am/ProcessRecord;
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/am/ProcessRecord;

    .line 829
    .local v7, "u":Lcom/android/server/am/ProcessRecord;
    iget-object v8, v6, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Lcom/android/server/am/ProcessStateRecord;->setReachable(Z)V

    .line 830
    iget-object v8, v7, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v8, v9}, Lcom/android/server/am/ProcessStateRecord;->setReachable(Z)V

    .line 831
    invoke-virtual {v1, v4, v7}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 832
    invoke-virtual {v1, v5, v6}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 826
    .end local v6    # "t":Lcom/android/server/am/ProcessRecord;
    .end local v7    # "u":Lcom/android/server/am/ProcessRecord;
    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v5, v5, -0x1

    goto :goto_1f6

    .line 836
    .end local v4    # "l":I
    .end local v5    # "r":I
    :cond_21a
    return v3
.end method

.method protected computeOomAdjLSP(Lcom/android/server/am/ProcessRecord;ILcom/android/server/am/ProcessRecord;ZJZZIZ)Z
    .registers 59
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "cachedAdj"    # I
    .param p3, "topApp"    # Lcom/android/server/am/ProcessRecord;
    .param p4, "doingAll"    # Z
    .param p5, "now"    # J
    .param p7, "cycleReEval"    # Z
    .param p8, "computeClients"    # Z
    .param p9, "oomAdjReason"    # I
    .param p10, "couldRecurse"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 1810
    move-object/from16 v14, p0

    move-object/from16 v15, p1

    move-object/from16 v13, p3

    move-wide/from16 v11, p5

    iget-object v10, v15, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 1811
    .local v10, "state":Lcom/android/server/am/ProcessStateRecord;
    const/4 v9, 0x1

    const/4 v8, 0x0

    if-eqz p10, :cond_2a

    .line 1812
    iget v0, v14, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getAdjSeq()I

    move-result v1

    if-ne v0, v1, :cond_2a

    .line 1813
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getAdjSeq()I

    move-result v0

    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getCompletedAdjSeq()I

    move-result v1

    if-ne v0, v1, :cond_21

    .line 1815
    return v8

    .line 1819
    :cond_21
    invoke-virtual {v10, v9}, Lcom/android/server/am/ProcessStateRecord;->setContainsCycle(Z)V

    .line 1820
    iget-object v0, v14, Lcom/android/server/am/OomAdjuster;->mProcessesInCycle:Landroid/util/ArraySet;

    invoke-virtual {v0, v15}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 1822
    return v8

    .line 1827
    :cond_2a
    invoke-virtual/range {p0 .. p1}, Lcom/android/server/am/OomAdjuster;->getInitialAdj(Lcom/android/server/am/ProcessRecord;)I

    move-result v7

    .line 1828
    .local v7, "prevAppAdj":I
    invoke-virtual/range {p0 .. p1}, Lcom/android/server/am/OomAdjuster;->getInitialProcState(Lcom/android/server/am/ProcessRecord;)I

    move-result v6

    .line 1829
    .local v6, "prevProcState":I
    invoke-virtual/range {p0 .. p1}, Lcom/android/server/am/OomAdjuster;->getInitialCapability(Lcom/android/server/am/ProcessRecord;)I

    move-result v5

    .line 1833
    .local v5, "prevCapability":I
    iget-object v0, v15, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    const-wide v1, 0x7fffffffffffffffL

    invoke-virtual {v0, v1, v2}, Lcom/android/server/am/ProcessStateRecord;->setFollowupUpdateUptimeMs(J)V

    .line 1835
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getThread()Landroid/app/IApplicationThread;

    move-result-object v0

    const/16 v4, 0x13

    if-nez v0, :cond_69

    .line 1836
    iget v0, v14, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    invoke-virtual {v10, v0}, Lcom/android/server/am/ProcessStateRecord;->setAdjSeq(I)V

    .line 1837
    invoke-virtual {v10, v8}, Lcom/android/server/am/ProcessStateRecord;->setCurrentSchedulingGroup(I)V

    .line 1838
    invoke-virtual {v10, v4}, Lcom/android/server/am/ProcessStateRecord;->setCurProcState(I)V

    .line 1839
    invoke-virtual {v10, v4}, Lcom/android/server/am/ProcessStateRecord;->setCurRawProcState(I)V

    .line 1840
    const/16 v0, 0x3e7

    invoke-virtual {v10, v0}, Lcom/android/server/am/ProcessStateRecord;->setCurAdj(I)V

    .line 1841
    invoke-virtual {v10, v0}, Lcom/android/server/am/ProcessStateRecord;->setCurRawAdj(I)V

    .line 1842
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getAdjSeq()I

    move-result v0

    invoke-virtual {v10, v0}, Lcom/android/server/am/ProcessStateRecord;->setCompletedAdjSeq(I)V

    .line 1843
    invoke-virtual {v10, v8}, Lcom/android/server/am/ProcessStateRecord;->setCurCapability(I)V

    .line 1844
    return v8

    .line 1847
    :cond_69
    invoke-virtual {v10, v8}, Lcom/android/server/am/ProcessStateRecord;->setAdjTypeCode(I)V

    .line 1848
    const/4 v0, 0x0

    invoke-virtual {v10, v0}, Lcom/android/server/am/ProcessStateRecord;->setAdjSource(Ljava/lang/Object;)V

    .line 1849
    invoke-virtual {v10, v0}, Lcom/android/server/am/ProcessStateRecord;->setAdjTarget(Ljava/lang/Object;)V

    .line 1850
    if-eqz p10, :cond_77

    if-nez p7, :cond_8e

    .line 1852
    :cond_77
    invoke-virtual {v10, v8}, Lcom/android/server/am/ProcessStateRecord;->setNoKillOnBgRestrictedAndIdle(Z)V

    .line 1854
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getUidRecord()Lcom/android/server/am/UidRecord;

    move-result-object v0

    .line 1855
    .local v0, "uidRec":Lcom/android/server/am/UidRecord;
    iget-object v1, v15, Lcom/android/server/am/ProcessRecord;->mOptRecord:Lcom/android/server/am/ProcessCachedOptimizerRecord;

    if-eqz v0, :cond_8a

    invoke-virtual {v0}, Lcom/android/server/am/UidRecord;->isCurAllowListed()Z

    move-result v2

    if-eqz v2, :cond_8a

    move v2, v9

    goto :goto_8b

    :cond_8a
    move v2, v8

    :goto_8b
    invoke-virtual {v1, v2}, Lcom/android/server/am/ProcessCachedOptimizerRecord;->setShouldNotFreeze(Z)V

    .line 1858
    .end local v0    # "uidRec":Lcom/android/server/am/UidRecord;
    :cond_8e
    iget-object v0, v15, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget v3, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 1859
    .local v3, "appUid":I
    iget-object v0, v14, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget v2, v0, Lcom/android/server/am/ActivityManagerService;->mCurOomAdjUid:I

    .line 1861
    .local v2, "logUid":I
    iget-object v1, v15, Lcom/android/server/am/ProcessRecord;->mServices:Lcom/android/server/am/ProcessServiceRecord;

    .line 1863
    .local v1, "psr":Lcom/android/server/am/ProcessServiceRecord;
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getMaxAdj()I

    move-result v0

    if-gtz v0, :cond_155

    .line 1866
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ_REASON:Z

    if-nez v0, :cond_a4

    if-ne v2, v3, :cond_ba

    .line 1867
    :cond_a4
    sget-object v0, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Making fixed: "

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v14, v0, v4}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 1869
    :cond_ba
    const-string/jumbo v0, "fixed"

    invoke-virtual {v10, v0}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 1870
    iget v0, v14, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    invoke-virtual {v10, v0}, Lcom/android/server/am/ProcessStateRecord;->setAdjSeq(I)V

    .line 1871
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getMaxAdj()I

    move-result v0

    invoke-virtual {v10, v0}, Lcom/android/server/am/ProcessStateRecord;->setCurRawAdj(I)V

    .line 1872
    invoke-virtual {v10, v8}, Lcom/android/server/am/ProcessStateRecord;->setHasForegroundActivities(Z)V

    .line 1873
    const/4 v0, 0x2

    invoke-virtual {v10, v0}, Lcom/android/server/am/ProcessStateRecord;->setCurrentSchedulingGroup(I)V

    .line 1874
    const/16 v0, 0x7f

    invoke-virtual {v10, v0}, Lcom/android/server/am/ProcessStateRecord;->setCurCapability(I)V

    .line 1875
    invoke-virtual {v10, v8}, Lcom/android/server/am/ProcessStateRecord;->setCurProcState(I)V

    .line 1880
    const/4 v0, 0x1

    invoke-virtual {v10, v0}, Lcom/android/server/am/ProcessStateRecord;->setSystemNoUi(Z)V

    .line 1881
    if-ne v15, v13, :cond_ef

    .line 1882
    invoke-virtual {v10, v8}, Lcom/android/server/am/ProcessStateRecord;->setSystemNoUi(Z)V

    .line 1883
    const/4 v0, 0x3

    invoke-virtual {v10, v0}, Lcom/android/server/am/ProcessStateRecord;->setCurrentSchedulingGroup(I)V

    .line 1884
    const-string/jumbo v0, "pers-top-activity"

    invoke-virtual {v10, v0}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    goto :goto_108

    .line 1885
    :cond_ef
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->hasTopUi()Z

    move-result v0

    if-eqz v0, :cond_ff

    .line 1887
    invoke-virtual {v10, v8}, Lcom/android/server/am/ProcessStateRecord;->setSystemNoUi(Z)V

    .line 1888
    const-string/jumbo v0, "pers-top-ui"

    invoke-virtual {v10, v0}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    goto :goto_108

    .line 1889
    :cond_ff
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getCachedHasVisibleActivities()Z

    move-result v0

    if-eqz v0, :cond_108

    .line 1890
    invoke-virtual {v10, v8}, Lcom/android/server/am/ProcessStateRecord;->setSystemNoUi(Z)V

    .line 1892
    :cond_108
    :goto_108
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->isSystemNoUi()Z

    move-result v0

    if-nez v0, :cond_130

    .line 1893
    invoke-direct {v14, v10}, Lcom/android/server/am/OomAdjuster;->isScreenOnOrAnimatingLocked(Lcom/android/server/am/ProcessStateRecord;)Z

    move-result v0

    if-eqz v0, :cond_11d

    .line 1895
    const/4 v9, 0x1

    invoke-virtual {v10, v9}, Lcom/android/server/am/ProcessStateRecord;->setCurProcState(I)V

    .line 1896
    const/4 v0, 0x3

    invoke-virtual {v10, v0}, Lcom/android/server/am/ProcessStateRecord;->setCurrentSchedulingGroup(I)V

    goto :goto_131

    .line 1897
    :cond_11d
    const/4 v9, 0x1

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getWindowProcessController()Lcom/android/server/wm/WindowProcessController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wm/WindowProcessController;->isShowingUiWhileDozing()Z

    move-result v0

    if-nez v0, :cond_131

    .line 1899
    const/4 v0, 0x5

    invoke-virtual {v10, v0}, Lcom/android/server/am/ProcessStateRecord;->setCurProcState(I)V

    .line 1900
    invoke-virtual {v10, v9}, Lcom/android/server/am/ProcessStateRecord;->setCurrentSchedulingGroup(I)V

    goto :goto_131

    .line 1892
    :cond_130
    const/4 v9, 0x1

    .line 1903
    :cond_131
    :goto_131
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v0

    invoke-virtual {v10, v0}, Lcom/android/server/am/ProcessStateRecord;->setCurRawProcState(I)V

    .line 1904
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getMaxAdj()I

    move-result v0

    invoke-virtual {v10, v0}, Lcom/android/server/am/ProcessStateRecord;->setCurAdj(I)V

    .line 1905
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getAdjSeq()I

    move-result v0

    invoke-virtual {v10, v0}, Lcom/android/server/am/ProcessStateRecord;->setCompletedAdjSeq(I)V

    .line 1907
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getCurAdj()I

    move-result v0

    if-lt v0, v7, :cond_152

    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v0

    if-ge v0, v6, :cond_153

    :cond_152
    goto :goto_154

    :cond_153
    move v9, v8

    :goto_154
    return v9

    .line 1910
    :cond_155
    const/4 v0, 0x3

    const/4 v9, 0x1

    const/16 v16, 0x5

    invoke-virtual {v10, v8}, Lcom/android/server/am/ProcessStateRecord;->setSystemNoUi(Z)V

    .line 1912
    iget v8, v14, Lcom/android/server/am/OomAdjuster;->mProcessStateCurTop:I

    .line 1919
    .local v8, "PROCESS_STATE_CUR_TOP":I
    if-eqz p7, :cond_165

    invoke-virtual/range {p0 .. p1}, Lcom/android/server/am/OomAdjuster;->getInitialCapability(Lcom/android/server/am/ProcessRecord;)I

    move-result v18

    goto :goto_167

    :cond_165
    const/16 v18, 0x0

    .line 1921
    .local v18, "capability":I
    :goto_167
    const/16 v20, 0x0

    .line 1922
    .local v20, "foregroundActivities":Z
    const/16 v21, 0x0

    .line 1923
    .local v21, "hasVisibleActivities":Z
    if-ne v15, v13, :cond_1c4

    const/4 v9, 0x2

    if-ne v8, v9, :cond_1c4

    .line 1925
    const/16 v19, 0x0

    .line 1926
    .local v19, "adj":I
    iget-object v0, v14, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mAtmInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerInternal;->useTopSchedGroupForTopProcess()Z

    move-result v0

    if-eqz v0, :cond_184

    .line 1927
    const/4 v0, 0x3

    .line 1928
    .local v0, "schedGroup":I
    const-string/jumbo v4, "top-activity"

    invoke-virtual {v10, v4}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    goto :goto_18b

    .line 1932
    .end local v0    # "schedGroup":I
    :cond_184
    const/4 v0, 0x2

    .line 1933
    .restart local v0    # "schedGroup":I
    const-string/jumbo v4, "intermediate-top-activity"

    invoke-virtual {v10, v4}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 1935
    :goto_18b
    const/16 v20, 0x1

    .line 1936
    const/16 v21, 0x1

    .line 1937
    const/4 v4, 0x2

    .line 1938
    .local v4, "procState":I
    sget-boolean v25, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ_REASON:Z

    if-nez v25, :cond_196

    if-ne v2, v3, :cond_197

    :cond_196
    goto :goto_19c

    :cond_197
    move/from16 v26, v0

    move/from16 v27, v4

    goto :goto_1b6

    .line 1939
    :goto_19c
    sget-object v9, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    move/from16 v26, v0

    .end local v0    # "schedGroup":I
    .local v26, "schedGroup":I
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v27, v4

    .end local v4    # "procState":I
    .local v27, "procState":I
    const-string v4, "Making top: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v9, v0}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 2014
    .end local v26    # "schedGroup":I
    .end local v27    # "procState":I
    .restart local v0    # "schedGroup":I
    .restart local v4    # "procState":I
    :goto_1b6
    move/from16 v28, v21

    move/from16 v21, v20

    move/from16 v20, v19

    move/from16 v19, v18

    move/from16 v18, v27

    move-object/from16 v27, v1

    .end local v0    # "schedGroup":I
    .end local v4    # "procState":I
    .restart local v26    # "schedGroup":I
    .restart local v27    # "procState":I
    goto/16 :goto_35a

    .line 1941
    .end local v19    # "adj":I
    .end local v26    # "schedGroup":I
    .end local v27    # "procState":I
    :cond_1c4
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->isRunningRemoteAnimation()Z

    move-result v0

    if-eqz v0, :cond_1fb

    .line 1942
    const/16 v19, 0x64

    .line 1943
    .restart local v19    # "adj":I
    const/4 v0, 0x3

    .line 1944
    .restart local v0    # "schedGroup":I
    const-string/jumbo v4, "running-remote-anim"

    invoke-virtual {v10, v4}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 1945
    move v4, v8

    .line 1946
    .restart local v4    # "procState":I
    sget-boolean v9, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ_REASON:Z

    if-nez v9, :cond_1da

    if-ne v2, v3, :cond_1db

    :cond_1da
    goto :goto_1e0

    :cond_1db
    move/from16 v26, v0

    move/from16 v27, v4

    goto :goto_1b6

    .line 1947
    :goto_1e0
    sget-object v9, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    move/from16 v26, v0

    .end local v0    # "schedGroup":I
    .restart local v26    # "schedGroup":I
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v27, v4

    .end local v4    # "procState":I
    .restart local v27    # "procState":I
    const-string v4, "Making running remote anim: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v9, v0}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1b6

    .line 1949
    .end local v19    # "adj":I
    .end local v26    # "schedGroup":I
    .end local v27    # "procState":I
    :cond_1fb
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getActiveInstrumentation()Lcom/android/server/am/ActiveInstrumentation;

    move-result-object v0

    if-eqz v0, :cond_234

    .line 1951
    const/16 v19, 0x0

    .line 1952
    .restart local v19    # "adj":I
    const/4 v0, 0x2

    .line 1953
    .restart local v0    # "schedGroup":I
    const-string/jumbo v4, "instrumentation"

    invoke-virtual {v10, v4}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 1954
    const/4 v4, 0x4

    .line 1955
    .restart local v4    # "procState":I
    or-int/lit8 v18, v18, 0x10

    .line 1956
    sget-boolean v9, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ_REASON:Z

    if-nez v9, :cond_213

    if-ne v2, v3, :cond_214

    :cond_213
    goto :goto_219

    :cond_214
    move/from16 v26, v0

    move/from16 v27, v4

    goto :goto_1b6

    .line 1957
    :goto_219
    sget-object v9, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    move/from16 v26, v0

    .end local v0    # "schedGroup":I
    .restart local v26    # "schedGroup":I
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v27, v4

    .end local v4    # "procState":I
    .restart local v27    # "procState":I
    const-string v4, "Making instrumentation: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v9, v0}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1b6

    .line 1959
    .end local v19    # "adj":I
    .end local v26    # "schedGroup":I
    .end local v27    # "procState":I
    :cond_234
    iget-object v0, v14, Lcom/android/server/am/OomAdjuster;->mTmpSchedGroup:[I

    invoke-virtual {v10, v0}, Lcom/android/server/am/ProcessStateRecord;->getCachedIsReceivingBroadcast([I)Z

    move-result v0

    if-eqz v0, :cond_273

    .line 1964
    const/16 v19, 0x0

    .line 1965
    .restart local v19    # "adj":I
    iget-object v0, v14, Lcom/android/server/am/OomAdjuster;->mTmpSchedGroup:[I

    const/4 v4, 0x0

    aget v0, v0, v4

    .line 1966
    .restart local v0    # "schedGroup":I
    const-string v4, "broadcast"

    invoke-virtual {v10, v4}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 1967
    const/16 v4, 0xb

    .line 1968
    .restart local v4    # "procState":I
    sget-boolean v9, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ_REASON:Z

    if-nez v9, :cond_250

    if-ne v2, v3, :cond_251

    :cond_250
    goto :goto_257

    :cond_251
    move/from16 v26, v0

    move/from16 v27, v4

    goto/16 :goto_1b6

    .line 1969
    :goto_257
    sget-object v9, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    move/from16 v26, v0

    .end local v0    # "schedGroup":I
    .restart local v26    # "schedGroup":I
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v27, v4

    .end local v4    # "procState":I
    .restart local v27    # "procState":I
    const-string v4, "Making broadcast: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v9, v0}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1b6

    .line 1971
    .end local v19    # "adj":I
    .end local v26    # "schedGroup":I
    .end local v27    # "procState":I
    :cond_273
    invoke-virtual {v1}, Lcom/android/server/am/ProcessServiceRecord;->numberOfExecutingServices()I

    move-result v0

    if-lez v0, :cond_2bd

    .line 1974
    const/16 v19, 0x0

    .line 1975
    .restart local v19    # "adj":I
    invoke-virtual {v1}, Lcom/android/server/am/ProcessServiceRecord;->shouldExecServicesFg()Z

    move-result v0

    if-eqz v0, :cond_283

    .line 1976
    const/4 v0, 0x2

    goto :goto_284

    :cond_283
    const/4 v0, 0x0

    .line 1977
    .restart local v0    # "schedGroup":I
    :goto_284
    const-string v4, "exec-service"

    invoke-virtual {v10, v4}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 1978
    const/16 v4, 0xa

    .line 1979
    .restart local v4    # "procState":I
    sget-boolean v9, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ_REASON:Z

    if-nez v9, :cond_291

    if-ne v2, v3, :cond_292

    :cond_291
    goto :goto_297

    :cond_292
    move/from16 v26, v0

    move-object/from16 v27, v1

    goto :goto_2b1

    .line 1980
    :goto_297
    sget-object v9, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    move/from16 v26, v0

    .end local v0    # "schedGroup":I
    .restart local v26    # "schedGroup":I
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v27, v1

    .end local v1    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .local v27, "psr":Lcom/android/server/am/ProcessServiceRecord;
    const-string v1, "Making exec-service: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v9, v0}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 2014
    .end local v26    # "schedGroup":I
    .end local v27    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .restart local v0    # "schedGroup":I
    .restart local v1    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    :goto_2b1
    move/from16 v28, v21

    move/from16 v21, v20

    move/from16 v20, v19

    move/from16 v19, v18

    move/from16 v18, v4

    .end local v0    # "schedGroup":I
    .end local v1    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .restart local v26    # "schedGroup":I
    .restart local v27    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    goto/16 :goto_35a

    .line 1982
    .end local v4    # "procState":I
    .end local v19    # "adj":I
    .end local v26    # "schedGroup":I
    .end local v27    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .restart local v1    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    :cond_2bd
    move-object/from16 v27, v1

    .end local v1    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .restart local v27    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    if-ne v15, v13, :cond_2fa

    .line 1983
    const/16 v19, 0x0

    .line 1984
    .restart local v19    # "adj":I
    const/4 v0, 0x0

    .line 1985
    .restart local v0    # "schedGroup":I
    const-string/jumbo v1, "top-sleeping"

    invoke-virtual {v10, v1}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 1986
    const/16 v20, 0x1

    .line 1987
    move v4, v8

    .line 1988
    .restart local v4    # "procState":I
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ_REASON:Z

    if-nez v1, :cond_2d3

    if-ne v2, v3, :cond_2d4

    :cond_2d3
    goto :goto_2d7

    :cond_2d4
    move/from16 v26, v0

    goto :goto_2ef

    .line 1989
    :goto_2d7
    sget-object v1, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v26, v0

    .end local v0    # "schedGroup":I
    .restart local v26    # "schedGroup":I
    const-string v0, "Making top (sleeping): "

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v1, v0}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 2014
    .end local v26    # "schedGroup":I
    .restart local v0    # "schedGroup":I
    :goto_2ef
    move/from16 v28, v21

    move/from16 v21, v20

    move/from16 v20, v19

    move/from16 v19, v18

    move/from16 v18, v4

    .end local v0    # "schedGroup":I
    .restart local v26    # "schedGroup":I
    goto :goto_35a

    .line 1991
    .end local v4    # "procState":I
    .end local v19    # "adj":I
    .end local v26    # "schedGroup":I
    :cond_2fa
    iget-object v0, v14, Lcom/android/server/am/OomAdjuster;->mTnPerfService:Lcom/android/server/perf/ITnPerformanceService;

    invoke-interface {v0}, Lcom/android/server/perf/ITnPerformanceService;->getKeepAliveApps()Ljava/util/List;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getPackageList()[Ljava/lang/String;

    move-result-object v1

    const/4 v9, 0x0

    aget-object v1, v1, v9

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_325

    .line 1993
    const/16 v19, 0xc8

    .line 1994
    .restart local v19    # "adj":I
    const/4 v0, 0x0

    .line 1995
    .restart local v0    # "schedGroup":I
    const-string/jumbo v1, "service"

    invoke-virtual {v10, v1}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 1996
    const/16 v4, 0xa

    move/from16 v26, v0

    move/from16 v28, v21

    move/from16 v21, v20

    move/from16 v20, v19

    move/from16 v19, v18

    move/from16 v18, v4

    .restart local v4    # "procState":I
    goto :goto_35a

    .line 2000
    .end local v0    # "schedGroup":I
    .end local v4    # "procState":I
    .end local v19    # "adj":I
    :cond_325
    const/4 v0, 0x0

    .line 2003
    .restart local v0    # "schedGroup":I
    move/from16 v19, p2

    .line 2004
    .restart local v19    # "adj":I
    const/16 v4, 0x13

    .line 2005
    .restart local v4    # "procState":I
    if-eqz p10, :cond_332

    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->containsCycle()Z

    move-result v1

    if-nez v1, :cond_337

    .line 2006
    :cond_332
    const-string v1, "cch-empty"

    invoke-virtual {v10, v1}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 2008
    :cond_337
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ_REASON:Z

    if-nez v1, :cond_33d

    if-ne v2, v3, :cond_33e

    :cond_33d
    goto :goto_341

    :cond_33e
    move/from16 v26, v0

    goto :goto_2ef

    .line 2009
    :goto_341
    sget-object v1, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v26, v0

    .end local v0    # "schedGroup":I
    .restart local v26    # "schedGroup":I
    const-string v0, "Making empty: "

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v1, v0}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2ef

    .line 2014
    .end local v4    # "procState":I
    .local v18, "procState":I
    .local v19, "capability":I
    .local v20, "adj":I
    .local v21, "foregroundActivities":Z
    .local v28, "hasVisibleActivities":Z
    :goto_35a
    if-nez v21, :cond_3b1

    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getCachedHasActivities()Z

    move-result v0

    if-eqz v0, :cond_3b1

    .line 2015
    iget-object v1, v14, Lcom/android/server/am/OomAdjuster;->mTmpComputeOomAdjWindowCallback:Lcom/android/server/am/OomAdjuster$ComputeOomAdjWindowCallback;

    const/4 v9, 0x3

    move-object v0, v10

    move-object/from16 v4, v27

    .end local v27    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .local v4, "psr":Lcom/android/server/am/ProcessServiceRecord;
    move/from16 v23, v2

    .end local v2    # "logUid":I
    .local v23, "logUid":I
    move/from16 v2, v20

    move/from16 v27, v3

    .end local v3    # "appUid":I
    .local v27, "appUid":I
    move/from16 v3, v21

    move-object/from16 v24, v4

    .end local v4    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .local v24, "psr":Lcom/android/server/am/ProcessServiceRecord;
    move/from16 v4, v28

    move/from16 v29, v5

    .end local v5    # "prevCapability":I
    .local v29, "prevCapability":I
    move/from16 v5, v18

    move/from16 v30, v6

    .end local v6    # "prevProcState":I
    .local v30, "prevProcState":I
    move/from16 v6, v26

    move/from16 v31, v7

    .end local v7    # "prevAppAdj":I
    .local v31, "prevAppAdj":I
    move/from16 v7, v27

    move/from16 v17, v8

    const/4 v13, 0x0

    .end local v8    # "PROCESS_STATE_CUR_TOP":I
    .local v17, "PROCESS_STATE_CUR_TOP":I
    move/from16 v8, v23

    move/from16 v16, v9

    const/4 v13, 0x2

    move/from16 v9, v17

    invoke-virtual/range {v0 .. v9}, Lcom/android/server/am/ProcessStateRecord;->computeOomAdjFromActivitiesIfNecessary(Lcom/android/server/am/OomAdjuster$ComputeOomAdjWindowCallback;IZZIIIII)V

    .line 2019
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getCachedAdj()I

    move-result v20

    .line 2020
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getCachedForegroundActivities()Z

    move-result v21

    .line 2021
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getCachedHasVisibleActivities()Z

    move-result v28

    .line 2022
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getCachedProcState()I

    move-result v18

    .line 2023
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getCachedSchedGroup()I

    move-result v26

    .line 2024
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getCachedAdjType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    move/from16 v0, v18

    move/from16 v1, v20

    move/from16 v9, v21

    move/from16 v8, v28

    goto :goto_3ca

    .line 2014
    .end local v17    # "PROCESS_STATE_CUR_TOP":I
    .end local v23    # "logUid":I
    .end local v24    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .end local v29    # "prevCapability":I
    .end local v30    # "prevProcState":I
    .end local v31    # "prevAppAdj":I
    .restart local v2    # "logUid":I
    .restart local v3    # "appUid":I
    .restart local v5    # "prevCapability":I
    .restart local v6    # "prevProcState":I
    .restart local v7    # "prevAppAdj":I
    .restart local v8    # "PROCESS_STATE_CUR_TOP":I
    .local v27, "psr":Lcom/android/server/am/ProcessServiceRecord;
    :cond_3b1
    move/from16 v23, v2

    move/from16 v29, v5

    move/from16 v30, v6

    move/from16 v31, v7

    move/from16 v17, v8

    move-object/from16 v24, v27

    const/4 v13, 0x2

    const/16 v16, 0x3

    move/from16 v27, v3

    .line 2027
    .end local v2    # "logUid":I
    .end local v3    # "appUid":I
    .end local v5    # "prevCapability":I
    .end local v6    # "prevProcState":I
    .end local v7    # "prevAppAdj":I
    .end local v8    # "PROCESS_STATE_CUR_TOP":I
    .restart local v17    # "PROCESS_STATE_CUR_TOP":I
    .restart local v23    # "logUid":I
    .restart local v24    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .local v27, "appUid":I
    .restart local v29    # "prevCapability":I
    .restart local v30    # "prevProcState":I
    .restart local v31    # "prevAppAdj":I
    move/from16 v0, v18

    move/from16 v1, v20

    move/from16 v9, v21

    move/from16 v8, v28

    .end local v18    # "procState":I
    .end local v20    # "adj":I
    .end local v21    # "foregroundActivities":Z
    .end local v28    # "hasVisibleActivities":Z
    .local v0, "procState":I
    .local v1, "adj":I
    .local v8, "hasVisibleActivities":Z
    .local v9, "foregroundActivities":Z
    :goto_3ca
    const/16 v2, 0x12

    if-le v0, v2, :cond_401

    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getCachedHasRecentTasks()Z

    move-result v2

    if-eqz v2, :cond_401

    .line 2028
    const/16 v0, 0x12

    .line 2029
    const-string v2, "cch-rec"

    invoke-virtual {v10, v2}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 2030
    sget-boolean v2, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ_REASON:Z

    if-nez v2, :cond_3e6

    move/from16 v6, v23

    move/from16 v7, v27

    .end local v23    # "logUid":I
    .end local v27    # "appUid":I
    .local v6, "logUid":I
    .local v7, "appUid":I
    if-ne v6, v7, :cond_405

    goto :goto_3ea

    .end local v6    # "logUid":I
    .end local v7    # "appUid":I
    .restart local v23    # "logUid":I
    .restart local v27    # "appUid":I
    :cond_3e6
    move/from16 v6, v23

    move/from16 v7, v27

    .line 2031
    .end local v23    # "logUid":I
    .end local v27    # "appUid":I
    .restart local v6    # "logUid":I
    .restart local v7    # "appUid":I
    :goto_3ea
    sget-object v2, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Raise procstate to cached recent: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v14, v2, v3}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_405

    .line 2027
    .end local v6    # "logUid":I
    .end local v7    # "appUid":I
    .restart local v23    # "logUid":I
    .restart local v27    # "appUid":I
    :cond_401
    move/from16 v6, v23

    move/from16 v7, v27

    .line 2035
    .end local v23    # "logUid":I
    .end local v27    # "appUid":I
    .restart local v6    # "logUid":I
    .restart local v7    # "appUid":I
    :cond_405
    :goto_405
    const/4 v2, 0x0

    .line 2037
    .local v2, "capabilityFromFGS":I
    invoke-virtual/range {v24 .. v24}, Lcom/android/server/am/ProcessServiceRecord;->hasForegroundServices()Z

    move-result v18

    .line 2038
    .local v18, "hasForegroundServices":Z
    invoke-virtual/range {v24 .. v24}, Lcom/android/server/am/ProcessServiceRecord;->hasNonShortForegroundServices()Z

    move-result v20

    .line 2039
    .local v20, "hasNonShortForegroundServices":Z
    if-eqz v18, :cond_41a

    .line 2040
    move-object/from16 v4, v24

    .end local v24    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .restart local v4    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    invoke-virtual {v4, v11, v12}, Lcom/android/server/am/ProcessServiceRecord;->areAllShortForegroundServicesProcstateTimedOut(J)Z

    move-result v3

    if-nez v3, :cond_41c

    const/4 v3, 0x1

    goto :goto_41d

    .line 2039
    .end local v4    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .restart local v24    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    :cond_41a
    move-object/from16 v4, v24

    .line 2040
    .end local v24    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .restart local v4    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    :cond_41c
    const/4 v3, 0x0

    :goto_41d
    move/from16 v21, v3

    .line 2043
    .local v21, "hasShortForegroundServices":Z
    const/4 v5, 0x4

    const/16 v3, 0xc8

    if-gt v1, v3, :cond_426

    if-le v0, v5, :cond_427

    :cond_426
    goto :goto_42c

    :cond_427
    move v13, v0

    move/from16 v24, v2

    goto/16 :goto_4a0

    .line 2045
    :goto_42c
    const/16 v23, 0x0

    .line 2046
    .local v23, "adjType":Ljava/lang/String;
    const/16 v24, 0x0

    .line 2047
    .local v24, "newAdj":I
    const/16 v25, 0x0

    .line 2049
    .local v25, "newProcState":I
    if-eqz v18, :cond_441

    if-eqz v20, :cond_441

    .line 2051
    const-string v23, "fg-service"

    .line 2052
    const/16 v24, 0xc8

    .line 2053
    const/16 v25, 0x4

    .line 2054
    or-int/lit8 v2, v2, 0x10

    move-object/from16 v3, v23

    goto :goto_45e

    .line 2056
    :cond_441
    if-eqz v21, :cond_44c

    .line 2059
    const-string v23, "fg-service-short"

    .line 2066
    const/16 v24, 0xe2

    .line 2070
    const/16 v25, 0x4

    move-object/from16 v3, v23

    goto :goto_45e

    .line 2072
    :cond_44c
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->hasOverlayUi()Z

    move-result v27

    if-eqz v27, :cond_45c

    .line 2073
    const-string/jumbo v23, "has-overlay-ui"

    .line 2074
    const/16 v24, 0xc8

    .line 2075
    const/16 v25, 0x6

    move-object/from16 v3, v23

    goto :goto_45e

    .line 2072
    :cond_45c
    move-object/from16 v3, v23

    .line 2078
    .end local v23    # "adjType":Ljava/lang/String;
    .local v3, "adjType":Ljava/lang/String;
    :goto_45e
    if-eqz v3, :cond_49d

    .line 2079
    move/from16 v1, v24

    .line 2080
    move/from16 v0, v25

    .line 2081
    invoke-virtual {v10, v3}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 2082
    const/16 v26, 0x2

    .line 2084
    sget-boolean v27, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ_REASON:Z

    if-nez v27, :cond_46f

    if-ne v6, v7, :cond_470

    :cond_46f
    goto :goto_473

    :cond_470
    move/from16 v33, v0

    goto :goto_498

    .line 2085
    :goto_473
    sget-object v5, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v33, v0

    .end local v0    # "procState":I
    .local v33, "procState":I
    const-string v0, "Raise to "

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ": "

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v5, v0}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 2094
    .end local v3    # "adjType":Ljava/lang/String;
    .end local v24    # "newAdj":I
    .end local v25    # "newProcState":I
    .end local v33    # "procState":I
    .restart local v0    # "procState":I
    :goto_498
    move/from16 v24, v2

    move/from16 v13, v33

    .end local v0    # "procState":I
    .restart local v33    # "procState":I
    goto :goto_4a0

    .line 2078
    .end local v33    # "procState":I
    .restart local v0    # "procState":I
    .restart local v3    # "adjType":Ljava/lang/String;
    .restart local v24    # "newAdj":I
    .restart local v25    # "newProcState":I
    :cond_49d
    move v13, v0

    move/from16 v24, v2

    .line 2094
    .end local v0    # "procState":I
    .end local v2    # "capabilityFromFGS":I
    .end local v3    # "adjType":Ljava/lang/String;
    .end local v25    # "newProcState":I
    .local v13, "procState":I
    .local v24, "capabilityFromFGS":I
    :goto_4a0
    invoke-virtual {v4}, Lcom/android/server/am/ProcessServiceRecord;->hasForegroundServices()Z

    move-result v0

    if-eqz v0, :cond_51d

    const/16 v0, 0x32

    if-le v1, v0, :cond_51d

    .line 2095
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getLastTopTime()J

    move-result-wide v2

    iget-object v0, v14, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    move v5, v1

    .end local v1    # "adj":I
    .local v5, "adj":I
    iget-wide v0, v0, Lcom/android/server/am/ActivityManagerConstants;->TOP_TO_FGS_GRACE_DURATION:J

    add-long/2addr v2, v0

    cmp-long v0, v2, v11

    if-gtz v0, :cond_4c9

    .line 2096
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getSetProcState()I

    move-result v0

    const/4 v1, 0x2

    if-gt v0, v1, :cond_4c0

    goto :goto_4c9

    :cond_4c0
    move-object/from16 v23, v4

    move/from16 v33, v8

    const/16 v8, 0xc8

    const/16 v27, 0x4

    goto :goto_526

    .line 2097
    :cond_4c9
    :goto_4c9
    invoke-virtual {v4}, Lcom/android/server/am/ProcessServiceRecord;->hasNonShortForegroundServices()Z

    move-result v0

    if-eqz v0, :cond_4d9

    .line 2098
    const/16 v0, 0x32

    .line 2099
    .end local v5    # "adj":I
    .local v0, "adj":I
    const-string v1, "fg-service-act"

    invoke-virtual {v10, v1}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    move/from16 v25, v0

    goto :goto_4e2

    .line 2103
    .end local v0    # "adj":I
    .restart local v5    # "adj":I
    :cond_4d9
    const/16 v0, 0x33

    .line 2104
    .end local v5    # "adj":I
    .restart local v0    # "adj":I
    const-string v1, "fg-service-short-act"

    invoke-virtual {v10, v1}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    move/from16 v25, v0

    .line 2106
    .end local v0    # "adj":I
    .local v25, "adj":I
    :goto_4e2
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ_REASON:Z

    if-nez v0, :cond_4e8

    if-ne v6, v7, :cond_4fe

    .line 2107
    :cond_4e8
    sget-object v0, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Raise to recent fg: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v0, v1}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 2109
    :cond_4fe
    nop

    .line 2110
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getLastTopTime()J

    move-result-wide v0

    iget-object v2, v14, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v2, v2, Lcom/android/server/am/ActivityManagerConstants;->TOP_TO_FGS_GRACE_DURATION:J

    add-long/2addr v2, v0

    .line 2109
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/16 v5, 0xc8

    move-object/from16 v23, v4

    move/from16 v33, v8

    const/16 v27, 0x4

    move v8, v5

    .end local v4    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .end local v8    # "hasVisibleActivities":Z
    .local v23, "psr":Lcom/android/server/am/ProcessServiceRecord;
    .local v33, "hasVisibleActivities":Z
    move-wide/from16 v4, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/server/am/OomAdjuster;->maybeSetProcessFollowUpUpdateLocked(Lcom/android/server/am/ProcessRecord;JJ)V

    move/from16 v1, v25

    goto :goto_527

    .line 2094
    .end local v23    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .end local v25    # "adj":I
    .end local v33    # "hasVisibleActivities":Z
    .restart local v1    # "adj":I
    .restart local v4    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .restart local v8    # "hasVisibleActivities":Z
    :cond_51d
    move v5, v1

    move-object/from16 v23, v4

    move/from16 v33, v8

    const/16 v8, 0xc8

    const/16 v27, 0x4

    .line 2117
    .end local v1    # "adj":I
    .restart local v5    # "adj":I
    :goto_526
    move v1, v5

    .end local v4    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .end local v5    # "adj":I
    .end local v8    # "hasVisibleActivities":Z
    .restart local v1    # "adj":I
    .restart local v23    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .restart local v33    # "hasVisibleActivities":Z
    :goto_527
    invoke-virtual/range {v23 .. v23}, Lcom/android/server/am/ProcessServiceRecord;->hasTopStartedAlmostPerceptibleServices()Z

    move-result v0

    if-eqz v0, :cond_57e

    const/16 v0, 0x34

    if-le v1, v0, :cond_57e

    .line 2119
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getLastTopTime()J

    move-result-wide v2

    iget-object v0, v14, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v4, v0, Lcom/android/server/am/ActivityManagerConstants;->TOP_TO_ALMOST_PERCEPTIBLE_GRACE_DURATION:J

    add-long/2addr v2, v4

    cmp-long v0, v2, v11

    if-gtz v0, :cond_545

    .line 2121
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getSetProcState()I

    move-result v0

    const/4 v2, 0x2

    if-gt v0, v2, :cond_57e

    .line 2124
    :cond_545
    const/16 v25, 0x34

    .line 2127
    .end local v1    # "adj":I
    .restart local v25    # "adj":I
    const-string/jumbo v0, "top-ej-act"

    invoke-virtual {v10, v0}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 2128
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ_REASON:Z

    if-nez v0, :cond_553

    if-ne v6, v7, :cond_569

    .line 2129
    :cond_553
    sget-object v0, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Raise to recent fg for EJ: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v0, v1}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 2131
    :cond_569
    nop

    .line 2132
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getLastTopTime()J

    move-result-wide v0

    iget-object v2, v14, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v2, v2, Lcom/android/server/am/ActivityManagerConstants;->TOP_TO_ALMOST_PERCEPTIBLE_GRACE_DURATION:J

    add-long/2addr v2, v0

    .line 2131
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v4, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/server/am/OomAdjuster;->maybeSetProcessFollowUpUpdateLocked(Lcom/android/server/am/ProcessRecord;JJ)V

    move/from16 v1, v25

    .line 2136
    .end local v25    # "adj":I
    .restart local v1    # "adj":I
    :cond_57e
    const/16 v4, 0x8

    if-gt v1, v8, :cond_584

    if-le v13, v4, :cond_5b9

    .line 2138
    :cond_584
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getForcingToImportant()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_5b9

    .line 2142
    const/16 v1, 0xc8

    .line 2143
    const/16 v13, 0x8

    .line 2144
    const-string/jumbo v0, "force-imp"

    invoke-virtual {v10, v0}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 2145
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getForcingToImportant()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v10, v0}, Lcom/android/server/am/ProcessStateRecord;->setAdjSource(Ljava/lang/Object;)V

    .line 2146
    const/16 v26, 0x2

    .line 2147
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ_REASON:Z

    if-nez v0, :cond_5a3

    if-ne v6, v7, :cond_5b9

    .line 2148
    :cond_5a3
    sget-object v0, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Raise to force imp: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v0, v2}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 2153
    :cond_5b9
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getCachedIsHeavyWeight()Z

    move-result v0

    if-eqz v0, :cond_60e

    .line 2154
    const/16 v0, 0x190

    const-string/jumbo v2, "heavy"

    if-le v1, v0, :cond_5e9

    .line 2156
    const/16 v1, 0x190

    .line 2157
    const/16 v26, 0x0

    .line 2158
    invoke-virtual {v10, v2}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 2159
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ_REASON:Z

    if-nez v0, :cond_5d3

    if-ne v6, v7, :cond_5e9

    .line 2160
    :cond_5d3
    sget-object v0, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Raise adj to heavy: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v14, v0, v3}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 2163
    :cond_5e9
    const/16 v0, 0xd

    if-le v13, v0, :cond_60e

    .line 2164
    const/16 v13, 0xd

    .line 2165
    invoke-virtual {v10, v2}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 2166
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ_REASON:Z

    if-nez v0, :cond_5f8

    if-ne v6, v7, :cond_60e

    .line 2167
    :cond_5f8
    sget-object v0, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Raise procstate to heavy: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v0, v2}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 2172
    :cond_60e
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getCachedIsHomeProcess()Z

    move-result v0

    if-eqz v0, :cond_663

    .line 2173
    const/16 v0, 0x258

    const-string/jumbo v2, "home"

    if-le v1, v0, :cond_63e

    .line 2176
    const/16 v1, 0x258

    .line 2177
    const/16 v26, 0x0

    .line 2178
    invoke-virtual {v10, v2}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 2179
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ_REASON:Z

    if-nez v0, :cond_628

    if-ne v6, v7, :cond_63e

    .line 2180
    :cond_628
    sget-object v0, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Raise adj to home: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v14, v0, v3}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 2183
    :cond_63e
    const/16 v0, 0xe

    if-le v13, v0, :cond_663

    .line 2184
    const/16 v13, 0xe

    .line 2185
    invoke-virtual {v10, v2}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 2186
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ_REASON:Z

    if-nez v0, :cond_64d

    if-ne v6, v7, :cond_663

    .line 2187
    :cond_64d
    sget-object v0, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Raise procstate to home: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v0, v2}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 2191
    :cond_663
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getCachedIsPreviousProcess()Z

    move-result v0

    const/16 v8, 0x2bc

    const/16 v5, 0xf

    if-eqz v0, :cond_72d

    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getCachedHasActivities()Z

    move-result v0

    if-eqz v0, :cond_72d

    .line 2197
    if-lt v13, v5, :cond_6b4

    .line 2198
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getSetProcState()I

    move-result v0

    if-ne v0, v5, :cond_6b4

    .line 2199
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getLastStateTime()J

    move-result-wide v2

    sget-wide v34, Lcom/android/server/am/ActivityManagerConstants;->MAX_PREVIOUS_TIME:J

    add-long v2, v2, v34

    cmp-long v0, v2, v11

    if-gtz v0, :cond_6b4

    .line 2200
    const/16 v13, 0xf

    .line 2201
    const/16 v26, 0x0

    .line 2202
    const-string/jumbo v0, "previous-expired"

    invoke-virtual {v10, v0}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 2203
    const/16 v1, 0x384

    .line 2204
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ_REASON:Z

    if-nez v0, :cond_699

    if-ne v6, v7, :cond_6af

    .line 2205
    :cond_699
    sget-object v0, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Expire prev adj: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v0, v2}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 2242
    :cond_6af
    move v8, v4

    :goto_6b0
    move/from16 v0, v26

    goto/16 :goto_72f

    .line 2208
    :cond_6b4
    const-string/jumbo v0, "previous"

    if-le v1, v8, :cond_6e1

    .line 2209
    const/16 v1, 0x2bc

    .line 2210
    const/16 v26, 0x0

    .line 2211
    invoke-virtual {v10, v0}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 2212
    sget-boolean v2, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ_REASON:Z

    if-nez v2, :cond_6c6

    if-ne v6, v7, :cond_6dc

    .line 2213
    :cond_6c6
    sget-object v2, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Raise adj to prev: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v14, v2, v3}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 2216
    :cond_6dc
    move/from16 v34, v26

    move/from16 v26, v1

    goto :goto_6e5

    .line 2208
    :cond_6e1
    move/from16 v34, v26

    move/from16 v26, v1

    .line 2216
    .end local v1    # "adj":I
    .local v26, "adj":I
    .local v34, "schedGroup":I
    :goto_6e5
    if-le v13, v5, :cond_708

    .line 2217
    const/16 v13, 0xf

    .line 2218
    invoke-virtual {v10, v0}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 2219
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ_REASON:Z

    if-nez v0, :cond_6f2

    if-ne v6, v7, :cond_708

    .line 2220
    :cond_6f2
    sget-object v0, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Raise procstate to prev: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v0, v1}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 2224
    :cond_708
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getSetProcState()I

    move-result v0

    if-ne v0, v5, :cond_715

    .line 2225
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getLastStateTime()J

    move-result-wide v0

    move-wide/from16 v35, v0

    .local v0, "lastStateTime":J
    goto :goto_719

    .line 2227
    .end local v0    # "lastStateTime":J
    :cond_715
    move-wide/from16 v0, p5

    move-wide/from16 v35, v0

    .line 2229
    .local v35, "lastStateTime":J
    :goto_719
    sget-wide v0, Lcom/android/server/am/ActivityManagerConstants;->MAX_PREVIOUS_TIME:J

    add-long v2, v35, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/16 v8, 0x8

    move-wide/from16 v4, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/server/am/OomAdjuster;->maybeSetProcessFollowUpUpdateLocked(Lcom/android/server/am/ProcessRecord;JJ)V

    move/from16 v1, v26

    move/from16 v0, v34

    goto :goto_72f

    .line 2191
    .end local v34    # "schedGroup":I
    .end local v35    # "lastStateTime":J
    .restart local v1    # "adj":I
    .local v26, "schedGroup":I
    :cond_72d
    move v8, v4

    goto :goto_6b0

    .line 2242
    .end local v26    # "schedGroup":I
    .local v0, "schedGroup":I
    :goto_72f
    if-eqz p7, :cond_749

    .line 2243
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getCurRawProcState()I

    move-result v2

    invoke-static {v13, v2}, Ljava/lang/Math;->min(II)I

    move-result v13

    .line 2244
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getCurRawAdj()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 2245
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getCurrentSchedulingGroup()I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 2247
    :cond_749
    invoke-virtual {v10, v1}, Lcom/android/server/am/ProcessStateRecord;->setCurRawAdj(I)V

    .line 2248
    invoke-virtual {v10, v13}, Lcom/android/server/am/ProcessStateRecord;->setCurRawProcState(I)V

    .line 2250
    const/4 v2, 0x0

    invoke-virtual {v10, v2}, Lcom/android/server/am/ProcessStateRecord;->setHasStartedServices(Z)V

    .line 2251
    iget v2, v14, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    invoke-virtual {v10, v2}, Lcom/android/server/am/ProcessStateRecord;->setAdjSeq(I)V

    .line 2253
    iget-object v2, v14, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v2, v2, Lcom/android/server/am/ActivityManagerService;->mBackupTargets:Landroid/util/SparseArray;

    iget v3, v15, Lcom/android/server/am/ProcessRecord;->userId:I

    invoke-virtual {v2, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lcom/android/server/am/BackupRecord;

    .line 2254
    .local v4, "backupTarget":Lcom/android/server/am/BackupRecord;
    if-eqz v4, :cond_7d8

    iget-object v2, v4, Lcom/android/server/am/BackupRecord;->app:Lcom/android/server/am/ProcessRecord;

    if-ne v15, v2, :cond_7d8

    .line 2256
    const/16 v2, 0x12c

    const-string v3, "backup"

    if-le v1, v2, :cond_7b3

    .line 2257
    sget-boolean v2, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_BACKUP:Z

    if-eqz v2, :cond_78c

    sget-object v2, Lcom/android/server/am/ActivityManagerService;->TAG_BACKUP:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "oom BACKUP_APP_ADJ for "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2258
    :cond_78c
    const/16 v1, 0x12c

    .line 2259
    const/16 v2, 0x8

    if-le v13, v2, :cond_794

    .line 2260
    const/16 v13, 0x8

    .line 2262
    :cond_794
    invoke-virtual {v10, v3}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 2263
    sget-boolean v2, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ_REASON:Z

    if-nez v2, :cond_79d

    if-ne v6, v7, :cond_7b3

    .line 2264
    :cond_79d
    sget-object v2, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Raise adj to backup: "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v14, v2, v5}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 2267
    :cond_7b3
    const/16 v2, 0x9

    if-le v13, v2, :cond_7d8

    .line 2268
    const/16 v13, 0x9

    .line 2269
    invoke-virtual {v10, v3}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 2270
    sget-boolean v2, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ_REASON:Z

    if-nez v2, :cond_7c2

    if-ne v6, v7, :cond_7d8

    .line 2271
    :cond_7c2
    sget-object v2, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Raise procstate to backup: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v14, v2, v3}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 2276
    :cond_7d8
    invoke-virtual/range {p0 .. p1}, Lcom/android/server/am/OomAdjuster;->getInitialIsCurBoundByNonBgRestrictedApp(Lcom/android/server/am/ProcessRecord;)Z

    move-result v2

    invoke-virtual {v10, v2}, Lcom/android/server/am/ProcessStateRecord;->setCurBoundByNonBgRestrictedApp(Z)V

    .line 2278
    const/4 v8, 0x0

    invoke-virtual {v10, v8}, Lcom/android/server/am/ProcessStateRecord;->setScheduleLikeTopApp(Z)V

    .line 2280
    invoke-virtual/range {v23 .. v23}, Lcom/android/server/am/ProcessServiceRecord;->numberOfRunningServices()I

    move-result v2

    const/4 v5, 0x1

    sub-int/2addr v2, v5

    move/from16 v3, v19

    move/from16 v47, v13

    move v13, v0

    move/from16 v0, v47

    .line 2281
    .end local v19    # "capability":I
    .local v0, "procState":I
    .local v2, "is":I
    .local v3, "capability":I
    .local v13, "schedGroup":I
    :goto_7f0
    if-ltz v2, :cond_ab7

    if-gtz v1, :cond_7f9

    if-eqz v13, :cond_7f9

    const/4 v8, 0x2

    if-le v0, v8, :cond_7fa

    :cond_7f9
    goto :goto_80e

    :cond_7fa
    move-object/from16 v19, v4

    move/from16 v42, v6

    move/from16 v43, v7

    move/from16 v45, v9

    move-object/from16 v37, v10

    move-object/from16 v36, v23

    move/from16 v44, v33

    const/16 v11, 0x1f4

    const/4 v14, 0x1

    move v9, v3

    goto/16 :goto_acb

    .line 2285
    :goto_80e
    move-object/from16 v8, v23

    .end local v23    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .local v8, "psr":Lcom/android/server/am/ProcessServiceRecord;
    invoke-virtual {v8, v2}, Lcom/android/server/am/ProcessServiceRecord;->getRunningServiceAt(I)Lcom/android/server/am/ServiceRecord;

    move-result-object v5

    .line 2286
    .local v5, "s":Lcom/android/server/am/ServiceRecord;
    move/from16 v23, v2

    .end local v2    # "is":I
    .local v23, "is":I
    iget-boolean v2, v5, Lcom/android/server/am/ServiceRecord;->startRequested:Z

    if-eqz v2, :cond_903

    .line 2287
    const/4 v2, 0x1

    invoke-virtual {v10, v2}, Lcom/android/server/am/ProcessStateRecord;->setHasStartedServices(Z)V

    .line 2288
    const/16 v2, 0xa

    move/from16 v25, v3

    .end local v3    # "capability":I
    .local v25, "capability":I
    const-string/jumbo v3, "started-services"

    if-le v0, v2, :cond_853

    .line 2289
    const/16 v0, 0xa

    .line 2290
    invoke-virtual {v10, v3}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 2291
    sget-boolean v2, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ_REASON:Z

    if-nez v2, :cond_832

    if-ne v6, v7, :cond_833

    :cond_832
    goto :goto_838

    :cond_833
    move/from16 v26, v0

    move-object/from16 v34, v4

    goto :goto_857

    .line 2292
    :goto_838
    sget-object v2, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    move/from16 v26, v0

    .end local v0    # "procState":I
    .local v26, "procState":I
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v34, v4

    .end local v4    # "backupTarget":Lcom/android/server/am/BackupRecord;
    .local v34, "backupTarget":Lcom/android/server/am/BackupRecord;
    const-string v4, "Raise procstate to started service: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v2, v0}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_857

    .line 2288
    .end local v26    # "procState":I
    .end local v34    # "backupTarget":Lcom/android/server/am/BackupRecord;
    .restart local v0    # "procState":I
    .restart local v4    # "backupTarget":Lcom/android/server/am/BackupRecord;
    :cond_853
    move-object/from16 v34, v4

    .end local v4    # "backupTarget":Lcom/android/server/am/BackupRecord;
    .restart local v34    # "backupTarget":Lcom/android/server/am/BackupRecord;
    move/from16 v26, v0

    .line 2296
    .end local v0    # "procState":I
    .restart local v26    # "procState":I
    :goto_857
    iget-boolean v0, v5, Lcom/android/server/am/ServiceRecord;->mKeepWarming:Z

    if-nez v0, :cond_87d

    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->hasShownUi()Z

    move-result v0

    if-eqz v0, :cond_87d

    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getCachedIsHomeProcess()Z

    move-result v0

    if-nez v0, :cond_87d

    .line 2301
    const/16 v0, 0x1f4

    if-le v1, v0, :cond_870

    .line 2302
    const-string v0, "cch-started-ui-services"

    invoke-virtual {v10, v0}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 2332
    :cond_870
    move-object v12, v5

    move-object/from16 v36, v8

    move/from16 v35, v9

    move/from16 v9, v25

    move/from16 v0, v26

    move-object/from16 v19, v34

    goto/16 :goto_90b

    .line 2305
    :cond_87d
    iget-boolean v0, v5, Lcom/android/server/am/ServiceRecord;->mKeepWarming:Z

    if-nez v0, :cond_89d

    move-object/from16 v36, v8

    move/from16 v35, v9

    .end local v8    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .end local v9    # "foregroundActivities":Z
    .local v35, "foregroundActivities":Z
    .local v36, "psr":Lcom/android/server/am/ProcessServiceRecord;
    iget-wide v8, v5, Lcom/android/server/am/ServiceRecord;->lastActivity:J

    iget-object v0, v14, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    move-object/from16 v38, v5

    .end local v5    # "s":Lcom/android/server/am/ServiceRecord;
    .local v38, "s":Lcom/android/server/am/ServiceRecord;
    iget-wide v4, v0, Lcom/android/server/am/ActivityManagerConstants;->MAX_SERVICE_INACTIVITY:J

    add-long/2addr v8, v4

    cmp-long v0, v11, v8

    if-gez v0, :cond_893

    goto :goto_8a3

    :cond_893
    move/from16 v9, v25

    move-object/from16 v19, v34

    move-object/from16 v12, v38

    const/16 v11, 0x1f4

    goto/16 :goto_8f9

    .end local v35    # "foregroundActivities":Z
    .end local v36    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .end local v38    # "s":Lcom/android/server/am/ServiceRecord;
    .restart local v5    # "s":Lcom/android/server/am/ServiceRecord;
    .restart local v8    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .restart local v9    # "foregroundActivities":Z
    :cond_89d
    move-object/from16 v38, v5

    move-object/from16 v36, v8

    move/from16 v35, v9

    .line 2312
    .end local v5    # "s":Lcom/android/server/am/ServiceRecord;
    .end local v8    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .end local v9    # "foregroundActivities":Z
    .restart local v35    # "foregroundActivities":Z
    .restart local v36    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .restart local v38    # "s":Lcom/android/server/am/ServiceRecord;
    :goto_8a3
    iget-boolean v0, v15, Lcom/android/server/am/ProcessRecord;->isSdkSandbox:Z

    if-nez v0, :cond_8f0

    const/16 v4, 0x1f4

    if-le v1, v4, :cond_8e8

    .line 2313
    const/16 v8, 0x1f4

    .line 2314
    .end local v1    # "adj":I
    .local v8, "adj":I
    invoke-virtual {v10, v3}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 2315
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ_REASON:Z

    if-nez v0, :cond_8b6

    if-ne v6, v7, :cond_8cc

    .line 2316
    :cond_8b6
    sget-object v0, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Raise adj to started service: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v0, v1}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 2319
    :cond_8cc
    move-object/from16 v5, v38

    .end local v38    # "s":Lcom/android/server/am/ServiceRecord;
    .restart local v5    # "s":Lcom/android/server/am/ServiceRecord;
    iget-wide v0, v5, Lcom/android/server/am/ServiceRecord;->lastActivity:J

    iget-object v2, v14, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v2, v2, Lcom/android/server/am/ActivityManagerConstants;->MAX_SERVICE_INACTIVITY:J

    add-long/2addr v2, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v9, v25

    const/16 v19, 0x1

    .end local v25    # "capability":I
    .local v9, "capability":I
    move v11, v4

    move-object v12, v5

    move-object/from16 v19, v34

    .end local v5    # "s":Lcom/android/server/am/ServiceRecord;
    .end local v34    # "backupTarget":Lcom/android/server/am/BackupRecord;
    .local v12, "s":Lcom/android/server/am/ServiceRecord;
    .local v19, "backupTarget":Lcom/android/server/am/BackupRecord;
    move-wide/from16 v4, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/server/am/OomAdjuster;->maybeSetProcessFollowUpUpdateLocked(Lcom/android/server/am/ProcessRecord;JJ)V

    move v1, v8

    goto :goto_8f9

    .line 2312
    .end local v8    # "adj":I
    .end local v9    # "capability":I
    .end local v12    # "s":Lcom/android/server/am/ServiceRecord;
    .end local v19    # "backupTarget":Lcom/android/server/am/BackupRecord;
    .restart local v1    # "adj":I
    .restart local v25    # "capability":I
    .restart local v34    # "backupTarget":Lcom/android/server/am/BackupRecord;
    .restart local v38    # "s":Lcom/android/server/am/ServiceRecord;
    :cond_8e8
    move v11, v4

    move/from16 v9, v25

    move-object/from16 v19, v34

    move-object/from16 v12, v38

    .end local v25    # "capability":I
    .end local v34    # "backupTarget":Lcom/android/server/am/BackupRecord;
    .end local v38    # "s":Lcom/android/server/am/ServiceRecord;
    .restart local v9    # "capability":I
    .restart local v12    # "s":Lcom/android/server/am/ServiceRecord;
    .restart local v19    # "backupTarget":Lcom/android/server/am/BackupRecord;
    :goto_8ef
    goto :goto_8f9

    .end local v9    # "capability":I
    .end local v12    # "s":Lcom/android/server/am/ServiceRecord;
    .end local v19    # "backupTarget":Lcom/android/server/am/BackupRecord;
    .restart local v25    # "capability":I
    .restart local v34    # "backupTarget":Lcom/android/server/am/BackupRecord;
    .restart local v38    # "s":Lcom/android/server/am/ServiceRecord;
    :cond_8f0
    move/from16 v9, v25

    move-object/from16 v19, v34

    move-object/from16 v12, v38

    const/16 v11, 0x1f4

    goto :goto_8ef

    .line 2326
    .end local v25    # "capability":I
    .end local v34    # "backupTarget":Lcom/android/server/am/BackupRecord;
    .end local v38    # "s":Lcom/android/server/am/ServiceRecord;
    .restart local v9    # "capability":I
    .restart local v12    # "s":Lcom/android/server/am/ServiceRecord;
    .restart local v19    # "backupTarget":Lcom/android/server/am/BackupRecord;
    :goto_8f9
    if-le v1, v11, :cond_900

    .line 2327
    const-string v0, "cch-started-services"

    invoke-virtual {v10, v0}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 2332
    :cond_900
    move/from16 v0, v26

    goto :goto_90b

    .line 2286
    .end local v12    # "s":Lcom/android/server/am/ServiceRecord;
    .end local v19    # "backupTarget":Lcom/android/server/am/BackupRecord;
    .end local v26    # "procState":I
    .end local v35    # "foregroundActivities":Z
    .end local v36    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .restart local v0    # "procState":I
    .restart local v3    # "capability":I
    .restart local v4    # "backupTarget":Lcom/android/server/am/BackupRecord;
    .restart local v5    # "s":Lcom/android/server/am/ServiceRecord;
    .local v8, "psr":Lcom/android/server/am/ProcessServiceRecord;
    .local v9, "foregroundActivities":Z
    :cond_903
    move-object/from16 v19, v4

    move-object v12, v5

    move-object/from16 v36, v8

    move/from16 v35, v9

    move v9, v3

    .line 2332
    .end local v3    # "capability":I
    .end local v4    # "backupTarget":Lcom/android/server/am/BackupRecord;
    .end local v5    # "s":Lcom/android/server/am/ServiceRecord;
    .end local v8    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .local v9, "capability":I
    .restart local v12    # "s":Lcom/android/server/am/ServiceRecord;
    .restart local v19    # "backupTarget":Lcom/android/server/am/BackupRecord;
    .restart local v35    # "foregroundActivities":Z
    .restart local v36    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    :goto_90b
    iget-boolean v2, v12, Lcom/android/server/am/ServiceRecord;->isForeground:Z

    if-eqz v2, :cond_94a

    .line 2333
    iget v2, v12, Lcom/android/server/am/ServiceRecord;->foregroundServiceType:I

    .line 2334
    .local v2, "fgsType":I
    invoke-virtual {v12}, Lcom/android/server/am/ServiceRecord;->isFgsAllowedWiu_forCapabilities()Z

    move-result v3

    if-eqz v3, :cond_94a

    .line 2335
    nop

    .line 2337
    and-int/lit8 v3, v2, 0x8

    if-eqz v3, :cond_91e

    const/4 v3, 0x1

    goto :goto_91f

    :cond_91e
    const/4 v3, 0x0

    :goto_91f
    or-int v3, v24, v3

    .line 2339
    .end local v24    # "capabilityFromFGS":I
    .local v3, "capabilityFromFGS":I
    invoke-static {}, Landroid/media/audio/Flags;->roForegroundAudioControl()Z

    move-result v4

    if-eqz v4, :cond_929

    .line 2342
    or-int/lit8 v3, v3, 0x40

    .line 2345
    :cond_929
    const/4 v4, 0x1

    invoke-virtual {v10, v4}, Lcom/android/server/am/ProcessStateRecord;->getCachedCompatChange(I)Z

    move-result v5

    .line 2347
    .local v5, "enabled":Z
    if-eqz v5, :cond_946

    .line 2348
    nop

    .line 2350
    and-int/lit8 v4, v2, 0x40

    if-eqz v4, :cond_937

    const/4 v8, 0x2

    goto :goto_938

    :cond_937
    const/4 v8, 0x0

    :goto_938
    or-int/2addr v3, v8

    .line 2351
    nop

    .line 2353
    and-int/lit16 v4, v2, 0x80

    if-eqz v4, :cond_941

    move/from16 v8, v27

    goto :goto_942

    :cond_941
    const/4 v8, 0x0

    :goto_942
    or-int/2addr v3, v8

    move/from16 v24, v3

    goto :goto_94a

    .line 2355
    :cond_946
    or-int/lit8 v3, v3, 0x6

    move/from16 v24, v3

    .line 2361
    .end local v2    # "fgsType":I
    .end local v3    # "capabilityFromFGS":I
    .end local v5    # "enabled":Z
    .restart local v24    # "capabilityFromFGS":I
    :cond_94a
    :goto_94a
    if-nez p10, :cond_95a

    .line 2364
    move/from16 v42, v6

    move/from16 v43, v7

    move v3, v9

    move-object/from16 v37, v10

    move/from16 v44, v33

    move/from16 v45, v35

    const/4 v14, 0x1

    goto/16 :goto_a9f

    .line 2368
    :cond_95a
    invoke-virtual {v10, v1}, Lcom/android/server/am/ProcessStateRecord;->setCurRawAdj(I)V

    .line 2369
    invoke-virtual {v10, v0}, Lcom/android/server/am/ProcessStateRecord;->setCurRawProcState(I)V

    .line 2370
    invoke-virtual {v10, v13}, Lcom/android/server/am/ProcessStateRecord;->setCurrentSchedulingGroup(I)V

    .line 2371
    invoke-virtual {v10, v9}, Lcom/android/server/am/ProcessStateRecord;->setCurCapability(I)V

    .line 2373
    invoke-virtual {v12}, Lcom/android/server/am/ServiceRecord;->getConnections()Landroid/util/ArrayMap;

    move-result-object v11

    .line 2374
    .local v11, "serviceConnections":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;>;"
    invoke-virtual {v11}, Landroid/util/ArrayMap;->size()I

    move-result v2

    const/16 v25, 0x1

    add-int/lit8 v2, v2, -0x1

    move v3, v9

    move/from16 v47, v13

    move v13, v2

    move/from16 v2, v47

    .line 2375
    .end local v9    # "capability":I
    .local v2, "schedGroup":I
    .local v3, "capability":I
    .local v13, "conni":I
    :goto_978
    if-ltz v13, :cond_a8c

    if-gtz v1, :cond_981

    if-eqz v2, :cond_981

    const/4 v4, 0x2

    if-le v0, v4, :cond_982

    :cond_981
    goto :goto_990

    :cond_982
    move/from16 v42, v6

    move/from16 v43, v7

    move-object/from16 v37, v10

    move/from16 v14, v25

    move/from16 v44, v33

    move/from16 v45, v35

    goto/16 :goto_a9e

    .line 2379
    :goto_990
    invoke-virtual {v11, v13}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    move-object v9, v4

    check-cast v9, Ljava/util/ArrayList;

    .line 2380
    .local v9, "clist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;"
    const/4 v4, 0x0

    move v8, v0

    move/from16 v26, v1

    move/from16 v32, v2

    move/from16 v34, v3

    .line 2381
    .end local v0    # "procState":I
    .end local v1    # "adj":I
    .end local v2    # "schedGroup":I
    .end local v3    # "capability":I
    .local v4, "i":I
    .local v8, "procState":I
    .local v26, "adj":I
    .local v32, "schedGroup":I
    .local v34, "capability":I
    :goto_99f
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v4, v0, :cond_a56

    if-gtz v26, :cond_9c3

    if-eqz v32, :cond_9c3

    const/4 v5, 0x2

    if-le v8, v5, :cond_9ad

    goto :goto_9c4

    :cond_9ad
    move/from16 v42, v6

    move/from16 v43, v7

    move-object/from16 v37, v10

    move-object/from16 v46, v11

    move/from16 v22, v13

    move/from16 v14, v25

    move/from16 v44, v33

    move/from16 v45, v35

    move/from16 v33, v8

    move-object/from16 v25, v12

    goto/16 :goto_a6e

    :cond_9c3
    const/4 v5, 0x2

    .line 2387
    :goto_9c4
    invoke-virtual {v9, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/android/server/am/ConnectionRecord;

    .line 2388
    .local v3, "cr":Lcom/android/server/am/ConnectionRecord;
    iget-object v0, v3, Lcom/android/server/am/ConnectionRecord;->binding:Lcom/android/server/am/AppBindRecord;

    iget-object v0, v0, Lcom/android/server/am/AppBindRecord;->client:Lcom/android/server/am/ProcessRecord;

    if-ne v0, v15, :cond_9e8

    .line 2390
    move/from16 v41, v4

    move/from16 v42, v6

    move/from16 v43, v7

    move-object/from16 v37, v10

    move-object/from16 v46, v11

    move/from16 v22, v13

    move/from16 v14, v25

    move/from16 v44, v33

    move/from16 v45, v35

    move-object/from16 v35, v9

    move-object/from16 v25, v12

    goto :goto_a3c

    .line 2393
    :cond_9e8
    iget-object v0, v3, Lcom/android/server/am/ConnectionRecord;->binding:Lcom/android/server/am/AppBindRecord;

    iget-object v2, v0, Lcom/android/server/am/AppBindRecord;->client:Lcom/android/server/am/ProcessRecord;

    const/16 v28, 0x1

    const/16 v38, 0x0

    move-object/from16 v0, p0

    move-object v1, v3

    move-object/from16 v39, v2

    move-object/from16 v2, p1

    move-object/from16 v40, v3

    .end local v3    # "cr":Lcom/android/server/am/ConnectionRecord;
    .local v40, "cr":Lcom/android/server/am/ConnectionRecord;
    move-object/from16 v3, v39

    move/from16 v41, v4

    move/from16 v39, v5

    .end local v4    # "i":I
    .local v41, "i":I
    move-wide/from16 v4, p5

    move/from16 v42, v6

    .end local v6    # "logUid":I
    .local v42, "logUid":I
    move-object/from16 v6, p3

    move/from16 v43, v7

    .end local v7    # "appUid":I
    .local v43, "appUid":I
    move/from16 v7, p4

    move/from16 v44, v33

    const/16 v22, 0x0

    move/from16 v33, v8

    .end local v8    # "procState":I
    .local v33, "procState":I
    .local v44, "hasVisibleActivities":Z
    move/from16 v8, p7

    move/from16 v45, v35

    move-object/from16 v35, v9

    .end local v9    # "clist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;"
    .local v35, "clist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;"
    .local v45, "foregroundActivities":Z
    move/from16 v9, p8

    move-object/from16 v37, v10

    .end local v10    # "state":Lcom/android/server/am/ProcessStateRecord;
    .local v37, "state":Lcom/android/server/am/ProcessStateRecord;
    move/from16 v10, p9

    move-object/from16 v46, v11

    .end local v11    # "serviceConnections":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;>;"
    .local v46, "serviceConnections":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;>;"
    move/from16 v11, p2

    move/from16 v14, v25

    move-object/from16 v25, v12

    .end local v12    # "s":Lcom/android/server/am/ServiceRecord;
    .local v25, "s":Lcom/android/server/am/ServiceRecord;
    move/from16 v12, v28

    move/from16 v22, v13

    .end local v13    # "conni":I
    .local v22, "conni":I
    move/from16 v13, v38

    invoke-virtual/range {v0 .. v13}, Lcom/android/server/am/OomAdjuster;->computeServiceHostOomAdjLSP(Lcom/android/server/am/ConnectionRecord;Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/ProcessRecord;JLcom/android/server/am/ProcessRecord;ZZZIIZZ)Z

    .line 2396
    invoke-virtual/range {v37 .. v37}, Lcom/android/server/am/ProcessStateRecord;->getCurRawAdj()I

    move-result v26

    .line 2397
    invoke-virtual/range {v37 .. v37}, Lcom/android/server/am/ProcessStateRecord;->getCurRawProcState()I

    move-result v8

    .line 2398
    .end local v33    # "procState":I
    .restart local v8    # "procState":I
    invoke-virtual/range {v37 .. v37}, Lcom/android/server/am/ProcessStateRecord;->getCurrentSchedulingGroup()I

    move-result v32

    .line 2399
    invoke-virtual/range {v37 .. v37}, Lcom/android/server/am/ProcessStateRecord;->getCurCapability()I

    move-result v34

    .line 2384
    .end local v40    # "cr":Lcom/android/server/am/ConnectionRecord;
    :goto_a3c
    add-int/lit8 v4, v41, 0x1

    move/from16 v13, v22

    move-object/from16 v12, v25

    move-object/from16 v9, v35

    move-object/from16 v10, v37

    move/from16 v6, v42

    move/from16 v7, v43

    move/from16 v33, v44

    move/from16 v35, v45

    move-object/from16 v11, v46

    move/from16 v25, v14

    move-object/from16 v14, p0

    .end local v41    # "i":I
    .restart local v4    # "i":I
    goto/16 :goto_99f

    .line 2381
    .end local v22    # "conni":I
    .end local v25    # "s":Lcom/android/server/am/ServiceRecord;
    .end local v37    # "state":Lcom/android/server/am/ProcessStateRecord;
    .end local v42    # "logUid":I
    .end local v43    # "appUid":I
    .end local v44    # "hasVisibleActivities":Z
    .end local v45    # "foregroundActivities":Z
    .end local v46    # "serviceConnections":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;>;"
    .restart local v6    # "logUid":I
    .restart local v7    # "appUid":I
    .restart local v9    # "clist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;"
    .restart local v10    # "state":Lcom/android/server/am/ProcessStateRecord;
    .restart local v11    # "serviceConnections":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;>;"
    .restart local v12    # "s":Lcom/android/server/am/ServiceRecord;
    .restart local v13    # "conni":I
    .local v33, "hasVisibleActivities":Z
    .local v35, "foregroundActivities":Z
    :cond_a56
    move/from16 v41, v4

    move/from16 v42, v6

    move/from16 v43, v7

    move-object/from16 v37, v10

    move-object/from16 v46, v11

    move/from16 v22, v13

    move/from16 v14, v25

    move/from16 v44, v33

    move/from16 v45, v35

    move/from16 v33, v8

    move-object/from16 v35, v9

    move-object/from16 v25, v12

    .line 2378
    .end local v4    # "i":I
    .end local v6    # "logUid":I
    .end local v7    # "appUid":I
    .end local v8    # "procState":I
    .end local v9    # "clist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;"
    .end local v10    # "state":Lcom/android/server/am/ProcessStateRecord;
    .end local v11    # "serviceConnections":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;>;"
    .end local v12    # "s":Lcom/android/server/am/ServiceRecord;
    .end local v13    # "conni":I
    .end local v35    # "foregroundActivities":Z
    .restart local v22    # "conni":I
    .restart local v25    # "s":Lcom/android/server/am/ServiceRecord;
    .local v33, "procState":I
    .restart local v37    # "state":Lcom/android/server/am/ProcessStateRecord;
    .restart local v42    # "logUid":I
    .restart local v43    # "appUid":I
    .restart local v44    # "hasVisibleActivities":Z
    .restart local v45    # "foregroundActivities":Z
    .restart local v46    # "serviceConnections":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;>;"
    :goto_a6e
    add-int/lit8 v13, v22, -0x1

    move-object/from16 v12, v25

    move/from16 v1, v26

    move/from16 v2, v32

    move/from16 v0, v33

    move/from16 v3, v34

    move-object/from16 v10, v37

    move/from16 v6, v42

    move/from16 v7, v43

    move/from16 v33, v44

    move/from16 v35, v45

    move-object/from16 v11, v46

    move/from16 v25, v14

    move-object/from16 v14, p0

    .end local v22    # "conni":I
    .restart local v13    # "conni":I
    goto/16 :goto_978

    .line 2375
    .end local v25    # "s":Lcom/android/server/am/ServiceRecord;
    .end local v26    # "adj":I
    .end local v32    # "schedGroup":I
    .end local v34    # "capability":I
    .end local v37    # "state":Lcom/android/server/am/ProcessStateRecord;
    .end local v42    # "logUid":I
    .end local v43    # "appUid":I
    .end local v44    # "hasVisibleActivities":Z
    .end local v45    # "foregroundActivities":Z
    .end local v46    # "serviceConnections":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;>;"
    .restart local v0    # "procState":I
    .restart local v1    # "adj":I
    .restart local v2    # "schedGroup":I
    .local v3, "capability":I
    .restart local v6    # "logUid":I
    .restart local v7    # "appUid":I
    .restart local v10    # "state":Lcom/android/server/am/ProcessStateRecord;
    .restart local v11    # "serviceConnections":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;>;"
    .restart local v12    # "s":Lcom/android/server/am/ServiceRecord;
    .local v33, "hasVisibleActivities":Z
    .restart local v35    # "foregroundActivities":Z
    :cond_a8c
    move/from16 v42, v6

    move/from16 v43, v7

    move-object/from16 v37, v10

    move-object/from16 v46, v11

    move/from16 v22, v13

    move/from16 v14, v25

    move/from16 v44, v33

    move/from16 v45, v35

    move-object/from16 v25, v12

    .line 2284
    .end local v11    # "serviceConnections":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;>;"
    .end local v12    # "s":Lcom/android/server/am/ServiceRecord;
    .end local v13    # "conni":I
    :goto_a9e
    move v13, v2

    .end local v2    # "schedGroup":I
    .end local v6    # "logUid":I
    .end local v7    # "appUid":I
    .end local v10    # "state":Lcom/android/server/am/ProcessStateRecord;
    .end local v33    # "hasVisibleActivities":Z
    .end local v35    # "foregroundActivities":Z
    .local v13, "schedGroup":I
    .restart local v37    # "state":Lcom/android/server/am/ProcessStateRecord;
    .restart local v42    # "logUid":I
    .restart local v43    # "appUid":I
    .restart local v44    # "hasVisibleActivities":Z
    .restart local v45    # "foregroundActivities":Z
    :goto_a9f
    add-int/lit8 v2, v23, -0x1

    move-wide/from16 v11, p5

    move v5, v14

    move-object/from16 v4, v19

    move-object/from16 v23, v36

    move-object/from16 v10, v37

    move/from16 v6, v42

    move/from16 v7, v43

    move/from16 v33, v44

    move/from16 v9, v45

    const/4 v8, 0x0

    move-object/from16 v14, p0

    .end local v23    # "is":I
    .local v2, "is":I
    goto/16 :goto_7f0

    .line 2281
    .end local v19    # "backupTarget":Lcom/android/server/am/BackupRecord;
    .end local v36    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .end local v37    # "state":Lcom/android/server/am/ProcessStateRecord;
    .end local v42    # "logUid":I
    .end local v43    # "appUid":I
    .end local v44    # "hasVisibleActivities":Z
    .end local v45    # "foregroundActivities":Z
    .local v4, "backupTarget":Lcom/android/server/am/BackupRecord;
    .restart local v6    # "logUid":I
    .restart local v7    # "appUid":I
    .local v9, "foregroundActivities":Z
    .restart local v10    # "state":Lcom/android/server/am/ProcessStateRecord;
    .local v23, "psr":Lcom/android/server/am/ProcessServiceRecord;
    .restart local v33    # "hasVisibleActivities":Z
    :cond_ab7
    move-object/from16 v19, v4

    move/from16 v42, v6

    move/from16 v43, v7

    move/from16 v45, v9

    move-object/from16 v37, v10

    move-object/from16 v36, v23

    move/from16 v44, v33

    const/16 v11, 0x1f4

    const/4 v14, 0x1

    move/from16 v23, v2

    move v9, v3

    .line 2404
    .end local v2    # "is":I
    .end local v3    # "capability":I
    .end local v4    # "backupTarget":Lcom/android/server/am/BackupRecord;
    .end local v6    # "logUid":I
    .end local v7    # "appUid":I
    .end local v10    # "state":Lcom/android/server/am/ProcessStateRecord;
    .end local v23    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .end local v33    # "hasVisibleActivities":Z
    .local v9, "capability":I
    .restart local v19    # "backupTarget":Lcom/android/server/am/BackupRecord;
    .restart local v36    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .restart local v37    # "state":Lcom/android/server/am/ProcessStateRecord;
    .restart local v42    # "logUid":I
    .restart local v43    # "appUid":I
    .restart local v44    # "hasVisibleActivities":Z
    .restart local v45    # "foregroundActivities":Z
    :goto_acb
    iget-object v12, v15, Lcom/android/server/am/ProcessRecord;->mProviders:Lcom/android/server/am/ProcessProviderRecord;

    .line 2405
    .local v12, "ppr":Lcom/android/server/am/ProcessProviderRecord;
    invoke-virtual {v12}, Lcom/android/server/am/ProcessProviderRecord;->numberOfProviders()I

    move-result v2

    sub-int/2addr v2, v14

    move v6, v0

    move v0, v13

    move v13, v2

    .line 2406
    .local v0, "schedGroup":I
    .local v6, "procState":I
    .local v13, "provi":I
    :goto_ad5
    if-ltz v13, :cond_c36

    if-gtz v1, :cond_aed

    if-eqz v0, :cond_aed

    const/4 v10, 0x2

    if-le v6, v10, :cond_adf

    goto :goto_aee

    :cond_adf
    move-object/from16 v40, v12

    move v12, v14

    move-object/from16 v7, v37

    move/from16 v10, v42

    move/from16 v8, v43

    move v14, v11

    move-object/from16 v11, p0

    goto/16 :goto_c44

    :cond_aed
    const/4 v10, 0x2

    .line 2410
    :goto_aee
    invoke-virtual {v12, v13}, Lcom/android/server/am/ProcessProviderRecord;->getProviderAt(I)Lcom/android/server/am/ContentProviderRecord;

    move-result-object v8

    .line 2411
    .local v8, "cpr":Lcom/android/server/am/ContentProviderRecord;
    if-eqz p10, :cond_b9c

    .line 2413
    move-object/from16 v7, v37

    .end local v37    # "state":Lcom/android/server/am/ProcessStateRecord;
    .local v7, "state":Lcom/android/server/am/ProcessStateRecord;
    invoke-virtual {v7, v1}, Lcom/android/server/am/ProcessStateRecord;->setCurRawAdj(I)V

    .line 2414
    invoke-virtual {v7, v6}, Lcom/android/server/am/ProcessStateRecord;->setCurRawProcState(I)V

    .line 2415
    invoke-virtual {v7, v0}, Lcom/android/server/am/ProcessStateRecord;->setCurrentSchedulingGroup(I)V

    .line 2416
    invoke-virtual {v7, v9}, Lcom/android/server/am/ProcessStateRecord;->setCurCapability(I)V

    .line 2418
    iget-object v2, v8, Lcom/android/server/am/ContentProviderRecord;->connections:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v14

    move/from16 v22, v0

    move/from16 v23, v1

    move/from16 v25, v9

    move v9, v2

    .line 2419
    .end local v0    # "schedGroup":I
    .end local v1    # "adj":I
    .local v9, "i":I
    .local v22, "schedGroup":I
    .local v23, "adj":I
    .local v25, "capability":I
    :goto_b10
    if-ltz v9, :cond_b84

    if-gtz v23, :cond_b18

    if-eqz v22, :cond_b18

    if-le v6, v10, :cond_b19

    :cond_b18
    goto :goto_b28

    :cond_b19
    move/from16 v33, v6

    move-object/from16 v37, v7

    move-object/from16 v34, v8

    move/from16 v38, v10

    move v14, v11

    move-object/from16 v40, v12

    move/from16 v26, v13

    goto/16 :goto_b93

    .line 2423
    :goto_b28
    iget-object v0, v8, Lcom/android/server/am/ContentProviderRecord;->connections:Ljava/util/ArrayList;

    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/android/server/am/ContentProviderConnection;

    .line 2424
    .local v4, "conn":Lcom/android/server/am/ContentProviderConnection;
    iget-object v5, v4, Lcom/android/server/am/ContentProviderConnection;->client:Lcom/android/server/am/ProcessRecord;

    .line 2425
    .local v5, "client":Lcom/android/server/am/ProcessRecord;
    const/16 v26, 0x1

    const/16 v27, 0x0

    move-object/from16 v0, p0

    move-object v1, v4

    move-object/from16 v2, p1

    move-object v3, v5

    move-object/from16 v28, v4

    move-object/from16 v32, v5

    .end local v4    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .end local v5    # "client":Lcom/android/server/am/ProcessRecord;
    .local v28, "conn":Lcom/android/server/am/ContentProviderConnection;
    .local v32, "client":Lcom/android/server/am/ProcessRecord;
    move-wide/from16 v4, p5

    move/from16 v33, v6

    .end local v6    # "procState":I
    .local v33, "procState":I
    move-object/from16 v6, p3

    move-object/from16 v37, v7

    .end local v7    # "state":Lcom/android/server/am/ProcessStateRecord;
    .restart local v37    # "state":Lcom/android/server/am/ProcessStateRecord;
    move/from16 v7, p4

    move-object/from16 v34, v8

    .end local v8    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v34, "cpr":Lcom/android/server/am/ContentProviderRecord;
    move/from16 v8, p7

    move/from16 v35, v9

    .end local v9    # "i":I
    .local v35, "i":I
    move/from16 v9, p8

    move/from16 v38, v10

    move/from16 v10, p9

    move v14, v11

    move/from16 v11, p2

    move-object/from16 v40, v12

    .end local v12    # "ppr":Lcom/android/server/am/ProcessProviderRecord;
    .local v40, "ppr":Lcom/android/server/am/ProcessProviderRecord;
    move/from16 v12, v26

    move/from16 v26, v13

    .end local v13    # "provi":I
    .local v26, "provi":I
    move/from16 v13, v27

    invoke-virtual/range {v0 .. v13}, Lcom/android/server/am/OomAdjuster;->computeProviderHostOomAdjLSP(Lcom/android/server/am/ContentProviderConnection;Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/ProcessRecord;JLcom/android/server/am/ProcessRecord;ZZZIIZZ)Z

    .line 2428
    invoke-virtual/range {v37 .. v37}, Lcom/android/server/am/ProcessStateRecord;->getCurRawAdj()I

    move-result v23

    .line 2429
    invoke-virtual/range {v37 .. v37}, Lcom/android/server/am/ProcessStateRecord;->getCurRawProcState()I

    move-result v6

    .line 2430
    .end local v33    # "procState":I
    .restart local v6    # "procState":I
    invoke-virtual/range {v37 .. v37}, Lcom/android/server/am/ProcessStateRecord;->getCurrentSchedulingGroup()I

    move-result v22

    .line 2431
    invoke-virtual/range {v37 .. v37}, Lcom/android/server/am/ProcessStateRecord;->getCurCapability()I

    move-result v25

    .line 2422
    .end local v28    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .end local v32    # "client":Lcom/android/server/am/ProcessRecord;
    add-int/lit8 v9, v35, -0x1

    move v11, v14

    move/from16 v13, v26

    move-object/from16 v8, v34

    move-object/from16 v7, v37

    move/from16 v10, v38

    move-object/from16 v12, v40

    const/4 v14, 0x1

    .end local v35    # "i":I
    .restart local v9    # "i":I
    goto :goto_b10

    .line 2419
    .end local v26    # "provi":I
    .end local v34    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v37    # "state":Lcom/android/server/am/ProcessStateRecord;
    .end local v40    # "ppr":Lcom/android/server/am/ProcessProviderRecord;
    .restart local v7    # "state":Lcom/android/server/am/ProcessStateRecord;
    .restart local v8    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v12    # "ppr":Lcom/android/server/am/ProcessProviderRecord;
    .restart local v13    # "provi":I
    :cond_b84
    move/from16 v33, v6

    move-object/from16 v37, v7

    move-object/from16 v34, v8

    move/from16 v35, v9

    move/from16 v38, v10

    move v14, v11

    move-object/from16 v40, v12

    move/from16 v26, v13

    .line 2437
    .end local v9    # "i":I
    :goto_b93
    move/from16 v0, v22

    move/from16 v1, v23

    move/from16 v9, v25

    move/from16 v6, v33

    .end local v6    # "procState":I
    .end local v7    # "state":Lcom/android/server/am/ProcessStateRecord;
    .end local v8    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v12    # "ppr":Lcom/android/server/am/ProcessProviderRecord;
    .end local v13    # "provi":I
    .restart local v26    # "provi":I
    .restart local v33    # "procState":I
    .restart local v34    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v37    # "state":Lcom/android/server/am/ProcessStateRecord;
    .restart local v40    # "ppr":Lcom/android/server/am/ProcessProviderRecord;
    goto :goto_ba5

    .line 2411
    .end local v22    # "schedGroup":I
    .end local v23    # "adj":I
    .end local v25    # "capability":I
    .end local v26    # "provi":I
    .end local v33    # "procState":I
    .end local v34    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v40    # "ppr":Lcom/android/server/am/ProcessProviderRecord;
    .restart local v0    # "schedGroup":I
    .restart local v1    # "adj":I
    .restart local v6    # "procState":I
    .restart local v8    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v9, "capability":I
    .restart local v12    # "ppr":Lcom/android/server/am/ProcessProviderRecord;
    .restart local v13    # "provi":I
    :cond_b9c
    move-object/from16 v34, v8

    move/from16 v38, v10

    move v14, v11

    move-object/from16 v40, v12

    move/from16 v26, v13

    .line 2437
    .end local v8    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v12    # "ppr":Lcom/android/server/am/ProcessProviderRecord;
    .end local v13    # "provi":I
    .restart local v26    # "provi":I
    .restart local v34    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v40    # "ppr":Lcom/android/server/am/ProcessProviderRecord;
    :goto_ba5
    invoke-virtual/range {v34 .. v34}, Lcom/android/server/am/ContentProviderRecord;->hasExternalProcessHandles()Z

    move-result v2

    if-eqz v2, :cond_c1d

    .line 2438
    if-lez v1, :cond_bed

    .line 2439
    const/4 v1, 0x0

    .line 2440
    move-object/from16 v7, v37

    .end local v37    # "state":Lcom/android/server/am/ProcessStateRecord;
    .restart local v7    # "state":Lcom/android/server/am/ProcessStateRecord;
    invoke-virtual {v7, v1}, Lcom/android/server/am/ProcessStateRecord;->setCurRawAdj(I)V

    .line 2441
    const/4 v0, 0x2

    .line 2442
    const-string v2, "ext-provider"

    invoke-virtual {v7, v2}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 2443
    move-object/from16 v2, v34

    .end local v34    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v2, "cpr":Lcom/android/server/am/ContentProviderRecord;
    iget-object v3, v2, Lcom/android/server/am/ContentProviderRecord;->name:Landroid/content/ComponentName;

    invoke-virtual {v7, v3}, Lcom/android/server/am/ProcessStateRecord;->setAdjTarget(Ljava/lang/Object;)V

    .line 2444
    sget-boolean v3, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ_REASON:Z

    if-nez v3, :cond_bcf

    move/from16 v10, v42

    move/from16 v8, v43

    .end local v42    # "logUid":I
    .end local v43    # "appUid":I
    .local v8, "appUid":I
    .local v10, "logUid":I
    if-ne v10, v8, :cond_bcb

    goto :goto_bd3

    :cond_bcb
    const/4 v12, 0x1

    move-object/from16 v11, p0

    goto :goto_bf8

    .end local v8    # "appUid":I
    .end local v10    # "logUid":I
    .restart local v42    # "logUid":I
    .restart local v43    # "appUid":I
    :cond_bcf
    move/from16 v10, v42

    move/from16 v8, v43

    .line 2445
    .end local v42    # "logUid":I
    .end local v43    # "appUid":I
    .restart local v8    # "appUid":I
    .restart local v10    # "logUid":I
    :goto_bd3
    sget-object v3, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Raise adj to external provider: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v12, 0x1

    move-object/from16 v11, p0

    invoke-virtual {v11, v3, v4}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_bf8

    .line 2438
    .end local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v7    # "state":Lcom/android/server/am/ProcessStateRecord;
    .end local v8    # "appUid":I
    .end local v10    # "logUid":I
    .restart local v34    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v37    # "state":Lcom/android/server/am/ProcessStateRecord;
    .restart local v42    # "logUid":I
    .restart local v43    # "appUid":I
    :cond_bed
    move-object/from16 v11, p0

    move-object/from16 v2, v34

    move-object/from16 v7, v37

    move/from16 v10, v42

    move/from16 v8, v43

    const/4 v12, 0x1

    .line 2449
    .end local v34    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v37    # "state":Lcom/android/server/am/ProcessStateRecord;
    .end local v42    # "logUid":I
    .end local v43    # "appUid":I
    .restart local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v7    # "state":Lcom/android/server/am/ProcessStateRecord;
    .restart local v8    # "appUid":I
    .restart local v10    # "logUid":I
    :goto_bf8
    const/4 v3, 0x6

    if-le v6, v3, :cond_c28

    .line 2450
    const/4 v3, 0x6

    .line 2451
    .end local v6    # "procState":I
    .local v3, "procState":I
    invoke-virtual {v7, v3}, Lcom/android/server/am/ProcessStateRecord;->setCurRawProcState(I)V

    .line 2452
    sget-boolean v4, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ_REASON:Z

    if-nez v4, :cond_c05

    if-ne v10, v8, :cond_c1b

    .line 2453
    :cond_c05
    sget-object v4, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Raise procstate to external provider: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v11, v4, v5}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 2409
    .end local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    :cond_c1b
    move v6, v3

    goto :goto_c28

    .line 2437
    .end local v3    # "procState":I
    .end local v7    # "state":Lcom/android/server/am/ProcessStateRecord;
    .end local v8    # "appUid":I
    .end local v10    # "logUid":I
    .restart local v6    # "procState":I
    .restart local v34    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v37    # "state":Lcom/android/server/am/ProcessStateRecord;
    .restart local v42    # "logUid":I
    .restart local v43    # "appUid":I
    :cond_c1d
    move-object/from16 v11, p0

    move-object/from16 v2, v34

    move-object/from16 v7, v37

    move/from16 v10, v42

    move/from16 v8, v43

    const/4 v12, 0x1

    .line 2409
    .end local v34    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v37    # "state":Lcom/android/server/am/ProcessStateRecord;
    .end local v42    # "logUid":I
    .end local v43    # "appUid":I
    .restart local v7    # "state":Lcom/android/server/am/ProcessStateRecord;
    .restart local v8    # "appUid":I
    .restart local v10    # "logUid":I
    :cond_c28
    :goto_c28
    add-int/lit8 v13, v26, -0x1

    move-object/from16 v37, v7

    move/from16 v43, v8

    move/from16 v42, v10

    move v11, v14

    move v14, v12

    move-object/from16 v12, v40

    .end local v26    # "provi":I
    .restart local v13    # "provi":I
    goto/16 :goto_ad5

    .line 2406
    .end local v7    # "state":Lcom/android/server/am/ProcessStateRecord;
    .end local v8    # "appUid":I
    .end local v10    # "logUid":I
    .end local v40    # "ppr":Lcom/android/server/am/ProcessProviderRecord;
    .restart local v12    # "ppr":Lcom/android/server/am/ProcessProviderRecord;
    .restart local v37    # "state":Lcom/android/server/am/ProcessStateRecord;
    .restart local v42    # "logUid":I
    .restart local v43    # "appUid":I
    :cond_c36
    move-object/from16 v40, v12

    move/from16 v26, v13

    move v12, v14

    move-object/from16 v7, v37

    move/from16 v10, v42

    move/from16 v8, v43

    move v14, v11

    move-object/from16 v11, p0

    .line 2460
    .end local v12    # "ppr":Lcom/android/server/am/ProcessProviderRecord;
    .end local v13    # "provi":I
    .end local v37    # "state":Lcom/android/server/am/ProcessStateRecord;
    .end local v42    # "logUid":I
    .end local v43    # "appUid":I
    .restart local v7    # "state":Lcom/android/server/am/ProcessStateRecord;
    .restart local v8    # "appUid":I
    .restart local v10    # "logUid":I
    .restart local v40    # "ppr":Lcom/android/server/am/ProcessProviderRecord;
    :goto_c44
    invoke-virtual/range {v40 .. v40}, Lcom/android/server/am/ProcessProviderRecord;->getLastProviderTime()J

    move-result-wide v2

    iget-object v4, v11, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v4, v4, Lcom/android/server/am/ActivityManagerConstants;->CONTENT_PROVIDER_RETAIN_TIME:J

    add-long/2addr v2, v4

    cmp-long v2, v2, p5

    if-lez v2, :cond_cd4

    .line 2461
    const/16 v2, 0x2bc

    if-le v1, v2, :cond_c8f

    .line 2462
    const/16 v13, 0x2bc

    .line 2463
    .end local v1    # "adj":I
    .local v13, "adj":I
    const/16 v22, 0x0

    .line 2464
    .end local v0    # "schedGroup":I
    .restart local v22    # "schedGroup":I
    const-string/jumbo v0, "recent-provider"

    invoke-virtual {v7, v0}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 2465
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ_REASON:Z

    if-nez v0, :cond_c65

    if-ne v10, v8, :cond_c7b

    .line 2466
    :cond_c65
    sget-object v0, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Raise adj to recent provider: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v0, v1}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 2469
    :cond_c7b
    nop

    .line 2470
    invoke-virtual/range {v40 .. v40}, Lcom/android/server/am/ProcessProviderRecord;->getLastProviderTime()J

    move-result-wide v0

    iget-object v2, v11, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v2, v2, Lcom/android/server/am/ActivityManagerConstants;->CONTENT_PROVIDER_RETAIN_TIME:J

    add-long/2addr v2, v0

    .line 2469
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v4, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/server/am/OomAdjuster;->maybeSetProcessFollowUpUpdateLocked(Lcom/android/server/am/ProcessRecord;JJ)V

    goto :goto_c92

    .line 2461
    .end local v13    # "adj":I
    .end local v22    # "schedGroup":I
    .restart local v0    # "schedGroup":I
    .restart local v1    # "adj":I
    :cond_c8f
    move/from16 v22, v0

    move v13, v1

    .line 2472
    .end local v0    # "schedGroup":I
    .end local v1    # "adj":I
    .restart local v13    # "adj":I
    .restart local v22    # "schedGroup":I
    :goto_c92
    const/16 v0, 0xf

    if-le v6, v0, :cond_cd1

    .line 2473
    const/16 v6, 0xf

    .line 2474
    const-string/jumbo v0, "recent-provider"

    invoke-virtual {v7, v0}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 2475
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ_REASON:Z

    if-nez v0, :cond_ca4

    if-ne v10, v8, :cond_cba

    .line 2476
    :cond_ca4
    sget-object v0, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Raise procstate to recent provider: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v0, v1}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 2479
    :cond_cba
    nop

    .line 2480
    invoke-virtual/range {v40 .. v40}, Lcom/android/server/am/ProcessProviderRecord;->getLastProviderTime()J

    move-result-wide v0

    iget-object v2, v11, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v2, v2, Lcom/android/server/am/ActivityManagerConstants;->CONTENT_PROVIDER_RETAIN_TIME:J

    add-long/2addr v2, v0

    .line 2479
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v4, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/server/am/OomAdjuster;->maybeSetProcessFollowUpUpdateLocked(Lcom/android/server/am/ProcessRecord;JJ)V

    move v1, v13

    move/from16 v0, v22

    goto :goto_cd4

    .line 2472
    :cond_cd1
    move v1, v13

    move/from16 v0, v22

    .line 2484
    .end local v13    # "adj":I
    .end local v22    # "schedGroup":I
    .restart local v0    # "schedGroup":I
    .restart local v1    # "adj":I
    :cond_cd4
    :goto_cd4
    const/16 v2, 0x13

    if-lt v6, v2, :cond_cf3

    .line 2485
    invoke-virtual/range {v36 .. v36}, Lcom/android/server/am/ProcessServiceRecord;->hasClientActivities()Z

    move-result v2

    if-eqz v2, :cond_ce6

    .line 2487
    const/16 v6, 0x11

    .line 2488
    const-string v2, "cch-client-act"

    invoke-virtual {v7, v2}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    goto :goto_cf3

    .line 2489
    :cond_ce6
    invoke-virtual/range {v36 .. v36}, Lcom/android/server/am/ProcessServiceRecord;->isTreatedLikeActivity()Z

    move-result v2

    if-eqz v2, :cond_cf3

    .line 2492
    const/16 v6, 0x10

    .line 2493
    const-string v2, "cch-as-act"

    invoke-virtual {v7, v2}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 2497
    :cond_cf3
    :goto_cf3
    if-ne v1, v14, :cond_d7f

    .line 2498
    if-eqz p4, :cond_d72

    if-nez p7, :cond_d72

    .line 2499
    iget v2, v11, Lcom/android/server/am/OomAdjuster;->mNewNumAServiceProcs:I

    iget v3, v11, Lcom/android/server/am/OomAdjuster;->mNumServiceProcs:I

    div-int/lit8 v3, v3, 0x3

    if-le v2, v3, :cond_d03

    move v2, v12

    goto :goto_d04

    :cond_d03
    const/4 v2, 0x0

    :goto_d04
    invoke-virtual {v7, v2}, Lcom/android/server/am/ProcessStateRecord;->setServiceB(Z)V

    .line 2500
    iget v2, v11, Lcom/android/server/am/OomAdjuster;->mNewNumServiceProcs:I

    add-int/2addr v2, v12

    iput v2, v11, Lcom/android/server/am/OomAdjuster;->mNewNumServiceProcs:I

    .line 2501
    invoke-virtual {v7}, Lcom/android/server/am/ProcessStateRecord;->isServiceB()Z

    move-result v2

    if-nez v2, :cond_d6a

    .line 2506
    iget-object v2, v11, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v2, v2, Lcom/android/server/am/ActivityManagerService;->mAppProfiler:Lcom/android/server/am/AppProfiler;

    invoke-virtual {v2}, Lcom/android/server/am/AppProfiler;->isProfilingPss()Z

    move-result v2

    if-eqz v2, :cond_d23

    .line 2507
    iget-object v2, v15, Lcom/android/server/am/ProcessRecord;->mProfile:Lcom/android/server/am/ProcessProfileRecord;

    invoke-virtual {v2}, Lcom/android/server/am/ProcessProfileRecord;->getLastPss()J

    move-result-wide v2

    goto :goto_d29

    :cond_d23
    iget-object v2, v15, Lcom/android/server/am/ProcessRecord;->mProfile:Lcom/android/server/am/ProcessProfileRecord;

    invoke-virtual {v2}, Lcom/android/server/am/ProcessProfileRecord;->getLastRss()J

    move-result-wide v2

    .line 2515
    .local v2, "lastPssOrRss":J
    :goto_d29
    iget-object v4, v11, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v4, v4, Lcom/android/server/am/ActivityManagerService;->mAppProfiler:Lcom/android/server/am/AppProfiler;

    invoke-virtual {v4}, Lcom/android/server/am/AppProfiler;->isProfilingPss()Z

    move-result v4

    if-eqz v4, :cond_d36

    .line 2516
    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    goto :goto_d3b

    :cond_d36
    iget-object v4, v11, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget v4, v4, Lcom/android/server/am/ActivityManagerConstants;->PSS_TO_RSS_THRESHOLD_MODIFIER:F

    float-to-double v4, v4

    .line 2517
    .local v4, "thresholdModifier":D
    :goto_d3b
    iget-object v13, v11, Lcom/android/server/am/OomAdjuster;->mProcessList:Lcom/android/server/am/ProcessList;

    .line 2518
    invoke-virtual {v13}, Lcom/android/server/am/ProcessList;->getCachedRestoreThresholdKb()J

    move-result-wide v13

    long-to-double v13, v13

    mul-double/2addr v13, v4

    .line 2520
    .local v13, "cachedRestoreThreshold":D
    iget-object v12, v11, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v12, v12, Lcom/android/server/am/ActivityManagerService;->mAppProfiler:Lcom/android/server/am/AppProfiler;

    invoke-virtual {v12}, Lcom/android/server/am/AppProfiler;->isLastMemoryLevelNormal()Z

    move-result v12

    if-nez v12, :cond_d5f

    move v12, v0

    move/from16 v16, v1

    .end local v0    # "schedGroup":I
    .end local v1    # "adj":I
    .local v12, "schedGroup":I
    .local v16, "adj":I
    long-to-double v0, v2

    cmpl-double v0, v0, v13

    if-ltz v0, :cond_d5d

    .line 2522
    const/4 v0, 0x1

    invoke-virtual {v7, v0}, Lcom/android/server/am/ProcessStateRecord;->setServiceHighRam(Z)V

    .line 2523
    invoke-virtual {v7, v0}, Lcom/android/server/am/ProcessStateRecord;->setServiceB(Z)V

    goto :goto_d68

    .line 2520
    :cond_d5d
    const/4 v0, 0x1

    goto :goto_d63

    .end local v12    # "schedGroup":I
    .end local v16    # "adj":I
    .restart local v0    # "schedGroup":I
    .restart local v1    # "adj":I
    :cond_d5f
    move v12, v0

    move/from16 v16, v1

    const/4 v0, 0x1

    .line 2526
    .end local v0    # "schedGroup":I
    .end local v1    # "adj":I
    .restart local v12    # "schedGroup":I
    .restart local v16    # "adj":I
    :goto_d63
    iget v1, v11, Lcom/android/server/am/OomAdjuster;->mNewNumAServiceProcs:I

    add-int/2addr v1, v0

    iput v1, v11, Lcom/android/server/am/OomAdjuster;->mNewNumAServiceProcs:I

    .line 2529
    .end local v2    # "lastPssOrRss":J
    .end local v4    # "thresholdModifier":D
    .end local v13    # "cachedRestoreThreshold":D
    :goto_d68
    const/4 v0, 0x0

    goto :goto_d76

    .line 2530
    .end local v12    # "schedGroup":I
    .end local v16    # "adj":I
    .restart local v0    # "schedGroup":I
    .restart local v1    # "adj":I
    :cond_d6a
    move v12, v0

    move/from16 v16, v1

    .end local v0    # "schedGroup":I
    .end local v1    # "adj":I
    .restart local v12    # "schedGroup":I
    .restart local v16    # "adj":I
    const/4 v0, 0x0

    invoke-virtual {v7, v0}, Lcom/android/server/am/ProcessStateRecord;->setServiceHighRam(Z)V

    goto :goto_d76

    .line 2498
    .end local v12    # "schedGroup":I
    .end local v16    # "adj":I
    .restart local v0    # "schedGroup":I
    .restart local v1    # "adj":I
    :cond_d72
    move v12, v0

    move/from16 v16, v1

    const/4 v0, 0x0

    .line 2533
    .end local v0    # "schedGroup":I
    .end local v1    # "adj":I
    .restart local v12    # "schedGroup":I
    .restart local v16    # "adj":I
    :goto_d76
    invoke-virtual {v7}, Lcom/android/server/am/ProcessStateRecord;->isServiceB()Z

    move-result v1

    if-eqz v1, :cond_d83

    .line 2534
    const/16 v1, 0x320

    .end local v16    # "adj":I
    .restart local v1    # "adj":I
    goto :goto_d85

    .line 2497
    .end local v12    # "schedGroup":I
    .restart local v0    # "schedGroup":I
    :cond_d7f
    move v12, v0

    move/from16 v16, v1

    const/4 v0, 0x0

    .line 2538
    .end local v0    # "schedGroup":I
    .end local v1    # "adj":I
    .restart local v12    # "schedGroup":I
    .restart local v16    # "adj":I
    :cond_d83
    move/from16 v1, v16

    .end local v16    # "adj":I
    .restart local v1    # "adj":I
    :goto_d85
    invoke-virtual {v7, v1}, Lcom/android/server/am/ProcessStateRecord;->setCurRawAdj(I)V

    .line 2539
    move-object/from16 v2, v36

    .end local v36    # "psr":Lcom/android/server/am/ProcessServiceRecord;
    .local v2, "psr":Lcom/android/server/am/ProcessServiceRecord;
    invoke-virtual {v2, v1}, Lcom/android/server/am/ProcessServiceRecord;->modifyRawOomAdj(I)I

    move-result v1

    .line 2540
    invoke-virtual {v7}, Lcom/android/server/am/ProcessStateRecord;->getMaxAdj()I

    move-result v3

    if-le v1, v3, :cond_d9e

    .line 2541
    invoke-virtual {v7}, Lcom/android/server/am/ProcessStateRecord;->getMaxAdj()I

    move-result v1

    .line 2542
    const/16 v3, 0xfa

    if-gt v1, v3, :cond_d9e

    .line 2543
    const/4 v3, 0x2

    move v12, v3

    .line 2549
    :cond_d9e
    const/4 v3, 0x5

    if-lt v6, v3, :cond_db6

    iget-object v4, v11, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v4, v4, Lcom/android/server/am/ActivityManagerService;->mWakefulness:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 2550
    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    const/4 v5, 0x1

    if-eq v4, v5, :cond_db7

    .line 2551
    invoke-virtual {v7}, Lcom/android/server/am/ProcessStateRecord;->shouldScheduleLikeTopApp()Z

    move-result v4

    if-nez v4, :cond_db7

    .line 2552
    if-le v12, v5, :cond_db7

    .line 2553
    const/4 v12, 0x1

    goto :goto_db7

    .line 2549
    :cond_db6
    const/4 v5, 0x1

    .line 2558
    :cond_db7
    :goto_db7
    invoke-virtual {v2}, Lcom/android/server/am/ProcessServiceRecord;->hasForegroundServices()Z

    move-result v4

    if-eqz v4, :cond_dbf

    .line 2559
    or-int v9, v9, v24

    .line 2562
    :cond_dbf
    invoke-virtual {v11, v15, v6}, Lcom/android/server/am/OomAdjuster;->getDefaultCapability(Lcom/android/server/am/ProcessRecord;I)I

    move-result v4

    or-int/2addr v4, v9

    .line 2565
    .end local v9    # "capability":I
    .local v4, "capability":I
    if-le v6, v3, :cond_dc8

    .line 2566
    and-int/lit8 v4, v4, -0x11

    .line 2569
    :cond_dc8
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->isPendingFinishAttach()Z

    move-result v3

    if-eqz v3, :cond_dde

    .line 2574
    invoke-virtual/range {p0 .. p1}, Lcom/android/server/am/OomAdjuster;->setAttachingProcessStatesLSP(Lcom/android/server/am/ProcessRecord;)V

    .line 2575
    iget v3, v11, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    invoke-virtual {v7, v3}, Lcom/android/server/am/ProcessStateRecord;->setAdjSeq(I)V

    .line 2576
    invoke-virtual {v7}, Lcom/android/server/am/ProcessStateRecord;->getAdjSeq()I

    move-result v3

    invoke-virtual {v7, v3}, Lcom/android/server/am/ProcessStateRecord;->setCompletedAdjSeq(I)V

    .line 2577
    return v0

    .line 2585
    :cond_dde
    invoke-virtual {v7, v4}, Lcom/android/server/am/ProcessStateRecord;->setCurCapability(I)V

    .line 2586
    move/from16 v3, v44

    .end local v44    # "hasVisibleActivities":Z
    .local v3, "hasVisibleActivities":Z
    invoke-virtual {v7, v3}, Lcom/android/server/am/ProcessStateRecord;->updateLastInvisibleTime(Z)V

    .line 2587
    move/from16 v9, v45

    .end local v45    # "foregroundActivities":Z
    .local v9, "foregroundActivities":Z
    invoke-virtual {v7, v9}, Lcom/android/server/am/ProcessStateRecord;->setHasForegroundActivities(Z)V

    .line 2588
    iget v13, v11, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    invoke-virtual {v7, v13}, Lcom/android/server/am/ProcessStateRecord;->setCompletedAdjSeq(I)V

    .line 2590
    move/from16 v13, v31

    .end local v31    # "prevAppAdj":I
    .local v13, "prevAppAdj":I
    invoke-virtual {v11, v15, v1, v13, v12}, Lcom/android/server/am/OomAdjuster;->setIntermediateAdjLSP(Lcom/android/server/am/ProcessRecord;III)I

    move-result v12

    .line 2591
    move/from16 v14, v30

    .end local v30    # "prevProcState":I
    .local v14, "prevProcState":I
    invoke-virtual {v11, v15, v6, v14}, Lcom/android/server/am/OomAdjuster;->setIntermediateProcStateLSP(Lcom/android/server/am/ProcessRecord;II)V

    .line 2592
    invoke-virtual {v11, v7, v12}, Lcom/android/server/am/OomAdjuster;->setIntermediateSchedGroupLSP(Lcom/android/server/am/ProcessStateRecord;I)V

    .line 2595
    invoke-virtual {v7}, Lcom/android/server/am/ProcessStateRecord;->getCurAdj()I

    move-result v0

    if-lt v0, v13, :cond_e16

    invoke-virtual {v7}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v0

    if-lt v0, v14, :cond_e16

    .line 2596
    invoke-virtual {v7}, Lcom/android/server/am/ProcessStateRecord;->getCurCapability()I

    move-result v0

    move/from16 v5, v29

    .end local v29    # "prevCapability":I
    .local v5, "prevCapability":I
    if-eq v0, v5, :cond_e13

    goto :goto_e18

    :cond_e13
    const/16 v32, 0x0

    goto :goto_e1a

    .line 2595
    .end local v5    # "prevCapability":I
    .restart local v29    # "prevCapability":I
    :cond_e16
    move/from16 v5, v29

    .line 2596
    .end local v29    # "prevCapability":I
    .restart local v5    # "prevCapability":I
    :goto_e18
    const/16 v32, 0x1

    .line 2595
    :goto_e1a
    return v32
.end method

.method public computeProviderHostOomAdjLSP(Lcom/android/server/am/ContentProviderConnection;Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/ProcessRecord;JLcom/android/server/am/ProcessRecord;ZZZIIZZ)Z
    .registers 39
    .param p1, "conn"    # Lcom/android/server/am/ContentProviderConnection;
    .param p2, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p3, "client"    # Lcom/android/server/am/ProcessRecord;
    .param p4, "now"    # J
    .param p6, "topApp"    # Lcom/android/server/am/ProcessRecord;
    .param p7, "doingAll"    # Z
    .param p8, "cycleReEval"    # Z
    .param p9, "computeClients"    # Z
    .param p10, "oomAdjReason"    # I
    .param p11, "cachedAdj"    # I
    .param p12, "couldRecurse"    # Z
    .param p13, "dryRun"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 3092
    move-object/from16 v11, p0

    move-object/from16 v12, p1

    move-object/from16 v13, p2

    move-object/from16 v14, p3

    move/from16 v15, p13

    invoke-virtual/range {p2 .. p2}, Lcom/android/server/am/ProcessRecord;->isPendingFinishAttach()Z

    move-result v0

    const/4 v10, 0x0

    if-eqz v0, :cond_12

    .line 3094
    return v10

    .line 3097
    :cond_12
    iget-object v9, v13, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 3098
    .local v9, "state":Lcom/android/server/am/ProcessStateRecord;
    iget-object v8, v14, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 3100
    .local v8, "cstate":Lcom/android/server/am/ProcessStateRecord;
    if-ne v14, v13, :cond_19

    .line 3102
    return v10

    .line 3104
    :cond_19
    if-eqz p12, :cond_70

    .line 3105
    if-eqz p9, :cond_40

    .line 3106
    const/16 v16, 0x1

    const/16 v17, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move/from16 v2, p11

    move-object/from16 v3, p6

    move/from16 v4, p7

    move-wide/from16 v5, p4

    move/from16 v7, p8

    move-object/from16 v18, v8

    .end local v8    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    .local v18, "cstate":Lcom/android/server/am/ProcessStateRecord;
    move/from16 v8, v16

    move-object/from16 v16, v9

    .end local v9    # "state":Lcom/android/server/am/ProcessStateRecord;
    .local v16, "state":Lcom/android/server/am/ProcessStateRecord;
    move/from16 v9, p10

    move v12, v10

    move/from16 v10, v17

    invoke-virtual/range {v0 .. v10}, Lcom/android/server/am/OomAdjuster;->computeOomAdjLSP(Lcom/android/server/am/ProcessRecord;ILcom/android/server/am/ProcessRecord;ZJZZIZ)Z

    move-object/from16 v6, v18

    goto :goto_5a

    .line 3108
    .end local v16    # "state":Lcom/android/server/am/ProcessStateRecord;
    .end local v18    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    .restart local v8    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    .restart local v9    # "state":Lcom/android/server/am/ProcessStateRecord;
    :cond_40
    move-object/from16 v18, v8

    move-object/from16 v16, v9

    move v12, v10

    .end local v8    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    .end local v9    # "state":Lcom/android/server/am/ProcessStateRecord;
    .restart local v16    # "state":Lcom/android/server/am/ProcessStateRecord;
    .restart local v18    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    if-eqz p12, :cond_58

    .line 3109
    invoke-virtual/range {v18 .. v18}, Lcom/android/server/am/ProcessStateRecord;->getCurAdj()I

    move-result v0

    move-object/from16 v6, v18

    .end local v18    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    .local v6, "cstate":Lcom/android/server/am/ProcessStateRecord;
    invoke-virtual {v6, v0}, Lcom/android/server/am/ProcessStateRecord;->setCurRawAdj(I)V

    .line 3110
    invoke-virtual {v6}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v0

    invoke-virtual {v6, v0}, Lcom/android/server/am/ProcessStateRecord;->setCurRawProcState(I)V

    goto :goto_5a

    .line 3108
    .end local v6    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    .restart local v18    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    :cond_58
    move-object/from16 v6, v18

    .line 3113
    .end local v18    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    .restart local v6    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    :goto_5a
    invoke-virtual/range {v16 .. v16}, Lcom/android/server/am/ProcessStateRecord;->getCurRawProcState()I

    move-result v3

    invoke-virtual/range {v16 .. v16}, Lcom/android/server/am/ProcessStateRecord;->getCurRawAdj()I

    move-result v4

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object v2, v6

    move/from16 v5, p8

    invoke-direct/range {v0 .. v5}, Lcom/android/server/am/OomAdjuster;->shouldSkipDueToCycle(Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/ProcessStateRecord;IIZ)Z

    move-result v0

    if-eqz v0, :cond_74

    .line 3115
    return v12

    .line 3104
    .end local v6    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    .end local v16    # "state":Lcom/android/server/am/ProcessStateRecord;
    .restart local v8    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    .restart local v9    # "state":Lcom/android/server/am/ProcessStateRecord;
    :cond_70
    move-object v6, v8

    move-object/from16 v16, v9

    move v12, v10

    .line 3119
    .end local v8    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    .end local v9    # "state":Lcom/android/server/am/ProcessStateRecord;
    .restart local v6    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    .restart local v16    # "state":Lcom/android/server/am/ProcessStateRecord;
    :cond_74
    invoke-virtual {v6}, Lcom/android/server/am/ProcessStateRecord;->getCurRawAdj()I

    move-result v0

    .line 3120
    .local v0, "clientAdj":I
    invoke-virtual {v6}, Lcom/android/server/am/ProcessStateRecord;->getCurRawProcState()I

    move-result v1

    .line 3122
    .local v1, "clientProcState":I
    invoke-virtual/range {v16 .. v16}, Lcom/android/server/am/ProcessStateRecord;->getCurRawAdj()I

    move-result v2

    .line 3123
    .local v2, "adj":I
    invoke-virtual/range {v16 .. v16}, Lcom/android/server/am/ProcessStateRecord;->getCurRawProcState()I

    move-result v3

    .line 3124
    .local v3, "procState":I
    invoke-virtual/range {v16 .. v16}, Lcom/android/server/am/ProcessStateRecord;->getCurrentSchedulingGroup()I

    move-result v4

    .line 3125
    .local v4, "schedGroup":I
    invoke-virtual/range {v16 .. v16}, Lcom/android/server/am/ProcessStateRecord;->getCurCapability()I

    move-result v5

    .line 3127
    .local v5, "capability":I
    move v7, v2

    .line 3128
    .local v7, "prevRawAdj":I
    move v8, v3

    .line 3129
    .local v8, "prevProcState":I
    move v9, v4

    .line 3130
    .local v9, "prevSchedGroup":I
    move v10, v5

    .line 3132
    .local v10, "prevCapability":I
    iget-object v12, v13, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget v12, v12, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 3133
    .local v12, "appUid":I
    move/from16 v18, v10

    .end local v10    # "prevCapability":I
    .local v18, "prevCapability":I
    iget-object v10, v11, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget v10, v10, Lcom/android/server/am/ActivityManagerService;->mCurOomAdjUid:I

    .line 3138
    .local v10, "logUid":I
    invoke-virtual {v11, v14}, Lcom/android/server/am/OomAdjuster;->getBfslCapabilityFromClient(Lcom/android/server/am/ProcessRecord;)I

    move-result v19

    or-int v5, v5, v19

    .line 3140
    move/from16 v19, v9

    .end local v9    # "prevSchedGroup":I
    .local v19, "prevSchedGroup":I
    const/16 v9, 0x10

    if-lt v1, v9, :cond_a8

    .line 3143
    const/16 v1, 0x13

    .line 3145
    :cond_a8
    iget-object v9, v14, Lcom/android/server/am/ProcessRecord;->mOptRecord:Lcom/android/server/am/ProcessCachedOptimizerRecord;

    invoke-virtual {v9}, Lcom/android/server/am/ProcessCachedOptimizerRecord;->shouldNotFreeze()Z

    move-result v9

    move/from16 v20, v8

    .end local v8    # "prevProcState":I
    .local v20, "prevProcState":I
    const/4 v8, 0x1

    if-eqz v9, :cond_bc

    .line 3147
    iget-object v9, v13, Lcom/android/server/am/ProcessRecord;->mOptRecord:Lcom/android/server/am/ProcessCachedOptimizerRecord;

    invoke-virtual {v9, v8, v15}, Lcom/android/server/am/ProcessCachedOptimizerRecord;->setShouldNotFreeze(ZZ)Z

    move-result v9

    if-eqz v9, :cond_bc

    .line 3149
    return v8

    .line 3153
    :cond_bc
    const/4 v9, 0x4

    if-nez v15, :cond_e0

    .line 3154
    invoke-virtual/range {v16 .. v16}, Lcom/android/server/am/ProcessStateRecord;->isCurBoundByNonBgRestrictedApp()Z

    move-result v21

    if-nez v21, :cond_d9

    .line 3155
    invoke-virtual {v6}, Lcom/android/server/am/ProcessStateRecord;->isCurBoundByNonBgRestrictedApp()Z

    move-result v21

    if-nez v21, :cond_d9

    const/4 v8, 0x3

    if-le v1, v8, :cond_d9

    if-ne v1, v9, :cond_d7

    .line 3158
    invoke-virtual {v6}, Lcom/android/server/am/ProcessStateRecord;->isBackgroundRestricted()Z

    move-result v8

    if-nez v8, :cond_d7

    goto :goto_d9

    :cond_d7
    const/4 v8, 0x0

    goto :goto_da

    :cond_d9
    :goto_d9
    const/4 v8, 0x1

    .line 3154
    :goto_da
    move-object/from16 v9, v16

    .end local v16    # "state":Lcom/android/server/am/ProcessStateRecord;
    .local v9, "state":Lcom/android/server/am/ProcessStateRecord;
    invoke-virtual {v9, v8}, Lcom/android/server/am/ProcessStateRecord;->setCurBoundByNonBgRestrictedApp(Z)V

    goto :goto_e2

    .line 3153
    .end local v9    # "state":Lcom/android/server/am/ProcessStateRecord;
    .restart local v16    # "state":Lcom/android/server/am/ProcessStateRecord;
    :cond_e0
    move-object/from16 v9, v16

    .line 3161
    .end local v16    # "state":Lcom/android/server/am/ProcessStateRecord;
    .restart local v9    # "state":Lcom/android/server/am/ProcessStateRecord;
    :goto_e2
    const/4 v8, 0x0

    .line 3162
    .local v8, "adjType":Ljava/lang/String;
    if-le v2, v0, :cond_123

    .line 3163
    invoke-virtual {v9}, Lcom/android/server/am/ProcessStateRecord;->hasShownUi()Z

    move-result v16

    if-eqz v16, :cond_ff

    invoke-virtual {v9}, Lcom/android/server/am/ProcessStateRecord;->getCachedIsHomeProcess()Z

    move-result v16

    if-nez v16, :cond_ff

    move/from16 v16, v2

    .end local v2    # "adj":I
    .local v16, "adj":I
    const/16 v2, 0xc8

    if-le v0, v2, :cond_101

    .line 3165
    const-string v2, "cch-ui-provider"

    move/from16 v8, v16

    move-object/from16 v16, v2

    const/4 v2, 0x0

    .end local v8    # "adjType":Ljava/lang/String;
    .local v2, "adjType":Ljava/lang/String;
    goto :goto_113

    .line 3163
    .end local v16    # "adj":I
    .local v2, "adj":I
    .restart local v8    # "adjType":Ljava/lang/String;
    :cond_ff
    move/from16 v16, v2

    .line 3167
    .end local v2    # "adj":I
    .restart local v16    # "adj":I
    :cond_101
    move-object/from16 v17, v8

    const/4 v2, 0x0

    .end local v8    # "adjType":Ljava/lang/String;
    .local v17, "adjType":Ljava/lang/String;
    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 3168
    .end local v16    # "adj":I
    .local v8, "adj":I
    invoke-virtual {v9, v8, v15}, Lcom/android/server/am/ProcessStateRecord;->setCurRawAdj(IZ)Z

    move-result v16

    if-eqz v16, :cond_110

    .line 3170
    const/4 v2, 0x1

    return v2

    .line 3172
    :cond_110
    const-string/jumbo v16, "provider"

    .line 3175
    .end local v17    # "adjType":Ljava/lang/String;
    .local v16, "adjType":Ljava/lang/String;
    :goto_113
    invoke-virtual {v9}, Lcom/android/server/am/ProcessStateRecord;->isCached()Z

    move-result v17

    if-eqz v17, :cond_12c

    invoke-virtual {v6}, Lcom/android/server/am/ProcessStateRecord;->isCached()Z

    move-result v17

    if-nez v17, :cond_12c

    if-eqz v15, :cond_12c

    .line 3177
    const/4 v2, 0x1

    return v2

    .line 3162
    .end local v16    # "adjType":Ljava/lang/String;
    .restart local v2    # "adj":I
    .local v8, "adjType":Ljava/lang/String;
    :cond_123
    move/from16 v16, v2

    move-object/from16 v17, v8

    const/4 v2, 0x0

    .end local v2    # "adj":I
    .end local v8    # "adjType":Ljava/lang/String;
    .local v16, "adj":I
    .restart local v17    # "adjType":Ljava/lang/String;
    move/from16 v8, v16

    move-object/from16 v16, v17

    .line 3181
    .end local v17    # "adjType":Ljava/lang/String;
    .local v8, "adj":I
    .local v16, "adjType":Ljava/lang/String;
    :cond_12c
    const/4 v2, 0x4

    if-gt v1, v2, :cond_13f

    .line 3182
    if-nez v16, :cond_134

    .line 3183
    const-string/jumbo v16, "provider"

    .line 3185
    :cond_134
    const/4 v2, 0x2

    if-ne v1, v2, :cond_13b

    .line 3186
    const/4 v1, 0x3

    move-object/from16 v2, v16

    goto :goto_141

    .line 3188
    :cond_13b
    const/4 v1, 0x5

    move-object/from16 v2, v16

    goto :goto_141

    .line 3181
    :cond_13f
    move-object/from16 v2, v16

    .line 3192
    .end local v16    # "adjType":Ljava/lang/String;
    .local v2, "adjType":Ljava/lang/String;
    :goto_141
    if-nez v15, :cond_151

    .line 3193
    move/from16 v16, v0

    .end local v0    # "clientAdj":I
    .local v16, "clientAdj":I
    iget v0, v11, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    move/from16 v22, v7

    const/16 v17, 0x0

    move-object/from16 v7, p1

    .end local v7    # "prevRawAdj":I
    .local v22, "prevRawAdj":I
    invoke-virtual {v7, v1, v0}, Lcom/android/server/am/ContentProviderConnection;->trackProcState(II)V

    goto :goto_159

    .line 3192
    .end local v16    # "clientAdj":I
    .end local v22    # "prevRawAdj":I
    .restart local v0    # "clientAdj":I
    .restart local v7    # "prevRawAdj":I
    :cond_151
    move/from16 v16, v0

    move/from16 v22, v7

    const/16 v17, 0x0

    move-object/from16 v7, p1

    .line 3195
    .end local v0    # "clientAdj":I
    .end local v7    # "prevRawAdj":I
    .restart local v16    # "clientAdj":I
    .restart local v22    # "prevRawAdj":I
    :goto_159
    if-le v3, v1, :cond_164

    .line 3196
    move v3, v1

    .line 3197
    invoke-virtual {v9, v3, v15}, Lcom/android/server/am/ProcessStateRecord;->setCurRawProcState(IZ)Z

    move-result v0

    if-eqz v0, :cond_164

    .line 3199
    const/4 v0, 0x1

    return v0

    .line 3202
    :cond_164
    invoke-virtual {v6}, Lcom/android/server/am/ProcessStateRecord;->getCurrentSchedulingGroup()I

    move-result v0

    if-le v0, v4, :cond_16b

    .line 3203
    const/4 v4, 0x2

    .line 3205
    :cond_16b
    if-eqz v2, :cond_1ce

    if-nez v15, :cond_1ce

    .line 3206
    invoke-virtual {v9, v2}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 3207
    const/4 v0, 0x1

    invoke-virtual {v9, v0}, Lcom/android/server/am/ProcessStateRecord;->setAdjTypeCode(I)V

    .line 3209
    invoke-virtual {v9, v14}, Lcom/android/server/am/ProcessStateRecord;->setAdjSource(Ljava/lang/Object;)V

    .line 3210
    invoke-virtual {v9, v1}, Lcom/android/server/am/ProcessStateRecord;->setAdjSourceProcState(I)V

    .line 3211
    iget-object v0, v7, Lcom/android/server/am/ContentProviderConnection;->provider:Lcom/android/server/am/ContentProviderRecord;

    iget-object v0, v0, Lcom/android/server/am/ContentProviderRecord;->name:Landroid/content/ComponentName;

    invoke-virtual {v9, v0}, Lcom/android/server/am/ProcessStateRecord;->setAdjTarget(Ljava/lang/Object;)V

    .line 3212
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ_REASON:Z

    if-nez v0, :cond_189

    if-ne v10, v12, :cond_18a

    :cond_189
    goto :goto_18f

    :cond_18a
    move/from16 v23, v1

    move-object/from16 v24, v6

    goto :goto_1d2

    .line 3213
    :goto_18f
    sget-object v0, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    move/from16 v23, v1

    .end local v1    # "clientProcState":I
    .local v23, "clientProcState":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v24, v6

    .end local v6    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    .local v24, "cstate":Lcom/android/server/am/ProcessStateRecord;
    const-string v6, "Raise to "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ": "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, ", due to "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " adj="

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " procState="

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3216
    invoke-static {v3}, Lcom/android/server/am/ProcessList;->makeProcStateString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3213
    invoke-virtual {v11, v0, v1}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1d2

    .line 3205
    .end local v23    # "clientProcState":I
    .end local v24    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    .restart local v1    # "clientProcState":I
    .restart local v6    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    :cond_1ce
    move/from16 v23, v1

    move-object/from16 v24, v6

    .line 3221
    .end local v1    # "clientProcState":I
    .end local v6    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    .restart local v23    # "clientProcState":I
    .restart local v24    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    :goto_1d2
    const/4 v0, 0x5

    if-le v3, v0, :cond_1d7

    .line 3222
    and-int/lit8 v5, v5, -0x11

    .line 3225
    :cond_1d7
    if-eqz v15, :cond_207

    move/from16 v0, v22

    .end local v22    # "prevRawAdj":I
    .local v0, "prevRawAdj":I
    if-lt v8, v0, :cond_1fc

    move/from16 v1, v20

    .end local v20    # "prevProcState":I
    .local v1, "prevProcState":I
    if-lt v3, v1, :cond_1f5

    move/from16 v6, v19

    .end local v19    # "prevSchedGroup":I
    .local v6, "prevSchedGroup":I
    if-gt v4, v6, :cond_1f0

    move-object/from16 v19, v2

    move/from16 v2, v18

    .end local v18    # "prevCapability":I
    .local v2, "prevCapability":I
    .local v19, "adjType":Ljava/lang/String;
    if-eq v5, v2, :cond_211

    and-int v7, v5, v2

    if-ne v7, v2, :cond_211

    :goto_1ef
    goto :goto_205

    .end local v19    # "adjType":Ljava/lang/String;
    .local v2, "adjType":Ljava/lang/String;
    .restart local v18    # "prevCapability":I
    :cond_1f0
    move-object/from16 v19, v2

    move/from16 v2, v18

    .end local v18    # "prevCapability":I
    .local v2, "prevCapability":I
    .restart local v19    # "adjType":Ljava/lang/String;
    goto :goto_1ef

    .end local v6    # "prevSchedGroup":I
    .local v2, "adjType":Ljava/lang/String;
    .restart local v18    # "prevCapability":I
    .local v19, "prevSchedGroup":I
    :cond_1f5
    move/from16 v6, v19

    move-object/from16 v19, v2

    move/from16 v2, v18

    .end local v18    # "prevCapability":I
    .local v2, "prevCapability":I
    .restart local v6    # "prevSchedGroup":I
    .local v19, "adjType":Ljava/lang/String;
    goto :goto_1ef

    .end local v1    # "prevProcState":I
    .end local v6    # "prevSchedGroup":I
    .local v2, "adjType":Ljava/lang/String;
    .restart local v18    # "prevCapability":I
    .local v19, "prevSchedGroup":I
    .restart local v20    # "prevProcState":I
    :cond_1fc
    move/from16 v6, v19

    move/from16 v1, v20

    move-object/from16 v19, v2

    move/from16 v2, v18

    .end local v18    # "prevCapability":I
    .end local v20    # "prevProcState":I
    .restart local v1    # "prevProcState":I
    .local v2, "prevCapability":I
    .restart local v6    # "prevSchedGroup":I
    .local v19, "adjType":Ljava/lang/String;
    goto :goto_1ef

    .line 3228
    :goto_205
    const/4 v7, 0x1

    return v7

    .line 3225
    .end local v0    # "prevRawAdj":I
    .end local v1    # "prevProcState":I
    .end local v6    # "prevSchedGroup":I
    .local v2, "adjType":Ljava/lang/String;
    .restart local v18    # "prevCapability":I
    .local v19, "prevSchedGroup":I
    .restart local v20    # "prevProcState":I
    .restart local v22    # "prevRawAdj":I
    :cond_207
    move/from16 v6, v19

    move/from16 v1, v20

    move/from16 v0, v22

    move-object/from16 v19, v2

    move/from16 v2, v18

    .line 3231
    .end local v18    # "prevCapability":I
    .end local v20    # "prevProcState":I
    .end local v22    # "prevRawAdj":I
    .restart local v0    # "prevRawAdj":I
    .restart local v1    # "prevProcState":I
    .local v2, "prevCapability":I
    .restart local v6    # "prevSchedGroup":I
    .local v19, "adjType":Ljava/lang/String;
    :cond_211
    if-ge v8, v0, :cond_217

    .line 3232
    invoke-virtual {v11, v13, v8, v0, v4}, Lcom/android/server/am/OomAdjuster;->setIntermediateAdjLSP(Lcom/android/server/am/ProcessRecord;III)I

    move-result v4

    .line 3234
    :cond_217
    if-ge v3, v1, :cond_21c

    .line 3235
    invoke-virtual {v11, v13, v3, v1}, Lcom/android/server/am/OomAdjuster;->setIntermediateProcStateLSP(Lcom/android/server/am/ProcessRecord;II)V

    .line 3237
    :cond_21c
    if-le v4, v6, :cond_221

    .line 3238
    invoke-virtual {v11, v9, v4}, Lcom/android/server/am/OomAdjuster;->setIntermediateSchedGroupLSP(Lcom/android/server/am/ProcessStateRecord;I)V

    .line 3240
    :cond_221
    invoke-virtual {v9, v5}, Lcom/android/server/am/ProcessStateRecord;->setCurCapability(I)V

    .line 3242
    return v17
.end method

.method public computeServiceHostOomAdjLSP(Lcom/android/server/am/ConnectionRecord;Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/ProcessRecord;JLcom/android/server/am/ProcessRecord;ZZZIIZZ)Z
    .registers 47
    .param p1, "cr"    # Lcom/android/server/am/ConnectionRecord;
    .param p2, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p3, "client"    # Lcom/android/server/am/ProcessRecord;
    .param p4, "now"    # J
    .param p6, "topApp"    # Lcom/android/server/am/ProcessRecord;
    .param p7, "doingAll"    # Z
    .param p8, "cycleReEval"    # Z
    .param p9, "computeClients"    # Z
    .param p10, "oomAdjReason"    # I
    .param p11, "cachedAdj"    # I
    .param p12, "couldRecurse"    # Z
    .param p13, "dryRun"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 2649
    move-object/from16 v11, p0

    move-object/from16 v12, p1

    move-object/from16 v13, p2

    move/from16 v14, p13

    invoke-virtual/range {p2 .. p2}, Lcom/android/server/am/ProcessRecord;->isPendingFinishAttach()Z

    move-result v0

    const/4 v15, 0x0

    if-eqz v0, :cond_10

    .line 2651
    return v15

    .line 2654
    :cond_10
    iget-object v10, v13, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 2655
    .local v10, "state":Lcom/android/server/am/ProcessStateRecord;
    move-object/from16 v0, p3

    iget-object v1, v0, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 2656
    .local v1, "cstate":Lcom/android/server/am/ProcessStateRecord;
    const/16 v16, 0x0

    .line 2658
    .local v16, "updated":Z
    if-eqz p12, :cond_6a

    .line 2659
    iget-boolean v2, v13, Lcom/android/server/am/ProcessRecord;->isSdkSandbox:Z

    if-eqz v2, :cond_2e

    iget-object v2, v12, Lcom/android/server/am/ConnectionRecord;->binding:Lcom/android/server/am/AppBindRecord;

    iget-object v2, v2, Lcom/android/server/am/AppBindRecord;->attributedClient:Lcom/android/server/am/ProcessRecord;

    if-eqz v2, :cond_2e

    .line 2662
    iget-object v2, v12, Lcom/android/server/am/ConnectionRecord;->binding:Lcom/android/server/am/AppBindRecord;

    iget-object v0, v2, Lcom/android/server/am/AppBindRecord;->attributedClient:Lcom/android/server/am/ProcessRecord;

    .line 2663
    .end local p3    # "client":Lcom/android/server/am/ProcessRecord;
    .local v0, "client":Lcom/android/server/am/ProcessRecord;
    iget-object v1, v0, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    move-object/from16 v17, v0

    move-object v9, v1

    goto :goto_31

    .line 2665
    .end local v0    # "client":Lcom/android/server/am/ProcessRecord;
    .restart local p3    # "client":Lcom/android/server/am/ProcessRecord;
    :cond_2e
    move-object/from16 v17, v0

    move-object v9, v1

    .end local v1    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    .end local p3    # "client":Lcom/android/server/am/ProcessRecord;
    .local v9, "cstate":Lcom/android/server/am/ProcessStateRecord;
    .local v17, "client":Lcom/android/server/am/ProcessRecord;
    :goto_31
    if-eqz p9, :cond_52

    .line 2666
    const/4 v8, 0x1

    const/16 v18, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    move/from16 v2, p11

    move-object/from16 v3, p6

    move/from16 v4, p7

    move-wide/from16 v5, p4

    move/from16 v7, p8

    move-object/from16 p3, v9

    .end local v9    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    .local p3, "cstate":Lcom/android/server/am/ProcessStateRecord;
    move/from16 v9, p10

    move-object/from16 v19, v10

    .end local v10    # "state":Lcom/android/server/am/ProcessStateRecord;
    .local v19, "state":Lcom/android/server/am/ProcessStateRecord;
    move/from16 v10, v18

    invoke-virtual/range {v0 .. v10}, Lcom/android/server/am/OomAdjuster;->computeOomAdjLSP(Lcom/android/server/am/ProcessRecord;ILcom/android/server/am/ProcessRecord;ZJZZIZ)Z

    move-object/from16 v1, p3

    goto :goto_66

    .line 2669
    .end local v19    # "state":Lcom/android/server/am/ProcessStateRecord;
    .end local p3    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    .restart local v9    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    .restart local v10    # "state":Lcom/android/server/am/ProcessStateRecord;
    :cond_52
    move-object/from16 p3, v9

    move-object/from16 v19, v10

    .end local v9    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    .end local v10    # "state":Lcom/android/server/am/ProcessStateRecord;
    .restart local v19    # "state":Lcom/android/server/am/ProcessStateRecord;
    .restart local p3    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    invoke-virtual/range {p3 .. p3}, Lcom/android/server/am/ProcessStateRecord;->getCurAdj()I

    move-result v0

    move-object/from16 v1, p3

    .end local p3    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    .restart local v1    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    invoke-virtual {v1, v0}, Lcom/android/server/am/ProcessStateRecord;->setCurRawAdj(I)V

    .line 2670
    invoke-virtual {v1}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/server/am/ProcessStateRecord;->setCurRawProcState(I)V

    .line 2674
    .end local v1    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    .restart local p3    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    :goto_66
    move-object v7, v1

    move-object/from16 v6, v17

    .end local p3    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    .restart local v1    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    goto :goto_6e

    .line 2658
    .end local v17    # "client":Lcom/android/server/am/ProcessRecord;
    .end local v19    # "state":Lcom/android/server/am/ProcessStateRecord;
    .restart local v10    # "state":Lcom/android/server/am/ProcessStateRecord;
    .local p3, "client":Lcom/android/server/am/ProcessRecord;
    :cond_6a
    move-object/from16 v19, v10

    .end local v10    # "state":Lcom/android/server/am/ProcessStateRecord;
    .restart local v19    # "state":Lcom/android/server/am/ProcessStateRecord;
    move-object v6, v0

    move-object v7, v1

    .line 2674
    .end local v1    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    .end local p3    # "client":Lcom/android/server/am/ProcessRecord;
    .local v6, "client":Lcom/android/server/am/ProcessRecord;
    .local v7, "cstate":Lcom/android/server/am/ProcessStateRecord;
    :goto_6e
    invoke-virtual {v7}, Lcom/android/server/am/ProcessStateRecord;->getCurRawAdj()I

    move-result v8

    .line 2675
    .local v8, "clientAdj":I
    invoke-virtual {v7}, Lcom/android/server/am/ProcessStateRecord;->getCurRawProcState()I

    move-result v9

    .line 2677
    .local v9, "clientProcState":I
    const/4 v10, 0x2

    if-ge v9, v10, :cond_7b

    const/4 v0, 0x1

    goto :goto_7c

    :cond_7b
    move v0, v15

    :goto_7c
    move/from16 v17, v0

    .line 2679
    .local v17, "clientIsSystem":Z
    invoke-virtual/range {v19 .. v19}, Lcom/android/server/am/ProcessStateRecord;->getCurRawAdj()I

    move-result v4

    .line 2680
    .local v4, "adj":I
    invoke-virtual/range {v19 .. v19}, Lcom/android/server/am/ProcessStateRecord;->getCurRawProcState()I

    move-result v18

    .line 2681
    .local v18, "procState":I
    invoke-virtual/range {v19 .. v19}, Lcom/android/server/am/ProcessStateRecord;->getCurrentSchedulingGroup()I

    move-result v20

    .line 2682
    .local v20, "schedGroup":I
    invoke-virtual/range {v19 .. v19}, Lcom/android/server/am/ProcessStateRecord;->getCurCapability()I

    move-result v0

    .line 2684
    .local v0, "capability":I
    move v3, v4

    .line 2685
    .local v3, "prevRawAdj":I
    move/from16 v2, v18

    .line 2686
    .local v2, "prevProcState":I
    move/from16 v1, v20

    .line 2687
    .local v1, "prevSchedGroup":I
    move/from16 p3, v0

    .line 2689
    .local p3, "prevCapability":I
    iget-object v10, v13, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget v10, v10, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 2690
    .local v10, "appUid":I
    iget-object v15, v11, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget v15, v15, Lcom/android/server/am/ActivityManagerService;->mCurOomAdjUid:I

    .line 2692
    .local v15, "logUid":I
    if-nez v14, :cond_c6

    .line 2693
    invoke-virtual/range {v19 .. v19}, Lcom/android/server/am/ProcessStateRecord;->isCurBoundByNonBgRestrictedApp()Z

    move-result v24

    if-nez v24, :cond_bc

    .line 2694
    invoke-virtual {v7}, Lcom/android/server/am/ProcessStateRecord;->isCurBoundByNonBgRestrictedApp()Z

    move-result v24

    if-nez v24, :cond_ba

    const/4 v5, 0x3

    if-le v9, v5, :cond_ba

    const/4 v5, 0x4

    if-ne v9, v5, :cond_b8

    .line 2697
    invoke-virtual {v7}, Lcom/android/server/am/ProcessStateRecord;->isBackgroundRestricted()Z

    move-result v24

    if-nez v24, :cond_b8

    goto :goto_bd

    :cond_b8
    const/4 v5, 0x0

    goto :goto_be

    .line 2694
    :cond_ba
    const/4 v5, 0x4

    goto :goto_bd

    .line 2693
    :cond_bc
    const/4 v5, 0x4

    .line 2697
    :goto_bd
    const/4 v5, 0x1

    .line 2693
    :goto_be
    move/from16 v25, v10

    move-object/from16 v10, v19

    .end local v19    # "state":Lcom/android/server/am/ProcessStateRecord;
    .local v10, "state":Lcom/android/server/am/ProcessStateRecord;
    .local v25, "appUid":I
    invoke-virtual {v10, v5}, Lcom/android/server/am/ProcessStateRecord;->setCurBoundByNonBgRestrictedApp(Z)V

    goto :goto_ca

    .line 2692
    .end local v25    # "appUid":I
    .local v10, "appUid":I
    .restart local v19    # "state":Lcom/android/server/am/ProcessStateRecord;
    :cond_c6
    move/from16 v25, v10

    move-object/from16 v10, v19

    .line 2700
    .end local v19    # "state":Lcom/android/server/am/ProcessStateRecord;
    .local v10, "state":Lcom/android/server/am/ProcessStateRecord;
    .restart local v25    # "appUid":I
    :goto_ca
    iget-object v5, v6, Lcom/android/server/am/ProcessRecord;->mOptRecord:Lcom/android/server/am/ProcessCachedOptimizerRecord;

    invoke-virtual {v5}, Lcom/android/server/am/ProcessCachedOptimizerRecord;->shouldNotFreeze()Z

    move-result v5

    if-eqz v5, :cond_de

    .line 2702
    iget-object v5, v13, Lcom/android/server/am/ProcessRecord;->mOptRecord:Lcom/android/server/am/ProcessCachedOptimizerRecord;

    move/from16 v19, v15

    const/4 v15, 0x1

    .end local v15    # "logUid":I
    .local v19, "logUid":I
    invoke-virtual {v5, v15, v14}, Lcom/android/server/am/ProcessCachedOptimizerRecord;->setShouldNotFreeze(ZZ)Z

    move-result v5

    if-eqz v5, :cond_e1

    .line 2704
    return v15

    .line 2700
    .end local v19    # "logUid":I
    .restart local v15    # "logUid":I
    :cond_de
    move/from16 v19, v15

    const/4 v15, 0x1

    .line 2708
    .end local v15    # "logUid":I
    .restart local v19    # "logUid":I
    :cond_e1
    const/16 v23, 0x0

    .line 2713
    .local v23, "trackedProcState":Z
    invoke-virtual {v11, v6}, Lcom/android/server/am/OomAdjuster;->getBfslCapabilityFromClient(Lcom/android/server/am/ProcessRecord;)I

    move-result v5

    or-int/2addr v0, v5

    .line 2715
    const/16 v5, 0x20

    invoke-virtual {v12, v5}, Lcom/android/server/am/ConnectionRecord;->notHasFlag(I)Z

    move-result v26

    if-eqz v26, :cond_408

    .line 2716
    const/16 v15, 0x1000

    invoke-virtual {v12, v15}, Lcom/android/server/am/ConnectionRecord;->hasFlag(I)Z

    move-result v28

    if-eqz v28, :cond_fe

    .line 2717
    invoke-virtual {v7}, Lcom/android/server/am/ProcessStateRecord;->getCurCapability()I

    move-result v28

    or-int v0, v0, v28

    .line 2725
    :cond_fe
    invoke-virtual {v7}, Lcom/android/server/am/ProcessStateRecord;->getCurCapability()I

    move-result v28

    const/16 v15, 0x8

    and-int/lit8 v28, v28, 0x8

    if-eqz v28, :cond_118

    .line 2727
    const/4 v5, 0x5

    if-gt v9, v5, :cond_116

    .line 2729
    const/high16 v5, 0x20000

    invoke-virtual {v12, v5}, Lcom/android/server/am/ConnectionRecord;->hasFlag(I)Z

    move-result v5

    if-eqz v5, :cond_118

    .line 2730
    or-int/lit8 v0, v0, 0x8

    goto :goto_118

    .line 2733
    :cond_116
    or-int/lit8 v0, v0, 0x8

    .line 2736
    :cond_118
    :goto_118
    invoke-virtual {v7}, Lcom/android/server/am/ProcessStateRecord;->getCurCapability()I

    move-result v5

    const/16 v27, 0x20

    and-int/lit8 v5, v5, 0x20

    if-eqz v5, :cond_13a

    .line 2738
    const/4 v5, 0x6

    if-gt v9, v5, :cond_136

    .line 2740
    move/from16 v27, v1

    move v5, v2

    .end local v1    # "prevSchedGroup":I
    .end local v2    # "prevProcState":I
    .local v5, "prevProcState":I
    .local v27, "prevSchedGroup":I
    const-wide v1, 0x100000000L

    invoke-virtual {v12, v1, v2}, Lcom/android/server/am/ConnectionRecord;->hasFlag(J)Z

    move-result v1

    if-eqz v1, :cond_13d

    .line 2741
    or-int/lit8 v0, v0, 0x20

    goto :goto_13d

    .line 2738
    .end local v5    # "prevProcState":I
    .end local v27    # "prevSchedGroup":I
    .restart local v1    # "prevSchedGroup":I
    .restart local v2    # "prevProcState":I
    :cond_136
    move/from16 v27, v1

    move v5, v2

    .end local v1    # "prevSchedGroup":I
    .end local v2    # "prevProcState":I
    .restart local v5    # "prevProcState":I
    .restart local v27    # "prevSchedGroup":I
    goto :goto_13d

    .line 2736
    .end local v5    # "prevProcState":I
    .end local v27    # "prevSchedGroup":I
    .restart local v1    # "prevSchedGroup":I
    .restart local v2    # "prevProcState":I
    :cond_13a
    move/from16 v27, v1

    move v5, v2

    .line 2748
    .end local v1    # "prevSchedGroup":I
    .end local v2    # "prevProcState":I
    .restart local v5    # "prevProcState":I
    .restart local v27    # "prevSchedGroup":I
    :cond_13d
    :goto_13d
    invoke-virtual {v7}, Lcom/android/server/am/ProcessStateRecord;->getCurCapability()I

    move-result v1

    const/16 v2, 0x40

    and-int/2addr v1, v2

    if-eqz v1, :cond_14f

    .line 2750
    iget-boolean v1, v13, Lcom/android/server/am/ProcessRecord;->isSdkSandbox:Z

    if-eqz v1, :cond_14f

    .line 2751
    or-int/lit8 v0, v0, 0x40

    move/from16 v29, v0

    goto :goto_151

    .line 2755
    :cond_14f
    move/from16 v29, v0

    .end local v0    # "capability":I
    .local v29, "capability":I
    :goto_151
    if-eqz p12, :cond_170

    move-object/from16 v0, p0

    move/from16 v2, v27

    .end local v27    # "prevSchedGroup":I
    .local v2, "prevSchedGroup":I
    move-object/from16 v1, p2

    move/from16 v30, v2

    .end local v2    # "prevSchedGroup":I
    .local v30, "prevSchedGroup":I
    move-object v2, v7

    move/from16 v31, v3

    .end local v3    # "prevRawAdj":I
    .local v31, "prevRawAdj":I
    move/from16 v3, v18

    move/from16 v27, v4

    .end local v4    # "adj":I
    .local v27, "adj":I
    move/from16 v32, v5

    const/16 v15, 0x384

    .end local v5    # "prevProcState":I
    .local v32, "prevProcState":I
    move/from16 v5, p8

    invoke-direct/range {v0 .. v5}, Lcom/android/server/am/OomAdjuster;->shouldSkipDueToCycle(Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/ProcessStateRecord;IIZ)Z

    move-result v0

    if-eqz v0, :cond_17a

    .line 2756
    const/4 v0, 0x0

    return v0

    .line 2755
    .end local v30    # "prevSchedGroup":I
    .end local v31    # "prevRawAdj":I
    .end local v32    # "prevProcState":I
    .restart local v3    # "prevRawAdj":I
    .restart local v4    # "adj":I
    .restart local v5    # "prevProcState":I
    .local v27, "prevSchedGroup":I
    :cond_170
    move/from16 v31, v3

    move/from16 v32, v5

    move/from16 v30, v27

    const/16 v15, 0x384

    move/from16 v27, v4

    .line 2759
    .end local v3    # "prevRawAdj":I
    .end local v4    # "adj":I
    .end local v5    # "prevProcState":I
    .local v27, "adj":I
    .restart local v30    # "prevSchedGroup":I
    .restart local v31    # "prevRawAdj":I
    .restart local v32    # "prevProcState":I
    :cond_17a
    const/16 v0, 0x10

    if-lt v9, v0, :cond_180

    .line 2763
    const/16 v9, 0x13

    .line 2765
    :cond_180
    const/4 v1, 0x0

    .line 2766
    .local v1, "adjType":Ljava/lang/String;
    invoke-virtual {v12, v0}, Lcom/android/server/am/ConnectionRecord;->hasFlag(I)Z

    move-result v2

    if-eqz v2, :cond_1cd

    .line 2768
    if-ge v8, v15, :cond_193

    .line 2769
    iget-object v0, v13, Lcom/android/server/am/ProcessRecord;->mOptRecord:Lcom/android/server/am/ProcessCachedOptimizerRecord;

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v14}, Lcom/android/server/am/ProcessCachedOptimizerRecord;->setShouldNotFreeze(ZZ)Z

    move-result v0

    if-eqz v0, :cond_193

    .line 2771
    return v2

    .line 2776
    :cond_193
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->hasShownUi()Z

    move-result v0

    if-eqz v0, :cond_1b3

    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getCachedIsHomeProcess()Z

    move-result v0

    if-nez v0, :cond_1b3

    .line 2781
    move/from16 v2, v27

    .end local v27    # "adj":I
    .local v2, "adj":I
    if-le v2, v8, :cond_1a5

    .line 2782
    const-string v1, "cch-bound-ui-services"

    .line 2785
    :cond_1a5
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->isCached()Z

    move-result v0

    if-eqz v0, :cond_1af

    if-eqz v14, :cond_1af

    .line 2787
    const/4 v0, 0x1

    return v0

    .line 2790
    :cond_1af
    move v8, v2

    .line 2791
    move/from16 v9, v18

    goto :goto_1d1

    .line 2776
    .end local v2    # "adj":I
    .restart local v27    # "adj":I
    :cond_1b3
    move/from16 v2, v27

    .line 2793
    .end local v27    # "adj":I
    .restart local v2    # "adj":I
    iget-object v0, v12, Lcom/android/server/am/ConnectionRecord;->binding:Lcom/android/server/am/AppBindRecord;

    iget-object v0, v0, Lcom/android/server/am/AppBindRecord;->service:Lcom/android/server/am/ServiceRecord;

    iget-wide v3, v0, Lcom/android/server/am/ServiceRecord;->lastActivity:J

    iget-object v0, v11, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    move-object v5, v1

    .end local v1    # "adjType":Ljava/lang/String;
    .local v5, "adjType":Ljava/lang/String;
    iget-wide v0, v0, Lcom/android/server/am/ActivityManagerConstants;->MAX_SERVICE_INACTIVITY:J

    add-long/2addr v3, v0

    cmp-long v0, p4, v3

    if-ltz v0, :cond_1d0

    .line 2800
    if-le v2, v8, :cond_1ca

    .line 2801
    const-string v1, "cch-bound-services"

    .end local v5    # "adjType":Ljava/lang/String;
    .restart local v1    # "adjType":Ljava/lang/String;
    goto :goto_1cb

    .line 2800
    .end local v1    # "adjType":Ljava/lang/String;
    .restart local v5    # "adjType":Ljava/lang/String;
    :cond_1ca
    move-object v1, v5

    .line 2803
    .end local v5    # "adjType":Ljava/lang/String;
    .restart local v1    # "adjType":Ljava/lang/String;
    :goto_1cb
    move v8, v2

    goto :goto_1d1

    .line 2766
    .end local v2    # "adj":I
    .restart local v27    # "adj":I
    :cond_1cd
    move-object v5, v1

    move/from16 v2, v27

    .line 2807
    .end local v1    # "adjType":Ljava/lang/String;
    .end local v27    # "adj":I
    .restart local v2    # "adj":I
    .restart local v5    # "adjType":Ljava/lang/String;
    :cond_1d0
    move-object v1, v5

    .end local v5    # "adjType":Ljava/lang/String;
    .restart local v1    # "adjType":Ljava/lang/String;
    :goto_1d1
    const/high16 v0, 0x10000000

    if-le v2, v8, :cond_2ac

    .line 2815
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->hasShownUi()Z

    move-result v3

    const/16 v4, 0xc8

    if-eqz v3, :cond_1f4

    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->getCachedIsHomeProcess()Z

    move-result v3

    if-nez v3, :cond_1f4

    if-le v8, v4, :cond_1f4

    .line 2817
    if-lt v2, v15, :cond_1f1

    .line 2818
    const-string v1, "cch-bound-ui-services"

    move v4, v2

    move/from16 v2, v18

    move/from16 v3, v20

    const/4 v15, 0x4

    goto/16 :goto_2b2

    .line 2817
    :cond_1f1
    const/4 v15, 0x4

    goto/16 :goto_2ad

    .line 2822
    :cond_1f4
    const/16 v3, 0x64

    .line 2823
    .local v3, "lbAdj":I
    const/16 v5, 0x48

    invoke-virtual {v12, v5}, Lcom/android/server/am/ConnectionRecord;->hasFlag(I)Z

    move-result v5

    if-eqz v5, :cond_219

    .line 2825
    const/16 v4, -0x2bc

    if-lt v8, v4, :cond_206

    .line 2826
    move v4, v8

    const/4 v15, 0x4

    .local v4, "newAdj":I
    goto/16 :goto_287

    .line 2829
    .end local v4    # "newAdj":I
    :cond_206
    const/16 v4, -0x2bc

    .line 2830
    .restart local v4    # "newAdj":I
    const/16 v20, 0x2

    .line 2831
    const/4 v5, 0x0

    .line 2832
    .end local v18    # "procState":I
    .local v5, "procState":I
    if-nez v14, :cond_212

    .line 2833
    iget v15, v11, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    invoke-virtual {v12, v5, v15}, Lcom/android/server/am/ConnectionRecord;->trackProcState(II)V

    .line 2835
    :cond_212
    const/16 v23, 0x1

    move/from16 v18, v5

    const/4 v15, 0x4

    goto/16 :goto_287

    .line 2837
    .end local v4    # "newAdj":I
    .end local v5    # "procState":I
    .restart local v18    # "procState":I
    :cond_219
    const/16 v5, 0x100

    invoke-virtual {v12, v5}, Lcom/android/server/am/ConnectionRecord;->hasFlag(I)Z

    move-result v5

    if-eqz v5, :cond_22d

    if-gt v8, v4, :cond_22d

    const/16 v5, 0xfa

    move v3, v5

    if-lt v2, v5, :cond_22d

    .line 2840
    const/16 v4, 0xfa

    const/4 v15, 0x4

    .restart local v4    # "newAdj":I
    goto/16 :goto_287

    .line 2841
    .end local v4    # "newAdj":I
    :cond_22d
    const/high16 v5, 0x10000

    invoke-virtual {v12, v5}, Lcom/android/server/am/ConnectionRecord;->hasFlag(I)Z

    move-result v15

    if-eqz v15, :cond_244

    .line 2842
    const/4 v15, 0x4

    invoke-virtual {v12, v15}, Lcom/android/server/am/ConnectionRecord;->notHasFlag(I)Z

    move-result v24

    if-eqz v24, :cond_245

    if-ge v8, v4, :cond_245

    move v3, v4

    if-lt v2, v4, :cond_245

    .line 2847
    const/16 v4, 0xc9

    .restart local v4    # "newAdj":I
    goto :goto_287

    .line 2841
    .end local v4    # "newAdj":I
    :cond_244
    const/4 v15, 0x4

    .line 2848
    :cond_245
    invoke-virtual {v12, v5}, Lcom/android/server/am/ConnectionRecord;->hasFlag(I)Z

    move-result v5

    nop

    if-eqz v5, :cond_25c

    .line 2849
    invoke-virtual {v12, v15}, Lcom/android/server/am/ConnectionRecord;->hasFlag(I)Z

    move-result v5

    if-eqz v5, :cond_25c

    if-ge v8, v4, :cond_25c

    const/16 v5, 0xe3

    move v3, v5

    if-lt v2, v5, :cond_25c

    .line 2855
    const/16 v4, 0xe3

    .restart local v4    # "newAdj":I
    goto :goto_287

    .line 2856
    .end local v4    # "newAdj":I
    :cond_25c
    const/high16 v5, 0x40000000    # 2.0f

    invoke-virtual {v12, v5}, Lcom/android/server/am/ConnectionRecord;->hasFlag(I)Z

    move-result v5

    if-eqz v5, :cond_26c

    if-ge v8, v4, :cond_26c

    move v3, v4

    if-lt v2, v4, :cond_26c

    .line 2859
    const/16 v4, 0xc8

    .restart local v4    # "newAdj":I
    goto :goto_287

    .line 2860
    .end local v4    # "newAdj":I
    :cond_26c
    if-lt v8, v4, :cond_270

    .line 2861
    move v4, v8

    .restart local v4    # "newAdj":I
    goto :goto_287

    .line 2862
    .end local v4    # "newAdj":I
    :cond_270
    invoke-virtual {v12, v0}, Lcom/android/server/am/ConnectionRecord;->hasFlag(I)Z

    move-result v4

    const/16 v5, 0x64

    if-eqz v4, :cond_27f

    if-gt v8, v5, :cond_27f

    if-le v2, v5, :cond_27f

    .line 2865
    const/16 v4, 0x64

    .restart local v4    # "newAdj":I
    goto :goto_287

    .line 2867
    .end local v4    # "newAdj":I
    :cond_27f
    if-le v2, v5, :cond_286

    .line 2869
    invoke-static {v8, v3}, Ljava/lang/Math;->max(II)I

    move-result v4

    .restart local v4    # "newAdj":I
    goto :goto_287

    .line 2871
    .end local v4    # "newAdj":I
    :cond_286
    move v4, v2

    .line 2875
    .restart local v4    # "newAdj":I
    :goto_287
    invoke-virtual {v7}, Lcom/android/server/am/ProcessStateRecord;->isCached()Z

    move-result v5

    if-nez v5, :cond_297

    .line 2876
    invoke-virtual {v10}, Lcom/android/server/am/ProcessStateRecord;->isCached()Z

    move-result v5

    if-eqz v5, :cond_297

    if-eqz v14, :cond_297

    .line 2878
    const/4 v0, 0x1

    return v0

    .line 2882
    :cond_297
    if-le v2, v4, :cond_2a6

    .line 2883
    move v2, v4

    .line 2884
    invoke-virtual {v10, v2, v14}, Lcom/android/server/am/ProcessStateRecord;->setCurRawAdj(IZ)Z

    .line 2887
    const-string/jumbo v1, "service"

    move v4, v2

    move/from16 v2, v18

    move/from16 v3, v20

    goto :goto_2b2

    .line 2882
    :cond_2a6
    move v4, v2

    move/from16 v2, v18

    move/from16 v3, v20

    goto :goto_2b2

    .line 2807
    .end local v3    # "lbAdj":I
    .end local v4    # "newAdj":I
    :cond_2ac
    const/4 v15, 0x4

    .line 2891
    :goto_2ad
    move v4, v2

    move/from16 v2, v18

    move/from16 v3, v20

    .end local v18    # "procState":I
    .end local v20    # "schedGroup":I
    .local v2, "procState":I
    .local v3, "schedGroup":I
    .local v4, "adj":I
    :goto_2b2
    const v5, 0x800004

    invoke-virtual {v12, v5}, Lcom/android/server/am/ConnectionRecord;->notHasFlag(I)Z

    move-result v5

    if-eqz v5, :cond_31c

    .line 2896
    invoke-virtual {v7}, Lcom/android/server/am/ProcessStateRecord;->getCurrentSchedulingGroup()I

    move-result v5

    .line 2897
    .local v5, "curSchedGroup":I
    if-le v5, v3, :cond_2cc

    .line 2898
    const/16 v15, 0x40

    invoke-virtual {v12, v15}, Lcom/android/server/am/ConnectionRecord;->hasFlag(I)Z

    move-result v20

    if-eqz v20, :cond_2cb

    .line 2899
    move v3, v5

    goto :goto_2cc

    .line 2901
    :cond_2cb
    const/4 v3, 0x2

    .line 2904
    :cond_2cc
    :goto_2cc
    const/4 v15, 0x2

    if-ge v9, v15, :cond_2f9

    .line 2909
    invoke-virtual {v12, v0}, Lcom/android/server/am/ConnectionRecord;->hasFlag(I)Z

    move-result v0

    if-eqz v0, :cond_2d7

    .line 2910
    const/4 v9, 0x4

    goto :goto_319

    .line 2911
    :cond_2d7
    const/high16 v0, 0x4000000

    invoke-virtual {v12, v0}, Lcom/android/server/am/ConnectionRecord;->hasFlag(I)Z

    move-result v0

    if-eqz v0, :cond_2e1

    .line 2912
    const/4 v9, 0x5

    goto :goto_319

    .line 2913
    :cond_2e1
    iget-object v0, v11, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mWakefulness:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    const/4 v15, 0x1

    nop

    if-ne v0, v15, :cond_2f7

    .line 2915
    const/high16 v0, 0x2000000

    invoke-virtual {v12, v0}, Lcom/android/server/am/ConnectionRecord;->hasFlag(I)Z

    move-result v0

    if-eqz v0, :cond_2f7

    .line 2916
    const/4 v9, 0x5

    goto :goto_319

    .line 2918
    :cond_2f7
    const/4 v9, 0x6

    goto :goto_319

    .line 2921
    :cond_2f9
    const/4 v0, 0x2

    if-ne v9, v0, :cond_319

    .line 2924
    const/4 v9, 0x3

    .line 2925
    const/4 v0, 0x0

    invoke-virtual {v7, v0}, Lcom/android/server/am/ProcessStateRecord;->getCachedCompatChange(I)Z

    move-result v15

    .line 2927
    .local v15, "enabled":Z
    if-eqz v15, :cond_313

    .line 2928
    const/16 v0, 0x1000

    invoke-virtual {v12, v0}, Lcom/android/server/am/ConnectionRecord;->hasFlag(I)Z

    move-result v0

    if-eqz v0, :cond_319

    .line 2930
    invoke-virtual {v7}, Lcom/android/server/am/ProcessStateRecord;->getCurCapability()I

    move-result v0

    or-int v29, v29, v0

    goto :goto_319

    .line 2936
    :cond_313
    invoke-virtual {v7}, Lcom/android/server/am/ProcessStateRecord;->getCurCapability()I

    move-result v0

    or-int v29, v29, v0

    .line 2939
    .end local v5    # "curSchedGroup":I
    .end local v15    # "enabled":Z
    :cond_319
    :goto_319
    move/from16 v0, v29

    goto :goto_338

    :cond_31c
    const/high16 v0, 0x800000

    invoke-virtual {v12, v0}, Lcom/android/server/am/ConnectionRecord;->notHasFlag(I)Z

    move-result v0

    if-eqz v0, :cond_32e

    .line 2940
    const/16 v0, 0x8

    if-ge v9, v0, :cond_336

    .line 2941
    const/16 v0, 0x8

    move v9, v0

    move/from16 v0, v29

    .end local v9    # "clientProcState":I
    .local v0, "clientProcState":I
    goto :goto_338

    .line 2945
    .end local v0    # "clientProcState":I
    .restart local v9    # "clientProcState":I
    :cond_32e
    const/4 v0, 0x7

    if-ge v9, v0, :cond_336

    .line 2946
    const/4 v0, 0x7

    move v9, v0

    move/from16 v0, v29

    .end local v9    # "clientProcState":I
    .restart local v0    # "clientProcState":I
    goto :goto_338

    .line 2951
    .end local v0    # "clientProcState":I
    .restart local v9    # "clientProcState":I
    :cond_336
    move/from16 v0, v29

    .end local v29    # "capability":I
    .local v0, "capability":I
    :goto_338
    const/high16 v5, 0x80000

    invoke-virtual {v12, v5}, Lcom/android/server/am/ConnectionRecord;->hasFlag(I)Z

    move-result v5

    if-eqz v5, :cond_356

    if-eqz v17, :cond_356

    .line 2952
    const/4 v3, 0x3

    .line 2953
    if-eqz v14, :cond_34d

    .line 2954
    move/from16 v5, v30

    .end local v30    # "prevSchedGroup":I
    .local v5, "prevSchedGroup":I
    if-ge v5, v3, :cond_34b

    .line 2956
    const/4 v15, 0x1

    return v15

    .line 2954
    :cond_34b
    const/4 v15, 0x1

    goto :goto_353

    .line 2959
    .end local v5    # "prevSchedGroup":I
    .restart local v30    # "prevSchedGroup":I
    :cond_34d
    move/from16 v5, v30

    const/4 v15, 0x1

    .end local v30    # "prevSchedGroup":I
    .restart local v5    # "prevSchedGroup":I
    invoke-virtual {v10, v15}, Lcom/android/server/am/ProcessStateRecord;->setScheduleLikeTopApp(Z)V

    .line 2963
    :goto_353
    move/from16 v20, v3

    goto :goto_359

    .line 2951
    .end local v5    # "prevSchedGroup":I
    .restart local v30    # "prevSchedGroup":I
    :cond_356
    move/from16 v5, v30

    .end local v30    # "prevSchedGroup":I
    .restart local v5    # "prevSchedGroup":I
    goto :goto_353

    .line 2963
    .end local v3    # "schedGroup":I
    .restart local v20    # "schedGroup":I
    :goto_359
    if-nez v23, :cond_362

    if-nez v14, :cond_362

    .line 2964
    iget v3, v11, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    invoke-virtual {v12, v9, v3}, Lcom/android/server/am/ConnectionRecord;->trackProcState(II)V

    .line 2967
    :cond_362
    if-le v2, v9, :cond_372

    .line 2968
    move v2, v9

    .line 2969
    invoke-virtual {v10, v2, v14}, Lcom/android/server/am/ProcessStateRecord;->setCurRawProcState(IZ)Z

    move-result v3

    if-eqz v3, :cond_36d

    .line 2971
    const/4 v3, 0x1

    return v3

    .line 2973
    :cond_36d
    if-nez v1, :cond_372

    .line 2974
    const-string/jumbo v1, "service"

    .line 2977
    :cond_372
    const/4 v3, 0x7

    nop

    if-ge v2, v3, :cond_384

    .line 2978
    const/high16 v3, 0x20000000

    invoke-virtual {v12, v3}, Lcom/android/server/am/ConnectionRecord;->hasFlag(I)Z

    move-result v3

    if-eqz v3, :cond_384

    if-nez v14, :cond_384

    .line 2979
    const/4 v3, 0x1

    invoke-virtual {v13, v3}, Lcom/android/server/am/ProcessRecord;->setPendingUiClean(Z)V

    .line 2981
    :cond_384
    if-eqz v1, :cond_3f5

    if-nez v14, :cond_3f5

    .line 2982
    invoke-virtual {v10, v1}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 2983
    const/4 v3, 0x2

    invoke-virtual {v10, v3}, Lcom/android/server/am/ProcessStateRecord;->setAdjTypeCode(I)V

    .line 2985
    invoke-virtual {v10, v6}, Lcom/android/server/am/ProcessStateRecord;->setAdjSource(Ljava/lang/Object;)V

    .line 2986
    invoke-virtual {v10, v9}, Lcom/android/server/am/ProcessStateRecord;->setAdjSourceProcState(I)V

    .line 2987
    iget-object v3, v12, Lcom/android/server/am/ConnectionRecord;->binding:Lcom/android/server/am/AppBindRecord;

    iget-object v3, v3, Lcom/android/server/am/AppBindRecord;->service:Lcom/android/server/am/ServiceRecord;

    iget-object v3, v3, Lcom/android/server/am/ServiceRecord;->instanceName:Landroid/content/ComponentName;

    invoke-virtual {v10, v3}, Lcom/android/server/am/ProcessStateRecord;->setAdjTarget(Ljava/lang/Object;)V

    .line 2988
    sget-boolean v3, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ_REASON:Z

    if-nez v3, :cond_3b0

    move/from16 v15, v19

    move/from16 v3, v25

    .end local v19    # "logUid":I
    .end local v25    # "appUid":I
    .local v3, "appUid":I
    .local v15, "logUid":I
    if-ne v15, v3, :cond_3a9

    goto :goto_3b4

    :cond_3a9
    move/from16 v18, v0

    move-object/from16 v19, v7

    move/from16 v24, v8

    goto :goto_3ff

    .end local v3    # "appUid":I
    .end local v15    # "logUid":I
    .restart local v19    # "logUid":I
    .restart local v25    # "appUid":I
    :cond_3b0
    move/from16 v15, v19

    move/from16 v3, v25

    .line 2989
    .end local v19    # "logUid":I
    .end local v25    # "appUid":I
    .restart local v3    # "appUid":I
    .restart local v15    # "logUid":I
    :goto_3b4
    move/from16 v18, v0

    .end local v0    # "capability":I
    .local v18, "capability":I
    sget-object v0, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    move-object/from16 v19, v7

    .end local v7    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    .local v19, "cstate":Lcom/android/server/am/ProcessStateRecord;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v24, v8

    .end local v8    # "clientAdj":I
    .local v24, "clientAdj":I
    const-string v8, "Raise to "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ": "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, ", due to "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, " adj="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " procState="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2992
    invoke-static {v2}, Lcom/android/server/am/ProcessList;->makeProcStateString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 2989
    invoke-virtual {v11, v0, v7}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3ff

    .line 2981
    .end local v3    # "appUid":I
    .end local v15    # "logUid":I
    .end local v18    # "capability":I
    .end local v24    # "clientAdj":I
    .restart local v0    # "capability":I
    .restart local v7    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    .restart local v8    # "clientAdj":I
    .local v19, "logUid":I
    .restart local v25    # "appUid":I
    :cond_3f5
    move/from16 v18, v0

    move/from16 v24, v8

    move/from16 v15, v19

    move/from16 v3, v25

    move-object/from16 v19, v7

    .line 2995
    .end local v0    # "capability":I
    .end local v1    # "adjType":Ljava/lang/String;
    .end local v7    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    .end local v8    # "clientAdj":I
    .end local v25    # "appUid":I
    .restart local v3    # "appUid":I
    .restart local v15    # "logUid":I
    .restart local v18    # "capability":I
    .local v19, "cstate":Lcom/android/server/am/ProcessStateRecord;
    .restart local v24    # "clientAdj":I
    :goto_3ff
    move v1, v2

    move v2, v4

    move v4, v15

    move/from16 v0, v18

    move/from16 v8, v24

    const/4 v7, 0x4

    goto :goto_426

    .line 3005
    .end local v5    # "prevSchedGroup":I
    .end local v15    # "logUid":I
    .end local v24    # "clientAdj":I
    .end local v31    # "prevRawAdj":I
    .end local v32    # "prevProcState":I
    .restart local v0    # "capability":I
    .local v1, "prevSchedGroup":I
    .local v2, "prevProcState":I
    .local v3, "prevRawAdj":I
    .restart local v7    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    .restart local v8    # "clientAdj":I
    .local v18, "procState":I
    .local v19, "logUid":I
    .restart local v25    # "appUid":I
    :cond_408
    move v5, v1

    move/from16 v32, v2

    move/from16 v31, v3

    move v2, v4

    move/from16 v4, v19

    move/from16 v3, v25

    const/4 v1, 0x0

    const/16 v15, 0x384

    move-object/from16 v19, v7

    const/4 v7, 0x4

    .end local v1    # "prevSchedGroup":I
    .end local v7    # "cstate":Lcom/android/server/am/ProcessStateRecord;
    .end local v25    # "appUid":I
    .local v2, "adj":I
    .local v3, "appUid":I
    .local v4, "logUid":I
    .restart local v5    # "prevSchedGroup":I
    .local v19, "cstate":Lcom/android/server/am/ProcessStateRecord;
    .restart local v31    # "prevRawAdj":I
    .restart local v32    # "prevProcState":I
    if-ge v8, v15, :cond_424

    .line 3006
    iget-object v15, v13, Lcom/android/server/am/ProcessRecord;->mOptRecord:Lcom/android/server/am/ProcessCachedOptimizerRecord;

    const/4 v1, 0x1

    invoke-virtual {v15, v1, v14}, Lcom/android/server/am/ProcessCachedOptimizerRecord;->setShouldNotFreeze(ZZ)Z

    move-result v15

    if-eqz v15, :cond_424

    .line 3008
    return v1

    .line 3012
    :cond_424
    move/from16 v1, v18

    .end local v18    # "procState":I
    .local v1, "procState":I
    :goto_426
    const/high16 v15, 0x8000000

    invoke-virtual {v12, v15}, Lcom/android/server/am/ConnectionRecord;->hasFlag(I)Z

    move-result v15

    if-eqz v15, :cond_443

    .line 3013
    if-nez v14, :cond_436

    .line 3014
    iget-object v15, v13, Lcom/android/server/am/ProcessRecord;->mServices:Lcom/android/server/am/ProcessServiceRecord;

    const/4 v7, 0x1

    invoke-virtual {v15, v7}, Lcom/android/server/am/ProcessServiceRecord;->setTreatLikeActivity(Z)V

    .line 3016
    :cond_436
    const/16 v7, 0x10

    if-gt v9, v7, :cond_443

    if-le v1, v7, :cond_443

    .line 3020
    const/16 v1, 0x10

    .line 3021
    const-string v7, "cch-as-act"

    invoke-virtual {v10, v7}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 3024
    :cond_443
    iget-object v7, v12, Lcom/android/server/am/ConnectionRecord;->activity:Lcom/android/server/wm/ActivityServiceConnectionsHolder;

    .line 3025
    .local v7, "a":Lcom/android/server/wm/ActivityServiceConnectionsHolder;
    const/16 v15, 0x80

    invoke-virtual {v12, v15}, Lcom/android/server/am/ConnectionRecord;->hasFlag(I)Z

    move-result v15

    if-eqz v15, :cond_4c6

    .line 3026
    if-eqz v7, :cond_4c3

    if-lez v2, :cond_4c3

    .line 3027
    invoke-virtual {v7}, Lcom/android/server/wm/ActivityServiceConnectionsHolder;->isActivityVisible()Z

    move-result v15

    if-eqz v15, :cond_4c0

    .line 3028
    const/4 v2, 0x0

    .line 3029
    invoke-virtual {v10, v2, v14}, Lcom/android/server/am/ProcessStateRecord;->setCurRawAdj(IZ)Z

    move-result v15

    if-eqz v15, :cond_460

    .line 3030
    const/4 v15, 0x1

    return v15

    .line 3032
    :cond_460
    const/4 v15, 0x1

    const/4 v15, 0x4

    invoke-virtual {v12, v15}, Lcom/android/server/am/ConnectionRecord;->notHasFlag(I)Z

    move-result v15

    if-eqz v15, :cond_475

    .line 3033
    const/16 v15, 0x40

    invoke-virtual {v12, v15}, Lcom/android/server/am/ConnectionRecord;->hasFlag(I)Z

    move-result v15

    if-eqz v15, :cond_473

    .line 3034
    const/16 v20, 0x4

    goto :goto_475

    .line 3036
    :cond_473
    const/16 v20, 0x2

    .line 3040
    :cond_475
    :goto_475
    if-nez v14, :cond_4b7

    .line 3041
    const-string/jumbo v15, "service"

    invoke-virtual {v10, v15}, Lcom/android/server/am/ProcessStateRecord;->setAdjType(Ljava/lang/String;)V

    .line 3042
    const/4 v15, 0x2

    invoke-virtual {v10, v15}, Lcom/android/server/am/ProcessStateRecord;->setAdjTypeCode(I)V

    .line 3044
    invoke-virtual {v10, v7}, Lcom/android/server/am/ProcessStateRecord;->setAdjSource(Ljava/lang/Object;)V

    .line 3045
    invoke-virtual {v10, v1}, Lcom/android/server/am/ProcessStateRecord;->setAdjSourceProcState(I)V

    .line 3046
    iget-object v15, v12, Lcom/android/server/am/ConnectionRecord;->binding:Lcom/android/server/am/AppBindRecord;

    iget-object v15, v15, Lcom/android/server/am/AppBindRecord;->service:Lcom/android/server/am/ServiceRecord;

    iget-object v15, v15, Lcom/android/server/am/ServiceRecord;->instanceName:Landroid/content/ComponentName;

    invoke-virtual {v10, v15}, Lcom/android/server/am/ProcessStateRecord;->setAdjTarget(Ljava/lang/Object;)V

    .line 3047
    sget-boolean v15, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ_REASON:Z

    if-nez v15, :cond_496

    if-ne v4, v3, :cond_497

    :cond_496
    goto :goto_49c

    :cond_497
    move/from16 v18, v2

    move/from16 v25, v3

    goto :goto_4bb

    .line 3048
    :goto_49c
    sget-object v15, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    move/from16 v18, v2

    .end local v2    # "adj":I
    .local v18, "adj":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v25, v3

    .end local v3    # "appUid":I
    .restart local v25    # "appUid":I
    const-string v3, "Raise to service w/activity: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v15, v2}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4bb

    .line 3040
    .end local v18    # "adj":I
    .end local v25    # "appUid":I
    .restart local v2    # "adj":I
    .restart local v3    # "appUid":I
    :cond_4b7
    move/from16 v18, v2

    move/from16 v25, v3

    .line 3055
    :goto_4bb
    move/from16 v2, v18

    move/from16 v3, v20

    .end local v2    # "adj":I
    .end local v3    # "appUid":I
    .restart local v18    # "adj":I
    .restart local v25    # "appUid":I
    goto :goto_4ca

    .line 3027
    .end local v18    # "adj":I
    .end local v25    # "appUid":I
    .restart local v2    # "adj":I
    .restart local v3    # "appUid":I
    :cond_4c0
    move/from16 v25, v3

    .end local v3    # "appUid":I
    .restart local v25    # "appUid":I
    goto :goto_4c8

    .line 3026
    .end local v25    # "appUid":I
    .restart local v3    # "appUid":I
    :cond_4c3
    move/from16 v25, v3

    .end local v3    # "appUid":I
    .restart local v25    # "appUid":I
    goto :goto_4c8

    .line 3025
    .end local v25    # "appUid":I
    .restart local v3    # "appUid":I
    :cond_4c6
    move/from16 v25, v3

    .line 3055
    .end local v3    # "appUid":I
    .restart local v25    # "appUid":I
    :goto_4c8
    move/from16 v3, v20

    .end local v20    # "schedGroup":I
    .local v3, "schedGroup":I
    :goto_4ca
    invoke-virtual {v11, v13, v1}, Lcom/android/server/am/OomAdjuster;->getDefaultCapability(Lcom/android/server/am/ProcessRecord;I)I

    move-result v15

    or-int/2addr v0, v15

    .line 3058
    const/4 v15, 0x5

    if-le v1, v15, :cond_4d4

    .line 3059
    and-int/lit8 v0, v0, -0x11

    .line 3061
    :cond_4d4
    if-nez v16, :cond_50a

    .line 3062
    move/from16 v15, v31

    .end local v31    # "prevRawAdj":I
    .local v15, "prevRawAdj":I
    if-lt v2, v15, :cond_4fb

    move/from16 v18, v4

    move/from16 v4, v32

    .end local v32    # "prevProcState":I
    .local v4, "prevProcState":I
    .local v18, "logUid":I
    if-lt v1, v4, :cond_4f4

    if-gt v3, v5, :cond_4f4

    move-object/from16 v20, v6

    move/from16 v6, p3

    .end local p3    # "prevCapability":I
    .local v6, "prevCapability":I
    .local v20, "client":Lcom/android/server/am/ProcessRecord;
    if-eq v0, v6, :cond_4ef

    move-object/from16 v21, v7

    .end local v7    # "a":Lcom/android/server/wm/ActivityServiceConnectionsHolder;
    .local v21, "a":Lcom/android/server/wm/ActivityServiceConnectionsHolder;
    and-int v7, v0, v6

    if-ne v7, v6, :cond_4f1

    goto :goto_505

    .end local v21    # "a":Lcom/android/server/wm/ActivityServiceConnectionsHolder;
    .restart local v7    # "a":Lcom/android/server/wm/ActivityServiceConnectionsHolder;
    :cond_4ef
    move-object/from16 v21, v7

    .end local v7    # "a":Lcom/android/server/wm/ActivityServiceConnectionsHolder;
    .restart local v21    # "a":Lcom/android/server/wm/ActivityServiceConnectionsHolder;
    :cond_4f1
    const/16 v22, 0x0

    goto :goto_507

    .end local v20    # "client":Lcom/android/server/am/ProcessRecord;
    .end local v21    # "a":Lcom/android/server/wm/ActivityServiceConnectionsHolder;
    .local v6, "client":Lcom/android/server/am/ProcessRecord;
    .restart local v7    # "a":Lcom/android/server/wm/ActivityServiceConnectionsHolder;
    .restart local p3    # "prevCapability":I
    :cond_4f4
    move-object/from16 v20, v6

    move-object/from16 v21, v7

    move/from16 v6, p3

    .end local v7    # "a":Lcom/android/server/wm/ActivityServiceConnectionsHolder;
    .end local p3    # "prevCapability":I
    .local v6, "prevCapability":I
    .restart local v20    # "client":Lcom/android/server/am/ProcessRecord;
    .restart local v21    # "a":Lcom/android/server/wm/ActivityServiceConnectionsHolder;
    goto :goto_505

    .end local v18    # "logUid":I
    .end local v20    # "client":Lcom/android/server/am/ProcessRecord;
    .end local v21    # "a":Lcom/android/server/wm/ActivityServiceConnectionsHolder;
    .local v4, "logUid":I
    .local v6, "client":Lcom/android/server/am/ProcessRecord;
    .restart local v7    # "a":Lcom/android/server/wm/ActivityServiceConnectionsHolder;
    .restart local v32    # "prevProcState":I
    .restart local p3    # "prevCapability":I
    :cond_4fb
    move/from16 v18, v4

    move-object/from16 v20, v6

    move-object/from16 v21, v7

    move/from16 v4, v32

    move/from16 v6, p3

    .end local v7    # "a":Lcom/android/server/wm/ActivityServiceConnectionsHolder;
    .end local v32    # "prevProcState":I
    .end local p3    # "prevCapability":I
    .local v4, "prevProcState":I
    .local v6, "prevCapability":I
    .restart local v18    # "logUid":I
    .restart local v20    # "client":Lcom/android/server/am/ProcessRecord;
    .restart local v21    # "a":Lcom/android/server/wm/ActivityServiceConnectionsHolder;
    :goto_505
    const/16 v22, 0x1

    :goto_507
    move/from16 v16, v22

    goto :goto_516

    .line 3061
    .end local v15    # "prevRawAdj":I
    .end local v18    # "logUid":I
    .end local v20    # "client":Lcom/android/server/am/ProcessRecord;
    .end local v21    # "a":Lcom/android/server/wm/ActivityServiceConnectionsHolder;
    .local v4, "logUid":I
    .local v6, "client":Lcom/android/server/am/ProcessRecord;
    .restart local v7    # "a":Lcom/android/server/wm/ActivityServiceConnectionsHolder;
    .restart local v31    # "prevRawAdj":I
    .restart local v32    # "prevProcState":I
    .restart local p3    # "prevCapability":I
    :cond_50a
    move/from16 v18, v4

    move-object/from16 v20, v6

    move-object/from16 v21, v7

    move/from16 v15, v31

    move/from16 v4, v32

    move/from16 v6, p3

    .line 3067
    .end local v7    # "a":Lcom/android/server/wm/ActivityServiceConnectionsHolder;
    .end local v31    # "prevRawAdj":I
    .end local v32    # "prevProcState":I
    .end local p3    # "prevCapability":I
    .local v4, "prevProcState":I
    .local v6, "prevCapability":I
    .restart local v15    # "prevRawAdj":I
    .restart local v18    # "logUid":I
    .restart local v20    # "client":Lcom/android/server/am/ProcessRecord;
    .restart local v21    # "a":Lcom/android/server/wm/ActivityServiceConnectionsHolder;
    :goto_516
    if-eqz v14, :cond_519

    .line 3068
    return v16

    .line 3070
    :cond_519
    if-ge v2, v15, :cond_51f

    .line 3071
    invoke-virtual {v11, v13, v2, v15, v3}, Lcom/android/server/am/OomAdjuster;->setIntermediateAdjLSP(Lcom/android/server/am/ProcessRecord;III)I

    move-result v3

    .line 3073
    :cond_51f
    if-ge v1, v4, :cond_524

    .line 3074
    invoke-virtual {v11, v13, v1, v4}, Lcom/android/server/am/OomAdjuster;->setIntermediateProcStateLSP(Lcom/android/server/am/ProcessRecord;II)V

    .line 3076
    :cond_524
    if-le v3, v5, :cond_529

    .line 3077
    invoke-virtual {v11, v10, v3}, Lcom/android/server/am/OomAdjuster;->setIntermediateSchedGroupLSP(Lcom/android/server/am/ProcessStateRecord;I)V

    .line 3079
    :cond_529
    invoke-virtual {v10, v0}, Lcom/android/server/am/ProcessStateRecord;->setCurCapability(I)V

    .line 3081
    return v16
.end method

.method dumpCacheOomRankerSettings(Ljava/io/PrintWriter;)V
    .registers 3
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 3898
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mCacheOomRanker:Lcom/android/server/am/CacheOomRanker;

    invoke-virtual {v0, p1}, Lcom/android/server/am/CacheOomRanker;->dump(Ljava/io/PrintWriter;)V

    .line 3899
    return-void
.end method

.method dumpCachedAppOptimizerSettings(Ljava/io/PrintWriter;)V
    .registers 3
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProcLock"
        }
    .end annotation

    .line 3893
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;

    invoke-virtual {v0, p1}, Lcom/android/server/am/CachedAppOptimizer;->dump(Ljava/io/PrintWriter;)V

    .line 3894
    return-void
.end method

.method dumpProcCountsLocked(Ljava/io/PrintWriter;)V
    .registers 4
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 3884
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mNumNonCachedProcs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/am/OomAdjuster;->mNumNonCachedProcs:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/am/OomAdjuster;->mProcessList:Lcom/android/server/am/ProcessList;

    .line 3885
    invoke-virtual {v1}, Lcom/android/server/am/ProcessList;->getLruSizeLOSP()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " total) mNumCachedHiddenProcs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/am/OomAdjuster;->mNumCachedHiddenProcs:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mNumServiceProcs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/am/OomAdjuster;->mNumServiceProcs:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mNewNumServiceProcs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/am/OomAdjuster;->mNewNumServiceProcs:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3884
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3889
    return-void
.end method

.method dumpProcessListVariablesLocked(Landroid/util/proto/ProtoOutputStream;)V
    .registers 5
    .param p1, "proto"    # Landroid/util/proto/ProtoOutputStream;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 3867
    const-wide v0, 0x10500000031L

    iget v2, p0, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 3868
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mProcessList:Lcom/android/server/am/ProcessList;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessList;->getLruSeqLOSP()I

    move-result v0

    const-wide v1, 0x10500000032L

    invoke-virtual {p1, v1, v2, v0}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 3869
    const-wide v0, 0x10500000033L

    iget v2, p0, Lcom/android/server/am/OomAdjuster;->mNumNonCachedProcs:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 3871
    const-wide v0, 0x10500000035L

    iget v2, p0, Lcom/android/server/am/OomAdjuster;->mNumServiceProcs:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 3872
    const-wide v0, 0x10500000036L

    iget v2, p0, Lcom/android/server/am/OomAdjuster;->mNewNumServiceProcs:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 3875
    return-void
.end method

.method dumpSequenceNumbersLocked(Ljava/io/PrintWriter;)V
    .registers 4
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 3879
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mAdjSeq="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mLruSeq="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/am/OomAdjuster;->mProcessList:Lcom/android/server/am/ProcessList;

    invoke-virtual {v1}, Lcom/android/server/am/ProcessList;->getLruSeqLOSP()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3880
    return-void
.end method

.method enqueueOomAdjTargetLocked(Lcom/android/server/am/ProcessRecord;)V
    .registers 3
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 844
    if-eqz p1, :cond_f

    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessStateRecord;->getMaxAdj()I

    move-result v0

    if-lez v0, :cond_f

    .line 845
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mPendingProcessSet:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 847
    :cond_f
    return-void
.end method

.method protected enqueuePendingTopAppIfNecessaryLSP()I
    .registers 4
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 705
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mAtmInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerInternal;->getTopProcessState()I

    move-result v0

    .line 706
    .local v0, "prevTopProcessState":I
    iget-object v1, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v1}, Lcom/android/server/am/ActivityManagerService;->enqueuePendingTopAppIfNecessaryLocked()V

    .line 707
    iget-object v1, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mAtmInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    invoke-virtual {v1}, Lcom/android/server/wm/ActivityTaskManagerInternal;->getTopProcessState()I

    move-result v1

    .line 708
    .local v1, "topProcessState":I
    if-eq v0, v1, :cond_1c

    .line 711
    iget-object v2, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v2}, Lcom/android/server/am/ActivityManagerService;->enqueuePendingTopAppIfNecessaryLocked()V

    .line 713
    :cond_1c
    return v1
.end method

.method evaluateProviderConnectionAdd(Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/ProcessRecord;)Z
    .registers 18
    .param p1, "client"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "app"    # Lcom/android/server/am/ProcessRecord;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 4063
    move-object v14, p0

    invoke-direct/range {p0 .. p2}, Lcom/android/server/am/OomAdjuster;->evaluateConnectionPrelude(Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/ProcessRecord;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 4064
    const/4 v0, 0x1

    return v0

    .line 4066
    :cond_9
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/am/ProcessRecord;->getSetAdj()I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getSetAdj()I

    move-result v1

    if-gt v0, v1, :cond_1f

    .line 4067
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/am/ProcessRecord;->getSetProcState()I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getSetProcState()I

    move-result v1

    if-gt v0, v1, :cond_1f

    .line 4069
    const/4 v0, 0x0

    return v0

    .line 4071
    :cond_1f
    iget-object v0, v14, Lcom/android/server/am/OomAdjuster;->mInjector:Lcom/android/server/am/OomAdjuster$Injector;

    invoke-virtual {v0}, Lcom/android/server/am/OomAdjuster$Injector;->getUptimeMillis()J

    move-result-wide v4

    iget-object v0, v14, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    .line 4072
    invoke-virtual {v0}, Lcom/android/server/am/ActivityManagerService;->getTopApp()Lcom/android/server/am/ProcessRecord;

    move-result-object v6

    .line 4071
    const/4 v1, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v11, 0x384

    const/4 v12, 0x0

    const/4 v13, 0x1

    move-object v0, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p1

    invoke-virtual/range {v0 .. v13}, Lcom/android/server/am/OomAdjuster;->computeProviderHostOomAdjLSP(Lcom/android/server/am/ContentProviderConnection;Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/ProcessRecord;JLcom/android/server/am/ProcessRecord;ZZZIIZZ)Z

    move-result v0

    return v0
.end method

.method evaluateProviderConnectionRemoval(Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/ProcessRecord;)Z
    .registers 6
    .param p1, "client"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "app"    # Lcom/android/server/am/ProcessRecord;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 4078
    invoke-direct {p0, p1, p2}, Lcom/android/server/am/OomAdjuster;->evaluateConnectionPrelude(Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/ProcessRecord;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    .line 4079
    return v1

    .line 4081
    :cond_8
    invoke-virtual {p2}, Lcom/android/server/am/ProcessRecord;->getSetAdj()I

    move-result v0

    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getSetAdj()I

    move-result v2

    if-ge v0, v2, :cond_1e

    .line 4082
    invoke-virtual {p2}, Lcom/android/server/am/ProcessRecord;->getSetProcState()I

    move-result v0

    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getSetProcState()I

    move-result v2

    if-ge v0, v2, :cond_1e

    .line 4084
    const/4 v0, 0x0

    return v0

    .line 4086
    :cond_1e
    return v1
.end method

.method evaluateServiceConnectionAdd(Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/ConnectionRecord;)Z
    .registers 20
    .param p1, "client"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p3, "cr"    # Lcom/android/server/am/ConnectionRecord;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 4022
    move-object/from16 v14, p0

    invoke-direct/range {p0 .. p2}, Lcom/android/server/am/OomAdjuster;->evaluateConnectionPrelude(Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/ProcessRecord;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 4023
    const/4 v0, 0x1

    return v0

    .line 4025
    :cond_a
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/am/ProcessRecord;->getSetAdj()I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getSetAdj()I

    move-result v1

    if-gt v0, v1, :cond_42

    .line 4026
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/am/ProcessRecord;->getSetProcState()I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getSetProcState()I

    move-result v1

    if-gt v0, v1, :cond_3f

    .line 4027
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/am/ProcessRecord;->getSetCapability()I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getSetCapability()I

    move-result v1

    and-int/2addr v0, v1

    .line 4028
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getSetCapability()I

    move-result v1

    if-eq v0, v1, :cond_3b

    .line 4029
    const-wide v0, 0x100001000L

    move-object/from16 v15, p3

    invoke-virtual {v15, v0, v1}, Lcom/android/server/am/ConnectionRecord;->notHasFlag(J)Z

    move-result v0

    if-eqz v0, :cond_44

    goto :goto_3d

    .line 4028
    :cond_3b
    move-object/from16 v15, p3

    .line 4032
    :goto_3d
    const/4 v0, 0x0

    return v0

    .line 4026
    :cond_3f
    move-object/from16 v15, p3

    goto :goto_44

    .line 4025
    :cond_42
    move-object/from16 v15, p3

    .line 4036
    :cond_44
    :goto_44
    iget-object v0, v14, Lcom/android/server/am/OomAdjuster;->mInjector:Lcom/android/server/am/OomAdjuster$Injector;

    invoke-virtual {v0}, Lcom/android/server/am/OomAdjuster$Injector;->getUptimeMillis()J

    move-result-wide v4

    iget-object v0, v14, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    .line 4037
    invoke-virtual {v0}, Lcom/android/server/am/ActivityManagerService;->getTopApp()Lcom/android/server/am/ProcessRecord;

    move-result-object v6

    .line 4036
    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v11, 0x384

    const/4 v12, 0x0

    const/4 v13, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-object/from16 v2, p2

    move-object/from16 v3, p1

    invoke-virtual/range {v0 .. v13}, Lcom/android/server/am/OomAdjuster;->computeServiceHostOomAdjLSP(Lcom/android/server/am/ConnectionRecord;Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/ProcessRecord;JLcom/android/server/am/ProcessRecord;ZZZIIZZ)Z

    move-result v0

    return v0
.end method

.method evaluateServiceConnectionRemoval(Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/ConnectionRecord;)Z
    .registers 8
    .param p1, "client"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p3, "cr"    # Lcom/android/server/am/ConnectionRecord;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 4044
    invoke-direct {p0, p1, p2}, Lcom/android/server/am/OomAdjuster;->evaluateConnectionPrelude(Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/ProcessRecord;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    .line 4045
    return v1

    .line 4048
    :cond_8
    invoke-virtual {p2}, Lcom/android/server/am/ProcessRecord;->getSetAdj()I

    move-result v0

    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getSetAdj()I

    move-result v2

    if-ge v0, v2, :cond_35

    .line 4049
    invoke-virtual {p2}, Lcom/android/server/am/ProcessRecord;->getSetProcState()I

    move-result v0

    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getSetProcState()I

    move-result v2

    if-ge v0, v2, :cond_35

    .line 4051
    invoke-virtual {p2}, Lcom/android/server/am/ProcessRecord;->getSetCapability()I

    move-result v0

    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getSetCapability()I

    move-result v2

    and-int/2addr v0, v2

    nop

    if-eqz v0, :cond_33

    .line 4052
    const-wide v2, 0x100001000L

    invoke-virtual {p3, v2, v3}, Lcom/android/server/am/ConnectionRecord;->notHasFlag(J)Z

    move-result v0

    if-eqz v0, :cond_35

    .line 4055
    :cond_33
    const/4 v0, 0x0

    return v0

    .line 4058
    :cond_35
    return v1
.end method

.method protected getBfslCapabilityFromClient(Lcom/android/server/am/ProcessRecord;)I
    .registers 5
    .param p1, "client"    # Lcom/android/server/am/ProcessRecord;

    .line 3281
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v0

    const/4 v1, 0x4

    const/16 v2, 0x10

    if-ge v0, v1, :cond_c

    .line 3282
    return v2

    .line 3319
    :cond_c
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessStateRecord;->getCurCapability()I

    move-result v0

    and-int/2addr v0, v2

    return v0
.end method

.method protected getDefaultCapability(Lcom/android/server/am/ProcessRecord;I)I
    .registers 6
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "procState"    # I

    .line 3246
    nop

    .line 3247
    invoke-static {p2}, Landroid/net/NetworkPolicyManager;->getDefaultProcessNetworkCapabilities(I)I

    move-result v0

    .line 3249
    .local v0, "networkCapabilities":I
    packed-switch p2, :pswitch_data_1e

    .line 3269
    const/4 v1, 0x0

    .local v1, "baseCapabilities":I
    goto :goto_1a

    .line 3259
    .end local v1    # "baseCapabilities":I
    :pswitch_a
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getActiveInstrumentation()Lcom/android/server/am/ActiveInstrumentation;

    move-result-object v1

    if-eqz v1, :cond_12

    .line 3260
    const/4 v1, 0x6

    .restart local v1    # "baseCapabilities":I
    goto :goto_1a

    .line 3265
    .end local v1    # "baseCapabilities":I
    :cond_12
    const/4 v1, 0x0

    .line 3267
    .restart local v1    # "baseCapabilities":I
    goto :goto_1a

    .line 3256
    .end local v1    # "baseCapabilities":I
    :pswitch_14
    const/16 v1, 0x10

    .line 3257
    .restart local v1    # "baseCapabilities":I
    goto :goto_1a

    .line 3253
    .end local v1    # "baseCapabilities":I
    :pswitch_17
    const/16 v1, 0x7f

    .line 3254
    .restart local v1    # "baseCapabilities":I
    nop

    .line 3272
    :goto_1a
    or-int v2, v1, v0

    return v2

    nop

    :pswitch_data_1e
    .packed-switch 0x0
        :pswitch_17
        :pswitch_17
        :pswitch_17
        :pswitch_14
        :pswitch_a
    .end packed-switch
.end method

.method protected getInitialAdj(Lcom/android/server/am/ProcessRecord;)I
    .registers 3
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 3996
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessStateRecord;->getCurAdj()I

    move-result v0

    return v0
.end method

.method protected getInitialCapability(Lcom/android/server/am/ProcessRecord;)I
    .registers 3
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 4006
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessStateRecord;->getCurCapability()I

    move-result v0

    return v0
.end method

.method protected getInitialIsCurBoundByNonBgRestrictedApp(Lcom/android/server/am/ProcessRecord;)Z
    .registers 3
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 4012
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessStateRecord;->isCurBoundByNonBgRestrictedApp()Z

    move-result v0

    return v0
.end method

.method protected getInitialProcState(Lcom/android/server/am/ProcessRecord;)I
    .registers 3
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 4001
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v0

    return v0
.end method

.method handleUserSwitchedLocked()V
    .registers 4
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 567
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mProcessList:Lcom/android/server/am/ProcessList;

    new-instance v1, Lcom/android/server/am/OomAdjuster$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/android/server/am/OomAdjuster$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/am/OomAdjuster;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Lcom/android/server/am/ProcessList;->forEachLruProcessesLOSP(ZLjava/util/function/Consumer;)V

    .line 569
    return-void
.end method

.method idleUidsLocked()V
    .registers 21
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 3788
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mActiveUids:Lcom/android/server/am/ActiveUids;

    invoke-virtual {v0}, Lcom/android/server/am/ActiveUids;->size()I

    move-result v2

    .line 3789
    .local v2, "N":I
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    const/16 v3, 0x3a

    invoke-virtual {v0, v3}, Landroid/os/Handler;->removeMessages(I)V

    .line 3790
    if-gtz v2, :cond_14

    .line 3791
    return-void

    .line 3793
    :cond_14
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mInjector:Lcom/android/server/am/OomAdjuster$Injector;

    invoke-virtual {v0}, Lcom/android/server/am/OomAdjuster$Injector;->getElapsedRealtimeMillis()J

    move-result-wide v4

    .line 3794
    .local v4, "nowElapsed":J
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v6, v0, Lcom/android/server/am/ActivityManagerConstants;->BACKGROUND_SETTLE_TIME:J

    sub-long v6, v4, v6

    .line 3795
    .local v6, "maxBgTime":J
    const-wide/16 v8, 0x0

    .line 3796
    .local v8, "nextTime":J
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mLocalPowerManager:Landroid/os/PowerManagerInternal;

    if-eqz v0, :cond_2f

    .line 3797
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mLocalPowerManager:Landroid/os/PowerManagerInternal;

    invoke-virtual {v0}, Landroid/os/PowerManagerInternal;->startUidChanges()V

    .line 3799
    :cond_2f
    const/4 v0, 0x0

    .line 3800
    .local v0, "shouldLogMisc":Z
    add-int/lit8 v10, v2, -0x1

    move v11, v10

    move-wide v9, v8

    move v8, v0

    .end local v0    # "shouldLogMisc":Z
    .local v8, "shouldLogMisc":Z
    .local v9, "nextTime":J
    .local v11, "i":I
    :goto_35
    const-wide/16 v12, 0x0

    if-ltz v11, :cond_9e

    .line 3801
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mActiveUids:Lcom/android/server/am/ActiveUids;

    invoke-virtual {v0, v11}, Lcom/android/server/am/ActiveUids;->valueAt(I)Lcom/android/server/am/UidRecord;

    move-result-object v14

    .line 3802
    .local v14, "uidRec":Lcom/android/server/am/UidRecord;
    invoke-virtual {v14}, Lcom/android/server/am/UidRecord;->getLastBackgroundTime()J

    move-result-wide v15

    .line 3803
    .local v15, "bgTime":J
    invoke-virtual {v14}, Lcom/android/server/am/UidRecord;->getLastIdleTimeIfStillIdle()J

    move-result-wide v17

    .line 3804
    .local v17, "idleTime":J
    cmp-long v0, v15, v12

    if-lez v0, :cond_9b

    invoke-virtual {v14}, Lcom/android/server/am/UidRecord;->isIdle()Z

    move-result v0

    if-eqz v0, :cond_55

    cmp-long v0, v17, v12

    if-nez v0, :cond_9b

    .line 3805
    :cond_55
    cmp-long v0, v15, v6

    if-gtz v0, :cond_84

    .line 3806
    invoke-virtual {v14}, Lcom/android/server/am/UidRecord;->getUid()I

    move-result v0

    invoke-static {v0}, Lcom/android/server/am/EventLogTags;->writeAmUidIdle(I)V

    .line 3807
    iget-object v12, v1, Lcom/android/server/am/OomAdjuster;->mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForProcLockedSection()V

    monitor-enter v12

    .line 3808
    const/4 v0, 0x1

    :try_start_67
    invoke-virtual {v14, v0}, Lcom/android/server/am/UidRecord;->setIdle(Z)V

    .line 3809
    invoke-virtual {v14, v0}, Lcom/android/server/am/UidRecord;->setSetIdle(Z)V

    .line 3810
    invoke-virtual {v14, v4, v5}, Lcom/android/server/am/UidRecord;->setLastIdleTime(J)V

    .line 3811
    monitor-exit v12
    :try_end_71
    .catchall {:try_start_67 .. :try_end_71} :catchall_7e

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    .line 3812
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v14}, Lcom/android/server/am/UidRecord;->getUid()I

    move-result v12

    invoke-virtual {v0, v12, v14}, Lcom/android/server/am/ActivityManagerService;->doStopUidLocked(ILcom/android/server/am/UidRecord;)V

    goto :goto_9b

    .line 3811
    :catchall_7e
    move-exception v0

    :try_start_7f
    monitor-exit v12
    :try_end_80
    .catchall {:try_start_7f .. :try_end_80} :catchall_7e

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    throw v0

    .line 3814
    :cond_84
    cmp-long v0, v9, v12

    if-eqz v0, :cond_8c

    cmp-long v0, v9, v15

    if-lez v0, :cond_8d

    .line 3815
    :cond_8c
    move-wide v9, v15

    .line 3817
    :cond_8d
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mLogger:Lcom/android/server/am/OomAdjusterDebugLogger;

    invoke-virtual {v14}, Lcom/android/server/am/UidRecord;->getUid()I

    move-result v12

    invoke-virtual {v0, v12}, Lcom/android/server/am/OomAdjusterDebugLogger;->shouldLog(I)Z

    move-result v0

    if-eqz v0, :cond_9b

    .line 3818
    const/4 v0, 0x1

    move v8, v0

    .line 3800
    .end local v14    # "uidRec":Lcom/android/server/am/UidRecord;
    .end local v15    # "bgTime":J
    .end local v17    # "idleTime":J
    :cond_9b
    :goto_9b
    add-int/lit8 v11, v11, -0x1

    goto :goto_35

    :cond_9e
    nop

    .line 3823
    .end local v11    # "i":I
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mLocalPowerManager:Landroid/os/PowerManagerInternal;

    if-eqz v0, :cond_ac

    .line 3824
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mLocalPowerManager:Landroid/os/PowerManagerInternal;

    invoke-virtual {v0}, Landroid/os/PowerManagerInternal;->finishUidChanges()V

    .line 3829
    :cond_ac
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-boolean v0, v0, Lcom/android/server/am/ActivityManagerConstants;->mKillBgRestrictedAndCachedIdle:Z

    if-eqz v0, :cond_e8

    .line 3830
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mProcessList:Lcom/android/server/am/ProcessList;

    iget-object v0, v0, Lcom/android/server/am/ProcessList;->mAppsInBackgroundRestricted:Landroid/util/ArraySet;

    .line 3831
    .local v0, "apps":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/am/ProcessRecord;>;"
    const/4 v11, 0x0

    .restart local v11    # "i":I
    invoke-virtual {v0}, Landroid/util/ArraySet;->size()I

    move-result v14

    .local v14, "size":I
    :goto_bd
    if-ge v11, v14, :cond_e8

    .line 3833
    iget-object v15, v1, Lcom/android/server/am/OomAdjuster;->mProcessList:Lcom/android/server/am/ProcessList;

    .line 3834
    invoke-virtual {v0, v11}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v3, v16

    check-cast v3, Lcom/android/server/am/ProcessRecord;

    .line 3833
    invoke-virtual {v15, v3, v4, v5}, Lcom/android/server/am/ProcessList;->killAppIfBgRestrictedAndCachedIdleLocked(Lcom/android/server/am/ProcessRecord;J)J

    move-result-wide v15

    iget-object v3, v1, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v12, v3, Lcom/android/server/am/ActivityManagerConstants;->BACKGROUND_SETTLE_TIME:J

    sub-long/2addr v15, v12

    .line 3835
    .restart local v15    # "bgTime":J
    const-wide/16 v12, 0x0

    cmp-long v3, v15, v12

    if-lez v3, :cond_e1

    cmp-long v3, v9, v12

    if-eqz v3, :cond_e0

    cmp-long v3, v9, v15

    if-lez v3, :cond_e1

    .line 3836
    :cond_e0
    move-wide v9, v15

    .line 3831
    .end local v15    # "bgTime":J
    :cond_e1
    add-int/lit8 v11, v11, 0x1

    const/16 v3, 0x3a

    const-wide/16 v12, 0x0

    goto :goto_bd

    .line 3840
    .end local v0    # "apps":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/am/ProcessRecord;>;"
    .end local v11    # "i":I
    .end local v14    # "size":I
    :cond_e8
    const-wide/16 v11, 0x0

    cmp-long v0, v9, v11

    if-lez v0, :cond_104

    .line 3841
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v11, v0, Lcom/android/server/am/ActivityManagerConstants;->BACKGROUND_SETTLE_TIME:J

    add-long/2addr v11, v9

    sub-long/2addr v11, v4

    .line 3842
    .local v11, "delay":J
    if-eqz v8, :cond_fb

    .line 3843
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mLogger:Lcom/android/server/am/OomAdjusterDebugLogger;

    invoke-virtual {v0, v11, v12}, Lcom/android/server/am/OomAdjusterDebugLogger;->logScheduleUidIdle3(J)V

    .line 3845
    :cond_fb
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    const/16 v3, 0x3a

    invoke-virtual {v0, v3, v11, v12}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 3847
    .end local v11    # "delay":J
    :cond_104
    return-void
.end method

.method initSettings()V
    .registers 6

    .line 546
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;

    invoke-virtual {v0}, Lcom/android/server/am/CachedAppOptimizer;->init()V

    .line 547
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mCacheOomRanker:Lcom/android/server/am/CacheOomRanker;

    invoke-static {}, Landroid/app/ActivityThread;->currentApplication()Landroid/app/Application;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Application;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/am/CacheOomRanker;->init(Ljava/util/concurrent/Executor;)V

    .line 548
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerConstants;->KEEP_WARMING_SERVICES:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->size()I

    move-result v0

    if-lez v0, :cond_36

    .line 549
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.USER_SWITCHED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 550
    .local v0, "filter":Landroid/content/IntentFilter;
    iget-object v1, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/android/server/am/OomAdjuster$1;

    invoke-direct {v2, p0}, Lcom/android/server/am/OomAdjuster$1;-><init>(Lcom/android/server/am/OomAdjuster;)V

    iget-object v3, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, v3, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v0, v4, v3}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 559
    .end local v0    # "filter":Landroid/content/IntentFilter;
    :cond_36
    return-void
.end method

.method isChangeEnabled(ILandroid/content/pm/ApplicationInfo;Z)Z
    .registers 5
    .param p1, "cachedCompatChangeId"    # I
    .param p2, "app"    # Landroid/content/pm/ApplicationInfo;
    .param p3, "defaultValue"    # Z

    .line 463
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mInjector:Lcom/android/server/am/OomAdjuster$Injector;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/am/OomAdjuster$Injector;->isChangeEnabled(ILandroid/content/pm/ApplicationInfo;Z)Z

    move-result v0

    return v0
.end method

.method maybeUpdateUsageStats(Lcom/android/server/am/ProcessRecord;J)V
    .registers 7
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "nowElapsed"    # J
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 3712
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v0

    .line 3713
    :try_start_6
    iget-object v1, p0, Lcom/android/server/am/OomAdjuster;->mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForProcLockedSection()V

    monitor-enter v1
    :try_end_c
    .catchall {:try_start_6 .. :try_end_c} :catchall_18

    .line 3714
    :try_start_c
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/am/OomAdjuster;->maybeUpdateUsageStatsLSP(Lcom/android/server/am/ProcessRecord;J)V

    .line 3715
    monitor-exit v1
    :try_end_10
    .catchall {:try_start_c .. :try_end_10} :catchall_1a

    :try_start_10
    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    .line 3716
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_10 .. :try_end_14} :catchall_18

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .line 3717
    return-void

    .line 3716
    :catchall_18
    move-exception v1

    goto :goto_20

    .line 3715
    :catchall_1a
    move-exception v2

    :try_start_1b
    monitor-exit v1
    :try_end_1c
    .catchall {:try_start_1b .. :try_end_1c} :catchall_1a

    :try_start_1c
    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    .end local p0    # "this":Lcom/android/server/am/OomAdjuster;
    .end local p1    # "app":Lcom/android/server/am/ProcessRecord;
    .end local p2    # "nowElapsed":J
    throw v2

    .line 3716
    .restart local p0    # "this":Lcom/android/server/am/OomAdjuster;
    .restart local p1    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local p2    # "nowElapsed":J
    :goto_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_1c .. :try_end_21} :catchall_18

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v1
.end method

.method onProcessEndLocked(Lcom/android/server/am/ProcessRecord;)V
    .registers 2
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 3971
    return-void
.end method

.method onProcessOomAdjChanged(Lcom/android/server/am/ProcessRecord;I)V
    .registers 3
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "prevAdj"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 3987
    return-void
.end method

.method onProcessStateChanged(Lcom/android/server/am/ProcessRecord;I)V
    .registers 3
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "prevProcState"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 3979
    return-void
.end method

.method onWakefulnessChanged(I)V
    .registers 3
    .param p1, "wakefulness"    # I

    .line 3376
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;

    invoke-virtual {v0, p1}, Lcom/android/server/am/CachedAppOptimizer;->onWakefulnessChanged(I)V

    .line 3377
    return-void
.end method

.method protected performUpdateOomAdjLSP(I)V
    .registers 10
    .param p1, "oomAdjReason"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 619
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v0}, Lcom/android/server/am/ActivityManagerService;->getTopApp()Lcom/android/server/am/ProcessRecord;

    move-result-object v0

    .line 620
    .local v0, "topApp":Lcom/android/server/am/ProcessRecord;
    iget-object v1, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mAtmInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    invoke-virtual {v1}, Lcom/android/server/wm/ActivityTaskManagerInternal;->getTopProcessState()I

    move-result v1

    iput v1, p0, Lcom/android/server/am/OomAdjuster;->mProcessStateCurTop:I

    .line 622
    iget-object v1, p0, Lcom/android/server/am/OomAdjuster;->mPendingProcessSet:Landroid/util/ArraySet;

    invoke-virtual {v1}, Landroid/util/ArraySet;->clear()V

    .line 623
    iget-object v1, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mAppProfiler:Lcom/android/server/am/AppProfiler;

    iget-object v2, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v2, v2, Lcom/android/server/am/ActivityManagerService;->mAppProfiler:Lcom/android/server/am/AppProfiler;

    const/4 v3, 0x0

    iput-boolean v3, v2, Lcom/android/server/am/AppProfiler;->mHasHomeProcess:Z

    iput-boolean v3, v1, Lcom/android/server/am/AppProfiler;->mHasPreviousProcess:Z

    .line 624
    const/4 v6, 0x1

    const/4 v7, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    move v2, p1

    move-object v3, v0

    invoke-direct/range {v1 .. v7}, Lcom/android/server/am/OomAdjuster;->updateOomAdjInnerLSP(ILcom/android/server/am/ProcessRecord;Ljava/util/ArrayList;Lcom/android/server/am/ActiveUids;ZZ)V

    .line 625
    return-void
.end method

.method protected performUpdateOomAdjLSP(Lcom/android/server/am/ProcessRecord;I)Z
    .registers 22
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "oomAdjReason"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 666
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    iget-object v0, v8, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v0}, Lcom/android/server/am/ActivityManagerService;->getTopApp()Lcom/android/server/am/ProcessRecord;

    move-result-object v10

    .line 668
    .local v10, "topApp":Lcom/android/server/am/ProcessRecord;
    move/from16 v11, p2

    iput v11, v8, Lcom/android/server/am/OomAdjuster;->mLastReason:I

    .line 669
    invoke-static/range {p2 .. p2}, Lcom/android/server/am/OomAdjuster;->oomAdjReasonToString(I)Ljava/lang/String;

    move-result-object v0

    const-wide/16 v12, 0x40

    invoke-static {v12, v13, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 671
    iget-object v14, v9, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 674
    .local v14, "state":Lcom/android/server/am/ProcessStateRecord;
    iget-object v15, v8, Lcom/android/server/am/OomAdjuster;->mTmpProcessList:Ljava/util/ArrayList;

    .line 675
    .local v15, "processes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    iget-object v7, v8, Lcom/android/server/am/OomAdjuster;->mTmpUidRecords:Lcom/android/server/am/ActiveUids;

    .line 676
    .local v7, "uids":Lcom/android/server/am/ActiveUids;
    iget-object v0, v8, Lcom/android/server/am/OomAdjuster;->mPendingProcessSet:Landroid/util/ArraySet;

    invoke-virtual {v0, v9}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 677
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/am/OomAdjuster;->enqueuePendingTopAppIfNecessaryLSP()I

    move-result v0

    iput v0, v8, Lcom/android/server/am/OomAdjuster;->mProcessStateCurTop:I

    .line 679
    iget-object v0, v8, Lcom/android/server/am/OomAdjuster;->mPendingProcessSet:Landroid/util/ArraySet;

    invoke-virtual {v8, v0, v15, v7}, Lcom/android/server/am/OomAdjuster;->collectReachableProcessesLocked(Landroid/util/ArraySet;Ljava/util/ArrayList;Lcom/android/server/am/ActiveUids;)Z

    move-result v16

    .line 683
    .local v16, "containsCycle":Z
    iget-object v0, v8, Lcom/android/server/am/OomAdjuster;->mPendingProcessSet:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->clear()V

    .line 685
    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v17

    .line 686
    .local v17, "size":I
    if-lez v17, :cond_49

    .line 688
    const/4 v6, 0x0

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object v2, v10

    move-object v3, v15

    move-object v4, v7

    move/from16 v5, v16

    invoke-direct/range {v0 .. v6}, Lcom/android/server/am/OomAdjuster;->updateOomAdjInnerLSP(ILcom/android/server/am/ProcessRecord;Ljava/util/ArrayList;Lcom/android/server/am/ActiveUids;ZZ)V

    move-object/from16 v18, v7

    goto :goto_72

    .line 689
    :cond_49
    invoke-virtual {v14}, Lcom/android/server/am/ProcessStateRecord;->getCurRawAdj()I

    move-result v0

    const/16 v1, 0x3e9

    if-ne v0, v1, :cond_70

    .line 692
    invoke-virtual {v15, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 693
    invoke-virtual {v8, v15}, Lcom/android/server/am/OomAdjuster;->assignCachedAdjIfNecessary(Ljava/util/ArrayList;)V

    .line 694
    iget-object v0, v8, Lcom/android/server/am/OomAdjuster;->mInjector:Lcom/android/server/am/OomAdjuster$Injector;

    invoke-virtual {v0}, Lcom/android/server/am/OomAdjuster$Injector;->getUptimeMillis()J

    move-result-wide v3

    iget-object v0, v8, Lcom/android/server/am/OomAdjuster;->mInjector:Lcom/android/server/am/OomAdjuster$Injector;

    .line 695
    invoke-virtual {v0}, Lcom/android/server/am/OomAdjuster$Injector;->getElapsedRealtimeMillis()J

    move-result-wide v5

    .line 694
    const/4 v2, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v18, v7

    .end local v7    # "uids":Lcom/android/server/am/ActiveUids;
    .local v18, "uids":Lcom/android/server/am/ActiveUids;
    move/from16 v7, p2

    invoke-virtual/range {v0 .. v7}, Lcom/android/server/am/OomAdjuster;->applyOomAdjLSP(Lcom/android/server/am/ProcessRecord;ZJJI)Z

    goto :goto_72

    .line 689
    .end local v18    # "uids":Lcom/android/server/am/ActiveUids;
    .restart local v7    # "uids":Lcom/android/server/am/ActiveUids;
    :cond_70
    move-object/from16 v18, v7

    .line 697
    .end local v7    # "uids":Lcom/android/server/am/ActiveUids;
    .restart local v18    # "uids":Lcom/android/server/am/ActiveUids;
    :goto_72
    iget-object v0, v8, Lcom/android/server/am/OomAdjuster;->mTmpProcessList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 698
    iget-object v0, v8, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v0}, Lcom/android/server/am/ActivityManagerService;->clearPendingTopAppLocked()V

    .line 699
    invoke-static {v12, v13}, Landroid/os/Trace;->traceEnd(J)V

    .line 700
    const/4 v0, 0x1

    return v0
.end method

.method protected performUpdateOomAdjPendingTargetsLocked(I)V
    .registers 15
    .param p1, "oomAdjReason"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 947
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v0}, Lcom/android/server/am/ActivityManagerService;->getTopApp()Lcom/android/server/am/ProcessRecord;

    move-result-object v0

    .line 949
    .local v0, "topApp":Lcom/android/server/am/ProcessRecord;
    iput p1, p0, Lcom/android/server/am/OomAdjuster;->mLastReason:I

    .line 950
    invoke-static {p1}, Lcom/android/server/am/OomAdjuster;->oomAdjReasonToString(I)Ljava/lang/String;

    move-result-object v1

    const-wide/16 v8, 0x40

    invoke-static {v8, v9, v1}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 951
    invoke-virtual {p0}, Lcom/android/server/am/OomAdjuster;->enqueuePendingTopAppIfNecessaryLSP()I

    move-result v1

    iput v1, p0, Lcom/android/server/am/OomAdjuster;->mProcessStateCurTop:I

    .line 953
    iget-object v10, p0, Lcom/android/server/am/OomAdjuster;->mTmpProcessList:Ljava/util/ArrayList;

    .line 954
    .local v10, "processes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    iget-object v11, p0, Lcom/android/server/am/OomAdjuster;->mTmpUidRecords:Lcom/android/server/am/ActiveUids;

    .line 955
    .local v11, "uids":Lcom/android/server/am/ActiveUids;
    iget-object v1, p0, Lcom/android/server/am/OomAdjuster;->mPendingProcessSet:Landroid/util/ArraySet;

    invoke-virtual {p0, v1, v10, v11}, Lcom/android/server/am/OomAdjuster;->collectReachableProcessesLocked(Landroid/util/ArraySet;Ljava/util/ArrayList;Lcom/android/server/am/ActiveUids;)Z

    .line 956
    iget-object v1, p0, Lcom/android/server/am/OomAdjuster;->mPendingProcessSet:Landroid/util/ArraySet;

    invoke-virtual {v1}, Landroid/util/ArraySet;->clear()V

    .line 957
    iget-object v12, p0, Lcom/android/server/am/OomAdjuster;->mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForProcLockedSection()V

    monitor-enter v12

    .line 958
    const/4 v6, 0x1

    const/4 v7, 0x0

    move-object v1, p0

    move v2, p1

    move-object v3, v0

    move-object v4, v10

    move-object v5, v11

    :try_start_32
    invoke-direct/range {v1 .. v7}, Lcom/android/server/am/OomAdjuster;->updateOomAdjInnerLSP(ILcom/android/server/am/ProcessRecord;Ljava/util/ArrayList;Lcom/android/server/am/ActiveUids;ZZ)V

    .line 959
    monitor-exit v12
    :try_end_36
    .catchall {:try_start_32 .. :try_end_36} :catchall_45

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    .line 960
    invoke-virtual {v10}, Ljava/util/ArrayList;->clear()V

    .line 961
    iget-object v1, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v1}, Lcom/android/server/am/ActivityManagerService;->clearPendingTopAppLocked()V

    .line 963
    invoke-static {v8, v9}, Landroid/os/Trace;->traceEnd(J)V

    .line 964
    return-void

    .line 959
    :catchall_45
    move-exception v1

    :try_start_46
    monitor-exit v12
    :try_end_47
    .catchall {:try_start_46 .. :try_end_47} :catchall_45

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    throw v1
.end method

.method protected postUpdateOomAdjInnerLSP(ILcom/android/server/am/ActiveUids;JJJZ)V
    .registers 22
    .param p1, "oomAdjReason"    # I
    .param p2, "activeUids"    # Lcom/android/server/am/ActiveUids;
    .param p3, "now"    # J
    .param p5, "nowElapsed"    # J
    .param p7, "oldTime"    # J
    .param p9, "doingAll"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 1107
    move-object v11, p0

    const/4 v0, 0x0

    iput v0, v11, Lcom/android/server/am/OomAdjuster;->mNumNonCachedProcs:I

    .line 1108
    iput v0, v11, Lcom/android/server/am/OomAdjuster;->mNumCachedHiddenProcs:I

    .line 1110
    move-object v1, p0

    move-wide v2, p3

    move-wide/from16 v4, p5

    move-wide/from16 v6, p7

    move-object v8, p2

    move v9, p1

    move/from16 v10, p9

    invoke-direct/range {v1 .. v10}, Lcom/android/server/am/OomAdjuster;->updateAndTrimProcessLSP(JJJLcom/android/server/am/ActiveUids;IZ)V

    .line 1112
    iget v0, v11, Lcom/android/server/am/OomAdjuster;->mNewNumServiceProcs:I

    iput v0, v11, Lcom/android/server/am/OomAdjuster;->mNumServiceProcs:I

    .line 1114
    iget-object v0, v11, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-boolean v0, v0, Lcom/android/server/am/ActivityManagerService;->mAlwaysFinishActivities:Z

    if-eqz v0, :cond_26

    .line 1117
    iget-object v0, v11, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mAtmInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    const-string v1, "always-finish"

    invoke-virtual {v0, v1}, Lcom/android/server/wm/ActivityTaskManagerInternal;->scheduleDestroyAllActivities(Ljava/lang/String;)V

    .line 1120
    :cond_26
    move-object v1, p2

    move-wide/from16 v2, p5

    invoke-virtual {p0, p2, v2, v3}, Lcom/android/server/am/OomAdjuster;->updateUidsLSP(Lcom/android/server/am/ActiveUids;J)V

    .line 1122
    iget-object v0, v11, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mProcessStats:Lcom/android/server/am/ProcessStatsService;

    iget-object v4, v0, Lcom/android/server/am/ProcessStatsService;->mLock:Ljava/lang/Object;

    monitor-enter v4

    .line 1123
    :try_start_33
    iget-object v0, v11, Lcom/android/server/am/OomAdjuster;->mInjector:Lcom/android/server/am/OomAdjuster$Injector;

    invoke-virtual {v0}, Lcom/android/server/am/OomAdjuster$Injector;->getUptimeMillis()J

    move-result-wide v5

    .line 1124
    .local v5, "nowUptime":J
    iget-object v0, v11, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mProcessStats:Lcom/android/server/am/ProcessStatsService;

    invoke-virtual {v0, v5, v6}, Lcom/android/server/am/ProcessStatsService;->shouldWriteNowLocked(J)Z

    move-result v0

    if-eqz v0, :cond_58

    .line 1125
    iget-object v0, v11, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    new-instance v7, Lcom/android/server/am/ActivityManagerService$ProcStatsRunnable;

    iget-object v8, v11, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v9, v11, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v9, v9, Lcom/android/server/am/ActivityManagerService;->mProcessStats:Lcom/android/server/am/ProcessStatsService;

    invoke-direct {v7, v8, v9}, Lcom/android/server/am/ActivityManagerService$ProcStatsRunnable;-><init>(Lcom/android/server/am/ActivityManagerService;Lcom/android/server/am/ProcessStatsService;)V

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_58

    .line 1131
    .end local v5    # "nowUptime":J
    :catchall_56
    move-exception v0

    goto :goto_8a

    .line 1130
    .restart local v5    # "nowUptime":J
    :cond_58
    :goto_58
    iget-object v0, v11, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mProcessStats:Lcom/android/server/am/ProcessStatsService;

    iget v7, v11, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    invoke-virtual {v0, v7, v5, v6}, Lcom/android/server/am/ProcessStatsService;->updateTrackingAssociationsLocked(IJ)V

    .line 1131
    .end local v5    # "nowUptime":J
    monitor-exit v4
    :try_end_62
    .catchall {:try_start_33 .. :try_end_62} :catchall_56

    .line 1133
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ:Z

    if-eqz v0, :cond_89

    .line 1134
    iget-object v0, v11, Lcom/android/server/am/OomAdjuster;->mInjector:Lcom/android/server/am/OomAdjuster$Injector;

    invoke-virtual {v0}, Lcom/android/server/am/OomAdjuster$Injector;->getUptimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, p3

    .line 1139
    .local v4, "duration":J
    sget-object v0, Lcom/android/server/am/ActivityManagerService;->TAG_OOM_ADJ:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Did OOM ADJ in "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string/jumbo v7, "ms"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1142
    .end local v4    # "duration":J
    :cond_89
    return-void

    .line 1131
    :goto_8a
    :try_start_8a
    monitor-exit v4
    :try_end_8b
    .catchall {:try_start_8a .. :try_end_8b} :catchall_56

    throw v0
.end method

.method removeOomAdjTargetLocked(Lcom/android/server/am/ProcessRecord;Z)V
    .registers 5
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "procDied"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 851
    if-eqz p1, :cond_12

    .line 852
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mPendingProcessSet:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 853
    if-eqz p2, :cond_12

    .line 854
    invoke-static {}, Lcom/android/server/am/PlatformCompatCache;->getInstance()Lcom/android/server/am/PlatformCompatCache;

    move-result-object v0

    iget-object v1, p1, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v0, v1}, Lcom/android/server/am/PlatformCompatCache;->invalidate(Landroid/content/pm/ApplicationInfo;)V

    .line 857
    :cond_12
    return-void
.end method

.method protected reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "msg"    # Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 3366
    invoke-static {p1, p2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3367
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mOomAdjObserverLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3368
    :try_start_8
    iget-object v1, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mCurOomAdjObserver:Lcom/android/server/am/ActivityManagerService$OomAdjObserver;

    if-eqz v1, :cond_1e

    .line 3369
    iget-object v1, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mUiHandler:Landroid/os/Handler;

    const/16 v2, 0x46

    invoke-virtual {v1, v2, p2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 3370
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    goto :goto_1e

    .line 3372
    :catchall_1c
    move-exception v1

    goto :goto_20

    :cond_1e
    :goto_1e
    monitor-exit v0

    .line 3373
    return-void

    .line 3372
    :goto_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_8 .. :try_end_21} :catchall_1c

    throw v1
.end method

.method resetInternal()V
    .registers 1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 3992
    return-void
.end method

.method setAttachingProcessStatesLSP(Lcom/android/server/am/ProcessRecord;)V
    .registers 12
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 3664
    const/4 v0, 0x2

    .line 3665
    .local v0, "initialSchedGroup":I
    const/16 v1, 0x13

    .line 3666
    .local v1, "initialProcState":I
    const/4 v2, 0x0

    .line 3667
    .local v2, "initialCapability":I
    const/4 v3, 0x1

    .line 3668
    .local v3, "initialCached":Z
    iget-object v4, p1, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 3669
    .local v4, "state":Lcom/android/server/am/ProcessStateRecord;
    invoke-virtual {v4}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v5

    .line 3670
    .local v5, "prevProcState":I
    invoke-virtual {v4}, Lcom/android/server/am/ProcessStateRecord;->getCurRawAdj()I

    move-result v6

    .line 3673
    .local v6, "prevAdj":I
    invoke-virtual {v4}, Lcom/android/server/am/ProcessStateRecord;->hasForegroundActivities()Z

    move-result v7

    if-eqz v7, :cond_61

    .line 3678
    :try_start_15
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getWindowProcessController()Lcom/android/server/wm/WindowProcessController;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/server/wm/WindowProcessController;->onTopProcChanged()V

    .line 3679
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->useFifoUiScheduling()Z

    move-result v7

    if-eqz v7, :cond_2d

    .line 3680
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v7

    const/4 v8, 0x1

    invoke-static {v7, v8}, Lcom/android/server/am/ActivityManagerService;->scheduleAsFifoPriority(IZ)Z

    goto :goto_36

    .line 3690
    :catch_2b
    move-exception v7

    goto :goto_42

    .line 3682
    :cond_2d
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v7

    const/16 v8, -0xa

    invoke-static {v7, v8}, Landroid/os/Process;->setThreadPriority(II)V

    .line 3684
    :goto_36
    invoke-direct {p0, v4}, Lcom/android/server/am/OomAdjuster;->isScreenOnOrAnimatingLocked(Lcom/android/server/am/ProcessStateRecord;)Z

    move-result v7
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_3a} :catch_2b

    if-eqz v7, :cond_3e

    .line 3685
    const/4 v0, 0x3

    .line 3686
    const/4 v1, 0x2

    .line 3688
    :cond_3e
    const/16 v2, 0x7f

    .line 3689
    const/4 v3, 0x0

    .line 3692
    goto :goto_61

    .line 3690
    :goto_42
    nop

    .line 3691
    .local v7, "e":Ljava/lang/Exception;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Failed to pre-set top priority to "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, " "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "OomAdjuster"

    invoke-static {v9, v8}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3695
    .end local v7    # "e":Ljava/lang/Exception;
    :cond_61
    :goto_61
    invoke-virtual {v4, v0}, Lcom/android/server/am/ProcessStateRecord;->setCurrentSchedulingGroup(I)V

    .line 3696
    invoke-virtual {v4, v1}, Lcom/android/server/am/ProcessStateRecord;->setCurProcState(I)V

    .line 3697
    invoke-virtual {v4, v1}, Lcom/android/server/am/ProcessStateRecord;->setCurRawProcState(I)V

    .line 3698
    invoke-virtual {v4, v2}, Lcom/android/server/am/ProcessStateRecord;->setCurCapability(I)V

    .line 3700
    const/4 v7, 0x0

    invoke-virtual {v4, v7}, Lcom/android/server/am/ProcessStateRecord;->setCurAdj(I)V

    .line 3701
    invoke-virtual {v4, v7}, Lcom/android/server/am/ProcessStateRecord;->setCurRawAdj(I)V

    .line 3702
    const/4 v8, 0x0

    invoke-virtual {v4, v8}, Lcom/android/server/am/ProcessStateRecord;->setForcingToImportant(Ljava/lang/Object;)V

    .line 3703
    invoke-virtual {v4, v7}, Lcom/android/server/am/ProcessStateRecord;->setHasShownUi(Z)V

    .line 3705
    invoke-virtual {p0, p1, v5}, Lcom/android/server/am/OomAdjuster;->onProcessStateChanged(Lcom/android/server/am/ProcessRecord;I)V

    .line 3706
    invoke-virtual {p0, p1, v6}, Lcom/android/server/am/OomAdjuster;->onProcessOomAdjChanged(Lcom/android/server/am/ProcessRecord;I)V

    .line 3707
    return-void
.end method

.method protected setIntermediateAdjLSP(Lcom/android/server/am/ProcessRecord;III)I
    .registers 7
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "adj"    # I
    .param p3, "prevRawAppAdj"    # I
    .param p4, "schedGroup"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 2605
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 2606
    .local v0, "state":Lcom/android/server/am/ProcessStateRecord;
    invoke-virtual {v0, p2}, Lcom/android/server/am/ProcessStateRecord;->setCurRawAdj(I)V

    .line 2608
    iget-object v1, p1, Lcom/android/server/am/ProcessRecord;->mServices:Lcom/android/server/am/ProcessServiceRecord;

    invoke-virtual {v1, p2}, Lcom/android/server/am/ProcessServiceRecord;->modifyRawOomAdj(I)I

    move-result p2

    .line 2609
    invoke-virtual {v0}, Lcom/android/server/am/ProcessStateRecord;->getMaxAdj()I

    move-result v1

    if-le p2, v1, :cond_1a

    .line 2610
    invoke-virtual {v0}, Lcom/android/server/am/ProcessStateRecord;->getMaxAdj()I

    move-result p2

    .line 2611
    const/16 v1, 0xfa

    if-gt p2, v1, :cond_1a

    .line 2612
    const/4 p4, 0x2

    .line 2616
    :cond_1a
    invoke-virtual {v0, p2}, Lcom/android/server/am/ProcessStateRecord;->setCurAdj(I)V

    .line 2618
    return p4
.end method

.method protected setIntermediateProcStateLSP(Lcom/android/server/am/ProcessRecord;II)V
    .registers 5
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "procState"    # I
    .param p3, "prevProcState"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 2624
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 2625
    .local v0, "state":Lcom/android/server/am/ProcessStateRecord;
    invoke-virtual {v0, p2}, Lcom/android/server/am/ProcessStateRecord;->setCurProcState(I)V

    .line 2626
    invoke-virtual {v0, p2}, Lcom/android/server/am/ProcessStateRecord;->setCurRawProcState(I)V

    .line 2627
    return-void
.end method

.method protected setIntermediateSchedGroupLSP(Lcom/android/server/am/ProcessStateRecord;I)V
    .registers 5
    .param p1, "state"    # Lcom/android/server/am/ProcessStateRecord;
    .param p2, "schedGroup"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 2633
    invoke-virtual {p1}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v0

    const/4 v1, 0x5

    nop

    if-lt v0, v1, :cond_1c

    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mWakefulness:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 2634
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1c

    .line 2635
    invoke-virtual {p1}, Lcom/android/server/am/ProcessStateRecord;->shouldScheduleLikeTopApp()Z

    move-result v0

    if-nez v0, :cond_1c

    .line 2636
    if-le p2, v1, :cond_1c

    .line 2637
    const/4 p2, 0x1

    .line 2641
    :cond_1c
    invoke-virtual {p1, p2}, Lcom/android/server/am/ProcessStateRecord;->setCurrentSchedulingGroup(I)V

    .line 2642
    return-void
.end method

.method setUidTempAllowlistStateLSP(IZ)V
    .registers 6
    .param p1, "uid"    # I
    .param p2, "onAllowlist"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 3851
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mActiveUids:Lcom/android/server/am/ActiveUids;

    invoke-virtual {v0, p1}, Lcom/android/server/am/ActiveUids;->get(I)Lcom/android/server/am/UidRecord;

    move-result-object v0

    .line 3852
    .local v0, "uidRec":Lcom/android/server/am/UidRecord;
    if-eqz v0, :cond_2c

    invoke-virtual {v0}, Lcom/android/server/am/UidRecord;->isCurAllowListed()Z

    move-result v1

    if-eq v1, p2, :cond_2c

    .line 3853
    invoke-virtual {v0, p2}, Lcom/android/server/am/UidRecord;->setCurAllowListed(Z)V

    .line 3854
    invoke-static {}, Lcom/android/server/am/Flags;->migrateFullOomadjUpdates()Z

    .line 3855
    invoke-virtual {v0}, Lcom/android/server/am/UidRecord;->getNumOfProcs()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_1a
    if-ltz v1, :cond_26

    .line 3856
    invoke-virtual {v0, v1}, Lcom/android/server/am/UidRecord;->getProcessRecordByIndex(I)Lcom/android/server/am/ProcessRecord;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/android/server/am/OomAdjuster;->enqueueOomAdjTargetLocked(Lcom/android/server/am/ProcessRecord;)V

    .line 3855
    add-int/lit8 v1, v1, -0x1

    goto :goto_1a

    :cond_26
    nop

    .line 3858
    .end local v1    # "i":I
    const/16 v1, 0xa

    invoke-virtual {p0, v1}, Lcom/android/server/am/OomAdjuster;->updateOomAdjPendingTargetsLocked(I)V

    .line 3863
    :cond_2c
    return-void
.end method

.method unfreezeTemporarily(Lcom/android/server/am/ProcessRecord;I)V
    .registers 10
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "reason"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 3945
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;

    invoke-virtual {v0}, Lcom/android/server/am/CachedAppOptimizer;->useFreezer()Z

    move-result v0

    if-nez v0, :cond_9

    .line 3946
    return-void

    .line 3949
    :cond_9
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mOptRecord:Lcom/android/server/am/ProcessCachedOptimizerRecord;

    .line 3950
    .local v0, "opt":Lcom/android/server/am/ProcessCachedOptimizerRecord;
    invoke-virtual {v0}, Lcom/android/server/am/ProcessCachedOptimizerRecord;->isFrozen()Z

    move-result v1

    if-nez v1, :cond_18

    invoke-virtual {v0}, Lcom/android/server/am/ProcessCachedOptimizerRecord;->isPendingFreeze()Z

    move-result v1

    if-nez v1, :cond_18

    .line 3951
    return-void

    .line 3954
    :cond_18
    iget-object v1, p0, Lcom/android/server/am/OomAdjuster;->mTmpProcessList:Ljava/util/ArrayList;

    .line 3955
    .local v1, "processes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    iget-object v2, p0, Lcom/android/server/am/OomAdjuster;->mTmpUidRecords:Lcom/android/server/am/ActiveUids;

    .line 3956
    .local v2, "uids":Lcom/android/server/am/ActiveUids;
    iget-object v3, p0, Lcom/android/server/am/OomAdjuster;->mTmpProcessSet:Landroid/util/ArraySet;

    invoke-virtual {v3, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 3957
    iget-object v3, p0, Lcom/android/server/am/OomAdjuster;->mTmpProcessSet:Landroid/util/ArraySet;

    invoke-virtual {p0, v3, v1, v2}, Lcom/android/server/am/OomAdjuster;->collectReachableProcessesLocked(Landroid/util/ArraySet;Ljava/util/ArrayList;Lcom/android/server/am/ActiveUids;)Z

    .line 3958
    iget-object v3, p0, Lcom/android/server/am/OomAdjuster;->mTmpProcessSet:Landroid/util/ArraySet;

    invoke-virtual {v3}, Landroid/util/ArraySet;->clear()V

    .line 3960
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 3961
    .local v3, "size":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_30
    if-ge v4, v3, :cond_40

    .line 3962
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/am/ProcessRecord;

    .line 3963
    .local v5, "proc":Lcom/android/server/am/ProcessRecord;
    iget-object v6, p0, Lcom/android/server/am/OomAdjuster;->mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;

    invoke-virtual {v6, v5, p2}, Lcom/android/server/am/CachedAppOptimizer;->unfreezeTemporarily(Lcom/android/server/am/ProcessRecord;I)V

    .line 3961
    .end local v5    # "proc":Lcom/android/server/am/ProcessRecord;
    add-int/lit8 v4, v4, 0x1

    goto :goto_30

    :cond_40
    nop

    .line 3965
    .end local v4    # "i":I
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 3966
    return-void
.end method

.method updateAppFreezeStateLSP(Lcom/android/server/am/ProcessRecord;IZ)V
    .registers 9
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "oomAdjReason"    # I
    .param p3, "immediate"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 3904
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;

    invoke-virtual {v0}, Lcom/android/server/am/CachedAppOptimizer;->useFreezer()Z

    move-result v0

    if-nez v0, :cond_9

    .line 3905
    return-void

    .line 3908
    :cond_9
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mOptRecord:Lcom/android/server/am/ProcessCachedOptimizerRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessCachedOptimizerRecord;->isFreezeExempt()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 3909
    return-void

    .line 3912
    :cond_12
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mOptRecord:Lcom/android/server/am/ProcessCachedOptimizerRecord;

    .line 3914
    .local v0, "opt":Lcom/android/server/am/ProcessCachedOptimizerRecord;
    invoke-virtual {v0}, Lcom/android/server/am/ProcessCachedOptimizerRecord;->isFrozen()Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-virtual {v0}, Lcom/android/server/am/ProcessCachedOptimizerRecord;->shouldNotFreeze()Z

    move-result v1

    if-eqz v1, :cond_2a

    .line 3915
    iget-object v1, p0, Lcom/android/server/am/OomAdjuster;->mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;

    .line 3916
    invoke-static {p2}, Lcom/android/server/am/CachedAppOptimizer;->getUnfreezeReasonCodeFromOomAdjReason(I)I

    move-result v2

    .line 3915
    invoke-virtual {v1, p1, v2}, Lcom/android/server/am/CachedAppOptimizer;->unfreezeAppLSP(Lcom/android/server/am/ProcessRecord;I)V

    .line 3917
    return-void

    .line 3920
    :cond_2a
    iget-object v1, p1, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 3922
    .local v1, "state":Lcom/android/server/am/ProcessStateRecord;
    invoke-virtual {v1}, Lcom/android/server/am/ProcessStateRecord;->getCurAdj()I

    move-result v2

    const/16 v3, 0x384

    if-lt v2, v3, :cond_90

    invoke-virtual {v0}, Lcom/android/server/am/ProcessCachedOptimizerRecord;->isFrozen()Z

    move-result v2

    if-nez v2, :cond_90

    .line 3923
    invoke-virtual {v0}, Lcom/android/server/am/ProcessCachedOptimizerRecord;->shouldNotFreeze()Z

    move-result v2

    if-nez v2, :cond_90

    .line 3925
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_41
    sget-object v3, Lcom/android/server/am/OomAdjuster;->mFreezerList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_81

    .line 3926
    iget-object v3, p1, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget-object v3, v3, Landroid/content/pm/ApplicationInfo;->processName:Ljava/lang/String;

    sget-object v4, Lcom/android/server/am/OomAdjuster;->mFreezerList:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7e

    .line 3927
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Skip freezing proc "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p1, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "--"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p1, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget-object v4, v4, Landroid/content/pm/ApplicationInfo;->processName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "OomAdjuster"

    invoke-static {v4, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3928
    return-void

    .line 3925
    :cond_7e
    add-int/lit8 v2, v2, 0x1

    goto :goto_41

    :cond_81
    nop

    .line 3932
    .end local v2    # "i":I
    if-nez p3, :cond_8a

    .line 3933
    iget-object v2, p0, Lcom/android/server/am/OomAdjuster;->mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;

    invoke-virtual {v2, p1}, Lcom/android/server/am/CachedAppOptimizer;->freezeAppAsyncLSP(Lcom/android/server/am/ProcessRecord;)V

    goto :goto_9f

    .line 3935
    :cond_8a
    iget-object v2, p0, Lcom/android/server/am/OomAdjuster;->mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;

    invoke-virtual {v2, p1}, Lcom/android/server/am/CachedAppOptimizer;->freezeAppAsyncAtEarliestLSP(Lcom/android/server/am/ProcessRecord;)V

    goto :goto_9f

    .line 3937
    :cond_90
    invoke-virtual {v1}, Lcom/android/server/am/ProcessStateRecord;->getSetAdj()I

    move-result v2

    if-ge v2, v3, :cond_9f

    .line 3938
    iget-object v2, p0, Lcom/android/server/am/OomAdjuster;->mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;

    .line 3939
    invoke-static {p2}, Lcom/android/server/am/CachedAppOptimizer;->getUnfreezeReasonCodeFromOomAdjReason(I)I

    move-result v3

    .line 3938
    invoke-virtual {v2, p1, v3}, Lcom/android/server/am/CachedAppOptimizer;->unfreezeAppLSP(Lcom/android/server/am/ProcessRecord;I)V

    .line 3941
    :cond_9f
    :goto_9f
    return-void
.end method

.method protected updateAppUidRecIfNecessaryLSP(Lcom/android/server/am/ProcessRecord;)V
    .registers 3
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 1476
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->isKilledByAm()Z

    move-result v0

    if-nez v0, :cond_22

    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getThread()Landroid/app/IApplicationThread;

    move-result-object v0

    if-eqz v0, :cond_22

    .line 1477
    iget-boolean v0, p1, Lcom/android/server/am/ProcessRecord;->isolated:Z

    if-eqz v0, :cond_1f

    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mServices:Lcom/android/server/am/ProcessServiceRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessServiceRecord;->numberOfRunningServices()I

    move-result v0

    if-gtz v0, :cond_1f

    .line 1478
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getIsolatedEntryPoint()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1f

    goto :goto_22

    .line 1482
    :cond_1f
    invoke-direct {p0, p1}, Lcom/android/server/am/OomAdjuster;->updateAppUidRecLSP(Lcom/android/server/am/ProcessRecord;)V

    .line 1485
    :cond_22
    :goto_22
    return-void
.end method

.method updateOomAdjFollowUpTargetsLocked()V
    .registers 12
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 913
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mInjector:Lcom/android/server/am/OomAdjuster$Injector;

    invoke-virtual {v0}, Lcom/android/server/am/OomAdjuster$Injector;->getUptimeMillis()J

    move-result-wide v0

    .line 914
    .local v0, "now":J
    const-wide v2, 0x7fffffffffffffffL

    .line 915
    .local v2, "nextFollowUpUptimeMs":J
    const-wide v4, 0x7fffffffffffffffL

    iput-wide v4, p0, Lcom/android/server/am/OomAdjuster;->mNextFollowUpUpdateUptimeMs:J

    .line 916
    iget-object v6, p0, Lcom/android/server/am/OomAdjuster;->mFollowUpUpdateSet:Landroid/util/ArraySet;

    invoke-virtual {v6}, Landroid/util/ArraySet;->size()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    .local v6, "i":I
    :goto_1a
    if-ltz v6, :cond_5c

    .line 917
    iget-object v7, p0, Lcom/android/server/am/OomAdjuster;->mFollowUpUpdateSet:Landroid/util/ArraySet;

    invoke-virtual {v7, v6}, Landroid/util/ArraySet;->valueAtUnchecked(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/am/ProcessRecord;

    .line 918
    .local v7, "proc":Lcom/android/server/am/ProcessRecord;
    iget-object v8, v7, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v8}, Lcom/android/server/am/ProcessStateRecord;->getFollowupUpdateUptimeMs()J

    move-result-wide v8

    .line 920
    .local v8, "followUpUptimeMs":J
    invoke-virtual {v7}, Lcom/android/server/am/ProcessRecord;->isKilled()Z

    move-result v10

    if-eqz v10, :cond_36

    .line 922
    iget-object v10, p0, Lcom/android/server/am/OomAdjuster;->mFollowUpUpdateSet:Landroid/util/ArraySet;

    invoke-virtual {v10, v6}, Landroid/util/ArraySet;->removeAt(I)Ljava/lang/Object;

    goto :goto_59

    .line 923
    :cond_36
    cmp-long v10, v8, v0

    if-gtz v10, :cond_4a

    .line 925
    iget-object v10, p0, Lcom/android/server/am/OomAdjuster;->mPendingProcessSet:Landroid/util/ArraySet;

    invoke-virtual {v10, v7}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 926
    iget-object v10, v7, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v10, v4, v5}, Lcom/android/server/am/ProcessStateRecord;->setFollowupUpdateUptimeMs(J)V

    .line 927
    iget-object v10, p0, Lcom/android/server/am/OomAdjuster;->mFollowUpUpdateSet:Landroid/util/ArraySet;

    invoke-virtual {v10, v6}, Landroid/util/ArraySet;->removeAt(I)Ljava/lang/Object;

    goto :goto_59

    .line 928
    :cond_4a
    cmp-long v10, v8, v2

    if-gez v10, :cond_50

    .line 930
    move-wide v2, v8

    goto :goto_59

    .line 931
    :cond_50
    cmp-long v10, v8, v4

    if-nez v10, :cond_59

    .line 933
    iget-object v10, p0, Lcom/android/server/am/OomAdjuster;->mFollowUpUpdateSet:Landroid/util/ArraySet;

    invoke-virtual {v10, v6}, Landroid/util/ArraySet;->removeAt(I)Ljava/lang/Object;

    .line 916
    .end local v7    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v8    # "followUpUptimeMs":J
    :cond_59
    :goto_59
    add-int/lit8 v6, v6, -0x1

    goto :goto_1a

    :cond_5c
    nop

    .line 937
    .end local v6    # "i":I
    cmp-long v4, v2, v4

    if-eqz v4, :cond_64

    .line 939
    invoke-direct {p0, v2, v3, v0, v1}, Lcom/android/server/am/OomAdjuster;->scheduleFollowUpOomAdjusterUpdateLocked(JJ)V

    .line 942
    :cond_64
    const/16 v4, 0x17

    invoke-virtual {p0, v4}, Lcom/android/server/am/OomAdjuster;->updateOomAdjPendingTargetsLocked(I)V

    .line 943
    return-void
.end method

.method updateOomAdjLocked(I)V
    .registers 4
    .param p1, "oomAdjReason"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 596
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForProcLockedSection()V

    monitor-enter v0

    .line 597
    :try_start_6
    invoke-direct {p0, p1}, Lcom/android/server/am/OomAdjuster;->updateOomAdjLSP(I)V

    .line 598
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_6 .. :try_end_a} :catchall_e

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    .line 599
    return-void

    .line 598
    :catchall_e
    move-exception v1

    :try_start_f
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_f .. :try_end_10} :catchall_e

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    throw v1
.end method

.method updateOomAdjLocked(Lcom/android/server/am/ProcessRecord;I)Z
    .registers 5
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "oomAdjReason"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 637
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForProcLockedSection()V

    monitor-enter v0

    .line 638
    :try_start_6
    invoke-direct {p0, p1, p2}, Lcom/android/server/am/OomAdjuster;->updateOomAdjLSP(Lcom/android/server/am/ProcessRecord;I)Z

    move-result v1

    monitor-exit v0
    :try_end_b
    .catchall {:try_start_6 .. :try_end_b} :catchall_f

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    return v1

    .line 639
    :catchall_f
    move-exception v1

    :try_start_10
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_f

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    throw v1
.end method

.method updateOomAdjPendingTargetsLocked(I)V
    .registers 4
    .param p1, "oomAdjReason"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 886
    iget-boolean v0, p0, Lcom/android/server/am/OomAdjuster;->mPendingFullOomAdjUpdate:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    .line 887
    iput-boolean v1, p0, Lcom/android/server/am/OomAdjuster;->mPendingFullOomAdjUpdate:Z

    .line 888
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mPendingProcessSet:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->clear()V

    .line 889
    invoke-virtual {p0, p1}, Lcom/android/server/am/OomAdjuster;->updateOomAdjLocked(I)V

    .line 890
    return-void

    .line 892
    :cond_10
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mPendingProcessSet:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 893
    return-void

    .line 896
    :cond_19
    iget-boolean v0, p0, Lcom/android/server/am/OomAdjuster;->mOomAdjUpdateOngoing:Z

    if-eqz v0, :cond_1e

    .line 899
    return-void

    .line 902
    :cond_1e
    const/4 v0, 0x1

    :try_start_1f
    iput-boolean v0, p0, Lcom/android/server/am/OomAdjuster;->mOomAdjUpdateOngoing:Z

    .line 903
    invoke-virtual {p0, p1}, Lcom/android/server/am/OomAdjuster;->performUpdateOomAdjPendingTargetsLocked(I)V
    :try_end_24
    .catchall {:try_start_1f .. :try_end_24} :catchall_2b

    .line 906
    iput-boolean v1, p0, Lcom/android/server/am/OomAdjuster;->mOomAdjUpdateOngoing:Z

    .line 907
    invoke-virtual {p0, p1}, Lcom/android/server/am/OomAdjuster;->updateOomAdjPendingTargetsLocked(I)V

    .line 908
    nop

    .line 909
    return-void

    .line 906
    :catchall_2b
    move-exception v0

    iput-boolean v1, p0, Lcom/android/server/am/OomAdjuster;->mOomAdjUpdateOngoing:Z

    .line 907
    invoke-virtual {p0, p1}, Lcom/android/server/am/OomAdjuster;->updateOomAdjPendingTargetsLocked(I)V

    .line 908
    throw v0
.end method

.method protected updateUidsLSP(Lcom/android/server/am/ActiveUids;J)V
    .registers 29
    .param p1, "activeUids"    # Lcom/android/server/am/ActiveUids;
    .param p2, "nowElapsed"    # J
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 1508
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    iget-object v4, v0, Lcom/android/server/am/OomAdjuster;->mProcessList:Lcom/android/server/am/ProcessList;

    invoke-virtual {v4, v1}, Lcom/android/server/am/ProcessList;->incrementProcStateSeqAndNotifyAppsLOSP(Lcom/android/server/am/ActiveUids;)V

    .line 1510
    iget-object v4, v0, Lcom/android/server/am/OomAdjuster;->mTmpBecameIdle:Ljava/util/ArrayList;

    .line 1511
    .local v4, "becameIdle":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/UidRecord;>;"
    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V

    .line 1514
    iget-object v5, v0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v5, v5, Lcom/android/server/am/ActivityManagerService;->mLocalPowerManager:Landroid/os/PowerManagerInternal;

    if-eqz v5, :cond_1d

    .line 1515
    iget-object v5, v0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v5, v5, Lcom/android/server/am/ActivityManagerService;->mLocalPowerManager:Landroid/os/PowerManagerInternal;

    invoke-virtual {v5}, Landroid/os/PowerManagerInternal;->startUidChanges()V

    .line 1517
    :cond_1d
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ActiveUids;->size()I

    move-result v5

    const/4 v6, 0x1

    sub-int/2addr v5, v6

    .local v5, "i":I
    :goto_23
    if-ltz v5, :cond_271

    .line 1518
    invoke-virtual {v1, v5}, Lcom/android/server/am/ActiveUids;->valueAt(I)Lcom/android/server/am/UidRecord;

    move-result-object v7

    .line 1519
    .local v7, "uidRec":Lcom/android/server/am/UidRecord;
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getCurProcState()I

    move-result v8

    const/16 v9, 0x14

    if-eq v8, v9, :cond_261

    .line 1520
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getSetProcState()I

    move-result v8

    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getCurProcState()I

    move-result v10

    if-ne v8, v10, :cond_55

    .line 1521
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getSetCapability()I

    move-result v8

    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getCurCapability()I

    move-result v10

    if-ne v8, v10, :cond_55

    .line 1522
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->isSetAllowListed()Z

    move-result v8

    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->isCurAllowListed()Z

    move-result v10

    if-ne v8, v10, :cond_55

    .line 1523
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getProcAdjChanged()Z

    move-result v8

    if-eqz v8, :cond_261

    .line 1524
    :cond_55
    const/4 v8, 0x0

    .line 1525
    .local v8, "uidChange":I
    iget-object v10, v0, Lcom/android/server/am/OomAdjuster;->mLogger:Lcom/android/server/am/OomAdjusterDebugLogger;

    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getUid()I

    move-result v11

    invoke-virtual {v10, v11}, Lcom/android/server/am/OomAdjusterDebugLogger;->shouldLog(I)Z

    move-result v10

    .line 1526
    .local v10, "shouldLog":Z
    sget-boolean v11, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_UID_OBSERVERS:Z

    if-eqz v11, :cond_ca

    .line 1527
    sget-object v11, Lcom/android/server/am/ActivityManagerService;->TAG_UID_OBSERVERS:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Changes in "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v13, ": proc state from "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1528
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getSetProcState()I

    move-result v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, " to "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1529
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getCurProcState()I

    move-result v14

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, ", capability from "

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1530
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getSetCapability()I

    move-result v14

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getCurCapability()I

    move-result v14

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, ", allowlist from "

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1531
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->isSetAllowListed()Z

    move-result v14

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1532
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->isCurAllowListed()Z

    move-result v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v13, ", procAdjChanged: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1533
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getProcAdjChanged()Z

    move-result v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 1527
    invoke-static {v11, v12}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1535
    :cond_ca
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getCurProcState()I

    move-result v11

    invoke-static {v11}, Landroid/app/ActivityManager;->isProcStateBackground(I)Z

    move-result v11

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    if-eqz v11, :cond_15a

    .line 1536
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->isCurAllowListed()Z

    move-result v11

    if-nez v11, :cond_157

    .line 1542
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getSetProcState()I

    move-result v11

    invoke-static {v11}, Landroid/app/ActivityManager;->isProcStateBackground(I)Z

    move-result v11

    if-eqz v11, :cond_f9

    .line 1543
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->isSetAllowListed()Z

    move-result v11

    if-nez v11, :cond_f9

    .line 1544
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getLastBackgroundTime()J

    move-result-wide v15

    cmp-long v11, v15, v13

    if-nez v11, :cond_f6

    goto :goto_f9

    :cond_f6
    move/from16 v17, v10

    goto :goto_13d

    .line 1545
    :cond_f9
    :goto_f9
    invoke-virtual {v7, v2, v3}, Lcom/android/server/am/UidRecord;->setLastBackgroundTime(J)V

    .line 1546
    if-eqz v10, :cond_107

    .line 1547
    iget-object v11, v0, Lcom/android/server/am/OomAdjuster;->mLogger:Lcom/android/server/am/OomAdjusterDebugLogger;

    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getUid()I

    move-result v13

    invoke-virtual {v11, v13, v2, v3}, Lcom/android/server/am/OomAdjusterDebugLogger;->logSetLastBackgroundTime(IJ)V

    .line 1549
    :cond_107
    iget-object v11, v0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-boolean v11, v11, Lcom/android/server/am/ActivityManagerService;->mDeterministicUidIdle:Z

    const/16 v13, 0x3a

    nop

    if-nez v11, :cond_11e

    iget-object v11, v0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v11, v11, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    .line 1550
    invoke-virtual {v11, v13}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v11

    if-nez v11, :cond_11b

    goto :goto_11e

    :cond_11b
    move/from16 v17, v10

    goto :goto_13d

    .line 1555
    :cond_11e
    :goto_11e
    if-eqz v10, :cond_130

    .line 1556
    iget-object v11, v0, Lcom/android/server/am/OomAdjuster;->mLogger:Lcom/android/server/am/OomAdjusterDebugLogger;

    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getUid()I

    move-result v14

    iget-object v15, v0, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    move/from16 v17, v10

    .end local v10    # "shouldLog":Z
    .local v17, "shouldLog":Z
    iget-wide v9, v15, Lcom/android/server/am/ActivityManagerConstants;->BACKGROUND_SETTLE_TIME:J

    invoke-virtual {v11, v14, v9, v10}, Lcom/android/server/am/OomAdjusterDebugLogger;->logScheduleUidIdle1(IJ)V

    goto :goto_132

    .line 1555
    .end local v17    # "shouldLog":Z
    .restart local v10    # "shouldLog":Z
    :cond_130
    move/from16 v17, v10

    .line 1559
    .end local v10    # "shouldLog":Z
    .restart local v17    # "shouldLog":Z
    :goto_132
    iget-object v9, v0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v9, v9, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    iget-object v10, v0, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v10, v10, Lcom/android/server/am/ActivityManagerConstants;->BACKGROUND_SETTLE_TIME:J

    invoke-virtual {v9, v13, v10, v11}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 1563
    :goto_13d
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->isIdle()Z

    move-result v9

    if-eqz v9, :cond_17f

    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->isSetIdle()Z

    move-result v9

    if-nez v9, :cond_17f

    .line 1564
    or-int/lit8 v8, v8, 0x2

    .line 1565
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getSetProcState()I

    move-result v9

    const/16 v10, 0x14

    if-eq v9, v10, :cond_17f

    .line 1567
    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_17f

    .line 1536
    .end local v17    # "shouldLog":Z
    .restart local v10    # "shouldLog":Z
    :cond_157
    move/from16 v17, v10

    .end local v10    # "shouldLog":Z
    .restart local v17    # "shouldLog":Z
    goto :goto_15c

    .line 1535
    .end local v17    # "shouldLog":Z
    .restart local v10    # "shouldLog":Z
    :cond_15a
    move/from16 v17, v10

    .line 1571
    .end local v10    # "shouldLog":Z
    .restart local v17    # "shouldLog":Z
    :goto_15c
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->isIdle()Z

    move-result v9

    if-eqz v9, :cond_16e

    .line 1572
    or-int/lit8 v8, v8, 0x4

    .line 1573
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getUid()I

    move-result v9

    invoke-static {v9}, Lcom/android/server/am/EventLogTags;->writeAmUidActive(I)V

    .line 1574
    invoke-virtual {v7, v12}, Lcom/android/server/am/UidRecord;->setIdle(Z)V

    .line 1576
    :cond_16e
    invoke-virtual {v7, v13, v14}, Lcom/android/server/am/UidRecord;->setLastBackgroundTime(J)V

    .line 1577
    invoke-virtual {v7, v13, v14}, Lcom/android/server/am/UidRecord;->setLastIdleTime(J)V

    .line 1578
    if-eqz v17, :cond_17f

    .line 1579
    iget-object v9, v0, Lcom/android/server/am/OomAdjuster;->mLogger:Lcom/android/server/am/OomAdjusterDebugLogger;

    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getUid()I

    move-result v10

    invoke-virtual {v9, v10}, Lcom/android/server/am/OomAdjusterDebugLogger;->logClearLastBackgroundTime(I)V

    .line 1582
    :cond_17f
    :goto_17f
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getSetProcState()I

    move-result v9

    const/16 v10, 0xb

    if-le v9, v10, :cond_189

    move v9, v6

    goto :goto_18a

    :cond_189
    move v9, v12

    .line 1584
    .local v9, "wasCached":Z
    :goto_18a
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getCurProcState()I

    move-result v11

    if-le v11, v10, :cond_191

    move v12, v6

    :cond_191
    move v10, v12

    .line 1586
    .local v10, "isCached":Z
    if-ne v9, v10, :cond_19c

    .line 1587
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getSetProcState()I

    move-result v11

    const/16 v12, 0x14

    if-ne v11, v12, :cond_1a4

    .line 1588
    :cond_19c
    if-eqz v10, :cond_1a1

    const/16 v11, 0x8

    goto :goto_1a3

    .line 1589
    :cond_1a1
    const/16 v11, 0x10

    :goto_1a3
    or-int/2addr v8, v11

    .line 1591
    :cond_1a4
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getSetCapability()I

    move-result v11

    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getCurCapability()I

    move-result v12

    if-eq v11, v12, :cond_1b0

    .line 1592
    or-int/lit8 v8, v8, 0x20

    .line 1594
    :cond_1b0
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getSetProcState()I

    move-result v11

    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getCurProcState()I

    move-result v12

    const/high16 v13, -0x80000000

    if-eq v11, v12, :cond_1bd

    .line 1595
    or-int/2addr v8, v13

    .line 1597
    :cond_1bd
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getProcAdjChanged()Z

    move-result v11

    if-eqz v11, :cond_1c5

    .line 1598
    or-int/lit8 v8, v8, 0x40

    .line 1600
    :cond_1c5
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getSetProcState()I

    move-result v11

    .line 1601
    .local v11, "oldProcState":I
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getSetCapability()I

    move-result v12

    .line 1602
    .local v12, "oldCapability":I
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getCurProcState()I

    move-result v14

    invoke-virtual {v7, v14}, Lcom/android/server/am/UidRecord;->setSetProcState(I)V

    .line 1603
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getCurCapability()I

    move-result v14

    invoke-virtual {v7, v14}, Lcom/android/server/am/UidRecord;->setSetCapability(I)V

    .line 1604
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->isCurAllowListed()Z

    move-result v14

    invoke-virtual {v7, v14}, Lcom/android/server/am/UidRecord;->setSetAllowListed(Z)V

    .line 1605
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->isIdle()Z

    move-result v14

    invoke-virtual {v7, v14}, Lcom/android/server/am/UidRecord;->setSetIdle(Z)V

    .line 1606
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->clearProcAdjChanged()V

    .line 1607
    if-eqz v17, :cond_21c

    .line 1608
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getSetProcState()I

    move-result v14

    if-ne v14, v11, :cond_1fa

    .line 1609
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getSetCapability()I

    move-result v14

    if-eq v14, v12, :cond_21c

    .line 1610
    :cond_1fa
    const/4 v14, 0x0

    .line 1611
    .local v14, "flags":I
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->isSetAllowListed()Z

    move-result v15

    if-eqz v15, :cond_203

    .line 1612
    or-int/lit8 v14, v14, 0x1

    .line 1614
    :cond_203
    iget-object v15, v0, Lcom/android/server/am/OomAdjuster;->mLogger:Lcom/android/server/am/OomAdjusterDebugLogger;

    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getUid()I

    move-result v19

    .line 1615
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getSetProcState()I

    move-result v20

    .line 1616
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getSetCapability()I

    move-result v22

    .line 1614
    move-object/from16 v18, v15

    move/from16 v21, v11

    move/from16 v23, v12

    move/from16 v24, v14

    invoke-virtual/range {v18 .. v24}, Lcom/android/server/am/OomAdjusterDebugLogger;->logUidStateChanged(IIIIII)V

    .line 1619
    .end local v14    # "flags":I
    :cond_21c
    and-int v14, v8, v13

    if-nez v14, :cond_224

    and-int/lit8 v14, v8, 0x20

    if-eqz v14, :cond_233

    .line 1621
    :cond_224
    iget-object v14, v0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v14, v14, Lcom/android/server/am/ActivityManagerService;->mAtmInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    .line 1622
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getUid()I

    move-result v15

    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getSetProcState()I

    move-result v6

    .line 1621
    invoke-virtual {v14, v15, v6}, Lcom/android/server/wm/ActivityTaskManagerInternal;->onUidProcStateChanged(II)V

    .line 1624
    :cond_233
    if-eqz v8, :cond_23b

    .line 1625
    iget-object v6, v0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    const/4 v14, -0x1

    invoke-virtual {v6, v7, v14, v8}, Lcom/android/server/am/ActivityManagerService;->enqueueUidChangeLocked(Lcom/android/server/am/UidRecord;II)V

    .line 1627
    :cond_23b
    and-int v6, v8, v13

    if-nez v6, :cond_243

    and-int/lit8 v6, v8, 0x20

    if-eqz v6, :cond_254

    .line 1629
    :cond_243
    iget-object v6, v0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getUid()I

    move-result v13

    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getCurProcState()I

    move-result v14

    .line 1630
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getCurCapability()I

    move-result v15

    .line 1629
    invoke-virtual {v6, v13, v14, v15}, Lcom/android/server/am/ActivityManagerService;->noteUidProcessState(III)V

    .line 1632
    :cond_254
    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->hasForegroundServices()Z

    move-result v6

    if-eqz v6, :cond_261

    .line 1633
    iget-object v6, v0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v6, v6, Lcom/android/server/am/ActivityManagerService;->mServices:Lcom/android/server/am/ActiveServices;

    invoke-virtual {v6, v7}, Lcom/android/server/am/ActiveServices;->foregroundServiceProcStateChangedLocked(Lcom/android/server/am/UidRecord;)V

    .line 1637
    .end local v8    # "uidChange":I
    .end local v9    # "wasCached":Z
    .end local v10    # "isCached":Z
    .end local v11    # "oldProcState":I
    .end local v12    # "oldCapability":I
    .end local v17    # "shouldLog":Z
    :cond_261
    iget-object v6, v0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v6, v6, Lcom/android/server/am/ActivityManagerService;->mInternal:Landroid/app/ActivityManagerInternal;

    invoke-virtual {v7}, Lcom/android/server/am/UidRecord;->getUid()I

    move-result v8

    invoke-virtual {v6, v8, v2, v3}, Landroid/app/ActivityManagerInternal;->deletePendingTopUid(IJ)V

    .line 1517
    .end local v7    # "uidRec":Lcom/android/server/am/UidRecord;
    add-int/lit8 v5, v5, -0x1

    const/4 v6, 0x1

    goto/16 :goto_23

    :cond_271
    nop

    .line 1639
    .end local v5    # "i":I
    iget-object v5, v0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v5, v5, Lcom/android/server/am/ActivityManagerService;->mLocalPowerManager:Landroid/os/PowerManagerInternal;

    if-eqz v5, :cond_27f

    .line 1640
    iget-object v5, v0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v5, v5, Lcom/android/server/am/ActivityManagerService;->mLocalPowerManager:Landroid/os/PowerManagerInternal;

    invoke-virtual {v5}, Landroid/os/PowerManagerInternal;->finishUidChanges()V

    .line 1643
    :cond_27f
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    .line 1644
    .local v5, "size":I
    if-lez v5, :cond_29d

    .line 1647
    add-int/lit8 v6, v5, -0x1

    .local v6, "i":I
    :goto_287
    if-ltz v6, :cond_29d

    .line 1648
    iget-object v7, v0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v7, v7, Lcom/android/server/am/ActivityManagerService;->mServices:Lcom/android/server/am/ActiveServices;

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/server/am/UidRecord;

    invoke-virtual {v8}, Lcom/android/server/am/UidRecord;->getUid()I

    move-result v8

    invoke-virtual {v7, v8}, Lcom/android/server/am/ActiveServices;->stopInBackgroundLocked(I)V

    .line 1647
    add-int/lit8 v6, v6, -0x1

    goto :goto_287

    .line 1651
    .end local v6    # "i":I
    :cond_29d
    return-void
.end method
