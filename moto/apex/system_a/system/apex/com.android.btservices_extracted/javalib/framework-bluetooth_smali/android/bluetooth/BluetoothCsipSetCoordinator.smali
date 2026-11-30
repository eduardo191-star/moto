.class public final Landroid/bluetooth/BluetoothCsipSetCoordinator;
.super Ljava/lang/Object;
.source "BluetoothCsipSetCoordinator.java"

# interfaces
.implements Landroid/bluetooth/BluetoothProfile;
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/bluetooth/BluetoothCsipSetCoordinator$BluetoothCsipSetCoordinatorLockCallbackDelegate;,
        Landroid/bluetooth/BluetoothCsipSetCoordinator$ClientLockCallback;
    }
.end annotation


# static fields
.field public static final whitelist ACTION_CSIS_CONNECTION_STATE_CHANGED:Ljava/lang/String; = "android.bluetooth.action.CSIS_CONNECTION_STATE_CHANGED"

.field public static final whitelist ACTION_CSIS_DEVICE_AVAILABLE:Ljava/lang/String; = "android.bluetooth.action.CSIS_DEVICE_AVAILABLE"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist ACTION_CSIS_SET_MEMBER_AVAILABLE:Ljava/lang/String; = "android.bluetooth.action.CSIS_SET_MEMBER_AVAILABLE"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field private static final blacklist DBG:Z = false

.field public static final whitelist EXTRA_CSIS_GROUP_ID:Ljava/lang/String; = "android.bluetooth.extra.CSIS_GROUP_ID"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final blacklist EXTRA_CSIS_GROUP_SIZE:Ljava/lang/String; = "android.bluetooth.extra.CSIS_GROUP_SIZE"

.field public static final blacklist EXTRA_CSIS_GROUP_TYPE_UUID:Ljava/lang/String; = "android.bluetooth.extra.CSIS_GROUP_TYPE_UUID"

.field public static final whitelist GROUP_ID_INVALID:I = -0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field private static final blacklist TAG:Ljava/lang/String; = "BluetoothCsipSetCoordinator"

.field private static final blacklist VDBG:Z = false


# instance fields
.field private final blacklist mAdapter:Landroid/bluetooth/BluetoothAdapter;

.field private final blacklist mAttributionSource:Landroid/content/AttributionSource;

.field private blacklist mCloseGuard:Landroid/util/CloseGuard;

.field private blacklist mService:Landroid/bluetooth/IBluetoothCsipSetCoordinator;


# direct methods
.method constructor blacklist <init>(Landroid/content/Context;Landroid/bluetooth/BluetoothAdapter;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "adapter"    # Landroid/bluetooth/BluetoothAdapter;

    .line 212
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 213
    iput-object p2, p0, Landroid/bluetooth/BluetoothCsipSetCoordinator;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    .line 214
    invoke-virtual {p2}, Landroid/bluetooth/BluetoothAdapter;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v0

    iput-object v0, p0, Landroid/bluetooth/BluetoothCsipSetCoordinator;->mAttributionSource:Landroid/content/AttributionSource;

    .line 215
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/bluetooth/BluetoothCsipSetCoordinator;->mService:Landroid/bluetooth/IBluetoothCsipSetCoordinator;

    .line 216
    new-instance v0, Landroid/util/CloseGuard;

    invoke-direct {v0}, Landroid/util/CloseGuard;-><init>()V

    iput-object v0, p0, Landroid/bluetooth/BluetoothCsipSetCoordinator;->mCloseGuard:Landroid/util/CloseGuard;

    .line 217
    iget-object v0, p0, Landroid/bluetooth/BluetoothCsipSetCoordinator;->mCloseGuard:Landroid/util/CloseGuard;

    const-string v1, "close"

    invoke-virtual {v0, v1}, Landroid/util/CloseGuard;->open(Ljava/lang/String;)V

    .line 218
    return-void
.end method

.method private blacklist getService()Landroid/bluetooth/IBluetoothCsipSetCoordinator;
    .registers 2

    .line 248
    iget-object v0, p0, Landroid/bluetooth/BluetoothCsipSetCoordinator;->mService:Landroid/bluetooth/IBluetoothCsipSetCoordinator;

    return-object v0
.end method

.method private blacklist isEnabled()Z
    .registers 3

    .line 492
    iget-object v0, p0, Landroid/bluetooth/BluetoothCsipSetCoordinator;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getState()I

    move-result v0

    const/16 v1, 0xc

    if-ne v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method private static blacklist isValidDevice(Landroid/bluetooth/BluetoothDevice;)Z
    .registers 2
    .param p0, "device"    # Landroid/bluetooth/BluetoothDevice;

    .line 496
    if-eqz p0, :cond_e

    invoke-virtual {p0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/bluetooth/BluetoothAdapter;->checkBluetoothAddress(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method private static blacklist log(Ljava/lang/String;)V
    .registers 2
    .param p0, "msg"    # Ljava/lang/String;

    .line 500
    const-string v0, "BluetoothCsipSetCoordinator"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 501
    return-void
.end method


# virtual methods
.method public whitelist test-api close()V
    .registers 2

    .line 232
    iget-object v0, p0, Landroid/bluetooth/BluetoothCsipSetCoordinator;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0, p0}, Landroid/bluetooth/BluetoothAdapter;->closeProfileProxy(Landroid/bluetooth/BluetoothProfile;)V

    .line 233
    return-void
.end method

.method protected whitelist test-api finalize()V
    .registers 2

    .line 223
    iget-object v0, p0, Landroid/bluetooth/BluetoothCsipSetCoordinator;->mCloseGuard:Landroid/util/CloseGuard;

    if-eqz v0, :cond_9

    .line 224
    iget-object v0, p0, Landroid/bluetooth/BluetoothCsipSetCoordinator;->mCloseGuard:Landroid/util/CloseGuard;

    invoke-virtual {v0}, Landroid/util/CloseGuard;->warnIfOpen()V

    .line 226
    :cond_9
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothCsipSetCoordinator;->close()V

    .line 227
    return-void
.end method

.method public blacklist getAdapter()Landroid/bluetooth/BluetoothAdapter;
    .registers 2

    .line 254
    iget-object v0, p0, Landroid/bluetooth/BluetoothCsipSetCoordinator;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    return-object v0
.end method

.method public whitelist getAllGroupIds(Landroid/os/ParcelUuid;)Ljava/util/List;
    .registers 7
    .param p1, "uuid"    # Landroid/os/ParcelUuid;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/ParcelUuid;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 359
    invoke-direct {p0}, Landroid/bluetooth/BluetoothCsipSetCoordinator;->getService()Landroid/bluetooth/IBluetoothCsipSetCoordinator;

    move-result-object v0

    .line 360
    .local v0, "service":Landroid/bluetooth/IBluetoothCsipSetCoordinator;
    const-string v1, "BluetoothCsipSetCoordinator"

    if-nez v0, :cond_e

    .line 361
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_43

    .line 363
    :cond_e
    invoke-direct {p0}, Landroid/bluetooth/BluetoothCsipSetCoordinator;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_43

    .line 365
    :try_start_14
    iget-object v2, p0, Landroid/bluetooth/BluetoothCsipSetCoordinator;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, v2}, Landroid/bluetooth/IBluetoothCsipSetCoordinator;->getAllGroupIds(Landroid/os/ParcelUuid;Landroid/content/AttributionSource;)Ljava/util/List;

    move-result-object v1
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_1a} :catch_1b

    return-object v1

    .line 366
    :catch_1b
    move-exception v2

    .line 367
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 370
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_43
    :goto_43
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    return-object v1
.end method

.method public whitelist getConnectedDevices()Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/bluetooth/BluetoothDevice;",
            ">;"
        }
    .end annotation

    .line 377
    invoke-direct {p0}, Landroid/bluetooth/BluetoothCsipSetCoordinator;->getService()Landroid/bluetooth/IBluetoothCsipSetCoordinator;

    move-result-object v0

    .line 378
    .local v0, "service":Landroid/bluetooth/IBluetoothCsipSetCoordinator;
    const-string v1, "BluetoothCsipSetCoordinator"

    if-nez v0, :cond_e

    .line 379
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_43

    .line 381
    :cond_e
    invoke-direct {p0}, Landroid/bluetooth/BluetoothCsipSetCoordinator;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_43

    .line 383
    :try_start_14
    iget-object v2, p0, Landroid/bluetooth/BluetoothCsipSetCoordinator;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, v2}, Landroid/bluetooth/IBluetoothCsipSetCoordinator;->getConnectedDevices(Landroid/content/AttributionSource;)Ljava/util/List;

    move-result-object v1
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_1a} :catch_1b

    return-object v1

    .line 384
    :catch_1b
    move-exception v2

    .line 385
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 388
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_43
    :goto_43
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    return-object v1
.end method

.method public whitelist getConnectionPolicy(Landroid/bluetooth/BluetoothDevice;)I
    .registers 7
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 477
    invoke-direct {p0}, Landroid/bluetooth/BluetoothCsipSetCoordinator;->getService()Landroid/bluetooth/IBluetoothCsipSetCoordinator;

    move-result-object v0

    .line 478
    .local v0, "service":Landroid/bluetooth/IBluetoothCsipSetCoordinator;
    const-string v1, "BluetoothCsipSetCoordinator"

    if-nez v0, :cond_e

    .line 479
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_49

    .line 481
    :cond_e
    invoke-direct {p0}, Landroid/bluetooth/BluetoothCsipSetCoordinator;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_49

    invoke-static {p1}, Landroid/bluetooth/BluetoothCsipSetCoordinator;->isValidDevice(Landroid/bluetooth/BluetoothDevice;)Z

    move-result v2

    if-eqz v2, :cond_49

    .line 483
    :try_start_1a
    iget-object v2, p0, Landroid/bluetooth/BluetoothCsipSetCoordinator;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, v2}, Landroid/bluetooth/IBluetoothCsipSetCoordinator;->getConnectionPolicy(Landroid/bluetooth/BluetoothDevice;Landroid/content/AttributionSource;)I

    move-result v1
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_20} :catch_21

    return v1

    .line 484
    :catch_21
    move-exception v2

    .line 485
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 488
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_49
    :goto_49
    const/4 v1, 0x0

    return v1
.end method

.method public whitelist getConnectionState(Landroid/bluetooth/BluetoothDevice;)I
    .registers 7
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;

    .line 415
    invoke-direct {p0}, Landroid/bluetooth/BluetoothCsipSetCoordinator;->getService()Landroid/bluetooth/IBluetoothCsipSetCoordinator;

    move-result-object v0

    .line 416
    .local v0, "service":Landroid/bluetooth/IBluetoothCsipSetCoordinator;
    const-string v1, "BluetoothCsipSetCoordinator"

    if-nez v0, :cond_e

    .line 417
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_43

    .line 419
    :cond_e
    invoke-direct {p0}, Landroid/bluetooth/BluetoothCsipSetCoordinator;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_43

    .line 421
    :try_start_14
    iget-object v2, p0, Landroid/bluetooth/BluetoothCsipSetCoordinator;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, v2}, Landroid/bluetooth/IBluetoothCsipSetCoordinator;->getConnectionState(Landroid/bluetooth/BluetoothDevice;Landroid/content/AttributionSource;)I

    move-result v1
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_1a} :catch_1b

    return v1

    .line 422
    :catch_1b
    move-exception v2

    .line 423
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 426
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_43
    :goto_43
    const/4 v1, 0x0

    return v1
.end method

.method public whitelist getDevicesMatchingConnectionStates([I)Ljava/util/List;
    .registers 7
    .param p1, "states"    # [I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I)",
            "Ljava/util/List<",
            "Landroid/bluetooth/BluetoothDevice;",
            ">;"
        }
    .end annotation

    .line 396
    invoke-direct {p0}, Landroid/bluetooth/BluetoothCsipSetCoordinator;->getService()Landroid/bluetooth/IBluetoothCsipSetCoordinator;

    move-result-object v0

    .line 397
    .local v0, "service":Landroid/bluetooth/IBluetoothCsipSetCoordinator;
    const-string v1, "BluetoothCsipSetCoordinator"

    if-nez v0, :cond_e

    .line 398
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_43

    .line 400
    :cond_e
    invoke-direct {p0}, Landroid/bluetooth/BluetoothCsipSetCoordinator;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_43

    .line 402
    :try_start_14
    iget-object v2, p0, Landroid/bluetooth/BluetoothCsipSetCoordinator;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, v2}, Landroid/bluetooth/IBluetoothCsipSetCoordinator;->getDevicesMatchingConnectionStates([ILandroid/content/AttributionSource;)Ljava/util/List;

    move-result-object v1
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_1a} :catch_1b

    return-object v1

    .line 403
    :catch_1b
    move-exception v2

    .line 404
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 407
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_43
    :goto_43
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    return-object v1
.end method

.method public whitelist getGroupUuidMapByDevice(Landroid/bluetooth/BluetoothDevice;)Ljava/util/Map;
    .registers 7
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/bluetooth/BluetoothDevice;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/os/ParcelUuid;",
            ">;"
        }
    .end annotation

    .line 335
    invoke-direct {p0}, Landroid/bluetooth/BluetoothCsipSetCoordinator;->getService()Landroid/bluetooth/IBluetoothCsipSetCoordinator;

    move-result-object v0

    .line 336
    .local v0, "service":Landroid/bluetooth/IBluetoothCsipSetCoordinator;
    const-string v1, "BluetoothCsipSetCoordinator"

    if-nez v0, :cond_e

    .line 337
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_43

    .line 339
    :cond_e
    invoke-direct {p0}, Landroid/bluetooth/BluetoothCsipSetCoordinator;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_43

    .line 341
    :try_start_14
    iget-object v2, p0, Landroid/bluetooth/BluetoothCsipSetCoordinator;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, v2}, Landroid/bluetooth/IBluetoothCsipSetCoordinator;->getGroupUuidMapByDevice(Landroid/bluetooth/BluetoothDevice;Landroid/content/AttributionSource;)Ljava/util/Map;

    move-result-object v1
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_1a} :catch_1b

    return-object v1

    .line 342
    :catch_1b
    move-exception v2

    .line 343
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 346
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_43
    :goto_43
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    return-object v1
.end method

.method public whitelist lockGroup(ILjava/util/concurrent/Executor;Landroid/bluetooth/BluetoothCsipSetCoordinator$ClientLockCallback;)Ljava/util/UUID;
    .registers 11
    .param p1, "groupId"    # I
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .param p3, "callback"    # Landroid/bluetooth/BluetoothCsipSetCoordinator$ClientLockCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 276
    const-string v0, "executor cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 277
    const-string v0, "callback cannot be null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 278
    invoke-direct {p0}, Landroid/bluetooth/BluetoothCsipSetCoordinator;->getService()Landroid/bluetooth/IBluetoothCsipSetCoordinator;

    move-result-object v0

    .line 279
    .local v0, "service":Landroid/bluetooth/IBluetoothCsipSetCoordinator;
    const/4 v1, 0x0

    const-string v2, "BluetoothCsipSetCoordinator"

    if-nez v0, :cond_19

    .line 280
    const-string v3, "Proxy not attached to service"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5a

    .line 282
    :cond_19
    invoke-direct {p0}, Landroid/bluetooth/BluetoothCsipSetCoordinator;->isEnabled()Z

    move-result v3

    if-eqz v3, :cond_5a

    .line 283
    new-instance v3, Landroid/bluetooth/BluetoothCsipSetCoordinator$BluetoothCsipSetCoordinatorLockCallbackDelegate;

    invoke-direct {v3, p2, p3}, Landroid/bluetooth/BluetoothCsipSetCoordinator$BluetoothCsipSetCoordinatorLockCallbackDelegate;-><init>(Ljava/util/concurrent/Executor;Landroid/bluetooth/BluetoothCsipSetCoordinator$ClientLockCallback;)V

    .line 286
    .local v3, "delegate":Landroid/bluetooth/IBluetoothCsipSetCoordinatorLockCallback;
    :try_start_24
    iget-object v4, p0, Landroid/bluetooth/BluetoothCsipSetCoordinator;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, v3, v4}, Landroid/bluetooth/IBluetoothCsipSetCoordinator;->lockGroup(ILandroid/bluetooth/IBluetoothCsipSetCoordinatorLockCallback;Landroid/content/AttributionSource;)Landroid/os/ParcelUuid;

    move-result-object v4

    .line 287
    .local v4, "ret":Landroid/os/ParcelUuid;
    if-nez v4, :cond_2d

    goto :goto_31

    :cond_2d
    invoke-virtual {v4}, Landroid/os/ParcelUuid;->getUuid()Ljava/util/UUID;

    move-result-object v1
    :try_end_31
    .catch Landroid/os/RemoteException; {:try_start_24 .. :try_end_31} :catch_32

    :goto_31
    return-object v1

    .line 288
    .end local v4    # "ret":Landroid/os/ParcelUuid;
    :catch_32
    move-exception v4

    .line 289
    .local v4, "e":Landroid/os/RemoteException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    new-instance v6, Ljava/lang/Throwable;

    invoke-direct {v6}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v6}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 292
    .end local v3    # "delegate":Landroid/bluetooth/IBluetoothCsipSetCoordinatorLockCallback;
    .end local v4    # "e":Landroid/os/RemoteException;
    :cond_5a
    :goto_5a
    return-object v1
.end method

.method public blacklist onServiceConnected(Landroid/os/IBinder;)V
    .registers 3
    .param p1, "service"    # Landroid/os/IBinder;

    .line 238
    invoke-static {p1}, Landroid/bluetooth/IBluetoothCsipSetCoordinator$Stub;->asInterface(Landroid/os/IBinder;)Landroid/bluetooth/IBluetoothCsipSetCoordinator;

    move-result-object v0

    iput-object v0, p0, Landroid/bluetooth/BluetoothCsipSetCoordinator;->mService:Landroid/bluetooth/IBluetoothCsipSetCoordinator;

    .line 239
    return-void
.end method

.method public blacklist onServiceDisconnected()V
    .registers 2

    .line 244
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/bluetooth/BluetoothCsipSetCoordinator;->mService:Landroid/bluetooth/IBluetoothCsipSetCoordinator;

    .line 245
    return-void
.end method

.method public whitelist setConnectionPolicy(Landroid/bluetooth/BluetoothDevice;I)Z
    .registers 8
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "connectionPolicy"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 446
    invoke-direct {p0}, Landroid/bluetooth/BluetoothCsipSetCoordinator;->getService()Landroid/bluetooth/IBluetoothCsipSetCoordinator;

    move-result-object v0

    .line 447
    .local v0, "service":Landroid/bluetooth/IBluetoothCsipSetCoordinator;
    const-string v1, "BluetoothCsipSetCoordinator"

    if-nez v0, :cond_e

    .line 448
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4f

    .line 450
    :cond_e
    invoke-direct {p0}, Landroid/bluetooth/BluetoothCsipSetCoordinator;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_4f

    .line 451
    invoke-static {p1}, Landroid/bluetooth/BluetoothCsipSetCoordinator;->isValidDevice(Landroid/bluetooth/BluetoothDevice;)Z

    move-result v2

    if-eqz v2, :cond_4f

    if-eqz p2, :cond_20

    const/16 v2, 0x64

    if-ne p2, v2, :cond_4f

    .line 455
    :cond_20
    :try_start_20
    iget-object v2, p0, Landroid/bluetooth/BluetoothCsipSetCoordinator;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, p2, v2}, Landroid/bluetooth/IBluetoothCsipSetCoordinator;->setConnectionPolicy(Landroid/bluetooth/BluetoothDevice;ILandroid/content/AttributionSource;)Z

    move-result v1
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_26} :catch_27

    return v1

    .line 456
    :catch_27
    move-exception v2

    .line 457
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 460
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_4f
    :goto_4f
    const/4 v1, 0x0

    return v1
.end method

.method public whitelist unlockGroup(Ljava/util/UUID;)Z
    .registers 7
    .param p1, "lockUuid"    # Ljava/util/UUID;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 307
    const-string v0, "lockUuid cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 308
    invoke-direct {p0}, Landroid/bluetooth/BluetoothCsipSetCoordinator;->getService()Landroid/bluetooth/IBluetoothCsipSetCoordinator;

    move-result-object v0

    .line 309
    .local v0, "service":Landroid/bluetooth/IBluetoothCsipSetCoordinator;
    const-string v1, "BluetoothCsipSetCoordinator"

    if-nez v0, :cond_13

    .line 310
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4d

    .line 312
    :cond_13
    invoke-direct {p0}, Landroid/bluetooth/BluetoothCsipSetCoordinator;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_4d

    .line 314
    :try_start_19
    new-instance v2, Landroid/os/ParcelUuid;

    invoke-direct {v2, p1}, Landroid/os/ParcelUuid;-><init>(Ljava/util/UUID;)V

    iget-object v3, p0, Landroid/bluetooth/BluetoothCsipSetCoordinator;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, v2, v3}, Landroid/bluetooth/IBluetoothCsipSetCoordinator;->unlockGroup(Landroid/os/ParcelUuid;Landroid/content/AttributionSource;)V
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_23} :catch_25

    .line 315
    const/4 v1, 0x1

    return v1

    .line 316
    :catch_25
    move-exception v2

    .line 317
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 320
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_4d
    :goto_4d
    const/4 v1, 0x0

    return v1
.end method
