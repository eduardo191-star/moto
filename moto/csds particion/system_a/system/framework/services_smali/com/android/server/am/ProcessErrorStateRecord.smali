.class public Lcom/android/server/am/ProcessErrorStateRecord;
.super Ljava/lang/Object;
.source "ProcessErrorStateRecord.java"


# instance fields
.field private mAnrAnnotation:Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation
.end field

.field private mAnrData:Lcom/android/server/am/AppNotRespondingDialog$Data;
    .annotation build Lcom/android/internal/annotations/CompositeRWLock;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation
.end field

.field public final mApp:Lcom/android/server/am/ProcessRecord;

.field private mBad:Z
    .annotation build Lcom/android/internal/annotations/CompositeRWLock;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation
.end field

.field private mCrashHandler:Ljava/lang/Runnable;
    .annotation build Lcom/android/internal/annotations/CompositeRWLock;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation
.end field

.field private mCrashing:Z
    .annotation build Lcom/android/internal/annotations/CompositeRWLock;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation
.end field

.field private mCrashingReport:Landroid/app/ActivityManager$ProcessErrorStateInfo;
    .annotation build Lcom/android/internal/annotations/CompositeRWLock;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation
.end field

.field private final mDialogController:Lcom/android/server/am/ErrorDialogController;
    .annotation build Lcom/android/internal/annotations/CompositeRWLock;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation
.end field

.field private mErrorReportReceiver:Landroid/content/ComponentName;
    .annotation build Lcom/android/internal/annotations/CompositeRWLock;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation
.end field

.field private mForceCrashReport:Z
    .annotation build Lcom/android/internal/annotations/CompositeRWLock;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation
.end field

.field private mNotResponding:Z
    .annotation build Lcom/android/internal/annotations/CompositeRWLock;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation
.end field

.field private mNotRespondingReport:Landroid/app/ActivityManager$ProcessErrorStateInfo;
    .annotation build Lcom/android/internal/annotations/CompositeRWLock;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation
.end field

.field private final mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

.field private final mService:Lcom/android/server/am/ActivityManagerService;


# direct methods
.method public static synthetic $r8$lambda$DQtvmgZQqXnoidXVW34IrZY3fRc(Lcom/android/server/am/ProcessErrorStateRecord;Lcom/android/internal/os/anr/AnrLatencyTracker;ZZ)Ljava/util/ArrayList;
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/am/ProcessErrorStateRecord;->lambda$appNotResponding$3(Lcom/android/internal/os/anr/AnrLatencyTracker;ZZ)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$JOKp8PxRjJQFJ_muW70RAHBH8YU(Lcom/android/server/am/ProcessErrorStateRecord;Lcom/android/internal/os/anr/AnrLatencyTracker;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/am/ProcessErrorStateRecord;->lambda$appNotResponding$0(Lcom/android/internal/os/anr/AnrLatencyTracker;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$eZUQOCpOor6oXa6JPGLeuoBuaSM(Lcom/android/server/am/ProcessErrorStateRecord;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/am/ProcessErrorStateRecord;->lambda$appNotResponding$4()V

    return-void
.end method

.method public static synthetic $r8$lambda$hmeP4SgVM-wKLFwe9elqPdGyiMo(Lcom/android/server/am/ProcessErrorStateRecord;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/am/ProcessErrorStateRecord;->lambda$appNotResponding$5()V

    return-void
.end method

.method public static synthetic $r8$lambda$iJnj86igrSWbTddnzSwFSnBtv04(Lcom/android/server/am/ProcessErrorStateRecord;Lcom/android/internal/os/anr/AnrLatencyTracker;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/am/ProcessErrorStateRecord;->lambda$appNotResponding$1(Lcom/android/internal/os/anr/AnrLatencyTracker;)V

    return-void
.end method

.method public static synthetic $r8$lambda$octgrxhn64OYe5xL8BSfI8AJY_I(IILjava/util/ArrayList;Landroid/util/SparseBooleanArray;Lcom/android/server/am/ProcessRecord;)V
    .registers 5

    .line 0
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/server/am/ProcessErrorStateRecord;->lambda$appNotResponding$2(IILjava/util/ArrayList;Landroid/util/SparseBooleanArray;Lcom/android/server/am/ProcessRecord;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/am/ProcessRecord;)V
    .registers 3
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;

    .line 265
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 266
    iput-object p1, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    .line 267
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    iput-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    .line 268
    iget-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

    iput-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

    .line 269
    new-instance v0, Lcom/android/server/am/ErrorDialogController;

    invoke-direct {v0, p1}, Lcom/android/server/am/ErrorDialogController;-><init>(Lcom/android/server/am/ProcessRecord;)V

    iput-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mDialogController:Lcom/android/server/am/ErrorDialogController;

    .line 270
    return-void
.end method

.method private buildMemoryHeadersFor(I)Ljava/lang/String;
    .registers 7
    .param p1, "pid"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 781
    const/4 v0, 0x0

    const-string v1, "ActivityManager"

    if-gtz p1, :cond_1a

    .line 782
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Memory header requested with invalid pid: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 783
    return-object v0

    .line 785
    :cond_1a
    invoke-static {p1}, Lcom/android/server/stats/pull/ProcfsMemoryUtil;->readMemorySnapshotFromProcfs(I)Lcom/android/server/stats/pull/ProcfsMemoryUtil$MemorySnapshot;

    move-result-object v2

    .line 786
    .local v2, "snapshot":Lcom/android/server/stats/pull/ProcfsMemoryUtil$MemorySnapshot;
    if-nez v2, :cond_35

    .line 787
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to get memory snapshot for pid:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 788
    return-object v0

    .line 791
    :cond_35
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 792
    .local v0, "memoryHeaders":Ljava/lang/StringBuilder;
    const-string v1, "RssHwmKb: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v2, Lcom/android/server/stats/pull/ProcfsMemoryUtil$MemorySnapshot;->rssHighWaterMarkInKilobytes:I

    .line 793
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 794
    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 795
    const-string v3, "RssKb: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v2, Lcom/android/server/stats/pull/ProcfsMemoryUtil$MemorySnapshot;->rssInKilobytes:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 796
    const-string v3, "RssAnonKb: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v2, Lcom/android/server/stats/pull/ProcfsMemoryUtil$MemorySnapshot;->anonRssInKilobytes:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 797
    const-string v3, "RssShmemKb: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v2, Lcom/android/server/stats/pull/ProcfsMemoryUtil$MemorySnapshot;->rssShmemKilobytes:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 798
    const-string v3, "VmSwapKb: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v2, Lcom/android/server/stats/pull/ProcfsMemoryUtil$MemorySnapshot;->swapInKilobytes:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 799
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private getShowBackground()Z
    .registers 5

    .line 773
    iget-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 774
    .local v0, "resolver":Landroid/content/ContentResolver;
    nop

    .line 777
    invoke-virtual {v0}, Landroid/content/ContentResolver;->getUserId()I

    move-result v1

    .line 774
    const-string v2, "anr_show_background"

    const/4 v3, 0x0

    invoke-static {v0, v2, v3, v1}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v1

    if-eqz v1, :cond_17

    const/4 v3, 0x1

    :cond_17
    return v3
.end method

.method private isInterestingForBackgroundTraces()Z
    .registers 4
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 754
    iget-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v0

    sget v1, Lcom/android/server/am/ActivityManagerService;->MY_PID:I

    const/4 v2, 0x1

    if-ne v0, v1, :cond_c

    .line 755
    return v2

    .line 767
    :cond_c
    iget-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->isInterestingToUserLocked()Z

    move-result v0

    nop

    if-nez v0, :cond_41

    iget-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v0, v0, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    nop

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v0, v0, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 768
    const-string v1, "com.android.systemui"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_41

    :cond_2a
    iget-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v0, v0, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 769
    invoke-virtual {v0}, Lcom/android/server/am/ProcessStateRecord;->hasTopUi()Z

    move-result v0

    if-nez v0, :cond_3e

    iget-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v0, v0, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessStateRecord;->hasOverlayUi()Z

    move-result v0

    if-eqz v0, :cond_3f

    :cond_3e
    goto :goto_41

    :cond_3f
    const/4 v2, 0x0

    goto :goto_42

    :cond_41
    :goto_41
    nop

    .line 767
    :goto_42
    return v2
.end method

.method private synthetic lambda$appNotResponding$0(Lcom/android/internal/os/anr/AnrLatencyTracker;Ljava/lang/String;)V
    .registers 8
    .param p1, "latencyTracker"    # Lcom/android/internal/os/anr/AnrLatencyTracker;
    .param p2, "annotation"    # Ljava/lang/String;

    .line 319
    invoke-virtual {p1}, Lcom/android/internal/os/anr/AnrLatencyTracker;->waitingOnAMSLockStarted()V

    .line 320
    iget-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v0

    .line 321
    :try_start_9
    invoke-virtual {p1}, Lcom/android/internal/os/anr/AnrLatencyTracker;->waitingOnAMSLockEnded()V

    .line 323
    invoke-virtual {p0, p2}, Lcom/android/server/am/ProcessErrorStateRecord;->setAnrAnnotation(Ljava/lang/String;)V

    .line 324
    iget-object v1, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    const-string v2, "anr"

    const/4 v3, 0x6

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v3, v4}, Lcom/android/server/am/ProcessRecord;->killLocked(Ljava/lang/String;IZ)V

    .line 325
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_9 .. :try_end_19} :catchall_1d

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .line 326
    return-void

    .line 325
    :catchall_1d
    move-exception v1

    :try_start_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_1e .. :try_end_1f} :catchall_1d

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v1
.end method

.method private synthetic lambda$appNotResponding$1(Lcom/android/internal/os/anr/AnrLatencyTracker;)V
    .registers 3
    .param p1, "latencyTracker"    # Lcom/android/internal/os/anr/AnrLatencyTracker;

    .line 333
    invoke-virtual {p1}, Lcom/android/internal/os/anr/AnrLatencyTracker;->updateCpuStatsNowCalled()V

    .line 334
    iget-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v0}, Lcom/android/server/am/ActivityManagerService;->updateCpuStatsNow()V

    .line 335
    invoke-virtual {p1}, Lcom/android/internal/os/anr/AnrLatencyTracker;->updateCpuStatsNowReturned()V

    .line 336
    return-void
.end method

.method private static synthetic lambda$appNotResponding$2(IILjava/util/ArrayList;Landroid/util/SparseBooleanArray;Lcom/android/server/am/ProcessRecord;)V
    .registers 9
    .param p0, "pid"    # I
    .param p1, "ppid"    # I
    .param p2, "firstPids"    # Ljava/util/ArrayList;
    .param p3, "lastPids"    # Landroid/util/SparseBooleanArray;
    .param p4, "r"    # Lcom/android/server/am/ProcessRecord;

    .line 432
    if-eqz p4, :cond_82

    invoke-virtual {p4}, Lcom/android/server/am/ProcessRecord;->getThread()Landroid/app/IApplicationThread;

    move-result-object v0

    if-eqz v0, :cond_82

    .line 433
    invoke-virtual {p4}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v0

    .line 434
    .local v0, "myPid":I
    if-lez v0, :cond_82

    if-eq v0, p0, :cond_82

    if-eq v0, p1, :cond_82

    sget v1, Lcom/android/server/am/ActivityManagerService;->MY_PID:I

    if-eq v0, v1, :cond_82

    .line 435
    invoke-virtual {p4}, Lcom/android/server/am/ProcessRecord;->isPersistent()Z

    move-result v1

    const-string v2, "ActivityManager"

    if-eqz v1, :cond_3e

    .line 436
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 437
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ANR:Z

    if-eqz v1, :cond_82

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Adding persistent proc: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_82

    .line 438
    :cond_3e
    iget-object v1, p4, Lcom/android/server/am/ProcessRecord;->mServices:Lcom/android/server/am/ProcessServiceRecord;

    invoke-virtual {v1}, Lcom/android/server/am/ProcessServiceRecord;->isTreatedLikeActivity()Z

    move-result v1

    if-eqz v1, :cond_66

    .line 439
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 440
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ANR:Z

    if-eqz v1, :cond_82

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Adding likely IME: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_82

    .line 442
    :cond_66
    const/4 v1, 0x1

    invoke-virtual {p3, v0, v1}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 443
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ANR:Z

    if-eqz v1, :cond_82

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Adding ANR proc: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 447
    .end local v0    # "myPid":I
    :cond_82
    :goto_82
    return-void
.end method

.method private synthetic lambda$appNotResponding$3(Lcom/android/internal/os/anr/AnrLatencyTracker;ZZ)Ljava/util/ArrayList;
    .registers 12
    .param p1, "latencyTracker"    # Lcom/android/internal/os/anr/AnrLatencyTracker;
    .param p2, "isSilentAnr"    # Z
    .param p3, "onlyDumpSelf"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 524
    invoke-virtual {p1}, Lcom/android/internal/os/anr/AnrLatencyTracker;->nativePidCollectionStarted()V

    .line 527
    const/4 v0, 0x0

    .line 528
    .local v0, "nativeProcs":[Ljava/lang/String;
    iget-object v1, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v1, v1, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v1}, Landroid/content/pm/ApplicationInfo;->isSystemApp()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_19

    iget-object v1, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v1, v1, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v1}, Landroid/content/pm/ApplicationInfo;->isSystemExt()Z

    move-result v1

    if-eqz v1, :cond_1a

    :cond_19
    goto :goto_1c

    :cond_1a
    move v1, v2

    goto :goto_1d

    :goto_1c
    const/4 v1, 0x1

    .line 531
    .local v1, "isSystemApp":Z
    :goto_1d
    if-eqz v1, :cond_23

    if-nez p2, :cond_23

    if-eqz p3, :cond_24

    :cond_23
    goto :goto_27

    .line 539
    :cond_24
    sget-object v0, Lcom/android/server/Watchdog;->NATIVE_STACKS_OF_INTEREST:[Ljava/lang/String;

    goto :goto_49

    .line 532
    :goto_27
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_28
    sget-object v4, Lcom/android/server/Watchdog;->NATIVE_STACKS_OF_INTEREST:[Ljava/lang/String;

    array-length v4, v4

    if-ge v3, v4, :cond_48

    .line 533
    sget-object v4, Lcom/android/server/Watchdog;->NATIVE_STACKS_OF_INTEREST:[Ljava/lang/String;

    aget-object v4, v4, v3

    iget-object v5, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v5, v5, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_45

    .line 534
    iget-object v4, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v4, v4, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    move-object v0, v4

    .line 535
    goto :goto_48

    .line 532
    :cond_45
    add-int/lit8 v3, v3, 0x1

    goto :goto_28

    .end local v3    # "i":I
    :cond_48
    :goto_48
    nop

    .line 542
    :goto_49
    if-nez v0, :cond_4d

    .line 543
    const/4 v3, 0x0

    goto :goto_51

    :cond_4d
    invoke-static {v0}, Landroid/os/Process;->getPidsForCommands([Ljava/lang/String;)[I

    move-result-object v3

    .line 544
    .local v3, "pids":[I
    :goto_51
    const/4 v4, 0x0

    .line 546
    .local v4, "nativePids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    if-eqz v3, :cond_6b

    .line 547
    new-instance v5, Ljava/util/ArrayList;

    array-length v6, v3

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    move-object v4, v5

    .line 548
    array-length v5, v3

    :goto_5c
    nop

    if-ge v2, v5, :cond_6b

    aget v6, v3, v2

    .line 549
    .local v6, "i":I
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 548
    .end local v6    # "i":I
    add-int/lit8 v2, v2, 0x1

    goto :goto_5c

    .line 552
    :cond_6b
    invoke-virtual {p1}, Lcom/android/internal/os/anr/AnrLatencyTracker;->nativePidCollectionEnded()V

    .line 553
    return-object v4
.end method

.method private synthetic lambda$appNotResponding$4()V
    .registers 6

    .line 677
    iget-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v0

    .line 678
    :try_start_6
    iget-object v1, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    const-string v2, "anr"

    const/4 v3, 0x6

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v3, v4}, Lcom/android/server/am/ProcessRecord;->killLocked(Ljava/lang/String;IZ)V

    .line 679
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_6 .. :try_end_10} :catchall_14

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .line 680
    return-void

    .line 679
    :catchall_14
    move-exception v1

    :try_start_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_14

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v1
.end method

.method private synthetic lambda$appNotResponding$5()V
    .registers 4

    .line 682
    iget-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v0

    .line 683
    :try_start_6
    iget-object v1, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mServices:Lcom/android/server/am/ActiveServices;

    iget-object v2, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v1, v2}, Lcom/android/server/am/ActiveServices;->scheduleServiceTimeoutLocked(Lcom/android/server/am/ProcessRecord;)V

    .line 684
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_6 .. :try_end_10} :catchall_14

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .line 685
    return-void

    .line 684
    :catchall_14
    move-exception v1

    :try_start_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_14

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v1
.end method

.method private makeAppNotRespondingLSP(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 12
    .param p1, "activity"    # Ljava/lang/String;
    .param p2, "shortMsg"    # Ljava/lang/String;
    .param p3, "longMsg"    # Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 724
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/server/am/ProcessErrorStateRecord;->setNotResponding(Z)V

    .line 727
    iget-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mAppErrors:Lcom/android/server/am/AppErrors;

    if-eqz v0, :cond_1b

    .line 728
    iget-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v0, Lcom/android/server/am/ActivityManagerService;->mAppErrors:Lcom/android/server/am/AppErrors;

    iget-object v2, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    const/4 v3, 0x2

    const/4 v7, 0x0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-virtual/range {v1 .. v7}, Lcom/android/server/am/AppErrors;->generateProcessError(Lcom/android/server/am/ProcessRecord;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/app/ActivityManager$ProcessErrorStateInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mNotRespondingReport:Landroid/app/ActivityManager$ProcessErrorStateInfo;

    .line 732
    :cond_1b
    invoke-virtual {p0}, Lcom/android/server/am/ProcessErrorStateRecord;->startAppProblemLSP()V

    .line 733
    iget-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->getWindowProcessController()Lcom/android/server/wm/WindowProcessController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wm/WindowProcessController;->stopFreezingActivities()V

    .line 734
    return-void
.end method


# virtual methods
.method appNotResponding(Ljava/lang/String;Landroid/content/pm/ApplicationInfo;Ljava/lang/String;Lcom/android/server/wm/WindowProcessController;ZLcom/android/internal/os/TimeoutRecord;Ljava/util/concurrent/ExecutorService;ZZLjava/util/concurrent/Future;)V
    .registers 92
    .param p1, "activityShortComponentName"    # Ljava/lang/String;
    .param p2, "aInfo"    # Landroid/content/pm/ApplicationInfo;
    .param p3, "parentShortComponentName"    # Ljava/lang/String;
    .param p4, "parentProcess"    # Lcom/android/server/wm/WindowProcessController;
    .param p5, "aboveSystem"    # Z
    .param p6, "timeoutRecord"    # Lcom/android/internal/os/TimeoutRecord;
    .param p7, "auxiliaryTaskExecutor"    # Ljava/util/concurrent/ExecutorService;
    .param p8, "onlyDumpSelf"    # Z
    .param p9, "isContinuousAnr"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/content/pm/ApplicationInfo;",
            "Ljava/lang/String;",
            "Lcom/android/server/wm/WindowProcessController;",
            "Z",
            "Lcom/android/internal/os/TimeoutRecord;",
            "Ljava/util/concurrent/ExecutorService;",
            "ZZ",
            "Ljava/util/concurrent/Future<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .line 302
    .local p10, "firstPidFilePromise":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/io/File;>;"
    move-object/from16 v15, p0

    move-object/from16 v14, p1

    move-object/from16 v13, p2

    move-object/from16 v11, p3

    move-object/from16 v12, p4

    move-object/from16 v10, p6

    move-object/from16 v9, p7

    move/from16 v8, p8

    iget-object v7, v10, Lcom/android/internal/os/TimeoutRecord;->mReason:Ljava/lang/String;

    .line 303
    .local v7, "annotation":Ljava/lang/String;
    iget-object v6, v10, Lcom/android/internal/os/TimeoutRecord;->mLatencyTracker:Lcom/android/internal/os/anr/AnrLatencyTracker;

    .line 304
    .local v6, "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    const/4 v0, 0x0

    .line 306
    .local v0, "updateCpuStatsNowFirstCall":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    new-instance v1, Ljava/util/ArrayList;

    const/4 v2, 0x5

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    move-object v5, v1

    .line 307
    .local v5, "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    new-instance v1, Landroid/util/SparseBooleanArray;

    const/16 v2, 0x14

    invoke-direct {v1, v2}, Landroid/util/SparseBooleanArray;-><init>(I)V

    move-object v4, v1

    .line 308
    .local v4, "lastPids":Landroid/util/SparseBooleanArray;
    const/4 v1, 0x0

    .line 311
    .local v1, "volatileDropboxEntriyStates":Lcom/android/server/am/ActivityManagerService$VolatileDropboxEntryStates;
    invoke-virtual/range {p6 .. p6}, Lcom/android/internal/os/TimeoutRecord;->closeExpiredTimer()V

    .line 313
    iget-object v2, v15, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v2}, Lcom/android/server/am/ProcessRecord;->isDebugging()Z

    move-result v2

    if-eqz v2, :cond_51

    .line 314
    const-string v2, "ActivityManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v0

    .end local v0    # "updateCpuStatsNowFirstCall":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    .local v16, "updateCpuStatsNowFirstCall":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    const-string v0, "Skipping debugged app ANR: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 315
    return-void

    .line 318
    .end local v16    # "updateCpuStatsNowFirstCall":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    .restart local v0    # "updateCpuStatsNowFirstCall":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    :cond_51
    move-object/from16 v16, v0

    .end local v0    # "updateCpuStatsNowFirstCall":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    .restart local v16    # "updateCpuStatsNowFirstCall":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    iget-object v0, v15, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->getWindowProcessController()Lcom/android/server/wm/WindowProcessController;

    move-result-object v0

    new-instance v2, Lcom/android/server/am/ProcessErrorStateRecord$$ExternalSyntheticLambda0;

    invoke-direct {v2, v15, v6, v7}, Lcom/android/server/am/ProcessErrorStateRecord$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/am/ProcessErrorStateRecord;Lcom/android/internal/os/anr/AnrLatencyTracker;Ljava/lang/String;)V

    invoke-virtual {v0, v7, v2}, Lcom/android/server/wm/WindowProcessController;->appEarlyNotResponding(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 328
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 330
    .local v2, "anrTime":J
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/am/ProcessErrorStateRecord;->isMonitorCpuUsage()Z

    move-result v0

    if-eqz v0, :cond_77

    .line 331
    new-instance v0, Lcom/android/server/am/ProcessErrorStateRecord$$ExternalSyntheticLambda1;

    invoke-direct {v0, v15, v6}, Lcom/android/server/am/ProcessErrorStateRecord$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/am/ProcessErrorStateRecord;Lcom/android/internal/os/anr/AnrLatencyTracker;)V

    invoke-interface {v9, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v0

    move-object/from16 v65, v0

    .end local v16    # "updateCpuStatsNowFirstCall":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    .restart local v0    # "updateCpuStatsNowFirstCall":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    goto :goto_79

    .line 330
    .end local v0    # "updateCpuStatsNowFirstCall":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    .restart local v16    # "updateCpuStatsNowFirstCall":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    :cond_77
    move-object/from16 v65, v16

    .line 343
    .end local v16    # "updateCpuStatsNowFirstCall":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    .local v65, "updateCpuStatsNowFirstCall":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    :goto_79
    invoke-virtual {v6}, Lcom/android/internal/os/anr/AnrLatencyTracker;->waitingOnAMSLockStarted()V

    .line 344
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/am/ProcessErrorStateRecord;->isSilentAnr()Z

    move-result v14

    .line 345
    .local v14, "isSilentAnr":Z
    move-object/from16 v16, v1

    .end local v1    # "volatileDropboxEntriyStates":Lcom/android/server/am/ActivityManagerService$VolatileDropboxEntryStates;
    .local v16, "volatileDropboxEntriyStates":Lcom/android/server/am/ActivityManagerService$VolatileDropboxEntryStates;
    iget-object v1, v15, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v1

    .line 346
    :try_start_88
    invoke-virtual {v6}, Lcom/android/internal/os/anr/AnrLatencyTracker;->waitingOnAMSLockEnded()V

    .line 348
    iget-object v0, v15, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v0

    move/from16 v66, v0

    .line 350
    .local v66, "pid":I
    invoke-virtual {v15, v7}, Lcom/android/server/am/ProcessErrorStateRecord;->setAnrAnnotation(Ljava/lang/String;)V

    .line 352
    const-string/jumbo v0, "stability_anr.value_total_anrs"

    invoke-static {v0}, Lcom/android/modules/expresslog/Counter;->logIncrement(Ljava/lang/String;)V

    .line 353
    invoke-virtual {v15, v7}, Lcom/android/server/am/ProcessErrorStateRecord;->skipAnrLocked(Ljava/lang/String;)Z

    move-result v0
    :try_end_a0
    .catchall {:try_start_88 .. :try_end_a0} :catchall_870

    if-eqz v0, :cond_c5

    .line 354
    :try_start_a2
    invoke-virtual {v6}, Lcom/android/internal/os/anr/AnrLatencyTracker;->anrSkippedProcessErrorStateRecordAppNotResponding()V

    .line 355
    const-string/jumbo v0, "stability_anr.value_skipped_anrs"

    invoke-static {v0}, Lcom/android/modules/expresslog/Counter;->logIncrement(Ljava/lang/String;)V

    .line 356
    monitor-exit v1
    :try_end_ac
    .catchall {:try_start_a2 .. :try_end_ac} :catchall_b0

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    return-void

    .line 449
    .end local v66    # "pid":I
    :catchall_b0
    move-exception v0

    move-wide/from16 v17, v2

    move-object/from16 v71, v4

    move-object/from16 v72, v5

    move-object/from16 v20, v6

    move-object/from16 v73, v7

    move/from16 v76, v14

    move-object/from16 v36, v16

    move/from16 v6, p5

    move/from16 v7, p9

    goto/16 :goto_883

    .line 360
    .restart local v66    # "pid":I
    :cond_c5
    :try_start_c5
    invoke-virtual {v6}, Lcom/android/internal/os/anr/AnrLatencyTracker;->waitingOnProcLockStarted()V

    .line 361
    iget-object v9, v15, Lcom/android/server/am/ProcessErrorStateRecord;->mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForProcLockedSection()V

    monitor-enter v9
    :try_end_ce
    .catchall {:try_start_c5 .. :try_end_ce} :catchall_870

    .line 362
    :try_start_ce
    invoke-virtual {v6}, Lcom/android/internal/os/anr/AnrLatencyTracker;->waitingOnProcLockEnded()V

    .line 363
    const/4 v13, 0x1

    invoke-virtual {v15, v13}, Lcom/android/server/am/ProcessErrorStateRecord;->setNotResponding(Z)V
    :try_end_d5
    .catchall {:try_start_ce .. :try_end_d5} :catchall_852

    .line 365
    const/4 v0, 0x0

    .line 366
    .local v0, "timestamp":Ljava/time/ZonedDateTime;
    move/from16 v17, v14

    .end local v14    # "isSilentAnr":Z
    .local v17, "isSilentAnr":Z
    :try_start_d8
    iget-wide v13, v10, Lcom/android/internal/os/TimeoutRecord;->mEndUptimeMillis:J
    :try_end_da
    .catchall {:try_start_d8 .. :try_end_da} :catchall_83e

    const-wide/16 v22, 0x0

    cmp-long v13, v13, v22

    if-lez v13, :cond_125

    .line 367
    :try_start_e0
    iget-wide v13, v10, Lcom/android/internal/os/TimeoutRecord;->mEndUptimeMillis:J

    sub-long v13, v2, v13

    .line 368
    .local v13, "millisSinceEndUptimeMs":J
    move-object/from16 v19, v0

    .end local v0    # "timestamp":Ljava/time/ZonedDateTime;
    .local v19, "timestamp":Ljava/time/ZonedDateTime;
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v0

    invoke-virtual {v0, v13, v14}, Ljava/time/Instant;->minusMillis(J)Ljava/time/Instant;

    move-result-object v0
    :try_end_ee
    .catchall {:try_start_e0 .. :try_end_ee} :catchall_10e

    .line 369
    move-wide/from16 v20, v2

    .end local v2    # "anrTime":J
    .local v20, "anrTime":J
    :try_start_f0
    invoke-static {}, Ljava/time/ZoneId;->systemDefault()Ljava/time/ZoneId;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/time/Instant;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object v0
    :try_end_f8
    .catchall {:try_start_f0 .. :try_end_f8} :catchall_f9

    .end local v19    # "timestamp":Ljava/time/ZonedDateTime;
    .restart local v0    # "timestamp":Ljava/time/ZonedDateTime;
    goto :goto_12b

    .line 376
    .end local v0    # "timestamp":Ljava/time/ZonedDateTime;
    .end local v13    # "millisSinceEndUptimeMs":J
    :catchall_f9
    move-exception v0

    move-object/from16 v71, v4

    move-object/from16 v72, v5

    move-object/from16 v73, v7

    move/from16 v76, v17

    move-wide/from16 v17, v20

    move/from16 v15, v66

    move/from16 v7, p9

    move-object/from16 v20, v6

    move/from16 v6, p5

    goto/16 :goto_865

    .end local v20    # "anrTime":J
    .restart local v2    # "anrTime":J
    :catchall_10e
    move-exception v0

    move-wide/from16 v20, v2

    move-object/from16 v71, v4

    move-object/from16 v72, v5

    move-object/from16 v73, v7

    move/from16 v76, v17

    move-wide/from16 v17, v20

    move/from16 v15, v66

    move/from16 v7, p9

    move-object/from16 v20, v6

    move/from16 v6, p5

    .end local v2    # "anrTime":J
    .restart local v20    # "anrTime":J
    goto/16 :goto_865

    .line 366
    .end local v20    # "anrTime":J
    .restart local v0    # "timestamp":Ljava/time/ZonedDateTime;
    .restart local v2    # "anrTime":J
    :cond_125
    move-object/from16 v19, v0

    move-wide/from16 v20, v2

    .line 372
    .end local v0    # "timestamp":Ljava/time/ZonedDateTime;
    .end local v2    # "anrTime":J
    .restart local v19    # "timestamp":Ljava/time/ZonedDateTime;
    .restart local v20    # "anrTime":J
    move-object/from16 v0, v19

    .end local v19    # "timestamp":Ljava/time/ZonedDateTime;
    .restart local v0    # "timestamp":Ljava/time/ZonedDateTime;
    :goto_12b
    :try_start_12b
    iget-object v2, v15, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v2, v2, Lcom/android/server/am/ProcessRecord;->mOptRecord:Lcom/android/server/am/ProcessCachedOptimizerRecord;

    .line 375
    invoke-virtual {v2}, Lcom/android/server/am/ProcessCachedOptimizerRecord;->isFrozen()Z

    move-result v2

    .line 374
    invoke-static {v2, v0}, Lcom/android/server/am/ActivityManagerService$VolatileDropboxEntryStates;->withProcessFrozenStateAndTimestamp(ZLjava/time/ZonedDateTime;)Lcom/android/server/am/ActivityManagerService$VolatileDropboxEntryStates;

    move-result-object v36
    :try_end_137
    .catchall {:try_start_12b .. :try_end_137} :catchall_82a

    .line 376
    .end local v0    # "timestamp":Ljava/time/ZonedDateTime;
    .end local v16    # "volatileDropboxEntriyStates":Lcom/android/server/am/ActivityManagerService$VolatileDropboxEntryStates;
    .local v36, "volatileDropboxEntriyStates":Lcom/android/server/am/ActivityManagerService$VolatileDropboxEntryStates;
    :try_start_137
    monitor-exit v9
    :try_end_138
    .catchall {:try_start_137 .. :try_end_138} :catchall_814

    :try_start_138
    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    .line 379
    iget-object v0, v15, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget v0, v0, Lcom/android/server/am/ProcessRecord;->userId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static/range {v66 .. v66}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, v15, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v3, v3, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    iget-object v9, v15, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v9, v9, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget v9, v9, Landroid/content/pm/ApplicationInfo;->flags:I

    .line 380
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v0, v2, v3, v9, v7}, [Ljava/lang/Object;

    move-result-object v0

    .line 379
    const/16 v2, 0x7538

    invoke-static {v2, v0}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 382
    invoke-static {}, Lcom/ape/smartlab/tracker/SmartLabEvent;->isSupport()Z

    move-result v0
    :try_end_162
    .catchall {:try_start_138 .. :try_end_162} :catchall_801

    if-eqz v0, :cond_1bc

    .line 383
    :try_start_164
    new-instance v0, Lcom/ape/smartlab/tracker/SmartLabEvent;

    const v2, 0x2fbe4a42

    invoke-direct {v0, v2}, Lcom/ape/smartlab/tracker/SmartLabEvent;-><init>(I)V

    .line 384
    .local v0, "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    const-string v2, "am_time"
    :try_end_16e
    .catchall {:try_start_164 .. :try_end_16e} :catchall_197

    :try_start_16e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    invoke-virtual {v0, v2, v14, v15}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;J)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 385
    const-string/jumbo v2, "process"
    :try_end_178
    .catchall {:try_start_16e .. :try_end_178} :catchall_1b8

    move-object/from16 v15, p0

    :try_start_17a
    iget-object v3, v15, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v3, v3, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 386
    if-eqz v7, :cond_1b0

    .line 387
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x50

    if-lt v2, v3, :cond_1aa

    .line 388
    const-string/jumbo v2, "type"

    const/4 v9, 0x0

    invoke-virtual {v7, v9, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/ape/smartlab/tracker/SmartLabEvent;

    goto :goto_1b0

    .line 449
    .end local v0    # "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    .end local v66    # "pid":I
    :catchall_197
    move-exception v0

    :goto_198
    move-object/from16 v71, v4

    move-object/from16 v72, v5

    move-object/from16 v73, v7

    move/from16 v76, v17

    move-wide/from16 v17, v20

    move/from16 v7, p9

    move-object/from16 v20, v6

    move/from16 v6, p5

    goto/16 :goto_883

    .line 390
    .restart local v0    # "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    .restart local v66    # "pid":I
    :cond_1aa
    const-string/jumbo v2, "type"

    invoke-virtual {v0, v2, v7}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 393
    :cond_1b0
    :goto_1b0
    iget-object v2, v15, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v2, v2, Lcom/android/server/am/ActivityManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v2}, Lcom/ape/smartlab/tracker/SmartLabEvent;->apply(Landroid/content/Context;)Z
    :try_end_1b7
    .catchall {:try_start_17a .. :try_end_1b7} :catchall_197

    goto :goto_1bc

    .line 449
    .end local v0    # "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    .end local v66    # "pid":I
    :catchall_1b8
    move-exception v0

    move-object/from16 v15, p0

    goto :goto_198

    .line 397
    .restart local v66    # "pid":I
    :cond_1bc
    :goto_1bc
    :try_start_1bc
    iget-object v0, v15, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mTraceErrorLogger:Lcom/android/server/am/TraceErrorLogger;
    :try_end_1c0
    .catchall {:try_start_1bc .. :try_end_1c0} :catchall_801

    if-eqz v0, :cond_1ee

    :try_start_1c2
    iget-object v0, v15, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mTraceErrorLogger:Lcom/android/server/am/TraceErrorLogger;

    .line 398
    invoke-virtual {v0}, Lcom/android/server/am/TraceErrorLogger;->isAddErrorIdEnabled()Z

    move-result v0

    if-eqz v0, :cond_1eb

    .line 399
    iget-object v0, v15, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mTraceErrorLogger:Lcom/android/server/am/TraceErrorLogger;

    invoke-virtual {v0}, Lcom/android/server/am/TraceErrorLogger;->generateErrorId()Ljava/util/UUID;

    move-result-object v0

    .line 400
    .local v0, "errorId":Ljava/util/UUID;
    iget-object v2, v15, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v2, v2, Lcom/android/server/am/ActivityManagerService;->mTraceErrorLogger:Lcom/android/server/am/TraceErrorLogger;

    iget-object v3, v15, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v3, v3, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    move/from16 v14, v66

    .end local v66    # "pid":I
    .local v14, "pid":I
    invoke-virtual {v2, v3, v14, v0}, Lcom/android/server/am/TraceErrorLogger;->addProcessInfoAndErrorIdToTrace(Ljava/lang/String;ILjava/util/UUID;)V

    .line 402
    iget-object v2, v15, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v2, v2, Lcom/android/server/am/ActivityManagerService;->mTraceErrorLogger:Lcom/android/server/am/TraceErrorLogger;

    invoke-virtual {v2, v7, v0}, Lcom/android/server/am/TraceErrorLogger;->addSubjectToTrace(Ljava/lang/String;Ljava/util/UUID;)V
    :try_end_1e8
    .catchall {:try_start_1c2 .. :try_end_1e8} :catchall_197

    move-object/from16 v66, v0

    goto :goto_1f3

    .line 398
    .end local v0    # "errorId":Ljava/util/UUID;
    .end local v14    # "pid":I
    .restart local v66    # "pid":I
    :cond_1eb
    move/from16 v14, v66

    .end local v66    # "pid":I
    .restart local v14    # "pid":I
    goto :goto_1f0

    .line 397
    .end local v14    # "pid":I
    .restart local v66    # "pid":I
    :cond_1ee
    move/from16 v14, v66

    .line 404
    .end local v66    # "pid":I
    .restart local v14    # "pid":I
    :goto_1f0
    const/4 v0, 0x0

    move-object/from16 v66, v0

    .line 411
    .local v66, "errorId":Ljava/util/UUID;
    :goto_1f3
    :try_start_1f3
    iget-object v0, v15, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v0, v0, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    const/16 v2, 0x178

    invoke-static {v2, v0}, Lcom/android/internal/util/FrameworkStatsLog;->write(ILjava/lang/String;)V

    .line 415
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_203
    .catchall {:try_start_1f3 .. :try_end_203} :catchall_801

    .line 421
    if-nez v17, :cond_23e

    if-nez v8, :cond_23e

    .line 422
    move v0, v14

    .line 423
    .local v0, "parentPid":I
    if-eqz v12, :cond_215

    :try_start_20a
    invoke-virtual/range {p4 .. p4}, Lcom/android/server/wm/WindowProcessController;->getPid()I

    move-result v2

    if-lez v2, :cond_215

    .line 424
    invoke-virtual/range {p4 .. p4}, Lcom/android/server/wm/WindowProcessController;->getPid()I

    move-result v2

    move v0, v2

    .line 426
    :cond_215
    if-eq v0, v14, :cond_21e

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 428
    :cond_21e
    sget v2, Lcom/android/server/am/ActivityManagerService;->MY_PID:I

    if-eq v2, v14, :cond_22f

    sget v2, Lcom/android/server/am/ActivityManagerService;->MY_PID:I

    if-eq v2, v0, :cond_22f

    sget v2, Lcom/android/server/am/ActivityManagerService;->MY_PID:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 430
    :cond_22f
    move v2, v0

    .line 431
    .local v2, "ppid":I
    iget-object v3, v15, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, v3, Lcom/android/server/am/ActivityManagerService;->mProcessList:Lcom/android/server/am/ProcessList;

    new-instance v9, Lcom/android/server/am/ProcessErrorStateRecord$$ExternalSyntheticLambda2;

    invoke-direct {v9, v14, v2, v5, v4}, Lcom/android/server/am/ProcessErrorStateRecord$$ExternalSyntheticLambda2;-><init>(IILjava/util/ArrayList;Landroid/util/SparseBooleanArray;)V

    const/4 v13, 0x0

    invoke-virtual {v3, v13, v9}, Lcom/android/server/am/ProcessList;->forEachLruProcessesLOSP(ZLjava/util/function/Consumer;)V
    :try_end_23d
    .catchall {:try_start_20a .. :try_end_23d} :catchall_197

    goto :goto_23f

    .line 421
    .end local v0    # "parentPid":I
    .end local v2    # "ppid":I
    :cond_23e
    const/4 v13, 0x0

    .line 449
    :goto_23f
    :try_start_23f
    monitor-exit v1
    :try_end_240
    .catchall {:try_start_23f .. :try_end_240} :catchall_801

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .line 451
    invoke-direct {v15, v14}, Lcom/android/server/am/ProcessErrorStateRecord;->buildMemoryHeadersFor(I)Ljava/lang/String;

    move-result-object v67

    .line 454
    .local v67, "memoryHeaders":Ljava/lang/String;
    invoke-virtual {v6}, Lcom/android/internal/os/anr/AnrLatencyTracker;->criticalEventLogStarted()V

    .line 456
    invoke-static {}, Lcom/android/server/criticalevents/CriticalEventLog;->getInstance()Lcom/android/server/criticalevents/CriticalEventLog;

    move-result-object v0

    iget-object v1, v15, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    .line 457
    invoke-virtual {v1}, Lcom/android/server/am/ProcessRecord;->getProcessClassEnum()I

    move-result v1

    iget-object v2, v15, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v2, v2, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    iget-object v3, v15, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget v3, v3, Lcom/android/server/am/ProcessRecord;->uid:I

    .line 456
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/criticalevents/CriticalEventLog;->logLinesForTraceFile(ILjava/lang/String;I)Ljava/lang/String;

    move-result-object v68

    .line 458
    .local v68, "criticalEventLog":Ljava/lang/String;
    invoke-virtual {v6}, Lcom/android/internal/os/anr/AnrLatencyTracker;->criticalEventLogEnded()V

    .line 459
    invoke-static {}, Lcom/android/server/criticalevents/CriticalEventLog;->getInstance()Lcom/android/server/criticalevents/CriticalEventLog;

    move-result-object v1

    iget-object v0, v15, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->getProcessClassEnum()I

    move-result v3

    iget-object v0, v15, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v0, v0, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    iget-object v2, v15, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget v9, v2, Lcom/android/server/am/ProcessRecord;->uid:I

    iget-object v2, v15, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget v2, v2, Lcom/android/server/am/ProcessRecord;->mPid:I

    move/from16 v16, v2

    move-wide/from16 v69, v20

    .end local v20    # "anrTime":J
    .local v69, "anrTime":J
    move-object v2, v7

    move-object/from16 v71, v4

    .end local v4    # "lastPids":Landroid/util/SparseBooleanArray;
    .local v71, "lastPids":Landroid/util/SparseBooleanArray;
    move-object v4, v0

    move-object/from16 v72, v5

    .end local v5    # "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .local v72, "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    move v5, v9

    move-object v9, v6

    .end local v6    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .local v9, "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    move/from16 v6, v16

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/criticalevents/CriticalEventLog;->logAnr(Ljava/lang/String;ILjava/lang/String;II)V

    .line 461
    if-eqz v12, :cond_291

    .line 462
    iget-object v1, v12, Lcom/android/server/wm/WindowProcessController;->mOwner:Ljava/lang/Object;

    check-cast v1, Lcom/android/server/am/ProcessRecord;

    goto :goto_292

    :cond_291
    const/4 v1, 0x0

    :goto_292
    move-object v6, v7

    .end local v7    # "annotation":Ljava/lang/String;
    .local v6, "annotation":Ljava/lang/String;
    move-object v7, v1

    .line 464
    .local v7, "parentPr":Lcom/android/server/am/ProcessRecord;
    iget-object v1, v15, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mAnrManager:Lcom/mediatek/server/anr/AnrManager;

    iget-object v2, v15, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move-object/from16 v5, p2

    move-object/from16 v73, v6

    .end local v6    # "annotation":Ljava/lang/String;
    .local v73, "annotation":Ljava/lang/String;
    move-object/from16 v6, p3

    move/from16 v8, p5

    move-object/from16 v74, v9

    .end local v9    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .local v74, "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    move-object/from16 v9, v73

    move/from16 v10, v17

    move-wide/from16 v11, v69

    move/from16 v16, v13

    move/from16 v13, p8

    move/from16 v77, v14

    move/from16 v76, v17

    .end local v14    # "pid":I
    .end local v17    # "isSilentAnr":Z
    .local v76, "isSilentAnr":Z
    .local v77, "pid":I
    move-object/from16 v14, v66

    move-object/from16 v15, v68

    move-object/from16 v16, p7

    move-object/from16 v17, v74

    move-object/from16 v18, v67

    move-object/from16 v19, v65

    move/from16 v20, p9

    move-object/from16 v21, p10

    invoke-virtual/range {v1 .. v21}, Lcom/mediatek/server/anr/AnrManager;->startAnrDump(Lcom/android/server/am/ActivityManagerService;Lcom/android/server/am/ProcessErrorStateRecord;Ljava/lang/String;Landroid/content/pm/ApplicationInfo;Ljava/lang/String;Lcom/android/server/am/ProcessRecord;ZLjava/lang/String;ZJZLjava/util/UUID;Ljava/lang/String;Ljava/util/concurrent/ExecutorService;Lcom/android/internal/os/anr/AnrLatencyTracker;Ljava/lang/String;Ljava/util/concurrent/Future;ZLjava/util/concurrent/Future;)Z

    move-result v1

    if-eqz v1, :cond_2cd

    .line 468
    return-void

    .line 470
    :cond_2cd
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object v2, v1

    .line 471
    .local v2, "info":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 472
    const-string v3, "ANR in "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v3, p0

    iget-object v4, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v4, v4, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 473
    move-object/from16 v4, p1

    if-eqz v4, :cond_2f6

    .line 474
    const-string v5, " ("

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ")"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 476
    :cond_2f6
    const-string v5, "\n"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 477
    const-string v5, "PID: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v5, v77

    .end local v77    # "pid":I
    .local v5, "pid":I
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "\n"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 478
    move-object/from16 v6, v73

    .end local v73    # "annotation":Ljava/lang/String;
    .restart local v6    # "annotation":Ljava/lang/String;
    if-eqz v6, :cond_31b

    .line 479
    const-string v8, "Reason: "

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\n"

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 481
    :cond_31b
    move-object/from16 v15, p3

    if-eqz v15, :cond_332

    .line 482
    invoke-virtual {v15, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_332

    .line 483
    const-string v8, "Parent: "

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\n"

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 485
    :cond_332
    if-eqz v66, :cond_345

    .line 486
    const-string v8, "ErrorId: "

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {v66 .. v66}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\n"

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 488
    :cond_345
    const-string v8, "Frozen: "

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v8, v8, Lcom/android/server/am/ProcessRecord;->mOptRecord:Lcom/android/server/am/ProcessCachedOptimizerRecord;

    invoke-virtual {v8}, Lcom/android/server/am/ProcessCachedOptimizerRecord;->isFrozen()Z

    move-result v8

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v8, "\n"

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 494
    iget-object v8, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v8, v8, Lcom/android/server/am/ActivityManagerService;->mActivityTaskManager:Lcom/android/server/wm/ActivityTaskManagerService;

    move-object/from16 v14, p2

    invoke-virtual {v8, v14}, Lcom/android/server/wm/ActivityTaskManagerService;->getAnrController(Landroid/content/pm/ApplicationInfo;)Landroid/app/AnrController;

    move-result-object v11

    .line 495
    .local v11, "anrController":Landroid/app/AnrController;
    const-wide/16 v8, 0x0

    .line 496
    .local v8, "anrDialogDelayMs":J
    if-eqz v11, :cond_394

    .line 497
    iget-object v10, v14, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 498
    .local v10, "packageName":Ljava/lang/String;
    iget v12, v14, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 499
    .local v12, "uid":I
    invoke-interface {v11, v10, v12}, Landroid/app/AnrController;->getAnrDelayMillis(Ljava/lang/String;I)J

    move-result-wide v8

    .line 502
    invoke-interface {v11, v10, v12}, Landroid/app/AnrController;->onAnrDelayStarted(Ljava/lang/String;I)V

    .line 503
    const-string v13, "ActivityManager"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ANR delay of "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "ms started for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-wide v9, v8

    goto :goto_395

    .line 496
    .end local v10    # "packageName":Ljava/lang/String;
    .end local v12    # "uid":I
    :cond_394
    move-wide v9, v8

    .line 506
    .end local v8    # "anrDialogDelayMs":J
    .local v9, "anrDialogDelayMs":J
    :goto_395
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object v1, v0

    .line 508
    .local v1, "report":Ljava/lang/StringBuilder;
    invoke-virtual/range {v74 .. v74}, Lcom/android/internal/os/anr/AnrLatencyTracker;->currentPsiStateCalled()V

    .line 509
    invoke-static {}, Lcom/android/server/ResourcePressureUtil;->currentPsiState()Ljava/lang/String;

    move-result-object v8

    .line 510
    .local v8, "currentPsiState":Ljava/lang/String;
    invoke-virtual/range {v74 .. v74}, Lcom/android/internal/os/anr/AnrLatencyTracker;->currentPsiStateReturned()V

    .line 511
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 517
    new-instance v0, Lcom/android/internal/os/ProcessCpuTracker;

    const/4 v13, 0x1

    invoke-direct {v0, v13}, Lcom/android/internal/os/ProcessCpuTracker;-><init>(Z)V

    move-object v12, v0

    .line 521
    .local v12, "processCpuTracker":Lcom/android/internal/os/ProcessCpuTracker;
    new-instance v0, Lcom/android/server/am/ProcessErrorStateRecord$$ExternalSyntheticLambda3;

    move/from16 v77, v5

    move-object/from16 v73, v7

    move-object/from16 v4, v74

    move/from16 v5, v76

    move/from16 v7, p8

    .end local v7    # "parentPr":Lcom/android/server/am/ProcessRecord;
    .end local v74    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .end local v76    # "isSilentAnr":Z
    .local v4, "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .local v5, "isSilentAnr":Z
    .local v73, "parentPr":Lcom/android/server/am/ProcessRecord;
    .restart local v77    # "pid":I
    invoke-direct {v0, v3, v4, v5, v7}, Lcom/android/server/am/ProcessErrorStateRecord$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/am/ProcessErrorStateRecord;Lcom/android/internal/os/anr/AnrLatencyTracker;ZZ)V

    .line 522
    move-object/from16 v7, p7

    invoke-interface {v7, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v74

    .line 558
    .local v74, "nativePidsFuture":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/util/ArrayList<Ljava/lang/Integer;>;>;"
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    move-object v7, v12

    .end local v12    # "processCpuTracker":Lcom/android/internal/os/ProcessCpuTracker;
    .local v7, "processCpuTracker":Lcom/android/internal/os/ProcessCpuTracker;
    move-object v12, v0

    .line 560
    .local v12, "tracesFileException":Ljava/io/StringWriter;
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    move-object/from16 v76, v1

    move-object/from16 v75, v2

    .end local v1    # "report":Ljava/lang/StringBuilder;
    .end local v2    # "info":Ljava/lang/StringBuilder;
    .local v75, "info":Ljava/lang/StringBuilder;
    .local v76, "report":Ljava/lang/StringBuilder;
    const-wide/16 v1, -0x1

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    move v1, v13

    move-object v13, v0

    .line 561
    .local v13, "firstPidEndOffset":Ljava/util/concurrent/atomic/AtomicLong;
    nop

    .line 562
    if-eqz v5, :cond_3dd

    const/4 v0, 0x0

    goto :goto_3de

    :cond_3dd
    move-object v0, v7

    :goto_3de
    if-eqz v5, :cond_3e3

    const/16 v16, 0x0

    goto :goto_3e5

    :cond_3e3
    move-object/from16 v16, v71

    .line 561
    :goto_3e5
    move-object v2, v8

    .end local v8    # "currentPsiState":Ljava/lang/String;
    .local v2, "currentPsiState":Ljava/lang/String;
    move-object/from16 v8, v72

    move-wide/from16 v78, v9

    .end local v9    # "anrDialogDelayMs":J
    .local v78, "anrDialogDelayMs":J
    move-object v9, v0

    move-object/from16 v10, v16

    move-object/from16 v80, v11

    .end local v11    # "anrController":Landroid/app/AnrController;
    .local v80, "anrController":Landroid/app/AnrController;
    move-object/from16 v11, v74

    move-object v14, v6

    move-object/from16 v15, v68

    move-object/from16 v16, v67

    move-object/from16 v17, p7

    move-object/from16 v18, p10

    move-object/from16 v19, v4

    invoke-static/range {v8 .. v19}, Lcom/android/server/am/StackTracesDumpHelper;->dumpStackTraces(Ljava/util/ArrayList;Lcom/android/internal/os/ProcessCpuTracker;Landroid/util/SparseBooleanArray;Ljava/util/concurrent/Future;Ljava/io/StringWriter;Ljava/util/concurrent/atomic/AtomicLong;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Future;Lcom/android/internal/os/anr/AnrLatencyTracker;)Ljava/io/File;

    move-result-object v8

    .line 567
    .local v8, "tracesFile":Ljava/io/File;
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/am/ProcessErrorStateRecord;->isMonitorCpuUsage()Z

    move-result v0

    if-eqz v0, :cond_44a

    .line 570
    :try_start_406
    invoke-interface/range {v65 .. v65}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;
    :try_end_409
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_406 .. :try_end_409} :catch_415
    .catch Ljava/lang/InterruptedException; {:try_start_406 .. :try_end_409} :catch_40a

    .line 575
    :goto_409
    goto :goto_424

    .line 573
    :catch_40a
    move-exception v0

    move-object v9, v0

    move-object v0, v9

    .line 574
    .local v0, "e":Ljava/lang/InterruptedException;
    const-string v9, "ActivityManager"

    const-string v10, "Interrupted while updating the CPU stats"

    invoke-static {v9, v10, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_424

    .line 571
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :catch_415
    move-exception v0

    move-object v9, v0

    move-object v0, v9

    .line 572
    .local v0, "e":Ljava/util/concurrent/ExecutionException;
    const-string v9, "ActivityManager"

    const-string v10, "Failed to update the CPU stats"

    invoke-virtual {v0}, Ljava/util/concurrent/ExecutionException;->getCause()Ljava/lang/Throwable;

    move-result-object v11

    invoke-static {v9, v10, v11}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .end local v0    # "e":Ljava/util/concurrent/ExecutionException;
    goto :goto_409

    .line 576
    :goto_424
    iget-object v0, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v0}, Lcom/android/server/am/ActivityManagerService;->updateCpuStatsNow()V

    .line 577
    iget-object v0, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mAppProfiler:Lcom/android/server/am/AppProfiler;

    move-wide/from16 v10, v69

    move-object/from16 v9, v76

    .end local v69    # "anrTime":J
    .end local v76    # "report":Ljava/lang/StringBuilder;
    .local v9, "report":Ljava/lang/StringBuilder;
    .local v10, "anrTime":J
    invoke-virtual {v0, v9, v10, v11}, Lcom/android/server/am/AppProfiler;->printCurrentCpuState(Ljava/lang/StringBuilder;J)V

    .line 578
    monitor-enter v7

    .line 579
    :try_start_435
    invoke-virtual {v7}, Lcom/android/internal/os/ProcessCpuTracker;->printCurrentLoad()Ljava/lang/String;

    move-result-object v0
    :try_end_439
    .catchall {:try_start_435 .. :try_end_439} :catchall_445

    move-object/from16 v14, v75

    .end local v75    # "info":Ljava/lang/StringBuilder;
    .local v14, "info":Ljava/lang/StringBuilder;
    :try_start_43b
    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 580
    monitor-exit v7
    :try_end_43f
    .catchall {:try_start_43b .. :try_end_43f} :catchall_443

    .line 581
    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    goto :goto_450

    .line 580
    :catchall_443
    move-exception v0

    goto :goto_448

    .end local v14    # "info":Ljava/lang/StringBuilder;
    .restart local v75    # "info":Ljava/lang/StringBuilder;
    :catchall_445
    move-exception v0

    move-object/from16 v14, v75

    .end local v75    # "info":Ljava/lang/StringBuilder;
    .restart local v14    # "info":Ljava/lang/StringBuilder;
    :goto_448
    :try_start_448
    monitor-exit v7
    :try_end_449
    .catchall {:try_start_448 .. :try_end_449} :catchall_443

    throw v0

    .line 567
    .end local v9    # "report":Ljava/lang/StringBuilder;
    .end local v10    # "anrTime":J
    .end local v14    # "info":Ljava/lang/StringBuilder;
    .restart local v69    # "anrTime":J
    .restart local v75    # "info":Ljava/lang/StringBuilder;
    .restart local v76    # "report":Ljava/lang/StringBuilder;
    :cond_44a
    move-wide/from16 v10, v69

    move-object/from16 v14, v75

    move-object/from16 v9, v76

    .line 583
    .end local v69    # "anrTime":J
    .end local v75    # "info":Ljava/lang/StringBuilder;
    .end local v76    # "report":Ljava/lang/StringBuilder;
    .restart local v9    # "report":Ljava/lang/StringBuilder;
    .restart local v10    # "anrTime":J
    .restart local v14    # "info":Ljava/lang/StringBuilder;
    :goto_450
    invoke-virtual {v12}, Ljava/io/StringWriter;->getBuffer()Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/StringBuffer;)Ljava/lang/StringBuilder;

    .line 585
    monitor-enter v7

    .line 586
    :try_start_458
    invoke-virtual {v7, v10, v11}, Lcom/android/internal/os/ProcessCpuTracker;->printCurrentState(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 587
    monitor-exit v7
    :try_end_460
    .catchall {:try_start_458 .. :try_end_460} :catchall_7e5

    .line 589
    const-string v0, "ActivityManager"

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-static {v0, v15}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 590
    if-nez v8, :cond_474

    .line 592
    const/4 v0, 0x3

    move/from16 v15, v77

    .end local v77    # "pid":I
    .local v15, "pid":I
    invoke-static {v15, v0}, Landroid/os/Process;->sendSignal(II)V

    move-object/from16 v16, v2

    goto :goto_4a8

    .line 593
    .end local v15    # "pid":I
    .restart local v77    # "pid":I
    :cond_474
    move/from16 v15, v77

    .end local v77    # "pid":I
    .restart local v15    # "pid":I
    invoke-virtual {v13}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v16

    cmp-long v0, v16, v22

    if-lez v0, :cond_4a6

    .line 597
    const-wide/16 v28, 0x0

    .line 598
    .local v28, "startOffset":J
    invoke-virtual {v13}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v30

    .line 599
    .local v30, "endOffset":J
    iget-object v0, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mProcessList:Lcom/android/server/am/ProcessList;

    iget-object v0, v0, Lcom/android/server/am/ProcessList;->mAppExitInfoTracker:Lcom/android/server/am/AppExitInfoTracker;

    iget-object v1, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget v1, v1, Lcom/android/server/am/ProcessRecord;->uid:I

    move-object/from16 v16, v2

    .end local v2    # "currentPsiState":Ljava/lang/String;
    .local v16, "currentPsiState":Ljava/lang/String;
    iget-object v2, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    .line 600
    invoke-virtual {v2}, Lcom/android/server/am/ProcessRecord;->getPackageList()[Ljava/lang/String;

    move-result-object v20

    .line 599
    const-wide/16 v22, 0x0

    move-object/from16 v17, v0

    move/from16 v18, v15

    move/from16 v19, v1

    move-object/from16 v21, v8

    move-wide/from16 v24, v30

    invoke-virtual/range {v17 .. v25}, Lcom/android/server/am/AppExitInfoTracker;->scheduleLogAnrTrace(II[Ljava/lang/String;Ljava/io/File;JJ)V

    goto :goto_4a8

    .line 593
    .end local v16    # "currentPsiState":Ljava/lang/String;
    .end local v28    # "startOffset":J
    .end local v30    # "endOffset":J
    .restart local v2    # "currentPsiState":Ljava/lang/String;
    :cond_4a6
    move-object/from16 v16, v2

    .line 604
    .end local v2    # "currentPsiState":Ljava/lang/String;
    .restart local v16    # "currentPsiState":Ljava/lang/String;
    :goto_4a8
    const/high16 v0, 0x3f800000    # 1.0f

    .line 605
    .local v0, "loadingProgress":F
    const/4 v1, 0x0

    .line 606
    .local v1, "incrementalMetrics":Landroid/os/incremental/IncrementalMetrics;
    iget-object v2, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v2}, Lcom/android/server/am/ActivityManagerService;->getPackageManagerInternal()Landroid/content/pm/PackageManagerInternal;

    move-result-object v2

    .line 607
    .local v2, "packageManagerInternal":Landroid/content/pm/PackageManagerInternal;
    move/from16 v17, v0

    .end local v0    # "loadingProgress":F
    .local v17, "loadingProgress":F
    iget-object v0, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v0, v0, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    const/high16 v18, 0x42c80000    # 100.0f

    if-eqz v0, :cond_551

    iget-object v0, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v0, v0, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    if-eqz v0, :cond_551

    if-eqz v2, :cond_551

    .line 608
    iget-object v0, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v0, v0, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    move-object/from16 v19, v1

    .end local v1    # "incrementalMetrics":Landroid/os/incremental/IncrementalMetrics;
    .local v19, "incrementalMetrics":Landroid/os/incremental/IncrementalMetrics;
    iget-object v1, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget v1, v1, Lcom/android/server/am/ProcessRecord;->userId:I

    .line 609
    move-object/from16 v20, v4

    .end local v4    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .local v20, "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    const/16 v4, 0x3e8

    invoke-virtual {v2, v0, v4, v1}, Landroid/content/pm/PackageManagerInternal;->getIncrementalStatesInfo(Ljava/lang/String;II)Landroid/content/pm/IncrementalStatesInfo;

    move-result-object v0

    .line 611
    .local v0, "incrementalStatesInfo":Landroid/content/pm/IncrementalStatesInfo;
    if-eqz v0, :cond_4e0

    .line 612
    invoke-virtual {v0}, Landroid/content/pm/IncrementalStatesInfo;->getProgress()F

    move-result v1

    .end local v17    # "loadingProgress":F
    .local v1, "loadingProgress":F
    goto :goto_4e2

    .line 611
    .end local v1    # "loadingProgress":F
    .restart local v17    # "loadingProgress":F
    :cond_4e0
    move/from16 v1, v17

    .line 614
    .end local v17    # "loadingProgress":F
    .restart local v1    # "loadingProgress":F
    :goto_4e2
    iget-object v4, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v4, v4, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v4}, Landroid/content/pm/ApplicationInfo;->getCodePath()Ljava/lang/String;

    move-result-object v4

    .line 615
    .local v4, "codePath":Ljava/lang/String;
    if-eqz v4, :cond_54a

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v17

    if-nez v17, :cond_54a

    .line 616
    invoke-static {v4}, Landroid/os/incremental/IncrementalManager;->isIncrementalPath(Ljava/lang/String;)Z

    move-result v17

    if-eqz v17, :cond_543

    .line 618
    move-object/from16 v21, v0

    .end local v0    # "incrementalStatesInfo":Landroid/content/pm/IncrementalStatesInfo;
    .local v21, "incrementalStatesInfo":Landroid/content/pm/IncrementalStatesInfo;
    const-string v0, "ActivityManager"

    move-object/from16 v69, v2

    .end local v2    # "packageManagerInternal":Landroid/content/pm/PackageManagerInternal;
    .local v69, "packageManagerInternal":Landroid/content/pm/PackageManagerInternal;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v76, v5

    .end local v5    # "isSilentAnr":Z
    .local v76, "isSilentAnr":Z
    const-string v5, "App ANR on incremental package "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v5, v5, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget-object v5, v5, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " which is "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    mul-float v5, v1, v18

    float-to-int v5, v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "% loaded."

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 620
    const-string/jumbo v0, "incremental"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 622
    .local v0, "incrementalService":Landroid/os/IBinder;
    if-eqz v0, :cond_55b

    .line 623
    new-instance v2, Landroid/os/incremental/IncrementalManager;

    .line 624
    invoke-static {v0}, Landroid/os/incremental/IIncrementalService$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/incremental/IIncrementalService;

    move-result-object v5

    invoke-direct {v2, v5}, Landroid/os/incremental/IncrementalManager;-><init>(Landroid/os/incremental/IIncrementalService;)V

    .line 625
    .local v2, "incrementalManager":Landroid/os/incremental/IncrementalManager;
    invoke-virtual {v2, v4}, Landroid/os/incremental/IncrementalManager;->getMetrics(Ljava/lang/String;)Landroid/os/incremental/IncrementalMetrics;

    move-result-object v5

    move-object/from16 v19, v5

    .end local v19    # "incrementalMetrics":Landroid/os/incremental/IncrementalMetrics;
    .local v5, "incrementalMetrics":Landroid/os/incremental/IncrementalMetrics;
    goto :goto_55b

    .line 616
    .end local v21    # "incrementalStatesInfo":Landroid/content/pm/IncrementalStatesInfo;
    .end local v69    # "packageManagerInternal":Landroid/content/pm/PackageManagerInternal;
    .end local v76    # "isSilentAnr":Z
    .local v0, "incrementalStatesInfo":Landroid/content/pm/IncrementalStatesInfo;
    .local v2, "packageManagerInternal":Landroid/content/pm/PackageManagerInternal;
    .local v5, "isSilentAnr":Z
    .restart local v19    # "incrementalMetrics":Landroid/os/incremental/IncrementalMetrics;
    :cond_543
    move-object/from16 v21, v0

    move-object/from16 v69, v2

    move/from16 v76, v5

    .end local v0    # "incrementalStatesInfo":Landroid/content/pm/IncrementalStatesInfo;
    .end local v2    # "packageManagerInternal":Landroid/content/pm/PackageManagerInternal;
    .end local v5    # "isSilentAnr":Z
    .restart local v21    # "incrementalStatesInfo":Landroid/content/pm/IncrementalStatesInfo;
    .restart local v69    # "packageManagerInternal":Landroid/content/pm/PackageManagerInternal;
    .restart local v76    # "isSilentAnr":Z
    goto :goto_55b

    .line 615
    .end local v21    # "incrementalStatesInfo":Landroid/content/pm/IncrementalStatesInfo;
    .end local v69    # "packageManagerInternal":Landroid/content/pm/PackageManagerInternal;
    .end local v76    # "isSilentAnr":Z
    .restart local v0    # "incrementalStatesInfo":Landroid/content/pm/IncrementalStatesInfo;
    .restart local v2    # "packageManagerInternal":Landroid/content/pm/PackageManagerInternal;
    .restart local v5    # "isSilentAnr":Z
    :cond_54a
    move-object/from16 v21, v0

    move-object/from16 v69, v2

    move/from16 v76, v5

    .end local v0    # "incrementalStatesInfo":Landroid/content/pm/IncrementalStatesInfo;
    .end local v2    # "packageManagerInternal":Landroid/content/pm/PackageManagerInternal;
    .end local v5    # "isSilentAnr":Z
    .restart local v21    # "incrementalStatesInfo":Landroid/content/pm/IncrementalStatesInfo;
    .restart local v69    # "packageManagerInternal":Landroid/content/pm/PackageManagerInternal;
    .restart local v76    # "isSilentAnr":Z
    goto :goto_55b

    .line 607
    .end local v19    # "incrementalMetrics":Landroid/os/incremental/IncrementalMetrics;
    .end local v20    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .end local v21    # "incrementalStatesInfo":Landroid/content/pm/IncrementalStatesInfo;
    .end local v69    # "packageManagerInternal":Landroid/content/pm/PackageManagerInternal;
    .end local v76    # "isSilentAnr":Z
    .local v1, "incrementalMetrics":Landroid/os/incremental/IncrementalMetrics;
    .restart local v2    # "packageManagerInternal":Landroid/content/pm/PackageManagerInternal;
    .local v4, "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .restart local v5    # "isSilentAnr":Z
    .restart local v17    # "loadingProgress":F
    :cond_551
    move-object/from16 v19, v1

    move-object/from16 v69, v2

    move-object/from16 v20, v4

    move/from16 v76, v5

    .line 629
    .end local v1    # "incrementalMetrics":Landroid/os/incremental/IncrementalMetrics;
    .end local v2    # "packageManagerInternal":Landroid/content/pm/PackageManagerInternal;
    .end local v4    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .end local v5    # "isSilentAnr":Z
    .restart local v19    # "incrementalMetrics":Landroid/os/incremental/IncrementalMetrics;
    .restart local v20    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .restart local v69    # "packageManagerInternal":Landroid/content/pm/PackageManagerInternal;
    .restart local v76    # "isSilentAnr":Z
    move/from16 v1, v17

    .end local v17    # "loadingProgress":F
    .local v1, "loadingProgress":F
    :cond_55b
    :goto_55b
    if-eqz v19, :cond_56d

    .line 631
    const-string v0, "Package is "

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    mul-float v0, v1, v18

    float-to-int v0, v0

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "% loaded.\n"

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 634
    :cond_56d
    iget-object v0, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget v0, v0, Lcom/android/server/am/ProcessRecord;->uid:I

    iget-object v2, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v2, v2, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    .line 635
    move-object/from16 v4, p1

    move-object/from16 v5, v20

    .end local v20    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .local v5, "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    if-nez v4, :cond_581

    const-string/jumbo v17, "unknown"

    move-object/from16 v40, v17

    goto :goto_583

    :cond_581
    move-object/from16 v40, v4

    .line 637
    :goto_583
    move-object/from16 v20, v5

    .end local v5    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .restart local v20    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    iget-object v5, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v5, v5, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    move-wide/from16 v17, v10

    .end local v10    # "anrTime":J
    .local v17, "anrTime":J
    if-eqz v5, :cond_59d

    iget-object v5, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v5, v5, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v5}, Landroid/content/pm/ApplicationInfo;->isInstantApp()Z

    move-result v5

    if-eqz v5, :cond_59a

    .line 638
    const/16 v42, 0x2

    goto :goto_59f

    .line 639
    :cond_59a
    const/16 v42, 0x1

    goto :goto_59f

    .line 640
    :cond_59d
    const/16 v42, 0x0

    .line 641
    :goto_59f
    iget-object v5, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v5}, Lcom/android/server/am/ProcessRecord;->isInterestingToUserLocked()Z

    move-result v5

    if-eqz v5, :cond_5aa

    .line 642
    const/16 v43, 0x2

    goto :goto_5ac

    .line 643
    :cond_5aa
    const/16 v43, 0x1

    :goto_5ac
    iget-object v5, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    .line 644
    invoke-virtual {v5}, Lcom/android/server/am/ProcessRecord;->getProcessClassEnum()I

    move-result v44

    .line 645
    iget-object v5, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v5, v5, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    if-eqz v5, :cond_5c1

    iget-object v5, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v5, v5, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget-object v5, v5, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    :goto_5be
    move-object/from16 v45, v5

    goto :goto_5c4

    :cond_5c1
    const-string v5, ""

    goto :goto_5be

    :goto_5c4
    if-eqz v19, :cond_5c9

    const/16 v46, 0x1

    goto :goto_5cb

    :cond_5c9
    const/16 v46, 0x0

    .line 647
    :goto_5cb
    if-eqz v19, :cond_5d4

    invoke-virtual/range {v19 .. v19}, Landroid/os/incremental/IncrementalMetrics;->getMillisSinceOldestPendingRead()J

    move-result-wide v21

    move-wide/from16 v48, v21

    goto :goto_5d6

    .line 648
    :cond_5d4
    const-wide/16 v48, -0x1

    .line 649
    :goto_5d6
    const/4 v5, -0x1

    if-eqz v19, :cond_5e0

    invoke-virtual/range {v19 .. v19}, Landroid/os/incremental/IncrementalMetrics;->getStorageHealthStatusCode()I

    move-result v11

    move/from16 v50, v11

    goto :goto_5e2

    .line 650
    :cond_5e0
    move/from16 v50, v5

    .line 651
    :goto_5e2
    if-eqz v19, :cond_5eb

    invoke-virtual/range {v19 .. v19}, Landroid/os/incremental/IncrementalMetrics;->getDataLoaderStatusCode()I

    move-result v11

    move/from16 v51, v11

    goto :goto_5ed

    .line 652
    :cond_5eb
    move/from16 v51, v5

    :goto_5ed
    if-eqz v19, :cond_5f8

    .line 653
    invoke-virtual/range {v19 .. v19}, Landroid/os/incremental/IncrementalMetrics;->getReadLogsEnabled()Z

    move-result v11

    if-eqz v11, :cond_5f8

    const/16 v52, 0x1

    goto :goto_5fa

    :cond_5f8
    const/16 v52, 0x0

    .line 654
    :goto_5fa
    if-eqz v19, :cond_603

    invoke-virtual/range {v19 .. v19}, Landroid/os/incremental/IncrementalMetrics;->getMillisSinceLastDataLoaderBind()J

    move-result-wide v21

    move-wide/from16 v53, v21

    goto :goto_605

    .line 655
    :cond_603
    const-wide/16 v53, -0x1

    .line 656
    :goto_605
    if-eqz v19, :cond_60e

    invoke-virtual/range {v19 .. v19}, Landroid/os/incremental/IncrementalMetrics;->getDataLoaderBindDelayMillis()J

    move-result-wide v21

    move-wide/from16 v55, v21

    goto :goto_610

    .line 657
    :cond_60e
    const-wide/16 v55, -0x1

    .line 658
    :goto_610
    if-eqz v19, :cond_619

    invoke-virtual/range {v19 .. v19}, Landroid/os/incremental/IncrementalMetrics;->getTotalDelayedReads()I

    move-result v11

    move/from16 v57, v11

    goto :goto_61b

    .line 659
    :cond_619
    move/from16 v57, v5

    .line 660
    :goto_61b
    if-eqz v19, :cond_624

    invoke-virtual/range {v19 .. v19}, Landroid/os/incremental/IncrementalMetrics;->getTotalFailedReads()I

    move-result v11

    move/from16 v58, v11

    goto :goto_626

    .line 661
    :cond_624
    move/from16 v58, v5

    .line 662
    :goto_626
    if-eqz v19, :cond_62f

    invoke-virtual/range {v19 .. v19}, Landroid/os/incremental/IncrementalMetrics;->getLastReadErrorUid()I

    move-result v5

    move/from16 v59, v5

    goto :goto_631

    .line 663
    :cond_62f
    move/from16 v59, v5

    .line 664
    :goto_631
    if-eqz v19, :cond_63a

    invoke-virtual/range {v19 .. v19}, Landroid/os/incremental/IncrementalMetrics;->getMillisSinceLastReadError()J

    move-result-wide v21

    move-wide/from16 v60, v21

    goto :goto_63c

    .line 665
    :cond_63a
    const-wide/16 v60, -0x1

    .line 666
    :goto_63c
    if-eqz v19, :cond_645

    invoke-virtual/range {v19 .. v19}, Landroid/os/incremental/IncrementalMetrics;->getLastReadErrorNumber()I

    move-result v5

    move/from16 v62, v5

    goto :goto_647

    .line 667
    :cond_645
    const/16 v62, 0x0

    .line 668
    :goto_647
    if-eqz v19, :cond_650

    invoke-virtual/range {v19 .. v19}, Landroid/os/incremental/IncrementalMetrics;->getTotalDelayedReadsDurationMillis()J

    move-result-wide v21

    move-wide/from16 v63, v21

    goto :goto_652

    .line 669
    :cond_650
    const-wide/16 v63, -0x1

    .line 634
    :goto_652
    const/16 v37, 0x4f

    move/from16 v38, v0

    move-object/from16 v39, v2

    move-object/from16 v41, v6

    move/from16 v47, v1

    invoke-static/range {v37 .. v64}, Lcom/android/internal/util/FrameworkStatsLog;->write(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;ZFJIIZJJIIIJIJ)V

    .line 670
    iget-object v0, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    const-string v23, "anr"

    iget-object v2, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v5, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v5, v5, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    .line 671
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v30

    new-instance v11, Ljava/lang/Float;

    invoke-direct {v11, v1}, Ljava/lang/Float;-><init>(F)V

    .line 670
    const/16 v29, 0x0

    const/16 v32, 0x0

    move-object/from16 v22, v0

    move-object/from16 v24, v2

    move-object/from16 v25, v5

    move-object/from16 v26, p1

    move-object/from16 v27, p3

    move-object v2, v7

    move-object/from16 v7, v73

    .end local v73    # "parentPr":Lcom/android/server/am/ProcessRecord;
    .local v2, "processCpuTracker":Lcom/android/internal/os/ProcessCpuTracker;
    .local v7, "parentPr":Lcom/android/server/am/ProcessRecord;
    move-object/from16 v28, v7

    move-object/from16 v31, v8

    move-object/from16 v33, v11

    move-object/from16 v34, v19

    move-object/from16 v35, v66

    invoke-virtual/range {v22 .. v36}, Lcom/android/server/am/ActivityManagerService;->addErrorToDropBox(Ljava/lang/String;Lcom/android/server/am/ProcessRecord;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/am/ProcessRecord;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Landroid/app/ApplicationErrorReport$CrashInfo;Ljava/lang/Float;Landroid/os/incremental/IncrementalMetrics;Ljava/util/UUID;Lcom/android/server/am/ActivityManagerService$VolatileDropboxEntryStates;)V

    .line 675
    iget-object v0, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->getWindowProcessController()Lcom/android/server/wm/WindowProcessController;

    move-result-object v0

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v11, Lcom/android/server/am/ProcessErrorStateRecord$$ExternalSyntheticLambda4;

    invoke-direct {v11, v3}, Lcom/android/server/am/ProcessErrorStateRecord$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/am/ProcessErrorStateRecord;)V

    new-instance v10, Lcom/android/server/am/ProcessErrorStateRecord$$ExternalSyntheticLambda5;

    invoke-direct {v10, v3}, Lcom/android/server/am/ProcessErrorStateRecord$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/am/ProcessErrorStateRecord;)V

    invoke-virtual {v0, v5, v11, v10}, Lcom/android/server/wm/WindowProcessController;->appNotResponding(Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_6ab

    .line 686
    return-void

    .line 689
    :cond_6ab
    iget-object v5, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v5

    .line 692
    :try_start_6b1
    iget-object v0, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mBatteryStatsService:Lcom/android/server/am/BatteryStatsService;
    :try_end_6b5
    .catchall {:try_start_6b1 .. :try_end_6b5} :catchall_7d1

    if-eqz v0, :cond_6d8

    .line 693
    :try_start_6b7
    iget-object v0, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mBatteryStatsService:Lcom/android/server/am/BatteryStatsService;

    iget-object v10, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v10, v10, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    iget-object v11, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget v11, v11, Lcom/android/server/am/ProcessRecord;->uid:I

    invoke-virtual {v0, v10, v11}, Lcom/android/server/am/BatteryStatsService;->noteProcessAnr(Ljava/lang/String;I)V
    :try_end_6c6
    .catchall {:try_start_6b7 .. :try_end_6c6} :catchall_6c7

    goto :goto_6d8

    .line 719
    :catchall_6c7
    move-exception v0

    move/from16 v22, v1

    move-object/from16 v73, v6

    move-object/from16 v21, v7

    move-wide/from16 v3, v78

    move-object/from16 v10, v80

    move/from16 v6, p5

    move/from16 v7, p9

    goto/16 :goto_7e0

    .line 696
    :cond_6d8
    :goto_6d8
    :try_start_6d8
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/am/ProcessErrorStateRecord;->isSilentAnr()Z

    move-result v0
    :try_end_6dc
    .catchall {:try_start_6d8 .. :try_end_6dc} :catchall_7d1

    if-eqz v0, :cond_716

    :try_start_6de
    iget-object v0, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->isDebugging()Z

    move-result v0

    if-nez v0, :cond_716

    .line 697
    iget-object v0, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    const-string v10, "bg anr"
    :try_end_6ea
    .catchall {:try_start_6de .. :try_end_6ea} :catchall_705

    const/4 v11, 0x6

    move/from16 v22, v1

    const/4 v1, 0x1

    .end local v1    # "loadingProgress":F
    .local v22, "loadingProgress":F
    :try_start_6ee
    invoke-virtual {v0, v10, v11, v1}, Lcom/android/server/am/ProcessRecord;->killLocked(Ljava/lang/String;IZ)V

    .line 698
    monitor-exit v5
    :try_end_6f2
    .catchall {:try_start_6ee .. :try_end_6f2} :catchall_6f6

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    return-void

    .line 719
    :catchall_6f6
    move-exception v0

    move-object/from16 v73, v6

    move-object/from16 v21, v7

    move-wide/from16 v3, v78

    move-object/from16 v10, v80

    move/from16 v6, p5

    move/from16 v7, p9

    goto/16 :goto_7e0

    .end local v22    # "loadingProgress":F
    .restart local v1    # "loadingProgress":F
    :catchall_705
    move-exception v0

    move/from16 v22, v1

    move-object/from16 v73, v6

    move-object/from16 v21, v7

    move-wide/from16 v3, v78

    move-object/from16 v10, v80

    move/from16 v6, p5

    move/from16 v7, p9

    .end local v1    # "loadingProgress":F
    .restart local v22    # "loadingProgress":F
    goto/16 :goto_7e0

    .line 696
    .end local v22    # "loadingProgress":F
    .restart local v1    # "loadingProgress":F
    :cond_716
    move/from16 v22, v1

    .line 701
    .end local v1    # "loadingProgress":F
    .restart local v22    # "loadingProgress":F
    :try_start_718
    iget-object v1, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForProcLockedSection()V

    monitor-enter v1
    :try_end_71e
    .catchall {:try_start_718 .. :try_end_71e} :catchall_7c3

    .line 703
    nop

    .line 704
    if-eqz v6, :cond_742

    :try_start_721
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "ANR "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_732
    .catchall {:try_start_721 .. :try_end_732} :catchall_733

    goto :goto_744

    .line 706
    :catchall_733
    move-exception v0

    move-object/from16 v73, v6

    move-object/from16 v21, v7

    move-wide/from16 v3, v78

    move-object/from16 v10, v80

    move/from16 v6, p5

    move/from16 v7, p9

    goto/16 :goto_7bc

    .line 704
    :cond_742
    :try_start_742
    const-string v0, "ANR"

    :goto_744
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 703
    invoke-direct {v3, v4, v0, v10}, Lcom/android/server/am/ProcessErrorStateRecord;->makeAppNotRespondingLSP(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 705
    iget-object v0, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mDialogController:Lcom/android/server/am/ErrorDialogController;
    :try_end_74d
    .catchall {:try_start_742 .. :try_end_74d} :catchall_7af

    move-object/from16 v10, v80

    .end local v80    # "anrController":Landroid/app/AnrController;
    .local v10, "anrController":Landroid/app/AnrController;
    :try_start_74f
    invoke-virtual {v0, v10}, Lcom/android/server/am/ErrorDialogController;->setAnrController(Landroid/app/AnrController;)V

    .line 706
    monitor-exit v1
    :try_end_753
    .catchall {:try_start_74f .. :try_end_753} :catchall_7a3

    :try_start_753
    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    .line 710
    iget-object v0, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mUiHandler:Landroid/os/Handler;

    if-eqz v0, :cond_794

    .line 712
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    .line 713
    .local v0, "msg":Landroid/os/Message;
    const/4 v1, 0x2

    iput v1, v0, Landroid/os/Message;->what:I

    .line 714
    new-instance v1, Lcom/android/server/am/AppNotRespondingDialog$Data;

    iget-object v11, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;
    :try_end_767
    .catchall {:try_start_753 .. :try_end_767} :catchall_788

    move-object/from16 v4, p2

    move-object/from16 v73, v6

    move-object/from16 v21, v7

    move/from16 v6, p5

    move/from16 v7, p9

    .end local v6    # "annotation":Ljava/lang/String;
    .end local v7    # "parentPr":Lcom/android/server/am/ProcessRecord;
    .local v21, "parentPr":Lcom/android/server/am/ProcessRecord;
    .local v73, "annotation":Ljava/lang/String;
    :try_start_771
    invoke-direct {v1, v11, v4, v6, v7}, Lcom/android/server/am/AppNotRespondingDialog$Data;-><init>(Lcom/android/server/am/ProcessRecord;Landroid/content/pm/ApplicationInfo;ZZ)V

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 717
    iget-object v1, v3, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mUiHandler:Landroid/os/Handler;
    :try_end_77a
    .catchall {:try_start_771 .. :try_end_77a} :catchall_783

    move-wide/from16 v3, v78

    .end local v78    # "anrDialogDelayMs":J
    .local v3, "anrDialogDelayMs":J
    :try_start_77c
    invoke-virtual {v1, v0, v3, v4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_79e

    .line 719
    .end local v0    # "msg":Landroid/os/Message;
    :catchall_780
    move-exception v0

    goto/16 :goto_7e0

    .end local v3    # "anrDialogDelayMs":J
    .restart local v78    # "anrDialogDelayMs":J
    :catchall_783
    move-exception v0

    move-wide/from16 v3, v78

    .end local v78    # "anrDialogDelayMs":J
    .restart local v3    # "anrDialogDelayMs":J
    goto/16 :goto_7e0

    .end local v3    # "anrDialogDelayMs":J
    .end local v21    # "parentPr":Lcom/android/server/am/ProcessRecord;
    .end local v73    # "annotation":Ljava/lang/String;
    .restart local v6    # "annotation":Ljava/lang/String;
    .restart local v7    # "parentPr":Lcom/android/server/am/ProcessRecord;
    .restart local v78    # "anrDialogDelayMs":J
    :catchall_788
    move-exception v0

    move-object/from16 v73, v6

    move-object/from16 v21, v7

    move-wide/from16 v3, v78

    move/from16 v6, p5

    move/from16 v7, p9

    .end local v6    # "annotation":Ljava/lang/String;
    .end local v7    # "parentPr":Lcom/android/server/am/ProcessRecord;
    .end local v78    # "anrDialogDelayMs":J
    .restart local v3    # "anrDialogDelayMs":J
    .restart local v21    # "parentPr":Lcom/android/server/am/ProcessRecord;
    .restart local v73    # "annotation":Ljava/lang/String;
    goto :goto_7e0

    .line 710
    .end local v3    # "anrDialogDelayMs":J
    .end local v21    # "parentPr":Lcom/android/server/am/ProcessRecord;
    .end local v73    # "annotation":Ljava/lang/String;
    .restart local v6    # "annotation":Ljava/lang/String;
    .restart local v7    # "parentPr":Lcom/android/server/am/ProcessRecord;
    .restart local v78    # "anrDialogDelayMs":J
    :cond_794
    move-object/from16 v73, v6

    move-object/from16 v21, v7

    move-wide/from16 v3, v78

    move/from16 v6, p5

    move/from16 v7, p9

    .line 719
    .end local v6    # "annotation":Ljava/lang/String;
    .end local v7    # "parentPr":Lcom/android/server/am/ProcessRecord;
    .end local v78    # "anrDialogDelayMs":J
    .restart local v3    # "anrDialogDelayMs":J
    .restart local v21    # "parentPr":Lcom/android/server/am/ProcessRecord;
    .restart local v73    # "annotation":Ljava/lang/String;
    :goto_79e
    monitor-exit v5
    :try_end_79f
    .catchall {:try_start_77c .. :try_end_79f} :catchall_780

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .line 720
    return-void

    .line 706
    .end local v3    # "anrDialogDelayMs":J
    .end local v21    # "parentPr":Lcom/android/server/am/ProcessRecord;
    .end local v73    # "annotation":Ljava/lang/String;
    .restart local v6    # "annotation":Ljava/lang/String;
    .restart local v7    # "parentPr":Lcom/android/server/am/ProcessRecord;
    .restart local v78    # "anrDialogDelayMs":J
    :catchall_7a3
    move-exception v0

    move-object/from16 v73, v6

    move-object/from16 v21, v7

    move-wide/from16 v3, v78

    move/from16 v6, p5

    move/from16 v7, p9

    .end local v6    # "annotation":Ljava/lang/String;
    .end local v7    # "parentPr":Lcom/android/server/am/ProcessRecord;
    .end local v78    # "anrDialogDelayMs":J
    .restart local v3    # "anrDialogDelayMs":J
    .restart local v21    # "parentPr":Lcom/android/server/am/ProcessRecord;
    .restart local v73    # "annotation":Ljava/lang/String;
    goto :goto_7bc

    .end local v3    # "anrDialogDelayMs":J
    .end local v10    # "anrController":Landroid/app/AnrController;
    .end local v21    # "parentPr":Lcom/android/server/am/ProcessRecord;
    .end local v73    # "annotation":Ljava/lang/String;
    .restart local v6    # "annotation":Ljava/lang/String;
    .restart local v7    # "parentPr":Lcom/android/server/am/ProcessRecord;
    .restart local v78    # "anrDialogDelayMs":J
    .restart local v80    # "anrController":Landroid/app/AnrController;
    :catchall_7af
    move-exception v0

    move-object/from16 v73, v6

    move-object/from16 v21, v7

    move-wide/from16 v3, v78

    move-object/from16 v10, v80

    move/from16 v6, p5

    move/from16 v7, p9

    .end local v6    # "annotation":Ljava/lang/String;
    .end local v7    # "parentPr":Lcom/android/server/am/ProcessRecord;
    .end local v78    # "anrDialogDelayMs":J
    .end local v80    # "anrController":Landroid/app/AnrController;
    .restart local v3    # "anrDialogDelayMs":J
    .restart local v10    # "anrController":Landroid/app/AnrController;
    .restart local v21    # "parentPr":Lcom/android/server/am/ProcessRecord;
    .restart local v73    # "annotation":Ljava/lang/String;
    :goto_7bc
    :try_start_7bc
    monitor-exit v1
    :try_end_7bd
    .catchall {:try_start_7bc .. :try_end_7bd} :catchall_7c1

    :try_start_7bd
    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    .end local v2    # "processCpuTracker":Lcom/android/internal/os/ProcessCpuTracker;
    .end local v3    # "anrDialogDelayMs":J
    .end local v8    # "tracesFile":Ljava/io/File;
    .end local v9    # "report":Ljava/lang/StringBuilder;
    .end local v10    # "anrController":Landroid/app/AnrController;
    .end local v12    # "tracesFileException":Ljava/io/StringWriter;
    .end local v13    # "firstPidEndOffset":Ljava/util/concurrent/atomic/AtomicLong;
    .end local v14    # "info":Ljava/lang/StringBuilder;
    .end local v15    # "pid":I
    .end local v16    # "currentPsiState":Ljava/lang/String;
    .end local v17    # "anrTime":J
    .end local v19    # "incrementalMetrics":Landroid/os/incremental/IncrementalMetrics;
    .end local v20    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .end local v21    # "parentPr":Lcom/android/server/am/ProcessRecord;
    .end local v22    # "loadingProgress":F
    .end local v36    # "volatileDropboxEntriyStates":Lcom/android/server/am/ActivityManagerService$VolatileDropboxEntryStates;
    .end local v65    # "updateCpuStatsNowFirstCall":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    .end local v66    # "errorId":Ljava/util/UUID;
    .end local v67    # "memoryHeaders":Ljava/lang/String;
    .end local v68    # "criticalEventLog":Ljava/lang/String;
    .end local v69    # "packageManagerInternal":Landroid/content/pm/PackageManagerInternal;
    .end local v71    # "lastPids":Landroid/util/SparseBooleanArray;
    .end local v72    # "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v73    # "annotation":Ljava/lang/String;
    .end local v74    # "nativePidsFuture":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/util/ArrayList<Ljava/lang/Integer;>;>;"
    .end local v76    # "isSilentAnr":Z
    .end local p0    # "this":Lcom/android/server/am/ProcessErrorStateRecord;
    .end local p1    # "activityShortComponentName":Ljava/lang/String;
    .end local p2    # "aInfo":Landroid/content/pm/ApplicationInfo;
    .end local p3    # "parentShortComponentName":Ljava/lang/String;
    .end local p4    # "parentProcess":Lcom/android/server/wm/WindowProcessController;
    .end local p5    # "aboveSystem":Z
    .end local p6    # "timeoutRecord":Lcom/android/internal/os/TimeoutRecord;
    .end local p7    # "auxiliaryTaskExecutor":Ljava/util/concurrent/ExecutorService;
    .end local p8    # "onlyDumpSelf":Z
    .end local p9    # "isContinuousAnr":Z
    .end local p10    # "firstPidFilePromise":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/io/File;>;"
    throw v0

    .restart local v2    # "processCpuTracker":Lcom/android/internal/os/ProcessCpuTracker;
    .restart local v3    # "anrDialogDelayMs":J
    .restart local v8    # "tracesFile":Ljava/io/File;
    .restart local v9    # "report":Ljava/lang/StringBuilder;
    .restart local v10    # "anrController":Landroid/app/AnrController;
    .restart local v12    # "tracesFileException":Ljava/io/StringWriter;
    .restart local v13    # "firstPidEndOffset":Ljava/util/concurrent/atomic/AtomicLong;
    .restart local v14    # "info":Ljava/lang/StringBuilder;
    .restart local v15    # "pid":I
    .restart local v16    # "currentPsiState":Ljava/lang/String;
    .restart local v17    # "anrTime":J
    .restart local v19    # "incrementalMetrics":Landroid/os/incremental/IncrementalMetrics;
    .restart local v20    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .restart local v21    # "parentPr":Lcom/android/server/am/ProcessRecord;
    .restart local v22    # "loadingProgress":F
    .restart local v36    # "volatileDropboxEntriyStates":Lcom/android/server/am/ActivityManagerService$VolatileDropboxEntryStates;
    .restart local v65    # "updateCpuStatsNowFirstCall":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    .restart local v66    # "errorId":Ljava/util/UUID;
    .restart local v67    # "memoryHeaders":Ljava/lang/String;
    .restart local v68    # "criticalEventLog":Ljava/lang/String;
    .restart local v69    # "packageManagerInternal":Landroid/content/pm/PackageManagerInternal;
    .restart local v71    # "lastPids":Landroid/util/SparseBooleanArray;
    .restart local v72    # "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v73    # "annotation":Ljava/lang/String;
    .restart local v74    # "nativePidsFuture":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/util/ArrayList<Ljava/lang/Integer;>;>;"
    .restart local v76    # "isSilentAnr":Z
    .restart local p0    # "this":Lcom/android/server/am/ProcessErrorStateRecord;
    .restart local p1    # "activityShortComponentName":Ljava/lang/String;
    .restart local p2    # "aInfo":Landroid/content/pm/ApplicationInfo;
    .restart local p3    # "parentShortComponentName":Ljava/lang/String;
    .restart local p4    # "parentProcess":Lcom/android/server/wm/WindowProcessController;
    .restart local p5    # "aboveSystem":Z
    .restart local p6    # "timeoutRecord":Lcom/android/internal/os/TimeoutRecord;
    .restart local p7    # "auxiliaryTaskExecutor":Ljava/util/concurrent/ExecutorService;
    .restart local p8    # "onlyDumpSelf":Z
    .restart local p9    # "isContinuousAnr":Z
    .restart local p10    # "firstPidFilePromise":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/io/File;>;"
    :catchall_7c1
    move-exception v0

    goto :goto_7bc

    .line 719
    .end local v3    # "anrDialogDelayMs":J
    .end local v10    # "anrController":Landroid/app/AnrController;
    .end local v21    # "parentPr":Lcom/android/server/am/ProcessRecord;
    .end local v73    # "annotation":Ljava/lang/String;
    .restart local v6    # "annotation":Ljava/lang/String;
    .restart local v7    # "parentPr":Lcom/android/server/am/ProcessRecord;
    .restart local v78    # "anrDialogDelayMs":J
    .restart local v80    # "anrController":Landroid/app/AnrController;
    :catchall_7c3
    move-exception v0

    move-object/from16 v73, v6

    move-object/from16 v21, v7

    move-wide/from16 v3, v78

    move-object/from16 v10, v80

    move/from16 v6, p5

    move/from16 v7, p9

    .end local v6    # "annotation":Ljava/lang/String;
    .end local v7    # "parentPr":Lcom/android/server/am/ProcessRecord;
    .end local v78    # "anrDialogDelayMs":J
    .end local v80    # "anrController":Landroid/app/AnrController;
    .restart local v3    # "anrDialogDelayMs":J
    .restart local v10    # "anrController":Landroid/app/AnrController;
    .restart local v21    # "parentPr":Lcom/android/server/am/ProcessRecord;
    .restart local v73    # "annotation":Ljava/lang/String;
    goto :goto_7e0

    .end local v3    # "anrDialogDelayMs":J
    .end local v10    # "anrController":Landroid/app/AnrController;
    .end local v21    # "parentPr":Lcom/android/server/am/ProcessRecord;
    .end local v22    # "loadingProgress":F
    .end local v73    # "annotation":Ljava/lang/String;
    .restart local v1    # "loadingProgress":F
    .restart local v6    # "annotation":Ljava/lang/String;
    .restart local v7    # "parentPr":Lcom/android/server/am/ProcessRecord;
    .restart local v78    # "anrDialogDelayMs":J
    .restart local v80    # "anrController":Landroid/app/AnrController;
    :catchall_7d1
    move-exception v0

    move/from16 v22, v1

    move-object/from16 v73, v6

    move-object/from16 v21, v7

    move-wide/from16 v3, v78

    move-object/from16 v10, v80

    move/from16 v6, p5

    move/from16 v7, p9

    .end local v1    # "loadingProgress":F
    .end local v6    # "annotation":Ljava/lang/String;
    .end local v7    # "parentPr":Lcom/android/server/am/ProcessRecord;
    .end local v78    # "anrDialogDelayMs":J
    .end local v80    # "anrController":Landroid/app/AnrController;
    .restart local v3    # "anrDialogDelayMs":J
    .restart local v10    # "anrController":Landroid/app/AnrController;
    .restart local v21    # "parentPr":Lcom/android/server/am/ProcessRecord;
    .restart local v22    # "loadingProgress":F
    .restart local v73    # "annotation":Ljava/lang/String;
    :goto_7e0
    monitor-exit v5
    :try_end_7e1
    .catchall {:try_start_7bd .. :try_end_7e1} :catchall_780

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v0

    .line 587
    .end local v3    # "anrDialogDelayMs":J
    .end local v15    # "pid":I
    .end local v16    # "currentPsiState":Ljava/lang/String;
    .end local v17    # "anrTime":J
    .end local v19    # "incrementalMetrics":Landroid/os/incremental/IncrementalMetrics;
    .end local v20    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .end local v21    # "parentPr":Lcom/android/server/am/ProcessRecord;
    .end local v22    # "loadingProgress":F
    .end local v69    # "packageManagerInternal":Landroid/content/pm/PackageManagerInternal;
    .end local v76    # "isSilentAnr":Z
    .local v2, "currentPsiState":Ljava/lang/String;
    .restart local v4    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .local v5, "isSilentAnr":Z
    .restart local v6    # "annotation":Ljava/lang/String;
    .local v7, "processCpuTracker":Lcom/android/internal/os/ProcessCpuTracker;
    .local v10, "anrTime":J
    .local v73, "parentPr":Lcom/android/server/am/ProcessRecord;
    .restart local v77    # "pid":I
    .restart local v78    # "anrDialogDelayMs":J
    .restart local v80    # "anrController":Landroid/app/AnrController;
    :catchall_7e5
    move-exception v0

    move-object/from16 v16, v2

    move-object/from16 v20, v4

    move/from16 v76, v5

    move-object v2, v7

    move-wide/from16 v17, v10

    move-object/from16 v21, v73

    move/from16 v15, v77

    move-wide/from16 v3, v78

    move-object/from16 v10, v80

    move/from16 v7, p9

    move-object/from16 v73, v6

    move/from16 v6, p5

    .end local v4    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .end local v5    # "isSilentAnr":Z
    .end local v6    # "annotation":Ljava/lang/String;
    .end local v7    # "processCpuTracker":Lcom/android/internal/os/ProcessCpuTracker;
    .end local v77    # "pid":I
    .end local v78    # "anrDialogDelayMs":J
    .end local v80    # "anrController":Landroid/app/AnrController;
    .local v2, "processCpuTracker":Lcom/android/internal/os/ProcessCpuTracker;
    .restart local v3    # "anrDialogDelayMs":J
    .local v10, "anrController":Landroid/app/AnrController;
    .restart local v15    # "pid":I
    .restart local v16    # "currentPsiState":Ljava/lang/String;
    .restart local v17    # "anrTime":J
    .restart local v20    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .restart local v21    # "parentPr":Lcom/android/server/am/ProcessRecord;
    .local v73, "annotation":Ljava/lang/String;
    .restart local v76    # "isSilentAnr":Z
    :goto_7fd
    :try_start_7fd
    monitor-exit v2
    :try_end_7fe
    .catchall {:try_start_7fd .. :try_end_7fe} :catchall_7ff

    throw v0

    :catchall_7ff
    move-exception v0

    goto :goto_7fd

    .line 449
    .end local v2    # "processCpuTracker":Lcom/android/internal/os/ProcessCpuTracker;
    .end local v3    # "anrDialogDelayMs":J
    .end local v8    # "tracesFile":Ljava/io/File;
    .end local v9    # "report":Ljava/lang/StringBuilder;
    .end local v10    # "anrController":Landroid/app/AnrController;
    .end local v12    # "tracesFileException":Ljava/io/StringWriter;
    .end local v13    # "firstPidEndOffset":Ljava/util/concurrent/atomic/AtomicLong;
    .end local v14    # "info":Ljava/lang/StringBuilder;
    .end local v15    # "pid":I
    .end local v16    # "currentPsiState":Ljava/lang/String;
    .end local v21    # "parentPr":Lcom/android/server/am/ProcessRecord;
    .end local v66    # "errorId":Ljava/util/UUID;
    .end local v67    # "memoryHeaders":Ljava/lang/String;
    .end local v68    # "criticalEventLog":Ljava/lang/String;
    .end local v71    # "lastPids":Landroid/util/SparseBooleanArray;
    .end local v72    # "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v73    # "annotation":Ljava/lang/String;
    .end local v74    # "nativePidsFuture":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/util/ArrayList<Ljava/lang/Integer;>;>;"
    .end local v76    # "isSilentAnr":Z
    .local v4, "lastPids":Landroid/util/SparseBooleanArray;
    .local v5, "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .local v6, "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .local v7, "annotation":Ljava/lang/String;
    .local v17, "isSilentAnr":Z
    .local v20, "anrTime":J
    :catchall_801
    move-exception v0

    move-object/from16 v71, v4

    move-object/from16 v72, v5

    move-object/from16 v73, v7

    move/from16 v76, v17

    move-wide/from16 v17, v20

    move/from16 v7, p9

    move-object/from16 v20, v6

    move/from16 v6, p5

    .end local v4    # "lastPids":Landroid/util/SparseBooleanArray;
    .end local v5    # "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v6    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .end local v7    # "annotation":Ljava/lang/String;
    .local v17, "anrTime":J
    .local v20, "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .restart local v71    # "lastPids":Landroid/util/SparseBooleanArray;
    .restart local v72    # "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v73    # "annotation":Ljava/lang/String;
    .restart local v76    # "isSilentAnr":Z
    goto/16 :goto_883

    .line 376
    .end local v71    # "lastPids":Landroid/util/SparseBooleanArray;
    .end local v72    # "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v73    # "annotation":Ljava/lang/String;
    .end local v76    # "isSilentAnr":Z
    .restart local v4    # "lastPids":Landroid/util/SparseBooleanArray;
    .restart local v5    # "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v6    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .restart local v7    # "annotation":Ljava/lang/String;
    .local v17, "isSilentAnr":Z
    .local v20, "anrTime":J
    .local v66, "pid":I
    :catchall_814
    move-exception v0

    move-object/from16 v71, v4

    move-object/from16 v72, v5

    move-object/from16 v73, v7

    move/from16 v76, v17

    move-wide/from16 v17, v20

    move/from16 v15, v66

    move/from16 v7, p9

    move-object/from16 v20, v6

    move/from16 v6, p5

    move-object/from16 v16, v36

    .end local v4    # "lastPids":Landroid/util/SparseBooleanArray;
    .end local v5    # "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v6    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .end local v7    # "annotation":Ljava/lang/String;
    .end local v66    # "pid":I
    .restart local v15    # "pid":I
    .local v17, "anrTime":J
    .local v20, "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .restart local v71    # "lastPids":Landroid/util/SparseBooleanArray;
    .restart local v72    # "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v73    # "annotation":Ljava/lang/String;
    .restart local v76    # "isSilentAnr":Z
    goto :goto_865

    .end local v15    # "pid":I
    .end local v36    # "volatileDropboxEntriyStates":Lcom/android/server/am/ActivityManagerService$VolatileDropboxEntryStates;
    .end local v71    # "lastPids":Landroid/util/SparseBooleanArray;
    .end local v72    # "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v73    # "annotation":Ljava/lang/String;
    .end local v76    # "isSilentAnr":Z
    .restart local v4    # "lastPids":Landroid/util/SparseBooleanArray;
    .restart local v5    # "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v6    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .restart local v7    # "annotation":Ljava/lang/String;
    .local v16, "volatileDropboxEntriyStates":Lcom/android/server/am/ActivityManagerService$VolatileDropboxEntryStates;
    .local v17, "isSilentAnr":Z
    .local v20, "anrTime":J
    .restart local v66    # "pid":I
    :catchall_82a
    move-exception v0

    move-object/from16 v71, v4

    move-object/from16 v72, v5

    move-object/from16 v73, v7

    move/from16 v76, v17

    move-wide/from16 v17, v20

    move/from16 v15, v66

    move/from16 v7, p9

    move-object/from16 v20, v6

    move/from16 v6, p5

    .end local v4    # "lastPids":Landroid/util/SparseBooleanArray;
    .end local v5    # "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v6    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .end local v7    # "annotation":Ljava/lang/String;
    .end local v66    # "pid":I
    .restart local v15    # "pid":I
    .local v17, "anrTime":J
    .local v20, "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .restart local v71    # "lastPids":Landroid/util/SparseBooleanArray;
    .restart local v72    # "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v73    # "annotation":Ljava/lang/String;
    .restart local v76    # "isSilentAnr":Z
    goto :goto_865

    .end local v15    # "pid":I
    .end local v20    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .end local v71    # "lastPids":Landroid/util/SparseBooleanArray;
    .end local v72    # "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v73    # "annotation":Ljava/lang/String;
    .end local v76    # "isSilentAnr":Z
    .local v2, "anrTime":J
    .restart local v4    # "lastPids":Landroid/util/SparseBooleanArray;
    .restart local v5    # "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v6    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .restart local v7    # "annotation":Ljava/lang/String;
    .local v17, "isSilentAnr":Z
    .restart local v66    # "pid":I
    :catchall_83e
    move-exception v0

    move-object/from16 v71, v4

    move-object/from16 v72, v5

    move-object/from16 v20, v6

    move-object/from16 v73, v7

    move/from16 v76, v17

    move/from16 v15, v66

    move/from16 v6, p5

    move/from16 v7, p9

    move-wide/from16 v17, v2

    .end local v2    # "anrTime":J
    .end local v4    # "lastPids":Landroid/util/SparseBooleanArray;
    .end local v5    # "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v6    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .end local v7    # "annotation":Ljava/lang/String;
    .end local v66    # "pid":I
    .restart local v15    # "pid":I
    .local v17, "anrTime":J
    .restart local v20    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .restart local v71    # "lastPids":Landroid/util/SparseBooleanArray;
    .restart local v72    # "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v73    # "annotation":Ljava/lang/String;
    .restart local v76    # "isSilentAnr":Z
    goto :goto_865

    .end local v15    # "pid":I
    .end local v17    # "anrTime":J
    .end local v20    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .end local v71    # "lastPids":Landroid/util/SparseBooleanArray;
    .end local v72    # "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v73    # "annotation":Ljava/lang/String;
    .end local v76    # "isSilentAnr":Z
    .restart local v2    # "anrTime":J
    .restart local v4    # "lastPids":Landroid/util/SparseBooleanArray;
    .restart local v5    # "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v6    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .restart local v7    # "annotation":Ljava/lang/String;
    .local v14, "isSilentAnr":Z
    .restart local v66    # "pid":I
    :catchall_852
    move-exception v0

    move-wide/from16 v17, v2

    move-object/from16 v71, v4

    move-object/from16 v72, v5

    move-object/from16 v20, v6

    move-object/from16 v73, v7

    move/from16 v76, v14

    move/from16 v15, v66

    move/from16 v6, p5

    move/from16 v7, p9

    .end local v2    # "anrTime":J
    .end local v4    # "lastPids":Landroid/util/SparseBooleanArray;
    .end local v5    # "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v6    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .end local v7    # "annotation":Ljava/lang/String;
    .end local v14    # "isSilentAnr":Z
    .end local v66    # "pid":I
    .restart local v15    # "pid":I
    .restart local v17    # "anrTime":J
    .restart local v20    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .restart local v71    # "lastPids":Landroid/util/SparseBooleanArray;
    .restart local v72    # "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v73    # "annotation":Ljava/lang/String;
    .restart local v76    # "isSilentAnr":Z
    :goto_865
    :try_start_865
    monitor-exit v9
    :try_end_866
    .catchall {:try_start_865 .. :try_end_866} :catchall_86e

    :try_start_866
    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    .end local v16    # "volatileDropboxEntriyStates":Lcom/android/server/am/ActivityManagerService$VolatileDropboxEntryStates;
    .end local v17    # "anrTime":J
    .end local v20    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .end local v65    # "updateCpuStatsNowFirstCall":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    .end local v71    # "lastPids":Landroid/util/SparseBooleanArray;
    .end local v72    # "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v73    # "annotation":Ljava/lang/String;
    .end local v76    # "isSilentAnr":Z
    .end local p0    # "this":Lcom/android/server/am/ProcessErrorStateRecord;
    .end local p1    # "activityShortComponentName":Ljava/lang/String;
    .end local p2    # "aInfo":Landroid/content/pm/ApplicationInfo;
    .end local p3    # "parentShortComponentName":Ljava/lang/String;
    .end local p4    # "parentProcess":Lcom/android/server/wm/WindowProcessController;
    .end local p5    # "aboveSystem":Z
    .end local p6    # "timeoutRecord":Lcom/android/internal/os/TimeoutRecord;
    .end local p7    # "auxiliaryTaskExecutor":Ljava/util/concurrent/ExecutorService;
    .end local p8    # "onlyDumpSelf":Z
    .end local p9    # "isContinuousAnr":Z
    .end local p10    # "firstPidFilePromise":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/io/File;>;"
    throw v0
    :try_end_86a
    .catchall {:try_start_866 .. :try_end_86a} :catchall_86a

    .line 449
    .end local v15    # "pid":I
    .restart local v16    # "volatileDropboxEntriyStates":Lcom/android/server/am/ActivityManagerService$VolatileDropboxEntryStates;
    .restart local v17    # "anrTime":J
    .restart local v20    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .restart local v65    # "updateCpuStatsNowFirstCall":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    .restart local v71    # "lastPids":Landroid/util/SparseBooleanArray;
    .restart local v72    # "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v73    # "annotation":Ljava/lang/String;
    .restart local v76    # "isSilentAnr":Z
    .restart local p0    # "this":Lcom/android/server/am/ProcessErrorStateRecord;
    .restart local p1    # "activityShortComponentName":Ljava/lang/String;
    .restart local p2    # "aInfo":Landroid/content/pm/ApplicationInfo;
    .restart local p3    # "parentShortComponentName":Ljava/lang/String;
    .restart local p4    # "parentProcess":Lcom/android/server/wm/WindowProcessController;
    .restart local p5    # "aboveSystem":Z
    .restart local p6    # "timeoutRecord":Lcom/android/internal/os/TimeoutRecord;
    .restart local p7    # "auxiliaryTaskExecutor":Ljava/util/concurrent/ExecutorService;
    .restart local p8    # "onlyDumpSelf":Z
    .restart local p9    # "isContinuousAnr":Z
    .restart local p10    # "firstPidFilePromise":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/io/File;>;"
    :catchall_86a
    move-exception v0

    move-object/from16 v36, v16

    goto :goto_883

    .line 376
    .restart local v15    # "pid":I
    :catchall_86e
    move-exception v0

    goto :goto_865

    .line 449
    .end local v15    # "pid":I
    .end local v17    # "anrTime":J
    .end local v20    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .end local v71    # "lastPids":Landroid/util/SparseBooleanArray;
    .end local v72    # "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v73    # "annotation":Ljava/lang/String;
    .end local v76    # "isSilentAnr":Z
    .restart local v2    # "anrTime":J
    .restart local v4    # "lastPids":Landroid/util/SparseBooleanArray;
    .restart local v5    # "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v6    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .restart local v7    # "annotation":Ljava/lang/String;
    .restart local v14    # "isSilentAnr":Z
    :catchall_870
    move-exception v0

    move-wide/from16 v17, v2

    move-object/from16 v71, v4

    move-object/from16 v72, v5

    move-object/from16 v20, v6

    move-object/from16 v73, v7

    move/from16 v76, v14

    move/from16 v6, p5

    move/from16 v7, p9

    move-object/from16 v36, v16

    .end local v2    # "anrTime":J
    .end local v4    # "lastPids":Landroid/util/SparseBooleanArray;
    .end local v5    # "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v6    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .end local v7    # "annotation":Ljava/lang/String;
    .end local v14    # "isSilentAnr":Z
    .end local v16    # "volatileDropboxEntriyStates":Lcom/android/server/am/ActivityManagerService$VolatileDropboxEntryStates;
    .restart local v17    # "anrTime":J
    .restart local v20    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .restart local v36    # "volatileDropboxEntriyStates":Lcom/android/server/am/ActivityManagerService$VolatileDropboxEntryStates;
    .restart local v71    # "lastPids":Landroid/util/SparseBooleanArray;
    .restart local v72    # "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v73    # "annotation":Ljava/lang/String;
    .restart local v76    # "isSilentAnr":Z
    :goto_883
    :try_start_883
    monitor-exit v1
    :try_end_884
    .catchall {:try_start_883 .. :try_end_884} :catchall_888

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v0

    :catchall_888
    move-exception v0

    goto :goto_883
.end method

.method dump(Ljava/io/PrintWriter;Ljava/lang/String;J)V
    .registers 8
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "prefix"    # Ljava/lang/String;
    .param p3, "nowUptime"    # J

    .line 827
    iget-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForProcLockedSection()V

    monitor-enter v0

    .line 828
    :try_start_6
    iget-boolean v1, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mCrashing:Z

    if-nez v1, :cond_26

    iget-object v1, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mDialogController:Lcom/android/server/am/ErrorDialogController;

    invoke-virtual {v1}, Lcom/android/server/am/ErrorDialogController;->hasCrashDialogs()Z

    move-result v1

    if-nez v1, :cond_26

    iget-boolean v1, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mNotResponding:Z

    if-nez v1, :cond_26

    iget-object v1, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mDialogController:Lcom/android/server/am/ErrorDialogController;

    .line 829
    invoke-virtual {v1}, Lcom/android/server/am/ErrorDialogController;->hasAnrDialogs()Z

    move-result v1

    if-nez v1, :cond_22

    iget-boolean v1, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mBad:Z

    if-eqz v1, :cond_b4

    :cond_22
    goto :goto_26

    .line 844
    :catchall_23
    move-exception v1

    goto/16 :goto_b9

    .line 830
    :cond_26
    :goto_26
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 831
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " mCrashing="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mCrashing:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 832
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mDialogController:Lcom/android/server/am/ErrorDialogController;

    invoke-virtual {v2}, Lcom/android/server/am/ErrorDialogController;->getCrashDialogs()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 833
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " mNotResponding="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mNotResponding:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 834
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mDialogController:Lcom/android/server/am/ErrorDialogController;

    invoke-virtual {v2}, Lcom/android/server/am/ErrorDialogController;->getAnrDialogs()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 835
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " bad="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mBad:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 838
    iget-object v1, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mErrorReportReceiver:Landroid/content/ComponentName;

    if-eqz v1, :cond_b1

    .line 839
    const-string v1, " errorReportReceiver="

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 840
    iget-object v1, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mErrorReportReceiver:Landroid/content/ComponentName;

    invoke-virtual {v1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 842
    :cond_b1
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 844
    :cond_b4
    monitor-exit v0
    :try_end_b5
    .catchall {:try_start_6 .. :try_end_b5} :catchall_23

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    .line 845
    return-void

    .line 844
    :goto_b9
    :try_start_b9
    monitor-exit v0
    :try_end_ba
    .catchall {:try_start_b9 .. :try_end_ba} :catchall_23

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    throw v1
.end method

.method getAnrAnnotation()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 222
    iget-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mAnrAnnotation:Ljava/lang/String;

    return-object v0
.end method

.method getAnrData()Lcom/android/server/am/AppNotRespondingDialog$Data;
    .registers 2
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        anyOf = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 262
    iget-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mAnrData:Lcom/android/server/am/AppNotRespondingDialog$Data;

    return-object v0
.end method

.method getCrashHandler()Ljava/lang/Runnable;
    .registers 2
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        anyOf = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 202
    iget-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mCrashHandler:Ljava/lang/Runnable;

    return-object v0
.end method

.method getCrashingReport()Landroid/app/ActivityManager$ProcessErrorStateInfo;
    .registers 2
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        anyOf = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 212
    iget-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mCrashingReport:Landroid/app/ActivityManager$ProcessErrorStateInfo;

    return-object v0
.end method

.method getDialogController()Lcom/android/server/am/ErrorDialogController;
    .registers 2
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        anyOf = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 252
    iget-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mDialogController:Lcom/android/server/am/ErrorDialogController;

    return-object v0
.end method

.method getErrorReportReceiver()Landroid/content/ComponentName;
    .registers 2
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        anyOf = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 242
    iget-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mErrorReportReceiver:Landroid/content/ComponentName;

    return-object v0
.end method

.method getNotRespondingReport()Landroid/app/ActivityManager$ProcessErrorStateInfo;
    .registers 2
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        anyOf = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 232
    iget-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mNotRespondingReport:Landroid/app/ActivityManager$ProcessErrorStateInfo;

    return-object v0
.end method

.method isBad()Z
    .registers 2
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        anyOf = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 160
    iget-boolean v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mBad:Z

    return v0
.end method

.method isCrashing()Z
    .registers 2
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        anyOf = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 170
    iget-boolean v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mCrashing:Z

    return v0
.end method

.method isForceCrashReport()Z
    .registers 2
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        anyOf = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 181
    iget-boolean v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mForceCrashReport:Z

    return v0
.end method

.method isMonitorCpuUsage()Z
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 814
    iget-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mAppProfiler:Lcom/android/server/am/AppProfiler;

    const/4 v0, 0x1

    return v0
.end method

.method isNotResponding()Z
    .registers 2
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        anyOf = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 191
    iget-boolean v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mNotResponding:Z

    return v0
.end method

.method isSilentAnr()Z
    .registers 2
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 808
    invoke-direct {p0}, Lcom/android/server/am/ProcessErrorStateRecord;->getShowBackground()Z

    move-result v0

    if-nez v0, :cond_e

    invoke-direct {p0}, Lcom/android/server/am/ProcessErrorStateRecord;->isInterestingForBackgroundTraces()Z

    move-result v0

    if-nez v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method onCleanupApplicationRecordLSP()V
    .registers 2
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 820
    invoke-virtual {p0}, Lcom/android/server/am/ProcessErrorStateRecord;->getDialogController()Lcom/android/server/am/ErrorDialogController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/am/ErrorDialogController;->clearAllErrorDialogs()V

    .line 822
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/server/am/ProcessErrorStateRecord;->setCrashing(Z)V

    .line 823
    invoke-virtual {p0, v0}, Lcom/android/server/am/ProcessErrorStateRecord;->setNotResponding(Z)V

    .line 824
    return-void
.end method

.method setAnrAnnotation(Ljava/lang/String;)V
    .registers 2
    .param p1, "anrAnnotation"    # Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 227
    iput-object p1, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mAnrAnnotation:Ljava/lang/String;

    .line 228
    return-void
.end method

.method setAnrData(Lcom/android/server/am/AppNotRespondingDialog$Data;)V
    .registers 2
    .param p1, "data"    # Lcom/android/server/am/AppNotRespondingDialog$Data;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 257
    iput-object p1, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mAnrData:Lcom/android/server/am/AppNotRespondingDialog$Data;

    .line 258
    return-void
.end method

.method setBad(Z)V
    .registers 2
    .param p1, "bad"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 165
    iput-boolean p1, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mBad:Z

    .line 166
    return-void
.end method

.method setCrashHandler(Ljava/lang/Runnable;)V
    .registers 2
    .param p1, "crashHandler"    # Ljava/lang/Runnable;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 207
    iput-object p1, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mCrashHandler:Ljava/lang/Runnable;

    .line 208
    return-void
.end method

.method setCrashing(Z)V
    .registers 3
    .param p1, "crashing"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 175
    iput-boolean p1, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mCrashing:Z

    .line 176
    iget-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->getWindowProcessController()Lcom/android/server/wm/WindowProcessController;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/server/wm/WindowProcessController;->setCrashing(Z)V

    .line 177
    return-void
.end method

.method setCrashingReport(Landroid/app/ActivityManager$ProcessErrorStateInfo;)V
    .registers 2
    .param p1, "crashingReport"    # Landroid/app/ActivityManager$ProcessErrorStateInfo;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 217
    iput-object p1, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mCrashingReport:Landroid/app/ActivityManager$ProcessErrorStateInfo;

    .line 218
    return-void
.end method

.method setErrorReportReceiver(Landroid/content/ComponentName;)V
    .registers 2
    .param p1, "errorReportReceiver"    # Landroid/content/ComponentName;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 247
    iput-object p1, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mErrorReportReceiver:Landroid/content/ComponentName;

    .line 248
    return-void
.end method

.method setForceCrashReport(Z)V
    .registers 2
    .param p1, "forceCrashReport"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 186
    iput-boolean p1, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mForceCrashReport:Z

    .line 187
    return-void
.end method

.method setNotResponding(Z)V
    .registers 3
    .param p1, "notResponding"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 196
    iput-boolean p1, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mNotResponding:Z

    .line 197
    iget-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->getWindowProcessController()Lcom/android/server/wm/WindowProcessController;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/server/wm/WindowProcessController;->setNotResponding(Z)V

    .line 198
    return-void
.end method

.method setNotRespondingReport(Landroid/app/ActivityManager$ProcessErrorStateInfo;)V
    .registers 2
    .param p1, "notRespondingReport"    # Landroid/app/ActivityManager$ProcessErrorStateInfo;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 237
    iput-object p1, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mNotRespondingReport:Landroid/app/ActivityManager$ProcessErrorStateInfo;

    .line 238
    return-void
.end method

.method skipAnrLocked(Ljava/lang/String;)Z
    .registers 7
    .param p1, "annotation"    # Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 275
    iget-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mAtmInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerInternal;->isShuttingDown()Z

    move-result v0

    const/4 v1, 0x1

    const-string v2, " "

    const-string v3, "ActivityManager"

    if-eqz v0, :cond_2a

    .line 276
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "During shutdown skipping ANR: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 277
    return v1

    .line 278
    :cond_2a
    invoke-virtual {p0}, Lcom/android/server/am/ProcessErrorStateRecord;->isNotResponding()Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 279
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Skipping duplicate ANR: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 280
    return v1

    .line 281
    :cond_4b
    invoke-virtual {p0}, Lcom/android/server/am/ProcessErrorStateRecord;->isCrashing()Z

    move-result v0

    if-eqz v0, :cond_6c

    .line 282
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Crashing app skipping ANR: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 283
    return v1

    .line 284
    :cond_6c
    iget-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->isKilledByAm()Z

    move-result v0

    if-eqz v0, :cond_8f

    .line 285
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "App already killed by AM skipping ANR: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 286
    return v1

    .line 287
    :cond_8f
    iget-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->isKilled()Z

    move-result v0

    if-eqz v0, :cond_b2

    .line 288
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Skipping died app ANR: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 289
    return v1

    .line 290
    :cond_b2
    iget-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v0

    if-nez v0, :cond_d5

    .line 291
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Skipping restarting app ANR: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 292
    return v1

    .line 294
    :cond_d5
    const/4 v0, 0x0

    return v0
.end method

.method startAppProblemLSP()V
    .registers 8
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 740
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mErrorReportReceiver:Landroid/content/ComponentName;

    .line 742
    iget-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mUserController:Lcom/android/server/am/UserController;

    invoke-virtual {v0}, Lcom/android/server/am/UserController;->getCurrentProfileIds()[I

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_d
    if-ge v2, v1, :cond_30

    aget v3, v0, v2

    .line 743
    .local v3, "userId":I
    iget-object v4, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget v4, v4, Lcom/android/server/am/ProcessRecord;->userId:I

    if-ne v4, v3, :cond_2d

    .line 744
    iget-object v4, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v4, v4, Lcom/android/server/am/ActivityManagerService;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v5, v5, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget-object v5, v5, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iget-object v6, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    iget-object v6, v6, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget v6, v6, Landroid/content/pm/ApplicationInfo;->flags:I

    invoke-static {v4, v5, v6}, Landroid/app/ApplicationErrorReport;->getErrorReportReceiver(Landroid/content/Context;Ljava/lang/String;I)Landroid/content/ComponentName;

    move-result-object v4

    iput-object v4, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mErrorReportReceiver:Landroid/content/ComponentName;

    .line 742
    .end local v3    # "userId":I
    :cond_2d
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    .line 748
    :cond_30
    iget-object v0, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v0}, Lcom/android/server/am/ActivityManagerService;->getBroadcastQueue()Lcom/android/server/am/BroadcastQueue;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v0, v1}, Lcom/android/server/am/BroadcastQueue;->onApplicationProblemLocked(Lcom/android/server/am/ProcessRecord;)V

    .line 749
    return-void
.end method
