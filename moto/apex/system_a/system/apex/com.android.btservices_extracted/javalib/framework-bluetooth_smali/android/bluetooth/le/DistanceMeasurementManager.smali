.class public final Landroid/bluetooth/le/DistanceMeasurementManager;
.super Ljava/lang/Object;
.source "DistanceMeasurementManager.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "DistanceMeasurementManager"


# instance fields
.field private final blacklist mAttributionSource:Landroid/content/AttributionSource;

.field private final blacklist mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

.field private final blacklist mCallbackWrapper:Landroid/bluetooth/le/IDistanceMeasurementCallback;

.field private final blacklist mSessionMap:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Landroid/bluetooth/BluetoothDevice;",
            "Landroid/bluetooth/le/DistanceMeasurementSession;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mUuid:Landroid/os/ParcelUuid;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmSessionMap(Landroid/bluetooth/le/DistanceMeasurementManager;)Ljava/util/concurrent/ConcurrentHashMap;
    .registers 1

    iget-object p0, p0, Landroid/bluetooth/le/DistanceMeasurementManager;->mSessionMap:Ljava/util/concurrent/ConcurrentHashMap;

    return-object p0
.end method

.method public constructor blacklist <init>(Landroid/bluetooth/BluetoothAdapter;)V
    .registers 4
    .param p1, "bluetoothAdapter"    # Landroid/bluetooth/BluetoothAdapter;

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Landroid/bluetooth/le/DistanceMeasurementManager;->mSessionMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 231
    new-instance v0, Landroid/bluetooth/le/DistanceMeasurementManager$1;

    invoke-direct {v0, p0}, Landroid/bluetooth/le/DistanceMeasurementManager$1;-><init>(Landroid/bluetooth/le/DistanceMeasurementManager;)V

    iput-object v0, p0, Landroid/bluetooth/le/DistanceMeasurementManager;->mCallbackWrapper:Landroid/bluetooth/le/IDistanceMeasurementCallback;

    .line 70
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/bluetooth/BluetoothAdapter;

    iput-object v0, p0, Landroid/bluetooth/le/DistanceMeasurementManager;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    .line 71
    iget-object v0, p0, Landroid/bluetooth/le/DistanceMeasurementManager;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v0

    iput-object v0, p0, Landroid/bluetooth/le/DistanceMeasurementManager;->mAttributionSource:Landroid/content/AttributionSource;

    .line 72
    new-instance v0, Landroid/os/ParcelUuid;

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/ParcelUuid;-><init>(Ljava/util/UUID;)V

    iput-object v0, p0, Landroid/bluetooth/le/DistanceMeasurementManager;->mUuid:Landroid/os/ParcelUuid;

    .line 73
    return-void
.end method

.method static synthetic blacklist lambda$startMeasurementSession$0(Landroid/bluetooth/le/DistanceMeasurementSession;)V
    .registers 1
    .param p0, "session"    # Landroid/bluetooth/le/DistanceMeasurementSession;

    .line 148
    invoke-virtual {p0}, Landroid/bluetooth/le/DistanceMeasurementSession;->stopSession()I

    return-void
.end method


# virtual methods
.method public whitelist getChannelSoundingMaxSupportedSecurityLevel(Landroid/bluetooth/BluetoothDevice;)I
    .registers 7
    .param p1, "remoteDevice"    # Landroid/bluetooth/BluetoothDevice;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 183
    const-string v0, "DistanceMeasurementManager"

    const-string v1, "remote device is null"

    invoke-static {p1, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 184
    const/4 v1, 0x0

    .line 186
    .local v1, "defaultValue":I
    const/4 v2, 0x0

    :try_start_9
    iget-object v3, p0, Landroid/bluetooth/le/DistanceMeasurementManager;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v3}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothGatt()Landroid/bluetooth/IBluetoothGatt;

    move-result-object v3

    .line 187
    .local v3, "gatt":Landroid/bluetooth/IBluetoothGatt;
    if-nez v3, :cond_17

    .line 188
    const-string v4, "Bluetooth GATT is null"

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 189
    return v2

    .line 191
    :cond_17
    iget-object v4, p0, Landroid/bluetooth/le/DistanceMeasurementManager;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v3, p1, v4}, Landroid/bluetooth/IBluetoothGatt;->getChannelSoundingMaxSupportedSecurityLevel(Landroid/bluetooth/BluetoothDevice;Landroid/content/AttributionSource;)I

    move-result v0
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_1d} :catch_1e

    return v0

    .line 193
    .end local v3    # "gatt":Landroid/bluetooth/IBluetoothGatt;
    :catch_1e
    move-exception v3

    .line 194
    .local v3, "e":Landroid/os/RemoteException;
    const-string v4, "Failed to get supported security Level - "

    invoke-static {v0, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 196
    .end local v3    # "e":Landroid/os/RemoteException;
    return v2
.end method

.method public whitelist getLocalChannelSoundingMaxSupportedSecurityLevel()I
    .registers 6
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 217
    const-string v0, "DistanceMeasurementManager"

    const/4 v1, 0x0

    .line 219
    .local v1, "defaultValue":I
    const/4 v2, 0x0

    :try_start_4
    iget-object v3, p0, Landroid/bluetooth/le/DistanceMeasurementManager;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v3}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothGatt()Landroid/bluetooth/IBluetoothGatt;

    move-result-object v3

    .line 220
    .local v3, "gatt":Landroid/bluetooth/IBluetoothGatt;
    if-nez v3, :cond_12

    .line 221
    const-string v4, "Bluetooth GATT is null"

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    return v2

    .line 224
    :cond_12
    iget-object v4, p0, Landroid/bluetooth/le/DistanceMeasurementManager;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v3, v4}, Landroid/bluetooth/IBluetoothGatt;->getLocalChannelSoundingMaxSupportedSecurityLevel(Landroid/content/AttributionSource;)I

    move-result v0
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_18} :catch_19

    return v0

    .line 225
    .end local v3    # "gatt":Landroid/bluetooth/IBluetoothGatt;
    :catch_19
    move-exception v3

    .line 226
    .local v3, "e":Landroid/os/RemoteException;
    const-string v4, "Failed to get supported security Level - "

    invoke-static {v0, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 228
    .end local v3    # "e":Landroid/os/RemoteException;
    return v2
.end method

.method public whitelist getSupportedMethods()Ljava/util/List;
    .registers 5
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/bluetooth/le/DistanceMeasurementMethod;",
            ">;"
        }
    .end annotation

    .line 90
    const-string v0, "DistanceMeasurementManager"

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 92
    .local v1, "supportedMethods":Ljava/util/List;, "Ljava/util/List<Landroid/bluetooth/le/DistanceMeasurementMethod;>;"
    :try_start_7
    iget-object v2, p0, Landroid/bluetooth/le/DistanceMeasurementManager;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v2}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothGatt()Landroid/bluetooth/IBluetoothGatt;

    move-result-object v2

    .line 93
    .local v2, "gatt":Landroid/bluetooth/IBluetoothGatt;
    if-nez v2, :cond_15

    .line 94
    const-string v3, "Bluetooth GATT is null"

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    return-object v1

    .line 97
    :cond_15
    iget-object v3, p0, Landroid/bluetooth/le/DistanceMeasurementManager;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v2, v3}, Landroid/bluetooth/IBluetoothGatt;->getSupportedDistanceMeasurementMethods(Landroid/content/AttributionSource;)Ljava/util/List;

    move-result-object v0
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_1b} :catch_1c

    return-object v0

    .line 98
    .end local v2    # "gatt":Landroid/bluetooth/IBluetoothGatt;
    :catch_1c
    move-exception v2

    .line 99
    .local v2, "e":Landroid/os/RemoteException;
    const-string v3, "Failed to get supported methods - "

    invoke-static {v0, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 101
    .end local v2    # "e":Landroid/os/RemoteException;
    return-object v1
.end method

.method public whitelist startMeasurementSession(Landroid/bluetooth/le/DistanceMeasurementParams;Ljava/util/concurrent/Executor;Landroid/bluetooth/le/DistanceMeasurementSession$Callback;)Landroid/os/CancellationSignal;
    .registers 13
    .param p1, "params"    # Landroid/bluetooth/le/DistanceMeasurementParams;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .param p3, "callback"    # Landroid/bluetooth/le/DistanceMeasurementSession$Callback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 135
    const-string v0, "params is null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 136
    const-string v0, "executor is null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 137
    const-string v0, "callback is null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 139
    :try_start_f
    iget-object v0, p0, Landroid/bluetooth/le/DistanceMeasurementManager;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothGatt()Landroid/bluetooth/IBluetoothGatt;

    move-result-object v0

    .line 140
    .local v0, "gatt":Landroid/bluetooth/IBluetoothGatt;
    if-nez v0, :cond_20

    .line 141
    const-string v1, "DistanceMeasurementManager"

    const-string v2, "Bluetooth GATT is null"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    const/4 v1, 0x0

    return-object v1

    .line 144
    :cond_20
    new-instance v8, Landroid/bluetooth/le/DistanceMeasurementSession;

    iget-object v3, p0, Landroid/bluetooth/le/DistanceMeasurementManager;->mUuid:Landroid/os/ParcelUuid;

    iget-object v6, p0, Landroid/bluetooth/le/DistanceMeasurementManager;->mAttributionSource:Landroid/content/AttributionSource;

    move-object v1, v8

    move-object v2, v0

    move-object v4, p1

    move-object v5, p2

    move-object v7, p3

    invoke-direct/range {v1 .. v7}, Landroid/bluetooth/le/DistanceMeasurementSession;-><init>(Landroid/bluetooth/IBluetoothGatt;Landroid/os/ParcelUuid;Landroid/bluetooth/le/DistanceMeasurementParams;Ljava/util/concurrent/Executor;Landroid/content/AttributionSource;Landroid/bluetooth/le/DistanceMeasurementSession$Callback;)V

    move-object v1, v8

    .line 147
    .local v1, "session":Landroid/bluetooth/le/DistanceMeasurementSession;
    new-instance v2, Landroid/os/CancellationSignal;

    invoke-direct {v2}, Landroid/os/CancellationSignal;-><init>()V

    .line 148
    .local v2, "cancellationSignal":Landroid/os/CancellationSignal;
    new-instance v3, Landroid/bluetooth/le/DistanceMeasurementManager$$ExternalSyntheticLambda0;

    invoke-direct {v3, v1}, Landroid/bluetooth/le/DistanceMeasurementManager$$ExternalSyntheticLambda0;-><init>(Landroid/bluetooth/le/DistanceMeasurementSession;)V

    invoke-virtual {v2, v3}, Landroid/os/CancellationSignal;->setOnCancelListener(Landroid/os/CancellationSignal$OnCancelListener;)V

    .line 150
    iget-object v3, p0, Landroid/bluetooth/le/DistanceMeasurementManager;->mSessionMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Landroid/bluetooth/le/DistanceMeasurementParams;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5b

    .line 155
    iget-object v3, p0, Landroid/bluetooth/le/DistanceMeasurementManager;->mSessionMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Landroid/bluetooth/le/DistanceMeasurementParams;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object v4

    invoke-virtual {v3, v4, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 156
    iget-object v3, p0, Landroid/bluetooth/le/DistanceMeasurementManager;->mUuid:Landroid/os/ParcelUuid;

    iget-object v4, p0, Landroid/bluetooth/le/DistanceMeasurementManager;->mCallbackWrapper:Landroid/bluetooth/le/IDistanceMeasurementCallback;

    iget-object v5, p0, Landroid/bluetooth/le/DistanceMeasurementManager;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, v3, p1, v4, v5}, Landroid/bluetooth/IBluetoothGatt;->startDistanceMeasurement(Landroid/os/ParcelUuid;Landroid/bluetooth/le/DistanceMeasurementParams;Landroid/bluetooth/le/IDistanceMeasurementCallback;Landroid/content/AttributionSource;)V

    .line 157
    return-object v2

    .line 151
    :cond_5b
    new-instance v3, Ljava/lang/IllegalStateException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 152
    invoke-virtual {p1}, Landroid/bluetooth/le/DistanceMeasurementParams;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object v5

    invoke-virtual {v5}, Landroid/bluetooth/BluetoothDevice;->getAnonymizedAddress()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " already registered"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/bluetooth/le/DistanceMeasurementManager;
    .end local p1    # "params":Landroid/bluetooth/le/DistanceMeasurementParams;
    .end local p2    # "executor":Ljava/util/concurrent/Executor;
    .end local p3    # "callback":Landroid/bluetooth/le/DistanceMeasurementSession$Callback;
    throw v3
    :try_end_7c
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_7c} :catch_7c

    .line 158
    .end local v0    # "gatt":Landroid/bluetooth/IBluetoothGatt;
    .end local v1    # "session":Landroid/bluetooth/le/DistanceMeasurementSession;
    .end local v2    # "cancellationSignal":Landroid/os/CancellationSignal;
    .restart local p0    # "this":Landroid/bluetooth/le/DistanceMeasurementManager;
    .restart local p1    # "params":Landroid/bluetooth/le/DistanceMeasurementParams;
    .restart local p2    # "executor":Ljava/util/concurrent/Executor;
    .restart local p3    # "callback":Landroid/bluetooth/le/DistanceMeasurementSession$Callback;
    :catch_7c
    move-exception v0

    .line 159
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method
