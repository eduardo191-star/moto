.class Lcom/android/server/am/BroadcastProcessQueue;
.super Ljava/lang/Object;
.source "BroadcastProcessQueue.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/am/BroadcastProcessQueue$BroadcastRecordConsumer;,
        Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;,
        Lcom/android/server/am/BroadcastProcessQueue$BroadcastPredicate;,
        Lcom/android/server/am/BroadcastProcessQueue$Reason;
    }
.end annotation


# static fields
.field static final REASON_BLOCKED:I = 0x4

.field static final REASON_CACHED:I = 0x1

.field static final REASON_CACHED_INFINITE_DEFER:I = 0x8

.field static final REASON_CONTAINS_ALARM:I = 0xc

.field static final REASON_CONTAINS_FOREGROUND:I = 0xa

.field static final REASON_CONTAINS_INSTRUMENTED:I = 0x10

.field static final REASON_CONTAINS_INTERACTIVE:I = 0xe

.field static final REASON_CONTAINS_MANIFEST:I = 0x11

.field static final REASON_CONTAINS_ORDERED:I = 0xb

.field static final REASON_CONTAINS_PRIORITIZED:I = 0xd

.field static final REASON_CONTAINS_RESULT_TO:I = 0xf

.field static final REASON_CORE_UID:I = 0x13

.field static final REASON_EMPTY:I = 0x0

.field static final REASON_FORCE_DELAYED:I = 0x7

.field static final REASON_FOREGROUND:I = 0x12

.field static final REASON_INSTRUMENTED:I = 0x5

.field static final REASON_MAX_PENDING:I = 0x3

.field static final REASON_NORMAL:I = 0x2

.field static final REASON_PERSISTENT:I = 0x6

.field static final REASON_TOP_PROCESS:I = 0x14

.field static final VERBOSE:Z = false


# instance fields
.field app:Lcom/android/server/am/ProcessRecord;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field final constants:Lcom/android/server/am/BroadcastConstants;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field lastCpuDelayTime:J

.field lastProcessState:I

.field private mActive:Lcom/android/server/am/BroadcastRecord;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private mActiveAssumedDeliveryCountSinceIdle:I

.field private mActiveCountConsecutiveNormal:I

.field private mActiveCountConsecutiveUrgent:I

.field private mActiveCountSinceIdle:I

.field private mActiveFirstLaunch:Z

.field private mActiveIndex:I

.field private mActiveReEnqueued:Z

.field private mActiveViaColdStart:Z

.field private mActiveWasStopped:Z

.field private mCachedToShortString:Ljava/lang/String;

.field private mCachedToString:Ljava/lang/String;

.field private mCountAlarm:I

.field private mCountDeferred:I

.field private mCountEnqueued:I

.field private mCountForeground:I

.field private mCountForegroundDeferred:I

.field private mCountInstrumented:I

.field private mCountInteractive:I

.field private mCountManifest:I

.field private mCountOrdered:I

.field private mCountPrioritizeEarliestRequests:I

.field private mCountPrioritized:I

.field private mCountPrioritizedDeferred:I

.field private mCountResultTo:I

.field private mForcedDelayedDurationMs:J

.field private mLastDeferredStates:Z

.field private final mOutgoingBroadcasts:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/server/am/BroadcastRecord;",
            ">;"
        }
    .end annotation
.end field

.field private final mPending:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lcom/android/internal/os/SomeArgs;",
            ">;"
        }
    .end annotation
.end field

.field private final mPendingOffload:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lcom/android/internal/os/SomeArgs;",
            ">;"
        }
    .end annotation
.end field

.field private final mPendingUrgent:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lcom/android/internal/os/SomeArgs;",
            ">;"
        }
    .end annotation
.end field

.field private mProcessFreezable:Z

.field private mProcessInstrumented:Z

.field private mProcessPersistent:Z

.field private mRunnableAt:J

.field private mRunnableAtInvalidated:Z

.field private mRunnableAtReason:I

.field private mTimeoutScheduled:Z

.field private mUidForeground:Z

.field final processName:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field processNameNext:Lcom/android/server/am/BroadcastProcessQueue;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field runnableAtNext:Lcom/android/server/am/BroadcastProcessQueue;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field runnableAtPrev:Lcom/android/server/am/BroadcastProcessQueue;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field runningOomAdjusted:Z

.field runningTraceTrackName:Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field final uid:I


# direct methods
.method public static synthetic $r8$lambda$7LuENv9AvlpyJsICrtISXBsS3_E(Lcom/android/server/am/BroadcastRecord;I)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/am/BroadcastProcessQueue;->lambda$clearDeferredStates$2(Lcom/android/server/am/BroadcastRecord;I)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$7jvfHufVyE3JdVe4Li1zoeZOhgw(Lcom/android/server/am/BroadcastRecord;I)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/am/BroadcastProcessQueue;->lambda$updateDeferredStates$0(Lcom/android/server/am/BroadcastRecord;I)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$uTkPoca9PFx_MiK361g77-Nbtxk(Lcom/android/server/am/BroadcastRecord;I)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/am/BroadcastProcessQueue;->lambda$updateDeferredStates$1(Lcom/android/server/am/BroadcastRecord;I)Z

    move-result p0

    return p0
.end method

.method public constructor <init>(Lcom/android/server/am/BroadcastConstants;Ljava/lang/String;I)V
    .registers 6
    .param p1, "constants"    # Lcom/android/server/am/BroadcastConstants;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "processName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "uid"    # I

    .line 249
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 128
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPending:Ljava/util/ArrayDeque;

    .line 135
    new-instance v0, Ljava/util/ArrayDeque;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/ArrayDeque;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPendingUrgent:Ljava/util/ArrayDeque;

    .line 142
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0, v1}, Ljava/util/ArrayDeque;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPendingOffload:Ljava/util/ArrayDeque;

    .line 220
    const-wide v0, 0x7fffffffffffffffL

    iput-wide v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAt:J

    .line 221
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtReason:I

    .line 246
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mOutgoingBroadcasts:Ljava/util/ArrayList;

    .line 250
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Lcom/android/server/am/BroadcastConstants;

    iput-object p1, p0, Lcom/android/server/am/BroadcastProcessQueue;->constants:Lcom/android/server/am/BroadcastConstants;

    .line 251
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p2

    check-cast v0, Ljava/lang/String;

    iput-object p2, p0, Lcom/android/server/am/BroadcastProcessQueue;->processName:Ljava/lang/String;

    .line 252
    iput p3, p0, Lcom/android/server/am/BroadcastProcessQueue;->uid:I

    .line 253
    return-void
.end method

.method private assertHealthLocked(Ljava/util/ArrayDeque;)V
    .registers 10
    .param p1    # Ljava/util/ArrayDeque;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayDeque<",
            "Lcom/android/internal/os/SomeArgs;",
            ">;)V"
        }
    .end annotation

    .line 1371
    .local p1, "queue":Ljava/util/ArrayDeque;, "Ljava/util/ArrayDeque<Lcom/android/internal/os/SomeArgs;>;"
    invoke-virtual {p1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 1373
    :cond_7
    invoke-virtual {p1}, Ljava/util/ArrayDeque;->descendingIterator()Ljava/util/Iterator;

    move-result-object v0

    .line 1374
    .local v0, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/android/internal/os/SomeArgs;>;"
    :cond_b
    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_46

    .line 1375
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/os/SomeArgs;

    .line 1376
    .local v1, "args":Lcom/android/internal/os/SomeArgs;
    iget-object v2, v1, Lcom/android/internal/os/SomeArgs;->arg1:Ljava/lang/Object;

    check-cast v2, Lcom/android/server/am/BroadcastRecord;

    .line 1377
    .local v2, "record":Lcom/android/server/am/BroadcastRecord;
    iget v3, v1, Lcom/android/internal/os/SomeArgs;->argi1:I

    .line 1379
    .local v3, "recordIndex":I
    invoke-virtual {v2, v3}, Lcom/android/server/am/BroadcastRecord;->getDeliveryState(I)I

    move-result v4

    invoke-static {v4}, Lcom/android/server/am/BroadcastRecord;->isDeliveryStateTerminal(I)Z

    move-result v4

    if-nez v4, :cond_b

    .line 1380
    invoke-virtual {v2}, Lcom/android/server/am/BroadcastRecord;->isDeferUntilActive()Z

    move-result v4

    if-eqz v4, :cond_2e

    .line 1381
    goto :goto_b

    .line 1384
    :cond_2e
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iget-wide v6, v2, Lcom/android/server/am/BroadcastRecord;->enqueueTime:J

    sub-long/2addr v4, v6

    .line 1385
    .local v4, "waitingTime":J
    const-wide/32 v6, 0x927c0

    cmp-long v6, v4, v6

    if-gez v6, :cond_3e

    const/4 v6, 0x1

    goto :goto_3f

    :cond_3e
    const/4 v6, 0x0

    :goto_3f
    const-string/jumbo v7, "waitingTime"

    invoke-static {v6, v7}, Lcom/android/internal/util/Preconditions;->checkState(ZLjava/lang/String;)V

    .line 1387
    .end local v1    # "args":Lcom/android/internal/os/SomeArgs;
    .end local v2    # "record":Lcom/android/server/am/BroadcastRecord;
    .end local v3    # "recordIndex":I
    .end local v4    # "waitingTime":J
    goto :goto_b

    .line 1388
    :cond_46
    return-void
.end method

.method private dumpBroadcastCounts(Landroid/util/IndentingPrintWriter;)V
    .registers 3
    .param p1, "pw"    # Landroid/util/IndentingPrintWriter;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Ldalvik/annotation/optimization/NeverCompile;
    .end annotation

    .line 1568
    const-string v0, "e:"

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountEnqueued:I

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(I)V

    .line 1569
    const-string v0, " d:"

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountDeferred:I

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(I)V

    .line 1570
    const-string v0, " f:"

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountForeground:I

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(I)V

    .line 1571
    const-string v0, " fd:"

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountForegroundDeferred:I

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(I)V

    .line 1572
    const-string v0, " o:"

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountOrdered:I

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(I)V

    .line 1573
    const-string v0, " a:"

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountAlarm:I

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(I)V

    .line 1574
    const-string v0, " p:"

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountPrioritized:I

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(I)V

    .line 1575
    const-string v0, " pd:"

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountPrioritizedDeferred:I

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(I)V

    .line 1576
    const-string v0, " int:"

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountInteractive:I

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(I)V

    .line 1577
    const-string v0, " rt:"

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountResultTo:I

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(I)V

    .line 1578
    const-string v0, " ins:"

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountInstrumented:I

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(I)V

    .line 1579
    const-string v0, " m:"

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountManifest:I

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(I)V

    .line 1581
    const-string v0, " csi:"

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveCountSinceIdle:I

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(I)V

    .line 1582
    const-string v0, " adcsi:"

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveAssumedDeliveryCountSinceIdle:I

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(I)V

    .line 1583
    const-string v0, " ccu:"

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveCountConsecutiveUrgent:I

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(I)V

    .line 1584
    const-string v0, " ccn:"

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveCountConsecutiveNormal:I

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(I)V

    .line 1585
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->println()V

    .line 1586
    return-void
.end method

.method private dumpOutgoingRecord(JLandroid/util/IndentingPrintWriter;Lcom/android/server/am/BroadcastRecord;)V
    .registers 7
    .param p1, "now"    # J
    .param p3, "pw"    # Landroid/util/IndentingPrintWriter;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "record"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Ldalvik/annotation/optimization/NeverCompile;
    .end annotation

    .line 1591
    const-string v0, "OUTGOING "

    invoke-virtual {p3, v0}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 1592
    iget-wide v0, p4, Lcom/android/server/am/BroadcastRecord;->enqueueTime:J

    invoke-static {v0, v1, p1, p2, p3}, Landroid/util/TimeUtils;->formatDuration(JJLjava/io/PrintWriter;)V

    .line 1593
    const/16 v0, 0x20

    invoke-virtual {p3, v0}, Landroid/util/IndentingPrintWriter;->print(C)V

    .line 1594
    invoke-virtual {p4}, Lcom/android/server/am/BroadcastRecord;->toShortString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 1595
    return-void
.end method

.method private dumpProcessState(Landroid/util/IndentingPrintWriter;)V
    .registers 5
    .param p1, "pw"    # Landroid/util/IndentingPrintWriter;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Ldalvik/annotation/optimization/NeverCompile;
    .end annotation

    .line 1539
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1540
    .local v0, "sb":Ljava/lang/StringBuilder;
    iget-boolean v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mUidForeground:Z

    if-eqz v1, :cond_e

    .line 1541
    const-string v1, "FG"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1543
    :cond_e
    iget-boolean v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mProcessFreezable:Z

    const-string/jumbo v2, "|"

    if-eqz v1, :cond_23

    .line 1544
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_1e

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1545
    :cond_1e
    const-string v1, "FRZ"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1547
    :cond_23
    iget-boolean v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mProcessInstrumented:Z

    if-eqz v1, :cond_35

    .line 1548
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_30

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1549
    :cond_30
    const-string v1, "INSTR"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1551
    :cond_35
    iget-boolean v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mProcessPersistent:Z

    if-eqz v1, :cond_47

    .line 1552
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_42

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1553
    :cond_42
    const-string v1, "PER"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1555
    :cond_47
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_56

    .line 1556
    const-string/jumbo v1, "state:"

    invoke-virtual {p1, v1}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/Object;)V

    .line 1558
    :cond_56
    iget-boolean v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->runningOomAdjusted:Z

    if-eqz v1, :cond_65

    .line 1559
    const-string/jumbo v1, "runningOomAdjusted:"

    invoke-virtual {p1, v1}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->runningOomAdjusted:Z

    invoke-virtual {p1, v1}, Landroid/util/IndentingPrintWriter;->println(Z)V

    .line 1561
    :cond_65
    iget-boolean v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveReEnqueued:Z

    if-eqz v1, :cond_73

    .line 1562
    const-string v1, "activeReEnqueued:"

    invoke-virtual {p1, v1}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveReEnqueued:Z

    invoke-virtual {p1, v1}, Landroid/util/IndentingPrintWriter;->println(Z)V

    .line 1564
    :cond_73
    return-void
.end method

.method private dumpRecord(Ljava/lang/String;JLandroid/util/IndentingPrintWriter;Lcom/android/server/am/BroadcastRecord;I)V
    .registers 11
    .param p1, "flavor"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "now"    # J
    .param p4, "pw"    # Landroid/util/IndentingPrintWriter;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5, "record"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p6, "recordIndex"    # I
    .annotation build Ldalvik/annotation/optimization/NeverCompile;
    .end annotation

    .line 1600
    iget-wide v0, p5, Lcom/android/server/am/BroadcastRecord;->enqueueTime:J

    invoke-static {v0, v1, p2, p3, p4}, Landroid/util/TimeUtils;->formatDuration(JJLjava/io/PrintWriter;)V

    .line 1601
    const/16 v0, 0x20

    invoke-virtual {p4, v0}, Landroid/util/IndentingPrintWriter;->print(C)V

    .line 1602
    invoke-virtual {p5}, Lcom/android/server/am/BroadcastRecord;->toShortString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p4, v1}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 1603
    const-string v1, "    "

    invoke-virtual {p4, v1}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 1604
    iget-object v1, p5, Lcom/android/server/am/BroadcastRecord;->delivery:[I

    aget v1, v1, p6

    .line 1605
    .local v1, "deliveryState":I
    invoke-static {v1}, Lcom/android/server/am/BroadcastRecord;->deliveryStateToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p4, v2}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 1606
    const/4 v2, 0x4

    if-ne v1, v2, :cond_30

    .line 1607
    const-string v2, " at "

    invoke-virtual {p4, v2}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 1608
    iget-object v2, p5, Lcom/android/server/am/BroadcastRecord;->scheduledTime:[J

    aget-wide v2, v2, p6

    invoke-static {v2, v3, p2, p3, p4}, Landroid/util/TimeUtils;->formatDuration(JJLjava/io/PrintWriter;)V

    .line 1610
    :cond_30
    if-eqz p1, :cond_38

    .line 1611
    invoke-virtual {p4, v0}, Landroid/util/IndentingPrintWriter;->print(C)V

    .line 1612
    invoke-virtual {p4, p1}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 1614
    :cond_38
    iget-object v0, p5, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v0, p6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 1615
    .local v0, "receiver":Ljava/lang/Object;
    instance-of v2, v0, Lcom/android/server/am/BroadcastFilter;

    if-eqz v2, :cond_56

    .line 1616
    move-object v2, v0

    check-cast v2, Lcom/android/server/am/BroadcastFilter;

    .line 1617
    .local v2, "filter":Lcom/android/server/am/BroadcastFilter;
    const-string v3, " for registered "

    invoke-virtual {p4, v3}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 1618
    invoke-static {v2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p4, v3}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 1619
    .end local v2    # "filter":Lcom/android/server/am/BroadcastFilter;
    goto :goto_65

    .line 1620
    :cond_56
    move-object v2, v0

    check-cast v2, Landroid/content/pm/ResolveInfo;

    .line 1621
    .local v2, "info":Landroid/content/pm/ResolveInfo;
    const-string v3, " for manifest "

    invoke-virtual {p4, v3}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 1622
    iget-object v3, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-virtual {p4, v3}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 1624
    .end local v2    # "info":Landroid/content/pm/ResolveInfo;
    :goto_65
    invoke-virtual {p4}, Landroid/util/IndentingPrintWriter;->println()V

    .line 1625
    iget-object v2, p5, Lcom/android/server/am/BroadcastRecord;->blockedUntilBeyondCount:[I

    aget v2, v2, p6

    .line 1626
    .local v2, "blockedUntilBeyondCount":I
    const/4 v3, -0x1

    if-eq v2, v3, :cond_8f

    .line 1627
    const-string v3, "    blocked until "

    invoke-virtual {p4, v3}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 1628
    invoke-virtual {p4, v2}, Landroid/util/IndentingPrintWriter;->print(I)V

    .line 1629
    const-string v3, ", currently at "

    invoke-virtual {p4, v3}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 1630
    iget v3, p5, Lcom/android/server/am/BroadcastRecord;->beyondCount:I

    invoke-virtual {p4, v3}, Landroid/util/IndentingPrintWriter;->print(I)V

    .line 1631
    const-string v3, " of "

    invoke-virtual {p4, v3}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 1632
    iget-object v3, p5, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {p4, v3}, Landroid/util/IndentingPrintWriter;->println(I)V

    .line 1634
    :cond_8f
    return-void
.end method

.method private forEachMatchingBroadcastInQueue(Ljava/util/ArrayDeque;Lcom/android/server/am/BroadcastProcessQueue$BroadcastPredicate;Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;Z)Z
    .registers 11
    .param p1    # Ljava/util/ArrayDeque;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "predicate"    # Lcom/android/server/am/BroadcastProcessQueue$BroadcastPredicate;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "consumer"    # Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "andRemove"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayDeque<",
            "Lcom/android/internal/os/SomeArgs;",
            ">;",
            "Lcom/android/server/am/BroadcastProcessQueue$BroadcastPredicate;",
            "Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;",
            "Z)Z"
        }
    .end annotation

    .line 478
    .local p1, "queue":Ljava/util/ArrayDeque;, "Ljava/util/ArrayDeque<Lcom/android/internal/os/SomeArgs;>;"
    const/4 v0, 0x0

    .line 479
    .local v0, "didSomething":Z
    invoke-virtual {p1}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 480
    .local v1, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/android/internal/os/SomeArgs;>;"
    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_31

    .line 481
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/os/SomeArgs;

    .line 482
    .local v2, "args":Lcom/android/internal/os/SomeArgs;
    iget-object v3, v2, Lcom/android/internal/os/SomeArgs;->arg1:Ljava/lang/Object;

    check-cast v3, Lcom/android/server/am/BroadcastRecord;

    .line 483
    .local v3, "record":Lcom/android/server/am/BroadcastRecord;
    iget v4, v2, Lcom/android/internal/os/SomeArgs;->argi1:I

    .line 484
    .local v4, "recordIndex":I
    invoke-interface {p2, v3, v4}, Lcom/android/server/am/BroadcastProcessQueue$BroadcastPredicate;->test(Lcom/android/server/am/BroadcastRecord;I)Z

    move-result v5

    if-eqz v5, :cond_30

    .line 485
    invoke-interface {p3, v3, v4}, Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;->accept(Lcom/android/server/am/BroadcastRecord;I)V

    .line 486
    if-eqz p4, :cond_2c

    .line 487
    invoke-virtual {v2}, Lcom/android/internal/os/SomeArgs;->recycle()V

    .line 488
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    .line 489
    invoke-direct {p0, v3, v4}, Lcom/android/server/am/BroadcastProcessQueue;->onBroadcastDequeued(Lcom/android/server/am/BroadcastRecord;I)V

    goto :goto_2f

    .line 493
    :cond_2c
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->invalidateRunnableAt()V

    .line 495
    :goto_2f
    const/4 v0, 0x1

    .line 497
    .end local v2    # "args":Lcom/android/internal/os/SomeArgs;
    .end local v3    # "record":Lcom/android/server/am/BroadcastRecord;
    .end local v4    # "recordIndex":I
    :cond_30
    goto :goto_5

    .line 500
    :cond_31
    return v0
.end method

.method private getQueueForBroadcast(Lcom/android/server/am/BroadcastRecord;)Ljava/util/ArrayDeque;
    .registers 3
    .param p1, "record"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/am/BroadcastRecord;",
            ")",
            "Ljava/util/ArrayDeque<",
            "Lcom/android/internal/os/SomeArgs;",
            ">;"
        }
    .end annotation

    .line 256
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastRecord;->isUrgent()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 257
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPendingUrgent:Ljava/util/ArrayDeque;

    return-object v0

    .line 258
    :cond_9
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastRecord;->isOffload()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 259
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPendingOffload:Ljava/util/ArrayDeque;

    return-object v0

    .line 261
    :cond_12
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPending:Ljava/util/ArrayDeque;

    return-object v0
.end method

.method static insertIntoRunnableList(Lcom/android/server/am/BroadcastProcessQueue;Lcom/android/server/am/BroadcastProcessQueue;)Lcom/android/server/am/BroadcastProcessQueue;
    .registers 8
    .param p0, "head"    # Lcom/android/server/am/BroadcastProcessQueue;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p1, "item"    # Lcom/android/server/am/BroadcastProcessQueue;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1400
    if-nez p0, :cond_3

    .line 1401
    return-object p1

    .line 1403
    :cond_3
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->getRunnableAt()J

    move-result-wide v0

    .line 1404
    .local v0, "itemRunnableAt":J
    move-object v2, p0

    .line 1405
    .local v2, "test":Lcom/android/server/am/BroadcastProcessQueue;
    const/4 v3, 0x0

    .line 1406
    .local v3, "tail":Lcom/android/server/am/BroadcastProcessQueue;
    :goto_9
    if-eqz v2, :cond_33

    .line 1407
    invoke-virtual {v2}, Lcom/android/server/am/BroadcastProcessQueue;->getRunnableAt()J

    move-result-wide v4

    cmp-long v4, v4, v0

    if-lez v4, :cond_2f

    .line 1408
    iput-object v2, p1, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtNext:Lcom/android/server/am/BroadcastProcessQueue;

    .line 1409
    iget-object v4, v2, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtPrev:Lcom/android/server/am/BroadcastProcessQueue;

    iput-object v4, p1, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtPrev:Lcom/android/server/am/BroadcastProcessQueue;

    .line 1410
    iget-object v4, p1, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtNext:Lcom/android/server/am/BroadcastProcessQueue;

    if-eqz v4, :cond_21

    .line 1411
    iget-object v4, p1, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtNext:Lcom/android/server/am/BroadcastProcessQueue;

    iput-object p1, v4, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtPrev:Lcom/android/server/am/BroadcastProcessQueue;

    .line 1413
    :cond_21
    iget-object v4, p1, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtPrev:Lcom/android/server/am/BroadcastProcessQueue;

    if-eqz v4, :cond_29

    .line 1414
    iget-object v4, p1, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtPrev:Lcom/android/server/am/BroadcastProcessQueue;

    iput-object p1, v4, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtNext:Lcom/android/server/am/BroadcastProcessQueue;

    .line 1416
    :cond_29
    if-ne v2, p0, :cond_2d

    move-object v4, p1

    goto :goto_2e

    :cond_2d
    move-object v4, p0

    :goto_2e
    return-object v4

    .line 1418
    :cond_2f
    move-object v3, v2

    .line 1419
    iget-object v2, v2, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtNext:Lcom/android/server/am/BroadcastProcessQueue;

    goto :goto_9

    .line 1421
    :cond_33
    iput-object v3, p1, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtPrev:Lcom/android/server/am/BroadcastProcessQueue;

    .line 1422
    iget-object v4, p1, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtPrev:Lcom/android/server/am/BroadcastProcessQueue;

    iput-object p1, v4, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtNext:Lcom/android/server/am/BroadcastProcessQueue;

    .line 1423
    return-object p0
.end method

.method private isDispatchedInQueue(Ljava/util/ArrayDeque;Landroid/content/Intent;)Z
    .registers 7
    .param p1    # Ljava/util/ArrayDeque;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "intent"    # Landroid/content/Intent;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayDeque<",
            "Lcom/android/internal/os/SomeArgs;",
            ">;",
            "Landroid/content/Intent;",
            ")Z"
        }
    .end annotation

    .line 1065
    .local p1, "queue":Ljava/util/ArrayDeque;, "Ljava/util/ArrayDeque<Lcom/android/internal/os/SomeArgs;>;"
    invoke-virtual {p1}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 1066
    .local v0, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/android/internal/os/SomeArgs;>;"
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_24

    .line 1067
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/os/SomeArgs;

    .line 1068
    .local v1, "args":Lcom/android/internal/os/SomeArgs;
    if-nez v1, :cond_14

    .line 1069
    return v2

    .line 1071
    :cond_14
    iget-object v2, v1, Lcom/android/internal/os/SomeArgs;->arg1:Ljava/lang/Object;

    check-cast v2, Lcom/android/server/am/BroadcastRecord;

    .line 1072
    .local v2, "record":Lcom/android/server/am/BroadcastRecord;
    iget-object v3, v2, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {p2, v3}, Landroid/content/Intent;->filterEquals(Landroid/content/Intent;)Z

    move-result v3

    if-eqz v3, :cond_22

    .line 1073
    const/4 v3, 0x0

    return v3

    .line 1072
    :cond_22
    nop

    .line 1075
    .end local v1    # "args":Lcom/android/internal/os/SomeArgs;
    .end local v2    # "record":Lcom/android/server/am/BroadcastRecord;
    goto :goto_4

    .line 1076
    :cond_24
    return v2
.end method

.method private static isQueueEmpty(Ljava/util/ArrayDeque;)Z
    .registers 2
    .param p0    # Ljava/util/ArrayDeque;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayDeque<",
            "Lcom/android/internal/os/SomeArgs;",
            ">;)Z"
        }
    .end annotation

    .line 917
    .local p0, "queue":Ljava/util/ArrayDeque;, "Ljava/util/ArrayDeque<Lcom/android/internal/os/SomeArgs;>;"
    if-eqz p0, :cond_8

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    :cond_8
    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    goto :goto_c

    :goto_b
    const/4 v0, 0x1

    :goto_c
    return v0
.end method

.method private static synthetic lambda$clearDeferredStates$2(Lcom/android/server/am/BroadcastRecord;I)Z
    .registers 4
    .param p0, "r"    # Lcom/android/server/am/BroadcastRecord;
    .param p1, "i"    # I

    .line 1341
    invoke-virtual {p0, p1}, Lcom/android/server/am/BroadcastRecord;->getDeliveryState(I)I

    move-result v0

    const/4 v1, 0x6

    if-ne v0, v1, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return v0
.end method

.method private static synthetic lambda$updateDeferredStates$0(Lcom/android/server/am/BroadcastRecord;I)Z
    .registers 3
    .param p0, "r"    # Lcom/android/server/am/BroadcastRecord;
    .param p1, "i"    # I

    .line 1327
    invoke-virtual {p0, p1}, Lcom/android/server/am/BroadcastRecord;->getDeliveryState(I)I

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method private static synthetic lambda$updateDeferredStates$1(Lcom/android/server/am/BroadcastRecord;I)Z
    .registers 4
    .param p0, "r"    # Lcom/android/server/am/BroadcastRecord;
    .param p1, "i"    # I

    .line 1331
    invoke-virtual {p0, p1}, Lcom/android/server/am/BroadcastRecord;->getDeliveryState(I)I

    move-result v0

    const/4 v1, 0x6

    if-ne v0, v1, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return v0
.end method

.method private onBroadcastDequeued(Lcom/android/server/am/BroadcastRecord;I)V
    .registers 4
    .param p1, "record"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "recordIndex"    # I

    .line 750
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountEnqueued:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountEnqueued:I

    .line 751
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastRecord;->deferUntilActive:Z

    if-eqz v0, :cond_10

    .line 752
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountDeferred:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountDeferred:I

    .line 754
    :cond_10
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastRecord;->isForeground()Z

    move-result v0

    if-eqz v0, :cond_26

    .line 755
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastRecord;->deferUntilActive:Z

    if-eqz v0, :cond_20

    .line 756
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountForegroundDeferred:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountForegroundDeferred:I

    .line 758
    :cond_20
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountForeground:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountForeground:I

    .line 760
    :cond_26
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastRecord;->ordered:Z

    if-eqz v0, :cond_30

    .line 761
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountOrdered:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountOrdered:I

    .line 763
    :cond_30
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastRecord;->alarm:Z

    if-eqz v0, :cond_3a

    .line 764
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountAlarm:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountAlarm:I

    .line 766
    :cond_3a
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastRecord;->prioritized:Z

    if-eqz v0, :cond_4e

    .line 767
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastRecord;->deferUntilActive:Z

    if-eqz v0, :cond_48

    .line 768
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountPrioritizedDeferred:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountPrioritizedDeferred:I

    .line 770
    :cond_48
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountPrioritized:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountPrioritized:I

    .line 772
    :cond_4e
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastRecord;->interactive:Z

    if-eqz v0, :cond_58

    .line 773
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountInteractive:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountInteractive:I

    .line 775
    :cond_58
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->resultTo:Landroid/content/IIntentReceiver;

    if-eqz v0, :cond_62

    .line 776
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountResultTo:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountResultTo:I

    .line 778
    :cond_62
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastRecord;->callerInstrumented:Z

    if-eqz v0, :cond_6c

    .line 779
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountInstrumented:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountInstrumented:I

    .line 781
    :cond_6c
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Landroid/content/pm/ResolveInfo;

    if-eqz v0, :cond_7c

    .line 782
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountManifest:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountManifest:I

    .line 784
    :cond_7c
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->invalidateRunnableAt()V

    .line 785
    return-void
.end method

.method private onBroadcastEnqueued(Lcom/android/server/am/BroadcastRecord;I)V
    .registers 4
    .param p1, "record"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "recordIndex"    # I

    .line 709
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountEnqueued:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountEnqueued:I

    .line 710
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastRecord;->deferUntilActive:Z

    if-eqz v0, :cond_10

    .line 711
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountDeferred:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountDeferred:I

    .line 713
    :cond_10
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastRecord;->isForeground()Z

    move-result v0

    if-eqz v0, :cond_26

    .line 714
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastRecord;->deferUntilActive:Z

    if-eqz v0, :cond_20

    .line 715
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountForegroundDeferred:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountForegroundDeferred:I

    .line 717
    :cond_20
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountForeground:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountForeground:I

    .line 719
    :cond_26
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastRecord;->ordered:Z

    if-eqz v0, :cond_30

    .line 720
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountOrdered:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountOrdered:I

    .line 722
    :cond_30
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastRecord;->alarm:Z

    if-eqz v0, :cond_3a

    .line 723
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountAlarm:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountAlarm:I

    .line 725
    :cond_3a
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastRecord;->prioritized:Z

    if-eqz v0, :cond_4e

    .line 726
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastRecord;->deferUntilActive:Z

    if-eqz v0, :cond_48

    .line 727
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountPrioritizedDeferred:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountPrioritizedDeferred:I

    .line 729
    :cond_48
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountPrioritized:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountPrioritized:I

    .line 731
    :cond_4e
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastRecord;->interactive:Z

    if-eqz v0, :cond_58

    .line 732
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountInteractive:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountInteractive:I

    .line 734
    :cond_58
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->resultTo:Landroid/content/IIntentReceiver;

    if-eqz v0, :cond_62

    .line 735
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountResultTo:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountResultTo:I

    .line 737
    :cond_62
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastRecord;->callerInstrumented:Z

    if-eqz v0, :cond_6c

    .line 738
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountInstrumented:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountInstrumented:I

    .line 740
    :cond_6c
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Landroid/content/pm/ResolveInfo;

    if-eqz v0, :cond_7c

    .line 741
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountManifest:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountManifest:I

    .line 743
    :cond_7c
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->invalidateRunnableAt()V

    .line 744
    return-void
.end method

.method private queueForNextBroadcast(Ljava/util/ArrayDeque;Ljava/util/ArrayDeque;II)Ljava/util/ArrayDeque;
    .registers 16
    .param p1    # Ljava/util/ArrayDeque;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Ljava/util/ArrayDeque;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "consecutiveHighPriorityCount"    # I
    .param p4, "maxHighPriorityDispatchLimit"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayDeque<",
            "Lcom/android/internal/os/SomeArgs;",
            ">;",
            "Ljava/util/ArrayDeque<",
            "Lcom/android/internal/os/SomeArgs;",
            ">;II)",
            "Ljava/util/ArrayDeque<",
            "Lcom/android/internal/os/SomeArgs;",
            ">;"
        }
    .end annotation

    .line 890
    .local p1, "highPriorityQueue":Ljava/util/ArrayDeque;, "Ljava/util/ArrayDeque<Lcom/android/internal/os/SomeArgs;>;"
    .local p2, "lowPriorityQueue":Ljava/util/ArrayDeque;, "Ljava/util/ArrayDeque<Lcom/android/internal/os/SomeArgs;>;"
    invoke-static {p1}, Lcom/android/server/am/BroadcastProcessQueue;->isQueueEmpty(Ljava/util/ArrayDeque;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 891
    return-object p2

    .line 894
    :cond_7
    invoke-static {p2}, Lcom/android/server/am/BroadcastProcessQueue;->isQueueEmpty(Ljava/util/ArrayDeque;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 895
    return-object p1

    .line 904
    :cond_e
    invoke-virtual {p2}, Ljava/util/ArrayDeque;->peekFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/os/SomeArgs;

    .line 905
    .local v0, "nextLPArgs":Lcom/android/internal/os/SomeArgs;
    iget-object v1, v0, Lcom/android/internal/os/SomeArgs;->arg1:Ljava/lang/Object;

    check-cast v1, Lcom/android/server/am/BroadcastRecord;

    .line 906
    .local v1, "nextLPRecord":Lcom/android/server/am/BroadcastRecord;
    iget v2, v0, Lcom/android/internal/os/SomeArgs;->argi1:I

    .line 907
    .local v2, "nextLPRecordIndex":I
    invoke-virtual {p1}, Ljava/util/ArrayDeque;->peekFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/os/SomeArgs;

    iget-object v3, v3, Lcom/android/internal/os/SomeArgs;->arg1:Ljava/lang/Object;

    check-cast v3, Lcom/android/server/am/BroadcastRecord;

    .line 908
    .local v3, "nextHPRecord":Lcom/android/server/am/BroadcastRecord;
    iget v4, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountPrioritizeEarliestRequests:I

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-gtz v4, :cond_2c

    if-lt p3, p4, :cond_2d

    :cond_2c
    goto :goto_2f

    :cond_2d
    move v4, v6

    goto :goto_30

    :goto_2f
    move v4, v5

    .line 910
    .local v4, "shouldConsiderLPQueue":Z
    :goto_30
    if-eqz v4, :cond_41

    iget-wide v7, v1, Lcom/android/server/am/BroadcastRecord;->enqueueTime:J

    iget-wide v9, v3, Lcom/android/server/am/BroadcastRecord;->enqueueTime:J

    cmp-long v7, v7, v9

    if-gtz v7, :cond_41

    .line 912
    invoke-virtual {v1, v2}, Lcom/android/server/am/BroadcastRecord;->isBlocked(I)Z

    move-result v7

    if-nez v7, :cond_41

    goto :goto_42

    :cond_41
    move v5, v6

    :goto_42
    nop

    .line 913
    .local v5, "isLPQueueEligible":Z
    if-eqz v5, :cond_47

    move-object v6, p2

    goto :goto_48

    :cond_47
    move-object v6, p1

    :goto_48
    return-object v6
.end method

.method static reasonToString(I)Ljava/lang/String;
    .registers 2
    .param p0, "reason"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 1167
    packed-switch p0, :pswitch_data_44

    .line 1188
    :pswitch_3
    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1187
    :pswitch_8
    const-string v0, "TOP_PROCESS"

    return-object v0

    .line 1186
    :pswitch_b
    const-string v0, "CORE_UID"

    return-object v0

    .line 1185
    :pswitch_e
    const-string v0, "FOREGROUND"

    return-object v0

    .line 1184
    :pswitch_11
    const-string v0, "CONTAINS_MANIFEST"

    return-object v0

    .line 1183
    :pswitch_14
    const-string v0, "CONTAINS_INSTRUMENTED"

    return-object v0

    .line 1182
    :pswitch_17
    const-string v0, "CONTAINS_RESULT_TO"

    return-object v0

    .line 1181
    :pswitch_1a
    const-string v0, "CONTAINS_INTERACTIVE"

    return-object v0

    .line 1180
    :pswitch_1d
    const-string v0, "CONTAINS_PRIORITIZED"

    return-object v0

    .line 1179
    :pswitch_20
    const-string v0, "CONTAINS_ALARM"

    return-object v0

    .line 1178
    :pswitch_23
    const-string v0, "CONTAINS_ORDERED"

    return-object v0

    .line 1177
    :pswitch_26
    const-string v0, "CONTAINS_FOREGROUND"

    return-object v0

    .line 1176
    :pswitch_29
    const-string v0, "INFINITE_DEFER"

    return-object v0

    .line 1175
    :pswitch_2c
    const-string v0, "FORCE_DELAYED"

    return-object v0

    .line 1174
    :pswitch_2f
    const-string v0, "PERSISTENT"

    return-object v0

    .line 1173
    :pswitch_32
    const-string v0, "INSTRUMENTED"

    return-object v0

    .line 1172
    :pswitch_35
    const-string v0, "BLOCKED"

    return-object v0

    .line 1171
    :pswitch_38
    const-string v0, "MAX_PENDING"

    return-object v0

    .line 1170
    :pswitch_3b
    const-string v0, "NORMAL"

    return-object v0

    .line 1169
    :pswitch_3e
    const-string v0, "CACHED"

    return-object v0

    .line 1168
    :pswitch_41
    const-string v0, "EMPTY"

    return-object v0

    :pswitch_data_44
    .packed-switch 0x0
        :pswitch_41
        :pswitch_3e
        :pswitch_3b
        :pswitch_38
        :pswitch_35
        :pswitch_32
        :pswitch_2f
        :pswitch_2c
        :pswitch_29
        :pswitch_3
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
    .end packed-switch
.end method

.method static removeFromRunnableList(Lcom/android/server/am/BroadcastProcessQueue;Lcom/android/server/am/BroadcastProcessQueue;)Lcom/android/server/am/BroadcastProcessQueue;
    .registers 4
    .param p0, "head"    # Lcom/android/server/am/BroadcastProcessQueue;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p1, "item"    # Lcom/android/server/am/BroadcastProcessQueue;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1436
    if-ne p0, p1, :cond_4

    .line 1437
    iget-object p0, p1, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtNext:Lcom/android/server/am/BroadcastProcessQueue;

    .line 1439
    :cond_4
    iget-object v0, p1, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtNext:Lcom/android/server/am/BroadcastProcessQueue;

    if-eqz v0, :cond_e

    .line 1440
    iget-object v0, p1, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtNext:Lcom/android/server/am/BroadcastProcessQueue;

    iget-object v1, p1, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtPrev:Lcom/android/server/am/BroadcastProcessQueue;

    iput-object v1, v0, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtPrev:Lcom/android/server/am/BroadcastProcessQueue;

    .line 1442
    :cond_e
    iget-object v0, p1, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtPrev:Lcom/android/server/am/BroadcastProcessQueue;

    if-eqz v0, :cond_18

    .line 1443
    iget-object v0, p1, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtPrev:Lcom/android/server/am/BroadcastProcessQueue;

    iget-object v1, p1, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtNext:Lcom/android/server/am/BroadcastProcessQueue;

    iput-object v1, v0, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtNext:Lcom/android/server/am/BroadcastProcessQueue;

    .line 1445
    :cond_18
    const/4 v0, 0x0

    iput-object v0, p1, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtNext:Lcom/android/server/am/BroadcastProcessQueue;

    .line 1446
    iput-object v0, p1, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtPrev:Lcom/android/server/am/BroadcastProcessQueue;

    .line 1447
    return-object p0
.end method

.method private removeNextBroadcast()Lcom/android/internal/os/SomeArgs;
    .registers 4
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 861
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->queueForNextBroadcast()Ljava/util/ArrayDeque;

    move-result-object v0

    .line 862
    .local v0, "queue":Ljava/util/ArrayDeque;, "Ljava/util/ArrayDeque<Lcom/android/internal/os/SomeArgs;>;"
    iget-object v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPendingUrgent:Ljava/util/ArrayDeque;

    if-ne v0, v1, :cond_f

    .line 863
    iget v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveCountConsecutiveUrgent:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveCountConsecutiveUrgent:I

    goto :goto_25

    .line 864
    :cond_f
    iget-object v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPending:Ljava/util/ArrayDeque;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1d

    .line 865
    iput v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveCountConsecutiveUrgent:I

    .line 866
    iget v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveCountConsecutiveNormal:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveCountConsecutiveNormal:I

    goto :goto_25

    .line 867
    :cond_1d
    iget-object v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPendingOffload:Ljava/util/ArrayDeque;

    if-ne v0, v1, :cond_25

    .line 868
    iput v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveCountConsecutiveUrgent:I

    .line 869
    iput v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveCountConsecutiveNormal:I

    .line 871
    :cond_25
    :goto_25
    invoke-static {v0}, Lcom/android/server/am/BroadcastProcessQueue;->isQueueEmpty(Ljava/util/ArrayDeque;)Z

    move-result v1

    if-nez v1, :cond_32

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/os/SomeArgs;

    goto :goto_33

    :cond_32
    const/4 v1, 0x0

    :goto_33
    return-object v1
.end method

.method private replaceBroadcast(Lcom/android/server/am/BroadcastRecord;I)Lcom/android/server/am/BroadcastRecord;
    .registers 5
    .param p1, "record"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "recordIndex"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 375
    invoke-direct {p0, p1}, Lcom/android/server/am/BroadcastProcessQueue;->getQueueForBroadcast(Lcom/android/server/am/BroadcastRecord;)Ljava/util/ArrayDeque;

    move-result-object v0

    .line 376
    .local v0, "queue":Ljava/util/ArrayDeque;, "Ljava/util/ArrayDeque<Lcom/android/internal/os/SomeArgs;>;"
    invoke-direct {p0, v0, p1, p2}, Lcom/android/server/am/BroadcastProcessQueue;->replaceBroadcastInQueue(Ljava/util/ArrayDeque;Lcom/android/server/am/BroadcastRecord;I)Lcom/android/server/am/BroadcastRecord;

    move-result-object v1

    return-object v1
.end method

.method private replaceBroadcastInQueue(Ljava/util/ArrayDeque;Lcom/android/server/am/BroadcastRecord;I)Lcom/android/server/am/BroadcastRecord;
    .registers 12
    .param p1    # Ljava/util/ArrayDeque;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "record"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "recordIndex"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayDeque<",
            "Lcom/android/internal/os/SomeArgs;",
            ">;",
            "Lcom/android/server/am/BroadcastRecord;",
            "I)",
            "Lcom/android/server/am/BroadcastRecord;"
        }
    .end annotation

    .line 391
    .local p1, "queue":Ljava/util/ArrayDeque;, "Ljava/util/ArrayDeque<Lcom/android/internal/os/SomeArgs;>;"
    invoke-virtual {p1}, Ljava/util/ArrayDeque;->descendingIterator()Ljava/util/Iterator;

    move-result-object v0

    .line 392
    .local v0, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/android/internal/os/SomeArgs;>;"
    iget-object v1, p2, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 393
    .local v1, "receiver":Ljava/lang/Object;
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5c

    .line 394
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/os/SomeArgs;

    .line 395
    .local v2, "args":Lcom/android/internal/os/SomeArgs;
    iget-object v3, v2, Lcom/android/internal/os/SomeArgs;->arg1:Ljava/lang/Object;

    check-cast v3, Lcom/android/server/am/BroadcastRecord;

    .line 396
    .local v3, "testRecord":Lcom/android/server/am/BroadcastRecord;
    iget v4, v2, Lcom/android/internal/os/SomeArgs;->argi1:I

    .line 397
    .local v4, "testRecordIndex":I
    iget-object v5, v3, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    .line 401
    .local v5, "testReceiver":Ljava/lang/Object;
    if-ne p2, v3, :cond_25

    .line 402
    goto :goto_5c

    .line 404
    :cond_25
    iget v6, p2, Lcom/android/server/am/BroadcastRecord;->callingUid:I

    iget v7, v3, Lcom/android/server/am/BroadcastRecord;->callingUid:I

    if-ne v6, v7, :cond_5b

    iget v6, p2, Lcom/android/server/am/BroadcastRecord;->userId:I

    iget v7, v3, Lcom/android/server/am/BroadcastRecord;->userId:I

    if-ne v6, v7, :cond_5b

    iget-object v6, p2, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    iget-object v7, v3, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    .line 406
    invoke-virtual {v6, v7}, Landroid/content/Intent;->filterEquals(Landroid/content/Intent;)Z

    move-result v6

    if-eqz v6, :cond_5b

    .line 407
    invoke-static {v1, v5}, Lcom/android/server/am/BroadcastRecord;->isReceiverEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5b

    .line 408
    invoke-virtual {v3}, Lcom/android/server/am/BroadcastRecord;->allReceiversPending()Z

    move-result v6

    if-eqz v6, :cond_5b

    .line 409
    invoke-virtual {p2, v3}, Lcom/android/server/am/BroadcastRecord;->isMatchingRecord(Lcom/android/server/am/BroadcastRecord;)Z

    move-result v6

    if-eqz v6, :cond_5b

    .line 411
    iput-object p2, v2, Lcom/android/internal/os/SomeArgs;->arg1:Ljava/lang/Object;

    .line 412
    iput p3, v2, Lcom/android/internal/os/SomeArgs;->argi1:I

    .line 413
    invoke-virtual {p2, v3}, Lcom/android/server/am/BroadcastRecord;->copyEnqueueTimeFrom(Lcom/android/server/am/BroadcastRecord;)V

    .line 414
    invoke-direct {p0, v3, v4}, Lcom/android/server/am/BroadcastProcessQueue;->onBroadcastDequeued(Lcom/android/server/am/BroadcastRecord;I)V

    .line 415
    invoke-direct {p0, p2, p3}, Lcom/android/server/am/BroadcastProcessQueue;->onBroadcastEnqueued(Lcom/android/server/am/BroadcastRecord;I)V

    .line 416
    return-object v3

    .line 418
    .end local v2    # "args":Lcom/android/internal/os/SomeArgs;
    .end local v3    # "testRecord":Lcom/android/server/am/BroadcastRecord;
    .end local v4    # "testRecordIndex":I
    .end local v5    # "testReceiver":Ljava/lang/Object;
    :cond_5b
    goto :goto_a

    .line 419
    :cond_5c
    :goto_5c
    const/4 v2, 0x0

    return-object v2
.end method

.method private setProcessFreezable(Z)Z
    .registers 3
    .param p1, "freezable"    # Z

    .line 556
    iget-boolean v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mProcessFreezable:Z

    if-eq v0, p1, :cond_b

    .line 557
    iput-boolean p1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mProcessFreezable:Z

    .line 558
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->invalidateRunnableAt()V

    .line 559
    const/4 v0, 0x1

    return v0

    .line 561
    :cond_b
    const/4 v0, 0x0

    return v0
.end method

.method private setProcessInstrumented(Z)Z
    .registers 3
    .param p1, "instrumented"    # Z

    .line 572
    iget-boolean v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mProcessInstrumented:Z

    if-eq v0, p1, :cond_b

    .line 573
    iput-boolean p1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mProcessInstrumented:Z

    .line 574
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->invalidateRunnableAt()V

    .line 575
    const/4 v0, 0x1

    return v0

    .line 577
    :cond_b
    const/4 v0, 0x0

    return v0
.end method

.method private setProcessPersistent(Z)Z
    .registers 3
    .param p1, "persistent"    # Z

    .line 587
    iget-boolean v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mProcessPersistent:Z

    if-eq v0, p1, :cond_b

    .line 588
    iput-boolean p1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mProcessPersistent:Z

    .line 589
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->invalidateRunnableAt()V

    .line 590
    const/4 v0, 0x1

    return v0

    .line 592
    :cond_b
    const/4 v0, 0x0

    return v0
.end method

.method private setUidForeground(Z)Z
    .registers 3
    .param p1, "uidForeground"    # Z

    .line 541
    iget-boolean v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mUidForeground:Z

    if-eq v0, p1, :cond_b

    .line 542
    iput-boolean p1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mUidForeground:Z

    .line 543
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->invalidateRunnableAt()V

    .line 544
    const/4 v0, 0x1

    return v0

    .line 546
    :cond_b
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method addPrioritizeEarliestRequest()Z
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 932
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountPrioritizeEarliestRequests:I

    const/4 v1, 0x1

    if-nez v0, :cond_e

    .line 933
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountPrioritizeEarliestRequests:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountPrioritizeEarliestRequests:I

    .line 934
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->invalidateRunnableAt()V

    .line 935
    return v1

    .line 937
    :cond_e
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountPrioritizeEarliestRequests:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountPrioritizeEarliestRequests:I

    .line 938
    const/4 v0, 0x0

    return v0
.end method

.method public assertHealthLocked()V
    .registers 3

    .line 1361
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->isActive()Z

    move-result v0

    if-nez v0, :cond_10

    .line 1362
    iget-boolean v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtInvalidated:Z

    xor-int/lit8 v0, v0, 0x1

    const-string/jumbo v1, "mRunnableAtInvalidated"

    invoke-static {v0, v1}, Lcom/android/internal/util/Preconditions;->checkState(ZLjava/lang/String;)V

    .line 1365
    :cond_10
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPending:Ljava/util/ArrayDeque;

    invoke-direct {p0, v0}, Lcom/android/server/am/BroadcastProcessQueue;->assertHealthLocked(Ljava/util/ArrayDeque;)V

    .line 1366
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPendingUrgent:Ljava/util/ArrayDeque;

    invoke-direct {p0, v0}, Lcom/android/server/am/BroadcastProcessQueue;->assertHealthLocked(Ljava/util/ArrayDeque;)V

    .line 1367
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPendingOffload:Ljava/util/ArrayDeque;

    invoke-direct {p0, v0}, Lcom/android/server/am/BroadcastProcessQueue;->assertHealthLocked(Ljava/util/ArrayDeque;)V

    .line 1368
    return-void
.end method

.method clearDeferredStates(Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;)V
    .registers 4
    .param p1, "clearConsumer"    # Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1338
    iget-boolean v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mLastDeferredStates:Z

    if-eqz v0, :cond_f

    .line 1339
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mLastDeferredStates:Z

    .line 1340
    new-instance v1, Lcom/android/server/am/BroadcastProcessQueue$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/android/server/am/BroadcastProcessQueue$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, v1, p1, v0}, Lcom/android/server/am/BroadcastProcessQueue;->forEachMatchingBroadcast(Lcom/android/server/am/BroadcastProcessQueue$BroadcastPredicate;Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;Z)Z

    .line 1344
    :cond_f
    return-void
.end method

.method public clearOutgoingBroadcasts()V
    .registers 2

    .line 281
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mOutgoingBroadcasts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 282
    return-void
.end method

.method public describeStateLocked()Ljava/lang/String;
    .registers 3

    .line 1483
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/android/server/am/BroadcastProcessQueue;->describeStateLocked(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public describeStateLocked(J)Ljava/lang/String;
    .registers 6
    .param p1, "now"    # J

    .line 1487
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1488
    .local v0, "sb":Ljava/lang/StringBuilder;
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->isRunnable()Z

    move-result v1

    if-eqz v1, :cond_19

    .line 1489
    const-string/jumbo v1, "runnable at "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1490
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->getRunnableAt()J

    move-result-wide v1

    invoke-static {v1, v2, p1, p2, v0}, Landroid/util/TimeUtils;->formatDuration(JJLjava/lang/StringBuilder;)V

    goto :goto_1f

    .line 1492
    :cond_19
    const-string/jumbo v1, "not runnable"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1494
    :goto_1f
    const-string v1, " because "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1495
    iget v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtReason:I

    invoke-static {v1}, Lcom/android/server/am/BroadcastProcessQueue;->reasonToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1496
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public dumpLocked(JLandroid/util/IndentingPrintWriter;)V
    .registers 14
    .param p1, "now"    # J
    .param p3, "pw"    # Landroid/util/IndentingPrintWriter;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Ldalvik/annotation/optimization/NeverCompile;
    .end annotation

    .line 1501
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActive:Lcom/android/server/am/BroadcastRecord;

    if-nez v0, :cond_11

    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->isOutgoingEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    return-void

    .line 1503
    :cond_11
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->toShortString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 1504
    const-string v0, " "

    invoke-virtual {p3, v0}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 1505
    invoke-virtual {p0, p1, p2}, Lcom/android/server/am/BroadcastProcessQueue;->describeStateLocked(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 1506
    invoke-virtual {p3}, Landroid/util/IndentingPrintWriter;->println()V

    .line 1508
    invoke-virtual {p3}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 1509
    invoke-direct {p0, p3}, Lcom/android/server/am/BroadcastProcessQueue;->dumpProcessState(Landroid/util/IndentingPrintWriter;)V

    .line 1510
    invoke-direct {p0, p3}, Lcom/android/server/am/BroadcastProcessQueue;->dumpBroadcastCounts(Landroid/util/IndentingPrintWriter;)V

    .line 1512
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mOutgoingBroadcasts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4f

    .line 1513
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_39
    iget-object v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mOutgoingBroadcasts:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_4f

    .line 1514
    iget-object v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mOutgoingBroadcasts:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/am/BroadcastRecord;

    invoke-direct {p0, p1, p2, p3, v1}, Lcom/android/server/am/BroadcastProcessQueue;->dumpOutgoingRecord(JLandroid/util/IndentingPrintWriter;Lcom/android/server/am/BroadcastRecord;)V

    .line 1513
    add-int/lit8 v0, v0, 0x1

    goto :goto_39

    .line 1518
    .end local v0    # "i":I
    :cond_4f
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActive:Lcom/android/server/am/BroadcastRecord;

    if-eqz v0, :cond_5f

    .line 1519
    iget-object v6, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActive:Lcom/android/server/am/BroadcastRecord;

    iget v7, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveIndex:I

    const-string v2, "ACTIVE"

    move-object v1, p0

    move-wide v3, p1

    move-object v5, p3

    invoke-direct/range {v1 .. v7}, Lcom/android/server/am/BroadcastProcessQueue;->dumpRecord(Ljava/lang/String;JLandroid/util/IndentingPrintWriter;Lcom/android/server/am/BroadcastRecord;I)V

    .line 1521
    :cond_5f
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPendingUrgent:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_65
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_81

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/os/SomeArgs;

    .line 1522
    .local v1, "args":Lcom/android/internal/os/SomeArgs;
    iget-object v2, v1, Lcom/android/internal/os/SomeArgs;->arg1:Ljava/lang/Object;

    check-cast v2, Lcom/android/server/am/BroadcastRecord;

    .line 1523
    .local v2, "r":Lcom/android/server/am/BroadcastRecord;
    const-string v4, "URGENT"

    iget v9, v1, Lcom/android/internal/os/SomeArgs;->argi1:I

    move-object v3, p0

    move-wide v5, p1

    move-object v7, p3

    move-object v8, v2

    invoke-direct/range {v3 .. v9}, Lcom/android/server/am/BroadcastProcessQueue;->dumpRecord(Ljava/lang/String;JLandroid/util/IndentingPrintWriter;Lcom/android/server/am/BroadcastRecord;I)V

    .line 1524
    .end local v1    # "args":Lcom/android/internal/os/SomeArgs;
    .end local v2    # "r":Lcom/android/server/am/BroadcastRecord;
    goto :goto_65

    .line 1525
    :cond_81
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPending:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_87
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/os/SomeArgs;

    .line 1526
    .restart local v1    # "args":Lcom/android/internal/os/SomeArgs;
    iget-object v2, v1, Lcom/android/internal/os/SomeArgs;->arg1:Ljava/lang/Object;

    check-cast v2, Lcom/android/server/am/BroadcastRecord;

    .line 1527
    .restart local v2    # "r":Lcom/android/server/am/BroadcastRecord;
    const/4 v4, 0x0

    iget v9, v1, Lcom/android/internal/os/SomeArgs;->argi1:I

    move-object v3, p0

    move-wide v5, p1

    move-object v7, p3

    move-object v8, v2

    invoke-direct/range {v3 .. v9}, Lcom/android/server/am/BroadcastProcessQueue;->dumpRecord(Ljava/lang/String;JLandroid/util/IndentingPrintWriter;Lcom/android/server/am/BroadcastRecord;I)V

    .line 1528
    .end local v1    # "args":Lcom/android/internal/os/SomeArgs;
    .end local v2    # "r":Lcom/android/server/am/BroadcastRecord;
    goto :goto_87

    .line 1529
    :cond_a2
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPendingOffload:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_c4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/os/SomeArgs;

    .line 1530
    .restart local v1    # "args":Lcom/android/internal/os/SomeArgs;
    iget-object v2, v1, Lcom/android/internal/os/SomeArgs;->arg1:Ljava/lang/Object;

    check-cast v2, Lcom/android/server/am/BroadcastRecord;

    .line 1531
    .restart local v2    # "r":Lcom/android/server/am/BroadcastRecord;
    const-string v4, "OFFLOAD"

    iget v9, v1, Lcom/android/internal/os/SomeArgs;->argi1:I

    move-object v3, p0

    move-wide v5, p1

    move-object v7, p3

    move-object v8, v2

    invoke-direct/range {v3 .. v9}, Lcom/android/server/am/BroadcastProcessQueue;->dumpRecord(Ljava/lang/String;JLandroid/util/IndentingPrintWriter;Lcom/android/server/am/BroadcastRecord;I)V

    .line 1532
    .end local v1    # "args":Lcom/android/internal/os/SomeArgs;
    .end local v2    # "r":Lcom/android/server/am/BroadcastRecord;
    goto :goto_a8

    .line 1533
    :cond_c4
    invoke-virtual {p3}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 1534
    invoke-virtual {p3}, Landroid/util/IndentingPrintWriter;->println()V

    .line 1535
    return-void
.end method

.method public enqueueOrReplaceBroadcast(Lcom/android/server/am/BroadcastRecord;ILcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;)Lcom/android/server/am/BroadcastRecord;
    .registers 6
    .param p1, "record"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "recordIndex"    # I
    .param p3, "deferredStatesApplyConsumer"    # Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 306
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastRecord;->isReplacePending()Z

    move-result v0

    if-eqz v0, :cond_26

    .line 307
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastRecord;->getDeliveryGroupPolicy()I

    move-result v0

    if-nez v0, :cond_26

    .line 308
    invoke-direct {p0, p1, p2}, Lcom/android/server/am/BroadcastProcessQueue;->replaceBroadcast(Lcom/android/server/am/BroadcastRecord;I)Lcom/android/server/am/BroadcastRecord;

    move-result-object v0

    .line 309
    .local v0, "replacedBroadcastRecord":Lcom/android/server/am/BroadcastRecord;
    if-eqz v0, :cond_26

    .line 310
    iget-boolean v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mLastDeferredStates:Z

    if-eqz v1, :cond_25

    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->shouldBeDeferred()Z

    move-result v1

    if-eqz v1, :cond_25

    .line 311
    invoke-virtual {p1, p2}, Lcom/android/server/am/BroadcastRecord;->getDeliveryState(I)I

    move-result v1

    if-nez v1, :cond_25

    .line 313
    invoke-interface {p3, p1, p2}, Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;->accept(Lcom/android/server/am/BroadcastRecord;I)V

    .line 315
    :cond_25
    return-object v0

    .line 321
    .end local v0    # "replacedBroadcastRecord":Lcom/android/server/am/BroadcastRecord;
    :cond_26
    invoke-static {}, Lcom/android/internal/os/SomeArgs;->obtain()Lcom/android/internal/os/SomeArgs;

    move-result-object v0

    .line 322
    .local v0, "newBroadcastArgs":Lcom/android/internal/os/SomeArgs;
    iput-object p1, v0, Lcom/android/internal/os/SomeArgs;->arg1:Ljava/lang/Object;

    .line 323
    iput p2, v0, Lcom/android/internal/os/SomeArgs;->argi1:I

    .line 329
    invoke-direct {p0, p1}, Lcom/android/server/am/BroadcastProcessQueue;->getQueueForBroadcast(Lcom/android/server/am/BroadcastRecord;)Ljava/util/ArrayDeque;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 330
    invoke-direct {p0, p1, p2}, Lcom/android/server/am/BroadcastProcessQueue;->onBroadcastEnqueued(Lcom/android/server/am/BroadcastRecord;I)V

    .line 334
    iget-boolean v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mLastDeferredStates:Z

    if-eqz v1, :cond_4b

    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->shouldBeDeferred()Z

    move-result v1

    if-eqz v1, :cond_4b

    .line 335
    invoke-virtual {p1, p2}, Lcom/android/server/am/BroadcastRecord;->getDeliveryState(I)I

    move-result v1

    if-nez v1, :cond_4b

    .line 336
    invoke-interface {p3, p1, p2}, Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;->accept(Lcom/android/server/am/BroadcastRecord;I)V

    .line 338
    :cond_4b
    const/4 v1, 0x0

    return-object v1
.end method

.method public enqueueOutgoingBroadcast(Lcom/android/server/am/BroadcastRecord;)V
    .registers 3
    .param p1, "record"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 266
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mOutgoingBroadcasts:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 267
    return-void
.end method

.method public enqueueOutgoingBroadcasts(Lcom/android/server/am/BroadcastProcessQueue$BroadcastRecordConsumer;)V
    .registers 4
    .param p1, "consumer"    # Lcom/android/server/am/BroadcastProcessQueue$BroadcastRecordConsumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 274
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget-object v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mOutgoingBroadcasts:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_17

    .line 275
    iget-object v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mOutgoingBroadcasts:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/am/BroadcastRecord;

    invoke-interface {p1, v1}, Lcom/android/server/am/BroadcastProcessQueue$BroadcastRecordConsumer;->accept(Lcom/android/server/am/BroadcastRecord;)V

    .line 274
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_17
    nop

    .line 277
    .end local v0    # "i":I
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mOutgoingBroadcasts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 278
    return-void
.end method

.method public forEachMatchingBroadcast(Lcom/android/server/am/BroadcastProcessQueue$BroadcastPredicate;Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;Z)Z
    .registers 6
    .param p1, "predicate"    # Lcom/android/server/am/BroadcastProcessQueue$BroadcastPredicate;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "consumer"    # Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "andRemove"    # Z

    .line 464
    const/4 v0, 0x0

    .line 465
    .local v0, "didSomething":Z
    iget-object v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPending:Ljava/util/ArrayDeque;

    invoke-direct {p0, v1, p1, p2, p3}, Lcom/android/server/am/BroadcastProcessQueue;->forEachMatchingBroadcastInQueue(Ljava/util/ArrayDeque;Lcom/android/server/am/BroadcastProcessQueue$BroadcastPredicate;Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;Z)Z

    move-result v1

    or-int/2addr v0, v1

    .line 467
    iget-object v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPendingUrgent:Ljava/util/ArrayDeque;

    invoke-direct {p0, v1, p1, p2, p3}, Lcom/android/server/am/BroadcastProcessQueue;->forEachMatchingBroadcastInQueue(Ljava/util/ArrayDeque;Lcom/android/server/am/BroadcastProcessQueue$BroadcastPredicate;Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;Z)Z

    move-result v1

    or-int/2addr v0, v1

    .line 469
    iget-object v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPendingOffload:Ljava/util/ArrayDeque;

    invoke-direct {p0, v1, p1, p2, p3}, Lcom/android/server/am/BroadcastProcessQueue;->forEachMatchingBroadcastInQueue(Ljava/util/ArrayDeque;Lcom/android/server/am/BroadcastProcessQueue$BroadcastPredicate;Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;Z)Z

    move-result v1

    or-int/2addr v0, v1

    .line 471
    return v0
.end method

.method forceDelayBroadcastDelivery(J)Z
    .registers 5
    .param p1, "delayedDurationMs"    # J

    .line 847
    iget-wide v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mForcedDelayedDurationMs:J

    cmp-long v0, v0, p1

    if-eqz v0, :cond_d

    .line 848
    iput-wide p1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mForcedDelayedDurationMs:J

    .line 849
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->invalidateRunnableAt()V

    .line 850
    const/4 v0, 0x1

    return v0

    .line 852
    :cond_d
    const/4 v0, 0x0

    return v0
.end method

.method public getActive()Lcom/android/server/am/BroadcastRecord;
    .registers 3
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 816
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActive:Lcom/android/server/am/BroadcastRecord;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Lcom/android/server/am/BroadcastRecord;

    return-object v0
.end method

.method public getActiveAssumedDeliveryCountSinceIdle()I
    .registers 2

    .line 631
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveAssumedDeliveryCountSinceIdle:I

    return v0
.end method

.method public getActiveCountSinceIdle()I
    .registers 2

    .line 623
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveCountSinceIdle:I

    return v0
.end method

.method public getActiveFirstLaunch()Z
    .registers 2

    .line 655
    iget-boolean v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveFirstLaunch:Z

    return v0
.end method

.method public getActiveIndex()I
    .registers 2

    .line 824
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActive:Lcom/android/server/am/BroadcastRecord;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 825
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveIndex:I

    return v0
.end method

.method public getActiveViaColdStart()Z
    .registers 2

    .line 647
    iget-boolean v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveViaColdStart:Z

    return v0
.end method

.method public getActiveWasStopped()Z
    .registers 2

    .line 651
    iget-boolean v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveWasStopped:Z

    return v0
.end method

.method public getOutgoingBroadcastCount()I
    .registers 2

    .line 270
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mOutgoingBroadcasts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getPackageName()Ljava/lang/String;
    .registers 2
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 663
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_e

    :cond_6
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    :goto_e
    return-object v0
.end method

.method public getPreferredSchedulingGroupLocked()I
    .registers 4

    .line 604
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->isActive()Z

    move-result v0

    if-nez v0, :cond_9

    .line 605
    const/high16 v0, -0x80000000

    return v0

    .line 606
    :cond_9
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountForeground:I

    iget v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountForegroundDeferred:I

    const/4 v2, 0x2

    if-le v0, v1, :cond_11

    .line 609
    return v2

    .line 610
    :cond_11
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActive:Lcom/android/server/am/BroadcastRecord;

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActive:Lcom/android/server/am/BroadcastRecord;

    invoke-virtual {v0}, Lcom/android/server/am/BroadcastRecord;->isForeground()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 612
    return v2

    .line 614
    :cond_1e
    const/4 v0, 0x0

    return v0
.end method

.method public getRunnableAt()J
    .registers 3

    .line 1103
    iget-boolean v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtInvalidated:Z

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->updateRunnableAt()V

    .line 1104
    :cond_7
    iget-wide v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAt:J

    return-wide v0
.end method

.method public getRunnableAtReason()I
    .registers 2

    .line 1112
    iget-boolean v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtInvalidated:Z

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->updateRunnableAt()V

    .line 1113
    :cond_7
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtReason:I

    return v0
.end method

.method public hasDeferredBroadcasts()Z
    .registers 2

    .line 1090
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountDeferred:I

    if-lez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public invalidateRunnableAt()V
    .registers 2

    .line 1117
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtInvalidated:Z

    .line 1118
    return-void
.end method

.method public isActive()Z
    .registers 2

    .line 837
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActive:Lcom/android/server/am/BroadcastRecord;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public isBeyondBarrierLocked(J)Z
    .registers 13
    .param p1, "barrierTime"    # J

    .line 1026
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPending:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peekFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/os/SomeArgs;

    .line 1027
    .local v0, "next":Lcom/android/internal/os/SomeArgs;
    iget-object v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPendingUrgent:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->peekFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/os/SomeArgs;

    .line 1028
    .local v1, "nextUrgent":Lcom/android/internal/os/SomeArgs;
    iget-object v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPendingOffload:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->peekFirst()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/os/SomeArgs;

    .line 1031
    .local v2, "nextOffload":Lcom/android/internal/os/SomeArgs;
    iget-object v3, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActive:Lcom/android/server/am/BroadcastRecord;

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_26

    iget-object v3, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActive:Lcom/android/server/am/BroadcastRecord;

    iget-wide v6, v3, Lcom/android/server/am/BroadcastRecord;->enqueueTime:J

    cmp-long v3, v6, p1

    if-lez v3, :cond_27

    :cond_26
    goto :goto_29

    :cond_27
    move v3, v5

    goto :goto_2a

    :goto_29
    move v3, v4

    .line 1033
    .local v3, "activeBeyond":Z
    :goto_2a
    if-eqz v0, :cond_36

    iget-object v6, v0, Lcom/android/internal/os/SomeArgs;->arg1:Ljava/lang/Object;

    check-cast v6, Lcom/android/server/am/BroadcastRecord;

    iget-wide v6, v6, Lcom/android/server/am/BroadcastRecord;->enqueueTime:J

    cmp-long v6, v6, p1

    if-lez v6, :cond_37

    :cond_36
    goto :goto_39

    :cond_37
    move v6, v5

    goto :goto_3a

    :goto_39
    move v6, v4

    .line 1035
    .local v6, "nextBeyond":Z
    :goto_3a
    if-eqz v1, :cond_46

    iget-object v7, v1, Lcom/android/internal/os/SomeArgs;->arg1:Ljava/lang/Object;

    check-cast v7, Lcom/android/server/am/BroadcastRecord;

    iget-wide v7, v7, Lcom/android/server/am/BroadcastRecord;->enqueueTime:J

    cmp-long v7, v7, p1

    if-lez v7, :cond_47

    :cond_46
    goto :goto_49

    :cond_47
    move v7, v5

    goto :goto_4a

    :goto_49
    move v7, v4

    .line 1037
    .local v7, "nextUrgentBeyond":Z
    :goto_4a
    if-eqz v2, :cond_56

    iget-object v8, v2, Lcom/android/internal/os/SomeArgs;->arg1:Ljava/lang/Object;

    check-cast v8, Lcom/android/server/am/BroadcastRecord;

    iget-wide v8, v8, Lcom/android/server/am/BroadcastRecord;->enqueueTime:J

    cmp-long v8, v8, p1

    if-lez v8, :cond_57

    :cond_56
    goto :goto_59

    :cond_57
    move v8, v5

    goto :goto_5a

    :goto_59
    move v8, v4

    .line 1040
    .local v8, "nextOffloadBeyond":Z
    :goto_5a
    if-eqz v3, :cond_62

    if-eqz v6, :cond_62

    if-eqz v7, :cond_62

    if-nez v8, :cond_68

    .line 1041
    :cond_62
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->isDeferredUntilActive()Z

    move-result v9

    if-eqz v9, :cond_69

    :cond_68
    goto :goto_6a

    :cond_69
    move v4, v5

    .line 1040
    :goto_6a
    return v4
.end method

.method public isDeferredUntilActive()Z
    .registers 3

    .line 1085
    iget-boolean v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtInvalidated:Z

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->updateRunnableAt()V

    .line 1086
    :cond_7
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtReason:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_f

    const/4 v0, 0x1

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    return v0
.end method

.method public isDispatched(Landroid/content/Intent;)Z
    .registers 9
    .param p1, "intent"    # Landroid/content/Intent;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1049
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActive:Lcom/android/server/am/BroadcastRecord;

    const/4 v1, 0x1

    const/4 v2, 0x0

    nop

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActive:Lcom/android/server/am/BroadcastRecord;

    iget-object v0, v0, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    .line 1050
    invoke-virtual {p1, v0}, Landroid/content/Intent;->filterEquals(Landroid/content/Intent;)Z

    move-result v0

    if-nez v0, :cond_12

    goto :goto_14

    :cond_12
    move v0, v2

    goto :goto_15

    :cond_14
    :goto_14
    move v0, v1

    :goto_15
    nop

    .line 1051
    .local v0, "activeDispatched":Z
    iget-object v3, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPending:Ljava/util/ArrayDeque;

    invoke-direct {p0, v3, p1}, Lcom/android/server/am/BroadcastProcessQueue;->isDispatchedInQueue(Ljava/util/ArrayDeque;Landroid/content/Intent;)Z

    move-result v3

    .line 1052
    .local v3, "dispatched":Z
    iget-object v4, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPendingUrgent:Ljava/util/ArrayDeque;

    invoke-direct {p0, v4, p1}, Lcom/android/server/am/BroadcastProcessQueue;->isDispatchedInQueue(Ljava/util/ArrayDeque;Landroid/content/Intent;)Z

    move-result v4

    .line 1053
    .local v4, "urgentDispatched":Z
    iget-object v5, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPendingOffload:Ljava/util/ArrayDeque;

    invoke-direct {p0, v5, p1}, Lcom/android/server/am/BroadcastProcessQueue;->isDispatchedInQueue(Ljava/util/ArrayDeque;Landroid/content/Intent;)Z

    move-result v5

    .line 1055
    .local v5, "offloadDispatched":Z
    if-eqz v0, :cond_30

    if-eqz v3, :cond_30

    if-eqz v4, :cond_30

    if-nez v5, :cond_36

    .line 1056
    :cond_30
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->isDeferredUntilActive()Z

    move-result v6

    if-eqz v6, :cond_37

    :cond_36
    goto :goto_38

    :cond_37
    move v1, v2

    .line 1055
    :goto_38
    return v1
.end method

.method public isEmpty()Z
    .registers 2

    .line 833
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPending:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPendingUrgent:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPendingOffload:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1a

    const/4 v0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    :goto_1b
    return v0
.end method

.method public isIdle()Z
    .registers 2

    .line 1018
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->isActive()Z

    move-result v0

    if-nez v0, :cond_c

    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_12

    :cond_c
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->isDeferredUntilActive()Z

    move-result v0

    if-eqz v0, :cond_14

    :cond_12
    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    return v0
.end method

.method public isOutgoingEmpty()Z
    .registers 2

    .line 829
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mOutgoingBroadcasts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public isPendingManifest()Z
    .registers 2

    .line 986
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountManifest:I

    if-lez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public isPendingOrdered()Z
    .registers 2

    .line 994
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountOrdered:I

    if-lez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public isPendingResultTo()Z
    .registers 2

    .line 1002
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountResultTo:I

    if-lez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public isPendingUrgent()Z
    .registers 3

    .line 1009
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->peekNextBroadcastRecord()Lcom/android/server/am/BroadcastRecord;

    move-result-object v0

    .line 1010
    .local v0, "next":Lcom/android/server/am/BroadcastRecord;
    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lcom/android/server/am/BroadcastRecord;->isUrgent()Z

    move-result v1

    goto :goto_c

    :cond_b
    const/4 v1, 0x0

    :goto_c
    return v1
.end method

.method public isProcessWarm()Z
    .registers 2

    .line 600
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->getOnewayThread()Landroid/app/IApplicationThread;

    move-result-object v0

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->isKilled()Z

    move-result v0

    if-nez v0, :cond_16

    const/4 v0, 0x1

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    :goto_17
    return v0
.end method

.method public isRunnable()Z
    .registers 5

    .line 1080
    iget-boolean v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtInvalidated:Z

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->updateRunnableAt()V

    .line 1081
    :cond_7
    iget-wide v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAt:J

    const-wide v2, 0x7fffffffffffffffL

    cmp-long v0, v0, v2

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    return v0
.end method

.method public makeActiveIdle()V
    .registers 2

    .line 688
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActive:Lcom/android/server/am/BroadcastRecord;

    .line 689
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveIndex:I

    .line 690
    iput-boolean v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveReEnqueued:Z

    .line 691
    iput v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveCountSinceIdle:I

    .line 692
    iput v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveAssumedDeliveryCountSinceIdle:I

    .line 693
    iput-boolean v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveViaColdStart:Z

    .line 694
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->invalidateRunnableAt()V

    .line 695
    return-void
.end method

.method public makeActiveNextPending()V
    .registers 6

    .line 671
    invoke-direct {p0}, Lcom/android/server/am/BroadcastProcessQueue;->removeNextBroadcast()Lcom/android/internal/os/SomeArgs;

    move-result-object v0

    .line 672
    .local v0, "next":Lcom/android/internal/os/SomeArgs;
    iget-object v1, v0, Lcom/android/internal/os/SomeArgs;->arg1:Ljava/lang/Object;

    check-cast v1, Lcom/android/server/am/BroadcastRecord;

    iput-object v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActive:Lcom/android/server/am/BroadcastRecord;

    .line 673
    iget v1, v0, Lcom/android/internal/os/SomeArgs;->argi1:I

    iput v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveIndex:I

    .line 674
    iget v1, v0, Lcom/android/internal/os/SomeArgs;->argi2:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_16

    move v1, v3

    goto :goto_17

    :cond_16
    move v1, v2

    :goto_17
    iput-boolean v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveReEnqueued:Z

    .line 675
    iget v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveCountSinceIdle:I

    add-int/2addr v1, v3

    iput v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveCountSinceIdle:I

    .line 676
    iget v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveAssumedDeliveryCountSinceIdle:I

    .line 677
    iget-object v3, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActive:Lcom/android/server/am/BroadcastRecord;

    iget v4, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveIndex:I

    invoke-virtual {v3, v4}, Lcom/android/server/am/BroadcastRecord;->isAssumedDelivered(I)Z

    move-result v3

    add-int/2addr v1, v3

    iput v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveAssumedDeliveryCountSinceIdle:I

    .line 678
    iput-boolean v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveViaColdStart:Z

    .line 679
    iput-boolean v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveWasStopped:Z

    .line 680
    invoke-virtual {v0}, Lcom/android/internal/os/SomeArgs;->recycle()V

    .line 681
    iget-object v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActive:Lcom/android/server/am/BroadcastRecord;

    iget v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveIndex:I

    invoke-direct {p0, v1, v2}, Lcom/android/server/am/BroadcastProcessQueue;->onBroadcastDequeued(Lcom/android/server/am/BroadcastRecord;I)V

    .line 682
    return-void
.end method

.method peekNextBroadcast()Lcom/android/internal/os/SomeArgs;
    .registers 3
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 971
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->queueForNextBroadcast()Ljava/util/ArrayDeque;

    move-result-object v0

    .line 972
    .local v0, "queue":Ljava/util/ArrayDeque;, "Ljava/util/ArrayDeque<Lcom/android/internal/os/SomeArgs;>;"
    invoke-static {v0}, Lcom/android/server/am/BroadcastProcessQueue;->isQueueEmpty(Ljava/util/ArrayDeque;)Z

    move-result v1

    if-nez v1, :cond_11

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peekFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/os/SomeArgs;

    goto :goto_12

    :cond_11
    const/4 v1, 0x0

    :goto_12
    return-object v1
.end method

.method peekNextBroadcastRecord()Lcom/android/server/am/BroadcastRecord;
    .registers 3
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 977
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->queueForNextBroadcast()Ljava/util/ArrayDeque;

    move-result-object v0

    .line 978
    .local v0, "queue":Ljava/util/ArrayDeque;, "Ljava/util/ArrayDeque<Lcom/android/internal/os/SomeArgs;>;"
    invoke-static {v0}, Lcom/android/server/am/BroadcastProcessQueue;->isQueueEmpty(Ljava/util/ArrayDeque;)Z

    move-result v1

    if-nez v1, :cond_15

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peekFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/os/SomeArgs;

    iget-object v1, v1, Lcom/android/internal/os/SomeArgs;->arg1:Ljava/lang/Object;

    check-cast v1, Lcom/android/server/am/BroadcastRecord;

    goto :goto_16

    :cond_15
    const/4 v1, 0x0

    :goto_16
    return-object v1
.end method

.method queueForNextBroadcast()Ljava/util/ArrayDeque;
    .registers 5
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayDeque<",
            "Lcom/android/internal/os/SomeArgs;",
            ">;"
        }
    .end annotation

    .line 875
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPending:Ljava/util/ArrayDeque;

    iget-object v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPendingOffload:Ljava/util/ArrayDeque;

    iget v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveCountConsecutiveNormal:I

    iget-object v3, p0, Lcom/android/server/am/BroadcastProcessQueue;->constants:Lcom/android/server/am/BroadcastConstants;

    iget v3, v3, Lcom/android/server/am/BroadcastConstants;->MAX_CONSECUTIVE_NORMAL_DISPATCHES:I

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/android/server/am/BroadcastProcessQueue;->queueForNextBroadcast(Ljava/util/ArrayDeque;Ljava/util/ArrayDeque;II)Ljava/util/ArrayDeque;

    move-result-object v0

    .line 878
    .local v0, "nextNormal":Ljava/util/ArrayDeque;, "Ljava/util/ArrayDeque<Lcom/android/internal/os/SomeArgs;>;"
    iget-object v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPendingUrgent:Ljava/util/ArrayDeque;

    iget v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveCountConsecutiveUrgent:I

    iget-object v3, p0, Lcom/android/server/am/BroadcastProcessQueue;->constants:Lcom/android/server/am/BroadcastConstants;

    iget v3, v3, Lcom/android/server/am/BroadcastConstants;->MAX_CONSECUTIVE_URGENT_DISPATCHES:I

    invoke-direct {p0, v1, v0, v2, v3}, Lcom/android/server/am/BroadcastProcessQueue;->queueForNextBroadcast(Ljava/util/ArrayDeque;Ljava/util/ArrayDeque;II)Ljava/util/ArrayDeque;

    move-result-object v1

    .line 881
    .local v1, "nextBroadcastQueue":Ljava/util/ArrayDeque;, "Ljava/util/ArrayDeque<Lcom/android/internal/os/SomeArgs;>;"
    return-object v1
.end method

.method public reEnqueueActiveBroadcast()V
    .registers 5

    .line 350
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->isActive()Z

    move-result v0

    if-nez v0, :cond_7

    .line 351
    return-void

    .line 353
    :cond_7
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->getActive()Lcom/android/server/am/BroadcastRecord;

    move-result-object v0

    .line 354
    .local v0, "record":Lcom/android/server/am/BroadcastRecord;
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->getActiveIndex()I

    move-result v1

    .line 356
    .local v1, "recordIndex":I
    invoke-static {}, Lcom/android/internal/os/SomeArgs;->obtain()Lcom/android/internal/os/SomeArgs;

    move-result-object v2

    .line 357
    .local v2, "broadcastArgs":Lcom/android/internal/os/SomeArgs;
    iput-object v0, v2, Lcom/android/internal/os/SomeArgs;->arg1:Ljava/lang/Object;

    .line 358
    iput v1, v2, Lcom/android/internal/os/SomeArgs;->argi1:I

    .line 359
    const/4 v3, 0x1

    iput v3, v2, Lcom/android/internal/os/SomeArgs;->argi2:I

    .line 360
    invoke-direct {p0, v0}, Lcom/android/server/am/BroadcastProcessQueue;->getQueueForBroadcast(Lcom/android/server/am/BroadcastRecord;)Ljava/util/ArrayDeque;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/util/ArrayDeque;->addFirst(Ljava/lang/Object;)V

    .line 361
    invoke-direct {p0, v0, v1}, Lcom/android/server/am/BroadcastProcessQueue;->onBroadcastEnqueued(Lcom/android/server/am/BroadcastRecord;I)V

    .line 362
    return-void
.end method

.method removePrioritizeEarliestRequest()Z
    .registers 3

    .line 955
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountPrioritizeEarliestRequests:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountPrioritizeEarliestRequests:I

    .line 956
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountPrioritizeEarliestRequests:I

    if-nez v0, :cond_e

    .line 957
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->invalidateRunnableAt()V

    .line 958
    return v1

    .line 959
    :cond_e
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountPrioritizeEarliestRequests:I

    const/4 v1, 0x0

    if-gez v0, :cond_16

    .line 960
    iput v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountPrioritizeEarliestRequests:I

    .line 961
    return v1

    .line 963
    :cond_16
    return v1
.end method

.method public setActiveFirstLaunch(Z)V
    .registers 2
    .param p1, "activeFirstLaunch"    # Z

    .line 643
    iput-boolean p1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveFirstLaunch:Z

    .line 644
    return-void
.end method

.method public setActiveViaColdStart(Z)V
    .registers 2
    .param p1, "activeViaColdStart"    # Z

    .line 635
    iput-boolean p1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveViaColdStart:Z

    .line 636
    return-void
.end method

.method public setActiveWasStopped(Z)V
    .registers 2
    .param p1, "activeWasStopped"    # Z

    .line 639
    iput-boolean p1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveWasStopped:Z

    .line 640
    return-void
.end method

.method public setProcessAndUidState(Lcom/android/server/am/ProcessRecord;ZZ)Z
    .registers 7
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "uidForeground"    # Z
    .param p3, "processFreezable"    # Z

    .line 513
    iput-object p1, p0, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    .line 516
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCachedToString:Ljava/lang/String;

    .line 517
    iput-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCachedToShortString:Ljava/lang/String;

    .line 519
    const/4 v0, 0x0

    .line 520
    .local v0, "didSomething":Z
    const/4 v1, 0x0

    if-eqz p1, :cond_2b

    .line 521
    invoke-direct {p0, p2}, Lcom/android/server/am/BroadcastProcessQueue;->setUidForeground(Z)Z

    move-result v2

    or-int/2addr v0, v2

    .line 522
    invoke-direct {p0, p3}, Lcom/android/server/am/BroadcastProcessQueue;->setProcessFreezable(Z)Z

    move-result v2

    or-int/2addr v0, v2

    .line 523
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getActiveInstrumentation()Lcom/android/server/am/ActiveInstrumentation;

    move-result-object v2

    if-eqz v2, :cond_1c

    const/4 v1, 0x1

    :cond_1c
    invoke-direct {p0, v1}, Lcom/android/server/am/BroadcastProcessQueue;->setProcessInstrumented(Z)Z

    move-result v1

    or-int/2addr v0, v1

    .line 524
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->isPersistent()Z

    move-result v1

    invoke-direct {p0, v1}, Lcom/android/server/am/BroadcastProcessQueue;->setProcessPersistent(Z)Z

    move-result v1

    or-int/2addr v0, v1

    goto :goto_3f

    .line 526
    :cond_2b
    invoke-direct {p0, v1}, Lcom/android/server/am/BroadcastProcessQueue;->setUidForeground(Z)Z

    move-result v2

    or-int/2addr v0, v2

    .line 527
    invoke-direct {p0, v1}, Lcom/android/server/am/BroadcastProcessQueue;->setProcessFreezable(Z)Z

    move-result v2

    or-int/2addr v0, v2

    .line 528
    invoke-direct {p0, v1}, Lcom/android/server/am/BroadcastProcessQueue;->setProcessInstrumented(Z)Z

    move-result v2

    or-int/2addr v0, v2

    .line 529
    invoke-direct {p0, v1}, Lcom/android/server/am/BroadcastProcessQueue;->setProcessPersistent(Z)Z

    move-result v1

    or-int/2addr v0, v1

    .line 531
    :goto_3f
    return v0
.end method

.method setTimeoutScheduled(Z)V
    .registers 2
    .param p1, "timeoutScheduled"    # Z

    .line 1455
    iput-boolean p1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mTimeoutScheduled:Z

    .line 1456
    return-void
.end method

.method shouldBeDeferred()Z
    .registers 4
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1348
    iget-boolean v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtInvalidated:Z

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->updateRunnableAt()V

    .line 1349
    :cond_7
    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtReason:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_12

    iget v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtReason:I

    const/16 v2, 0x8

    if-ne v0, v2, :cond_13

    :cond_12
    goto :goto_14

    :cond_13
    const/4 v1, 0x0

    :goto_14
    return v1
.end method

.method timeoutScheduled()Z
    .registers 2

    .line 1462
    iget-boolean v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mTimeoutScheduled:Z

    return v0
.end method

.method public toShortString()Ljava/lang/String;
    .registers 3

    .line 1474
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCachedToShortString:Ljava/lang/String;

    if-nez v0, :cond_4b

    .line 1475
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1476
    iget-object v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    if-eqz v1, :cond_28

    iget-object v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v1}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_2a

    :cond_28
    const-string v1, "?"

    :goto_2a
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->processName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->uid:I

    .line 1477
    invoke-static {v1}, Landroid/os/UserHandle;->formatUid(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCachedToShortString:Ljava/lang/String;

    .line 1479
    :cond_4b
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCachedToShortString:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 1467
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCachedToString:Ljava/lang/String;

    if-nez v0, :cond_21

    .line 1468
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "BroadcastProcessQueue{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->toShortString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCachedToString:Ljava/lang/String;

    .line 1470
    :cond_21
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCachedToString:Ljava/lang/String;

    return-object v0
.end method

.method public traceActiveBegin()V
    .registers 6

    .line 803
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->runningTraceTrackName:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActive:Lcom/android/server/am/BroadcastRecord;

    .line 804
    invoke-virtual {v2}, Lcom/android/server/am/BroadcastRecord;->toShortString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " scheduled"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    .line 803
    const-wide/16 v3, 0x40

    invoke-static {v3, v4, v0, v1, v2}, Landroid/os/Trace;->asyncTraceForTrackBegin(JLjava/lang/String;Ljava/lang/String;I)V

    .line 805
    return-void
.end method

.method public traceActiveEnd()V
    .registers 5

    .line 808
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->runningTraceTrackName:Ljava/lang/String;

    .line 809
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    .line 808
    const-wide/16 v2, 0x40

    invoke-static {v2, v3, v0, v1}, Landroid/os/Trace;->asyncTraceForTrackEnd(JLjava/lang/String;I)V

    .line 810
    return-void
.end method

.method public traceProcessEnd()V
    .registers 5

    .line 798
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->runningTraceTrackName:Ljava/lang/String;

    .line 799
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    .line 798
    const-wide/16 v2, 0x40

    invoke-static {v2, v3, v0, v1}, Landroid/os/Trace;->asyncTraceForTrackEnd(JLjava/lang/String;I)V

    .line 800
    return-void
.end method

.method public traceProcessRunningBegin()V
    .registers 6

    .line 793
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->runningTraceTrackName:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 794
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->toShortString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " running"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    .line 793
    const-wide/16 v3, 0x40

    invoke-static {v3, v4, v0, v1, v2}, Landroid/os/Trace;->asyncTraceForTrackBegin(JLjava/lang/String;Ljava/lang/String;I)V

    .line 795
    return-void
.end method

.method public traceProcessStartingBegin()V
    .registers 6

    .line 788
    iget-object v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->runningTraceTrackName:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 789
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->toShortString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " starting"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    .line 788
    const-wide/16 v3, 0x40

    invoke-static {v3, v4, v0, v1, v2}, Landroid/os/Trace;->asyncTraceForTrackBegin(JLjava/lang/String;Ljava/lang/String;I)V

    .line 790
    return-void
.end method

.method updateDeferredStates(Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;)V
    .registers 6
    .param p1, "applyConsumer"    # Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "clearConsumer"    # Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1321
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->shouldBeDeferred()Z

    move-result v0

    .line 1323
    .local v0, "wantDeferredStates":Z
    iget-boolean v1, p0, Lcom/android/server/am/BroadcastProcessQueue;->mLastDeferredStates:Z

    if-eq v1, v0, :cond_1e

    .line 1324
    iput-boolean v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mLastDeferredStates:Z

    .line 1325
    const/4 v1, 0x0

    if-eqz v0, :cond_16

    .line 1326
    new-instance v2, Lcom/android/server/am/BroadcastProcessQueue$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lcom/android/server/am/BroadcastProcessQueue$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p0, v2, p1, v1}, Lcom/android/server/am/BroadcastProcessQueue;->forEachMatchingBroadcast(Lcom/android/server/am/BroadcastProcessQueue$BroadcastPredicate;Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;Z)Z

    goto :goto_1e

    .line 1330
    :cond_16
    new-instance v2, Lcom/android/server/am/BroadcastProcessQueue$$ExternalSyntheticLambda2;

    invoke-direct {v2}, Lcom/android/server/am/BroadcastProcessQueue$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {p0, v2, p2, v1}, Lcom/android/server/am/BroadcastProcessQueue;->forEachMatchingBroadcast(Lcom/android/server/am/BroadcastProcessQueue$BroadcastPredicate;Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;Z)Z

    .line 1335
    :cond_1e
    :goto_1e
    return-void
.end method

.method updateRunnableAt()V
    .registers 14

    .line 1196
    iget-boolean v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtInvalidated:Z

    if-nez v0, :cond_5

    return-void

    .line 1197
    :cond_5
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtInvalidated:Z

    .line 1199
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->peekNextBroadcast()Lcom/android/internal/os/SomeArgs;

    move-result-object v1

    .line 1200
    .local v1, "next":Lcom/android/internal/os/SomeArgs;
    const-wide v2, 0x7fffffffffffffffL

    if-eqz v1, :cond_180

    .line 1201
    iget-object v0, v1, Lcom/android/internal/os/SomeArgs;->arg1:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/am/BroadcastRecord;

    .line 1202
    .local v0, "r":Lcom/android/server/am/BroadcastRecord;
    iget v4, v1, Lcom/android/internal/os/SomeArgs;->argi1:I

    .line 1203
    .local v4, "index":I
    iget-wide v5, v0, Lcom/android/server/am/BroadcastRecord;->enqueueTime:J

    .line 1205
    .local v5, "runnableAt":J
    invoke-virtual {v0, v4}, Lcom/android/server/am/BroadcastRecord;->isBlocked(I)Z

    move-result v7

    if-eqz v7, :cond_27

    .line 1206
    iput-wide v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAt:J

    .line 1207
    const/4 v2, 0x4

    iput v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtReason:I

    .line 1208
    return-void

    .line 1211
    :cond_27
    iget-wide v7, p0, Lcom/android/server/am/BroadcastProcessQueue;->mForcedDelayedDurationMs:J

    const-wide/16 v9, 0x0

    cmp-long v7, v7, v9

    if-lez v7, :cond_39

    .line 1212
    iget-wide v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mForcedDelayedDurationMs:J

    add-long/2addr v2, v5

    iput-wide v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAt:J

    .line 1213
    const/4 v2, 0x7

    iput v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtReason:I

    goto/16 :goto_15a

    .line 1214
    :cond_39
    iget v7, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountForeground:I

    iget v8, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountForegroundDeferred:I

    const/16 v9, 0xa

    if-le v7, v8, :cond_4c

    .line 1215
    iget-object v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->constants:Lcom/android/server/am/BroadcastConstants;

    iget-wide v2, v2, Lcom/android/server/am/BroadcastConstants;->DELAY_URGENT_MILLIS:J

    add-long/2addr v2, v5

    iput-wide v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAt:J

    .line 1216
    iput v9, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtReason:I

    goto/16 :goto_15a

    .line 1217
    :cond_4c
    iget v7, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountInteractive:I

    if-lez v7, :cond_5d

    .line 1218
    iget-object v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->constants:Lcom/android/server/am/BroadcastConstants;

    iget-wide v2, v2, Lcom/android/server/am/BroadcastConstants;->DELAY_URGENT_MILLIS:J

    add-long/2addr v2, v5

    iput-wide v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAt:J

    .line 1219
    const/16 v2, 0xe

    iput v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtReason:I

    goto/16 :goto_15a

    .line 1220
    :cond_5d
    iget v7, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountInstrumented:I

    if-lez v7, :cond_6e

    .line 1221
    iget-object v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->constants:Lcom/android/server/am/BroadcastConstants;

    iget-wide v2, v2, Lcom/android/server/am/BroadcastConstants;->DELAY_URGENT_MILLIS:J

    add-long/2addr v2, v5

    iput-wide v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAt:J

    .line 1222
    const/16 v2, 0x10

    iput v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtReason:I

    goto/16 :goto_15a

    .line 1223
    :cond_6e
    iget-boolean v7, p0, Lcom/android/server/am/BroadcastProcessQueue;->mProcessInstrumented:Z

    if-eqz v7, :cond_7e

    .line 1224
    iget-object v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->constants:Lcom/android/server/am/BroadcastConstants;

    iget-wide v2, v2, Lcom/android/server/am/BroadcastConstants;->DELAY_URGENT_MILLIS:J

    add-long/2addr v2, v5

    iput-wide v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAt:J

    .line 1225
    const/4 v2, 0x5

    iput v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtReason:I

    goto/16 :goto_15a

    .line 1226
    :cond_7e
    iget-boolean v7, p0, Lcom/android/server/am/BroadcastProcessQueue;->mUidForeground:Z

    if-eqz v7, :cond_8f

    .line 1227
    iget-object v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->constants:Lcom/android/server/am/BroadcastConstants;

    iget-wide v2, v2, Lcom/android/server/am/BroadcastConstants;->DELAY_FOREGROUND_PROC_MILLIS:J

    add-long/2addr v2, v5

    iput-wide v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAt:J

    .line 1228
    const/16 v2, 0x12

    iput v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtReason:I

    goto/16 :goto_15a

    .line 1229
    :cond_8f
    iget-object v7, p0, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    const/4 v8, 0x2

    if-eqz v7, :cond_a9

    iget-object v7, p0, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v7}, Lcom/android/server/am/ProcessRecord;->getSetProcState()I

    move-result v7

    if-ne v7, v8, :cond_a9

    .line 1232
    iget-object v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->constants:Lcom/android/server/am/BroadcastConstants;

    iget-wide v2, v2, Lcom/android/server/am/BroadcastConstants;->DELAY_FOREGROUND_PROC_MILLIS:J

    add-long/2addr v2, v5

    iput-wide v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAt:J

    .line 1233
    const/16 v2, 0x14

    iput v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtReason:I

    goto/16 :goto_15a

    .line 1234
    :cond_a9
    iget-boolean v7, p0, Lcom/android/server/am/BroadcastProcessQueue;->mProcessPersistent:Z

    if-eqz v7, :cond_b9

    .line 1235
    iget-object v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->constants:Lcom/android/server/am/BroadcastConstants;

    iget-wide v2, v2, Lcom/android/server/am/BroadcastConstants;->DELAY_PERSISTENT_PROC_MILLIS:J

    add-long/2addr v2, v5

    iput-wide v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAt:J

    .line 1236
    const/4 v2, 0x6

    iput v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtReason:I

    goto/16 :goto_15a

    .line 1237
    :cond_b9
    iget v7, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountOrdered:I

    if-lez v7, :cond_c5

    .line 1238
    iput-wide v5, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAt:J

    .line 1239
    const/16 v2, 0xb

    iput v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtReason:I

    goto/16 :goto_15a

    .line 1240
    :cond_c5
    iget v7, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountAlarm:I

    if-lez v7, :cond_d1

    .line 1241
    iput-wide v5, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAt:J

    .line 1242
    const/16 v2, 0xc

    iput v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtReason:I

    goto/16 :goto_15a

    .line 1243
    :cond_d1
    iget v7, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountPrioritized:I

    iget v10, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountPrioritizedDeferred:I

    const/16 v11, 0xd

    if-le v7, v10, :cond_df

    .line 1244
    iput-wide v5, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAt:J

    .line 1245
    iput v11, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtReason:I

    goto/16 :goto_15a

    .line 1246
    :cond_df
    iget v7, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountManifest:I

    if-lez v7, :cond_eb

    .line 1247
    iput-wide v5, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAt:J

    .line 1248
    const/16 v2, 0x11

    iput v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtReason:I

    goto/16 :goto_15a

    .line 1249
    :cond_eb
    iget-boolean v7, p0, Lcom/android/server/am/BroadcastProcessQueue;->mProcessFreezable:Z

    const/16 v10, 0xf

    if-eqz v7, :cond_139

    .line 1250
    iget-boolean v7, v0, Lcom/android/server/am/BroadcastRecord;->deferUntilActive:Z

    const/4 v8, 0x1

    if-eqz v7, :cond_12f

    .line 1252
    iget v7, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountDeferred:I

    iget v12, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountEnqueued:I

    if-ne v7, v12, :cond_103

    .line 1253
    iput-wide v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAt:J

    .line 1254
    const/16 v2, 0x8

    iput v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtReason:I

    goto :goto_15a

    .line 1259
    :cond_103
    invoke-virtual {v0}, Lcom/android/server/am/BroadcastRecord;->isForeground()Z

    move-result v2

    if-eqz v2, :cond_113

    .line 1260
    iget-object v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->constants:Lcom/android/server/am/BroadcastConstants;

    iget-wide v2, v2, Lcom/android/server/am/BroadcastConstants;->DELAY_URGENT_MILLIS:J

    add-long/2addr v2, v5

    iput-wide v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAt:J

    .line 1261
    iput v9, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtReason:I

    goto :goto_15a

    .line 1262
    :cond_113
    iget-boolean v2, v0, Lcom/android/server/am/BroadcastRecord;->prioritized:Z

    if-eqz v2, :cond_11c

    .line 1263
    iput-wide v5, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAt:J

    .line 1264
    iput v11, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtReason:I

    goto :goto_15a

    .line 1265
    :cond_11c
    iget-object v2, v0, Lcom/android/server/am/BroadcastRecord;->resultTo:Landroid/content/IIntentReceiver;

    if-eqz v2, :cond_125

    .line 1266
    iput-wide v5, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAt:J

    .line 1267
    iput v10, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtReason:I

    goto :goto_15a

    .line 1269
    :cond_125
    iget-object v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->constants:Lcom/android/server/am/BroadcastConstants;

    iget-wide v2, v2, Lcom/android/server/am/BroadcastConstants;->DELAY_CACHED_MILLIS:J

    add-long/2addr v2, v5

    iput-wide v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAt:J

    .line 1270
    iput v8, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtReason:I

    goto :goto_15a

    .line 1275
    :cond_12f
    iget-object v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->constants:Lcom/android/server/am/BroadcastConstants;

    iget-wide v2, v2, Lcom/android/server/am/BroadcastConstants;->DELAY_CACHED_MILLIS:J

    add-long/2addr v2, v5

    iput-wide v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAt:J

    .line 1276
    iput v8, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtReason:I

    goto :goto_15a

    .line 1278
    :cond_139
    iget v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mCountResultTo:I

    if-lez v2, :cond_142

    .line 1281
    iput-wide v5, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAt:J

    .line 1282
    iput v10, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtReason:I

    goto :goto_15a

    .line 1283
    :cond_142
    iget v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->uid:I

    invoke-static {v2}, Landroid/os/UserHandle;->isCore(I)Z

    move-result v2

    if-eqz v2, :cond_151

    .line 1284
    iput-wide v5, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAt:J

    .line 1285
    const/16 v2, 0x13

    iput v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtReason:I

    goto :goto_15a

    .line 1287
    :cond_151
    iget-object v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->constants:Lcom/android/server/am/BroadcastConstants;

    iget-wide v2, v2, Lcom/android/server/am/BroadcastConstants;->DELAY_NORMAL_MILLIS:J

    add-long/2addr v2, v5

    iput-wide v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAt:J

    .line 1288
    iput v8, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtReason:I

    .line 1293
    :goto_15a
    iget-object v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPending:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->size()I

    move-result v2

    iget-object v3, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPendingUrgent:Ljava/util/ArrayDeque;

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->size()I

    move-result v3

    add-int/2addr v2, v3

    iget-object v3, p0, Lcom/android/server/am/BroadcastProcessQueue;->mPendingOffload:Ljava/util/ArrayDeque;

    .line 1294
    invoke-virtual {v3}, Ljava/util/ArrayDeque;->size()I

    move-result v3

    add-int/2addr v2, v3

    iget-object v3, p0, Lcom/android/server/am/BroadcastProcessQueue;->constants:Lcom/android/server/am/BroadcastConstants;

    iget v3, v3, Lcom/android/server/am/BroadcastConstants;->MAX_PENDING_BROADCASTS:I

    if-lt v2, v3, :cond_17f

    .line 1295
    iget-wide v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAt:J

    invoke-static {v2, v3, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAt:J

    .line 1296
    const/4 v2, 0x3

    iput v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtReason:I

    .line 1307
    .end local v0    # "r":Lcom/android/server/am/BroadcastRecord;
    .end local v4    # "index":I
    .end local v5    # "runnableAt":J
    :cond_17f
    goto :goto_184

    .line 1308
    :cond_180
    iput-wide v2, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAt:J

    .line 1309
    iput v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mRunnableAtReason:I

    .line 1311
    :goto_184
    return-void
.end method

.method public wasActiveBroadcastReEnqueued()Z
    .registers 2

    .line 699
    invoke-static {}, Lcom/android/server/am/Flags;->avoidRepeatedBcastReEnqueues()Z

    .line 702
    iget-boolean v0, p0, Lcom/android/server/am/BroadcastProcessQueue;->mActiveReEnqueued:Z

    return v0
.end method
