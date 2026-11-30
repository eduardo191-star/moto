.class public final Landroid/bluetooth/BluetoothVolumeControl;
.super Ljava/lang/Object;
.source "BluetoothVolumeControl.java"

# interfaces
.implements Landroid/bluetooth/BluetoothProfile;
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/bluetooth/BluetoothVolumeControl$VolumeControlNotifyCallback;,
        Landroid/bluetooth/BluetoothVolumeControl$Callback;
    }
.end annotation


# static fields
.field public static final whitelist ACTION_CONNECTION_STATE_CHANGED:Ljava/lang/String; = "android.bluetooth.volume-control.profile.action.CONNECTION_STATE_CHANGED"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field private static final blacklist DBG:Z = true

.field private static final blacklist TAG:Ljava/lang/String; = "BluetoothVolumeControl"

.field private static final blacklist VDBG:Z = false


# instance fields
.field private blacklist mAdapter:Landroid/bluetooth/BluetoothAdapter;

.field private final blacklist mAttributionSource:Landroid/content/AttributionSource;

.field private final blacklist mCallback:Landroid/bluetooth/IBluetoothVolumeControlCallback;

.field private final blacklist mCallbackExecutorMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/bluetooth/BluetoothVolumeControl$Callback;",
            "Ljava/util/concurrent/Executor;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mCloseGuard:Landroid/util/CloseGuard;

.field private blacklist mService:Landroid/bluetooth/IBluetoothVolumeControl;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmAttributionSource(Landroid/bluetooth/BluetoothVolumeControl;)Landroid/content/AttributionSource;
    .registers 1

    iget-object p0, p0, Landroid/bluetooth/BluetoothVolumeControl;->mAttributionSource:Landroid/content/AttributionSource;

    return-object p0
.end method

.method constructor blacklist <init>(Landroid/content/Context;Landroid/bluetooth/BluetoothAdapter;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "adapter"    # Landroid/bluetooth/BluetoothAdapter;

    .line 255
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/bluetooth/BluetoothVolumeControl;->mCallbackExecutorMap:Ljava/util/Map;

    .line 167
    new-instance v0, Landroid/bluetooth/BluetoothVolumeControl$VolumeControlNotifyCallback;

    iget-object v1, p0, Landroid/bluetooth/BluetoothVolumeControl;->mCallbackExecutorMap:Ljava/util/Map;

    invoke-direct {v0, p0, v1}, Landroid/bluetooth/BluetoothVolumeControl$VolumeControlNotifyCallback;-><init>(Landroid/bluetooth/BluetoothVolumeControl;Ljava/util/Map;)V

    iput-object v0, p0, Landroid/bluetooth/BluetoothVolumeControl;->mCallback:Landroid/bluetooth/IBluetoothVolumeControlCallback;

    .line 256
    iput-object p2, p0, Landroid/bluetooth/BluetoothVolumeControl;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    .line 257
    invoke-virtual {p2}, Landroid/bluetooth/BluetoothAdapter;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v0

    iput-object v0, p0, Landroid/bluetooth/BluetoothVolumeControl;->mAttributionSource:Landroid/content/AttributionSource;

    .line 258
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/bluetooth/BluetoothVolumeControl;->mService:Landroid/bluetooth/IBluetoothVolumeControl;

    .line 260
    new-instance v0, Landroid/util/CloseGuard;

    invoke-direct {v0}, Landroid/util/CloseGuard;-><init>()V

    iput-object v0, p0, Landroid/bluetooth/BluetoothVolumeControl;->mCloseGuard:Landroid/util/CloseGuard;

    .line 261
    iget-object v0, p0, Landroid/bluetooth/BluetoothVolumeControl;->mCloseGuard:Landroid/util/CloseGuard;

    const-string v1, "close"

    invoke-virtual {v0, v1}, Landroid/util/CloseGuard;->open(Ljava/lang/String;)V

    .line 262
    return-void
.end method

.method private blacklist getService()Landroid/bluetooth/IBluetoothVolumeControl;
    .registers 2

    .line 311
    iget-object v0, p0, Landroid/bluetooth/BluetoothVolumeControl;->mService:Landroid/bluetooth/IBluetoothVolumeControl;

    return-object v0
.end method

.method private blacklist isEnabled()Z
    .registers 3

    .line 800
    iget-object v0, p0, Landroid/bluetooth/BluetoothVolumeControl;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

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

    .line 804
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

    .line 808
    const-string v0, "BluetoothVolumeControl"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 809
    return-void
.end method

.method private blacklist setVolumeOffsetInternal(Landroid/bluetooth/BluetoothDevice;II)V
    .registers 9
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "instanceId"    # I
    .param p3, "volumeOffset"    # I

    .line 583
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setVolumeOffset("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " volumeOffset: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/bluetooth/BluetoothVolumeControl;->log(Ljava/lang/String;)V

    .line 592
    invoke-direct {p0}, Landroid/bluetooth/BluetoothVolumeControl;->getService()Landroid/bluetooth/IBluetoothVolumeControl;

    move-result-object v0

    .line 593
    .local v0, "service":Landroid/bluetooth/IBluetoothVolumeControl;
    const-string v1, "BluetoothVolumeControl"

    if-nez v0, :cond_4a

    .line 594
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 595
    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/bluetooth/BluetoothVolumeControl;->log(Ljava/lang/String;)V

    goto :goto_7e

    .line 596
    :cond_4a
    invoke-direct {p0}, Landroid/bluetooth/BluetoothVolumeControl;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_7e

    .line 598
    :try_start_50
    iget-object v2, p0, Landroid/bluetooth/BluetoothVolumeControl;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, p2, p3, v2}, Landroid/bluetooth/IBluetoothVolumeControl;->setVolumeOffset(Landroid/bluetooth/BluetoothDevice;IILandroid/content/AttributionSource;)V
    :try_end_55
    .catch Landroid/os/RemoteException; {:try_start_50 .. :try_end_55} :catch_56

    .line 601
    goto :goto_7e

    .line 599
    :catch_56
    move-exception v2

    .line 600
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

    .line 603
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_7e
    :goto_7e
    return-void
.end method


# virtual methods
.method public whitelist test-api close()V
    .registers 2

    .line 284
    iget-object v0, p0, Landroid/bluetooth/BluetoothVolumeControl;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0, p0}, Landroid/bluetooth/BluetoothAdapter;->closeProfileProxy(Landroid/bluetooth/BluetoothProfile;)V

    .line 285
    return-void
.end method

.method protected whitelist test-api finalize()V
    .registers 2

    .line 267
    iget-object v0, p0, Landroid/bluetooth/BluetoothVolumeControl;->mCloseGuard:Landroid/util/CloseGuard;

    if-eqz v0, :cond_9

    .line 268
    iget-object v0, p0, Landroid/bluetooth/BluetoothVolumeControl;->mCloseGuard:Landroid/util/CloseGuard;

    invoke-virtual {v0}, Landroid/util/CloseGuard;->warnIfOpen()V

    .line 270
    :cond_9
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothVolumeControl;->close()V

    .line 271
    return-void
.end method

.method public blacklist getAdapter()Landroid/bluetooth/BluetoothAdapter;
    .registers 2

    .line 317
    iget-object v0, p0, Landroid/bluetooth/BluetoothVolumeControl;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    return-object v0
.end method

.method public whitelist getConnectedDevices()Ljava/util/List;
    .registers 6
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/bluetooth/BluetoothDevice;",
            ">;"
        }
    .end annotation

    .line 334
    const-string v0, "getConnectedDevices()"

    invoke-static {v0}, Landroid/bluetooth/BluetoothVolumeControl;->log(Ljava/lang/String;)V

    .line 335
    invoke-direct {p0}, Landroid/bluetooth/BluetoothVolumeControl;->getService()Landroid/bluetooth/IBluetoothVolumeControl;

    move-result-object v0

    .line 336
    .local v0, "service":Landroid/bluetooth/IBluetoothVolumeControl;
    const-string v1, "BluetoothVolumeControl"

    if-nez v0, :cond_1f

    .line 337
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 338
    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/bluetooth/BluetoothVolumeControl;->log(Ljava/lang/String;)V

    goto :goto_5a

    .line 339
    :cond_1f
    invoke-direct {p0}, Landroid/bluetooth/BluetoothVolumeControl;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_5a

    .line 341
    :try_start_25
    iget-object v2, p0, Landroid/bluetooth/BluetoothVolumeControl;->mAttributionSource:Landroid/content/AttributionSource;

    .line 342
    invoke-interface {v0, v2}, Landroid/bluetooth/IBluetoothVolumeControl;->getConnectedDevices(Landroid/content/AttributionSource;)Ljava/util/List;

    move-result-object v2

    iget-object v3, p0, Landroid/bluetooth/BluetoothVolumeControl;->mAttributionSource:Landroid/content/AttributionSource;

    .line 341
    invoke-static {v2, v3}, Landroid/bluetooth/Attributable;->setAttributionSource(Ljava/util/List;Landroid/content/AttributionSource;)Ljava/util/List;

    move-result-object v1
    :try_end_31
    .catch Landroid/os/RemoteException; {:try_start_25 .. :try_end_31} :catch_32

    return-object v1

    .line 343
    :catch_32
    move-exception v2

    .line 344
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

    .line 347
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_5a
    :goto_5a
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    return-object v1
.end method

.method public whitelist getConnectionPolicy(Landroid/bluetooth/BluetoothDevice;)I
    .registers 7
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 739
    invoke-direct {p0}, Landroid/bluetooth/BluetoothVolumeControl;->getService()Landroid/bluetooth/IBluetoothVolumeControl;

    move-result-object v0

    .line 740
    .local v0, "service":Landroid/bluetooth/IBluetoothVolumeControl;
    const-string v1, "BluetoothVolumeControl"

    if-nez v0, :cond_1a

    .line 741
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 742
    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/bluetooth/BluetoothVolumeControl;->log(Ljava/lang/String;)V

    goto :goto_55

    .line 743
    :cond_1a
    invoke-direct {p0}, Landroid/bluetooth/BluetoothVolumeControl;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_55

    invoke-static {p1}, Landroid/bluetooth/BluetoothVolumeControl;->isValidDevice(Landroid/bluetooth/BluetoothDevice;)Z

    move-result v2

    if-eqz v2, :cond_55

    .line 745
    :try_start_26
    iget-object v2, p0, Landroid/bluetooth/BluetoothVolumeControl;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, v2}, Landroid/bluetooth/IBluetoothVolumeControl;->getConnectionPolicy(Landroid/bluetooth/BluetoothDevice;Landroid/content/AttributionSource;)I

    move-result v1
    :try_end_2c
    .catch Landroid/os/RemoteException; {:try_start_26 .. :try_end_2c} :catch_2d

    return v1

    .line 746
    :catch_2d
    move-exception v2

    .line 747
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

    .line 750
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_55
    :goto_55
    const/4 v1, 0x0

    return v1
.end method

.method public whitelist getConnectionState(Landroid/bluetooth/BluetoothDevice;)I
    .registers 7
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;

    .line 385
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getConnectionState("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/bluetooth/BluetoothVolumeControl;->log(Ljava/lang/String;)V

    .line 386
    invoke-direct {p0}, Landroid/bluetooth/BluetoothVolumeControl;->getService()Landroid/bluetooth/IBluetoothVolumeControl;

    move-result-object v0

    .line 387
    .local v0, "service":Landroid/bluetooth/IBluetoothVolumeControl;
    const-string v1, "BluetoothVolumeControl"

    if-nez v0, :cond_2a

    .line 388
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_65

    .line 390
    :cond_2a
    invoke-direct {p0}, Landroid/bluetooth/BluetoothVolumeControl;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_65

    invoke-static {p1}, Landroid/bluetooth/BluetoothVolumeControl;->isValidDevice(Landroid/bluetooth/BluetoothDevice;)Z

    move-result v2

    if-eqz v2, :cond_65

    .line 392
    :try_start_36
    iget-object v2, p0, Landroid/bluetooth/BluetoothVolumeControl;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, v2}, Landroid/bluetooth/IBluetoothVolumeControl;->getConnectionState(Landroid/bluetooth/BluetoothDevice;Landroid/content/AttributionSource;)I

    move-result v1
    :try_end_3c
    .catch Landroid/os/RemoteException; {:try_start_36 .. :try_end_3c} :catch_3d

    return v1

    .line 393
    :catch_3d
    move-exception v2

    .line 394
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

    .line 397
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_65
    :goto_65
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

    .line 359
    const-string v0, "getDevicesMatchingStates()"

    invoke-static {v0}, Landroid/bluetooth/BluetoothVolumeControl;->log(Ljava/lang/String;)V

    .line 360
    invoke-direct {p0}, Landroid/bluetooth/BluetoothVolumeControl;->getService()Landroid/bluetooth/IBluetoothVolumeControl;

    move-result-object v0

    .line 361
    .local v0, "service":Landroid/bluetooth/IBluetoothVolumeControl;
    const-string v1, "BluetoothVolumeControl"

    if-nez v0, :cond_1f

    .line 362
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 363
    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/bluetooth/BluetoothVolumeControl;->log(Ljava/lang/String;)V

    goto :goto_5a

    .line 364
    :cond_1f
    invoke-direct {p0}, Landroid/bluetooth/BluetoothVolumeControl;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_5a

    .line 366
    :try_start_25
    iget-object v2, p0, Landroid/bluetooth/BluetoothVolumeControl;->mAttributionSource:Landroid/content/AttributionSource;

    .line 367
    invoke-interface {v0, p1, v2}, Landroid/bluetooth/IBluetoothVolumeControl;->getDevicesMatchingConnectionStates([ILandroid/content/AttributionSource;)Ljava/util/List;

    move-result-object v2

    iget-object v3, p0, Landroid/bluetooth/BluetoothVolumeControl;->mAttributionSource:Landroid/content/AttributionSource;

    .line 366
    invoke-static {v2, v3}, Landroid/bluetooth/Attributable;->setAttributionSource(Ljava/util/List;Landroid/content/AttributionSource;)Ljava/util/List;

    move-result-object v1
    :try_end_31
    .catch Landroid/os/RemoteException; {:try_start_25 .. :try_end_31} :catch_32

    return-object v1

    .line 369
    :catch_32
    move-exception v2

    .line 370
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

    .line 373
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_5a
    :goto_5a
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    return-object v1
.end method

.method public whitelist getNumberOfVolumeOffsetInstances(Landroid/bluetooth/BluetoothDevice;)I
    .registers 9
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 659
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getNumberOfVolumeOffsetInstances("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/bluetooth/BluetoothVolumeControl;->log(Ljava/lang/String;)V

    .line 660
    invoke-direct {p0}, Landroid/bluetooth/BluetoothVolumeControl;->getService()Landroid/bluetooth/IBluetoothVolumeControl;

    move-result-object v0

    .line 661
    .local v0, "service":Landroid/bluetooth/IBluetoothVolumeControl;
    const/4 v1, 0x0

    .line 663
    .local v1, "defaultValue":I
    const-string v2, "BluetoothVolumeControl"

    const/4 v3, 0x0

    if-nez v0, :cond_38

    .line 664
    const-string v4, "Proxy not attached to service"

    invoke-static {v2, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 665
    new-instance v2, Ljava/lang/Throwable;

    invoke-direct {v2}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v2}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/bluetooth/BluetoothVolumeControl;->log(Ljava/lang/String;)V

    .line 666
    return v3

    .line 669
    :cond_38
    invoke-direct {p0}, Landroid/bluetooth/BluetoothVolumeControl;->isEnabled()Z

    move-result v4

    if-nez v4, :cond_3f

    .line 670
    return v3

    .line 673
    :cond_3f
    :try_start_3f
    iget-object v4, p0, Landroid/bluetooth/BluetoothVolumeControl;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, v4}, Landroid/bluetooth/IBluetoothVolumeControl;->getNumberOfVolumeOffsetInstances(Landroid/bluetooth/BluetoothDevice;Landroid/content/AttributionSource;)I

    move-result v2
    :try_end_45
    .catch Landroid/os/RemoteException; {:try_start_3f .. :try_end_45} :catch_46

    return v2

    .line 674
    :catch_46
    move-exception v4

    .line 675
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

    .line 678
    .end local v4    # "e":Landroid/os/RemoteException;
    return v3
.end method

.method public whitelist isVolumeOffsetAvailable(Landroid/bluetooth/BluetoothDevice;)Z
    .registers 8
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 622
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isVolumeOffsetAvailable("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/bluetooth/BluetoothVolumeControl;->log(Ljava/lang/String;)V

    .line 623
    invoke-direct {p0}, Landroid/bluetooth/BluetoothVolumeControl;->getService()Landroid/bluetooth/IBluetoothVolumeControl;

    move-result-object v0

    .line 624
    .local v0, "service":Landroid/bluetooth/IBluetoothVolumeControl;
    const-string v1, "BluetoothVolumeControl"

    const/4 v2, 0x0

    if-nez v0, :cond_37

    .line 625
    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 626
    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/bluetooth/BluetoothVolumeControl;->log(Ljava/lang/String;)V

    .line 627
    return v2

    .line 630
    :cond_37
    invoke-direct {p0}, Landroid/bluetooth/BluetoothVolumeControl;->isEnabled()Z

    move-result v3

    if-nez v3, :cond_3e

    .line 631
    return v2

    .line 635
    :cond_3e
    :try_start_3e
    iget-object v3, p0, Landroid/bluetooth/BluetoothVolumeControl;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, v3}, Landroid/bluetooth/IBluetoothVolumeControl;->isVolumeOffsetAvailable(Landroid/bluetooth/BluetoothDevice;Landroid/content/AttributionSource;)Z

    move-result v1
    :try_end_44
    .catch Landroid/os/RemoteException; {:try_start_3e .. :try_end_44} :catch_45

    return v1

    .line 636
    :catch_45
    move-exception v3

    .line 637
    .local v3, "e":Landroid/os/RemoteException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    new-instance v5, Ljava/lang/Throwable;

    invoke-direct {v5}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v5}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 640
    .end local v3    # "e":Landroid/os/RemoteException;
    return v2
.end method

.method public blacklist onServiceConnected(Landroid/os/IBinder;)V
    .registers 6
    .param p1, "service"    # Landroid/os/IBinder;

    .line 290
    invoke-static {p1}, Landroid/bluetooth/IBluetoothVolumeControl$Stub;->asInterface(Landroid/os/IBinder;)Landroid/bluetooth/IBluetoothVolumeControl;

    move-result-object v0

    iput-object v0, p0, Landroid/bluetooth/BluetoothVolumeControl;->mService:Landroid/bluetooth/IBluetoothVolumeControl;

    .line 292
    iget-object v0, p0, Landroid/bluetooth/BluetoothVolumeControl;->mCallbackExecutorMap:Ljava/util/Map;

    monitor-enter v0

    .line 293
    :try_start_9
    iget-object v1, p0, Landroid/bluetooth/BluetoothVolumeControl;->mCallbackExecutorMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_13

    .line 294
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_9 .. :try_end_12} :catchall_27

    return-void

    .line 297
    :cond_13
    :try_start_13
    iget-object v1, p0, Landroid/bluetooth/BluetoothVolumeControl;->mService:Landroid/bluetooth/IBluetoothVolumeControl;

    iget-object v2, p0, Landroid/bluetooth/BluetoothVolumeControl;->mCallback:Landroid/bluetooth/IBluetoothVolumeControlCallback;

    iget-object v3, p0, Landroid/bluetooth/BluetoothVolumeControl;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v1, v2, v3}, Landroid/bluetooth/IBluetoothVolumeControl;->registerCallback(Landroid/bluetooth/IBluetoothVolumeControlCallback;Landroid/content/AttributionSource;)V
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_13 .. :try_end_1c} :catch_1d
    .catchall {:try_start_13 .. :try_end_1c} :catchall_27

    .line 300
    goto :goto_25

    .line 298
    :catch_1d
    move-exception v1

    .line 299
    .local v1, "e":Landroid/os/RemoteException;
    :try_start_1e
    const-string v2, "BluetoothVolumeControl"

    const-string v3, "onBluetoothServiceUp: Failed to register VolumeControl callback"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 301
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_25
    monitor-exit v0

    .line 302
    return-void

    .line 301
    :catchall_27
    move-exception v1

    monitor-exit v0
    :try_end_29
    .catchall {:try_start_1e .. :try_end_29} :catchall_27

    throw v1
.end method

.method public blacklist onServiceDisconnected()V
    .registers 2

    .line 307
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/bluetooth/BluetoothVolumeControl;->mService:Landroid/bluetooth/IBluetoothVolumeControl;

    .line 308
    return-void
.end method

.method public whitelist registerCallback(Ljava/util/concurrent/Executor;Landroid/bluetooth/BluetoothVolumeControl$Callback;)V
    .registers 9
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/bluetooth/BluetoothVolumeControl$Callback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 422
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 423
    const-string v0, "callback cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 424
    const-string v0, "registerCallback"

    invoke-static {v0}, Landroid/bluetooth/BluetoothVolumeControl;->log(Ljava/lang/String;)V

    .line 425
    iget-object v0, p0, Landroid/bluetooth/BluetoothVolumeControl;->mCallbackExecutorMap:Ljava/util/Map;

    monitor-enter v0

    .line 426
    :try_start_12
    iget-object v1, p0, Landroid/bluetooth/BluetoothVolumeControl;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v1

    if-nez v1, :cond_21

    .line 430
    iget-object v1, p0, Landroid/bluetooth/BluetoothVolumeControl;->mCallbackExecutorMap:Ljava/util/Map;

    invoke-interface {v1, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 431
    monitor-exit v0

    return-void

    .line 435
    :cond_21
    iget-object v1, p0, Landroid/bluetooth/BluetoothVolumeControl;->mCallbackExecutorMap:Ljava/util/Map;

    invoke-interface {v1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8b

    .line 439
    invoke-direct {p0}, Landroid/bluetooth/BluetoothVolumeControl;->getService()Landroid/bluetooth/IBluetoothVolumeControl;

    move-result-object v1

    .line 440
    .local v1, "service":Landroid/bluetooth/IBluetoothVolumeControl;
    if-nez v1, :cond_31

    .line 441
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_12 .. :try_end_30} :catchall_93

    return-void

    .line 448
    :cond_31
    :try_start_31
    iget-object v2, p0, Landroid/bluetooth/BluetoothVolumeControl;->mCallbackExecutorMap:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    .line 449
    .local v2, "isRegisterCallbackRequired":Z
    iget-object v3, p0, Landroid/bluetooth/BluetoothVolumeControl;->mCallbackExecutorMap:Ljava/util/Map;

    invoke-interface {v3, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 451
    if-eqz v2, :cond_46

    .line 452
    iget-object v3, p0, Landroid/bluetooth/BluetoothVolumeControl;->mCallback:Landroid/bluetooth/IBluetoothVolumeControlCallback;

    iget-object v4, p0, Landroid/bluetooth/BluetoothVolumeControl;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v1, v3, v4}, Landroid/bluetooth/IBluetoothVolumeControl;->registerCallback(Landroid/bluetooth/IBluetoothVolumeControlCallback;Landroid/content/AttributionSource;)V

    goto :goto_54

    .line 454
    :cond_46
    new-instance v3, Landroid/bluetooth/BluetoothVolumeControl$VolumeControlNotifyCallback;

    .line 455
    invoke-static {p2, p1}, Ljava/util/Map;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v4

    invoke-direct {v3, p0, v4}, Landroid/bluetooth/BluetoothVolumeControl$VolumeControlNotifyCallback;-><init>(Landroid/bluetooth/BluetoothVolumeControl;Ljava/util/Map;)V

    iget-object v4, p0, Landroid/bluetooth/BluetoothVolumeControl;->mAttributionSource:Landroid/content/AttributionSource;

    .line 454
    invoke-interface {v1, v3, v4}, Landroid/bluetooth/IBluetoothVolumeControl;->notifyNewRegisteredCallback(Landroid/bluetooth/IBluetoothVolumeControlCallback;Landroid/content/AttributionSource;)V
    :try_end_54
    .catch Landroid/os/RemoteException; {:try_start_31 .. :try_end_54} :catch_57
    .catchall {:try_start_31 .. :try_end_54} :catchall_93

    .line 462
    .end local v2    # "isRegisterCallbackRequired":Z
    :goto_54
    nop

    .line 463
    .end local v1    # "service":Landroid/bluetooth/IBluetoothVolumeControl;
    :try_start_55
    monitor-exit v0

    .line 464
    return-void

    .line 458
    .restart local v1    # "service":Landroid/bluetooth/IBluetoothVolumeControl;
    :catch_57
    move-exception v2

    .line 459
    .local v2, "e":Landroid/os/RemoteException;
    iget-object v3, p0, Landroid/bluetooth/BluetoothVolumeControl;->mCallbackExecutorMap:Ljava/util/Map;

    invoke-interface {v3, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 460
    const-string v3, "BluetoothVolumeControl"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    new-instance v5, Ljava/lang/Throwable;

    invoke-direct {v5}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v5}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 461
    invoke-virtual {v2}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v3

    .end local p0    # "this":Landroid/bluetooth/BluetoothVolumeControl;
    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "callback":Landroid/bluetooth/BluetoothVolumeControl$Callback;
    throw v3

    .line 436
    .end local v1    # "service":Landroid/bluetooth/IBluetoothVolumeControl;
    .end local v2    # "e":Landroid/os/RemoteException;
    .restart local p0    # "this":Landroid/bluetooth/BluetoothVolumeControl;
    .restart local p1    # "executor":Ljava/util/concurrent/Executor;
    .restart local p2    # "callback":Landroid/bluetooth/BluetoothVolumeControl$Callback;
    :cond_8b
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "This callback has already been registered"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/bluetooth/BluetoothVolumeControl;
    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "callback":Landroid/bluetooth/BluetoothVolumeControl$Callback;
    throw v1

    .line 463
    .restart local p0    # "this":Landroid/bluetooth/BluetoothVolumeControl;
    .restart local p1    # "executor":Ljava/util/concurrent/Executor;
    .restart local p2    # "callback":Landroid/bluetooth/BluetoothVolumeControl$Callback;
    :catchall_93
    move-exception v1

    monitor-exit v0
    :try_end_95
    .catchall {:try_start_55 .. :try_end_95} :catchall_93

    throw v1
.end method

.method public whitelist setConnectionPolicy(Landroid/bluetooth/BluetoothDevice;I)Z
    .registers 8
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "connectionPolicy"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 702
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setConnectionPolicy("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/bluetooth/BluetoothVolumeControl;->log(Ljava/lang/String;)V

    .line 703
    invoke-direct {p0}, Landroid/bluetooth/BluetoothVolumeControl;->getService()Landroid/bluetooth/IBluetoothVolumeControl;

    move-result-object v0

    .line 704
    .local v0, "service":Landroid/bluetooth/IBluetoothVolumeControl;
    const-string v1, "BluetoothVolumeControl"

    if-nez v0, :cond_40

    .line 705
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 706
    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/bluetooth/BluetoothVolumeControl;->log(Ljava/lang/String;)V

    goto :goto_81

    .line 707
    :cond_40
    invoke-direct {p0}, Landroid/bluetooth/BluetoothVolumeControl;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_81

    .line 708
    invoke-static {p1}, Landroid/bluetooth/BluetoothVolumeControl;->isValidDevice(Landroid/bluetooth/BluetoothDevice;)Z

    move-result v2

    if-eqz v2, :cond_81

    if-eqz p2, :cond_52

    const/16 v2, 0x64

    if-ne p2, v2, :cond_81

    .line 712
    :cond_52
    :try_start_52
    iget-object v2, p0, Landroid/bluetooth/BluetoothVolumeControl;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, p2, v2}, Landroid/bluetooth/IBluetoothVolumeControl;->setConnectionPolicy(Landroid/bluetooth/BluetoothDevice;ILandroid/content/AttributionSource;)Z

    move-result v1
    :try_end_58
    .catch Landroid/os/RemoteException; {:try_start_52 .. :try_end_58} :catch_59

    return v1

    .line 713
    :catch_59
    move-exception v2

    .line 714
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

    .line 717
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_81
    :goto_81
    const/4 v1, 0x0

    return v1
.end method

.method public whitelist setDeviceVolume(Landroid/bluetooth/BluetoothDevice;IZ)V
    .registers 9
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "volume"    # I
    .param p3, "isGroupOperation"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 783
    if-ltz p2, :cond_55

    const/16 v0, 0xff

    if-gt p2, v0, :cond_55

    .line 786
    invoke-direct {p0}, Landroid/bluetooth/BluetoothVolumeControl;->getService()Landroid/bluetooth/IBluetoothVolumeControl;

    move-result-object v0

    .line 787
    .local v0, "service":Landroid/bluetooth/IBluetoothVolumeControl;
    const-string v1, "BluetoothVolumeControl"

    if-nez v0, :cond_20

    .line 788
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 789
    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/bluetooth/BluetoothVolumeControl;->log(Ljava/lang/String;)V

    goto :goto_54

    .line 790
    :cond_20
    invoke-direct {p0}, Landroid/bluetooth/BluetoothVolumeControl;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_54

    .line 792
    :try_start_26
    iget-object v2, p0, Landroid/bluetooth/BluetoothVolumeControl;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, p2, p3, v2}, Landroid/bluetooth/IBluetoothVolumeControl;->setDeviceVolume(Landroid/bluetooth/BluetoothDevice;IZLandroid/content/AttributionSource;)V
    :try_end_2b
    .catch Landroid/os/RemoteException; {:try_start_26 .. :try_end_2b} :catch_2c

    .line 795
    goto :goto_54

    .line 793
    :catch_2c
    move-exception v2

    .line 794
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

    .line 797
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_54
    :goto_54
    return-void

    .line 784
    .end local v0    # "service":Landroid/bluetooth/IBluetoothVolumeControl;
    :cond_55
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "illegal volume "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setVolumeOffset(Landroid/bluetooth/BluetoothDevice;I)V
    .registers 5
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "volumeOffset"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 531
    const/4 v0, 0x1

    .line 532
    .local v0, "defaultInstanceId":I
    const/4 v1, 0x1

    invoke-direct {p0, p1, v1, p2}, Landroid/bluetooth/BluetoothVolumeControl;->setVolumeOffsetInternal(Landroid/bluetooth/BluetoothDevice;II)V

    .line 533
    return-void
.end method

.method public whitelist setVolumeOffset(Landroid/bluetooth/BluetoothDevice;II)V
    .registers 4
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "instanceId"    # I
    .param p3, "volumeOffset"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 560
    invoke-direct {p0, p1, p2, p3}, Landroid/bluetooth/BluetoothVolumeControl;->setVolumeOffsetInternal(Landroid/bluetooth/BluetoothDevice;II)V

    .line 561
    return-void
.end method

.method public whitelist unregisterCallback(Landroid/bluetooth/BluetoothVolumeControl$Callback;)V
    .registers 6
    .param p1, "callback"    # Landroid/bluetooth/BluetoothVolumeControl$Callback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 486
    const-string v0, "callback cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 487
    const-string v0, "unregisterCallback"

    invoke-static {v0}, Landroid/bluetooth/BluetoothVolumeControl;->log(Ljava/lang/String;)V

    .line 488
    iget-object v0, p0, Landroid/bluetooth/BluetoothVolumeControl;->mCallbackExecutorMap:Ljava/util/Map;

    monitor-enter v0

    .line 489
    :try_start_d
    iget-object v1, p0, Landroid/bluetooth/BluetoothVolumeControl;->mCallbackExecutorMap:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_88

    .line 493
    iget-object v1, p0, Landroid/bluetooth/BluetoothVolumeControl;->mCallbackExecutorMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1f

    .line 494
    monitor-exit v0

    return-void

    .line 496
    :cond_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_d .. :try_end_20} :catchall_90

    .line 500
    :try_start_20
    invoke-direct {p0}, Landroid/bluetooth/BluetoothVolumeControl;->getService()Landroid/bluetooth/IBluetoothVolumeControl;

    move-result-object v0

    .line 501
    .local v0, "service":Landroid/bluetooth/IBluetoothVolumeControl;
    if-eqz v0, :cond_2d

    .line 502
    iget-object v1, p0, Landroid/bluetooth/BluetoothVolumeControl;->mCallback:Landroid/bluetooth/IBluetoothVolumeControlCallback;

    iget-object v2, p0, Landroid/bluetooth/BluetoothVolumeControl;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, v1, v2}, Landroid/bluetooth/IBluetoothVolumeControl;->unregisterCallback(Landroid/bluetooth/IBluetoothVolumeControlCallback;Landroid/content/AttributionSource;)V
    :try_end_2d
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_2d} :catch_59
    .catch Ljava/lang/IllegalStateException; {:try_start_20 .. :try_end_2d} :catch_2e

    .line 509
    .end local v0    # "service":Landroid/bluetooth/IBluetoothVolumeControl;
    :cond_2d
    goto :goto_58

    .line 507
    :catch_2e
    move-exception v0

    .line 508
    .local v0, "e":Ljava/lang/IllegalStateException;
    const-string v1, "BluetoothVolumeControl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v3}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 510
    .end local v0    # "e":Ljava/lang/IllegalStateException;
    :goto_58
    return-void

    .line 504
    :catch_59
    move-exception v0

    .line 505
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "BluetoothVolumeControl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v3}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 506
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 490
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_88
    :try_start_88
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "This callback has not been registered"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/bluetooth/BluetoothVolumeControl;
    .end local p1    # "callback":Landroid/bluetooth/BluetoothVolumeControl$Callback;
    throw v1

    .line 496
    .restart local p0    # "this":Landroid/bluetooth/BluetoothVolumeControl;
    .restart local p1    # "callback":Landroid/bluetooth/BluetoothVolumeControl$Callback;
    :catchall_90
    move-exception v1

    monitor-exit v0
    :try_end_92
    .catchall {:try_start_88 .. :try_end_92} :catchall_90

    throw v1
.end method
