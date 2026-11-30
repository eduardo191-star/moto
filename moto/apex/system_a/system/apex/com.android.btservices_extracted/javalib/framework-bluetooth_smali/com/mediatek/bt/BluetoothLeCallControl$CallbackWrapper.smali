.class Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;
.super Lcom/mediatek/bt/IBluetoothLeCallControlCallback$Stub;
.source "BluetoothLeCallControl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/bt/BluetoothLeCallControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CallbackWrapper"
.end annotation


# instance fields
.field private final blacklist mCallback:Lcom/mediatek/bt/BluetoothLeCallControl$Callback;

.field private final blacklist mExecutor:Ljava/util/concurrent/Executor;

.field final synthetic blacklist this$0:Lcom/mediatek/bt/BluetoothLeCallControl;


# direct methods
.method public static synthetic blacklist $r8$lambda$-4LQWhUeks9RuyFXUY-axIqFreY(Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;ILandroid/os/ParcelUuid;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;->lambda$onAcceptCall$0(ILandroid/os/ParcelUuid;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$0sZ4vkPVh4CQEdgbWvPMAnyX-9c(Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;ILandroid/os/ParcelUuid;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;->lambda$onPlaceCall$4(ILandroid/os/ParcelUuid;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$DE3PqpFx0TKQo4a4zG1FBVSvPAk(Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;ILjava/util/List;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;->lambda$onJoinCalls$5(ILjava/util/List;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$a5s0SWjRWtuNRukpnLzJzPbzLVg(Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;ILandroid/os/ParcelUuid;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;->lambda$onUnholdCall$3(ILandroid/os/ParcelUuid;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$dFBcAgIaBjulHLQJlQzEOWN7cPc(Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;ILandroid/os/ParcelUuid;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;->lambda$onHoldCall$2(ILandroid/os/ParcelUuid;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$kjri59kzVOSX2xIEQslNg46t0r0(Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;ILandroid/os/ParcelUuid;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;->lambda$onTerminateCall$1(ILandroid/os/ParcelUuid;)V

    return-void
.end method

.method constructor blacklist <init>(Lcom/mediatek/bt/BluetoothLeCallControl;Ljava/util/concurrent/Executor;Lcom/mediatek/bt/BluetoothLeCallControl$Callback;)V
    .registers 4
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .param p3, "callback"    # Lcom/mediatek/bt/BluetoothLeCallControl$Callback;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 364
    iput-object p1, p0, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;->this$0:Lcom/mediatek/bt/BluetoothLeCallControl;

    invoke-direct {p0}, Lcom/mediatek/bt/IBluetoothLeCallControlCallback$Stub;-><init>()V

    .line 365
    iput-object p2, p0, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;->mExecutor:Ljava/util/concurrent/Executor;

    .line 366
    iput-object p3, p0, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;->mCallback:Lcom/mediatek/bt/BluetoothLeCallControl$Callback;

    .line 367
    return-void
.end method

.method private synthetic blacklist lambda$onAcceptCall$0(ILandroid/os/ParcelUuid;)V
    .registers 5
    .param p1, "requestId"    # I
    .param p2, "uuid"    # Landroid/os/ParcelUuid;

    .line 389
    iget-object v0, p0, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;->mCallback:Lcom/mediatek/bt/BluetoothLeCallControl$Callback;

    invoke-virtual {p2}, Landroid/os/ParcelUuid;->getUuid()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/bt/BluetoothLeCallControl$Callback;->onAcceptCall(ILjava/util/UUID;)V

    return-void
.end method

.method private synthetic blacklist lambda$onHoldCall$2(ILandroid/os/ParcelUuid;)V
    .registers 5
    .param p1, "requestId"    # I
    .param p2, "uuid"    # Landroid/os/ParcelUuid;

    .line 415
    iget-object v0, p0, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;->mCallback:Lcom/mediatek/bt/BluetoothLeCallControl$Callback;

    invoke-virtual {p2}, Landroid/os/ParcelUuid;->getUuid()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/bt/BluetoothLeCallControl$Callback;->onHoldCall(ILjava/util/UUID;)V

    return-void
.end method

.method private synthetic blacklist lambda$onJoinCalls$5(ILjava/util/List;)V
    .registers 4
    .param p1, "requestId"    # I
    .param p2, "uuids"    # Ljava/util/List;

    .line 459
    iget-object v0, p0, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;->mCallback:Lcom/mediatek/bt/BluetoothLeCallControl$Callback;

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/bt/BluetoothLeCallControl$Callback;->onJoinCalls(ILjava/util/List;)V

    return-void
.end method

.method private synthetic blacklist lambda$onPlaceCall$4(ILandroid/os/ParcelUuid;Ljava/lang/String;)V
    .registers 6
    .param p1, "requestId"    # I
    .param p2, "uuid"    # Landroid/os/ParcelUuid;
    .param p3, "uri"    # Ljava/lang/String;

    .line 441
    iget-object v0, p0, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;->mCallback:Lcom/mediatek/bt/BluetoothLeCallControl$Callback;

    invoke-virtual {p2}, Landroid/os/ParcelUuid;->getUuid()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v0, p1, v1, p3}, Lcom/mediatek/bt/BluetoothLeCallControl$Callback;->onPlaceCall(ILjava/util/UUID;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic blacklist lambda$onTerminateCall$1(ILandroid/os/ParcelUuid;)V
    .registers 5
    .param p1, "requestId"    # I
    .param p2, "uuid"    # Landroid/os/ParcelUuid;

    .line 402
    iget-object v0, p0, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;->mCallback:Lcom/mediatek/bt/BluetoothLeCallControl$Callback;

    invoke-virtual {p2}, Landroid/os/ParcelUuid;->getUuid()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/bt/BluetoothLeCallControl$Callback;->onTerminateCall(ILjava/util/UUID;)V

    return-void
.end method

.method private synthetic blacklist lambda$onUnholdCall$3(ILandroid/os/ParcelUuid;)V
    .registers 5
    .param p1, "requestId"    # I
    .param p2, "uuid"    # Landroid/os/ParcelUuid;

    .line 428
    iget-object v0, p0, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;->mCallback:Lcom/mediatek/bt/BluetoothLeCallControl$Callback;

    invoke-virtual {p2}, Landroid/os/ParcelUuid;->getUuid()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/bt/BluetoothLeCallControl$Callback;->onUnholdCall(ILjava/util/UUID;)V

    return-void
.end method


# virtual methods
.method public blacklist onAcceptCall(ILandroid/os/ParcelUuid;)V
    .registers 7
    .param p1, "requestId"    # I
    .param p2, "uuid"    # Landroid/os/ParcelUuid;

    .line 385
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onAcceptCall(): requestId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkBluetoothLeCallControl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 387
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 389
    .local v0, "identityToken":J
    :try_start_1c
    iget-object v2, p0, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v3, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper$$ExternalSyntheticLambda3;

    invoke-direct {v3, p0, p1, p2}, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper$$ExternalSyntheticLambda3;-><init>(Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;ILandroid/os/ParcelUuid;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_26
    .catchall {:try_start_1c .. :try_end_26} :catchall_2b

    .line 391
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 392
    nop

    .line 393
    return-void

    .line 391
    :catchall_2b
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 392
    throw v2
.end method

.method public blacklist onBearerRegistered(I)V
    .registers 4
    .param p1, "ccid"    # I

    .line 372
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onBearerRegistered(): ccid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkBluetoothLeCallControl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 374
    iget-object v0, p0, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;->mCallback:Lcom/mediatek/bt/BluetoothLeCallControl$Callback;

    if-eqz v0, :cond_22

    .line 375
    iget-object v0, p0, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;->this$0:Lcom/mediatek/bt/BluetoothLeCallControl;

    invoke-static {v0, p1}, Lcom/mediatek/bt/BluetoothLeCallControl;->-$$Nest$fputmCcid(Lcom/mediatek/bt/BluetoothLeCallControl;I)V

    goto :goto_27

    .line 378
    :cond_22
    const-string v0, "onBearerRegistered: mCallback is null"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 380
    :goto_27
    return-void
.end method

.method public blacklist onHoldCall(ILandroid/os/ParcelUuid;)V
    .registers 7
    .param p1, "requestId"    # I
    .param p2, "uuid"    # Landroid/os/ParcelUuid;

    .line 411
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onHoldCall(): requestId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkBluetoothLeCallControl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 413
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 415
    .local v0, "identityToken":J
    :try_start_1c
    iget-object v2, p0, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v3, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, p1, p2}, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper$$ExternalSyntheticLambda1;-><init>(Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;ILandroid/os/ParcelUuid;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_26
    .catchall {:try_start_1c .. :try_end_26} :catchall_2b

    .line 417
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 418
    nop

    .line 419
    return-void

    .line 417
    :catchall_2b
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 418
    throw v2
.end method

.method public blacklist onJoinCalls(ILjava/util/List;)V
    .registers 8
    .param p1, "requestId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Landroid/os/ParcelUuid;",
            ">;)V"
        }
    .end annotation

    .line 450
    .local p2, "parcelUuids":Ljava/util/List;, "Ljava/util/List<Landroid/os/ParcelUuid;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onJoinCalls(): requestId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkBluetoothLeCallControl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 452
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 453
    .local v0, "uuids":Ljava/util/List;, "Ljava/util/List<Ljava/util/UUID;>;"
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_21
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_35

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/ParcelUuid;

    .line 454
    .local v2, "parcelUuid":Landroid/os/ParcelUuid;
    invoke-virtual {v2}, Landroid/os/ParcelUuid;->getUuid()Ljava/util/UUID;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 455
    .end local v2    # "parcelUuid":Landroid/os/ParcelUuid;
    goto :goto_21

    .line 457
    :cond_35
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 459
    .local v1, "identityToken":J
    :try_start_39
    iget-object v3, p0, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v4, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper$$ExternalSyntheticLambda4;

    invoke-direct {v4, p0, p1, v0}, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper$$ExternalSyntheticLambda4;-><init>(Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;ILjava/util/List;)V

    invoke-interface {v3, v4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_43
    .catchall {:try_start_39 .. :try_end_43} :catchall_48

    .line 461
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 462
    nop

    .line 463
    return-void

    .line 461
    :catchall_48
    move-exception v3

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 462
    throw v3
.end method

.method public blacklist onPlaceCall(ILandroid/os/ParcelUuid;Ljava/lang/String;)V
    .registers 8
    .param p1, "requestId"    # I
    .param p2, "uuid"    # Landroid/os/ParcelUuid;
    .param p3, "uri"    # Ljava/lang/String;

    .line 437
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onPlaceCall(): requestId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkBluetoothLeCallControl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 439
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 441
    .local v0, "identityToken":J
    :try_start_1c
    iget-object v2, p0, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v3, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, p1, p2, p3}, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper$$ExternalSyntheticLambda2;-><init>(Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;ILandroid/os/ParcelUuid;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_26
    .catchall {:try_start_1c .. :try_end_26} :catchall_2b

    .line 443
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 444
    nop

    .line 445
    return-void

    .line 443
    :catchall_2b
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 444
    throw v2
.end method

.method public blacklist onTerminateCall(ILandroid/os/ParcelUuid;)V
    .registers 7
    .param p1, "requestId"    # I
    .param p2, "uuid"    # Landroid/os/ParcelUuid;

    .line 398
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onTerminateCall(): requestId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkBluetoothLeCallControl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 400
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 402
    .local v0, "identityToken":J
    :try_start_1c
    iget-object v2, p0, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v3, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, p1, p2}, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper$$ExternalSyntheticLambda0;-><init>(Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;ILandroid/os/ParcelUuid;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_26
    .catchall {:try_start_1c .. :try_end_26} :catchall_2b

    .line 404
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 405
    nop

    .line 406
    return-void

    .line 404
    :catchall_2b
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 405
    throw v2
.end method

.method public blacklist onUnholdCall(ILandroid/os/ParcelUuid;)V
    .registers 7
    .param p1, "requestId"    # I
    .param p2, "uuid"    # Landroid/os/ParcelUuid;

    .line 424
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onUnholdCall(): requestId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkBluetoothLeCallControl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 426
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 428
    .local v0, "identityToken":J
    :try_start_1c
    iget-object v2, p0, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v3, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0, p1, p2}, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper$$ExternalSyntheticLambda5;-><init>(Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;ILandroid/os/ParcelUuid;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_26
    .catchall {:try_start_1c .. :try_end_26} :catchall_2b

    .line 430
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 431
    nop

    .line 432
    return-void

    .line 430
    :catchall_2b
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 431
    throw v2
.end method
