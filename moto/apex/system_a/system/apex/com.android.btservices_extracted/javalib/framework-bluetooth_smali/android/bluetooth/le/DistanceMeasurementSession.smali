.class public final Landroid/bluetooth/le/DistanceMeasurementSession;
.super Ljava/lang/Object;
.source "DistanceMeasurementSession.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/bluetooth/le/DistanceMeasurementSession$Callback;,
        Landroid/bluetooth/le/DistanceMeasurementSession$StopSessionReturnValues;
    }
.end annotation


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "DistanceMeasurementSession"


# instance fields
.field private final blacklist mAttributionSource:Landroid/content/AttributionSource;

.field private final blacklist mCallback:Landroid/bluetooth/le/DistanceMeasurementSession$Callback;

.field private final blacklist mDistanceMeasurementParams:Landroid/bluetooth/le/DistanceMeasurementParams;

.field private final blacklist mExecutor:Ljava/util/concurrent/Executor;

.field private final blacklist mGatt:Landroid/bluetooth/IBluetoothGatt;

.field private final blacklist mUuid:Landroid/os/ParcelUuid;


# direct methods
.method public static synthetic blacklist $r8$lambda$6GUYHtxl0O0yG7CALVeV0g-ZfKY(Landroid/bluetooth/le/DistanceMeasurementSession;Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/le/DistanceMeasurementResult;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/bluetooth/le/DistanceMeasurementSession;->lambda$onResult$3(Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/le/DistanceMeasurementResult;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$NLyiZvMujnOP3ocxfKULpeYSth4(Landroid/bluetooth/le/DistanceMeasurementSession;I)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/bluetooth/le/DistanceMeasurementSession;->lambda$onStartFail$1(I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$SRUBtY1zjDHNDwbD54rGQWm35Zs(Landroid/bluetooth/le/DistanceMeasurementSession;I)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/bluetooth/le/DistanceMeasurementSession;->lambda$onStopped$2(I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$TFaND2Q81BQOz7PeFsFCOSKaLGA(Landroid/bluetooth/le/DistanceMeasurementSession;)V
    .registers 1

    invoke-direct {p0}, Landroid/bluetooth/le/DistanceMeasurementSession;->lambda$onStarted$0()V

    return-void
.end method

.method public constructor blacklist <init>(Landroid/bluetooth/IBluetoothGatt;Landroid/os/ParcelUuid;Landroid/bluetooth/le/DistanceMeasurementParams;Ljava/util/concurrent/Executor;Landroid/content/AttributionSource;Landroid/bluetooth/le/DistanceMeasurementSession$Callback;)V
    .registers 8
    .param p1, "gatt"    # Landroid/bluetooth/IBluetoothGatt;
    .param p2, "uuid"    # Landroid/os/ParcelUuid;
    .param p3, "params"    # Landroid/bluetooth/le/DistanceMeasurementParams;
    .param p4, "executor"    # Ljava/util/concurrent/Executor;
    .param p5, "attributionSource"    # Landroid/content/AttributionSource;
    .param p6, "callback"    # Landroid/bluetooth/le/DistanceMeasurementSession$Callback;

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    const-string v0, "gatt is null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 83
    const-string v0, "params is null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 84
    const-string v0, "executor is null"

    invoke-static {p4, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 85
    const-string v0, "callback is null"

    invoke-static {p6, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 86
    iput-object p1, p0, Landroid/bluetooth/le/DistanceMeasurementSession;->mGatt:Landroid/bluetooth/IBluetoothGatt;

    .line 87
    iput-object p2, p0, Landroid/bluetooth/le/DistanceMeasurementSession;->mUuid:Landroid/os/ParcelUuid;

    .line 88
    iput-object p3, p0, Landroid/bluetooth/le/DistanceMeasurementSession;->mDistanceMeasurementParams:Landroid/bluetooth/le/DistanceMeasurementParams;

    .line 89
    iput-object p4, p0, Landroid/bluetooth/le/DistanceMeasurementSession;->mExecutor:Ljava/util/concurrent/Executor;

    .line 90
    iput-object p5, p0, Landroid/bluetooth/le/DistanceMeasurementSession;->mAttributionSource:Landroid/content/AttributionSource;

    .line 91
    iput-object p6, p0, Landroid/bluetooth/le/DistanceMeasurementSession;->mCallback:Landroid/bluetooth/le/DistanceMeasurementSession$Callback;

    .line 92
    return-void
.end method

.method private blacklist executeCallback(Ljava/lang/Runnable;)V
    .registers 5
    .param p1, "runnable"    # Ljava/lang/Runnable;

    .line 140
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 142
    .local v0, "identity":J
    :try_start_4
    iget-object v2, p0, Landroid/bluetooth/le/DistanceMeasurementSession;->mExecutor:Ljava/util/concurrent/Executor;

    invoke-interface {v2, p1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_9
    .catchall {:try_start_4 .. :try_end_9} :catchall_e

    .line 144
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 145
    nop

    .line 146
    return-void

    .line 144
    :catchall_e
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 145
    throw v2
.end method

.method private synthetic blacklist lambda$onResult$3(Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/le/DistanceMeasurementResult;)V
    .registers 4
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "result"    # Landroid/bluetooth/le/DistanceMeasurementResult;

    .line 135
    iget-object v0, p0, Landroid/bluetooth/le/DistanceMeasurementSession;->mCallback:Landroid/bluetooth/le/DistanceMeasurementSession$Callback;

    invoke-interface {v0, p1, p2}, Landroid/bluetooth/le/DistanceMeasurementSession$Callback;->onResult(Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/le/DistanceMeasurementResult;)V

    return-void
.end method

.method private synthetic blacklist lambda$onStartFail$1(I)V
    .registers 3
    .param p1, "reason"    # I

    .line 125
    iget-object v0, p0, Landroid/bluetooth/le/DistanceMeasurementSession;->mCallback:Landroid/bluetooth/le/DistanceMeasurementSession$Callback;

    invoke-interface {v0, p1}, Landroid/bluetooth/le/DistanceMeasurementSession$Callback;->onStartFail(I)V

    return-void
.end method

.method private synthetic blacklist lambda$onStarted$0()V
    .registers 2

    .line 120
    iget-object v0, p0, Landroid/bluetooth/le/DistanceMeasurementSession;->mCallback:Landroid/bluetooth/le/DistanceMeasurementSession$Callback;

    invoke-interface {v0, p0}, Landroid/bluetooth/le/DistanceMeasurementSession$Callback;->onStarted(Landroid/bluetooth/le/DistanceMeasurementSession;)V

    return-void
.end method

.method private synthetic blacklist lambda$onStopped$2(I)V
    .registers 3
    .param p1, "reason"    # I

    .line 130
    iget-object v0, p0, Landroid/bluetooth/le/DistanceMeasurementSession;->mCallback:Landroid/bluetooth/le/DistanceMeasurementSession$Callback;

    invoke-interface {v0, p0, p1}, Landroid/bluetooth/le/DistanceMeasurementSession$Callback;->onStopped(Landroid/bluetooth/le/DistanceMeasurementSession;I)V

    return-void
.end method


# virtual methods
.method blacklist onResult(Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/le/DistanceMeasurementResult;)V
    .registers 4
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "result"    # Landroid/bluetooth/le/DistanceMeasurementResult;

    .line 135
    new-instance v0, Landroid/bluetooth/le/DistanceMeasurementSession$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1, p2}, Landroid/bluetooth/le/DistanceMeasurementSession$$ExternalSyntheticLambda0;-><init>(Landroid/bluetooth/le/DistanceMeasurementSession;Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/le/DistanceMeasurementResult;)V

    invoke-direct {p0, v0}, Landroid/bluetooth/le/DistanceMeasurementSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 136
    return-void
.end method

.method blacklist onStartFail(I)V
    .registers 3
    .param p1, "reason"    # I

    .line 125
    new-instance v0, Landroid/bluetooth/le/DistanceMeasurementSession$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Landroid/bluetooth/le/DistanceMeasurementSession$$ExternalSyntheticLambda3;-><init>(Landroid/bluetooth/le/DistanceMeasurementSession;I)V

    invoke-direct {p0, v0}, Landroid/bluetooth/le/DistanceMeasurementSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 126
    return-void
.end method

.method blacklist onStarted()V
    .registers 2

    .line 120
    new-instance v0, Landroid/bluetooth/le/DistanceMeasurementSession$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Landroid/bluetooth/le/DistanceMeasurementSession$$ExternalSyntheticLambda2;-><init>(Landroid/bluetooth/le/DistanceMeasurementSession;)V

    invoke-direct {p0, v0}, Landroid/bluetooth/le/DistanceMeasurementSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 121
    return-void
.end method

.method blacklist onStopped(I)V
    .registers 3
    .param p1, "reason"    # I

    .line 130
    new-instance v0, Landroid/bluetooth/le/DistanceMeasurementSession$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Landroid/bluetooth/le/DistanceMeasurementSession$$ExternalSyntheticLambda1;-><init>(Landroid/bluetooth/le/DistanceMeasurementSession;I)V

    invoke-direct {p0, v0}, Landroid/bluetooth/le/DistanceMeasurementSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 131
    return-void
.end method

.method public whitelist stopSession()I
    .registers 6
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 108
    :try_start_0
    iget-object v0, p0, Landroid/bluetooth/le/DistanceMeasurementSession;->mGatt:Landroid/bluetooth/IBluetoothGatt;

    iget-object v1, p0, Landroid/bluetooth/le/DistanceMeasurementSession;->mUuid:Landroid/os/ParcelUuid;

    iget-object v2, p0, Landroid/bluetooth/le/DistanceMeasurementSession;->mDistanceMeasurementParams:Landroid/bluetooth/le/DistanceMeasurementParams;

    .line 110
    invoke-virtual {v2}, Landroid/bluetooth/le/DistanceMeasurementParams;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object v2

    iget-object v3, p0, Landroid/bluetooth/le/DistanceMeasurementSession;->mDistanceMeasurementParams:Landroid/bluetooth/le/DistanceMeasurementParams;

    .line 111
    invoke-virtual {v3}, Landroid/bluetooth/le/DistanceMeasurementParams;->getMethodId()I

    move-result v3

    iget-object v4, p0, Landroid/bluetooth/le/DistanceMeasurementSession;->mAttributionSource:Landroid/content/AttributionSource;

    .line 108
    invoke-interface {v0, v1, v2, v3, v4}, Landroid/bluetooth/IBluetoothGatt;->stopDistanceMeasurement(Landroid/os/ParcelUuid;Landroid/bluetooth/BluetoothDevice;ILandroid/content/AttributionSource;)I

    move-result v0
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_16} :catch_17

    return v0

    .line 113
    :catch_17
    move-exception v0

    .line 114
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method
