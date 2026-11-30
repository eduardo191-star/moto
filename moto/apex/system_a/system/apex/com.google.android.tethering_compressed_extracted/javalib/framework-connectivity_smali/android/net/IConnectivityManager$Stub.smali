.class public abstract Landroid/net/IConnectivityManager$Stub;
.super Landroid/os/Binder;
.source "IConnectivityManager.java"

# interfaces
.implements Landroid/net/IConnectivityManager;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/IConnectivityManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/IConnectivityManager$Stub$Proxy;
    }
.end annotation


# static fields
.field public static final greylist-max-o DESCRIPTOR:Ljava/lang/String; = "android.net.IConnectivityManager"

.field static final blacklist TRANSACTION_declareNetworkRequestUnfulfillable:I = 0x28

.field static final greylist-max-o TRANSACTION_factoryReset:I = 0x39

.field static final greylist-max-o TRANSACTION_getActiveLinkProperties:I = 0xc

.field static final greylist-max-o TRANSACTION_getActiveNetwork:I = 0x1

.field static final greylist-max-o TRANSACTION_getActiveNetworkForUid:I = 0x2

.field static final greylist-max-o TRANSACTION_getActiveNetworkInfo:I = 0x3

.field static final greylist-max-o TRANSACTION_getActiveNetworkInfoForUid:I = 0x4

.field static final greylist-max-o TRANSACTION_getAllNetworkInfo:I = 0x7

.field static final greylist-max-o TRANSACTION_getAllNetworkState:I = 0x12

.field static final blacklist TRANSACTION_getAllNetworkStateSnapshots:I = 0x13

.field static final greylist-max-o TRANSACTION_getAllNetworks:I = 0x9

.field static final greylist-max-o TRANSACTION_getCaptivePortalServerUrl:I = 0x3f

.field static final blacklist TRANSACTION_getCompanionDeviceManagerProxyService:I = 0x58

.field static final blacklist TRANSACTION_getConnectionOwnerUid:I = 0x41

.field static final greylist-max-o TRANSACTION_getDefaultNetworkCapabilitiesForUser:I = 0xa

.field static final blacklist TRANSACTION_getDefaultRequest:I = 0x37

.field static final blacklist TRANSACTION_getEnabledConnectivityManagerFeatures:I = 0x5c

.field static final blacklist TRANSACTION_getFirewallChainEnabled:I = 0x56

.field static final greylist-max-o TRANSACTION_getGlobalProxy:I = 0x1e

.field static final greylist-max-o TRANSACTION_getLastTetherError:I = 0x16

.field static final greylist-max-o TRANSACTION_getLinkProperties:I = 0xe

.field static final greylist-max-o TRANSACTION_getLinkPropertiesForType:I = 0xd

.field static final greylist-max-o TRANSACTION_getMultipathPreference:I = 0x36

.field static final greylist-max-o TRANSACTION_getNetworkCapabilities:I = 0x10

.field static final greylist-max-o TRANSACTION_getNetworkForType:I = 0x8

.field static final greylist-max-o TRANSACTION_getNetworkInfo:I = 0x5

.field static final greylist-max-o TRANSACTION_getNetworkInfoForUid:I = 0x6

.field static final greylist-max-o TRANSACTION_getNetworkWatchlistConfigHash:I = 0x40

.field static final greylist-max-o TRANSACTION_getProxyForNetwork:I = 0x20

.field static final blacklist TRANSACTION_getRedactedLinkPropertiesForPackage:I = 0xf

.field static final blacklist TRANSACTION_getRedactedNetworkCapabilitiesForPackage:I = 0x11

.field static final greylist-max-o TRANSACTION_getRestoreDefaultNetworkDelay:I = 0x38

.field static final blacklist TRANSACTION_getRestrictBackgroundStatusByCaller:I = 0x4e

.field static final blacklist TRANSACTION_getRoutingCoordinatorService:I = 0x5b

.field static final blacklist TRANSACTION_getSupportedKeepalives:I = 0x3e

.field static final greylist-max-o TRANSACTION_getTetherableIfaces:I = 0x17

.field static final greylist-max-o TRANSACTION_getTetherableUsbRegexs:I = 0x1a

.field static final greylist-max-o TRANSACTION_getTetherableWifiRegexs:I = 0x1b

.field static final greylist-max-o TRANSACTION_getTetheredIfaces:I = 0x18

.field static final greylist-max-o TRANSACTION_getTetheringErroredIfaces:I = 0x19

.field static final blacklist TRANSACTION_getUidFirewallRule:I = 0x54

.field static final greylist-max-o TRANSACTION_isActiveNetworkMetered:I = 0x14

.field static final blacklist TRANSACTION_isConnectivityServiceFeatureEnabledForTesting:I = 0x5d

.field static final blacklist TRANSACTION_isDefaultNetworkActive:I = 0x49

.field static final greylist-max-o TRANSACTION_isNetworkSupported:I = 0xb

.field static final greylist-max-o TRANSACTION_listenForNetwork:I = 0x2d

.field static final blacklist TRANSACTION_offerNetwork:I = 0x4f

.field static final blacklist TRANSACTION_onOttCallStateChanged:I = 0x60

.field static final greylist-max-o TRANSACTION_pendingListenForNetwork:I = 0x2e

.field static final greylist-max-o TRANSACTION_pendingRequestForNetwork:I = 0x2b

.field static final blacklist TRANSACTION_registerConnectivityDiagnosticsCallback:I = 0x42

.field static final blacklist TRANSACTION_registerNetworkActivityListener:I = 0x47

.field static final greylist-max-o TRANSACTION_registerNetworkAgent:I = 0x29

.field static final blacklist TRANSACTION_registerNetworkProvider:I = 0x26

.field static final blacklist TRANSACTION_registerQosSocketCallback:I = 0x4a

.field static final blacklist TRANSACTION_registerQuicConnectionClosePayload:I = 0x5e

.field static final greylist-max-o TRANSACTION_releaseNetworkRequest:I = 0x2f

.field static final greylist-max-o TRANSACTION_releasePendingNetworkRequest:I = 0x2c

.field static final blacklist TRANSACTION_replaceFirewallChain:I = 0x57

.field static final greylist-max-o TRANSACTION_reportInetCondition:I = 0x1c

.field static final greylist-max-o TRANSACTION_reportNetworkConnectivity:I = 0x1d

.field static final greylist-max-o TRANSACTION_requestBandwidthUpdate:I = 0x25

.field static final greylist-max-o TRANSACTION_requestNetwork:I = 0x2a

.field static final greylist-max-o TRANSACTION_requestRouteToHostAddress:I = 0x15

.field static final blacklist TRANSACTION_setAcceptPartialConnectivity:I = 0x31

.field static final greylist-max-o TRANSACTION_setAcceptUnvalidated:I = 0x30

.field static final greylist-max-o TRANSACTION_setAirplaneMode:I = 0x24

.field static final greylist-max-o TRANSACTION_setAvoidUnvalidated:I = 0x32

.field static final blacklist TRANSACTION_setDataSaverEnabled:I = 0x52

.field static final blacklist TRANSACTION_setFirewallChainEnabled:I = 0x55

.field static final greylist-max-o TRANSACTION_setGlobalProxy:I = 0x1f

.field static final blacklist TRANSACTION_setLegacyLockdownVpnEnabled:I = 0x22

.field static final blacklist TRANSACTION_setOemNetworkPreference:I = 0x4c

.field static final blacklist TRANSACTION_setProfileNetworkPreferences:I = 0x4d

.field static final greylist-max-o TRANSACTION_setProvisioningNotificationVisible:I = 0x23

.field static final blacklist TRANSACTION_setRequireVpnForUids:I = 0x21

.field static final blacklist TRANSACTION_setTestAllowBadWifiUntil:I = 0x51

.field static final blacklist TRANSACTION_setTestLowTcpPollingTimerForKeepalive:I = 0x5a

.field static final blacklist TRANSACTION_setUidFirewallRule:I = 0x53

.field static final blacklist TRANSACTION_setVpnNetworkPreference:I = 0x59

.field static final blacklist TRANSACTION_shouldAvoidBadWifi:I = 0x35

.field static final blacklist TRANSACTION_simulateDataStall:I = 0x45

.field static final greylist-max-o TRANSACTION_startCaptivePortalApp:I = 0x33

.field static final blacklist TRANSACTION_startCaptivePortalAppInternal:I = 0x34

.field static final greylist-max-o TRANSACTION_startNattKeepalive:I = 0x3a

.field static final blacklist TRANSACTION_startNattKeepaliveWithFd:I = 0x3b

.field static final blacklist TRANSACTION_startOrGetTestNetworkService:I = 0x44

.field static final blacklist TRANSACTION_startTcpKeepalive:I = 0x3c

.field static final greylist-max-o TRANSACTION_stopKeepalive:I = 0x3d

.field static final blacklist TRANSACTION_systemReady:I = 0x46

.field static final blacklist TRANSACTION_unofferNetwork:I = 0x50

.field static final blacklist TRANSACTION_unregisterConnectivityDiagnosticsCallback:I = 0x43

.field static final blacklist TRANSACTION_unregisterNetworkActivityListener:I = 0x48

.field static final blacklist TRANSACTION_unregisterNetworkProvider:I = 0x27

.field static final blacklist TRANSACTION_unregisterQosCallback:I = 0x4b

.field static final blacklist TRANSACTION_unregisterQuicConnectionClosePayload:I = 0x5f


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 371
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 372
    const-string v0, "android.net.IConnectivityManager"

    invoke-virtual {p0, p0, v0}, Landroid/net/IConnectivityManager$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 373
    return-void
.end method

.method public static greylist asInterface(Landroid/os/IBinder;)Landroid/net/IConnectivityManager;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 380
    if-nez p0, :cond_4

    .line 381
    const/4 v0, 0x0

    return-object v0

    .line 383
    :cond_4
    const-string v0, "android.net.IConnectivityManager"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 384
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/net/IConnectivityManager;

    if-eqz v1, :cond_14

    .line 385
    move-object v1, v0

    check-cast v1, Landroid/net/IConnectivityManager;

    return-object v1

    .line 387
    :cond_14
    new-instance v1, Landroid/net/IConnectivityManager$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/net/IConnectivityManager$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 396
    packed-switch p0, :pswitch_data_126

    .line 784
    const/4 v0, 0x0

    return-object v0

    .line 780
    :pswitch_5
    const-string v0, "onOttCallStateChanged"

    return-object v0

    .line 776
    :pswitch_8
    const-string v0, "unregisterQuicConnectionClosePayload"

    return-object v0

    .line 772
    :pswitch_b
    const-string v0, "registerQuicConnectionClosePayload"

    return-object v0

    .line 768
    :pswitch_e
    const-string v0, "isConnectivityServiceFeatureEnabledForTesting"

    return-object v0

    .line 764
    :pswitch_11
    const-string v0, "getEnabledConnectivityManagerFeatures"

    return-object v0

    .line 760
    :pswitch_14
    const-string v0, "getRoutingCoordinatorService"

    return-object v0

    .line 756
    :pswitch_17
    const-string v0, "setTestLowTcpPollingTimerForKeepalive"

    return-object v0

    .line 752
    :pswitch_1a
    const-string v0, "setVpnNetworkPreference"

    return-object v0

    .line 748
    :pswitch_1d
    const-string v0, "getCompanionDeviceManagerProxyService"

    return-object v0

    .line 744
    :pswitch_20
    const-string v0, "replaceFirewallChain"

    return-object v0

    .line 740
    :pswitch_23
    const-string v0, "getFirewallChainEnabled"

    return-object v0

    .line 736
    :pswitch_26
    const-string v0, "setFirewallChainEnabled"

    return-object v0

    .line 732
    :pswitch_29
    const-string v0, "getUidFirewallRule"

    return-object v0

    .line 728
    :pswitch_2c
    const-string v0, "setUidFirewallRule"

    return-object v0

    .line 724
    :pswitch_2f
    const-string v0, "setDataSaverEnabled"

    return-object v0

    .line 720
    :pswitch_32
    const-string v0, "setTestAllowBadWifiUntil"

    return-object v0

    .line 716
    :pswitch_35
    const-string v0, "unofferNetwork"

    return-object v0

    .line 712
    :pswitch_38
    const-string v0, "offerNetwork"

    return-object v0

    .line 708
    :pswitch_3b
    const-string v0, "getRestrictBackgroundStatusByCaller"

    return-object v0

    .line 704
    :pswitch_3e
    const-string v0, "setProfileNetworkPreferences"

    return-object v0

    .line 700
    :pswitch_41
    const-string v0, "setOemNetworkPreference"

    return-object v0

    .line 696
    :pswitch_44
    const-string v0, "unregisterQosCallback"

    return-object v0

    .line 692
    :pswitch_47
    const-string v0, "registerQosSocketCallback"

    return-object v0

    .line 688
    :pswitch_4a
    const-string v0, "isDefaultNetworkActive"

    return-object v0

    .line 684
    :pswitch_4d
    const-string v0, "unregisterNetworkActivityListener"

    return-object v0

    .line 680
    :pswitch_50
    const-string v0, "registerNetworkActivityListener"

    return-object v0

    .line 676
    :pswitch_53
    const-string v0, "systemReady"

    return-object v0

    .line 672
    :pswitch_56
    const-string v0, "simulateDataStall"

    return-object v0

    .line 668
    :pswitch_59
    const-string v0, "startOrGetTestNetworkService"

    return-object v0

    .line 664
    :pswitch_5c
    const-string v0, "unregisterConnectivityDiagnosticsCallback"

    return-object v0

    .line 660
    :pswitch_5f
    const-string v0, "registerConnectivityDiagnosticsCallback"

    return-object v0

    .line 656
    :pswitch_62
    const-string v0, "getConnectionOwnerUid"

    return-object v0

    .line 652
    :pswitch_65
    const-string v0, "getNetworkWatchlistConfigHash"

    return-object v0

    .line 648
    :pswitch_68
    const-string v0, "getCaptivePortalServerUrl"

    return-object v0

    .line 644
    :pswitch_6b
    const-string v0, "getSupportedKeepalives"

    return-object v0

    .line 640
    :pswitch_6e
    const-string v0, "stopKeepalive"

    return-object v0

    .line 636
    :pswitch_71
    const-string v0, "startTcpKeepalive"

    return-object v0

    .line 632
    :pswitch_74
    const-string v0, "startNattKeepaliveWithFd"

    return-object v0

    .line 628
    :pswitch_77
    const-string v0, "startNattKeepalive"

    return-object v0

    .line 624
    :pswitch_7a
    const-string v0, "factoryReset"

    return-object v0

    .line 620
    :pswitch_7d
    const-string v0, "getRestoreDefaultNetworkDelay"

    return-object v0

    .line 616
    :pswitch_80
    const-string v0, "getDefaultRequest"

    return-object v0

    .line 612
    :pswitch_83
    const-string v0, "getMultipathPreference"

    return-object v0

    .line 608
    :pswitch_86
    const-string v0, "shouldAvoidBadWifi"

    return-object v0

    .line 604
    :pswitch_89
    const-string v0, "startCaptivePortalAppInternal"

    return-object v0

    .line 600
    :pswitch_8c
    const-string v0, "startCaptivePortalApp"

    return-object v0

    .line 596
    :pswitch_8f
    const-string v0, "setAvoidUnvalidated"

    return-object v0

    .line 592
    :pswitch_92
    const-string v0, "setAcceptPartialConnectivity"

    return-object v0

    .line 588
    :pswitch_95
    const-string v0, "setAcceptUnvalidated"

    return-object v0

    .line 584
    :pswitch_98
    const-string v0, "releaseNetworkRequest"

    return-object v0

    .line 580
    :pswitch_9b
    const-string v0, "pendingListenForNetwork"

    return-object v0

    .line 576
    :pswitch_9e
    const-string v0, "listenForNetwork"

    return-object v0

    .line 572
    :pswitch_a1
    const-string v0, "releasePendingNetworkRequest"

    return-object v0

    .line 568
    :pswitch_a4
    const-string v0, "pendingRequestForNetwork"

    return-object v0

    .line 564
    :pswitch_a7
    const-string v0, "requestNetwork"

    return-object v0

    .line 560
    :pswitch_aa
    const-string v0, "registerNetworkAgent"

    return-object v0

    .line 556
    :pswitch_ad
    const-string v0, "declareNetworkRequestUnfulfillable"

    return-object v0

    .line 552
    :pswitch_b0
    const-string v0, "unregisterNetworkProvider"

    return-object v0

    .line 548
    :pswitch_b3
    const-string v0, "registerNetworkProvider"

    return-object v0

    .line 544
    :pswitch_b6
    const-string v0, "requestBandwidthUpdate"

    return-object v0

    .line 540
    :pswitch_b9
    const-string v0, "setAirplaneMode"

    return-object v0

    .line 536
    :pswitch_bc
    const-string v0, "setProvisioningNotificationVisible"

    return-object v0

    .line 532
    :pswitch_bf
    const-string v0, "setLegacyLockdownVpnEnabled"

    return-object v0

    .line 528
    :pswitch_c2
    const-string v0, "setRequireVpnForUids"

    return-object v0

    .line 524
    :pswitch_c5
    const-string v0, "getProxyForNetwork"

    return-object v0

    .line 520
    :pswitch_c8
    const-string v0, "setGlobalProxy"

    return-object v0

    .line 516
    :pswitch_cb
    const-string v0, "getGlobalProxy"

    return-object v0

    .line 512
    :pswitch_ce
    const-string v0, "reportNetworkConnectivity"

    return-object v0

    .line 508
    :pswitch_d1
    const-string v0, "reportInetCondition"

    return-object v0

    .line 504
    :pswitch_d4
    const-string v0, "getTetherableWifiRegexs"

    return-object v0

    .line 500
    :pswitch_d7
    const-string v0, "getTetherableUsbRegexs"

    return-object v0

    .line 496
    :pswitch_da
    const-string v0, "getTetheringErroredIfaces"

    return-object v0

    .line 492
    :pswitch_dd
    const-string v0, "getTetheredIfaces"

    return-object v0

    .line 488
    :pswitch_e0
    const-string v0, "getTetherableIfaces"

    return-object v0

    .line 484
    :pswitch_e3
    const-string v0, "getLastTetherError"

    return-object v0

    .line 480
    :pswitch_e6
    const-string v0, "requestRouteToHostAddress"

    return-object v0

    .line 476
    :pswitch_e9
    const-string v0, "isActiveNetworkMetered"

    return-object v0

    .line 472
    :pswitch_ec
    const-string v0, "getAllNetworkStateSnapshots"

    return-object v0

    .line 468
    :pswitch_ef
    const-string v0, "getAllNetworkState"

    return-object v0

    .line 464
    :pswitch_f2
    const-string v0, "getRedactedNetworkCapabilitiesForPackage"

    return-object v0

    .line 460
    :pswitch_f5
    const-string v0, "getNetworkCapabilities"

    return-object v0

    .line 456
    :pswitch_f8
    const-string v0, "getRedactedLinkPropertiesForPackage"

    return-object v0

    .line 452
    :pswitch_fb
    const-string v0, "getLinkProperties"

    return-object v0

    .line 448
    :pswitch_fe
    const-string v0, "getLinkPropertiesForType"

    return-object v0

    .line 444
    :pswitch_101
    const-string v0, "getActiveLinkProperties"

    return-object v0

    .line 440
    :pswitch_104
    const-string v0, "isNetworkSupported"

    return-object v0

    .line 436
    :pswitch_107
    const-string v0, "getDefaultNetworkCapabilitiesForUser"

    return-object v0

    .line 432
    :pswitch_10a
    const-string v0, "getAllNetworks"

    return-object v0

    .line 428
    :pswitch_10d
    const-string v0, "getNetworkForType"

    return-object v0

    .line 424
    :pswitch_110
    const-string v0, "getAllNetworkInfo"

    return-object v0

    .line 420
    :pswitch_113
    const-string v0, "getNetworkInfoForUid"

    return-object v0

    .line 416
    :pswitch_116
    const-string v0, "getNetworkInfo"

    return-object v0

    .line 412
    :pswitch_119
    const-string v0, "getActiveNetworkInfoForUid"

    return-object v0

    .line 408
    :pswitch_11c
    const-string v0, "getActiveNetworkInfo"

    return-object v0

    .line 404
    :pswitch_11f
    const-string v0, "getActiveNetworkForUid"

    return-object v0

    .line 400
    :pswitch_122
    const-string v0, "getActiveNetwork"

    return-object v0

    nop

    :pswitch_data_126
    .packed-switch 0x1
        :pswitch_122
        :pswitch_11f
        :pswitch_11c
        :pswitch_119
        :pswitch_116
        :pswitch_113
        :pswitch_110
        :pswitch_10d
        :pswitch_10a
        :pswitch_107
        :pswitch_104
        :pswitch_101
        :pswitch_fe
        :pswitch_fb
        :pswitch_f8
        :pswitch_f5
        :pswitch_f2
        :pswitch_ef
        :pswitch_ec
        :pswitch_e9
        :pswitch_e6
        :pswitch_e3
        :pswitch_e0
        :pswitch_dd
        :pswitch_da
        :pswitch_d7
        :pswitch_d4
        :pswitch_d1
        :pswitch_ce
        :pswitch_cb
        :pswitch_c8
        :pswitch_c5
        :pswitch_c2
        :pswitch_bf
        :pswitch_bc
        :pswitch_b9
        :pswitch_b6
        :pswitch_b3
        :pswitch_b0
        :pswitch_ad
        :pswitch_aa
        :pswitch_a7
        :pswitch_a4
        :pswitch_a1
        :pswitch_9e
        :pswitch_9b
        :pswitch_98
        :pswitch_95
        :pswitch_92
        :pswitch_8f
        :pswitch_8c
        :pswitch_89
        :pswitch_86
        :pswitch_83
        :pswitch_80
        :pswitch_7d
        :pswitch_7a
        :pswitch_77
        :pswitch_74
        :pswitch_71
        :pswitch_6e
        :pswitch_6b
        :pswitch_68
        :pswitch_65
        :pswitch_62
        :pswitch_5f
        :pswitch_5c
        :pswitch_59
        :pswitch_56
        :pswitch_53
        :pswitch_50
        :pswitch_4d
        :pswitch_4a
        :pswitch_47
        :pswitch_44
        :pswitch_41
        :pswitch_3e
        :pswitch_3b
        :pswitch_38
        :pswitch_35
        :pswitch_32
        :pswitch_2f
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
        :pswitch_17
        :pswitch_14
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 391
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 3535
    const/16 v0, 0x5f

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 791
    invoke-static {p1}, Landroid/net/IConnectivityManager$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 22
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 795
    move-object/from16 v0, p0

    move/from16 v12, p1

    move-object/from16 v13, p2

    move-object/from16 v14, p3

    const-string v15, "android.net.IConnectivityManager"

    .line 796
    .local v15, "descriptor":Ljava/lang/String;
    const/4 v10, 0x1

    if-lt v12, v10, :cond_15

    const v1, 0xffffff

    if-gt v12, v1, :cond_15

    .line 797
    invoke-virtual {v13, v15}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 799
    :cond_15
    const v1, 0x5f4e5446

    if-ne v12, v1, :cond_1e

    .line 800
    invoke-virtual {v14, v15}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 801
    return v10

    .line 803
    :cond_1e
    packed-switch v12, :pswitch_data_808

    .line 1757
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 1748
    :pswitch_26
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1750
    .local v1, "_arg0":I
    invoke-virtual {v13}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 1751
    .local v2, "_arg1":Z
    invoke-virtual {v0, v1, v2}, Landroid/net/IConnectivityManager$Stub;->onOttCallStateChanged(IZ)V

    .line 1752
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1753
    move v11, v10

    goto/16 :goto_806

    .line 1741
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Z
    :pswitch_37
    sget-object v1, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/ParcelFileDescriptor;

    .line 1742
    .local v1, "_arg0":Landroid/os/ParcelFileDescriptor;
    invoke-virtual {v0, v1}, Landroid/net/IConnectivityManager$Stub;->unregisterQuicConnectionClosePayload(Landroid/os/ParcelFileDescriptor;)V

    .line 1743
    move v11, v10

    goto/16 :goto_806

    .line 1732
    .end local v1    # "_arg0":Landroid/os/ParcelFileDescriptor;
    :pswitch_45
    sget-object v1, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/ParcelFileDescriptor;

    .line 1734
    .restart local v1    # "_arg0":Landroid/os/ParcelFileDescriptor;
    invoke-virtual {v13}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    .line 1735
    .local v2, "_arg1":[B
    invoke-virtual {v0, v1, v2}, Landroid/net/IConnectivityManager$Stub;->registerQuicConnectionClosePayload(Landroid/os/ParcelFileDescriptor;[B)V

    .line 1736
    move v11, v10

    goto/16 :goto_806

    .line 1723
    .end local v1    # "_arg0":Landroid/os/ParcelFileDescriptor;
    .end local v2    # "_arg1":[B
    :pswitch_57
    invoke-virtual {v13}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 1724
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {v0, v1}, Landroid/net/IConnectivityManager$Stub;->isConnectivityServiceFeatureEnabledForTesting(Ljava/lang/String;)Z

    move-result v2

    .line 1725
    .local v2, "_result":Z
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1726
    invoke-virtual {v14, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1727
    move v11, v10

    goto/16 :goto_806

    .line 1715
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_result":Z
    :pswitch_68
    invoke-virtual {v0}, Landroid/net/IConnectivityManager$Stub;->getEnabledConnectivityManagerFeatures()J

    move-result-wide v1

    .line 1716
    .local v1, "_result":J
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1717
    invoke-virtual {v14, v1, v2}, Landroid/os/Parcel;->writeLong(J)V

    .line 1718
    move v11, v10

    goto/16 :goto_806

    .line 1708
    .end local v1    # "_result":J
    :pswitch_75
    invoke-virtual {v0}, Landroid/net/IConnectivityManager$Stub;->getRoutingCoordinatorService()Landroid/os/IBinder;

    move-result-object v1

    .line 1709
    .local v1, "_result":Landroid/os/IBinder;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1710
    invoke-virtual {v14, v1}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 1711
    move v11, v10

    goto/16 :goto_806

    .line 1701
    .end local v1    # "_result":Landroid/os/IBinder;
    :pswitch_82
    invoke-virtual {v13}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    .line 1702
    .local v1, "_arg0":J
    invoke-virtual {v0, v1, v2}, Landroid/net/IConnectivityManager$Stub;->setTestLowTcpPollingTimerForKeepalive(J)V

    .line 1703
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1704
    move v11, v10

    goto/16 :goto_806

    .line 1691
    .end local v1    # "_arg0":J
    :pswitch_8f
    invoke-virtual {v13}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 1693
    .local v1, "_arg0":Ljava/lang/String;
    sget-object v2, Landroid/net/UidRange;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/net/UidRange;

    .line 1694
    .local v2, "_arg1":[Landroid/net/UidRange;
    invoke-virtual {v0, v1, v2}, Landroid/net/IConnectivityManager$Stub;->setVpnNetworkPreference(Ljava/lang/String;[Landroid/net/UidRange;)V

    .line 1695
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1696
    move v11, v10

    goto/16 :goto_806

    .line 1683
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":[Landroid/net/UidRange;
    :pswitch_a4
    invoke-virtual {v0}, Landroid/net/IConnectivityManager$Stub;->getCompanionDeviceManagerProxyService()Landroid/os/IBinder;

    move-result-object v1

    .line 1684
    .local v1, "_result":Landroid/os/IBinder;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1685
    invoke-virtual {v14, v1}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 1686
    move v11, v10

    goto/16 :goto_806

    .line 1674
    .end local v1    # "_result":Landroid/os/IBinder;
    :pswitch_b1
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1676
    .local v1, "_arg0":I
    invoke-virtual {v13}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v2

    .line 1677
    .local v2, "_arg1":[I
    invoke-virtual {v0, v1, v2}, Landroid/net/IConnectivityManager$Stub;->replaceFirewallChain(I[I)V

    .line 1678
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1679
    move v11, v10

    goto/16 :goto_806

    .line 1665
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":[I
    :pswitch_c2
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1666
    .restart local v1    # "_arg0":I
    invoke-virtual {v0, v1}, Landroid/net/IConnectivityManager$Stub;->getFirewallChainEnabled(I)Z

    move-result v2

    .line 1667
    .local v2, "_result":Z
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1668
    invoke-virtual {v14, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1669
    move v11, v10

    goto/16 :goto_806

    .line 1655
    .end local v1    # "_arg0":I
    .end local v2    # "_result":Z
    :pswitch_d3
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1657
    .restart local v1    # "_arg0":I
    invoke-virtual {v13}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 1658
    .local v2, "_arg1":Z
    invoke-virtual {v0, v1, v2}, Landroid/net/IConnectivityManager$Stub;->setFirewallChainEnabled(IZ)V

    .line 1659
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1660
    move v11, v10

    goto/16 :goto_806

    .line 1644
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Z
    :pswitch_e4
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1646
    .restart local v1    # "_arg0":I
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 1647
    .local v2, "_arg1":I
    invoke-virtual {v0, v1, v2}, Landroid/net/IConnectivityManager$Stub;->getUidFirewallRule(II)I

    move-result v3

    .line 1648
    .local v3, "_result":I
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1649
    invoke-virtual {v14, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1650
    move v11, v10

    goto/16 :goto_806

    .line 1632
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    .end local v3    # "_result":I
    :pswitch_f9
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1634
    .restart local v1    # "_arg0":I
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 1636
    .restart local v2    # "_arg1":I
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 1637
    .local v3, "_arg2":I
    invoke-virtual {v0, v1, v2, v3}, Landroid/net/IConnectivityManager$Stub;->setUidFirewallRule(III)V

    .line 1638
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1639
    move v11, v10

    goto/16 :goto_806

    .line 1624
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":I
    :pswitch_10e
    invoke-virtual {v13}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 1625
    .local v1, "_arg0":Z
    invoke-virtual {v0, v1}, Landroid/net/IConnectivityManager$Stub;->setDataSaverEnabled(Z)V

    .line 1626
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1627
    move v11, v10

    goto/16 :goto_806

    .line 1616
    .end local v1    # "_arg0":Z
    :pswitch_11b
    invoke-virtual {v13}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    .line 1617
    .local v1, "_arg0":J
    invoke-virtual {v0, v1, v2}, Landroid/net/IConnectivityManager$Stub;->setTestAllowBadWifiUntil(J)V

    .line 1618
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1619
    move v11, v10

    goto/16 :goto_806

    .line 1608
    .end local v1    # "_arg0":J
    :pswitch_128
    invoke-virtual {v13}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/connectivity/android/net/INetworkOfferCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/android/net/INetworkOfferCallback;

    move-result-object v1

    .line 1609
    .local v1, "_arg0":Landroid/net/connectivity/android/net/INetworkOfferCallback;
    invoke-virtual {v0, v1}, Landroid/net/IConnectivityManager$Stub;->unofferNetwork(Landroid/net/connectivity/android/net/INetworkOfferCallback;)V

    .line 1610
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1611
    move v11, v10

    goto/16 :goto_806

    .line 1594
    .end local v1    # "_arg0":Landroid/net/connectivity/android/net/INetworkOfferCallback;
    :pswitch_139
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1596
    .local v1, "_arg0":I
    sget-object v2, Landroid/net/NetworkScore;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/NetworkScore;

    .line 1598
    .local v2, "_arg1":Landroid/net/NetworkScore;
    sget-object v3, Landroid/net/NetworkCapabilities;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/NetworkCapabilities;

    .line 1600
    .local v3, "_arg2":Landroid/net/NetworkCapabilities;
    invoke-virtual {v13}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/net/connectivity/android/net/INetworkOfferCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/android/net/INetworkOfferCallback;

    move-result-object v4

    .line 1601
    .local v4, "_arg3":Landroid/net/connectivity/android/net/INetworkOfferCallback;
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/net/IConnectivityManager$Stub;->offerNetwork(ILandroid/net/NetworkScore;Landroid/net/NetworkCapabilities;Landroid/net/connectivity/android/net/INetworkOfferCallback;)V

    .line 1602
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1603
    move v11, v10

    goto/16 :goto_806

    .line 1586
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Landroid/net/NetworkScore;
    .end local v3    # "_arg2":Landroid/net/NetworkCapabilities;
    .end local v4    # "_arg3":Landroid/net/connectivity/android/net/INetworkOfferCallback;
    :pswitch_15e
    invoke-virtual {v0}, Landroid/net/IConnectivityManager$Stub;->getRestrictBackgroundStatusByCaller()I

    move-result v1

    .line 1587
    .local v1, "_result":I
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1588
    invoke-virtual {v14, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1589
    move v11, v10

    goto/16 :goto_806

    .line 1575
    .end local v1    # "_result":I
    :pswitch_16b
    sget-object v1, Landroid/os/UserHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/UserHandle;

    .line 1577
    .local v1, "_arg0":Landroid/os/UserHandle;
    sget-object v2, Landroid/net/ProfileNetworkPreference;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v2}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v2

    .line 1579
    .local v2, "_arg1":Ljava/util/List;, "Ljava/util/List<Landroid/net/ProfileNetworkPreference;>;"
    invoke-virtual {v13}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/net/connectivity/android/net/IOnCompleteListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/android/net/IOnCompleteListener;

    move-result-object v3

    .line 1580
    .local v3, "_arg2":Landroid/net/connectivity/android/net/IOnCompleteListener;
    invoke-virtual {v0, v1, v2, v3}, Landroid/net/IConnectivityManager$Stub;->setProfileNetworkPreferences(Landroid/os/UserHandle;Ljava/util/List;Landroid/net/connectivity/android/net/IOnCompleteListener;)V

    .line 1581
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1582
    move v11, v10

    goto/16 :goto_806

    .line 1565
    .end local v1    # "_arg0":Landroid/os/UserHandle;
    .end local v2    # "_arg1":Ljava/util/List;, "Ljava/util/List<Landroid/net/ProfileNetworkPreference;>;"
    .end local v3    # "_arg2":Landroid/net/connectivity/android/net/IOnCompleteListener;
    :pswitch_18a
    sget-object v1, Landroid/net/OemNetworkPreferences;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/OemNetworkPreferences;

    .line 1567
    .local v1, "_arg0":Landroid/net/OemNetworkPreferences;
    invoke-virtual {v13}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/net/connectivity/android/net/IOnCompleteListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/android/net/IOnCompleteListener;

    move-result-object v2

    .line 1568
    .local v2, "_arg1":Landroid/net/connectivity/android/net/IOnCompleteListener;
    invoke-virtual {v0, v1, v2}, Landroid/net/IConnectivityManager$Stub;->setOemNetworkPreference(Landroid/net/OemNetworkPreferences;Landroid/net/connectivity/android/net/IOnCompleteListener;)V

    .line 1569
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1570
    move v11, v10

    goto/16 :goto_806

    .line 1557
    .end local v1    # "_arg0":Landroid/net/OemNetworkPreferences;
    .end local v2    # "_arg1":Landroid/net/connectivity/android/net/IOnCompleteListener;
    :pswitch_1a3
    invoke-virtual {v13}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/connectivity/android/net/IQosCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/android/net/IQosCallback;

    move-result-object v1

    .line 1558
    .local v1, "_arg0":Landroid/net/connectivity/android/net/IQosCallback;
    invoke-virtual {v0, v1}, Landroid/net/IConnectivityManager$Stub;->unregisterQosCallback(Landroid/net/connectivity/android/net/IQosCallback;)V

    .line 1559
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1560
    move v11, v10

    goto/16 :goto_806

    .line 1547
    .end local v1    # "_arg0":Landroid/net/connectivity/android/net/IQosCallback;
    :pswitch_1b4
    sget-object v1, Landroid/net/QosSocketInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/QosSocketInfo;

    .line 1549
    .local v1, "_arg0":Landroid/net/QosSocketInfo;
    invoke-virtual {v13}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/net/connectivity/android/net/IQosCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/android/net/IQosCallback;

    move-result-object v2

    .line 1550
    .local v2, "_arg1":Landroid/net/connectivity/android/net/IQosCallback;
    invoke-virtual {v0, v1, v2}, Landroid/net/IConnectivityManager$Stub;->registerQosSocketCallback(Landroid/net/QosSocketInfo;Landroid/net/connectivity/android/net/IQosCallback;)V

    .line 1551
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1552
    move v11, v10

    goto/16 :goto_806

    .line 1539
    .end local v1    # "_arg0":Landroid/net/QosSocketInfo;
    .end local v2    # "_arg1":Landroid/net/connectivity/android/net/IQosCallback;
    :pswitch_1cd
    invoke-virtual {v0}, Landroid/net/IConnectivityManager$Stub;->isDefaultNetworkActive()Z

    move-result v1

    .line 1540
    .local v1, "_result":Z
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1541
    invoke-virtual {v14, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1542
    move v11, v10

    goto/16 :goto_806

    .line 1532
    .end local v1    # "_result":Z
    :pswitch_1da
    invoke-virtual {v13}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/connectivity/android/net/INetworkActivityListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/android/net/INetworkActivityListener;

    move-result-object v1

    .line 1533
    .local v1, "_arg0":Landroid/net/connectivity/android/net/INetworkActivityListener;
    invoke-virtual {v0, v1}, Landroid/net/IConnectivityManager$Stub;->unregisterNetworkActivityListener(Landroid/net/connectivity/android/net/INetworkActivityListener;)V

    .line 1534
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1535
    move v11, v10

    goto/16 :goto_806

    .line 1524
    .end local v1    # "_arg0":Landroid/net/connectivity/android/net/INetworkActivityListener;
    :pswitch_1eb
    invoke-virtual {v13}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/connectivity/android/net/INetworkActivityListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/android/net/INetworkActivityListener;

    move-result-object v1

    .line 1525
    .restart local v1    # "_arg0":Landroid/net/connectivity/android/net/INetworkActivityListener;
    invoke-virtual {v0, v1}, Landroid/net/IConnectivityManager$Stub;->registerNetworkActivityListener(Landroid/net/connectivity/android/net/INetworkActivityListener;)V

    .line 1526
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1527
    move v11, v10

    goto/16 :goto_806

    .line 1517
    .end local v1    # "_arg0":Landroid/net/connectivity/android/net/INetworkActivityListener;
    :pswitch_1fc
    invoke-virtual {v0}, Landroid/net/IConnectivityManager$Stub;->systemReady()V

    .line 1518
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1519
    move v11, v10

    goto/16 :goto_806

    .line 1504
    :pswitch_205
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1506
    .local v1, "_arg0":I
    invoke-virtual {v13}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    .line 1508
    .local v2, "_arg1":J
    sget-object v4, Landroid/net/Network;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/Network;

    .line 1510
    .local v4, "_arg2":Landroid/net/Network;
    sget-object v5, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v5}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/PersistableBundle;

    .line 1511
    .local v5, "_arg3":Landroid/os/PersistableBundle;
    invoke-virtual/range {v0 .. v5}, Landroid/net/IConnectivityManager$Stub;->simulateDataStall(IJLandroid/net/Network;Landroid/os/PersistableBundle;)V

    .line 1512
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1513
    move v11, v10

    goto/16 :goto_806

    .line 1496
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":J
    .end local v4    # "_arg2":Landroid/net/Network;
    .end local v5    # "_arg3":Landroid/os/PersistableBundle;
    :pswitch_226
    invoke-virtual {v0}, Landroid/net/IConnectivityManager$Stub;->startOrGetTestNetworkService()Landroid/os/IBinder;

    move-result-object v1

    .line 1497
    .local v1, "_result":Landroid/os/IBinder;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1498
    invoke-virtual {v14, v1}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 1499
    move v11, v10

    goto/16 :goto_806

    .line 1489
    .end local v1    # "_result":Landroid/os/IBinder;
    :pswitch_233
    invoke-virtual {v13}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/IConnectivityDiagnosticsCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/IConnectivityDiagnosticsCallback;

    move-result-object v1

    .line 1490
    .local v1, "_arg0":Landroid/net/IConnectivityDiagnosticsCallback;
    invoke-virtual {v0, v1}, Landroid/net/IConnectivityManager$Stub;->unregisterConnectivityDiagnosticsCallback(Landroid/net/IConnectivityDiagnosticsCallback;)V

    .line 1491
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1492
    move v11, v10

    goto/16 :goto_806

    .line 1477
    .end local v1    # "_arg0":Landroid/net/IConnectivityDiagnosticsCallback;
    :pswitch_244
    invoke-virtual {v13}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/IConnectivityDiagnosticsCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/IConnectivityDiagnosticsCallback;

    move-result-object v1

    .line 1479
    .restart local v1    # "_arg0":Landroid/net/IConnectivityDiagnosticsCallback;
    sget-object v2, Landroid/net/NetworkRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/NetworkRequest;

    .line 1481
    .local v2, "_arg1":Landroid/net/NetworkRequest;
    invoke-virtual {v13}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 1482
    .local v3, "_arg2":Ljava/lang/String;
    invoke-virtual {v0, v1, v2, v3}, Landroid/net/IConnectivityManager$Stub;->registerConnectivityDiagnosticsCallback(Landroid/net/IConnectivityDiagnosticsCallback;Landroid/net/NetworkRequest;Ljava/lang/String;)V

    .line 1483
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1484
    move v11, v10

    goto/16 :goto_806

    .line 1468
    .end local v1    # "_arg0":Landroid/net/IConnectivityDiagnosticsCallback;
    .end local v2    # "_arg1":Landroid/net/NetworkRequest;
    .end local v3    # "_arg2":Ljava/lang/String;
    :pswitch_261
    sget-object v1, Landroid/net/connectivity/android/net/ConnectionInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/android/net/ConnectionInfo;

    .line 1469
    .local v1, "_arg0":Landroid/net/connectivity/android/net/ConnectionInfo;
    invoke-virtual {v0, v1}, Landroid/net/IConnectivityManager$Stub;->getConnectionOwnerUid(Landroid/net/connectivity/android/net/ConnectionInfo;)I

    move-result v2

    .line 1470
    .local v2, "_result":I
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1471
    invoke-virtual {v14, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1472
    move v11, v10

    goto/16 :goto_806

    .line 1460
    .end local v1    # "_arg0":Landroid/net/connectivity/android/net/ConnectionInfo;
    .end local v2    # "_result":I
    :pswitch_276
    invoke-virtual {v0}, Landroid/net/IConnectivityManager$Stub;->getNetworkWatchlistConfigHash()[B

    move-result-object v1

    .line 1461
    .local v1, "_result":[B
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1462
    invoke-virtual {v14, v1}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 1463
    move v11, v10

    goto/16 :goto_806

    .line 1453
    .end local v1    # "_result":[B
    :pswitch_283
    invoke-virtual {v0}, Landroid/net/IConnectivityManager$Stub;->getCaptivePortalServerUrl()Ljava/lang/String;

    move-result-object v1

    .line 1454
    .local v1, "_result":Ljava/lang/String;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1455
    invoke-virtual {v14, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1456
    move v11, v10

    goto/16 :goto_806

    .line 1446
    .end local v1    # "_result":Ljava/lang/String;
    :pswitch_290
    invoke-virtual {v0}, Landroid/net/IConnectivityManager$Stub;->getSupportedKeepalives()[I

    move-result-object v1

    .line 1447
    .local v1, "_result":[I
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1448
    invoke-virtual {v14, v1}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 1449
    move v11, v10

    goto/16 :goto_806

    .line 1439
    .end local v1    # "_result":[I
    :pswitch_29d
    invoke-virtual {v13}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/connectivity/android/net/ISocketKeepaliveCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    move-result-object v1

    .line 1440
    .local v1, "_arg0":Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;
    invoke-virtual {v0, v1}, Landroid/net/IConnectivityManager$Stub;->stopKeepalive(Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;)V

    .line 1441
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1442
    move v11, v10

    goto/16 :goto_806

    .line 1425
    .end local v1    # "_arg0":Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;
    :pswitch_2ae
    sget-object v1, Landroid/net/Network;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Network;

    .line 1427
    .local v1, "_arg0":Landroid/net/Network;
    sget-object v2, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/ParcelFileDescriptor;

    .line 1429
    .local v2, "_arg1":Landroid/os/ParcelFileDescriptor;
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 1431
    .local v3, "_arg2":I
    invoke-virtual {v13}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/net/connectivity/android/net/ISocketKeepaliveCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    move-result-object v4

    .line 1432
    .local v4, "_arg3":Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/net/IConnectivityManager$Stub;->startTcpKeepalive(Landroid/net/Network;Landroid/os/ParcelFileDescriptor;ILandroid/net/connectivity/android/net/ISocketKeepaliveCallback;)V

    .line 1433
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1434
    move v11, v10

    goto/16 :goto_806

    .line 1401
    .end local v1    # "_arg0":Landroid/net/Network;
    .end local v2    # "_arg1":Landroid/os/ParcelFileDescriptor;
    .end local v3    # "_arg2":I
    .end local v4    # "_arg3":Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;
    :pswitch_2d3
    sget-object v1, Landroid/net/Network;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Network;

    .line 1403
    .restart local v1    # "_arg0":Landroid/net/Network;
    sget-object v2, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/ParcelFileDescriptor;

    .line 1405
    .restart local v2    # "_arg1":Landroid/os/ParcelFileDescriptor;
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 1407
    .restart local v3    # "_arg2":I
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 1409
    .local v4, "_arg3":I
    invoke-virtual {v13}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v5

    invoke-static {v5}, Landroid/net/connectivity/android/net/ISocketKeepaliveCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    move-result-object v5

    .line 1411
    .local v5, "_arg4":Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;
    invoke-virtual {v13}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v6

    .line 1413
    .local v6, "_arg5":Ljava/lang/String;
    invoke-virtual {v13}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v7

    .line 1415
    .local v7, "_arg6":Ljava/lang/String;
    invoke-virtual {v13}, Landroid/os/Parcel;->readBoolean()Z

    move-result v8

    .line 1417
    .local v8, "_arg7":Z
    sget-object v9, Landroid/net/Network;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v9}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/net/Network;

    .line 1418
    .local v9, "_arg8":Landroid/net/Network;
    invoke-virtual/range {v0 .. v9}, Landroid/net/IConnectivityManager$Stub;->startNattKeepaliveWithFd(Landroid/net/Network;Landroid/os/ParcelFileDescriptor;IILandroid/net/connectivity/android/net/ISocketKeepaliveCallback;Ljava/lang/String;Ljava/lang/String;ZLandroid/net/Network;)V

    .line 1419
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1420
    move-object/from16 v0, p0

    move v11, v10

    goto/16 :goto_806

    .line 1383
    .end local v1    # "_arg0":Landroid/net/Network;
    .end local v2    # "_arg1":Landroid/os/ParcelFileDescriptor;
    .end local v3    # "_arg2":I
    .end local v4    # "_arg3":I
    .end local v5    # "_arg4":Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;
    .end local v6    # "_arg5":Ljava/lang/String;
    .end local v7    # "_arg6":Ljava/lang/String;
    .end local v8    # "_arg7":Z
    .end local v9    # "_arg8":Landroid/net/Network;
    :pswitch_312
    sget-object v0, Landroid/net/Network;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/net/Network;

    .line 1385
    .restart local v1    # "_arg0":Landroid/net/Network;
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 1387
    .local v2, "_arg1":I
    invoke-virtual {v13}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/android/net/ISocketKeepaliveCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    move-result-object v3

    .line 1389
    .local v3, "_arg2":Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;
    invoke-virtual {v13}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 1391
    .local v4, "_arg3":Ljava/lang/String;
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 1393
    .local v5, "_arg4":I
    invoke-virtual {v13}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v6

    .line 1394
    .restart local v6    # "_arg5":Ljava/lang/String;
    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Landroid/net/IConnectivityManager$Stub;->startNattKeepalive(Landroid/net/Network;ILandroid/net/connectivity/android/net/ISocketKeepaliveCallback;Ljava/lang/String;ILjava/lang/String;)V

    .line 1395
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1396
    move v11, v10

    goto/16 :goto_806

    .line 1376
    .end local v1    # "_arg0":Landroid/net/Network;
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;
    .end local v4    # "_arg3":Ljava/lang/String;
    .end local v5    # "_arg4":I
    .end local v6    # "_arg5":Ljava/lang/String;
    :pswitch_33e
    invoke-virtual {v0}, Landroid/net/IConnectivityManager$Stub;->factoryReset()V

    .line 1377
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1378
    move v11, v10

    goto/16 :goto_806

    .line 1368
    :pswitch_347
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1369
    .local v1, "_arg0":I
    invoke-virtual {v0, v1}, Landroid/net/IConnectivityManager$Stub;->getRestoreDefaultNetworkDelay(I)I

    move-result v2

    .line 1370
    .local v2, "_result":I
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1371
    invoke-virtual {v14, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1372
    move v11, v10

    goto/16 :goto_806

    .line 1360
    .end local v1    # "_arg0":I
    .end local v2    # "_result":I
    :pswitch_358
    invoke-virtual {v0}, Landroid/net/IConnectivityManager$Stub;->getDefaultRequest()Landroid/net/NetworkRequest;

    move-result-object v1

    .line 1361
    .local v1, "_result":Landroid/net/NetworkRequest;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1362
    invoke-virtual {v14, v1, v10}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1363
    move v11, v10

    goto/16 :goto_806

    .line 1352
    .end local v1    # "_result":Landroid/net/NetworkRequest;
    :pswitch_365
    sget-object v1, Landroid/net/Network;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Network;

    .line 1353
    .local v1, "_arg0":Landroid/net/Network;
    invoke-virtual {v0, v1}, Landroid/net/IConnectivityManager$Stub;->getMultipathPreference(Landroid/net/Network;)I

    move-result v2

    .line 1354
    .restart local v2    # "_result":I
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1355
    invoke-virtual {v14, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1356
    move v11, v10

    goto/16 :goto_806

    .line 1344
    .end local v1    # "_arg0":Landroid/net/Network;
    .end local v2    # "_result":I
    :pswitch_37a
    invoke-virtual {v0}, Landroid/net/IConnectivityManager$Stub;->shouldAvoidBadWifi()Z

    move-result v1

    .line 1345
    .local v1, "_result":Z
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1346
    invoke-virtual {v14, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1347
    move v11, v10

    goto/16 :goto_806

    .line 1335
    .end local v1    # "_result":Z
    :pswitch_387
    sget-object v1, Landroid/net/Network;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Network;

    .line 1337
    .local v1, "_arg0":Landroid/net/Network;
    sget-object v2, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Bundle;

    .line 1338
    .local v2, "_arg1":Landroid/os/Bundle;
    invoke-virtual {v0, v1, v2}, Landroid/net/IConnectivityManager$Stub;->startCaptivePortalAppInternal(Landroid/net/Network;Landroid/os/Bundle;)V

    .line 1339
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1340
    move v11, v10

    goto/16 :goto_806

    .line 1327
    .end local v1    # "_arg0":Landroid/net/Network;
    .end local v2    # "_arg1":Landroid/os/Bundle;
    :pswitch_3a0
    sget-object v1, Landroid/net/Network;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Network;

    .line 1328
    .restart local v1    # "_arg0":Landroid/net/Network;
    invoke-virtual {v0, v1}, Landroid/net/IConnectivityManager$Stub;->startCaptivePortalApp(Landroid/net/Network;)V

    .line 1329
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1330
    move v11, v10

    goto/16 :goto_806

    .line 1319
    .end local v1    # "_arg0":Landroid/net/Network;
    :pswitch_3b1
    sget-object v1, Landroid/net/Network;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Network;

    .line 1320
    .restart local v1    # "_arg0":Landroid/net/Network;
    invoke-virtual {v0, v1}, Landroid/net/IConnectivityManager$Stub;->setAvoidUnvalidated(Landroid/net/Network;)V

    .line 1321
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1322
    move v11, v10

    goto/16 :goto_806

    .line 1307
    .end local v1    # "_arg0":Landroid/net/Network;
    :pswitch_3c2
    sget-object v1, Landroid/net/Network;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Network;

    .line 1309
    .restart local v1    # "_arg0":Landroid/net/Network;
    invoke-virtual {v13}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 1311
    .local v2, "_arg1":Z
    invoke-virtual {v13}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    .line 1312
    .local v3, "_arg2":Z
    invoke-virtual {v0, v1, v2, v3}, Landroid/net/IConnectivityManager$Stub;->setAcceptPartialConnectivity(Landroid/net/Network;ZZ)V

    .line 1313
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1314
    move v11, v10

    goto/16 :goto_806

    .line 1295
    .end local v1    # "_arg0":Landroid/net/Network;
    .end local v2    # "_arg1":Z
    .end local v3    # "_arg2":Z
    :pswitch_3db
    sget-object v1, Landroid/net/Network;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Network;

    .line 1297
    .restart local v1    # "_arg0":Landroid/net/Network;
    invoke-virtual {v13}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 1299
    .restart local v2    # "_arg1":Z
    invoke-virtual {v13}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    .line 1300
    .restart local v3    # "_arg2":Z
    invoke-virtual {v0, v1, v2, v3}, Landroid/net/IConnectivityManager$Stub;->setAcceptUnvalidated(Landroid/net/Network;ZZ)V

    .line 1301
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1302
    move v11, v10

    goto/16 :goto_806

    .line 1287
    .end local v1    # "_arg0":Landroid/net/Network;
    .end local v2    # "_arg1":Z
    .end local v3    # "_arg2":Z
    :pswitch_3f4
    sget-object v1, Landroid/net/NetworkRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/NetworkRequest;

    .line 1288
    .local v1, "_arg0":Landroid/net/NetworkRequest;
    invoke-virtual {v0, v1}, Landroid/net/IConnectivityManager$Stub;->releaseNetworkRequest(Landroid/net/NetworkRequest;)V

    .line 1289
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1290
    move v11, v10

    goto/16 :goto_806

    .line 1273
    .end local v1    # "_arg0":Landroid/net/NetworkRequest;
    :pswitch_405
    sget-object v1, Landroid/net/NetworkCapabilities;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/NetworkCapabilities;

    .line 1275
    .local v1, "_arg0":Landroid/net/NetworkCapabilities;
    sget-object v2, Landroid/app/PendingIntent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/PendingIntent;

    .line 1277
    .local v2, "_arg1":Landroid/app/PendingIntent;
    invoke-virtual {v13}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 1279
    .local v3, "_arg2":Ljava/lang/String;
    invoke-virtual {v13}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 1280
    .restart local v4    # "_arg3":Ljava/lang/String;
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/net/IConnectivityManager$Stub;->pendingListenForNetwork(Landroid/net/NetworkCapabilities;Landroid/app/PendingIntent;Ljava/lang/String;Ljava/lang/String;)V

    .line 1281
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1282
    move v11, v10

    goto/16 :goto_806

    .line 1252
    .end local v1    # "_arg0":Landroid/net/NetworkCapabilities;
    .end local v2    # "_arg1":Landroid/app/PendingIntent;
    .end local v3    # "_arg2":Ljava/lang/String;
    .end local v4    # "_arg3":Ljava/lang/String;
    :pswitch_426
    sget-object v1, Landroid/net/NetworkCapabilities;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/NetworkCapabilities;

    .line 1254
    .restart local v1    # "_arg0":Landroid/net/NetworkCapabilities;
    sget-object v2, Landroid/os/Messenger;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Messenger;

    .line 1256
    .local v2, "_arg1":Landroid/os/Messenger;
    invoke-virtual {v13}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    .line 1258
    .local v3, "_arg2":Landroid/os/IBinder;
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 1260
    .local v4, "_arg3":I
    invoke-virtual {v13}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v5

    .line 1262
    .local v5, "_arg4":Ljava/lang/String;
    invoke-virtual {v13}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v6

    .line 1264
    .restart local v6    # "_arg5":Ljava/lang/String;
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 1265
    .local v7, "_arg6":I
    invoke-virtual/range {v0 .. v7}, Landroid/net/IConnectivityManager$Stub;->listenForNetwork(Landroid/net/NetworkCapabilities;Landroid/os/Messenger;Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;I)Landroid/net/NetworkRequest;

    move-result-object v8

    .line 1266
    .local v8, "_result":Landroid/net/NetworkRequest;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1267
    invoke-virtual {v14, v8, v10}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1268
    move v11, v10

    goto/16 :goto_806

    .line 1244
    .end local v1    # "_arg0":Landroid/net/NetworkCapabilities;
    .end local v2    # "_arg1":Landroid/os/Messenger;
    .end local v3    # "_arg2":Landroid/os/IBinder;
    .end local v4    # "_arg3":I
    .end local v5    # "_arg4":Ljava/lang/String;
    .end local v6    # "_arg5":Ljava/lang/String;
    .end local v7    # "_arg6":I
    .end local v8    # "_result":Landroid/net/NetworkRequest;
    :pswitch_457
    sget-object v1, Landroid/app/PendingIntent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/PendingIntent;

    .line 1245
    .local v1, "_arg0":Landroid/app/PendingIntent;
    invoke-virtual {v0, v1}, Landroid/net/IConnectivityManager$Stub;->releasePendingNetworkRequest(Landroid/app/PendingIntent;)V

    .line 1246
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1247
    move v11, v10

    goto/16 :goto_806

    .line 1229
    .end local v1    # "_arg0":Landroid/app/PendingIntent;
    :pswitch_468
    sget-object v1, Landroid/net/NetworkCapabilities;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/NetworkCapabilities;

    .line 1231
    .local v1, "_arg0":Landroid/net/NetworkCapabilities;
    sget-object v2, Landroid/app/PendingIntent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/PendingIntent;

    .line 1233
    .local v2, "_arg1":Landroid/app/PendingIntent;
    invoke-virtual {v13}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 1235
    .local v3, "_arg2":Ljava/lang/String;
    invoke-virtual {v13}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 1236
    .local v4, "_arg3":Ljava/lang/String;
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/net/IConnectivityManager$Stub;->pendingRequestForNetwork(Landroid/net/NetworkCapabilities;Landroid/app/PendingIntent;Ljava/lang/String;Ljava/lang/String;)Landroid/net/NetworkRequest;

    move-result-object v5

    .line 1237
    .local v5, "_result":Landroid/net/NetworkRequest;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1238
    invoke-virtual {v14, v5, v10}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1239
    move v11, v10

    goto/16 :goto_806

    .line 1200
    .end local v1    # "_arg0":Landroid/net/NetworkCapabilities;
    .end local v2    # "_arg1":Landroid/app/PendingIntent;
    .end local v3    # "_arg2":Ljava/lang/String;
    .end local v4    # "_arg3":Ljava/lang/String;
    .end local v5    # "_result":Landroid/net/NetworkRequest;
    :pswitch_48d
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1202
    .local v1, "_arg0":I
    sget-object v2, Landroid/net/NetworkCapabilities;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/NetworkCapabilities;

    .line 1204
    .local v2, "_arg1":Landroid/net/NetworkCapabilities;
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 1206
    .local v3, "_arg2":I
    sget-object v4, Landroid/os/Messenger;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Messenger;

    .line 1208
    .local v4, "_arg3":Landroid/os/Messenger;
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 1210
    .local v5, "_arg4":I
    invoke-virtual {v13}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v6

    .line 1212
    .local v6, "_arg5":Landroid/os/IBinder;
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 1214
    .restart local v7    # "_arg6":I
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v8

    .line 1216
    .local v8, "_arg7":I
    invoke-virtual {v13}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v9

    .line 1218
    .local v9, "_arg8":Ljava/lang/String;
    move v11, v10

    invoke-virtual {v13}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v10

    .line 1220
    .local v10, "_arg9":Ljava/lang/String;
    move/from16 v16, v11

    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v11

    .line 1221
    .local v11, "_arg10":I
    invoke-virtual/range {v0 .. v11}, Landroid/net/IConnectivityManager$Stub;->requestNetwork(ILandroid/net/NetworkCapabilities;ILandroid/os/Messenger;ILandroid/os/IBinder;IILjava/lang/String;Ljava/lang/String;I)Landroid/net/NetworkRequest;

    move-result-object v12

    .line 1222
    .local v12, "_result":Landroid/net/NetworkRequest;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1223
    const/4 v0, 0x1

    invoke-virtual {v14, v12, v0}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1224
    move-object/from16 v0, p0

    const/4 v11, 0x1

    goto/16 :goto_806

    .line 1177
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Landroid/net/NetworkCapabilities;
    .end local v3    # "_arg2":I
    .end local v4    # "_arg3":Landroid/os/Messenger;
    .end local v5    # "_arg4":I
    .end local v6    # "_arg5":Landroid/os/IBinder;
    .end local v7    # "_arg6":I
    .end local v8    # "_arg7":I
    .end local v9    # "_arg8":Ljava/lang/String;
    .end local v10    # "_arg9":Ljava/lang/String;
    .end local v11    # "_arg10":I
    .end local v12    # "_result":Landroid/net/NetworkRequest;
    :pswitch_4d4
    invoke-virtual {v13}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/net/INetworkAgent$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/INetworkAgent;

    move-result-object v1

    .line 1179
    .local v1, "_arg0":Landroid/net/INetworkAgent;
    sget-object v0, Landroid/net/NetworkInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/net/NetworkInfo;

    .line 1181
    .local v2, "_arg1":Landroid/net/NetworkInfo;
    sget-object v0, Landroid/net/LinkProperties;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/net/LinkProperties;

    .line 1183
    .local v3, "_arg2":Landroid/net/LinkProperties;
    sget-object v0, Landroid/net/NetworkCapabilities;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/net/NetworkCapabilities;

    .line 1185
    .local v4, "_arg3":Landroid/net/NetworkCapabilities;
    sget-object v0, Landroid/net/NetworkScore;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroid/net/NetworkScore;

    .line 1187
    .local v5, "_arg4":Landroid/net/NetworkScore;
    sget-object v0, Landroid/net/connectivity/android/net/LocalNetworkConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroid/net/connectivity/android/net/LocalNetworkConfig;

    .line 1189
    .local v6, "_arg5":Landroid/net/connectivity/android/net/LocalNetworkConfig;
    sget-object v0, Landroid/net/NetworkAgentConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Landroid/net/NetworkAgentConfig;

    .line 1191
    .local v7, "_arg6":Landroid/net/NetworkAgentConfig;
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v8

    .line 1192
    .restart local v8    # "_arg7":I
    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v8}, Landroid/net/IConnectivityManager$Stub;->registerNetworkAgent(Landroid/net/INetworkAgent;Landroid/net/NetworkInfo;Landroid/net/LinkProperties;Landroid/net/NetworkCapabilities;Landroid/net/NetworkScore;Landroid/net/connectivity/android/net/LocalNetworkConfig;Landroid/net/NetworkAgentConfig;I)Landroid/net/connectivity/android/net/NetworkAndAgentRegistryParcelable;

    move-result-object v9

    .line 1193
    .local v9, "_result":Landroid/net/connectivity/android/net/NetworkAndAgentRegistryParcelable;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1194
    const/4 v11, 0x1

    invoke-virtual {v14, v9, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1195
    const/4 v11, 0x1

    goto/16 :goto_806

    .line 1169
    .end local v1    # "_arg0":Landroid/net/INetworkAgent;
    .end local v2    # "_arg1":Landroid/net/NetworkInfo;
    .end local v3    # "_arg2":Landroid/net/LinkProperties;
    .end local v4    # "_arg3":Landroid/net/NetworkCapabilities;
    .end local v5    # "_arg4":Landroid/net/NetworkScore;
    .end local v6    # "_arg5":Landroid/net/connectivity/android/net/LocalNetworkConfig;
    .end local v7    # "_arg6":Landroid/net/NetworkAgentConfig;
    .end local v8    # "_arg7":I
    .end local v9    # "_result":Landroid/net/connectivity/android/net/NetworkAndAgentRegistryParcelable;
    :pswitch_526
    sget-object v1, Landroid/net/NetworkRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/NetworkRequest;

    .line 1170
    .local v1, "_arg0":Landroid/net/NetworkRequest;
    invoke-virtual {v0, v1}, Landroid/net/IConnectivityManager$Stub;->declareNetworkRequestUnfulfillable(Landroid/net/NetworkRequest;)V

    .line 1171
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1172
    const/4 v11, 0x1

    goto/16 :goto_806

    .line 1161
    .end local v1    # "_arg0":Landroid/net/NetworkRequest;
    :pswitch_537
    sget-object v1, Landroid/os/Messenger;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Messenger;

    .line 1162
    .local v1, "_arg0":Landroid/os/Messenger;
    invoke-virtual {v0, v1}, Landroid/net/IConnectivityManager$Stub;->unregisterNetworkProvider(Landroid/os/Messenger;)V

    .line 1163
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1164
    const/4 v11, 0x1

    goto/16 :goto_806

    .line 1150
    .end local v1    # "_arg0":Landroid/os/Messenger;
    :pswitch_548
    sget-object v1, Landroid/os/Messenger;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Messenger;

    .line 1152
    .restart local v1    # "_arg0":Landroid/os/Messenger;
    invoke-virtual {v13}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 1153
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual {v0, v1, v2}, Landroid/net/IConnectivityManager$Stub;->registerNetworkProvider(Landroid/os/Messenger;Ljava/lang/String;)I

    move-result v3

    .line 1154
    .local v3, "_result":I
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1155
    invoke-virtual {v14, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1156
    const/4 v11, 0x1

    goto/16 :goto_806

    .line 1141
    .end local v1    # "_arg0":Landroid/os/Messenger;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_result":I
    :pswitch_561
    sget-object v1, Landroid/net/Network;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Network;

    .line 1142
    .local v1, "_arg0":Landroid/net/Network;
    invoke-virtual {v0, v1}, Landroid/net/IConnectivityManager$Stub;->requestBandwidthUpdate(Landroid/net/Network;)Z

    move-result v2

    .line 1143
    .local v2, "_result":Z
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1144
    invoke-virtual {v14, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1145
    const/4 v11, 0x1

    goto/16 :goto_806

    .line 1133
    .end local v1    # "_arg0":Landroid/net/Network;
    .end local v2    # "_result":Z
    :pswitch_576
    invoke-virtual {v13}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 1134
    .local v1, "_arg0":Z
    invoke-virtual {v0, v1}, Landroid/net/IConnectivityManager$Stub;->setAirplaneMode(Z)V

    .line 1135
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1136
    const/4 v11, 0x1

    goto/16 :goto_806

    .line 1121
    .end local v1    # "_arg0":Z
    :pswitch_583
    invoke-virtual {v13}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 1123
    .restart local v1    # "_arg0":Z
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 1125
    .local v2, "_arg1":I
    invoke-virtual {v13}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 1126
    .local v3, "_arg2":Ljava/lang/String;
    invoke-virtual {v0, v1, v2, v3}, Landroid/net/IConnectivityManager$Stub;->setProvisioningNotificationVisible(ZILjava/lang/String;)V

    .line 1127
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1128
    const/4 v11, 0x1

    goto/16 :goto_806

    .line 1113
    .end local v1    # "_arg0":Z
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":Ljava/lang/String;
    :pswitch_598
    invoke-virtual {v13}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 1114
    .restart local v1    # "_arg0":Z
    invoke-virtual {v0, v1}, Landroid/net/IConnectivityManager$Stub;->setLegacyLockdownVpnEnabled(Z)V

    .line 1115
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1116
    const/4 v11, 0x1

    goto/16 :goto_806

    .line 1103
    .end local v1    # "_arg0":Z
    :pswitch_5a5
    invoke-virtual {v13}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 1105
    .restart local v1    # "_arg0":Z
    sget-object v2, Landroid/net/UidRange;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/net/UidRange;

    .line 1106
    .local v2, "_arg1":[Landroid/net/UidRange;
    invoke-virtual {v0, v1, v2}, Landroid/net/IConnectivityManager$Stub;->setRequireVpnForUids(Z[Landroid/net/UidRange;)V

    .line 1107
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1108
    const/4 v11, 0x1

    goto/16 :goto_806

    .line 1094
    .end local v1    # "_arg0":Z
    .end local v2    # "_arg1":[Landroid/net/UidRange;
    :pswitch_5ba
    sget-object v1, Landroid/net/Network;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Network;

    .line 1095
    .local v1, "_arg0":Landroid/net/Network;
    invoke-virtual {v0, v1}, Landroid/net/IConnectivityManager$Stub;->getProxyForNetwork(Landroid/net/Network;)Landroid/net/ProxyInfo;

    move-result-object v2

    .line 1096
    .local v2, "_result":Landroid/net/ProxyInfo;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1097
    const/4 v11, 0x1

    invoke-virtual {v14, v2, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1098
    const/4 v11, 0x1

    goto/16 :goto_806

    .line 1086
    .end local v1    # "_arg0":Landroid/net/Network;
    .end local v2    # "_result":Landroid/net/ProxyInfo;
    :pswitch_5d0
    sget-object v1, Landroid/net/ProxyInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ProxyInfo;

    .line 1087
    .local v1, "_arg0":Landroid/net/ProxyInfo;
    invoke-virtual {v0, v1}, Landroid/net/IConnectivityManager$Stub;->setGlobalProxy(Landroid/net/ProxyInfo;)V

    .line 1088
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1089
    const/4 v11, 0x1

    goto/16 :goto_806

    .line 1078
    .end local v1    # "_arg0":Landroid/net/ProxyInfo;
    :pswitch_5e1
    invoke-virtual {v0}, Landroid/net/IConnectivityManager$Stub;->getGlobalProxy()Landroid/net/ProxyInfo;

    move-result-object v1

    .line 1079
    .local v1, "_result":Landroid/net/ProxyInfo;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1080
    const/4 v11, 0x1

    invoke-virtual {v14, v1, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1081
    const/4 v11, 0x1

    goto/16 :goto_806

    .line 1069
    .end local v1    # "_result":Landroid/net/ProxyInfo;
    :pswitch_5ef
    sget-object v1, Landroid/net/Network;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Network;

    .line 1071
    .local v1, "_arg0":Landroid/net/Network;
    invoke-virtual {v13}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 1072
    .local v2, "_arg1":Z
    invoke-virtual {v0, v1, v2}, Landroid/net/IConnectivityManager$Stub;->reportNetworkConnectivity(Landroid/net/Network;Z)V

    .line 1073
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1074
    const/4 v11, 0x1

    goto/16 :goto_806

    .line 1059
    .end local v1    # "_arg0":Landroid/net/Network;
    .end local v2    # "_arg1":Z
    :pswitch_604
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1061
    .local v1, "_arg0":I
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 1062
    .local v2, "_arg1":I
    invoke-virtual {v0, v1, v2}, Landroid/net/IConnectivityManager$Stub;->reportInetCondition(II)V

    .line 1063
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1064
    const/4 v11, 0x1

    goto/16 :goto_806

    .line 1051
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    :pswitch_615
    invoke-virtual {v0}, Landroid/net/IConnectivityManager$Stub;->getTetherableWifiRegexs()[Ljava/lang/String;

    move-result-object v1

    .line 1052
    .local v1, "_result":[Ljava/lang/String;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1053
    invoke-virtual {v14, v1}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 1054
    const/4 v11, 0x1

    goto/16 :goto_806

    .line 1044
    .end local v1    # "_result":[Ljava/lang/String;
    :pswitch_622
    invoke-virtual {v0}, Landroid/net/IConnectivityManager$Stub;->getTetherableUsbRegexs()[Ljava/lang/String;

    move-result-object v1

    .line 1045
    .restart local v1    # "_result":[Ljava/lang/String;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1046
    invoke-virtual {v14, v1}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 1047
    const/4 v11, 0x1

    goto/16 :goto_806

    .line 1037
    .end local v1    # "_result":[Ljava/lang/String;
    :pswitch_62f
    invoke-virtual {v0}, Landroid/net/IConnectivityManager$Stub;->getTetheringErroredIfaces()[Ljava/lang/String;

    move-result-object v1

    .line 1038
    .restart local v1    # "_result":[Ljava/lang/String;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1039
    invoke-virtual {v14, v1}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 1040
    const/4 v11, 0x1

    goto/16 :goto_806

    .line 1030
    .end local v1    # "_result":[Ljava/lang/String;
    :pswitch_63c
    invoke-virtual {v0}, Landroid/net/IConnectivityManager$Stub;->getTetheredIfaces()[Ljava/lang/String;

    move-result-object v1

    .line 1031
    .restart local v1    # "_result":[Ljava/lang/String;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1032
    invoke-virtual {v14, v1}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 1033
    const/4 v11, 0x1

    goto/16 :goto_806

    .line 1023
    .end local v1    # "_result":[Ljava/lang/String;
    :pswitch_649
    invoke-virtual {v0}, Landroid/net/IConnectivityManager$Stub;->getTetherableIfaces()[Ljava/lang/String;

    move-result-object v1

    .line 1024
    .restart local v1    # "_result":[Ljava/lang/String;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1025
    invoke-virtual {v14, v1}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 1026
    const/4 v11, 0x1

    goto/16 :goto_806

    .line 1015
    .end local v1    # "_result":[Ljava/lang/String;
    :pswitch_656
    invoke-virtual {v13}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 1016
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {v0, v1}, Landroid/net/IConnectivityManager$Stub;->getLastTetherError(Ljava/lang/String;)I

    move-result v2

    .line 1017
    .local v2, "_result":I
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1018
    invoke-virtual {v14, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1019
    const/4 v11, 0x1

    goto/16 :goto_806

    .line 1000
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_result":I
    :pswitch_667
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1002
    .local v1, "_arg0":I
    invoke-virtual {v13}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    .line 1004
    .local v2, "_arg1":[B
    invoke-virtual {v13}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 1006
    .restart local v3    # "_arg2":Ljava/lang/String;
    invoke-virtual {v13}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 1007
    .local v4, "_arg3":Ljava/lang/String;
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/net/IConnectivityManager$Stub;->requestRouteToHostAddress(I[BLjava/lang/String;Ljava/lang/String;)Z

    move-result v5

    .line 1008
    .local v5, "_result":Z
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 1009
    invoke-virtual {v14, v5}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1010
    const/4 v11, 0x1

    goto/16 :goto_806

    .line 992
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":[B
    .end local v3    # "_arg2":Ljava/lang/String;
    .end local v4    # "_arg3":Ljava/lang/String;
    .end local v5    # "_result":Z
    :pswitch_684
    invoke-virtual {v0}, Landroid/net/IConnectivityManager$Stub;->isActiveNetworkMetered()Z

    move-result v1

    .line 993
    .local v1, "_result":Z
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 994
    invoke-virtual {v14, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 995
    const/4 v11, 0x1

    goto/16 :goto_806

    .line 985
    .end local v1    # "_result":Z
    :pswitch_691
    invoke-virtual {v0}, Landroid/net/IConnectivityManager$Stub;->getAllNetworkStateSnapshots()Ljava/util/List;

    move-result-object v1

    .line 986
    .local v1, "_result":Ljava/util/List;, "Ljava/util/List<Landroid/net/NetworkStateSnapshot;>;"
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 987
    const/4 v11, 0x1

    invoke-static {v14, v1, v11}, Landroid/net/IConnectivityManager$_Parcel;->-$$Nest$smwriteTypedList(Landroid/os/Parcel;Ljava/util/List;I)V

    .line 988
    goto/16 :goto_806

    .line 978
    .end local v1    # "_result":Ljava/util/List;, "Ljava/util/List<Landroid/net/NetworkStateSnapshot;>;"
    :pswitch_69e
    move v11, v10

    invoke-virtual {v0}, Landroid/net/IConnectivityManager$Stub;->getAllNetworkState()[Landroid/net/NetworkState;

    move-result-object v1

    .line 979
    .local v1, "_result":[Landroid/net/NetworkState;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 980
    invoke-virtual {v14, v1, v11}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 981
    const/4 v11, 0x1

    goto/16 :goto_806

    .line 964
    .end local v1    # "_result":[Landroid/net/NetworkState;
    :pswitch_6ac
    sget-object v1, Landroid/net/NetworkCapabilities;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/NetworkCapabilities;

    .line 966
    .local v1, "_arg0":Landroid/net/NetworkCapabilities;
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 968
    .local v2, "_arg1":I
    invoke-virtual {v13}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 970
    .restart local v3    # "_arg2":Ljava/lang/String;
    invoke-virtual {v13}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 971
    .restart local v4    # "_arg3":Ljava/lang/String;
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/net/IConnectivityManager$Stub;->getRedactedNetworkCapabilitiesForPackage(Landroid/net/NetworkCapabilities;ILjava/lang/String;Ljava/lang/String;)Landroid/net/NetworkCapabilities;

    move-result-object v5

    .line 972
    .local v5, "_result":Landroid/net/NetworkCapabilities;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 973
    const/4 v11, 0x1

    invoke-virtual {v14, v5, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 974
    const/4 v11, 0x1

    goto/16 :goto_806

    .line 951
    .end local v1    # "_arg0":Landroid/net/NetworkCapabilities;
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":Ljava/lang/String;
    .end local v4    # "_arg3":Ljava/lang/String;
    .end local v5    # "_result":Landroid/net/NetworkCapabilities;
    :pswitch_6ce
    sget-object v1, Landroid/net/Network;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Network;

    .line 953
    .local v1, "_arg0":Landroid/net/Network;
    invoke-virtual {v13}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 955
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual {v13}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 956
    .restart local v3    # "_arg2":Ljava/lang/String;
    invoke-virtual {v0, v1, v2, v3}, Landroid/net/IConnectivityManager$Stub;->getNetworkCapabilities(Landroid/net/Network;Ljava/lang/String;Ljava/lang/String;)Landroid/net/NetworkCapabilities;

    move-result-object v4

    .line 957
    .local v4, "_result":Landroid/net/NetworkCapabilities;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 958
    const/4 v11, 0x1

    invoke-virtual {v14, v4, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 959
    const/4 v11, 0x1

    goto/16 :goto_806

    .line 936
    .end local v1    # "_arg0":Landroid/net/Network;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":Ljava/lang/String;
    .end local v4    # "_result":Landroid/net/NetworkCapabilities;
    :pswitch_6ec
    sget-object v1, Landroid/net/LinkProperties;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/LinkProperties;

    .line 938
    .local v1, "_arg0":Landroid/net/LinkProperties;
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 940
    .local v2, "_arg1":I
    invoke-virtual {v13}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 942
    .restart local v3    # "_arg2":Ljava/lang/String;
    invoke-virtual {v13}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 943
    .local v4, "_arg3":Ljava/lang/String;
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/net/IConnectivityManager$Stub;->getRedactedLinkPropertiesForPackage(Landroid/net/LinkProperties;ILjava/lang/String;Ljava/lang/String;)Landroid/net/LinkProperties;

    move-result-object v5

    .line 944
    .local v5, "_result":Landroid/net/LinkProperties;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 945
    const/4 v11, 0x1

    invoke-virtual {v14, v5, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 946
    const/4 v11, 0x1

    goto/16 :goto_806

    .line 927
    .end local v1    # "_arg0":Landroid/net/LinkProperties;
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":Ljava/lang/String;
    .end local v4    # "_arg3":Ljava/lang/String;
    .end local v5    # "_result":Landroid/net/LinkProperties;
    :pswitch_70e
    sget-object v1, Landroid/net/Network;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Network;

    .line 928
    .local v1, "_arg0":Landroid/net/Network;
    invoke-virtual {v0, v1}, Landroid/net/IConnectivityManager$Stub;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v2

    .line 929
    .local v2, "_result":Landroid/net/LinkProperties;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 930
    const/4 v11, 0x1

    invoke-virtual {v14, v2, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 931
    goto/16 :goto_806

    .line 918
    .end local v1    # "_arg0":Landroid/net/Network;
    .end local v2    # "_result":Landroid/net/LinkProperties;
    :pswitch_723
    move v11, v10

    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 919
    .local v1, "_arg0":I
    invoke-virtual {v0, v1}, Landroid/net/IConnectivityManager$Stub;->getLinkPropertiesForType(I)Landroid/net/LinkProperties;

    move-result-object v2

    .line 920
    .restart local v2    # "_result":Landroid/net/LinkProperties;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 921
    invoke-virtual {v14, v2, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 922
    goto/16 :goto_806

    .line 910
    .end local v1    # "_arg0":I
    .end local v2    # "_result":Landroid/net/LinkProperties;
    :pswitch_734
    move v11, v10

    invoke-virtual {v0}, Landroid/net/IConnectivityManager$Stub;->getActiveLinkProperties()Landroid/net/LinkProperties;

    move-result-object v1

    .line 911
    .local v1, "_result":Landroid/net/LinkProperties;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 912
    invoke-virtual {v14, v1, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 913
    const/4 v11, 0x1

    goto/16 :goto_806

    .line 902
    .end local v1    # "_result":Landroid/net/LinkProperties;
    :pswitch_742
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 903
    .local v1, "_arg0":I
    invoke-virtual {v0, v1}, Landroid/net/IConnectivityManager$Stub;->isNetworkSupported(I)Z

    move-result v2

    .line 904
    .local v2, "_result":Z
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 905
    invoke-virtual {v14, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 906
    const/4 v11, 0x1

    goto/16 :goto_806

    .line 889
    .end local v1    # "_arg0":I
    .end local v2    # "_result":Z
    :pswitch_753
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 891
    .restart local v1    # "_arg0":I
    invoke-virtual {v13}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 893
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual {v13}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 894
    .restart local v3    # "_arg2":Ljava/lang/String;
    invoke-virtual {v0, v1, v2, v3}, Landroid/net/IConnectivityManager$Stub;->getDefaultNetworkCapabilitiesForUser(ILjava/lang/String;Ljava/lang/String;)[Landroid/net/NetworkCapabilities;

    move-result-object v4

    .line 895
    .local v4, "_result":[Landroid/net/NetworkCapabilities;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 896
    const/4 v11, 0x1

    invoke-virtual {v14, v4, v11}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 897
    goto/16 :goto_806

    .line 881
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":Ljava/lang/String;
    .end local v4    # "_result":[Landroid/net/NetworkCapabilities;
    :pswitch_76c
    move v11, v10

    invoke-virtual {v0}, Landroid/net/IConnectivityManager$Stub;->getAllNetworks()[Landroid/net/Network;

    move-result-object v1

    .line 882
    .local v1, "_result":[Landroid/net/Network;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 883
    invoke-virtual {v14, v1, v11}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 884
    goto/16 :goto_806

    .line 873
    .end local v1    # "_result":[Landroid/net/Network;
    :pswitch_779
    move v11, v10

    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 874
    .local v1, "_arg0":I
    invoke-virtual {v0, v1}, Landroid/net/IConnectivityManager$Stub;->getNetworkForType(I)Landroid/net/Network;

    move-result-object v2

    .line 875
    .local v2, "_result":Landroid/net/Network;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 876
    invoke-virtual {v14, v2, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 877
    goto/16 :goto_806

    .line 865
    .end local v1    # "_arg0":I
    .end local v2    # "_result":Landroid/net/Network;
    :pswitch_78a
    move v11, v10

    invoke-virtual {v0}, Landroid/net/IConnectivityManager$Stub;->getAllNetworkInfo()[Landroid/net/NetworkInfo;

    move-result-object v1

    .line 866
    .local v1, "_result":[Landroid/net/NetworkInfo;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 867
    invoke-virtual {v14, v1, v11}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 868
    const/4 v11, 0x1

    goto/16 :goto_806

    .line 853
    .end local v1    # "_result":[Landroid/net/NetworkInfo;
    :pswitch_798
    sget-object v1, Landroid/net/Network;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Network;

    .line 855
    .local v1, "_arg0":Landroid/net/Network;
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 857
    .local v2, "_arg1":I
    invoke-virtual {v13}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    .line 858
    .local v3, "_arg2":Z
    invoke-virtual {v0, v1, v2, v3}, Landroid/net/IConnectivityManager$Stub;->getNetworkInfoForUid(Landroid/net/Network;IZ)Landroid/net/NetworkInfo;

    move-result-object v4

    .line 859
    .local v4, "_result":Landroid/net/NetworkInfo;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 860
    const/4 v11, 0x1

    invoke-virtual {v14, v4, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 861
    goto :goto_806

    .line 844
    .end local v1    # "_arg0":Landroid/net/Network;
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":Z
    .end local v4    # "_result":Landroid/net/NetworkInfo;
    :pswitch_7b4
    move v11, v10

    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 845
    .local v1, "_arg0":I
    invoke-virtual {v0, v1}, Landroid/net/IConnectivityManager$Stub;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object v2

    .line 846
    .local v2, "_result":Landroid/net/NetworkInfo;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 847
    invoke-virtual {v14, v2, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 848
    const/4 v11, 0x1

    goto :goto_806

    .line 833
    .end local v1    # "_arg0":I
    .end local v2    # "_result":Landroid/net/NetworkInfo;
    :pswitch_7c5
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 835
    .restart local v1    # "_arg0":I
    invoke-virtual {v13}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 836
    .local v2, "_arg1":Z
    invoke-virtual {v0, v1, v2}, Landroid/net/IConnectivityManager$Stub;->getActiveNetworkInfoForUid(IZ)Landroid/net/NetworkInfo;

    move-result-object v3

    .line 837
    .local v3, "_result":Landroid/net/NetworkInfo;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 838
    const/4 v11, 0x1

    invoke-virtual {v14, v3, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 839
    goto :goto_806

    .line 825
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Z
    .end local v3    # "_result":Landroid/net/NetworkInfo;
    :pswitch_7d9
    move v11, v10

    invoke-virtual {v0}, Landroid/net/IConnectivityManager$Stub;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v1

    .line 826
    .local v1, "_result":Landroid/net/NetworkInfo;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 827
    invoke-virtual {v14, v1, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 828
    const/4 v11, 0x1

    goto :goto_806

    .line 815
    .end local v1    # "_result":Landroid/net/NetworkInfo;
    :pswitch_7e6
    invoke-virtual {v13}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 817
    .local v1, "_arg0":I
    invoke-virtual {v13}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 818
    .restart local v2    # "_arg1":Z
    invoke-virtual {v0, v1, v2}, Landroid/net/IConnectivityManager$Stub;->getActiveNetworkForUid(IZ)Landroid/net/Network;

    move-result-object v3

    .line 819
    .local v3, "_result":Landroid/net/Network;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 820
    const/4 v11, 0x1

    invoke-virtual {v14, v3, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 821
    goto :goto_806

    .line 807
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Z
    .end local v3    # "_result":Landroid/net/Network;
    :pswitch_7fa
    move v11, v10

    invoke-virtual {v0}, Landroid/net/IConnectivityManager$Stub;->getActiveNetwork()Landroid/net/Network;

    move-result-object v1

    .line 808
    .local v1, "_result":Landroid/net/Network;
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    .line 809
    invoke-virtual {v14, v1, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 810
    nop

    .line 1760
    .end local v1    # "_result":Landroid/net/Network;
    :goto_806
    return v11

    nop

    :pswitch_data_808
    .packed-switch 0x1
        :pswitch_7fa
        :pswitch_7e6
        :pswitch_7d9
        :pswitch_7c5
        :pswitch_7b4
        :pswitch_798
        :pswitch_78a
        :pswitch_779
        :pswitch_76c
        :pswitch_753
        :pswitch_742
        :pswitch_734
        :pswitch_723
        :pswitch_70e
        :pswitch_6ec
        :pswitch_6ce
        :pswitch_6ac
        :pswitch_69e
        :pswitch_691
        :pswitch_684
        :pswitch_667
        :pswitch_656
        :pswitch_649
        :pswitch_63c
        :pswitch_62f
        :pswitch_622
        :pswitch_615
        :pswitch_604
        :pswitch_5ef
        :pswitch_5e1
        :pswitch_5d0
        :pswitch_5ba
        :pswitch_5a5
        :pswitch_598
        :pswitch_583
        :pswitch_576
        :pswitch_561
        :pswitch_548
        :pswitch_537
        :pswitch_526
        :pswitch_4d4
        :pswitch_48d
        :pswitch_468
        :pswitch_457
        :pswitch_426
        :pswitch_405
        :pswitch_3f4
        :pswitch_3db
        :pswitch_3c2
        :pswitch_3b1
        :pswitch_3a0
        :pswitch_387
        :pswitch_37a
        :pswitch_365
        :pswitch_358
        :pswitch_347
        :pswitch_33e
        :pswitch_312
        :pswitch_2d3
        :pswitch_2ae
        :pswitch_29d
        :pswitch_290
        :pswitch_283
        :pswitch_276
        :pswitch_261
        :pswitch_244
        :pswitch_233
        :pswitch_226
        :pswitch_205
        :pswitch_1fc
        :pswitch_1eb
        :pswitch_1da
        :pswitch_1cd
        :pswitch_1b4
        :pswitch_1a3
        :pswitch_18a
        :pswitch_16b
        :pswitch_15e
        :pswitch_139
        :pswitch_128
        :pswitch_11b
        :pswitch_10e
        :pswitch_f9
        :pswitch_e4
        :pswitch_d3
        :pswitch_c2
        :pswitch_b1
        :pswitch_a4
        :pswitch_8f
        :pswitch_82
        :pswitch_75
        :pswitch_68
        :pswitch_57
        :pswitch_45
        :pswitch_37
        :pswitch_26
    .end packed-switch
.end method
