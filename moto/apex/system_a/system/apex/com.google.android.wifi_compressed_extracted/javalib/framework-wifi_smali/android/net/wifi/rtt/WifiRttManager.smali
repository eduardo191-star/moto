.class public Landroid/net/wifi/rtt/WifiRttManager;
.super Ljava/lang/Object;
.source "WifiRttManager.java"


# annotations
.annotation runtime Landroid/annotation/RestrictedForEnvironment;
    environments = {
        "SDK Runtime"
    }
    from = 0x22
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/wifi/rtt/WifiRttManager$RttCharacteristicsKey;
    }
.end annotation


# static fields
.field public static final whitelist ACTION_WIFI_RTT_STATE_CHANGED:Ljava/lang/String; = "android.net.wifi.rtt.action.WIFI_RTT_STATE_CHANGED"

.field public static final whitelist CHARACTERISTICS_KEY_BOOLEAN_LCI:Ljava/lang/String; = "key_lci"

.field public static final whitelist CHARACTERISTICS_KEY_BOOLEAN_LCR:Ljava/lang/String; = "key_lcr"

.field public static final whitelist CHARACTERISTICS_KEY_BOOLEAN_NTB_INITIATOR:Ljava/lang/String; = "key_ntb_initiator"

.field public static final whitelist CHARACTERISTICS_KEY_BOOLEAN_ONE_SIDED_RTT:Ljava/lang/String; = "key_one_sided_rtt"

.field public static final whitelist CHARACTERISTICS_KEY_BOOLEAN_RANGING_FRAME_PROTECTION_SUPPORTED:Ljava/lang/String; = "key_rnm_mfp_supported"

.field public static final whitelist CHARACTERISTICS_KEY_BOOLEAN_SECURE_HE_LTF_SUPPORTED:Ljava/lang/String; = "key_secure_he_ltf_supported"

.field public static final whitelist CHARACTERISTICS_KEY_BOOLEAN_STA_RESPONDER:Ljava/lang/String; = "key_sta_responder"

.field public static final whitelist CHARACTERISTICS_KEY_INT_MAX_SUPPORTED_SECURE_HE_LTF_PROTO_VERSION:Ljava/lang/String; = "key_max_supported_secure_he_ltf_proto_ver"

.field private static final greylist-max-o TAG:Ljava/lang/String; = "WifiRttManager"

.field private static final greylist-max-o VDBG:Z = false

.field private static final blacklist sProximityDetectionMacAddressCallbackMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/net/wifi/rtt/IProximityDetectionMacAddressCallback;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final greylist-max-o mContext:Landroid/content/Context;

.field private final greylist-max-o mService:Landroid/net/wifi/rtt/IWifiRttManager;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 95
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Landroid/net/wifi/rtt/WifiRttManager;->sProximityDetectionMacAddressCallbackMap:Landroid/util/SparseArray;

    return-void
.end method

.method public constructor greylist-max-o <init>(Landroid/content/Context;Landroid/net/wifi/rtt/IWifiRttManager;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "service"    # Landroid/net/wifi/rtt/IWifiRttManager;

    .line 178
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 179
    iput-object p1, p0, Landroid/net/wifi/rtt/WifiRttManager;->mContext:Landroid/content/Context;

    .line 180
    iput-object p2, p0, Landroid/net/wifi/rtt/WifiRttManager;->mService:Landroid/net/wifi/rtt/IWifiRttManager;

    .line 181
    return-void
.end method

.method private blacklist getAttributionSourceInternal()Landroid/content/AttributionSource;
    .registers 3

    .line 287
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    .line 289
    iget-object v1, p0, Landroid/net/wifi/rtt/WifiRttManager;->mContext:Landroid/content/Context;

    .line 287
    if-eqz v0, :cond_12

    .line 288
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/content/Context;->createDeviceContext(I)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v0

    goto :goto_16

    .line 289
    :cond_12
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v0

    .line 287
    :goto_16
    return-object v0
.end method


# virtual methods
.method public whitelist cancelRanging(Landroid/os/WorkSource;)V
    .registers 4
    .param p1, "workSource"    # Landroid/os/WorkSource;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 308
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/rtt/WifiRttManager;->mService:Landroid/net/wifi/rtt/IWifiRttManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/rtt/IWifiRttManager;->cancelRanging(Landroid/os/WorkSource;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 311
    nop

    .line 312
    return-void

    .line 309
    :catch_7
    move-exception v0

    .line 310
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist getProximityDetectionCharacteristics()Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 360
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 367
    :try_start_6
    iget-object v0, p0, Landroid/net/wifi/rtt/WifiRttManager;->mService:Landroid/net/wifi/rtt/IWifiRttManager;

    invoke-interface {v0}, Landroid/net/wifi/rtt/IWifiRttManager;->getProximityDetectionCharacteristics()Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;

    move-result-object v0
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_c} :catch_d

    return-object v0

    .line 368
    :catch_d
    move-exception v0

    .line 369
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 361
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_13
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public blacklist getProximityDetectionRandomizedMacAddress()Landroid/net/MacAddress;
    .registers 4
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 444
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 450
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 451
    .local v0, "extras":Landroid/os/Bundle;
    nop

    .line 452
    invoke-direct {p0}, Landroid/net/wifi/rtt/WifiRttManager;->getAttributionSourceInternal()Landroid/content/AttributionSource;

    move-result-object v1

    .line 451
    const-string v2, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 454
    :try_start_15
    iget-object v1, p0, Landroid/net/wifi/rtt/WifiRttManager;->mService:Landroid/net/wifi/rtt/IWifiRttManager;

    invoke-interface {v1}, Landroid/net/wifi/rtt/IWifiRttManager;->getProximityDetectionRandomizedMacAddress()Landroid/net/MacAddress;

    move-result-object v1
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_1b} :catch_1c

    return-object v1

    .line 455
    :catch_1c
    move-exception v1

    .line 456
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 445
    .end local v0    # "extras":Landroid/os/Bundle;
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_22
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist getRttCharacteristics()Landroid/os/Bundle;
    .registers 3

    .line 327
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/rtt/WifiRttManager;->mService:Landroid/net/wifi/rtt/IWifiRttManager;

    invoke-interface {v0}, Landroid/net/wifi/rtt/IWifiRttManager;->getRttCharacteristics()Landroid/os/Bundle;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 328
    :catch_7
    move-exception v0

    .line 329
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist isAvailable()Z
    .registers 3

    .line 195
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/rtt/WifiRttManager;->mService:Landroid/net/wifi/rtt/IWifiRttManager;

    invoke-interface {v0}, Landroid/net/wifi/rtt/IWifiRttManager;->isAvailable()Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 196
    :catch_7
    move-exception v0

    .line 197
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist registerProximityDetectionMacAddressCallback(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 8
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Landroid/net/MacAddress;",
            ">;)V"
        }
    .end annotation

    .line 490
    .local p2, "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Landroid/net/MacAddress;>;"
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_57

    .line 493
    const-string v0, "Callback cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 494
    const-string v0, "Executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 495
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 496
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    .line 497
    invoke-direct {p0}, Landroid/net/wifi/rtt/WifiRttManager;->getAttributionSourceInternal()Landroid/content/AttributionSource;

    move-result-object v2

    .line 496
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 502
    invoke-static {p2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    .line 503
    .local v1, "callbackIdentifier":I
    sget-object v2, Landroid/net/wifi/rtt/WifiRttManager;->sProximityDetectionMacAddressCallbackMap:Landroid/util/SparseArray;

    monitor-enter v2

    .line 505
    :try_start_25
    sget-object v3, Landroid/net/wifi/rtt/WifiRttManager;->sProximityDetectionMacAddressCallbackMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v3

    if-eqz v3, :cond_36

    .line 506
    const-string v3, "WifiRttManager"

    const-string v4, "Same callback already registered"

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_34
    .catch Landroid/os/RemoteException; {:try_start_25 .. :try_end_34} :catch_4a
    .catchall {:try_start_25 .. :try_end_34} :catchall_48

    .line 507
    :try_start_34
    monitor-exit v2
    :try_end_35
    .catchall {:try_start_34 .. :try_end_35} :catchall_48

    return-void

    .line 509
    :cond_36
    :try_start_36
    new-instance v3, Landroid/net/wifi/rtt/WifiRttManager$2;

    invoke-direct {v3, p0, p1, p2}, Landroid/net/wifi/rtt/WifiRttManager$2;-><init>(Landroid/net/wifi/rtt/WifiRttManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 519
    .local v3, "callbackProxy":Landroid/net/wifi/rtt/IProximityDetectionMacAddressCallback;
    sget-object v4, Landroid/net/wifi/rtt/WifiRttManager;->sProximityDetectionMacAddressCallbackMap:Landroid/util/SparseArray;

    invoke-virtual {v4, v1, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 520
    iget-object v4, p0, Landroid/net/wifi/rtt/WifiRttManager;->mService:Landroid/net/wifi/rtt/IWifiRttManager;

    invoke-interface {v4, v3}, Landroid/net/wifi/rtt/IWifiRttManager;->registerProximityDetectionMacAddressCallback(Landroid/net/wifi/rtt/IProximityDetectionMacAddressCallback;)V
    :try_end_45
    .catch Landroid/os/RemoteException; {:try_start_36 .. :try_end_45} :catch_4a
    .catchall {:try_start_36 .. :try_end_45} :catchall_48

    .line 524
    .end local v3    # "callbackProxy":Landroid/net/wifi/rtt/IProximityDetectionMacAddressCallback;
    nop

    .line 525
    :try_start_46
    monitor-exit v2

    .line 526
    return-void

    .line 525
    :catchall_48
    move-exception v3

    goto :goto_55

    .line 521
    :catch_4a
    move-exception v3

    .line 522
    .local v3, "e":Landroid/os/RemoteException;
    sget-object v4, Landroid/net/wifi/rtt/WifiRttManager;->sProximityDetectionMacAddressCallbackMap:Landroid/util/SparseArray;

    invoke-virtual {v4, v1}, Landroid/util/SparseArray;->remove(I)V

    .line 523
    invoke-virtual {v3}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v4

    .end local v0    # "extras":Landroid/os/Bundle;
    .end local v1    # "callbackIdentifier":I
    .end local p0    # "this":Landroid/net/wifi/rtt/WifiRttManager;
    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Landroid/net/MacAddress;>;"
    throw v4

    .line 525
    .end local v3    # "e":Landroid/os/RemoteException;
    .restart local v0    # "extras":Landroid/os/Bundle;
    .restart local v1    # "callbackIdentifier":I
    .restart local p0    # "this":Landroid/net/wifi/rtt/WifiRttManager;
    .restart local p1    # "executor":Ljava/util/concurrent/Executor;
    .restart local p2    # "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Landroid/net/MacAddress;>;"
    :goto_55
    monitor-exit v2
    :try_end_56
    .catchall {:try_start_46 .. :try_end_56} :catchall_48

    throw v3

    .line 491
    .end local v0    # "extras":Landroid/os/Bundle;
    .end local v1    # "callbackIdentifier":I
    :cond_57
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public blacklist setProximityDetectionDeviceName(Ljava/lang/String;)V
    .registers 4
    .param p1, "deviceName"    # Ljava/lang/String;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 398
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_34

    .line 401
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2c

    .line 404
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    array-length v0, v0

    const/16 v1, 0x20

    if-gt v0, v1, :cond_24

    .line 412
    :try_start_17
    iget-object v0, p0, Landroid/net/wifi/rtt/WifiRttManager;->mService:Landroid/net/wifi/rtt/IWifiRttManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/rtt/IWifiRttManager;->setProximityDetectionDeviceName(Ljava/lang/String;)V
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_17 .. :try_end_1c} :catch_1e

    .line 415
    nop

    .line 416
    return-void

    .line 413
    :catch_1e
    move-exception v0

    .line 414
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 405
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_24
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "deviceName must not exceed 32 bytes in UTF-8 encoding"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 402
    :cond_2c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "deviceName must not be null or empty"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 399
    :cond_34
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public blacklist startContinuousRanging(Landroid/os/WorkSource;Landroid/net/wifi/rtt/RangingRequest;Ljava/util/concurrent/Executor;Landroid/net/wifi/rtt/ContinuousRangingResultCallback;)V
    .registers 13
    .param p1, "workSource"    # Landroid/os/WorkSource;
    .param p2, "request"    # Landroid/net/wifi/rtt/RangingRequest;
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .param p4, "callback"    # Landroid/net/wifi/rtt/ContinuousRangingResultCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 601
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_46

    .line 604
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 605
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 607
    new-instance v0, Landroid/os/Binder;

    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    move-object v2, v0

    .line 609
    .local v2, "binder":Landroid/os/Binder;
    :try_start_12
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 610
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    .line 611
    invoke-direct {p0}, Landroid/net/wifi/rtt/WifiRttManager;->getAttributionSourceInternal()Landroid/content/AttributionSource;

    move-result-object v3

    .line 610
    invoke-virtual {v0, v1, v3}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 612
    iget-object v1, p0, Landroid/net/wifi/rtt/WifiRttManager;->mService:Landroid/net/wifi/rtt/IWifiRttManager;

    iget-object v3, p0, Landroid/net/wifi/rtt/WifiRttManager;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Landroid/net/wifi/rtt/WifiRttManager;->mContext:Landroid/content/Context;

    .line 613
    invoke-virtual {v4}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v4

    new-instance v7, Landroid/net/wifi/rtt/WifiRttManager$3;

    invoke-direct {v7, p0, p3, p4}, Landroid/net/wifi/rtt/WifiRttManager$3;-><init>(Landroid/net/wifi/rtt/WifiRttManager;Ljava/util/concurrent/Executor;Landroid/net/wifi/rtt/ContinuousRangingResultCallback;)V
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_12 .. :try_end_33} :catch_3d

    .line 612
    move-object v5, p1

    move-object v6, p2

    .end local p1    # "workSource":Landroid/os/WorkSource;
    .end local p2    # "request":Landroid/net/wifi/rtt/RangingRequest;
    .local v5, "workSource":Landroid/os/WorkSource;
    .local v6, "request":Landroid/net/wifi/rtt/RangingRequest;
    :try_start_35
    invoke-interface/range {v1 .. v7}, Landroid/net/wifi/rtt/IWifiRttManager;->startContinuousRanging(Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;Landroid/os/WorkSource;Landroid/net/wifi/rtt/RangingRequest;Landroid/net/wifi/rtt/IContinuousRangingResultCallback;)V
    :try_end_38
    .catch Landroid/os/RemoteException; {:try_start_35 .. :try_end_38} :catch_3a

    .line 638
    .end local v0    # "extras":Landroid/os/Bundle;
    nop

    .line 639
    return-void

    .line 636
    :catch_3a
    move-exception v0

    move-object p1, v0

    goto :goto_41

    .end local v5    # "workSource":Landroid/os/WorkSource;
    .end local v6    # "request":Landroid/net/wifi/rtt/RangingRequest;
    .restart local p1    # "workSource":Landroid/os/WorkSource;
    .restart local p2    # "request":Landroid/net/wifi/rtt/RangingRequest;
    :catch_3d
    move-exception v0

    move-object v5, p1

    move-object v6, p2

    move-object p1, v0

    .line 637
    .end local p2    # "request":Landroid/net/wifi/rtt/RangingRequest;
    .restart local v5    # "workSource":Landroid/os/WorkSource;
    .restart local v6    # "request":Landroid/net/wifi/rtt/RangingRequest;
    .local p1, "e":Landroid/os/RemoteException;
    :goto_41
    invoke-virtual {p1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p2

    throw p2

    .line 602
    .end local v2    # "binder":Landroid/os/Binder;
    .end local v5    # "workSource":Landroid/os/WorkSource;
    .end local v6    # "request":Landroid/net/wifi/rtt/RangingRequest;
    .local p1, "workSource":Landroid/os/WorkSource;
    .restart local p2    # "request":Landroid/net/wifi/rtt/RangingRequest;
    :cond_46
    move-object v5, p1

    .end local p1    # "workSource":Landroid/os/WorkSource;
    .restart local v5    # "workSource":Landroid/os/WorkSource;
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public whitelist startRanging(Landroid/net/wifi/rtt/RangingRequest;Ljava/util/concurrent/Executor;Landroid/net/wifi/rtt/RangingResultCallback;)V
    .registers 5
    .param p1, "request"    # Landroid/net/wifi/rtt/RangingRequest;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .param p3, "callback"    # Landroid/net/wifi/rtt/RangingResultCallback;

    .line 220
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, p2, p3}, Landroid/net/wifi/rtt/WifiRttManager;->startRanging(Landroid/os/WorkSource;Landroid/net/wifi/rtt/RangingRequest;Ljava/util/concurrent/Executor;Landroid/net/wifi/rtt/RangingResultCallback;)V

    .line 221
    return-void
.end method

.method public whitelist startRanging(Landroid/os/WorkSource;Landroid/net/wifi/rtt/RangingRequest;Ljava/util/concurrent/Executor;Landroid/net/wifi/rtt/RangingResultCallback;)V
    .registers 14
    .param p1, "workSource"    # Landroid/os/WorkSource;
    .param p2, "request"    # Landroid/net/wifi/rtt/RangingRequest;
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .param p4, "callback"    # Landroid/net/wifi/rtt/RangingResultCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 251
    if-eqz p3, :cond_51

    .line 254
    if-eqz p4, :cond_47

    .line 258
    new-instance v0, Landroid/os/Binder;

    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    move-object v2, v0

    .line 260
    .local v2, "binder":Landroid/os/Binder;
    :try_start_a
    new-instance v8, Landroid/os/Bundle;

    invoke-direct {v8}, Landroid/os/Bundle;-><init>()V

    .line 261
    .local v8, "extras":Landroid/os/Bundle;
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_13} :catch_3f

    if-eqz v0, :cond_23

    .line 262
    :try_start_15
    const-string v0, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    .line 263
    invoke-direct {p0}, Landroid/net/wifi/rtt/WifiRttManager;->getAttributionSourceInternal()Landroid/content/AttributionSource;

    move-result-object v1

    .line 262
    invoke-virtual {v8, v0, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_1e} :catch_1f

    goto :goto_23

    .line 280
    .end local v8    # "extras":Landroid/os/Bundle;
    :catch_1f
    move-exception v0

    move-object v5, p1

    move-object v6, p2

    goto :goto_42

    .line 265
    .restart local v8    # "extras":Landroid/os/Bundle;
    :cond_23
    :goto_23
    :try_start_23
    iget-object v1, p0, Landroid/net/wifi/rtt/WifiRttManager;->mService:Landroid/net/wifi/rtt/IWifiRttManager;

    iget-object v0, p0, Landroid/net/wifi/rtt/WifiRttManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Landroid/net/wifi/rtt/WifiRttManager;->mContext:Landroid/content/Context;

    .line 266
    invoke-virtual {v0}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v4

    new-instance v7, Landroid/net/wifi/rtt/WifiRttManager$1;

    invoke-direct {v7, p0, p3, p4}, Landroid/net/wifi/rtt/WifiRttManager$1;-><init>(Landroid/net/wifi/rtt/WifiRttManager;Ljava/util/concurrent/Executor;Landroid/net/wifi/rtt/RangingResultCallback;)V
    :try_end_36
    .catch Landroid/os/RemoteException; {:try_start_23 .. :try_end_36} :catch_3f

    .line 265
    move-object v5, p1

    move-object v6, p2

    .end local p1    # "workSource":Landroid/os/WorkSource;
    .end local p2    # "request":Landroid/net/wifi/rtt/RangingRequest;
    .local v5, "workSource":Landroid/os/WorkSource;
    .local v6, "request":Landroid/net/wifi/rtt/RangingRequest;
    :try_start_38
    invoke-interface/range {v1 .. v8}, Landroid/net/wifi/rtt/IWifiRttManager;->startRanging(Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;Landroid/os/WorkSource;Landroid/net/wifi/rtt/RangingRequest;Landroid/net/wifi/rtt/IRttCallback;Landroid/os/Bundle;)V
    :try_end_3b
    .catch Landroid/os/RemoteException; {:try_start_38 .. :try_end_3b} :catch_3d

    .line 282
    .end local v8    # "extras":Landroid/os/Bundle;
    nop

    .line 283
    return-void

    .line 280
    :catch_3d
    move-exception v0

    goto :goto_42

    .end local v5    # "workSource":Landroid/os/WorkSource;
    .end local v6    # "request":Landroid/net/wifi/rtt/RangingRequest;
    .restart local p1    # "workSource":Landroid/os/WorkSource;
    .restart local p2    # "request":Landroid/net/wifi/rtt/RangingRequest;
    :catch_3f
    move-exception v0

    move-object v5, p1

    move-object v6, p2

    .line 281
    .end local p1    # "workSource":Landroid/os/WorkSource;
    .end local p2    # "request":Landroid/net/wifi/rtt/RangingRequest;
    .local v0, "e":Landroid/os/RemoteException;
    .restart local v5    # "workSource":Landroid/os/WorkSource;
    .restart local v6    # "request":Landroid/net/wifi/rtt/RangingRequest;
    :goto_42
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p1

    throw p1

    .line 255
    .end local v0    # "e":Landroid/os/RemoteException;
    .end local v2    # "binder":Landroid/os/Binder;
    .end local v5    # "workSource":Landroid/os/WorkSource;
    .end local v6    # "request":Landroid/net/wifi/rtt/RangingRequest;
    .restart local p1    # "workSource":Landroid/os/WorkSource;
    .restart local p2    # "request":Landroid/net/wifi/rtt/RangingRequest;
    :cond_47
    move-object v5, p1

    move-object v6, p2

    .end local p1    # "workSource":Landroid/os/WorkSource;
    .end local p2    # "request":Landroid/net/wifi/rtt/RangingRequest;
    .restart local v5    # "workSource":Landroid/os/WorkSource;
    .restart local v6    # "request":Landroid/net/wifi/rtt/RangingRequest;
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Null callback provided"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 252
    .end local v5    # "workSource":Landroid/os/WorkSource;
    .end local v6    # "request":Landroid/net/wifi/rtt/RangingRequest;
    .restart local p1    # "workSource":Landroid/os/WorkSource;
    .restart local p2    # "request":Landroid/net/wifi/rtt/RangingRequest;
    :cond_51
    move-object v5, p1

    move-object v6, p2

    .end local p1    # "workSource":Landroid/os/WorkSource;
    .end local p2    # "request":Landroid/net/wifi/rtt/RangingRequest;
    .restart local v5    # "workSource":Landroid/os/WorkSource;
    .restart local v6    # "request":Landroid/net/wifi/rtt/RangingRequest;
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Null executor provided"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public blacklist stopContinuousRanging(Landroid/os/WorkSource;)V
    .registers 4
    .param p1, "workSource"    # Landroid/os/WorkSource;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 657
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 664
    :try_start_6
    iget-object v0, p0, Landroid/net/wifi/rtt/WifiRttManager;->mService:Landroid/net/wifi/rtt/IWifiRttManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/rtt/IWifiRttManager;->stopContinuousRanging(Landroid/os/WorkSource;)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_b} :catch_d

    .line 667
    nop

    .line 668
    return-void

    .line 665
    :catch_d
    move-exception v0

    .line 666
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 658
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_13
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public blacklist unregisterProximityDetectionMacAddressCallback(Ljava/util/function/Consumer;)V
    .registers 8
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Landroid/net/MacAddress;",
            ">;)V"
        }
    .end annotation

    .line 543
    .local p1, "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Landroid/net/MacAddress;>;"
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_6e

    .line 546
    const-string v0, "Callback cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 547
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 548
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    .line 549
    invoke-direct {p0}, Landroid/net/wifi/rtt/WifiRttManager;->getAttributionSourceInternal()Landroid/content/AttributionSource;

    move-result-object v2

    .line 548
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 554
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    .line 555
    .local v1, "callbackIdentifier":I
    sget-object v2, Landroid/net/wifi/rtt/WifiRttManager;->sProximityDetectionMacAddressCallbackMap:Landroid/util/SparseArray;

    monitor-enter v2

    .line 557
    :try_start_20
    sget-object v3, Landroid/net/wifi/rtt/WifiRttManager;->sProximityDetectionMacAddressCallbackMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v3

    if-nez v3, :cond_47

    .line 558
    const-string v3, "WifiRttManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unknown external callback "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_40
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_40} :catch_5e
    .catchall {:try_start_20 .. :try_end_40} :catchall_5c

    .line 566
    :try_start_40
    sget-object v3, Landroid/net/wifi/rtt/WifiRttManager;->sProximityDetectionMacAddressCallbackMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->remove(I)V

    monitor-exit v2
    :try_end_46
    .catchall {:try_start_40 .. :try_end_46} :catchall_6b

    .line 559
    return-void

    .line 561
    :cond_47
    :try_start_47
    iget-object v3, p0, Landroid/net/wifi/rtt/WifiRttManager;->mService:Landroid/net/wifi/rtt/IWifiRttManager;

    sget-object v4, Landroid/net/wifi/rtt/WifiRttManager;->sProximityDetectionMacAddressCallbackMap:Landroid/util/SparseArray;

    .line 562
    invoke-virtual {v4, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/rtt/IProximityDetectionMacAddressCallback;

    .line 561
    invoke-interface {v3, v4}, Landroid/net/wifi/rtt/IWifiRttManager;->unregisterProximityDetectionMacAddressCallback(Landroid/net/wifi/rtt/IProximityDetectionMacAddressCallback;)V
    :try_end_54
    .catch Landroid/os/RemoteException; {:try_start_47 .. :try_end_54} :catch_5e
    .catchall {:try_start_47 .. :try_end_54} :catchall_5c

    .line 566
    :try_start_54
    sget-object v3, Landroid/net/wifi/rtt/WifiRttManager;->sProximityDetectionMacAddressCallbackMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->remove(I)V

    .line 567
    nop

    .line 568
    monitor-exit v2
    :try_end_5b
    .catchall {:try_start_54 .. :try_end_5b} :catchall_6b

    .line 569
    return-void

    .line 566
    :catchall_5c
    move-exception v3

    goto :goto_64

    .line 563
    :catch_5e
    move-exception v3

    .line 564
    .local v3, "e":Landroid/os/RemoteException;
    :try_start_5f
    invoke-virtual {v3}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v4

    .end local v0    # "extras":Landroid/os/Bundle;
    .end local v1    # "callbackIdentifier":I
    .end local p0    # "this":Landroid/net/wifi/rtt/WifiRttManager;
    .end local p1    # "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Landroid/net/MacAddress;>;"
    throw v4
    :try_end_64
    .catchall {:try_start_5f .. :try_end_64} :catchall_5c

    .line 566
    .end local v3    # "e":Landroid/os/RemoteException;
    .restart local v0    # "extras":Landroid/os/Bundle;
    .restart local v1    # "callbackIdentifier":I
    .restart local p0    # "this":Landroid/net/wifi/rtt/WifiRttManager;
    .restart local p1    # "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Landroid/net/MacAddress;>;"
    :goto_64
    :try_start_64
    sget-object v4, Landroid/net/wifi/rtt/WifiRttManager;->sProximityDetectionMacAddressCallbackMap:Landroid/util/SparseArray;

    invoke-virtual {v4, v1}, Landroid/util/SparseArray;->remove(I)V

    .line 567
    nop

    .end local v0    # "extras":Landroid/os/Bundle;
    .end local v1    # "callbackIdentifier":I
    .end local p0    # "this":Landroid/net/wifi/rtt/WifiRttManager;
    .end local p1    # "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Landroid/net/MacAddress;>;"
    throw v3

    .line 568
    .restart local v0    # "extras":Landroid/os/Bundle;
    .restart local v1    # "callbackIdentifier":I
    .restart local p0    # "this":Landroid/net/wifi/rtt/WifiRttManager;
    .restart local p1    # "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Landroid/net/MacAddress;>;"
    :catchall_6b
    move-exception v3

    monitor-exit v2
    :try_end_6d
    .catchall {:try_start_64 .. :try_end_6d} :catchall_6b

    throw v3

    .line 544
    .end local v0    # "extras":Landroid/os/Bundle;
    .end local v1    # "callbackIdentifier":I
    :cond_6e
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
