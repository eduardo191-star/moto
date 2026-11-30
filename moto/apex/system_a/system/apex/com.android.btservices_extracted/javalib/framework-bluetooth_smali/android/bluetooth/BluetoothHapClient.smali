.class public final Landroid/bluetooth/BluetoothHapClient;
.super Ljava/lang/Object;
.source "BluetoothHapClient.java"

# interfaces
.implements Landroid/bluetooth/BluetoothProfile;
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/bluetooth/BluetoothHapClient$FeatureMask;,
        Landroid/bluetooth/BluetoothHapClient$HearingAidType;,
        Landroid/bluetooth/BluetoothHapClient$Callback;
    }
.end annotation


# static fields
.field public static final whitelist ACTION_HAP_CONNECTION_STATE_CHANGED:Ljava/lang/String; = "android.bluetooth.action.HAP_CONNECTION_STATE_CHANGED"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final blacklist ACTION_HAP_DEVICE_AVAILABLE:Ljava/lang/String; = "android.bluetooth.action.HAP_DEVICE_AVAILABLE"

.field private static final blacklist DBG:Z = false

.field public static final blacklist EXTRA_HAP_FEATURES:Ljava/lang/String; = "android.bluetooth.extra.HAP_FEATURES"

.field public static final blacklist FEATURE_DYNAMIC_PRESETS_MASK:I = 0x10

.field public static final blacklist FEATURE_HEARING_AID_TYPE_MASK:I = 0x3

.field public static final blacklist FEATURE_INDEPENDENT_PRESETS_MASK:I = 0x8

.field public static final blacklist FEATURE_SYNCHRONIZATED_PRESETS_MASK:I = 0x4

.field public static final blacklist FEATURE_WRITABLE_PRESETS_MASK:I = 0x20

.field public static final whitelist PRESET_INDEX_UNAVAILABLE:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field private static final blacklist TAG:Ljava/lang/String; = "BluetoothHapClient"

.field public static final whitelist TYPE_BANDED:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist TYPE_BINAURAL:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist TYPE_MONAURAL:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist TYPE_RFU:I = 0x3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field private static final blacklist VDBG:Z = false


# instance fields
.field private final blacklist mAdapter:Landroid/bluetooth/BluetoothAdapter;

.field private final blacklist mAttributionSource:Landroid/content/AttributionSource;

.field private final blacklist mCallback:Landroid/bluetooth/IBluetoothHapClientCallback;

.field private final blacklist mCallbackExecutorMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/bluetooth/BluetoothHapClient$Callback;",
            "Ljava/util/concurrent/Executor;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mCloseGuard:Landroid/util/CloseGuard;

.field private blacklist mService:Landroid/bluetooth/IBluetoothHapClient;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmAttributionSource(Landroid/bluetooth/BluetoothHapClient;)Landroid/content/AttributionSource;
    .registers 1

    iget-object p0, p0, Landroid/bluetooth/BluetoothHapClient;->mAttributionSource:Landroid/content/AttributionSource;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCallbackExecutorMap(Landroid/bluetooth/BluetoothHapClient;)Ljava/util/Map;
    .registers 1

    iget-object p0, p0, Landroid/bluetooth/BluetoothHapClient;->mCallbackExecutorMap:Ljava/util/Map;

    return-object p0
.end method

.method constructor blacklist <init>(Landroid/content/Context;Landroid/bluetooth/BluetoothAdapter;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "adapter"    # Landroid/bluetooth/BluetoothAdapter;

    .line 494
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/bluetooth/BluetoothHapClient;->mCallbackExecutorMap:Ljava/util/Map;

    .line 236
    new-instance v0, Landroid/bluetooth/BluetoothHapClient$1;

    invoke-direct {v0, p0}, Landroid/bluetooth/BluetoothHapClient$1;-><init>(Landroid/bluetooth/BluetoothHapClient;)V

    iput-object v0, p0, Landroid/bluetooth/BluetoothHapClient;->mCallback:Landroid/bluetooth/IBluetoothHapClientCallback;

    .line 495
    iput-object p2, p0, Landroid/bluetooth/BluetoothHapClient;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    .line 496
    iget-object v0, p0, Landroid/bluetooth/BluetoothHapClient;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v0

    iput-object v0, p0, Landroid/bluetooth/BluetoothHapClient;->mAttributionSource:Landroid/content/AttributionSource;

    .line 497
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/bluetooth/BluetoothHapClient;->mService:Landroid/bluetooth/IBluetoothHapClient;

    .line 499
    new-instance v0, Landroid/util/CloseGuard;

    invoke-direct {v0}, Landroid/util/CloseGuard;-><init>()V

    iput-object v0, p0, Landroid/bluetooth/BluetoothHapClient;->mCloseGuard:Landroid/util/CloseGuard;

    .line 500
    iget-object v0, p0, Landroid/bluetooth/BluetoothHapClient;->mCloseGuard:Landroid/util/CloseGuard;

    const-string v1, "close"

    invoke-virtual {v0, v1}, Landroid/util/CloseGuard;->open(Ljava/lang/String;)V

    .line 501
    return-void
.end method

.method private blacklist getService()Landroid/bluetooth/IBluetoothHapClient;
    .registers 2

    .line 547
    iget-object v0, p0, Landroid/bluetooth/BluetoothHapClient;->mService:Landroid/bluetooth/IBluetoothHapClient;

    return-object v0
.end method

.method private blacklist isEnabled()Z
    .registers 3

    .line 1374
    iget-object v0, p0, Landroid/bluetooth/BluetoothHapClient;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getState()I

    move-result v0

    const/16 v1, 0xc

    if-ne v0, v1, :cond_c

    const/4 v0, 0x1

    return v0

    .line 1375
    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method private blacklist isValidDevice(Landroid/bluetooth/BluetoothDevice;)Z
    .registers 4
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;

    .line 1379
    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 1381
    :cond_4
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/bluetooth/BluetoothAdapter;->checkBluetoothAddress(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_10

    const/4 v0, 0x1

    return v0

    .line 1382
    :cond_10
    return v0
.end method

.method private static blacklist log(Ljava/lang/String;)V
    .registers 2
    .param p0, "msg"    # Ljava/lang/String;

    .line 1386
    const-string v0, "BluetoothHapClient"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1387
    return-void
.end method


# virtual methods
.method public whitelist test-api close()V
    .registers 2

    .line 517
    iget-object v0, p0, Landroid/bluetooth/BluetoothHapClient;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0, p0}, Landroid/bluetooth/BluetoothAdapter;->closeProfileProxy(Landroid/bluetooth/BluetoothProfile;)V

    .line 518
    return-void
.end method

.method protected whitelist test-api finalize()V
    .registers 2

    .line 506
    iget-object v0, p0, Landroid/bluetooth/BluetoothHapClient;->mCloseGuard:Landroid/util/CloseGuard;

    if-eqz v0, :cond_9

    .line 507
    iget-object v0, p0, Landroid/bluetooth/BluetoothHapClient;->mCloseGuard:Landroid/util/CloseGuard;

    invoke-virtual {v0}, Landroid/util/CloseGuard;->warnIfOpen()V

    .line 509
    :cond_9
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothHapClient;->close()V

    .line 510
    return-void
.end method

.method public whitelist getActivePresetIndex(Landroid/bluetooth/BluetoothDevice;)I
    .registers 5
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 875
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->getService()Landroid/bluetooth/IBluetoothHapClient;

    move-result-object v0

    .line 876
    .local v0, "service":Landroid/bluetooth/IBluetoothHapClient;
    if-nez v0, :cond_e

    .line 877
    const-string v1, "BluetoothHapClient"

    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_27

    .line 879
    :cond_e
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_27

    invoke-direct {p0, p1}, Landroid/bluetooth/BluetoothHapClient;->isValidDevice(Landroid/bluetooth/BluetoothDevice;)Z

    move-result v1

    if-eqz v1, :cond_27

    .line 881
    :try_start_1a
    iget-object v1, p0, Landroid/bluetooth/BluetoothHapClient;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, v1}, Landroid/bluetooth/IBluetoothHapClient;->getActivePresetIndex(Landroid/bluetooth/BluetoothDevice;Landroid/content/AttributionSource;)I

    move-result v1
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_20} :catch_21

    return v1

    .line 882
    :catch_21
    move-exception v1

    .line 883
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 886
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_27
    :goto_27
    const/4 v1, 0x0

    return v1
.end method

.method public whitelist getActivePresetInfo(Landroid/bluetooth/BluetoothDevice;)Landroid/bluetooth/BluetoothHapPresetInfo;
    .registers 5
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 905
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->getService()Landroid/bluetooth/IBluetoothHapClient;

    move-result-object v0

    .line 906
    .local v0, "service":Landroid/bluetooth/IBluetoothHapClient;
    if-nez v0, :cond_e

    .line 907
    const-string v1, "BluetoothHapClient"

    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_27

    .line 909
    :cond_e
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_27

    invoke-direct {p0, p1}, Landroid/bluetooth/BluetoothHapClient;->isValidDevice(Landroid/bluetooth/BluetoothDevice;)Z

    move-result v1

    if-eqz v1, :cond_27

    .line 911
    :try_start_1a
    iget-object v1, p0, Landroid/bluetooth/BluetoothHapClient;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, v1}, Landroid/bluetooth/IBluetoothHapClient;->getActivePresetInfo(Landroid/bluetooth/BluetoothDevice;Landroid/content/AttributionSource;)Landroid/bluetooth/BluetoothHapPresetInfo;

    move-result-object v1
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_20} :catch_21

    return-object v1

    .line 912
    :catch_21
    move-exception v1

    .line 913
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 917
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_27
    :goto_27
    const/4 v1, 0x0

    return-object v1
.end method

.method public blacklist getAdapter()Landroid/bluetooth/BluetoothAdapter;
    .registers 2

    .line 553
    iget-object v0, p0, Landroid/bluetooth/BluetoothHapClient;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    return-object v0
.end method

.method public whitelist getAllPresetInfo(Landroid/bluetooth/BluetoothDevice;)Ljava/util/List;
    .registers 5
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/bluetooth/BluetoothDevice;",
            ")",
            "Ljava/util/List<",
            "Landroid/bluetooth/BluetoothHapPresetInfo;",
            ">;"
        }
    .end annotation

    .line 1165
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->getService()Landroid/bluetooth/IBluetoothHapClient;

    move-result-object v0

    .line 1166
    .local v0, "service":Landroid/bluetooth/IBluetoothHapClient;
    if-nez v0, :cond_e

    .line 1167
    const-string v1, "BluetoothHapClient"

    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_27

    .line 1169
    :cond_e
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_27

    invoke-direct {p0, p1}, Landroid/bluetooth/BluetoothHapClient;->isValidDevice(Landroid/bluetooth/BluetoothDevice;)Z

    move-result v1

    if-eqz v1, :cond_27

    .line 1171
    :try_start_1a
    iget-object v1, p0, Landroid/bluetooth/BluetoothHapClient;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, v1}, Landroid/bluetooth/IBluetoothHapClient;->getAllPresetInfo(Landroid/bluetooth/BluetoothDevice;Landroid/content/AttributionSource;)Ljava/util/List;

    move-result-object v1
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_20} :catch_21

    return-object v1

    .line 1172
    :catch_21
    move-exception v1

    .line 1173
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 1176
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_27
    :goto_27
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    return-object v1
.end method

.method public whitelist getConnectedDevices()Ljava/util/List;
    .registers 4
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

    .line 745
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->getService()Landroid/bluetooth/IBluetoothHapClient;

    move-result-object v0

    .line 746
    .local v0, "service":Landroid/bluetooth/IBluetoothHapClient;
    if-nez v0, :cond_e

    .line 747
    const-string v1, "BluetoothHapClient"

    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_27

    .line 749
    :cond_e
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_27

    .line 751
    :try_start_14
    iget-object v1, p0, Landroid/bluetooth/BluetoothHapClient;->mAttributionSource:Landroid/content/AttributionSource;

    .line 752
    invoke-interface {v0, v1}, Landroid/bluetooth/IBluetoothHapClient;->getConnectedDevices(Landroid/content/AttributionSource;)Ljava/util/List;

    move-result-object v1

    iget-object v2, p0, Landroid/bluetooth/BluetoothHapClient;->mAttributionSource:Landroid/content/AttributionSource;

    .line 751
    invoke-static {v1, v2}, Landroid/bluetooth/Attributable;->setAttributionSource(Ljava/util/List;Landroid/content/AttributionSource;)Ljava/util/List;

    move-result-object v1
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_20} :catch_21

    return-object v1

    .line 753
    :catch_21
    move-exception v1

    .line 754
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 757
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_27
    :goto_27
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    return-object v1
.end method

.method public whitelist getConnectionPolicy(Landroid/bluetooth/BluetoothDevice;)I
    .registers 5
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 716
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->getService()Landroid/bluetooth/IBluetoothHapClient;

    move-result-object v0

    .line 717
    .local v0, "service":Landroid/bluetooth/IBluetoothHapClient;
    if-nez v0, :cond_e

    .line 718
    const-string v1, "BluetoothHapClient"

    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_29

    .line 720
    :cond_e
    iget-object v1, p0, Landroid/bluetooth/BluetoothHapClient;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_29

    invoke-direct {p0, p1}, Landroid/bluetooth/BluetoothHapClient;->isValidDevice(Landroid/bluetooth/BluetoothDevice;)Z

    move-result v1

    if-eqz v1, :cond_29

    .line 722
    :try_start_1c
    iget-object v1, p0, Landroid/bluetooth/BluetoothHapClient;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, v1}, Landroid/bluetooth/IBluetoothHapClient;->getConnectionPolicy(Landroid/bluetooth/BluetoothDevice;Landroid/content/AttributionSource;)I

    move-result v1
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_1c .. :try_end_22} :catch_23

    return v1

    .line 723
    :catch_23
    move-exception v1

    .line 724
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 727
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_29
    :goto_29
    const/4 v1, 0x0

    return v1
.end method

.method public whitelist getConnectionState(Landroid/bluetooth/BluetoothDevice;)I
    .registers 5
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 808
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->getService()Landroid/bluetooth/IBluetoothHapClient;

    move-result-object v0

    .line 809
    .local v0, "service":Landroid/bluetooth/IBluetoothHapClient;
    if-nez v0, :cond_e

    .line 810
    const-string v1, "BluetoothHapClient"

    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_27

    .line 812
    :cond_e
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_27

    invoke-direct {p0, p1}, Landroid/bluetooth/BluetoothHapClient;->isValidDevice(Landroid/bluetooth/BluetoothDevice;)Z

    move-result v1

    if-eqz v1, :cond_27

    .line 814
    :try_start_1a
    iget-object v1, p0, Landroid/bluetooth/BluetoothHapClient;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, v1}, Landroid/bluetooth/IBluetoothHapClient;->getConnectionState(Landroid/bluetooth/BluetoothDevice;Landroid/content/AttributionSource;)I

    move-result v1
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_20} :catch_21

    return v1

    .line 815
    :catch_21
    move-exception v1

    .line 816
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 819
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_27
    :goto_27
    const/4 v1, 0x0

    return v1
.end method

.method public whitelist getDevicesMatchingConnectionStates([I)Ljava/util/List;
    .registers 5
    .param p1, "states"    # [I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I)",
            "Ljava/util/List<",
            "Landroid/bluetooth/BluetoothDevice;",
            ">;"
        }
    .end annotation

    .line 776
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->getService()Landroid/bluetooth/IBluetoothHapClient;

    move-result-object v0

    .line 777
    .local v0, "service":Landroid/bluetooth/IBluetoothHapClient;
    if-nez v0, :cond_e

    .line 778
    const-string v1, "BluetoothHapClient"

    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_27

    .line 780
    :cond_e
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_27

    .line 782
    :try_start_14
    iget-object v1, p0, Landroid/bluetooth/BluetoothHapClient;->mAttributionSource:Landroid/content/AttributionSource;

    .line 783
    invoke-interface {v0, p1, v1}, Landroid/bluetooth/IBluetoothHapClient;->getDevicesMatchingConnectionStates([ILandroid/content/AttributionSource;)Ljava/util/List;

    move-result-object v1

    iget-object v2, p0, Landroid/bluetooth/BluetoothHapClient;->mAttributionSource:Landroid/content/AttributionSource;

    .line 782
    invoke-static {v1, v2}, Landroid/bluetooth/Attributable;->setAttributionSource(Ljava/util/List;Landroid/content/AttributionSource;)Ljava/util/List;

    move-result-object v1
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_20} :catch_21

    return-object v1

    .line 785
    :catch_21
    move-exception v1

    .line 786
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 789
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_27
    :goto_27
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    return-object v1
.end method

.method public blacklist getFeatures(Landroid/bluetooth/BluetoothDevice;)I
    .registers 5
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;

    .line 1193
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->getService()Landroid/bluetooth/IBluetoothHapClient;

    move-result-object v0

    .line 1194
    .local v0, "service":Landroid/bluetooth/IBluetoothHapClient;
    if-nez v0, :cond_e

    .line 1195
    const-string v1, "BluetoothHapClient"

    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_27

    .line 1197
    :cond_e
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_27

    invoke-direct {p0, p1}, Landroid/bluetooth/BluetoothHapClient;->isValidDevice(Landroid/bluetooth/BluetoothDevice;)Z

    move-result v1

    if-eqz v1, :cond_27

    .line 1199
    :try_start_1a
    iget-object v1, p0, Landroid/bluetooth/BluetoothHapClient;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, v1}, Landroid/bluetooth/IBluetoothHapClient;->getFeatures(Landroid/bluetooth/BluetoothDevice;Landroid/content/AttributionSource;)I

    move-result v1
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_20} :catch_21

    return v1

    .line 1200
    :catch_21
    move-exception v1

    .line 1201
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 1204
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_27
    :goto_27
    const/4 v1, 0x0

    return v1
.end method

.method public whitelist getHapGroup(Landroid/bluetooth/BluetoothDevice;)I
    .registers 5
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 845
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->getService()Landroid/bluetooth/IBluetoothHapClient;

    move-result-object v0

    .line 846
    .local v0, "service":Landroid/bluetooth/IBluetoothHapClient;
    if-nez v0, :cond_e

    .line 847
    const-string v1, "BluetoothHapClient"

    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_27

    .line 849
    :cond_e
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_27

    invoke-direct {p0, p1}, Landroid/bluetooth/BluetoothHapClient;->isValidDevice(Landroid/bluetooth/BluetoothDevice;)Z

    move-result v1

    if-eqz v1, :cond_27

    .line 851
    :try_start_1a
    iget-object v1, p0, Landroid/bluetooth/BluetoothHapClient;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, v1}, Landroid/bluetooth/IBluetoothHapClient;->getHapGroup(Landroid/bluetooth/BluetoothDevice;Landroid/content/AttributionSource;)I

    move-result v1
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_20} :catch_21

    return v1

    .line 852
    :catch_21
    move-exception v1

    .line 853
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 856
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_27
    :goto_27
    const/4 v1, -0x1

    return v1
.end method

.method public whitelist getHearingAidType(Landroid/bluetooth/BluetoothDevice;)I
    .registers 3
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1223
    invoke-virtual {p0, p1}, Landroid/bluetooth/BluetoothHapClient;->getFeatures(Landroid/bluetooth/BluetoothDevice;)I

    move-result v0

    and-int/lit8 v0, v0, 0x3

    return v0
.end method

.method public whitelist getPresetInfo(Landroid/bluetooth/BluetoothDevice;I)Landroid/bluetooth/BluetoothHapPresetInfo;
    .registers 6
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "presetIndex"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1136
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->getService()Landroid/bluetooth/IBluetoothHapClient;

    move-result-object v0

    .line 1137
    .local v0, "service":Landroid/bluetooth/IBluetoothHapClient;
    if-nez v0, :cond_e

    .line 1138
    const-string v1, "BluetoothHapClient"

    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_27

    .line 1140
    :cond_e
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_27

    invoke-direct {p0, p1}, Landroid/bluetooth/BluetoothHapClient;->isValidDevice(Landroid/bluetooth/BluetoothDevice;)Z

    move-result v1

    if-eqz v1, :cond_27

    .line 1142
    :try_start_1a
    iget-object v1, p0, Landroid/bluetooth/BluetoothHapClient;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, p2, v1}, Landroid/bluetooth/IBluetoothHapClient;->getPresetInfo(Landroid/bluetooth/BluetoothDevice;ILandroid/content/AttributionSource;)Landroid/bluetooth/BluetoothHapPresetInfo;

    move-result-object v1
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_20} :catch_21

    return-object v1

    .line 1143
    :catch_21
    move-exception v1

    .line 1144
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 1147
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_27
    :goto_27
    const/4 v1, 0x0

    return-object v1
.end method

.method public blacklist onServiceConnected(Landroid/os/IBinder;)V
    .registers 7
    .param p1, "service"    # Landroid/os/IBinder;

    .line 523
    invoke-static {p1}, Landroid/bluetooth/IBluetoothHapClient$Stub;->asInterface(Landroid/os/IBinder;)Landroid/bluetooth/IBluetoothHapClient;

    move-result-object v0

    iput-object v0, p0, Landroid/bluetooth/BluetoothHapClient;->mService:Landroid/bluetooth/IBluetoothHapClient;

    .line 525
    iget-object v0, p0, Landroid/bluetooth/BluetoothHapClient;->mCallbackExecutorMap:Ljava/util/Map;

    monitor-enter v0

    .line 526
    :try_start_9
    iget-object v1, p0, Landroid/bluetooth/BluetoothHapClient;->mCallbackExecutorMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_13

    .line 527
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_9 .. :try_end_12} :catchall_4d

    return-void

    .line 531
    :cond_13
    if-eqz p1, :cond_4a

    .line 532
    :try_start_15
    iget-object v1, p0, Landroid/bluetooth/BluetoothHapClient;->mService:Landroid/bluetooth/IBluetoothHapClient;

    iget-object v2, p0, Landroid/bluetooth/BluetoothHapClient;->mCallback:Landroid/bluetooth/IBluetoothHapClientCallback;

    iget-object v3, p0, Landroid/bluetooth/BluetoothHapClient;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v1, v2, v3}, Landroid/bluetooth/IBluetoothHapClient;->registerCallback(Landroid/bluetooth/IBluetoothHapClientCallback;Landroid/content/AttributionSource;)V
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_1e} :catch_1f
    .catchall {:try_start_15 .. :try_end_1e} :catchall_4d

    goto :goto_4a

    .line 534
    :catch_1f
    move-exception v1

    .line 535
    .local v1, "e":Landroid/os/RemoteException;
    :try_start_20
    const-string v2, "BluetoothHapClient"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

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

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4b

    .line 536
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_4a
    :goto_4a
    nop

    .line 537
    :goto_4b
    monitor-exit v0

    .line 538
    return-void

    .line 537
    :catchall_4d
    move-exception v1

    monitor-exit v0
    :try_end_4f
    .catchall {:try_start_20 .. :try_end_4f} :catchall_4d

    throw v1
.end method

.method public blacklist onServiceDisconnected()V
    .registers 2

    .line 543
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/bluetooth/BluetoothHapClient;->mService:Landroid/bluetooth/IBluetoothHapClient;

    .line 544
    return-void
.end method

.method public whitelist registerCallback(Ljava/util/concurrent/Executor;Landroid/bluetooth/BluetoothHapClient$Callback;)V
    .registers 7
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/bluetooth/BluetoothHapClient$Callback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 579
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 580
    const-string v0, "callback cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 584
    iget-object v0, p0, Landroid/bluetooth/BluetoothHapClient;->mCallbackExecutorMap:Ljava/util/Map;

    monitor-enter v0

    .line 586
    :try_start_d
    iget-object v1, p0, Landroid/bluetooth/BluetoothHapClient;->mCallbackExecutorMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_36

    .line 587
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->isEnabled()Z

    move-result v1

    if-nez v1, :cond_22

    .line 591
    iget-object v1, p0, Landroid/bluetooth/BluetoothHapClient;->mCallbackExecutorMap:Ljava/util/Map;

    invoke-interface {v1, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 592
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_d .. :try_end_21} :catchall_4d

    return-void

    .line 595
    :cond_22
    :try_start_22
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->getService()Landroid/bluetooth/IBluetoothHapClient;

    move-result-object v1

    .line 596
    .local v1, "service":Landroid/bluetooth/IBluetoothHapClient;
    if-eqz v1, :cond_2f

    .line 597
    iget-object v2, p0, Landroid/bluetooth/BluetoothHapClient;->mCallback:Landroid/bluetooth/IBluetoothHapClientCallback;

    iget-object v3, p0, Landroid/bluetooth/BluetoothHapClient;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v1, v2, v3}, Landroid/bluetooth/IBluetoothHapClient;->registerCallback(Landroid/bluetooth/IBluetoothHapClientCallback;Landroid/content/AttributionSource;)V
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_22 .. :try_end_2f} :catch_30
    .catchall {:try_start_22 .. :try_end_2f} :catchall_4d

    .line 601
    .end local v1    # "service":Landroid/bluetooth/IBluetoothHapClient;
    :cond_2f
    goto :goto_36

    .line 599
    :catch_30
    move-exception v1

    .line 600
    .local v1, "e":Landroid/os/RemoteException;
    :try_start_31
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    .end local p0    # "this":Landroid/bluetooth/BluetoothHapClient;
    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "callback":Landroid/bluetooth/BluetoothHapClient$Callback;
    throw v2

    .line 605
    .end local v1    # "e":Landroid/os/RemoteException;
    .restart local p0    # "this":Landroid/bluetooth/BluetoothHapClient;
    .restart local p1    # "executor":Ljava/util/concurrent/Executor;
    .restart local p2    # "callback":Landroid/bluetooth/BluetoothHapClient$Callback;
    :cond_36
    :goto_36
    iget-object v1, p0, Landroid/bluetooth/BluetoothHapClient;->mCallbackExecutorMap:Ljava/util/Map;

    invoke-interface {v1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_45

    .line 608
    iget-object v1, p0, Landroid/bluetooth/BluetoothHapClient;->mCallbackExecutorMap:Ljava/util/Map;

    invoke-interface {v1, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 609
    monitor-exit v0

    .line 610
    return-void

    .line 606
    :cond_45
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "This callback has already been registered"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/bluetooth/BluetoothHapClient;
    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "callback":Landroid/bluetooth/BluetoothHapClient$Callback;
    throw v1

    .line 609
    .restart local p0    # "this":Landroid/bluetooth/BluetoothHapClient;
    .restart local p1    # "executor":Ljava/util/concurrent/Executor;
    .restart local p2    # "callback":Landroid/bluetooth/BluetoothHapClient$Callback;
    :catchall_4d
    move-exception v1

    monitor-exit v0
    :try_end_4f
    .catchall {:try_start_31 .. :try_end_4f} :catchall_4d

    throw v1
.end method

.method public whitelist selectPreset(Landroid/bluetooth/BluetoothDevice;I)V
    .registers 6
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "presetIndex"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 939
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->getService()Landroid/bluetooth/IBluetoothHapClient;

    move-result-object v0

    .line 940
    .local v0, "service":Landroid/bluetooth/IBluetoothHapClient;
    if-nez v0, :cond_e

    .line 941
    const-string v1, "BluetoothHapClient"

    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_26

    .line 943
    :cond_e
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-direct {p0, p1}, Landroid/bluetooth/BluetoothHapClient;->isValidDevice(Landroid/bluetooth/BluetoothDevice;)Z

    move-result v1

    if-eqz v1, :cond_26

    .line 945
    :try_start_1a
    iget-object v1, p0, Landroid/bluetooth/BluetoothHapClient;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, p2, v1}, Landroid/bluetooth/IBluetoothHapClient;->selectPreset(Landroid/bluetooth/BluetoothDevice;ILandroid/content/AttributionSource;)V
    :try_end_1f
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_1f} :catch_20

    .line 948
    goto :goto_26

    .line 946
    :catch_20
    move-exception v1

    .line 947
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 950
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_26
    :goto_26
    return-void
.end method

.method public whitelist selectPresetForGroup(II)V
    .registers 6
    .param p1, "groupId"    # I
    .param p2, "presetIndex"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 975
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->getService()Landroid/bluetooth/IBluetoothHapClient;

    move-result-object v0

    .line 976
    .local v0, "service":Landroid/bluetooth/IBluetoothHapClient;
    if-nez v0, :cond_e

    .line 977
    const-string v1, "BluetoothHapClient"

    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_20

    .line 979
    :cond_e
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_20

    .line 981
    :try_start_14
    iget-object v1, p0, Landroid/bluetooth/BluetoothHapClient;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, p2, v1}, Landroid/bluetooth/IBluetoothHapClient;->selectPresetForGroup(IILandroid/content/AttributionSource;)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_19} :catch_1a

    .line 984
    goto :goto_20

    .line 982
    :catch_1a
    move-exception v1

    .line 983
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 986
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_20
    :goto_20
    return-void
.end method

.method public whitelist setConnectionPolicy(Landroid/bluetooth/BluetoothDevice;I)Z
    .registers 6
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "connectionPolicy"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 678
    const-string v0, "BluetoothDevice cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 679
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->getService()Landroid/bluetooth/IBluetoothHapClient;

    move-result-object v0

    .line 680
    .local v0, "service":Landroid/bluetooth/IBluetoothHapClient;
    if-nez v0, :cond_13

    .line 681
    const-string v1, "BluetoothHapClient"

    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_34

    .line 683
    :cond_13
    iget-object v1, p0, Landroid/bluetooth/BluetoothHapClient;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_34

    .line 684
    invoke-direct {p0, p1}, Landroid/bluetooth/BluetoothHapClient;->isValidDevice(Landroid/bluetooth/BluetoothDevice;)Z

    move-result v1

    if-eqz v1, :cond_34

    if-eqz p2, :cond_27

    const/16 v1, 0x64

    if-ne p2, v1, :cond_34

    .line 688
    :cond_27
    :try_start_27
    iget-object v1, p0, Landroid/bluetooth/BluetoothHapClient;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, p2, v1}, Landroid/bluetooth/IBluetoothHapClient;->setConnectionPolicy(Landroid/bluetooth/BluetoothDevice;ILandroid/content/AttributionSource;)Z

    move-result v1
    :try_end_2d
    .catch Landroid/os/RemoteException; {:try_start_27 .. :try_end_2d} :catch_2e

    return v1

    .line 689
    :catch_2e
    move-exception v1

    .line 690
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 693
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_34
    :goto_34
    const/4 v1, 0x0

    return v1
.end method

.method public whitelist setPresetName(Landroid/bluetooth/BluetoothDevice;ILjava/lang/String;)V
    .registers 7
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "presetIndex"    # I
    .param p3, "name"    # Ljava/lang/String;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1324
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->getService()Landroid/bluetooth/IBluetoothHapClient;

    move-result-object v0

    .line 1325
    .local v0, "service":Landroid/bluetooth/IBluetoothHapClient;
    if-nez v0, :cond_e

    .line 1326
    const-string v1, "BluetoothHapClient"

    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_26

    .line 1328
    :cond_e
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-direct {p0, p1}, Landroid/bluetooth/BluetoothHapClient;->isValidDevice(Landroid/bluetooth/BluetoothDevice;)Z

    move-result v1

    if-eqz v1, :cond_26

    .line 1330
    :try_start_1a
    iget-object v1, p0, Landroid/bluetooth/BluetoothHapClient;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, p2, p3, v1}, Landroid/bluetooth/IBluetoothHapClient;->setPresetName(Landroid/bluetooth/BluetoothDevice;ILjava/lang/String;Landroid/content/AttributionSource;)V
    :try_end_1f
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_1f} :catch_20

    .line 1333
    goto :goto_26

    .line 1331
    :catch_20
    move-exception v1

    .line 1332
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 1335
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_26
    :goto_26
    return-void
.end method

.method public whitelist setPresetNameForGroup(IILjava/lang/String;)V
    .registers 7
    .param p1, "groupId"    # I
    .param p2, "presetIndex"    # I
    .param p3, "name"    # Ljava/lang/String;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1360
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->getService()Landroid/bluetooth/IBluetoothHapClient;

    move-result-object v0

    .line 1361
    .local v0, "service":Landroid/bluetooth/IBluetoothHapClient;
    if-nez v0, :cond_e

    .line 1362
    const-string v1, "BluetoothHapClient"

    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_20

    .line 1364
    :cond_e
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_20

    .line 1366
    :try_start_14
    iget-object v1, p0, Landroid/bluetooth/BluetoothHapClient;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, p2, p3, v1}, Landroid/bluetooth/IBluetoothHapClient;->setPresetNameForGroup(IILjava/lang/String;Landroid/content/AttributionSource;)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_19} :catch_1a

    .line 1369
    goto :goto_20

    .line 1367
    :catch_1a
    move-exception v1

    .line 1368
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 1371
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_20
    :goto_20
    return-void
.end method

.method public whitelist supportsDynamicPresets(Landroid/bluetooth/BluetoothDevice;)Z
    .registers 4
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1279
    invoke-virtual {p0, p1}, Landroid/bluetooth/BluetoothHapClient;->getFeatures(Landroid/bluetooth/BluetoothDevice;)I

    move-result v0

    const/16 v1, 0x10

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    return v0
.end method

.method public whitelist supportsIndependentPresets(Landroid/bluetooth/BluetoothDevice;)Z
    .registers 4
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1260
    invoke-virtual {p0, p1}, Landroid/bluetooth/BluetoothHapClient;->getFeatures(Landroid/bluetooth/BluetoothDevice;)I

    move-result v0

    const/16 v1, 0x8

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    return v0
.end method

.method public whitelist supportsSynchronizedPresets(Landroid/bluetooth/BluetoothDevice;)Z
    .registers 4
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1241
    invoke-virtual {p0, p1}, Landroid/bluetooth/BluetoothHapClient;->getFeatures(Landroid/bluetooth/BluetoothDevice;)I

    move-result v0

    const/4 v1, 0x4

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public whitelist supportsWritablePresets(Landroid/bluetooth/BluetoothDevice;)Z
    .registers 4
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1297
    invoke-virtual {p0, p1}, Landroid/bluetooth/BluetoothHapClient;->getFeatures(Landroid/bluetooth/BluetoothDevice;)I

    move-result v0

    const/16 v1, 0x20

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    return v0
.end method

.method public whitelist switchToNextPreset(Landroid/bluetooth/BluetoothDevice;)V
    .registers 5
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1006
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->getService()Landroid/bluetooth/IBluetoothHapClient;

    move-result-object v0

    .line 1007
    .local v0, "service":Landroid/bluetooth/IBluetoothHapClient;
    if-nez v0, :cond_e

    .line 1008
    const-string v1, "BluetoothHapClient"

    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_26

    .line 1010
    :cond_e
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-direct {p0, p1}, Landroid/bluetooth/BluetoothHapClient;->isValidDevice(Landroid/bluetooth/BluetoothDevice;)Z

    move-result v1

    if-eqz v1, :cond_26

    .line 1012
    :try_start_1a
    iget-object v1, p0, Landroid/bluetooth/BluetoothHapClient;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, v1}, Landroid/bluetooth/IBluetoothHapClient;->switchToNextPreset(Landroid/bluetooth/BluetoothDevice;Landroid/content/AttributionSource;)V
    :try_end_1f
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_1f} :catch_20

    .line 1015
    goto :goto_26

    .line 1013
    :catch_20
    move-exception v1

    .line 1014
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 1017
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_26
    :goto_26
    return-void
.end method

.method public whitelist switchToNextPresetForGroup(I)V
    .registers 5
    .param p1, "groupId"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1040
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->getService()Landroid/bluetooth/IBluetoothHapClient;

    move-result-object v0

    .line 1041
    .local v0, "service":Landroid/bluetooth/IBluetoothHapClient;
    if-nez v0, :cond_e

    .line 1042
    const-string v1, "BluetoothHapClient"

    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_20

    .line 1044
    :cond_e
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_20

    .line 1046
    :try_start_14
    iget-object v1, p0, Landroid/bluetooth/BluetoothHapClient;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, v1}, Landroid/bluetooth/IBluetoothHapClient;->switchToNextPresetForGroup(ILandroid/content/AttributionSource;)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_19} :catch_1a

    .line 1049
    goto :goto_20

    .line 1047
    :catch_1a
    move-exception v1

    .line 1048
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 1051
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_20
    :goto_20
    return-void
.end method

.method public whitelist switchToPreviousPreset(Landroid/bluetooth/BluetoothDevice;)V
    .registers 5
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1071
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->getService()Landroid/bluetooth/IBluetoothHapClient;

    move-result-object v0

    .line 1072
    .local v0, "service":Landroid/bluetooth/IBluetoothHapClient;
    if-nez v0, :cond_e

    .line 1073
    const-string v1, "BluetoothHapClient"

    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_26

    .line 1075
    :cond_e
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-direct {p0, p1}, Landroid/bluetooth/BluetoothHapClient;->isValidDevice(Landroid/bluetooth/BluetoothDevice;)Z

    move-result v1

    if-eqz v1, :cond_26

    .line 1077
    :try_start_1a
    iget-object v1, p0, Landroid/bluetooth/BluetoothHapClient;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, v1}, Landroid/bluetooth/IBluetoothHapClient;->switchToPreviousPreset(Landroid/bluetooth/BluetoothDevice;Landroid/content/AttributionSource;)V
    :try_end_1f
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_1f} :catch_20

    .line 1080
    goto :goto_26

    .line 1078
    :catch_20
    move-exception v1

    .line 1079
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 1082
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_26
    :goto_26
    return-void
.end method

.method public whitelist switchToPreviousPresetForGroup(I)V
    .registers 5
    .param p1, "groupId"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1105
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->getService()Landroid/bluetooth/IBluetoothHapClient;

    move-result-object v0

    .line 1106
    .local v0, "service":Landroid/bluetooth/IBluetoothHapClient;
    if-nez v0, :cond_e

    .line 1107
    const-string v1, "BluetoothHapClient"

    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_20

    .line 1109
    :cond_e
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_20

    .line 1111
    :try_start_14
    iget-object v1, p0, Landroid/bluetooth/BluetoothHapClient;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, v1}, Landroid/bluetooth/IBluetoothHapClient;->switchToPreviousPresetForGroup(ILandroid/content/AttributionSource;)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_19} :catch_1a

    .line 1114
    goto :goto_20

    .line 1112
    :catch_1a
    move-exception v1

    .line 1113
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 1116
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_20
    :goto_20
    return-void
.end method

.method public whitelist unregisterCallback(Landroid/bluetooth/BluetoothHapClient$Callback;)V
    .registers 5
    .param p1, "callback"    # Landroid/bluetooth/BluetoothHapClient$Callback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 633
    const-string v0, "callback cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 637
    iget-object v0, p0, Landroid/bluetooth/BluetoothHapClient;->mCallbackExecutorMap:Ljava/util/Map;

    monitor-enter v0

    .line 638
    :try_start_8
    iget-object v1, p0, Landroid/bluetooth/BluetoothHapClient;->mCallbackExecutorMap:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_2e

    .line 641
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_8 .. :try_end_11} :catchall_36

    .line 644
    iget-object v0, p0, Landroid/bluetooth/BluetoothHapClient;->mCallbackExecutorMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 646
    :try_start_19
    invoke-direct {p0}, Landroid/bluetooth/BluetoothHapClient;->getService()Landroid/bluetooth/IBluetoothHapClient;

    move-result-object v0

    .line 647
    .local v0, "service":Landroid/bluetooth/IBluetoothHapClient;
    if-eqz v0, :cond_26

    .line 648
    iget-object v1, p0, Landroid/bluetooth/BluetoothHapClient;->mCallback:Landroid/bluetooth/IBluetoothHapClientCallback;

    iget-object v2, p0, Landroid/bluetooth/BluetoothHapClient;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, v1, v2}, Landroid/bluetooth/IBluetoothHapClient;->unregisterCallback(Landroid/bluetooth/IBluetoothHapClientCallback;Landroid/content/AttributionSource;)V
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_26} :catch_27

    .line 652
    .end local v0    # "service":Landroid/bluetooth/IBluetoothHapClient;
    :cond_26
    goto :goto_2d

    .line 650
    :catch_27
    move-exception v0

    .line 651
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 654
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_2d
    :goto_2d
    return-void

    .line 639
    :cond_2e
    :try_start_2e
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "This callback has not been registered"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/bluetooth/BluetoothHapClient;
    .end local p1    # "callback":Landroid/bluetooth/BluetoothHapClient$Callback;
    throw v1

    .line 641
    .restart local p0    # "this":Landroid/bluetooth/BluetoothHapClient;
    .restart local p1    # "callback":Landroid/bluetooth/BluetoothHapClient$Callback;
    :catchall_36
    move-exception v1

    monitor-exit v0
    :try_end_38
    .catchall {:try_start_2e .. :try_end_38} :catchall_36

    throw v1
.end method
