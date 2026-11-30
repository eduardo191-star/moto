.class Lcom/android/server/uwb/UwbShellCommand$SessionInfo;
.super Ljava/lang/Object;
.source "UwbShellCommand.java"


# instance fields
.field public final isRadarSession:Z

.field public final lastRangingReports:Ljava/util/ArrayDeque;

.field public final openRangingParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

.field public final rangingClosedFuture:Ljava/util/concurrent/CompletableFuture;

.field public final rangingOpenedFuture:Ljava/util/concurrent/CompletableFuture;

.field public final rangingReconfiguredFuture:Ljava/util/concurrent/CompletableFuture;

.field public final rangingStartedFuture:Ljava/util/concurrent/CompletableFuture;

.field public final rangingStoppedFuture:Ljava/util/concurrent/CompletableFuture;

.field public final sessionHandle:Landroid/uwb/SessionHandle;

.field public final sessionId:I

.field public final uwbRangingCbs:Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;


# direct methods
.method constructor <init>(Lcom/android/server/uwb/UwbShellCommand;ILandroid/uwb/SessionHandle;Lcom/android/x/uwb/com/google/uwb/support/base/Params;Ljava/io/PrintWriter;Z)V
    .registers 16

    .line 513
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 502
    new-instance p1, Ljava/util/ArrayDeque;

    const/16 v0, 0x14

    invoke-direct {p1, v0}, Ljava/util/ArrayDeque;-><init>(I)V

    iput-object p1, p0, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->lastRangingReports:Ljava/util/ArrayDeque;

    .line 505
    new-instance v4, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v4}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    iput-object v4, p0, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->rangingOpenedFuture:Ljava/util/concurrent/CompletableFuture;

    .line 506
    new-instance v5, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v5}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    iput-object v5, p0, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->rangingStartedFuture:Ljava/util/concurrent/CompletableFuture;

    .line 507
    new-instance v6, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v6}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    iput-object v6, p0, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->rangingStoppedFuture:Ljava/util/concurrent/CompletableFuture;

    .line 508
    new-instance v7, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v7}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    iput-object v7, p0, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->rangingClosedFuture:Ljava/util/concurrent/CompletableFuture;

    .line 509
    new-instance v8, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v8}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    iput-object v8, p0, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->rangingReconfiguredFuture:Ljava/util/concurrent/CompletableFuture;

    .line 514
    iput p2, p0, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->sessionId:I

    .line 515
    iput-object p3, p0, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->sessionHandle:Landroid/uwb/SessionHandle;

    .line 516
    iput-object p4, p0, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->openRangingParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    .line 517
    iput-boolean p6, p0, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->isRadarSession:Z

    .line 518
    new-instance v1, Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;

    move-object v2, p0

    move-object v3, p5

    invoke-direct/range {v1 .. v8}, Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;-><init>(Lcom/android/server/uwb/UwbShellCommand$SessionInfo;Ljava/io/PrintWriter;Ljava/util/concurrent/CompletableFuture;Ljava/util/concurrent/CompletableFuture;Ljava/util/concurrent/CompletableFuture;Ljava/util/concurrent/CompletableFuture;Ljava/util/concurrent/CompletableFuture;)V

    iput-object v1, v2, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->uwbRangingCbs:Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;

    return-void
.end method


# virtual methods
.method public addRangingReport(Landroid/uwb/RangingReport;)V
    .registers 4

    .line 524
    iget-object v0, p0, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->lastRangingReports:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v0

    const/16 v1, 0x14

    if-ne v0, v1, :cond_f

    .line 525
    iget-object v0, p0, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->lastRangingReports:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->remove()Ljava/lang/Object;

    .line 527
    :cond_f
    iget-object p0, p0, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->lastRangingReports:Ljava/util/ArrayDeque;

    invoke-virtual {p0, p1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    return-void
.end method
