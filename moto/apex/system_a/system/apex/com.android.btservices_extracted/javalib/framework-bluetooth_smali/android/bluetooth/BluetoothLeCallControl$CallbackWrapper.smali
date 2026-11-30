.class Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;
.super Landroid/bluetooth/IBluetoothLeCallControlCallback$Stub;
.source "BluetoothLeCallControl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/bluetooth/BluetoothLeCallControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CallbackWrapper"
.end annotation


# instance fields
.field private final blacklist mCallback:Landroid/bluetooth/BluetoothLeCallControl$Callback;

.field private final blacklist mExecutor:Ljava/util/concurrent/Executor;

.field final synthetic blacklist this$0:Landroid/bluetooth/BluetoothLeCallControl;


# direct methods
.method public static synthetic blacklist $r8$lambda$7oIvK-u6KOZAy6TZ9WELalz-vm4(Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;ILandroid/os/ParcelUuid;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;->lambda$onUnholdCall$3(ILandroid/os/ParcelUuid;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$Gw7kJPS0-4WMrOX_mhAWtVPGuEQ(Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;ILandroid/os/ParcelUuid;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;->lambda$onTerminateCall$1(ILandroid/os/ParcelUuid;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$Re8vvQyiBzJEjHOVIK1ZWf90_mc(Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;ILandroid/os/ParcelUuid;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;->lambda$onAcceptCall$0(ILandroid/os/ParcelUuid;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$X--SZ2LNYJYEyySRuJJF-8fZUas(Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;ILandroid/os/ParcelUuid;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;->lambda$onHoldCall$2(ILandroid/os/ParcelUuid;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$ffB2oltpXIWxgX00jGo5q6eBxBE(Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;ILjava/util/List;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;->lambda$onJoinCalls$5(ILjava/util/List;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$vUXCVktmhUF0tPWOTOowenXNsjw(Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;ILandroid/os/ParcelUuid;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;->lambda$onPlaceCall$4(ILandroid/os/ParcelUuid;Ljava/lang/String;)V

    return-void
.end method

.method constructor blacklist <init>(Landroid/bluetooth/BluetoothLeCallControl;Ljava/util/concurrent/Executor;Landroid/bluetooth/BluetoothLeCallControl$Callback;)V
    .registers 4
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .param p3, "callback"    # Landroid/bluetooth/BluetoothLeCallControl$Callback;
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

    .line 288
    iput-object p1, p0, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;->this$0:Landroid/bluetooth/BluetoothLeCallControl;

    invoke-direct {p0}, Landroid/bluetooth/IBluetoothLeCallControlCallback$Stub;-><init>()V

    .line 289
    iput-object p2, p0, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;->mExecutor:Ljava/util/concurrent/Executor;

    .line 290
    iput-object p3, p0, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;->mCallback:Landroid/bluetooth/BluetoothLeCallControl$Callback;

    .line 291
    return-void
.end method

.method private synthetic blacklist lambda$onAcceptCall$0(ILandroid/os/ParcelUuid;)V
    .registers 5
    .param p1, "requestId"    # I
    .param p2, "uuid"    # Landroid/os/ParcelUuid;

    .line 307
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;->mCallback:Landroid/bluetooth/BluetoothLeCallControl$Callback;

    invoke-virtual {p2}, Landroid/os/ParcelUuid;->getUuid()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/bluetooth/BluetoothLeCallControl$Callback;->onAcceptCall(ILjava/util/UUID;)V

    return-void
.end method

.method private synthetic blacklist lambda$onHoldCall$2(ILandroid/os/ParcelUuid;)V
    .registers 5
    .param p1, "requestId"    # I
    .param p2, "uuid"    # Landroid/os/ParcelUuid;

    .line 327
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;->mCallback:Landroid/bluetooth/BluetoothLeCallControl$Callback;

    invoke-virtual {p2}, Landroid/os/ParcelUuid;->getUuid()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/bluetooth/BluetoothLeCallControl$Callback;->onHoldCall(ILjava/util/UUID;)V

    return-void
.end method

.method private synthetic blacklist lambda$onJoinCalls$5(ILjava/util/List;)V
    .registers 4
    .param p1, "requestId"    # I
    .param p2, "uuids"    # Ljava/util/List;

    .line 362
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;->mCallback:Landroid/bluetooth/BluetoothLeCallControl$Callback;

    invoke-virtual {v0, p1, p2}, Landroid/bluetooth/BluetoothLeCallControl$Callback;->onJoinCalls(ILjava/util/List;)V

    return-void
.end method

.method private synthetic blacklist lambda$onPlaceCall$4(ILandroid/os/ParcelUuid;Ljava/lang/String;)V
    .registers 6
    .param p1, "requestId"    # I
    .param p2, "uuid"    # Landroid/os/ParcelUuid;
    .param p3, "uri"    # Ljava/lang/String;

    .line 347
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;->mCallback:Landroid/bluetooth/BluetoothLeCallControl$Callback;

    invoke-virtual {p2}, Landroid/os/ParcelUuid;->getUuid()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v0, p1, v1, p3}, Landroid/bluetooth/BluetoothLeCallControl$Callback;->onPlaceCall(ILjava/util/UUID;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic blacklist lambda$onTerminateCall$1(ILandroid/os/ParcelUuid;)V
    .registers 5
    .param p1, "requestId"    # I
    .param p2, "uuid"    # Landroid/os/ParcelUuid;

    .line 317
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;->mCallback:Landroid/bluetooth/BluetoothLeCallControl$Callback;

    invoke-virtual {p2}, Landroid/os/ParcelUuid;->getUuid()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/bluetooth/BluetoothLeCallControl$Callback;->onTerminateCall(ILjava/util/UUID;)V

    return-void
.end method

.method private synthetic blacklist lambda$onUnholdCall$3(ILandroid/os/ParcelUuid;)V
    .registers 5
    .param p1, "requestId"    # I
    .param p2, "uuid"    # Landroid/os/ParcelUuid;

    .line 337
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;->mCallback:Landroid/bluetooth/BluetoothLeCallControl$Callback;

    invoke-virtual {p2}, Landroid/os/ParcelUuid;->getUuid()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/bluetooth/BluetoothLeCallControl$Callback;->onUnholdCall(ILjava/util/UUID;)V

    return-void
.end method


# virtual methods
.method public blacklist onAcceptCall(ILandroid/os/ParcelUuid;)V
    .registers 7
    .param p1, "requestId"    # I
    .param p2, "uuid"    # Landroid/os/ParcelUuid;

    .line 305
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 307
    .local v0, "identityToken":J
    :try_start_4
    iget-object v2, p0, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v3, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, p1, p2}, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper$$ExternalSyntheticLambda2;-><init>(Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;ILandroid/os/ParcelUuid;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_e
    .catchall {:try_start_4 .. :try_end_e} :catchall_13

    .line 309
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 310
    nop

    .line 311
    return-void

    .line 309
    :catchall_13
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 310
    throw v2
.end method

.method public blacklist onBearerRegistered(I)V
    .registers 4
    .param p1, "ccid"    # I

    .line 295
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;->mCallback:Landroid/bluetooth/BluetoothLeCallControl$Callback;

    if-eqz v0, :cond_a

    .line 296
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;->this$0:Landroid/bluetooth/BluetoothLeCallControl;

    invoke-static {v0, p1}, Landroid/bluetooth/BluetoothLeCallControl;->-$$Nest$fputmCcid(Landroid/bluetooth/BluetoothLeCallControl;I)V

    goto :goto_11

    .line 299
    :cond_a
    const-string v0, "BluetoothLeCallControl"

    const-string v1, "onBearerRegistered: mCallback is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 301
    :goto_11
    return-void
.end method

.method public blacklist onHoldCall(ILandroid/os/ParcelUuid;)V
    .registers 7
    .param p1, "requestId"    # I
    .param p2, "uuid"    # Landroid/os/ParcelUuid;

    .line 325
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 327
    .local v0, "identityToken":J
    :try_start_4
    iget-object v2, p0, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v3, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0, p1, p2}, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper$$ExternalSyntheticLambda5;-><init>(Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;ILandroid/os/ParcelUuid;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_e
    .catchall {:try_start_4 .. :try_end_e} :catchall_13

    .line 329
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 330
    nop

    .line 331
    return-void

    .line 329
    :catchall_13
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 330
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

    .line 355
    .local p2, "parcelUuids":Ljava/util/List;, "Ljava/util/List<Landroid/os/ParcelUuid;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 356
    .local v0, "uuids":Ljava/util/List;, "Ljava/util/List<Ljava/util/UUID;>;"
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/ParcelUuid;

    .line 357
    .local v2, "parcelUuid":Landroid/os/ParcelUuid;
    invoke-virtual {v2}, Landroid/os/ParcelUuid;->getUuid()Ljava/util/UUID;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 358
    .end local v2    # "parcelUuid":Landroid/os/ParcelUuid;
    goto :goto_9

    .line 360
    :cond_1d
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 362
    .local v1, "identityToken":J
    :try_start_21
    iget-object v3, p0, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v4, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0, p1, v0}, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper$$ExternalSyntheticLambda0;-><init>(Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;ILjava/util/List;)V

    invoke-interface {v3, v4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_30

    .line 364
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 365
    nop

    .line 366
    return-void

    .line 364
    :catchall_30
    move-exception v3

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 365
    throw v3
.end method

.method public blacklist onPlaceCall(ILandroid/os/ParcelUuid;Ljava/lang/String;)V
    .registers 8
    .param p1, "requestId"    # I
    .param p2, "uuid"    # Landroid/os/ParcelUuid;
    .param p3, "uri"    # Ljava/lang/String;

    .line 345
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 347
    .local v0, "identityToken":J
    :try_start_4
    iget-object v2, p0, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v3, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper$$ExternalSyntheticLambda4;

    invoke-direct {v3, p0, p1, p2, p3}, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper$$ExternalSyntheticLambda4;-><init>(Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;ILandroid/os/ParcelUuid;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_e
    .catchall {:try_start_4 .. :try_end_e} :catchall_13

    .line 349
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 350
    nop

    .line 351
    return-void

    .line 349
    :catchall_13
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 350
    throw v2
.end method

.method public blacklist onTerminateCall(ILandroid/os/ParcelUuid;)V
    .registers 7
    .param p1, "requestId"    # I
    .param p2, "uuid"    # Landroid/os/ParcelUuid;

    .line 315
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 317
    .local v0, "identityToken":J
    :try_start_4
    iget-object v2, p0, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v3, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper$$ExternalSyntheticLambda3;

    invoke-direct {v3, p0, p1, p2}, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper$$ExternalSyntheticLambda3;-><init>(Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;ILandroid/os/ParcelUuid;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_e
    .catchall {:try_start_4 .. :try_end_e} :catchall_13

    .line 319
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 320
    nop

    .line 321
    return-void

    .line 319
    :catchall_13
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 320
    throw v2
.end method

.method public blacklist onUnholdCall(ILandroid/os/ParcelUuid;)V
    .registers 7
    .param p1, "requestId"    # I
    .param p2, "uuid"    # Landroid/os/ParcelUuid;

    .line 335
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 337
    .local v0, "identityToken":J
    :try_start_4
    iget-object v2, p0, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v3, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, p1, p2}, Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper$$ExternalSyntheticLambda1;-><init>(Landroid/bluetooth/BluetoothLeCallControl$CallbackWrapper;ILandroid/os/ParcelUuid;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_e
    .catchall {:try_start_4 .. :try_end_e} :catchall_13

    .line 339
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 340
    nop

    .line 341
    return-void

    .line 339
    :catchall_13
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 340
    throw v2
.end method
