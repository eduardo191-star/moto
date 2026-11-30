.class Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;
.super Ljava/lang/Object;
.source "RangingDevice.java"

# interfaces
.implements Landroid/uwb/RangingSession$Callback;


# instance fields
.field final synthetic this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

.field final synthetic val$callback:Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;


# direct methods
.method public static synthetic $r8$lambda$7DGWZAuoEkCi3m4vbhUm94FOKvw(Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->lambda$onControleeRemoved$5(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Kc5Wsst30CS7O0hK8iYKKFVGUR8(Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->lambda$onOpenFailed$0(Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$NO4znaJDjO535rASOfVwXB32mgQ(Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;Landroid/uwb/RangingReport;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->lambda$onReportReceived$4(Landroid/uwb/RangingReport;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)V

    return-void
.end method

.method public static synthetic $r8$lambda$RI691WwsvZabzGpaz-5Kv2bbWMk(Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->lambda$onStartFailed$1(Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$T1oGyk7l3aw3jx653uKSFNIaoI8(Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;Lcom/android/ranging/uwb/backend/internal/UwbDevice;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->lambda$onClosed$3(Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;Lcom/android/ranging/uwb/backend/internal/UwbDevice;)V

    return-void
.end method

.method public static synthetic $r8$lambda$b62DJYDiaK9xgSrWoe1081nSgPc(Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;Lcom/android/ranging/uwb/backend/internal/UwbDevice;I)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->lambda$onStopped$2(Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;Lcom/android/ranging/uwb/backend/internal/UwbDevice;I)V

    return-void
.end method

.method constructor <init>(Lcom/android/ranging/uwb/backend/internal/RangingDevice;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)V
    .registers 3

    .line 306
    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    iput-object p2, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->val$callback:Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$onClosed$3(Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;Lcom/android/ranging/uwb/backend/internal/UwbDevice;)V
    .registers 5

    .line 399
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    invoke-static {p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->-$$Nest$fgetmIsRanging(Lcom/android/ranging/uwb/backend/internal/RangingDevice;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p0

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x6

    .line 400
    invoke-interface {p1, p2, p0}, Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;->onRangingSuspended(Lcom/android/ranging/uwb/backend/internal/UwbDevice;I)V

    :cond_12
    return-void
.end method

.method private synthetic lambda$onControleeRemoved$5(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)V
    .registers 5

    .line 444
    invoke-virtual {p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;->getAddress()Landroid/uwb/UwbAddress;

    move-result-object v0

    invoke-virtual {v0}, Landroid/uwb/UwbAddress;->toBytes()[B

    move-result-object v0

    .line 447
    iget-object v1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    iget-object v1, v1, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mUwbFeatureFlags:Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;

    invoke-virtual {v1}, Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;->isReversedByteOrderFiraParams()Z

    move-result v1

    if-eqz v1, :cond_16

    .line 448
    invoke-static {v0}, Lcom/android/ranging/uwb/backend/internal/Conversions;->getReverseBytes([B)[B

    move-result-object v0

    .line 446
    :cond_16
    invoke-static {v0}, Lcom/android/ranging/uwb/backend/internal/UwbDevice;->createForAddress([B)Lcom/android/ranging/uwb/backend/internal/UwbDevice;

    move-result-object v0

    .line 451
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    invoke-virtual {p0, v0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->handlePeerDisconnected(Lcom/android/ranging/uwb/backend/internal/UwbDevice;)V

    .line 454
    invoke-virtual {p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;->getReason()I

    move-result p0

    .line 453
    invoke-static {p0}, Lcom/android/ranging/uwb/backend/internal/Conversions;->toPeerDisconnectedReason(I)I

    move-result p0

    .line 452
    invoke-interface {p2, v0, p0}, Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;->onPeerDisconnected(Lcom/android/ranging/uwb/backend/internal/UwbDevice;I)V

    return-void
.end method

.method private synthetic lambda$onOpenFailed$0(Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;I)V
    .registers 3

    .line 325
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    invoke-static {p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->-$$Nest$mgetUwbDevice(Lcom/android/ranging/uwb/backend/internal/RangingDevice;)Lcom/android/ranging/uwb/backend/internal/UwbDevice;

    move-result-object p0

    invoke-interface {p1, p0, p2}, Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;->onRangingSuspended(Lcom/android/ranging/uwb/backend/internal/UwbDevice;I)V

    return-void
.end method

.method private synthetic lambda$onReportReceived$4(Landroid/uwb/RangingReport;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)V
    .registers 3

    .line 413
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    invoke-static {p0, p1, p2}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->-$$Nest$monRangingDataReceived(Lcom/android/ranging/uwb/backend/internal/RangingDevice;Landroid/uwb/RangingReport;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)V

    return-void
.end method

.method private synthetic lambda$onStartFailed$1(Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;I)V
    .registers 3

    .line 348
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    invoke-static {p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->-$$Nest$mgetUwbDevice(Lcom/android/ranging/uwb/backend/internal/RangingDevice;)Lcom/android/ranging/uwb/backend/internal/UwbDevice;

    move-result-object p0

    invoke-interface {p1, p0, p2}, Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;->onRangingSuspended(Lcom/android/ranging/uwb/backend/internal/UwbDevice;I)V

    return-void
.end method

.method private synthetic lambda$onStopped$2(Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;Lcom/android/ranging/uwb/backend/internal/UwbDevice;I)V
    .registers 5

    .line 375
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    invoke-static {p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->-$$Nest$fgetmIsRanging(Lcom/android/ranging/uwb/backend/internal/RangingDevice;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 376
    invoke-interface {p1, p2, p3}, Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;->onRangingSuspended(Lcom/android/ranging/uwb/backend/internal/UwbDevice;I)V

    return-void
.end method


# virtual methods
.method public onClosed(ILandroid/os/PersistableBundle;)V
    .registers 5

    .line 396
    iget-object p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    invoke-static {p1}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->-$$Nest$mgetUwbDevice(Lcom/android/ranging/uwb/backend/internal/RangingDevice;)Lcom/android/ranging/uwb/backend/internal/UwbDevice;

    move-result-object p1

    .line 397
    iget-object p2, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->val$callback:Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;

    new-instance v1, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, v0, p1}, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda1;-><init>(Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;Lcom/android/ranging/uwb/backend/internal/UwbDevice;)V

    invoke-virtual {p2, v1}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->runOnBackendCallbackThread(Ljava/lang/Runnable;)V

    .line 404
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingSession:Landroid/uwb/RangingSession;

    .line 405
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->completeIfActive(Ljava/lang/Object;)V

    return-void
.end method

.method public onControleeAddFailed(ILandroid/os/PersistableBundle;)V
    .registers 3

    .line 433
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method public onControleeAdded(Landroid/os/PersistableBundle;)V
    .registers 2

    .line 427
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->completeIfActive(Ljava/lang/Object;)V

    return-void
.end method

.method public onControleeRemoveFailed(ILandroid/os/PersistableBundle;)V
    .registers 3

    .line 462
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->completeIfActive(Ljava/lang/Object;)V

    return-void
.end method

.method public onControleeRemoved(Landroid/os/PersistableBundle;)V
    .registers 5

    .line 440
    invoke-static {p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;

    move-result-object p1

    .line 442
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    iget-object v1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->val$callback:Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;

    new-instance v2, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, p1, v1}, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda3;-><init>(Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)V

    invoke-virtual {v0, v2}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->runOnBackendCallbackThread(Ljava/lang/Runnable;)V

    .line 456
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->completeIfActive(Ljava/lang/Object;)V

    return-void
.end method

.method public onOpenFailed(ILandroid/os/PersistableBundle;)V
    .registers 5

    .line 318
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string v0, "Session open failed: reason %s"

    invoke-static {v0, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "UwbBackend"

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 319
    invoke-static {p1}, Lcom/android/ranging/uwb/backend/internal/Conversions;->toRangingSuspendedReason(I)I

    move-result p1

    if-nez p1, :cond_1a

    const/4 p1, 0x2

    .line 324
    :cond_1a
    iget-object p2, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->val$callback:Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;

    new-instance v1, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, v0, p1}, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda2;-><init>(Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;I)V

    invoke-virtual {p2, v1}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->runOnBackendCallbackThread(Ljava/lang/Runnable;)V

    .line 326
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingSession:Landroid/uwb/RangingSession;

    .line 327
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method public onOpened(Landroid/uwb/RangingSession;)V
    .registers 2

    .line 311
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingSession:Landroid/uwb/RangingSession;

    .line 312
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->completeIfActive(Ljava/lang/Object;)V

    return-void
.end method

.method public onRangingRoundsUpdateDtTagStatus(Landroid/os/PersistableBundle;)V
    .registers 2

    .line 421
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method public onReconfigureFailed(ILandroid/os/PersistableBundle;)V
    .registers 3

    .line 365
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->completeIfActive(Ljava/lang/Object;)V

    return-void
.end method

.method public onReconfigured(Landroid/os/PersistableBundle;)V
    .registers 2

    .line 359
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->completeIfActive(Ljava/lang/Object;)V

    return-void
.end method

.method public onReportReceived(Landroid/uwb/RangingReport;)V
    .registers 5

    .line 411
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    iget-boolean v1, v0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingReportedAllowed:Z

    if-eqz v1, :cond_10

    .line 412
    iget-object v1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->val$callback:Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;

    new-instance v2, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, p1, v1}, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda5;-><init>(Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;Landroid/uwb/RangingReport;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)V

    invoke-virtual {v0, v2}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->runOnBackendCallbackThread(Ljava/lang/Runnable;)V

    :cond_10
    return-void
.end method

.method public onStartFailed(ILandroid/os/PersistableBundle;)V
    .registers 5

    .line 342
    invoke-static {p1}, Lcom/android/ranging/uwb/backend/internal/Conversions;->toRangingSuspendedReason(I)I

    move-result p1

    const/4 p2, 0x1

    if-eq p1, p2, :cond_8

    const/4 p1, 0x2

    .line 347
    :cond_8
    iget-object p2, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->val$callback:Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;

    new-instance v1, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0, p1}, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda0;-><init>(Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;I)V

    invoke-virtual {p2, v1}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->runOnBackendCallbackThread(Ljava/lang/Runnable;)V

    .line 349
    iget-object p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    iget-object p1, p1, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingSession:Landroid/uwb/RangingSession;

    if-eqz p1, :cond_1d

    .line 350
    invoke-virtual {p1}, Landroid/uwb/RangingSession;->close()V

    .line 352
    :cond_1d
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingSession:Landroid/uwb/RangingSession;

    .line 353
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->completeIfActive(Ljava/lang/Object;)V

    return-void
.end method

.method public onStarted(Landroid/os/PersistableBundle;)V
    .registers 3

    .line 333
    iget-object p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->val$callback:Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;

    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    invoke-static {v0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->-$$Nest$mgetUwbDevice(Lcom/android/ranging/uwb/backend/internal/RangingDevice;)Lcom/android/ranging/uwb/backend/internal/UwbDevice;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;->onRangingInitialized(Lcom/android/ranging/uwb/backend/internal/UwbDevice;)V

    .line 334
    iget-object p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    invoke-static {p1}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->-$$Nest$fgetmIsRanging(Lcom/android/ranging/uwb/backend/internal/RangingDevice;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 335
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->completeIfActive(Ljava/lang/Object;)V

    return-void
.end method

.method public onStopFailed(ILandroid/os/PersistableBundle;)V
    .registers 3

    .line 390
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->completeIfActive(Ljava/lang/Object;)V

    return-void
.end method

.method public onStopped(ILandroid/os/PersistableBundle;)V
    .registers 6

    .line 371
    invoke-static {p1}, Lcom/android/ranging/uwb/backend/internal/Conversions;->toRangingSuspendedReason(I)I

    move-result p1

    .line 372
    iget-object p2, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    invoke-static {p2}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->-$$Nest$mgetUwbDevice(Lcom/android/ranging/uwb/backend/internal/RangingDevice;)Lcom/android/ranging/uwb/backend/internal/UwbDevice;

    move-result-object p2

    .line 373
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    iget-object v1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->val$callback:Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;

    new-instance v2, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v1, p2, p1}, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda4;-><init>(Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;Lcom/android/ranging/uwb/backend/internal/UwbDevice;I)V

    invoke-virtual {v0, v2}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->runOnBackendCallbackThread(Ljava/lang/Runnable;)V

    .line 378
    iget-object p2, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    iget-object p2, p2, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingSession:Landroid/uwb/RangingSession;

    if-eqz p2, :cond_1f

    .line 379
    invoke-virtual {p2}, Landroid/uwb/RangingSession;->close()V

    :cond_1f
    const/4 p2, 0x4

    if-ne p1, p2, :cond_35

    .line 381
    iget-object p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    iget-object p1, p1, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    .line 382
    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->isActive()Z

    move-result p1

    if-eqz p1, :cond_35

    .line 383
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->this$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->complete(Ljava/lang/Object;)V

    :cond_35
    return-void
.end method
