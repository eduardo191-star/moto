.class public final Landroid/bluetooth/BluetoothLeBroadcast;
.super Ljava/lang/Object;
.source "BluetoothLeBroadcast.java"

# interfaces
.implements Ljava/lang/AutoCloseable;
.implements Landroid/bluetooth/BluetoothProfile;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/bluetooth/BluetoothLeBroadcast$Callback;
    }
.end annotation


# static fields
.field private static final blacklist DBG:Z = true

.field private static final blacklist TAG:Ljava/lang/String; = "BluetoothLeBroadcast"

.field private static final blacklist VDBG:Z = false


# instance fields
.field private final blacklist mAdapter:Landroid/bluetooth/BluetoothAdapter;

.field private final blacklist mAttributionSource:Landroid/content/AttributionSource;

.field private final blacklist mCallback:Landroid/bluetooth/IBluetoothLeBroadcastCallback;

.field private final blacklist mCallbackExecutorMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/bluetooth/BluetoothLeBroadcast$Callback;",
            "Ljava/util/concurrent/Executor;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mCloseGuard:Landroid/util/CloseGuard;

.field private blacklist mService:Landroid/bluetooth/IBluetoothLeAudio;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmCallbackExecutorMap(Landroid/bluetooth/BluetoothLeBroadcast;)Ljava/util/Map;
    .registers 1

    iget-object p0, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mCallbackExecutorMap:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$smlog(Ljava/lang/String;)V
    .registers 1

    invoke-static {p0}, Landroid/bluetooth/BluetoothLeBroadcast;->log(Ljava/lang/String;)V

    return-void
.end method

.method constructor blacklist <init>(Landroid/content/Context;Landroid/bluetooth/BluetoothAdapter;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "adapter"    # Landroid/bluetooth/BluetoothAdapter;

    .line 293
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mCallbackExecutorMap:Ljava/util/Map;

    .line 67
    new-instance v0, Landroid/bluetooth/BluetoothLeBroadcast$1;

    invoke-direct {v0, p0}, Landroid/bluetooth/BluetoothLeBroadcast$1;-><init>(Landroid/bluetooth/BluetoothLeBroadcast;)V

    iput-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mCallback:Landroid/bluetooth/IBluetoothLeBroadcastCallback;

    .line 294
    iput-object p2, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    .line 295
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v0

    iput-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mAttributionSource:Landroid/content/AttributionSource;

    .line 296
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mService:Landroid/bluetooth/IBluetoothLeAudio;

    .line 298
    new-instance v0, Landroid/util/CloseGuard;

    invoke-direct {v0}, Landroid/util/CloseGuard;-><init>()V

    iput-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mCloseGuard:Landroid/util/CloseGuard;

    .line 299
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mCloseGuard:Landroid/util/CloseGuard;

    const-string v1, "close"

    invoke-virtual {v0, v1}, Landroid/util/CloseGuard;->open(Ljava/lang/String;)V

    .line 300
    return-void
.end method

.method private blacklist buildBroadcastSettingsFromMetadata(Landroid/bluetooth/BluetoothLeAudioContentMetadata;[B)Landroid/bluetooth/BluetoothLeBroadcastSettings;
    .registers 7
    .param p1, "contentMetadata"    # Landroid/bluetooth/BluetoothLeAudioContentMetadata;
    .param p2, "broadcastCode"    # [B

    .line 835
    new-instance v0, Landroid/bluetooth/BluetoothLeBroadcastSubgroupSettings$Builder;

    invoke-direct {v0}, Landroid/bluetooth/BluetoothLeBroadcastSubgroupSettings$Builder;-><init>()V

    .line 837
    invoke-virtual {v0, p1}, Landroid/bluetooth/BluetoothLeBroadcastSubgroupSettings$Builder;->setContentMetadata(Landroid/bluetooth/BluetoothLeAudioContentMetadata;)Landroid/bluetooth/BluetoothLeBroadcastSubgroupSettings$Builder;

    move-result-object v0

    .line 839
    .local v0, "subgroupBuilder":Landroid/bluetooth/BluetoothLeBroadcastSubgroupSettings$Builder;
    new-instance v1, Landroid/bluetooth/BluetoothLeBroadcastSettings$Builder;

    invoke-direct {v1}, Landroid/bluetooth/BluetoothLeBroadcastSettings$Builder;-><init>()V

    .line 841
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/bluetooth/BluetoothLeBroadcastSettings$Builder;->setPublicBroadcast(Z)Landroid/bluetooth/BluetoothLeBroadcastSettings$Builder;

    move-result-object v1

    .line 842
    invoke-virtual {v1, p1}, Landroid/bluetooth/BluetoothLeBroadcastSettings$Builder;->setPublicBroadcastMetadata(Landroid/bluetooth/BluetoothLeAudioContentMetadata;)Landroid/bluetooth/BluetoothLeBroadcastSettings$Builder;

    move-result-object v1

    .line 843
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothLeAudioContentMetadata;->getProgramInfo()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/bluetooth/BluetoothLeBroadcastSettings$Builder;->setBroadcastName(Ljava/lang/String;)Landroid/bluetooth/BluetoothLeBroadcastSettings$Builder;

    move-result-object v1

    .line 844
    invoke-virtual {v1, p2}, Landroid/bluetooth/BluetoothLeBroadcastSettings$Builder;->setBroadcastCode([B)Landroid/bluetooth/BluetoothLeBroadcastSettings$Builder;

    move-result-object v1

    .line 846
    .local v1, "builder":Landroid/bluetooth/BluetoothLeBroadcastSettings$Builder;
    invoke-virtual {v0, v2}, Landroid/bluetooth/BluetoothLeBroadcastSubgroupSettings$Builder;->setPreferredQuality(I)Landroid/bluetooth/BluetoothLeBroadcastSubgroupSettings$Builder;

    .line 847
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothLeBroadcastSubgroupSettings$Builder;->build()Landroid/bluetooth/BluetoothLeBroadcastSubgroupSettings;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/bluetooth/BluetoothLeBroadcastSettings$Builder;->addSubgroupSettings(Landroid/bluetooth/BluetoothLeBroadcastSubgroupSettings;)Landroid/bluetooth/BluetoothLeBroadcastSettings$Builder;

    .line 848
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothLeBroadcastSettings$Builder;->build()Landroid/bluetooth/BluetoothLeBroadcastSettings;

    move-result-object v2

    return-object v2
.end method

.method private blacklist getService()Landroid/bluetooth/IBluetoothLeAudio;
    .registers 2

    .line 885
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mService:Landroid/bluetooth/IBluetoothLeAudio;

    return-object v0
.end method

.method private blacklist isEnabled()Z
    .registers 3

    .line 852
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getState()I

    move-result v0

    const/16 v1, 0xc

    if-ne v0, v1, :cond_c

    const/4 v0, 0x1

    return v0

    .line 853
    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method private static blacklist log(Ljava/lang/String;)V
    .registers 2
    .param p0, "msg"    # Ljava/lang/String;

    .line 895
    const-string v0, "BluetoothLeBroadcast"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 896
    return-void
.end method


# virtual methods
.method public whitelist test-api close()V
    .registers 2

    .line 830
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0, p0}, Landroid/bluetooth/BluetoothAdapter;->closeProfileProxy(Landroid/bluetooth/BluetoothProfile;)V

    .line 831
    return-void
.end method

.method protected whitelist test-api finalize()V
    .registers 2

    .line 305
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mCloseGuard:Landroid/util/CloseGuard;

    if-eqz v0, :cond_9

    .line 306
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mCloseGuard:Landroid/util/CloseGuard;

    invoke-virtual {v0}, Landroid/util/CloseGuard;->warnIfOpen()V

    .line 308
    :cond_9
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothLeBroadcast;->close()V

    .line 309
    return-void
.end method

.method public blacklist getAdapter()Landroid/bluetooth/BluetoothAdapter;
    .registers 2

    .line 891
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    return-object v0
.end method

.method public whitelist getAllBroadcastMetadata()Ljava/util/List;
    .registers 4
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/bluetooth/BluetoothLeBroadcastMetadata;",
            ">;"
        }
    .end annotation

    .line 735
    invoke-direct {p0}, Landroid/bluetooth/BluetoothLeBroadcast;->getService()Landroid/bluetooth/IBluetoothLeAudio;

    move-result-object v0

    .line 736
    .local v0, "service":Landroid/bluetooth/IBluetoothLeAudio;
    if-nez v0, :cond_1a

    .line 737
    const-string v1, "BluetoothLeBroadcast"

    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 738
    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/bluetooth/BluetoothLeBroadcast;->log(Ljava/lang/String;)V

    goto :goto_2d

    .line 739
    :cond_1a
    invoke-direct {p0}, Landroid/bluetooth/BluetoothLeBroadcast;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 741
    :try_start_20
    iget-object v1, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, v1}, Landroid/bluetooth/IBluetoothLeAudio;->getAllBroadcastMetadata(Landroid/content/AttributionSource;)Ljava/util/List;

    move-result-object v1
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_26} :catch_27

    return-object v1

    .line 742
    :catch_27
    move-exception v1

    .line 743
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 746
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_2d
    :goto_2d
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1
.end method

.method public whitelist getConnectedDevices()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/bluetooth/BluetoothDevice;",
            ">;"
        }
    .end annotation

    .line 357
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "LE Audio Broadcasts are not connection-oriented."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getConnectionState(Landroid/bluetooth/BluetoothDevice;)I
    .registers 4
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;

    .line 324
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "LE Audio Broadcasts are not connection-oriented."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getDevicesMatchingConnectionStates([I)Ljava/util/List;
    .registers 4
    .param p1, "states"    # [I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I)",
            "Ljava/util/List<",
            "Landroid/bluetooth/BluetoothDevice;",
            ">;"
        }
    .end annotation

    .line 341
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "LE Audio Broadcasts are not connection-oriented."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getMaximumNumberOfBroadcasts()I
    .registers 4
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 758
    invoke-direct {p0}, Landroid/bluetooth/BluetoothLeBroadcast;->getService()Landroid/bluetooth/IBluetoothLeAudio;

    move-result-object v0

    .line 759
    .local v0, "service":Landroid/bluetooth/IBluetoothLeAudio;
    if-nez v0, :cond_1a

    .line 760
    const-string v1, "BluetoothLeBroadcast"

    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 761
    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/bluetooth/BluetoothLeBroadcast;->log(Ljava/lang/String;)V

    goto :goto_2d

    .line 762
    :cond_1a
    invoke-direct {p0}, Landroid/bluetooth/BluetoothLeBroadcast;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 764
    :try_start_20
    iget-object v1, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, v1}, Landroid/bluetooth/IBluetoothLeAudio;->getMaximumNumberOfBroadcasts(Landroid/content/AttributionSource;)I

    move-result v1
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_26} :catch_27

    return v1

    .line 765
    :catch_27
    move-exception v1

    .line 766
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 769
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_2d
    :goto_2d
    const/4 v1, 0x1

    return v1
.end method

.method public whitelist getMaximumStreamsPerBroadcast()I
    .registers 4
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 781
    invoke-direct {p0}, Landroid/bluetooth/BluetoothLeBroadcast;->getService()Landroid/bluetooth/IBluetoothLeAudio;

    move-result-object v0

    .line 782
    .local v0, "service":Landroid/bluetooth/IBluetoothLeAudio;
    if-nez v0, :cond_1a

    .line 783
    const-string v1, "BluetoothLeBroadcast"

    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 784
    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/bluetooth/BluetoothLeBroadcast;->log(Ljava/lang/String;)V

    goto :goto_2d

    .line 785
    :cond_1a
    invoke-direct {p0}, Landroid/bluetooth/BluetoothLeBroadcast;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 787
    :try_start_20
    iget-object v1, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, v1}, Landroid/bluetooth/IBluetoothLeAudio;->getMaximumStreamsPerBroadcast(Landroid/content/AttributionSource;)I

    move-result v1
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_26} :catch_27

    return v1

    .line 788
    :catch_27
    move-exception v1

    .line 789
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 792
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_2d
    :goto_2d
    const/4 v1, 0x1

    return v1
.end method

.method public whitelist getMaximumSubgroupsPerBroadcast()I
    .registers 4
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 807
    invoke-direct {p0}, Landroid/bluetooth/BluetoothLeBroadcast;->getService()Landroid/bluetooth/IBluetoothLeAudio;

    move-result-object v0

    .line 808
    .local v0, "service":Landroid/bluetooth/IBluetoothLeAudio;
    if-nez v0, :cond_1a

    .line 809
    const-string v1, "BluetoothLeBroadcast"

    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 810
    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/bluetooth/BluetoothLeBroadcast;->log(Ljava/lang/String;)V

    goto :goto_2d

    .line 811
    :cond_1a
    invoke-direct {p0}, Landroid/bluetooth/BluetoothLeBroadcast;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 813
    :try_start_20
    iget-object v1, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, v1}, Landroid/bluetooth/IBluetoothLeAudio;->getMaximumSubgroupsPerBroadcast(Landroid/content/AttributionSource;)I

    move-result v1
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_26} :catch_27

    return v1

    .line 814
    :catch_27
    move-exception v1

    .line 815
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 818
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_2d
    :goto_2d
    const/4 v1, 0x1

    return v1
.end method

.method public whitelist isPlaying(I)Z
    .registers 5
    .param p1, "broadcastId"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 706
    invoke-direct {p0}, Landroid/bluetooth/BluetoothLeBroadcast;->getService()Landroid/bluetooth/IBluetoothLeAudio;

    move-result-object v0

    .line 707
    .local v0, "service":Landroid/bluetooth/IBluetoothLeAudio;
    if-nez v0, :cond_1a

    .line 708
    const-string v1, "BluetoothLeBroadcast"

    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 709
    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/bluetooth/BluetoothLeBroadcast;->log(Ljava/lang/String;)V

    goto :goto_2d

    .line 710
    :cond_1a
    invoke-direct {p0}, Landroid/bluetooth/BluetoothLeBroadcast;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 712
    :try_start_20
    iget-object v1, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, v1}, Landroid/bluetooth/IBluetoothLeAudio;->isPlaying(ILandroid/content/AttributionSource;)Z

    move-result v1
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_26} :catch_27

    return v1

    .line 713
    :catch_27
    move-exception v1

    .line 714
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 717
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_2d
    :goto_2d
    const/4 v1, 0x0

    return v1
.end method

.method public blacklist onServiceConnected(Landroid/os/IBinder;)V
    .registers 6
    .param p1, "service"    # Landroid/os/IBinder;

    .line 859
    invoke-static {p1}, Landroid/bluetooth/IBluetoothLeAudio$Stub;->asInterface(Landroid/os/IBinder;)Landroid/bluetooth/IBluetoothLeAudio;

    move-result-object v0

    iput-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mService:Landroid/bluetooth/IBluetoothLeAudio;

    .line 861
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mCallbackExecutorMap:Ljava/util/Map;

    monitor-enter v0

    .line 862
    :try_start_9
    iget-object v1, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mCallbackExecutorMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_13

    .line 863
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_9 .. :try_end_12} :catchall_2b

    return-void

    .line 866
    :cond_13
    if-eqz p1, :cond_28

    .line 867
    :try_start_15
    iget-object v1, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mService:Landroid/bluetooth/IBluetoothLeAudio;

    iget-object v2, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mCallback:Landroid/bluetooth/IBluetoothLeBroadcastCallback;

    iget-object v3, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v1, v2, v3}, Landroid/bluetooth/IBluetoothLeAudio;->registerLeBroadcastCallback(Landroid/bluetooth/IBluetoothLeBroadcastCallback;Landroid/content/AttributionSource;)V
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_1e} :catch_1f
    .catchall {:try_start_15 .. :try_end_1e} :catchall_2b

    goto :goto_28

    .line 869
    :catch_1f
    move-exception v1

    .line 870
    .local v1, "e":Landroid/os/RemoteException;
    :try_start_20
    const-string v2, "BluetoothLeBroadcast"

    const-string v3, "onServiceConnected: Failed to register Le Broadcaster callback"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_29

    .line 874
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_28
    :goto_28
    nop

    .line 875
    :goto_29
    monitor-exit v0

    .line 876
    return-void

    .line 875
    :catchall_2b
    move-exception v1

    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_20 .. :try_end_2d} :catchall_2b

    throw v1
.end method

.method public blacklist onServiceDisconnected()V
    .registers 2

    .line 881
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mService:Landroid/bluetooth/IBluetoothLeAudio;

    .line 882
    return-void
.end method

.method public whitelist registerCallback(Ljava/util/concurrent/Executor;Landroid/bluetooth/BluetoothLeBroadcast$Callback;)V
    .registers 7
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/bluetooth/BluetoothLeBroadcast$Callback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 383
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 384
    const-string v0, "callback cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 386
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "registerCallback:  executor "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "callback :"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/bluetooth/BluetoothLeBroadcast;->log(Ljava/lang/String;)V

    .line 388
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mCallbackExecutorMap:Ljava/util/Map;

    monitor-enter v0

    .line 390
    :try_start_2d
    const-string v1, "BluetoothLeBroadcast"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mCallbackExecutorMap.isEmpty() "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mCallbackExecutorMap:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 391
    iget-object v1, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mCallbackExecutorMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_76

    .line 392
    iget-object v1, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v1

    if-nez v1, :cond_62

    .line 396
    iget-object v1, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mCallbackExecutorMap:Ljava/util/Map;

    invoke-interface {v1, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 397
    monitor-exit v0
    :try_end_61
    .catchall {:try_start_2d .. :try_end_61} :catchall_96

    return-void

    .line 400
    :cond_62
    :try_start_62
    invoke-direct {p0}, Landroid/bluetooth/BluetoothLeBroadcast;->getService()Landroid/bluetooth/IBluetoothLeAudio;

    move-result-object v1

    .line 401
    .local v1, "service":Landroid/bluetooth/IBluetoothLeAudio;
    if-eqz v1, :cond_6f

    .line 402
    iget-object v2, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mCallback:Landroid/bluetooth/IBluetoothLeBroadcastCallback;

    iget-object v3, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v1, v2, v3}, Landroid/bluetooth/IBluetoothLeAudio;->registerLeBroadcastCallback(Landroid/bluetooth/IBluetoothLeBroadcastCallback;Landroid/content/AttributionSource;)V
    :try_end_6f
    .catch Landroid/os/RemoteException; {:try_start_62 .. :try_end_6f} :catch_70
    .catchall {:try_start_62 .. :try_end_6f} :catchall_96

    .line 406
    .end local v1    # "service":Landroid/bluetooth/IBluetoothLeAudio;
    :cond_6f
    goto :goto_76

    .line 404
    :catch_70
    move-exception v1

    .line 405
    .local v1, "e":Landroid/os/RemoteException;
    :try_start_71
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    .end local p0    # "this":Landroid/bluetooth/BluetoothLeBroadcast;
    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "callback":Landroid/bluetooth/BluetoothLeBroadcast$Callback;
    throw v2

    .line 410
    .end local v1    # "e":Landroid/os/RemoteException;
    .restart local p0    # "this":Landroid/bluetooth/BluetoothLeBroadcast;
    .restart local p1    # "executor":Ljava/util/concurrent/Executor;
    .restart local p2    # "callback":Landroid/bluetooth/BluetoothLeBroadcast$Callback;
    :cond_76
    :goto_76
    iget-object v1, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mCallbackExecutorMap:Ljava/util/Map;

    invoke-interface {v1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8f

    iget-object v1, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mCallbackExecutorMap:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->containsValue(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8f

    .line 411
    const-string v1, "BluetoothLeBroadcast"

    const-string v2, "This callback and executor has already been registered,return"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 412
    monitor-exit v0

    return-void

    .line 414
    :cond_8f
    iget-object v1, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mCallbackExecutorMap:Ljava/util/Map;

    invoke-interface {v1, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 415
    monitor-exit v0

    .line 416
    return-void

    .line 415
    :catchall_96
    move-exception v1

    monitor-exit v0
    :try_end_98
    .catchall {:try_start_71 .. :try_end_98} :catchall_96

    throw v1
.end method

.method public whitelist startBroadcast(Landroid/bluetooth/BluetoothLeAudioContentMetadata;[B)V
    .registers 6
    .param p1, "contentMetadata"    # Landroid/bluetooth/BluetoothLeAudioContentMetadata;
    .param p2, "broadcastCode"    # [B
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 514
    const-string v0, "contentMetadata cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 515
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mCallbackExecutorMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_44

    .line 519
    const-string v0, "startBroadcasting"

    invoke-static {v0}, Landroid/bluetooth/BluetoothLeBroadcast;->log(Ljava/lang/String;)V

    .line 520
    invoke-direct {p0}, Landroid/bluetooth/BluetoothLeBroadcast;->getService()Landroid/bluetooth/IBluetoothLeAudio;

    move-result-object v0

    .line 521
    .local v0, "service":Landroid/bluetooth/IBluetoothLeAudio;
    if-nez v0, :cond_2c

    .line 522
    const-string v1, "BluetoothLeBroadcast"

    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 523
    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/bluetooth/BluetoothLeBroadcast;->log(Ljava/lang/String;)V

    goto :goto_43

    .line 524
    :cond_2c
    invoke-direct {p0}, Landroid/bluetooth/BluetoothLeBroadcast;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_43

    .line 526
    nop

    .line 527
    :try_start_33
    invoke-direct {p0, p1, p2}, Landroid/bluetooth/BluetoothLeBroadcast;->buildBroadcastSettingsFromMetadata(Landroid/bluetooth/BluetoothLeAudioContentMetadata;[B)Landroid/bluetooth/BluetoothLeBroadcastSettings;

    move-result-object v1

    iget-object v2, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mAttributionSource:Landroid/content/AttributionSource;

    .line 526
    invoke-interface {v0, v1, v2}, Landroid/bluetooth/IBluetoothLeAudio;->startBroadcast(Landroid/bluetooth/BluetoothLeBroadcastSettings;Landroid/content/AttributionSource;)V
    :try_end_3c
    .catch Landroid/os/RemoteException; {:try_start_33 .. :try_end_3c} :catch_3d

    .line 531
    goto :goto_43

    .line 529
    :catch_3d
    move-exception v1

    .line 530
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 533
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_43
    :goto_43
    return-void

    .line 516
    .end local v0    # "service":Landroid/bluetooth/IBluetoothLeAudio;
    :cond_44
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "No callback was ever registered"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist startBroadcast(Landroid/bluetooth/BluetoothLeBroadcastSettings;)V
    .registers 5
    .param p1, "broadcastSettings"    # Landroid/bluetooth/BluetoothLeBroadcastSettings;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 550
    const-string v0, "broadcastSettings cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 551
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mCallbackExecutorMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3f

    .line 555
    const-string v0, "startBroadcasting"

    invoke-static {v0}, Landroid/bluetooth/BluetoothLeBroadcast;->log(Ljava/lang/String;)V

    .line 556
    invoke-direct {p0}, Landroid/bluetooth/BluetoothLeBroadcast;->getService()Landroid/bluetooth/IBluetoothLeAudio;

    move-result-object v0

    .line 557
    .local v0, "service":Landroid/bluetooth/IBluetoothLeAudio;
    if-nez v0, :cond_2c

    .line 558
    const-string v1, "BluetoothLeBroadcast"

    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 559
    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/bluetooth/BluetoothLeBroadcast;->log(Ljava/lang/String;)V

    goto :goto_3e

    .line 560
    :cond_2c
    invoke-direct {p0}, Landroid/bluetooth/BluetoothLeBroadcast;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_3e

    .line 562
    :try_start_32
    iget-object v1, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, v1}, Landroid/bluetooth/IBluetoothLeAudio;->startBroadcast(Landroid/bluetooth/BluetoothLeBroadcastSettings;Landroid/content/AttributionSource;)V
    :try_end_37
    .catch Landroid/os/RemoteException; {:try_start_32 .. :try_end_37} :catch_38

    .line 565
    goto :goto_3e

    .line 563
    :catch_38
    move-exception v1

    .line 564
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 567
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_3e
    :goto_3e
    return-void

    .line 552
    .end local v0    # "service":Landroid/bluetooth/IBluetoothLeAudio;
    :cond_3f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "No callback was ever registered"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist stopBroadcast(I)V
    .registers 5
    .param p1, "broadcastId"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 672
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mCallbackExecutorMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3a

    .line 676
    const-string v0, "disableBroadcastMode"

    invoke-static {v0}, Landroid/bluetooth/BluetoothLeBroadcast;->log(Ljava/lang/String;)V

    .line 677
    invoke-direct {p0}, Landroid/bluetooth/BluetoothLeBroadcast;->getService()Landroid/bluetooth/IBluetoothLeAudio;

    move-result-object v0

    .line 678
    .local v0, "service":Landroid/bluetooth/IBluetoothLeAudio;
    if-nez v0, :cond_27

    .line 679
    const-string v1, "BluetoothLeBroadcast"

    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 680
    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/bluetooth/BluetoothLeBroadcast;->log(Ljava/lang/String;)V

    goto :goto_39

    .line 681
    :cond_27
    invoke-direct {p0}, Landroid/bluetooth/BluetoothLeBroadcast;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_39

    .line 683
    :try_start_2d
    iget-object v1, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, v1}, Landroid/bluetooth/IBluetoothLeAudio;->stopBroadcast(ILandroid/content/AttributionSource;)V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_2d .. :try_end_32} :catch_33

    .line 686
    goto :goto_39

    .line 684
    :catch_33
    move-exception v1

    .line 685
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 688
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_39
    :goto_39
    return-void

    .line 673
    .end local v0    # "service":Landroid/bluetooth/IBluetoothLeAudio;
    :cond_3a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "No callback was ever registered"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist unregisterCallback(Landroid/bluetooth/BluetoothLeBroadcast$Callback;)V
    .registers 6
    .param p1, "callback"    # Landroid/bluetooth/BluetoothLeBroadcast$Callback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 439
    const-string v0, "callback cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 441
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "unregisterCallback: callback :"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/bluetooth/BluetoothLeBroadcast;->log(Ljava/lang/String;)V

    .line 443
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mCallbackExecutorMap:Ljava/util/Map;

    monitor-enter v0

    .line 444
    :try_start_1e
    iget-object v1, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mCallbackExecutorMap:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_2f

    .line 445
    const-string v1, "BluetoothLeBroadcast"

    const-string v2, "This callback has not been registered"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 446
    monitor-exit v0

    return-void

    .line 448
    :cond_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_1e .. :try_end_30} :catchall_96

    .line 449
    const-string v0, "BluetoothLeBroadcast"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mCallbackExecutorMap.isEmpty() "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mCallbackExecutorMap:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 451
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mCallbackExecutorMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_95

    .line 453
    :try_start_56
    invoke-direct {p0}, Landroid/bluetooth/BluetoothLeBroadcast;->getService()Landroid/bluetooth/IBluetoothLeAudio;

    move-result-object v0

    .line 454
    .local v0, "service":Landroid/bluetooth/IBluetoothLeAudio;
    if-eqz v0, :cond_94

    .line 455
    iget-object v1, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mCallback:Landroid/bluetooth/IBluetoothLeBroadcastCallback;

    iget-object v2, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, v1, v2}, Landroid/bluetooth/IBluetoothLeAudio;->unregisterLeBroadcastCallback(Landroid/bluetooth/IBluetoothLeBroadcastCallback;Landroid/content/AttributionSource;)V
    :try_end_63
    .catch Ljava/lang/IllegalStateException; {:try_start_56 .. :try_end_63} :catch_6a
    .catch Landroid/os/RemoteException; {:try_start_56 .. :try_end_63} :catch_64

    goto :goto_94

    .line 459
    .end local v0    # "service":Landroid/bluetooth/IBluetoothLeAudio;
    :catch_64
    move-exception v0

    .line 460
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 457
    .end local v0    # "e":Landroid/os/RemoteException;
    :catch_6a
    move-exception v0

    .line 458
    .local v0, "e":Ljava/lang/IllegalStateException;
    const-string v1, "BluetoothLeBroadcast"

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

    .line 461
    .end local v0    # "e":Ljava/lang/IllegalStateException;
    :cond_94
    :goto_94
    nop

    .line 463
    :cond_95
    return-void

    .line 448
    :catchall_96
    move-exception v1

    :try_start_97
    monitor-exit v0
    :try_end_98
    .catchall {:try_start_97 .. :try_end_98} :catchall_96

    throw v1
.end method

.method public whitelist updateBroadcast(ILandroid/bluetooth/BluetoothLeAudioContentMetadata;)V
    .registers 6
    .param p1, "broadcastId"    # I
    .param p2, "contentMetadata"    # Landroid/bluetooth/BluetoothLeAudioContentMetadata;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 591
    const-string v0, "contentMetadata cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 592
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mCallbackExecutorMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_45

    .line 596
    const-string v0, "updateBroadcast"

    invoke-static {v0}, Landroid/bluetooth/BluetoothLeBroadcast;->log(Ljava/lang/String;)V

    .line 597
    invoke-direct {p0}, Landroid/bluetooth/BluetoothLeBroadcast;->getService()Landroid/bluetooth/IBluetoothLeAudio;

    move-result-object v0

    .line 598
    .local v0, "service":Landroid/bluetooth/IBluetoothLeAudio;
    if-nez v0, :cond_2c

    .line 599
    const-string v1, "BluetoothLeBroadcast"

    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 600
    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/bluetooth/BluetoothLeBroadcast;->log(Ljava/lang/String;)V

    goto :goto_44

    .line 601
    :cond_2c
    invoke-direct {p0}, Landroid/bluetooth/BluetoothLeBroadcast;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_44

    .line 603
    nop

    .line 605
    const/4 v1, 0x0

    :try_start_34
    invoke-direct {p0, p2, v1}, Landroid/bluetooth/BluetoothLeBroadcast;->buildBroadcastSettingsFromMetadata(Landroid/bluetooth/BluetoothLeAudioContentMetadata;[B)Landroid/bluetooth/BluetoothLeBroadcastSettings;

    move-result-object v1

    iget-object v2, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mAttributionSource:Landroid/content/AttributionSource;

    .line 603
    invoke-interface {v0, p1, v1, v2}, Landroid/bluetooth/IBluetoothLeAudio;->updateBroadcast(ILandroid/bluetooth/BluetoothLeBroadcastSettings;Landroid/content/AttributionSource;)V
    :try_end_3d
    .catch Landroid/os/RemoteException; {:try_start_34 .. :try_end_3d} :catch_3e

    .line 609
    goto :goto_44

    .line 607
    :catch_3e
    move-exception v1

    .line 608
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 611
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_44
    :goto_44
    return-void

    .line 593
    .end local v0    # "service":Landroid/bluetooth/IBluetoothLeAudio;
    :cond_45
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "No callback was ever registered"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist updateBroadcast(ILandroid/bluetooth/BluetoothLeBroadcastSettings;)V
    .registers 6
    .param p1, "broadcastId"    # I
    .param p2, "broadcastSettings"    # Landroid/bluetooth/BluetoothLeBroadcastSettings;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 634
    const-string v0, "broadcastSettings cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 635
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mCallbackExecutorMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3f

    .line 639
    const-string v0, "updateBroadcast"

    invoke-static {v0}, Landroid/bluetooth/BluetoothLeBroadcast;->log(Ljava/lang/String;)V

    .line 640
    invoke-direct {p0}, Landroid/bluetooth/BluetoothLeBroadcast;->getService()Landroid/bluetooth/IBluetoothLeAudio;

    move-result-object v0

    .line 641
    .local v0, "service":Landroid/bluetooth/IBluetoothLeAudio;
    if-nez v0, :cond_2c

    .line 642
    const-string v1, "BluetoothLeBroadcast"

    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 643
    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/bluetooth/BluetoothLeBroadcast;->log(Ljava/lang/String;)V

    goto :goto_3e

    .line 644
    :cond_2c
    invoke-direct {p0}, Landroid/bluetooth/BluetoothLeBroadcast;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_3e

    .line 646
    :try_start_32
    iget-object v1, p0, Landroid/bluetooth/BluetoothLeBroadcast;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, p2, v1}, Landroid/bluetooth/IBluetoothLeAudio;->updateBroadcast(ILandroid/bluetooth/BluetoothLeBroadcastSettings;Landroid/content/AttributionSource;)V
    :try_end_37
    .catch Landroid/os/RemoteException; {:try_start_32 .. :try_end_37} :catch_38

    .line 649
    goto :goto_3e

    .line 647
    :catch_38
    move-exception v1

    .line 648
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 651
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_3e
    :goto_3e
    return-void

    .line 636
    .end local v0    # "service":Landroid/bluetooth/IBluetoothLeAudio;
    :cond_3f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "No callback was ever registered"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
