.class final Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;
.super Landroid/uwb/IUwbRangingCallbacks$Stub;
.source "UwbShellCommand.java"


# instance fields
.field private final mPw:Ljava/io/PrintWriter;

.field private final mRangingClosedFuture:Ljava/util/concurrent/CompletableFuture;

.field private final mRangingOpenedFuture:Ljava/util/concurrent/CompletableFuture;

.field private final mRangingReconfiguredFuture:Ljava/util/concurrent/CompletableFuture;

.field private final mRangingStartedFuture:Ljava/util/concurrent/CompletableFuture;

.field private final mRangingStoppedFuture:Ljava/util/concurrent/CompletableFuture;

.field private final mSessionInfo:Lcom/android/server/uwb/UwbShellCommand$SessionInfo;


# direct methods
.method constructor <init>(Lcom/android/server/uwb/UwbShellCommand$SessionInfo;Ljava/io/PrintWriter;Ljava/util/concurrent/CompletableFuture;Ljava/util/concurrent/CompletableFuture;Ljava/util/concurrent/CompletableFuture;Ljava/util/concurrent/CompletableFuture;Ljava/util/concurrent/CompletableFuture;)V
    .registers 8

    .line 342
    invoke-direct {p0}, Landroid/uwb/IUwbRangingCallbacks$Stub;-><init>()V

    .line 343
    iput-object p1, p0, Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;->mSessionInfo:Lcom/android/server/uwb/UwbShellCommand$SessionInfo;

    .line 344
    iput-object p2, p0, Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;->mPw:Ljava/io/PrintWriter;

    .line 345
    iput-object p3, p0, Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;->mRangingOpenedFuture:Ljava/util/concurrent/CompletableFuture;

    .line 346
    iput-object p4, p0, Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;->mRangingStartedFuture:Ljava/util/concurrent/CompletableFuture;

    .line 347
    iput-object p5, p0, Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;->mRangingStoppedFuture:Ljava/util/concurrent/CompletableFuture;

    .line 348
    iput-object p6, p0, Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;->mRangingClosedFuture:Ljava/util/concurrent/CompletableFuture;

    .line 349
    iput-object p7, p0, Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;->mRangingReconfiguredFuture:Ljava/util/concurrent/CompletableFuture;

    return-void
.end method


# virtual methods
.method public onControleeAddFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V
    .registers 4

    .line 0
    return-void
.end method

.method public onControleeAdded(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 3

    .line 0
    return-void
.end method

.method public onControleeRemoveFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V
    .registers 4

    .line 0
    return-void
.end method

.method public onControleeRemoved(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 3

    .line 0
    return-void
.end method

.method public onControleeRoleChanged(Landroid/uwb/SessionHandle;I)V
    .registers 3

    .line 0
    return-void
.end method

.method public onDataReceiveFailed(Landroid/uwb/SessionHandle;Landroid/uwb/UwbAddress;ILandroid/os/PersistableBundle;)V
    .registers 5

    .line 0
    return-void
.end method

.method public onDataReceived(Landroid/uwb/SessionHandle;Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;[B)V
    .registers 5

    .line 0
    return-void
.end method

.method public onDataSendFailed(Landroid/uwb/SessionHandle;Landroid/uwb/UwbAddress;ILandroid/os/PersistableBundle;)V
    .registers 5

    .line 0
    return-void
.end method

.method public onDataSent(Landroid/uwb/SessionHandle;Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;)V
    .registers 4

    .line 0
    return-void
.end method

.method public onDataTransferPhaseConfigFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V
    .registers 4

    .line 0
    return-void
.end method

.method public onDataTransferPhaseConfigured(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 3

    .line 0
    return-void
.end method

.method public onHybridSessionControleeConfigurationFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V
    .registers 4

    .line 0
    return-void
.end method

.method public onHybridSessionControleeConfigured(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 3

    .line 0
    return-void
.end method

.method public onHybridSessionControllerConfigurationFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V
    .registers 4

    .line 0
    return-void
.end method

.method public onHybridSessionControllerConfigured(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 3

    .line 0
    return-void
.end method

.method public onLogicalLinkClosed(Landroid/uwb/SessionHandle;II)V
    .registers 4

    .line 0
    return-void
.end method

.method public onLogicalLinkClosureFailed(Landroid/uwb/SessionHandle;II)V
    .registers 4

    .line 0
    return-void
.end method

.method public onLogicalLinkCreated(Landroid/uwb/SessionHandle;Landroid/uwb/LogicalLinkCreationParams;I)V
    .registers 4

    .line 0
    return-void
.end method

.method public onLogicalLinkCreationFailed(Landroid/uwb/SessionHandle;Landroid/uwb/LogicalLinkCreationParams;I)V
    .registers 4

    .line 0
    return-void
.end method

.method public onRangingClosed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V
    .registers 6

    .line 405
    iget-object p1, p0, Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;->mPw:Ljava/io/PrintWriter;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Ranging session closed with reason: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " and params: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 406
    invoke-static {p3}, Lcom/android/server/uwb/UwbShellCommand;->-$$Nest$smbundleToString(Landroid/os/PersistableBundle;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 405
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 407
    invoke-static {}, Lcom/android/server/uwb/UwbShellCommand;->-$$Nest$sfgetsSessionIdToInfo()Ljava/util/Map;

    move-result-object p1

    iget-object p2, p0, Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;->mSessionInfo:Lcom/android/server/uwb/UwbShellCommand$SessionInfo;

    iget p2, p2, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->sessionId:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 408
    iget-object p0, p0, Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;->mRangingClosedFuture:Ljava/util/concurrent/CompletableFuture;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    return-void
.end method

.method public onRangingOpenFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V
    .registers 6

    .line 359
    iget-object p1, p0, Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;->mPw:Ljava/io/PrintWriter;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Ranging session open failed with reason: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " and params: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 360
    invoke-static {p3}, Lcom/android/server/uwb/UwbShellCommand;->-$$Nest$smbundleToString(Landroid/os/PersistableBundle;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 359
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 361
    iget-object p0, p0, Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;->mRangingOpenedFuture:Ljava/util/concurrent/CompletableFuture;

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    return-void
.end method

.method public onRangingOpened(Landroid/uwb/SessionHandle;)V
    .registers 3

    .line 353
    iget-object p1, p0, Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;->mPw:Ljava/io/PrintWriter;

    const-string v0, "Ranging session opened"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 354
    iget-object p0, p0, Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;->mRangingOpenedFuture:Ljava/util/concurrent/CompletableFuture;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    return-void
.end method

.method public onRangingPauseFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V
    .registers 4

    .line 0
    return-void
.end method

.method public onRangingPaused(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 3

    .line 0
    return-void
.end method

.method public onRangingReconfigureFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V
    .registers 6

    .line 383
    iget-object p1, p0, Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;->mPw:Ljava/io/PrintWriter;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Ranging reconfigure failed with reason: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " and params: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 384
    invoke-static {p3}, Lcom/android/server/uwb/UwbShellCommand;->-$$Nest$smbundleToString(Landroid/os/PersistableBundle;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 383
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 385
    iget-object p0, p0, Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;->mRangingReconfiguredFuture:Ljava/util/concurrent/CompletableFuture;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    return-void
.end method

.method public onRangingReconfigured(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 5

    .line 377
    iget-object p1, p0, Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;->mPw:Ljava/io/PrintWriter;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Ranging reconfigured with params: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Lcom/android/server/uwb/UwbShellCommand;->-$$Nest$smbundleToString(Landroid/os/PersistableBundle;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 378
    iget-object p0, p0, Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;->mRangingReconfiguredFuture:Ljava/util/concurrent/CompletableFuture;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    return-void
.end method

.method public onRangingResult(Landroid/uwb/SessionHandle;Landroid/uwb/RangingReport;)V
    .registers 5

    .line 412
    iget-object p1, p0, Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;->mPw:Ljava/io/PrintWriter;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Ranging Result: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 413
    iget-object p0, p0, Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;->mSessionInfo:Lcom/android/server/uwb/UwbShellCommand$SessionInfo;

    invoke-virtual {p0, p2}, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->addRangingReport(Landroid/uwb/RangingReport;)V

    return-void
.end method

.method public onRangingResumeFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V
    .registers 4

    .line 0
    return-void
.end method

.method public onRangingResumed(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 3

    .line 0
    return-void
.end method

.method public onRangingRoundsUpdateDtTagStatus(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 3

    .line 0
    return-void
.end method

.method public onRangingStartFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V
    .registers 6

    .line 371
    iget-object p1, p0, Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;->mPw:Ljava/io/PrintWriter;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Ranging session start failed with reason: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " and params: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 372
    invoke-static {p3}, Lcom/android/server/uwb/UwbShellCommand;->-$$Nest$smbundleToString(Landroid/os/PersistableBundle;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 371
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 373
    iget-object p0, p0, Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;->mRangingStartedFuture:Ljava/util/concurrent/CompletableFuture;

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    return-void
.end method

.method public onRangingStarted(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 5

    .line 365
    iget-object p1, p0, Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;->mPw:Ljava/io/PrintWriter;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Ranging session started with params: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Lcom/android/server/uwb/UwbShellCommand;->-$$Nest$smbundleToString(Landroid/os/PersistableBundle;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 366
    iget-object p0, p0, Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;->mRangingStartedFuture:Ljava/util/concurrent/CompletableFuture;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    return-void
.end method

.method public onRangingStopFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V
    .registers 6

    .line 398
    iget-object p1, p0, Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;->mPw:Ljava/io/PrintWriter;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Ranging session stop failed with reason: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " and params: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 399
    invoke-static {p3}, Lcom/android/server/uwb/UwbShellCommand;->-$$Nest$smbundleToString(Landroid/os/PersistableBundle;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 398
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 400
    iget-object p0, p0, Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;->mRangingStoppedFuture:Ljava/util/concurrent/CompletableFuture;

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    return-void
.end method

.method public onRangingStopped(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V
    .registers 6

    .line 391
    iget-object p1, p0, Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;->mPw:Ljava/io/PrintWriter;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Ranging session stopped with reason: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " and params: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 392
    invoke-static {p3}, Lcom/android/server/uwb/UwbShellCommand;->-$$Nest$smbundleToString(Landroid/os/PersistableBundle;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 391
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 393
    iget-object p0, p0, Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;->mRangingStoppedFuture:Ljava/util/concurrent/CompletableFuture;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    return-void
.end method

.method public onRemoteLogicalLinkRequested(Landroid/uwb/SessionHandle;Landroid/uwb/LogicalLinkConnectionRequest;)V
    .registers 3

    .line 0
    return-void
.end method

.method public onServiceConnected(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 3

    .line 0
    return-void
.end method

.method public onServiceDiscovered(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 3

    .line 0
    return-void
.end method
