.class final Lcom/android/server/thread/ThreadNetworkControllerService;
.super Landroid/net/connectivity/android/net/thread/IThreadNetworkController$Stub;
.source "ThreadNetworkControllerService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;,
        Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;,
        Lcom/android/server/thread/ThreadNetworkControllerService$LoggingOtStatusReceiver;,
        Lcom/android/server/thread/ThreadNetworkControllerService$UpstreamNetworkCallback;,
        Lcom/android/server/thread/ThreadNetworkControllerService$ThreadNetworkCallback;,
        Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;
    }
.end annotation


# static fields
.field private static final LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;


# instance fields
.field private final mConfigurationReceivers:Ljava/util/Map;

.field private final mConnectivityManager:Landroid/net/ConnectivityManager;

.field private final mContext:Landroid/content/Context;

.field private final mCountryCodeSupplier:Ljava/util/function/Supplier;

.field private mDownstreamMulticastRoutingConfig:Landroid/net/connectivity/android/net/MulticastRoutingConfig;

.field private mForceStopOtDaemonEnabled:Z

.field private final mHandler:Landroid/os/Handler;

.field private final mInfraIfController:Lcom/android/server/thread/InfraInterfaceController;

.field private mInfraLinkState:Lcom/android/server/thread/openthread/InfraLinkState;

.field private mJoinNetworkSpecifier:Landroid/net/thread/ThreadNetworkSpecifier;

.field private final mNat64CidrController:Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;

.field private mNetworkAgent:Landroid/net/NetworkAgent;

.field private final mNetworkFactory:Lcom/android/server/thread/ThreadNetworkFactory;

.field private final mNetworkToLinkProperties:Ljava/util/Map;

.field private final mNsdPublisher:Lcom/android/server/thread/NsdPublisher;

.field private mOtDaemon:Lcom/android/server/thread/openthread/IOtDaemon;

.field private final mOtDaemonCallbackProxy:Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;

.field private final mOtDaemonSupplier:Ljava/util/function/Supplier;

.field private final mPersistentSettings:Lcom/android/server/thread/ThreadPersistentSettings;

.field private final mResources:Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

.field private final mRoutingCoordinatorManager:Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorManager;

.field private final mSystemProperties:Landroid/net/connectivity/com/android/server/connectivity/MockableSystemProperties;

.field private mTestNetworkAgent:Landroid/net/NetworkAgent;

.field private mThreadNetworkCallback:Lcom/android/server/thread/ThreadNetworkControllerService$ThreadNetworkCallback;

.field private final mTunIfController:Lcom/android/server/thread/TunInterfaceController;

.field private mUpstreamMulticastRoutingConfig:Landroid/net/connectivity/android/net/MulticastRoutingConfig;

.field private mUpstreamNetwork:Landroid/net/Network;

.field private mUpstreamNetworkCallback:Lcom/android/server/thread/ThreadNetworkControllerService$UpstreamNetworkCallback;

.field private mUpstreamNetworkRequest:Landroid/net/NetworkRequest;

.field private mUpstreamTestNetworkSpecifier:Landroid/net/TestNetworkSpecifier;

.field private final mUserManager:Landroid/os/UserManager;

.field private mUserRestricted:Z


# direct methods
.method public static synthetic $r8$lambda$0DwBDrbIKhDoqQCU9dIoEolext8(Lcom/android/server/thread/ThreadNetworkControllerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->onOtDaemonDied()V

    return-void
.end method

.method public static synthetic $r8$lambda$1YRGzASh8wEGMmz8GNfekf4K_KE(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->lambda$deactivateEphemeralKeyMode$11(Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    return-void
.end method

.method public static synthetic $r8$lambda$2MZk600z8VNm4NWs5kV61EpSaFQ(Lcom/android/server/thread/ThreadNetworkControllerService;Ljava/lang/String;Lcom/android/server/thread/OperationReceiverWrapper;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/thread/ThreadNetworkControllerService;->lambda$setCountryCode$21(Ljava/lang/String;Lcom/android/server/thread/OperationReceiverWrapper;)V

    return-void
.end method

.method public static synthetic $r8$lambda$2W621yRHqDJxp3C9xzThujmm1ZE(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->lambda$unregisterConfigurationCallback$9(Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;)V

    return-void
.end method

.method public static synthetic $r8$lambda$7nnoEl2-UmXzo2fcEI_K09ItQ2g(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->lambda$registerOperationalDatasetCallback$15(Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;)V

    return-void
.end method

.method public static synthetic $r8$lambda$9PdG7xxOCpO_NlDLhAyM-pGC8hQ(Lcom/android/server/thread/ThreadNetworkControllerService;Ljava/lang/String;ZLandroid/net/connectivity/android/net/thread/IOutputReceiver;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/thread/ThreadNetworkControllerService;->lambda$runOtCtlCommand$24(Ljava/lang/String;ZLandroid/net/connectivity/android/net/thread/IOutputReceiver;)V

    return-void
.end method

.method public static synthetic $r8$lambda$A1MRJNAIwdgcYuKprDG7eAFDqwg(Lcom/android/server/thread/ThreadNetworkControllerService;[Landroid/net/connectivity/android/net/thread/ChannelMaxPower;Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/thread/ThreadNetworkControllerService;->lambda$setChannelMaxPowers$23([Landroid/net/connectivity/android/net/thread/ChannelMaxPower;Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    return-void
.end method

.method public static synthetic $r8$lambda$BwVyT2B5Ss-z5m2WPggug-ESwbY(Lcom/android/server/thread/ThreadNetworkControllerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->lambda$getOtDaemon$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$CcU-cBCtf51FWYVvpHPmH5mVw_g(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/thread/ThreadNetworkSpecifier;Landroid/os/OutcomeReceiver;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/thread/ThreadNetworkControllerService;->lambda$joinWithSpecifier$18(Landroid/net/thread/ThreadNetworkSpecifier;Landroid/os/OutcomeReceiver;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Cf9UjrbBkLT0FndxWVZzKHJogEw()Lcom/android/server/thread/openthread/IOtDaemon;
    .registers 1

    .line 300
    const-string v0, "ot_daemon"

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/CommonConnectivityJni;->waitForService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/thread/openthread/IOtDaemon$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/server/thread/openthread/IOtDaemon;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic $r8$lambda$CgQ9XIaSYlYAPyt1oj4eQkGbRKc(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->lambda$registerConfigurationCallbackInternal$8(Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;)V

    return-void
.end method

.method public static synthetic $r8$lambda$DTz1tW5D7vcIXtiI27bqdZc6pbU(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->lambda$registerConfigurationCallbackInternal$7(Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;)V

    return-void
.end method

.method public static synthetic $r8$lambda$GGYPS10NDhVsuh4q2obIFGYsx6U(Lcom/android/server/thread/ThreadNetworkControllerService;ZLandroid/net/connectivity/android/net/thread/IOperationReceiver;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/thread/ThreadNetworkControllerService;->lambda$leave$20(ZLandroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Ht1UMJ7fmiAfwHxbPv5LyTsmxcU(Lcom/android/server/thread/ThreadNetworkControllerService;ZLandroid/net/connectivity/android/net/thread/IOperationReceiver;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/thread/ThreadNetworkControllerService;->lambda$forceStopOtDaemonForTest$3(ZLandroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    return-void
.end method

.method public static synthetic $r8$lambda$IkMemAoMDzNoRU_IaOaRw4XULsk(Lcom/android/server/thread/ThreadNetworkControllerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->lambda$initialize$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$JfIRq_h7hSnSVEigbqXoOW3Ud_4(Lcom/android/server/thread/ThreadNetworkControllerService;JLandroid/net/connectivity/android/net/thread/IOperationReceiver;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/thread/ThreadNetworkControllerService;->lambda$activateEphemeralKeyMode$10(JLandroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    return-void
.end method

.method public static synthetic $r8$lambda$XAMjnAzGN4INAOBazwPvPV7ETxY(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->lambda$registerConfigurationCallback$6(Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_5VQapp5npVVNMaxVDWvSDY1QPM(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/connectivity/android/net/thread/IStateCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->lambda$unregisterStateCallback$14(Landroid/net/connectivity/android/net/thread/IStateCallback;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_ShwPnh8YsVHBkuSTmn9kqz3P2s(Lcom/android/server/thread/ThreadNetworkControllerService;Ljava/lang/String;Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/thread/ThreadNetworkControllerService;->lambda$setTestNetworkAsUpstream$22(Ljava/lang/String;Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    return-void
.end method

.method public static synthetic $r8$lambda$aFVSVxeAPGw2S4fBgNTQUCRcank(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/connectivity/android/net/thread/IStateCallback;Z)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/thread/ThreadNetworkControllerService;->lambda$registerStateCallback$13(Landroid/net/connectivity/android/net/thread/IStateCallback;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$aGOdYFN2Q_Zy5vCr-ZhK7dBkZSs(Lcom/android/server/thread/ThreadNetworkControllerService;ZLandroid/net/connectivity/android/net/thread/IOperationReceiver;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/thread/ThreadNetworkControllerService;->lambda$setEnabled$4(ZLandroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    return-void
.end method

.method public static synthetic $r8$lambda$bbarwb0djsTn7CBMBD37Fl1cEgI(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/thread/ActiveOperationalDataset;Lcom/android/server/thread/OperationReceiverWrapper;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/thread/ThreadNetworkControllerService;->lambda$join$17(Landroid/net/thread/ActiveOperationalDataset;Lcom/android/server/thread/OperationReceiverWrapper;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jktqsYCftIdm07U0HJynxGigJO8(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->lambda$unregisterOperationalDatasetCallback$16(Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;)V

    return-void
.end method

.method public static synthetic $r8$lambda$lg6QCZ7e1d1p0iYplx6hhdT3q60(Lcom/android/server/thread/ThreadNetworkControllerService;Ljava/lang/String;Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/thread/ThreadNetworkControllerService;->lambda$createRandomizedDataset$12(Ljava/lang/String;Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;)V

    return-void
.end method

.method public static synthetic $r8$lambda$nba9vBvKCt2f19q4YELAkg59v4M(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/thread/ThreadConfiguration;Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/thread/ThreadNetworkControllerService;->lambda$setConfiguration$5(Landroid/net/thread/ThreadConfiguration;Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    return-void
.end method

.method public static synthetic $r8$lambda$oeQRzoCQdtIMtxYFi58cQg8ymBc(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/thread/PendingOperationalDataset;Lcom/android/server/thread/OperationReceiverWrapper;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/thread/ThreadNetworkControllerService;->lambda$scheduleMigration$19(Landroid/net/thread/PendingOperationalDataset;Lcom/android/server/thread/OperationReceiverWrapper;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/android/server/thread/ThreadNetworkControllerService;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNetworkToLinkProperties(Lcom/android/server/thread/ThreadNetworkControllerService;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mNetworkToLinkProperties:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNsdPublisher(Lcom/android/server/thread/ThreadNetworkControllerService;)Lcom/android/server/thread/NsdPublisher;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mNsdPublisher:Lcom/android/server/thread/NsdPublisher;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPersistentSettings(Lcom/android/server/thread/ThreadNetworkControllerService;)Lcom/android/server/thread/ThreadPersistentSettings;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mPersistentSettings:Lcom/android/server/thread/ThreadPersistentSettings;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRoutingCoordinatorManager(Lcom/android/server/thread/ThreadNetworkControllerService;)Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mRoutingCoordinatorManager:Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUpstreamNetwork(Lcom/android/server/thread/ThreadNetworkControllerService;)Landroid/net/Network;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mUpstreamNetwork:Landroid/net/Network;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmInfraLinkState(Lcom/android/server/thread/ThreadNetworkControllerService;Lcom/android/server/thread/openthread/InfraLinkState;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mInfraLinkState:Lcom/android/server/thread/openthread/InfraLinkState;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmUpstreamNetwork(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/Network;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mUpstreamNetwork:Landroid/net/Network;

    return-void
.end method

.method static bridge synthetic -$$Nest$mcheckOnHandlerThread(Lcom/android/server/thread/ThreadNetworkControllerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->checkOnHandlerThread()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetOtDaemon(Lcom/android/server/thread/ThreadNetworkControllerService;)Lcom/android/server/thread/openthread/IOtDaemon;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->getOtDaemon()Lcom/android/server/thread/openthread/IOtDaemon;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhandleActiveDatasetChanged(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/thread/ActiveOperationalDataset;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->handleActiveDatasetChanged(Landroid/net/thread/ActiveOperationalDataset;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleAddressChanged(Lcom/android/server/thread/ThreadNetworkControllerService;Ljava/util/List;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->handleAddressChanged(Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleDeviceRoleChanged(Lcom/android/server/thread/ThreadNetworkControllerService;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->handleDeviceRoleChanged(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleMulticastForwardingChanged(Lcom/android/server/thread/ThreadNetworkControllerService;Lcom/android/server/thread/openthread/BackboneRouterState;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->handleMulticastForwardingChanged(Lcom/android/server/thread/openthread/BackboneRouterState;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandlePrefixChanged(Lcom/android/server/thread/ThreadNetworkControllerService;Ljava/util/List;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->handlePrefixChanged(Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleThreadInterfaceStateChanged(Lcom/android/server/thread/ThreadNetworkControllerService;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->handleThreadInterfaceStateChanged(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$misThreadUserRestricted(Lcom/android/server/thread/ThreadNetworkControllerService;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->isThreadUserRestricted()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mmaybeSendLinkProperties(Lcom/android/server/thread/ThreadNetworkControllerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->maybeSendLinkProperties()V

    return-void
.end method

.method static bridge synthetic -$$Nest$monUserRestrictionsChanged(Lcom/android/server/thread/ThreadNetworkControllerService;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->onUserRestrictionsChanged(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetInfraLinkState(Lcom/android/server/thread/ThreadNetworkControllerService;Lcom/android/server/thread/openthread/InfraLinkState;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->setInfraLinkState(Lcom/android/server/thread/openthread/InfraLinkState;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smcreateRandomizedDataset(Ljava/lang/String;IILjava/util/Random;Ljava/security/SecureRandom;)Landroid/net/thread/ActiveOperationalDataset;
    .registers 5

    .line 0
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/server/thread/ThreadNetworkControllerService;->createRandomizedDataset(Ljava/lang/String;IILjava/util/Random;Ljava/security/SecureRandom;)Landroid/net/thread/ActiveOperationalDataset;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smnewInfraLinkStateBuilder()Lcom/android/server/thread/openthread/InfraLinkState$Builder;
    .registers 1

    .line 0
    invoke-static {}, Lcom/android/server/thread/ThreadNetworkControllerService;->newInfraLinkStateBuilder()Lcom/android/server/thread/openthread/InfraLinkState$Builder;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smnewInfraLinkStateBuilder(Landroid/net/LinkProperties;)Lcom/android/server/thread/openthread/InfraLinkState$Builder;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->newInfraLinkStateBuilder(Landroid/net/LinkProperties;)Lcom/android/server/thread/openthread/InfraLinkState$Builder;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smotErrorToAndroidError(I)I
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->otErrorToAndroidError(I)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 178
    const-string v0, "ControllerService"

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkLogger;->forSubComponent(Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v0

    sput-object v0, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/connectivity/MockableSystemProperties;Lcom/android/server/thread/ThreadNetworkFactory;Ljava/util/function/Supplier;Landroid/net/ConnectivityManager;Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorManager;Lcom/android/server/thread/TunInterfaceController;Lcom/android/server/thread/InfraInterfaceController;Lcom/android/server/thread/ThreadPersistentSettings;Lcom/android/server/thread/NsdPublisher;Landroid/os/UserManager;Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;Ljava/util/function/Supplier;Ljava/util/Map;)V
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/os/Handler;",
            "Landroid/net/connectivity/com/android/server/connectivity/MockableSystemProperties;",
            "Lcom/android/server/thread/ThreadNetworkFactory;",
            "Ljava/util/function/Supplier<",
            "Lcom/android/server/thread/openthread/IOtDaemon;",
            ">;",
            "Landroid/net/ConnectivityManager;",
            "Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorManager;",
            "Lcom/android/server/thread/TunInterfaceController;",
            "Lcom/android/server/thread/InfraInterfaceController;",
            "Lcom/android/server/thread/ThreadPersistentSettings;",
            "Lcom/android/server/thread/NsdPublisher;",
            "Landroid/os/UserManager;",
            "Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;",
            "Ljava/util/function/Supplier<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Landroid/net/Network;",
            "Landroid/net/LinkProperties;",
            ">;)V"
        }
    .end annotation

    .line 259
    invoke-direct {p0}, Landroid/net/connectivity/android/net/thread/IThreadNetworkController$Stub;-><init>()V

    .line 213
    new-instance v0, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;Lcom/android/server/thread/ThreadNetworkControllerService-IA;)V

    iput-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mOtDaemonCallbackProxy:Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;

    .line 214
    new-instance v0, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;

    invoke-direct {v0, p0, v1}, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;Lcom/android/server/thread/ThreadNetworkControllerService-IA;)V

    iput-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mNat64CidrController:Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;

    .line 217
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mConfigurationReceivers:Ljava/util/Map;

    .line 226
    sget-object v0, Landroid/net/connectivity/android/net/MulticastRoutingConfig;->CONFIG_FORWARD_NONE:Landroid/net/connectivity/android/net/MulticastRoutingConfig;

    iput-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mUpstreamMulticastRoutingConfig:Landroid/net/connectivity/android/net/MulticastRoutingConfig;

    .line 227
    iput-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mDownstreamMulticastRoutingConfig:Landroid/net/connectivity/android/net/MulticastRoutingConfig;

    .line 260
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mContext:Landroid/content/Context;

    .line 261
    iput-object p2, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mHandler:Landroid/os/Handler;

    .line 262
    iput-object p3, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mSystemProperties:Landroid/net/connectivity/com/android/server/connectivity/MockableSystemProperties;

    .line 263
    iput-object p4, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mNetworkFactory:Lcom/android/server/thread/ThreadNetworkFactory;

    .line 264
    iput-object p5, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mOtDaemonSupplier:Ljava/util/function/Supplier;

    .line 265
    iput-object p6, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 266
    iput-object p7, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mRoutingCoordinatorManager:Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorManager;

    .line 267
    iput-object p8, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mTunIfController:Lcom/android/server/thread/TunInterfaceController;

    .line 268
    iput-object p9, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mInfraIfController:Lcom/android/server/thread/InfraInterfaceController;

    .line 269
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->newUpstreamNetworkRequest()Landroid/net/NetworkRequest;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mUpstreamNetworkRequest:Landroid/net/NetworkRequest;

    move-object/from16 p1, p15

    .line 272
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mNetworkToLinkProperties:Ljava/util/Map;

    .line 273
    new-instance p1, Lcom/android/server/thread/openthread/InfraLinkState$Builder;

    invoke-direct {p1}, Lcom/android/server/thread/openthread/InfraLinkState$Builder;-><init>()V

    invoke-virtual {p1}, Lcom/android/server/thread/openthread/InfraLinkState$Builder;->build()Lcom/android/server/thread/openthread/InfraLinkState;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mInfraLinkState:Lcom/android/server/thread/openthread/InfraLinkState;

    .line 274
    iput-object p10, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mPersistentSettings:Lcom/android/server/thread/ThreadPersistentSettings;

    .line 275
    iput-object p11, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mNsdPublisher:Lcom/android/server/thread/NsdPublisher;

    .line 276
    iput-object p12, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mUserManager:Landroid/os/UserManager;

    .line 277
    iput-object p13, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mResources:Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    move-object/from16 p1, p14

    .line 278
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mCountryCodeSupplier:Ljava/util/function/Supplier;

    return-void
.end method

.method private activateEphemeralKeyModeInternal(JLcom/android/server/thread/OperationReceiverWrapper;)V
    .registers 5

    .line 1039
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->checkOnHandlerThread()V

    .line 1041
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->isBorderRouterMode()Z

    move-result v0

    if-nez v0, :cond_13

    const/4 p0, 0x0

    .line 1042
    new-array p0, p0, [Ljava/lang/Object;

    const/4 p1, 0x6

    const-string p2, "This device is not configured a Border Router"

    invoke-virtual {p3, p1, p2, p0}, Lcom/android/server/thread/OperationReceiverWrapper;->onError(ILjava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 1048
    :cond_13
    :try_start_13
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->getOtDaemon()Lcom/android/server/thread/openthread/IOtDaemon;

    move-result-object v0

    invoke-direct {p0, p3}, Lcom/android/server/thread/ThreadNetworkControllerService;->newOtStatusReceiver(Lcom/android/server/thread/OperationReceiverWrapper;)Lcom/android/server/thread/openthread/IOtStatusReceiver;

    move-result-object p0

    invoke-interface {v0, p1, p2, p0}, Lcom/android/server/thread/openthread/IOtDaemon;->activateEphemeralKeyMode(JLcom/android/server/thread/openthread/IOtStatusReceiver;)V
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_13 .. :try_end_1e} :catch_1f
    .catch Landroid/net/thread/ThreadNetworkException; {:try_start_13 .. :try_end_1e} :catch_1f

    return-void

    :catch_1f
    move-exception p0

    .line 1050
    sget-object p1, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string p2, "otDaemon.activateEphemeralKeyMode failed"

    invoke-virtual {p1, p2, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1051
    invoke-virtual {p3, p0}, Lcom/android/server/thread/OperationReceiverWrapper;->onError(Ljava/lang/Throwable;)V

    return-void
.end method

.method private static addressesToStrings(Ljava/util/List;)Ljava/util/List;
    .registers 3

    .line 1763
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1765
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/net/InetAddress;

    .line 1766
    invoke-virtual {v1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_1d
    return-object v0
.end method

.method private buildDownstreamMulticastRoutingConfigSelected(Ljava/util/List;)Landroid/net/connectivity/android/net/MulticastRoutingConfig;
    .registers 3

    .line 1734
    new-instance p0, Landroid/net/connectivity/android/net/MulticastRoutingConfig$Builder;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Landroid/net/connectivity/android/net/MulticastRoutingConfig$Builder;-><init>(I)V

    .line 1736
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1737
    invoke-static {v0}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    check-cast v0, Ljava/net/Inet6Address;

    .line 1738
    invoke-virtual {p0, v0}, Landroid/net/connectivity/android/net/MulticastRoutingConfig$Builder;->addListeningAddress(Ljava/net/Inet6Address;)Landroid/net/connectivity/android/net/MulticastRoutingConfig$Builder;

    goto :goto_a

    .line 1740
    :cond_20
    invoke-virtual {p0}, Landroid/net/connectivity/android/net/MulticastRoutingConfig$Builder;->build()Landroid/net/connectivity/android/net/MulticastRoutingConfig;

    move-result-object p0

    return-object p0
.end method

.method private cancelRequestUpstreamNetwork()V
    .registers 3

    .line 827
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mUpstreamNetworkCallback:Lcom/android/server/thread/ThreadNetworkControllerService$UpstreamNetworkCallback;

    if-nez v0, :cond_5

    return-void

    .line 830
    :cond_5
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mNetworkToLinkProperties:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 831
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mConnectivityManager:Landroid/net/ConnectivityManager;

    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mUpstreamNetworkCallback:Lcom/android/server/thread/ThreadNetworkControllerService$UpstreamNetworkCallback;

    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    const/4 v0, 0x0

    .line 832
    iput-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mUpstreamNetworkCallback:Lcom/android/server/thread/ThreadNetworkControllerService$UpstreamNetworkCallback;

    return-void
.end method

.method private static channelMaskToByteArray(I)[B
    .registers 6

    .line 1199
    invoke-static {p0}, Ljava/lang/Integer;->reverse(I)I

    move-result p0

    ushr-int/lit8 v0, p0, 0x18

    int-to-byte v0, v0

    ushr-int/lit8 v1, p0, 0x10

    int-to-byte v1, v1

    ushr-int/lit8 v2, p0, 0x8

    int-to-byte v2, v2

    int-to-byte p0, p0

    const/4 v3, 0x4

    .line 1200
    new-array v3, v3, [B

    const/4 v4, 0x0

    aput-byte v0, v3, v4

    const/4 v0, 0x1

    aput-byte v1, v3, v0

    const/4 v0, 0x2

    aput-byte v2, v3, v0

    const/4 v0, 0x3

    aput-byte p0, v3, v0

    return-object v3
.end method

.method private checkOnHandlerThread()V
    .registers 4

    .line 1262
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_d

    return-void

    .line 1263
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Not running on ThreadNetworkControllerService thread ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mHandler:Landroid/os/Handler;

    .line 1265
    invoke-virtual {p0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1267
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p0

    .line 1265
    const-string v2, ") : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1267
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private computeNetworkCapabilities(Landroid/net/thread/ActiveOperationalDataset;)Landroid/net/NetworkCapabilities;
    .registers 4

    .line 940
    new-instance v0, Landroid/net/NetworkCapabilities$Builder;

    invoke-direct {v0}, Landroid/net/NetworkCapabilities$Builder;-><init>()V

    const/16 v1, 0x9

    .line 942
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addTransportType(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0xb

    .line 943
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x1c

    .line 944
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x24

    .line 945
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    if-eqz p1, :cond_3d

    .line 948
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mJoinNetworkSpecifier:Landroid/net/thread/ThreadNetworkSpecifier;

    if-eqz p0, :cond_28

    .line 949
    invoke-virtual {p0}, Landroid/net/thread/ThreadNetworkSpecifier;->shouldCreatePartitionIfNotFound()Z

    move-result p0

    goto :goto_29

    :cond_28
    const/4 p0, 0x0

    .line 951
    :goto_29
    new-instance v1, Landroid/net/thread/ThreadNetworkSpecifier$Builder;

    invoke-direct {v1}, Landroid/net/thread/ThreadNetworkSpecifier$Builder;-><init>()V

    .line 953
    invoke-virtual {v1, p1}, Landroid/net/thread/ThreadNetworkSpecifier$Builder;->setActiveOperationalDataset(Landroid/net/thread/ActiveOperationalDataset;)Landroid/net/thread/ThreadNetworkSpecifier$Builder;

    move-result-object p1

    .line 954
    invoke-virtual {p1, p0}, Landroid/net/thread/ThreadNetworkSpecifier$Builder;->setShouldCreatePartitionIfNotFound(Z)Landroid/net/thread/ThreadNetworkSpecifier$Builder;

    move-result-object p0

    .line 955
    invoke-virtual {p0}, Landroid/net/thread/ThreadNetworkSpecifier$Builder;->build()Landroid/net/thread/ThreadNetworkSpecifier;

    move-result-object p0

    .line 956
    invoke-virtual {v0, p0}, Landroid/net/NetworkCapabilities$Builder;->setNetworkSpecifier(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkCapabilities$Builder;

    .line 958
    :cond_3d
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object p0

    return-object p0
.end method

.method private static createRandomizedDataset(Ljava/lang/String;IILjava/util/Random;Ljava/security/SecureRandom;)Landroid/net/thread/ActiveOperationalDataset;
    .registers 13

    .line 1130
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1132
    :try_start_6
    invoke-static {}, Landroid/os/SystemClock;->currentNetworkTimeClock()Ljava/time/Clock;

    move-result-object v3

    .line 1133
    invoke-virtual {v3}, Ljava/time/Clock;->instant()Ljava/time/Instant;

    move-result-object v0
    :try_end_e
    .catch Ljava/time/DateTimeException; {:try_start_6 .. :try_end_e} :catch_10

    move v3, v1

    goto :goto_29

    :catch_10
    move-exception v3

    .line 1136
    sget-object v4, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Failed to get authoritative time: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/time/DateTimeException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->w(Ljava/lang/String;)V

    move v3, v2

    :goto_29
    const v4, 0xffff

    .line 1139
    invoke-virtual {p3, v4}, Ljava/util/Random;->nextInt(I)I

    move-result v4

    const/16 v5, 0x8

    .line 1140
    invoke-static {p3, v5}, Lcom/android/server/thread/ThreadNetworkControllerService;->newRandomBytes(Ljava/util/Random;I)[B

    move-result-object v6

    const/4 v7, -0x3

    .line 1141
    aput-byte v7, v6, v2

    .line 1143
    new-instance v7, Landroid/util/SparseArray;

    invoke-direct {v7, v1}, Landroid/util/SparseArray;-><init>(I)V

    .line 1144
    invoke-static {p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->channelMaskToByteArray(I)[B

    move-result-object v1

    invoke-virtual {v7, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1145
    invoke-static {p1, p2, p3}, Lcom/android/server/thread/ThreadNetworkControllerService;->selectChannel(IILjava/util/Random;)I

    move-result p1

    const/4 p2, 0x2

    .line 1147
    new-array p2, p2, [B

    fill-array-data p2, :array_9a

    .line 1149
    new-instance v1, Landroid/net/thread/ActiveOperationalDataset$Builder;

    invoke-direct {v1}, Landroid/net/thread/ActiveOperationalDataset$Builder;-><init>()V

    .line 1150
    invoke-static {v0, v3}, Landroid/net/thread/OperationalDatasetTimestamp;->fromInstant(Ljava/time/Instant;Z)Landroid/net/thread/OperationalDatasetTimestamp;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/net/thread/ActiveOperationalDataset$Builder;->setActiveTimestamp(Landroid/net/thread/OperationalDatasetTimestamp;)Landroid/net/thread/ActiveOperationalDataset$Builder;

    move-result-object v0

    .line 1151
    invoke-static {p3, v5}, Lcom/android/server/thread/ThreadNetworkControllerService;->newRandomBytes(Ljava/util/Random;I)[B

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/net/thread/ActiveOperationalDataset$Builder;->setExtendedPanId([B)Landroid/net/thread/ActiveOperationalDataset$Builder;

    move-result-object p3

    .line 1152
    invoke-virtual {p3, v4}, Landroid/net/thread/ActiveOperationalDataset$Builder;->setPanId(I)Landroid/net/thread/ActiveOperationalDataset$Builder;

    move-result-object p3

    .line 1153
    invoke-virtual {p3, p0}, Landroid/net/thread/ActiveOperationalDataset$Builder;->setNetworkName(Ljava/lang/String;)Landroid/net/thread/ActiveOperationalDataset$Builder;

    move-result-object p0

    .line 1154
    invoke-virtual {p0, v2, p1}, Landroid/net/thread/ActiveOperationalDataset$Builder;->setChannel(II)Landroid/net/thread/ActiveOperationalDataset$Builder;

    move-result-object p0

    .line 1155
    invoke-virtual {p0, v7}, Landroid/net/thread/ActiveOperationalDataset$Builder;->setChannelMask(Landroid/util/SparseArray;)Landroid/net/thread/ActiveOperationalDataset$Builder;

    move-result-object p0

    const/16 p1, 0x10

    .line 1156
    invoke-static {p4, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->newRandomBytes(Ljava/util/Random;I)[B

    move-result-object p3

    invoke-virtual {p0, p3}, Landroid/net/thread/ActiveOperationalDataset$Builder;->setPskc([B)Landroid/net/thread/ActiveOperationalDataset$Builder;

    move-result-object p0

    .line 1157
    invoke-static {p4, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->newRandomBytes(Ljava/util/Random;I)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/thread/ActiveOperationalDataset$Builder;->setNetworkKey([B)Landroid/net/thread/ActiveOperationalDataset$Builder;

    move-result-object p0

    .line 1158
    invoke-virtual {p0, v6}, Landroid/net/thread/ActiveOperationalDataset$Builder;->setMeshLocalPrefix([B)Landroid/net/thread/ActiveOperationalDataset$Builder;

    move-result-object p0

    new-instance p1, Landroid/net/thread/ActiveOperationalDataset$SecurityPolicy;

    const/16 p3, 0x2a0

    invoke-direct {p1, p3, p2}, Landroid/net/thread/ActiveOperationalDataset$SecurityPolicy;-><init>(I[B)V

    .line 1159
    invoke-virtual {p0, p1}, Landroid/net/thread/ActiveOperationalDataset$Builder;->setSecurityPolicy(Landroid/net/thread/ActiveOperationalDataset$SecurityPolicy;)Landroid/net/thread/ActiveOperationalDataset$Builder;

    move-result-object p0

    .line 1160
    invoke-virtual {p0}, Landroid/net/thread/ActiveOperationalDataset$Builder;->build()Landroid/net/thread/ActiveOperationalDataset;

    move-result-object p0

    return-object p0

    :array_9a
    .array-data 1
        -0x1t
        -0x8t
    .end array-data
.end method

.method private createRandomizedDatasetInternal(Ljava/lang/String;Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;)V
    .registers 4

    .line 1090
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->checkOnHandlerThread()V

    .line 1093
    :try_start_3
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->getOtDaemon()Lcom/android/server/thread/openthread/IOtDaemon;

    move-result-object v0

    invoke-direct {p0, p1, p2}, Lcom/android/server/thread/ThreadNetworkControllerService;->newChannelMasksReceiver(Ljava/lang/String;Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;)Lcom/android/server/thread/openthread/IChannelMasksReceiver;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/android/server/thread/openthread/IOtDaemon;->getChannelMasks(Lcom/android/server/thread/openthread/IChannelMasksReceiver;)V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_e} :catch_f
    .catch Landroid/net/thread/ThreadNetworkException; {:try_start_3 .. :try_end_e} :catch_f

    return-void

    :catch_f
    move-exception p0

    .line 1095
    sget-object p1, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v0, "otDaemon.getChannelMasks failed"

    invoke-virtual {p1, v0, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1096
    invoke-virtual {p2, p0}, Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;->onError(Ljava/lang/Throwable;)V

    return-void
.end method

.method private deactivateEphemeralKeyModeInternal(Lcom/android/server/thread/OperationReceiverWrapper;)V
    .registers 4

    .line 1064
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->checkOnHandlerThread()V

    .line 1066
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->isBorderRouterMode()Z

    move-result v0

    if-nez v0, :cond_13

    const/4 p0, 0x0

    .line 1067
    new-array p0, p0, [Ljava/lang/Object;

    const/4 v0, 0x6

    const-string v1, "This device is not configured a Border Router"

    invoke-virtual {p1, v0, v1, p0}, Lcom/android/server/thread/OperationReceiverWrapper;->onError(ILjava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 1073
    :cond_13
    :try_start_13
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->getOtDaemon()Lcom/android/server/thread/openthread/IOtDaemon;

    move-result-object v0

    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->newOtStatusReceiver(Lcom/android/server/thread/OperationReceiverWrapper;)Lcom/android/server/thread/openthread/IOtStatusReceiver;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/android/server/thread/openthread/IOtDaemon;->deactivateEphemeralKeyMode(Lcom/android/server/thread/openthread/IOtStatusReceiver;)V
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_13 .. :try_end_1e} :catch_1f
    .catch Landroid/net/thread/ThreadNetworkException; {:try_start_13 .. :try_end_1e} :catch_1f

    return-void

    :catch_1f
    move-exception p0

    .line 1075
    sget-object v0, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v1, "otDaemon.deactivateEphemeralKeyMode failed"

    invoke-virtual {v0, v1, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1076
    invoke-virtual {p1, p0}, Lcom/android/server/thread/OperationReceiverWrapper;->onError(Ljava/lang/Throwable;)V

    return-void
.end method

.method private disableBorderRouting()V
    .registers 3

    .line 1602
    sget-object v0, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v1, "Disabling border routing"

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 1603
    invoke-static {}, Lcom/android/server/thread/ThreadNetworkControllerService;->newInfraLinkStateBuilder()Lcom/android/server/thread/openthread/InfraLinkState$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/thread/openthread/InfraLinkState$Builder;->build()Lcom/android/server/thread/openthread/InfraLinkState;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->setInfraLinkState(Lcom/android/server/thread/openthread/InfraLinkState;)V

    return-void
.end method

.method private varargs enforceAllPermissionsGranted([Ljava/lang/String;)V
    .registers 8

    .line 1220
    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_21

    aget-object v2, p1, v1

    .line 1221
    iget-object v3, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mContext:Landroid/content/Context;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Permission "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " is missing"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_21
    return-void
.end method

.method private forceStopOtDaemonForTestInternal(ZLcom/android/server/thread/OperationReceiverWrapper;)V
    .registers 7

    .line 568
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->checkOnHandlerThread()V

    .line 569
    iget-boolean v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mForceStopOtDaemonEnabled:Z

    if-ne p1, v0, :cond_b

    .line 570
    invoke-virtual {p2}, Lcom/android/server/thread/OperationReceiverWrapper;->onSuccess()V

    return-void

    :cond_b
    const/4 v0, 0x0

    if-nez p1, :cond_17

    .line 575
    iput-boolean v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mForceStopOtDaemonEnabled:Z

    .line 576
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->maybeInitializeOtDaemon()V

    .line 577
    invoke-virtual {p2}, Lcom/android/server/thread/OperationReceiverWrapper;->onSuccess()V

    return-void

    :cond_17
    const/4 p1, 0x1

    .line 582
    :try_start_18
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->getOtDaemon()Lcom/android/server/thread/openthread/IOtDaemon;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/server/thread/openthread/IOtDaemon;->terminate()V
    :try_end_1f
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_1f} :catch_26
    .catch Landroid/net/thread/ThreadNetworkException; {:try_start_18 .. :try_end_1f} :catch_24
    .catchall {:try_start_18 .. :try_end_1f} :catchall_22

    .line 593
    iput-boolean p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mForceStopOtDaemonEnabled:Z

    return-void

    :catchall_22
    move-exception p2

    goto :goto_3f

    :catch_24
    move-exception p2

    goto :goto_28

    :catch_26
    move-exception v1

    goto :goto_2e

    .line 591
    :goto_28
    :try_start_28
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0, p2}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0

    .line 587
    :goto_2e
    sget-object v2, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v3, "otDaemon.terminate failed"

    invoke-virtual {v2, v3, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 588
    const-string v1, "Thread stack error"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p2, p1, v1, v0}, Lcom/android/server/thread/OperationReceiverWrapper;->onError(ILjava/lang/String;[Ljava/lang/Object;)V
    :try_end_3c
    .catchall {:try_start_28 .. :try_end_3c} :catchall_22

    .line 593
    iput-boolean p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mForceStopOtDaemonEnabled:Z

    return-void

    :goto_3f
    iput-boolean p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mForceStopOtDaemonEnabled:Z

    .line 594
    throw p2
.end method

.method static getMeshcopTxtAttributes(Landroid/content/res/Resources;Landroid/net/connectivity/com/android/server/connectivity/MockableSystemProperties;)Lcom/android/server/thread/openthread/MeshcopTxtAttributes;
    .registers 6

    .line 431
    invoke-static {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->getVendorName(Landroid/content/res/Resources;Landroid/net/connectivity/com/android/server/connectivity/MockableSystemProperties;)Ljava/lang/String;

    move-result-object v0

    .line 432
    invoke-static {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->getModelName(Landroid/content/res/Resources;Landroid/net/connectivity/com/android/server/connectivity/MockableSystemProperties;)Ljava/lang/String;

    move-result-object p1

    const v1, 0x7f0e0028

    .line 433
    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f030007

    .line 435
    invoke-virtual {p0, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0

    .line 437
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/16 v3, 0x18

    if-nez v2, :cond_33

    .line 438
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    array-length v2, v2

    if-gt v2, v3, :cond_28

    goto :goto_33

    .line 439
    :cond_28
    const-string p0, "Model name is longer than 24utf-8 bytes: "

    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_31
    const/4 p0, 0x0

    return-object p0

    .line 447
    :cond_33
    :goto_33
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4d

    .line 448
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    array-length v2, v2

    if-gt v2, v3, :cond_43

    goto :goto_4d

    .line 449
    :cond_43
    const-string p0, "Vendor name is longer than 24 utf-8 bytes: "

    invoke-virtual {p0, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_31

    .line 457
    :cond_4d
    :goto_4d
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6e

    const-string v2, "^([0-9A-Fa-f]{2}[:-]?){2}([0-9A-Fa-f]{2})$"

    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->matches()Z

    move-result v2

    if-eqz v2, :cond_64

    goto :goto_6e

    .line 458
    :cond_64
    const-string p0, "Vendor OUI is invalid: "

    invoke-virtual {p0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_31

    .line 461
    :cond_6e
    :goto_6e
    new-instance v2, Lcom/android/server/thread/openthread/MeshcopTxtAttributes;

    invoke-direct {v2}, Lcom/android/server/thread/openthread/MeshcopTxtAttributes;-><init>()V

    .line 462
    iput-object p1, v2, Lcom/android/server/thread/openthread/MeshcopTxtAttributes;->modelName:Ljava/lang/String;

    .line 463
    iput-object v0, v2, Lcom/android/server/thread/openthread/MeshcopTxtAttributes;->vendorName:Ljava/lang/String;

    .line 464
    const-string p1, "-"

    const-string v0, ""

    invoke-virtual {v1, p1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v1, ":"

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Llibcore/util/HexEncoding;->decode(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, v2, Lcom/android/server/thread/openthread/MeshcopTxtAttributes;->vendorOui:[B

    .line 465
    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->makeVendorSpecificTxtAttrs([Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    iput-object p0, v2, Lcom/android/server/thread/openthread/MeshcopTxtAttributes;->nonStandardTxtEntries:Ljava/util/List;

    return-object v2
.end method

.method static getModelName(Landroid/content/res/Resources;Landroid/net/connectivity/com/android/server/connectivity/MockableSystemProperties;)Ljava/lang/String;
    .registers 4

    const v0, 0x7f0e0026

    .line 417
    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 418
    const-string v0, "ro.product.model"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_20

    .line 419
    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/MockableSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 421
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v0, 0x18

    if-le p1, v0, :cond_20

    const/4 p1, 0x0

    .line 422
    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_20
    return-object p0
.end method

.method private getOtDaemon()Lcom/android/server/thread/openthread/IOtDaemon;
    .registers 11

    .line 347
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->checkOnHandlerThread()V

    .line 349
    iget-boolean v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mForceStopOtDaemonEnabled:Z

    if-nez v0, :cond_93

    .line 354
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mOtDaemon:Lcom/android/server/thread/openthread/IOtDaemon;

    if-eqz v0, :cond_c

    return-object v0

    .line 358
    :cond_c
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mOtDaemonSupplier:Ljava/util/function/Supplier;

    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/android/server/thread/openthread/IOtDaemon;

    if-eqz v1, :cond_8b

    .line 364
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->shouldEnableThread()Z

    move-result v2

    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mPersistentSettings:Lcom/android/server/thread/ThreadPersistentSettings;

    .line 365
    invoke-virtual {v0}, Lcom/android/server/thread/ThreadPersistentSettings;->getConfiguration()Landroid/net/thread/ThreadConfiguration;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->newOtDaemonConfig(Landroid/net/thread/ThreadConfiguration;)Lcom/android/server/thread/openthread/OtDaemonConfiguration;

    move-result-object v3

    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mTunIfController:Lcom/android/server/thread/TunInterfaceController;

    .line 366
    invoke-virtual {v0}, Lcom/android/server/thread/TunInterfaceController;->getTunFd()Landroid/os/ParcelFileDescriptor;

    move-result-object v4

    iget-object v5, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mNsdPublisher:Lcom/android/server/thread/NsdPublisher;

    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mResources:Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    .line 368
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->get()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v6, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mSystemProperties:Landroid/net/connectivity/com/android/server/connectivity/MockableSystemProperties;

    invoke-static {v0, v6}, Lcom/android/server/thread/ThreadNetworkControllerService;->getMeshcopTxtAttributes(Landroid/content/res/Resources;Landroid/net/connectivity/com/android/server/connectivity/MockableSystemProperties;)Lcom/android/server/thread/openthread/MeshcopTxtAttributes;

    move-result-object v6

    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mCountryCodeSupplier:Ljava/util/function/Supplier;

    .line 369
    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Ljava/lang/String;

    .line 370
    invoke-static {}, Lcom/android/server/thread/FeatureFlags;->isTrelEnabled()Z

    move-result v8

    iget-object v9, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mOtDaemonCallbackProxy:Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;

    .line 363
    invoke-interface/range {v1 .. v9}, Lcom/android/server/thread/openthread/IOtDaemon;->initialize(ZLcom/android/server/thread/openthread/OtDaemonConfiguration;Landroid/os/ParcelFileDescriptor;Lcom/android/server/thread/openthread/INsdPublisher;Lcom/android/server/thread/openthread/MeshcopTxtAttributes;Ljava/lang/String;ZLcom/android/server/thread/openthread/IOtDaemonCallback;)V

    .line 372
    invoke-interface {v1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    new-instance v2, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda19;

    invoke-direct {v2, p0}, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda19;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;)V

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 373
    iput-object v1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mOtDaemon:Lcom/android/server/thread/openthread/IOtDaemon;

    .line 378
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mNetworkToLinkProperties:Ljava/util/Map;

    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mUpstreamNetwork:Landroid/net/Network;

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_79

    .line 379
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mNetworkToLinkProperties:Ljava/util/Map;

    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mUpstreamNetwork:Landroid/net/Network;

    .line 381
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/LinkProperties;

    .line 380
    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->newInfraLinkStateBuilder(Landroid/net/LinkProperties;)Lcom/android/server/thread/openthread/InfraLinkState$Builder;

    move-result-object v0

    .line 381
    invoke-virtual {v0}, Lcom/android/server/thread/openthread/InfraLinkState$Builder;->build()Lcom/android/server/thread/openthread/InfraLinkState;

    move-result-object v0

    .line 379
    invoke-direct {p0, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->setInfraLinkState(Lcom/android/server/thread/openthread/InfraLinkState;)V

    .line 384
    :cond_79
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mNat64CidrController:Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda20;

    invoke-direct {v2, v1}, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda20;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 385
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mOtDaemon:Lcom/android/server/thread/openthread/IOtDaemon;

    return-object p0

    .line 360
    :cond_8b
    new-instance p0, Landroid/os/RemoteException;

    const-string v0, "Internal error: failed to start OT daemon"

    invoke-direct {p0, v0}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 350
    :cond_93
    new-instance p0, Landroid/net/thread/ThreadNetworkException;

    const/16 v0, 0xc

    const-string v1, "ot-daemon is forcibly stopped"

    invoke-direct {p0, v0, v1}, Landroid/net/thread/ThreadNetworkException;-><init>(ILjava/lang/String;)V

    throw p0
.end method

.method private getTunIfLinkProperties()Landroid/net/LinkProperties;
    .registers 2

    .line 1666
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mTunIfController:Lcom/android/server/thread/TunInterfaceController;

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mNat64CidrController:Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;->-$$Nest$fgetmNat64Cidr(Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;)Landroid/net/LinkAddress;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/thread/TunInterfaceController;->getLinkPropertiesWithNat64Cidr(Landroid/net/LinkAddress;)Landroid/net/LinkProperties;

    move-result-object p0

    return-object p0
.end method

.method static getVendorName(Landroid/content/res/Resources;Landroid/net/connectivity/com/android/server/connectivity/MockableSystemProperties;)Ljava/lang/String;
    .registers 4

    const v0, 0x7f0e0027

    .line 390
    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 391
    const-string v0, "ro.product.manufacturer"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_20

    .line 392
    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/MockableSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 394
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v0, 0x18

    if-le p1, v0, :cond_20

    const/4 p1, 0x0

    .line 395
    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_20
    return-object p0
.end method

.method static getVendorSwVersion(Landroid/content/res/Resources;Landroid/net/connectivity/com/android/server/connectivity/MockableSystemProperties;)Ljava/lang/String;
    .registers 4

    const v0, 0x7f0e0029

    .line 404
    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 405
    const-string v0, "ro.build.version.incremental"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_20

    .line 406
    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/MockableSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 408
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v0, 0x10

    if-le p1, v0, :cond_20

    const/4 p1, 0x0

    .line 409
    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_20
    return-object p0
.end method

.method private handleActiveDatasetChanged(Landroid/net/thread/ActiveOperationalDataset;)V
    .registers 3

    .line 1607
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mNetworkAgent:Landroid/net/NetworkAgent;

    if-nez v0, :cond_5

    return-void

    .line 1610
    :cond_5
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->computeNetworkCapabilities(Landroid/net/thread/ActiveOperationalDataset;)Landroid/net/NetworkCapabilities;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/NetworkAgent;->sendNetworkCapabilities(Landroid/net/NetworkCapabilities;)V

    return-void
.end method

.method private handleAddressChanged(Ljava/util/List;)V
    .registers 3

    .line 1639
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->checkOnHandlerThread()V

    .line 1641
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mTunIfController:Lcom/android/server/thread/TunInterfaceController;

    invoke-virtual {v0, p1}, Lcom/android/server/thread/TunInterfaceController;->updateAddresses(Ljava/util/List;)V

    .line 1645
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->maybeSendLinkProperties()V

    return-void
.end method

.method private handleDeviceRoleChanged(I)V
    .registers 3

    .line 1623
    invoke-static {p1}, Landroid/net/thread/ThreadNetworkController;->isAttached(I)Z

    move-result p1

    if-eqz p1, :cond_11

    .line 1624
    sget-object p1, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v0, "Attached to the Thread network"

    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 1628
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->registerThreadNetwork()V

    return-void

    .line 1630
    :cond_11
    sget-object p1, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v0, "Detached from the Thread network"

    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 1634
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->unregisterThreadNetwork()V

    return-void
.end method

.method private handleMulticastForwardingChanged(Lcom/android/server/thread/openthread/BackboneRouterState;)V
    .registers 5

    .line 1707
    iget-boolean v0, p1, Lcom/android/server/thread/openthread/BackboneRouterState;->multicastForwardingEnabled:Z

    if-eqz v0, :cond_16

    .line 1711
    new-instance v0, Landroid/net/connectivity/android/net/MulticastRoutingConfig$Builder;

    const/4 v1, 0x2

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/android/net/MulticastRoutingConfig$Builder;-><init>(II)V

    .line 1712
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/MulticastRoutingConfig$Builder;->build()Landroid/net/connectivity/android/net/MulticastRoutingConfig;

    move-result-object v0

    .line 1713
    iget-object p1, p1, Lcom/android/server/thread/openthread/BackboneRouterState;->listeningAddresses:Ljava/util/List;

    .line 1714
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->buildDownstreamMulticastRoutingConfigSelected(Ljava/util/List;)Landroid/net/connectivity/android/net/MulticastRoutingConfig;

    move-result-object p1

    goto :goto_19

    .line 1718
    :cond_16
    sget-object v0, Landroid/net/connectivity/android/net/MulticastRoutingConfig;->CONFIG_FORWARD_NONE:Landroid/net/connectivity/android/net/MulticastRoutingConfig;

    move-object p1, v0

    .line 1722
    :goto_19
    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mUpstreamMulticastRoutingConfig:Landroid/net/connectivity/android/net/MulticastRoutingConfig;

    invoke-virtual {v0, v1}, Landroid/net/connectivity/android/net/MulticastRoutingConfig;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2a

    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mDownstreamMulticastRoutingConfig:Landroid/net/connectivity/android/net/MulticastRoutingConfig;

    .line 1723
    invoke-virtual {p1, v1}, Landroid/net/connectivity/android/net/MulticastRoutingConfig;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2a

    return-void

    .line 1727
    :cond_2a
    iput-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mUpstreamMulticastRoutingConfig:Landroid/net/connectivity/android/net/MulticastRoutingConfig;

    .line 1728
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mDownstreamMulticastRoutingConfig:Landroid/net/connectivity/android/net/MulticastRoutingConfig;

    .line 1729
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->sendLocalNetworkConfig()V

    return-void
.end method

.method private handlePrefixChanged(Ljava/util/List;)V
    .registers 3

    .line 1649
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->checkOnHandlerThread()V

    .line 1651
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mTunIfController:Lcom/android/server/thread/TunInterfaceController;

    invoke-virtual {v0, p1}, Lcom/android/server/thread/TunInterfaceController;->updatePrefixes(Ljava/util/List;)V

    .line 1655
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->maybeSendLinkProperties()V

    return-void
.end method

.method private handleThreadInterfaceStateChanged(Z)V
    .registers 3

    .line 1615
    const-string v0, "Thread TUN interface becomes "

    :try_start_2
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mTunIfController:Lcom/android/server/thread/TunInterfaceController;

    invoke-virtual {p0, p1}, Lcom/android/server/thread/TunInterfaceController;->setInterfaceUp(Z)V

    .line 1616
    sget-object p0, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    if-eqz p1, :cond_e

    const-string p1, "up"

    goto :goto_10

    :cond_e
    const-string p1, "down"

    :goto_10
    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_17} :catch_18

    return-void

    :catch_18
    move-exception p0

    .line 1618
    sget-object p1, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v0, "Failed to handle Thread interface state changes"

    invoke-virtual {p1, v0, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private initializeInternal()V
    .registers 4

    .line 523
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->checkOnHandlerThread()V

    .line 525
    sget-object v0, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    .line 527
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->shouldEnableThread()Z

    move-result v1

    if-eqz v1, :cond_e

    const-string v1, "enabled"

    goto :goto_10

    :cond_e
    const-string v1, "disabled"

    :goto_10
    const-string v2, "Initializing Thread system service: Thread is "

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 525
    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->v(Ljava/lang/String;)V

    .line 529
    :try_start_19
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mTunIfController:Lcom/android/server/thread/TunInterfaceController;

    invoke-virtual {v0}, Lcom/android/server/thread/TunInterfaceController;->createTunInterface()V
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_19 .. :try_end_1e} :catch_48

    .line 533
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mNetworkFactory:Lcom/android/server/thread/ThreadNetworkFactory;

    invoke-virtual {v0, p0}, Lcom/android/server/thread/ThreadNetworkFactory;->initialize(Lcom/android/server/thread/ThreadNetworkControllerService;)V

    .line 534
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mNetworkFactory:Lcom/android/server/thread/ThreadNetworkFactory;

    invoke-virtual {v0}, Landroid/net/connectivity/android/net/NetworkFactory;->register()V

    .line 535
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->isThreadUserRestricted()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mUserRestricted:Z

    .line 536
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->registerUserRestrictionsReceiver()V

    .line 538
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->isBorderRouterMode()Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 539
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->requestUpstreamNetwork()V

    .line 540
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->registerThreadNetworkCallback()V

    goto :goto_44

    .line 542
    :cond_3e
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->cancelRequestUpstreamNetwork()V

    .line 543
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->unregisterThreadNetworkCallback()V

    .line 545
    :goto_44
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->maybeInitializeOtDaemon()V

    return-void

    :catch_48
    move-exception p0

    .line 531
    const-string v0, "Failed to create Thread tunnel interface"

    invoke-static {v0, p0}, Lcom/android/server/thread/TunInterfaceController$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private isBorderRouterMode()Z
    .registers 1

    .line 710
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mPersistentSettings:Lcom/android/server/thread/ThreadPersistentSettings;

    invoke-virtual {p0}, Lcom/android/server/thread/ThreadPersistentSettings;->getConfiguration()Landroid/net/thread/ThreadConfiguration;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/thread/ThreadConfiguration;->isBorderRouterEnabled()Z

    move-result p0

    return p0
.end method

.method private isThreadUserRestricted()Z
    .registers 2

    .line 804
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mUserManager:Landroid/os/UserManager;

    const-string v0, "no_thread_network"

    invoke-virtual {p0, v0}, Landroid/os/UserManager;->hasUserRestriction(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private joinInternal(Landroid/net/thread/ActiveOperationalDataset;Lcom/android/server/thread/OperationReceiverWrapper;)V
    .registers 5

    .line 1363
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->checkOnHandlerThread()V

    const/4 v0, 0x0

    .line 1365
    iput-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mJoinNetworkSpecifier:Landroid/net/thread/ThreadNetworkSpecifier;

    .line 1368
    :try_start_6
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->getOtDaemon()Lcom/android/server/thread/openthread/IOtDaemon;

    move-result-object v0

    .line 1370
    invoke-virtual {p1}, Landroid/net/thread/ActiveOperationalDataset;->toThreadTlvs()[B

    move-result-object p1

    .line 1372
    invoke-direct {p0, p2}, Lcom/android/server/thread/ThreadNetworkControllerService;->newOtStatusReceiver(Lcom/android/server/thread/OperationReceiverWrapper;)Lcom/android/server/thread/openthread/IOtStatusReceiver;

    move-result-object p0

    const/4 v1, 0x1

    .line 1369
    invoke-interface {v0, p1, v1, p0}, Lcom/android/server/thread/openthread/IOtDaemon;->join([BZLcom/android/server/thread/openthread/IOtStatusReceiver;)V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_16} :catch_17
    .catch Landroid/net/thread/ThreadNetworkException; {:try_start_6 .. :try_end_16} :catch_17

    return-void

    :catch_17
    move-exception p0

    .line 1374
    sget-object p1, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v0, "otDaemon.join failed"

    invoke-virtual {p1, v0, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1375
    invoke-virtual {p2, p0}, Lcom/android/server/thread/OperationReceiverWrapper;->onError(Ljava/lang/Throwable;)V

    return-void
.end method

.method private joinWithSpecifierInternal(Landroid/net/thread/ThreadNetworkSpecifier;Landroid/os/OutcomeReceiver;)V
    .registers 5

    .line 1388
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->checkOnHandlerThread()V

    .line 1390
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mJoinNetworkSpecifier:Landroid/net/thread/ThreadNetworkSpecifier;

    .line 1391
    invoke-virtual {p1}, Landroid/net/thread/ThreadNetworkSpecifier;->getActiveOperationalDataset()Landroid/net/thread/ActiveOperationalDataset;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Landroid/net/thread/ActiveOperationalDataset;

    invoke-virtual {v0}, Landroid/net/thread/ActiveOperationalDataset;->toThreadTlvs()[B

    move-result-object v0

    .line 1392
    invoke-virtual {p1}, Landroid/net/thread/ThreadNetworkSpecifier;->shouldCreatePartitionIfNotFound()Z

    move-result p1

    .line 1394
    :try_start_17
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->getOtDaemon()Lcom/android/server/thread/openthread/IOtDaemon;

    move-result-object v1

    invoke-direct {p0, p2}, Lcom/android/server/thread/ThreadNetworkControllerService;->newOtStatusReceiver(Landroid/os/OutcomeReceiver;)Lcom/android/server/thread/openthread/IOtStatusReceiver;

    move-result-object p0

    invoke-interface {v1, v0, p1, p0}, Lcom/android/server/thread/openthread/IOtDaemon;->join([BZLcom/android/server/thread/openthread/IOtStatusReceiver;)V
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_17 .. :try_end_22} :catch_23
    .catch Landroid/net/thread/ThreadNetworkException; {:try_start_17 .. :try_end_22} :catch_23

    return-void

    :catch_23
    move-exception p0

    .line 1396
    sget-object p1, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v0, "otDaemon.joinWithSpecifier failed"

    invoke-virtual {p1, v0, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1397
    instance-of p1, p0, Landroid/os/RemoteException;

    if-eqz p1, :cond_3f

    check-cast p0, Landroid/os/RemoteException;

    .line 1398
    new-instance p1, Landroid/net/thread/ThreadNetworkException;

    const/4 v0, 0x1

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, v0, p0}, Landroid/net/thread/ThreadNetworkException;-><init>(ILjava/lang/String;)V

    invoke-interface {p2, p1}, Landroid/os/OutcomeReceiver;->onError(Ljava/lang/Throwable;)V

    goto :goto_44

    .line 1400
    :cond_3f
    check-cast p0, Landroid/net/thread/ThreadNetworkException;

    invoke-interface {p2, p0}, Landroid/os/OutcomeReceiver;->onError(Ljava/lang/Throwable;)V

    :goto_44
    return-void
.end method

.method private synthetic lambda$activateEphemeralKeyMode$10(JLandroid/net/connectivity/android/net/thread/IOperationReceiver;)V
    .registers 5

    .line 1033
    new-instance v0, Lcom/android/server/thread/OperationReceiverWrapper;

    invoke-direct {v0, p3}, Lcom/android/server/thread/OperationReceiverWrapper;-><init>(Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->activateEphemeralKeyModeInternal(JLcom/android/server/thread/OperationReceiverWrapper;)V

    return-void
.end method

.method private synthetic lambda$createRandomizedDataset$12(Ljava/lang/String;Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;)V
    .registers 3

    .line 1085
    invoke-direct {p0, p1, p2}, Lcom/android/server/thread/ThreadNetworkControllerService;->createRandomizedDatasetInternal(Ljava/lang/String;Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;)V

    return-void
.end method

.method private synthetic lambda$deactivateEphemeralKeyMode$11(Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V
    .registers 3

    .line 1060
    new-instance v0, Lcom/android/server/thread/OperationReceiverWrapper;

    invoke-direct {v0, p1}, Lcom/android/server/thread/OperationReceiverWrapper;-><init>(Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    invoke-direct {p0, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->deactivateEphemeralKeyModeInternal(Lcom/android/server/thread/OperationReceiverWrapper;)V

    return-void
.end method

.method private synthetic lambda$forceStopOtDaemonForTest$3(ZLandroid/net/connectivity/android/net/thread/IOperationReceiver;)V
    .registers 5

    .line 560
    new-instance v0, Lcom/android/server/thread/OperationReceiverWrapper;

    const/4 v1, 0x1

    invoke-direct {v0, p2, v1}, Lcom/android/server/thread/OperationReceiverWrapper;-><init>(Landroid/net/connectivity/android/net/thread/IOperationReceiver;Z)V

    invoke-direct {p0, p1, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->forceStopOtDaemonForTestInternal(ZLcom/android/server/thread/OperationReceiverWrapper;)V

    return-void
.end method

.method private synthetic lambda$getOtDaemon$1()V
    .registers 3

    .line 372
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda25;

    invoke-direct {v1, p0}, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda25;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private synthetic lambda$initialize$2()V
    .registers 1

    .line 519
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->initializeInternal()V

    return-void
.end method

.method private synthetic lambda$join$17(Landroid/net/thread/ActiveOperationalDataset;Lcom/android/server/thread/OperationReceiverWrapper;)V
    .registers 3

    .line 1357
    invoke-direct {p0, p1, p2}, Lcom/android/server/thread/ThreadNetworkControllerService;->joinInternal(Landroid/net/thread/ActiveOperationalDataset;Lcom/android/server/thread/OperationReceiverWrapper;)V

    return-void
.end method

.method private synthetic lambda$joinWithSpecifier$18(Landroid/net/thread/ThreadNetworkSpecifier;Landroid/os/OutcomeReceiver;)V
    .registers 3

    .line 1382
    invoke-direct {p0, p1, p2}, Lcom/android/server/thread/ThreadNetworkControllerService;->joinWithSpecifierInternal(Landroid/net/thread/ThreadNetworkSpecifier;Landroid/os/OutcomeReceiver;)V

    return-void
.end method

.method private synthetic lambda$leave$20(ZLandroid/net/connectivity/android/net/thread/IOperationReceiver;)V
    .registers 4

    .line 1438
    new-instance v0, Lcom/android/server/thread/OperationReceiverWrapper;

    invoke-direct {v0, p2}, Lcom/android/server/thread/OperationReceiverWrapper;-><init>(Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    invoke-direct {p0, p1, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->leaveInternal(ZLcom/android/server/thread/OperationReceiverWrapper;)V

    return-void
.end method

.method private synthetic lambda$registerConfigurationCallback$6(Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;)V
    .registers 2

    .line 716
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->registerConfigurationCallbackInternal(Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;)V

    return-void
.end method

.method private synthetic lambda$registerConfigurationCallbackInternal$7(Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;)V
    .registers 2

    .line 725
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->unregisterConfigurationCallbackInternal(Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;)V

    return-void
.end method

.method private synthetic lambda$registerConfigurationCallbackInternal$8(Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;)V
    .registers 4

    .line 725
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda26;

    invoke-direct {v1, p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda26;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private synthetic lambda$registerOperationalDatasetCallback$15(Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;)V
    .registers 2

    .line 1250
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mOtDaemonCallbackProxy:Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;

    invoke-virtual {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->registerDatasetCallback(Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;)V

    return-void
.end method

.method private synthetic lambda$registerStateCallback$13(Landroid/net/connectivity/android/net/thread/IStateCallback;Z)V
    .registers 3

    .line 1235
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mOtDaemonCallbackProxy:Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->registerStateCallback(Landroid/net/connectivity/android/net/thread/IStateCallback;Z)V

    return-void
.end method

.method private synthetic lambda$runOtCtlCommand$24(Ljava/lang/String;ZLandroid/net/connectivity/android/net/thread/IOutputReceiver;)V
    .registers 5

    .line 1678
    new-instance v0, Lcom/android/server/thread/OutputReceiverWrapper;

    invoke-direct {v0, p3}, Lcom/android/server/thread/OutputReceiverWrapper;-><init>(Landroid/net/connectivity/android/net/thread/IOutputReceiver;)V

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->runOtCtlCommandInternal(Ljava/lang/String;ZLcom/android/server/thread/OutputReceiverWrapper;)V

    return-void
.end method

.method private synthetic lambda$scheduleMigration$19(Landroid/net/thread/PendingOperationalDataset;Lcom/android/server/thread/OperationReceiverWrapper;)V
    .registers 3

    .line 1412
    invoke-virtual {p0, p1, p2}, Lcom/android/server/thread/ThreadNetworkControllerService;->scheduleMigrationInternal(Landroid/net/thread/PendingOperationalDataset;Lcom/android/server/thread/OperationReceiverWrapper;)V

    return-void
.end method

.method private synthetic lambda$setChannelMaxPowers$23([Landroid/net/connectivity/android/net/thread/ChannelMaxPower;Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V
    .registers 4

    .line 1524
    new-instance v0, Lcom/android/server/thread/OperationReceiverWrapper;

    invoke-direct {v0, p2}, Lcom/android/server/thread/OperationReceiverWrapper;-><init>(Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    invoke-direct {p0, p1, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->setChannelMaxPowersInternal([Landroid/net/connectivity/android/net/thread/ChannelMaxPower;Lcom/android/server/thread/OperationReceiverWrapper;)V

    return-void
.end method

.method private synthetic lambda$setConfiguration$5(Landroid/net/thread/ThreadConfiguration;Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V
    .registers 4

    .line 641
    new-instance v0, Lcom/android/server/thread/OperationReceiverWrapper;

    invoke-direct {v0, p2}, Lcom/android/server/thread/OperationReceiverWrapper;-><init>(Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    invoke-direct {p0, p1, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->setConfigurationInternal(Landroid/net/thread/ThreadConfiguration;Lcom/android/server/thread/OperationReceiverWrapper;)V

    return-void
.end method

.method private synthetic lambda$setCountryCode$21(Ljava/lang/String;Lcom/android/server/thread/OperationReceiverWrapper;)V
    .registers 3

    .line 1463
    invoke-direct {p0, p1, p2}, Lcom/android/server/thread/ThreadNetworkControllerService;->setCountryCodeInternal(Ljava/lang/String;Lcom/android/server/thread/OperationReceiverWrapper;)V

    return-void
.end method

.method private synthetic lambda$setEnabled$4(ZLandroid/net/connectivity/android/net/thread/IOperationReceiver;)V
    .registers 4

    .line 602
    new-instance v0, Lcom/android/server/thread/OperationReceiverWrapper;

    invoke-direct {v0, p2}, Lcom/android/server/thread/OperationReceiverWrapper;-><init>(Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    const/4 p2, 0x1

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->setEnabledInternal(ZZLcom/android/server/thread/OperationReceiverWrapper;)V

    return-void
.end method

.method private synthetic lambda$setTestNetworkAsUpstream$22(Ljava/lang/String;Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V
    .registers 3

    .line 1491
    invoke-direct {p0, p1, p2}, Lcom/android/server/thread/ThreadNetworkControllerService;->setTestNetworkAsUpstreamInternal(Ljava/lang/String;Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    return-void
.end method

.method private synthetic lambda$unregisterConfigurationCallback$9(Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;)V
    .registers 2

    .line 742
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->unregisterConfigurationCallbackInternal(Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;)V

    return-void
.end method

.method private synthetic lambda$unregisterOperationalDatasetCallback$16(Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;)V
    .registers 2

    .line 1258
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mOtDaemonCallbackProxy:Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;

    invoke-virtual {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->unregisterDatasetCallback(Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;)V

    return-void
.end method

.method private synthetic lambda$unregisterStateCallback$14(Landroid/net/connectivity/android/net/thread/IStateCallback;)V
    .registers 2

    .line 1242
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mOtDaemonCallbackProxy:Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;

    invoke-virtual {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->unregisterStateCallback(Landroid/net/connectivity/android/net/thread/IStateCallback;)V

    return-void
.end method

.method private leave(ZLandroid/net/connectivity/android/net/thread/IOperationReceiver;)V
    .registers 5

    .line 1436
    const-string v0, "android.permission.THREAD_NETWORK_PRIVILEGED"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->enforceAllPermissionsGranted([Ljava/lang/String;)V

    .line 1438
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;ZLandroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private leaveInternal(ZLcom/android/server/thread/OperationReceiverWrapper;)V
    .registers 4

    .line 1442
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->checkOnHandlerThread()V

    .line 1445
    :try_start_3
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->getOtDaemon()Lcom/android/server/thread/openthread/IOtDaemon;

    move-result-object v0

    invoke-direct {p0, p2}, Lcom/android/server/thread/ThreadNetworkControllerService;->newOtStatusReceiver(Lcom/android/server/thread/OperationReceiverWrapper;)Lcom/android/server/thread/openthread/IOtStatusReceiver;

    move-result-object p0

    invoke-interface {v0, p1, p0}, Lcom/android/server/thread/openthread/IOtDaemon;->leave(ZLcom/android/server/thread/openthread/IOtStatusReceiver;)V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_e} :catch_f
    .catch Landroid/net/thread/ThreadNetworkException; {:try_start_3 .. :try_end_e} :catch_f

    return-void

    :catch_f
    move-exception p0

    .line 1447
    sget-object p1, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v0, "otDaemon.leave failed"

    invoke-virtual {p1, v0, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1448
    invoke-virtual {p2, p0}, Lcom/android/server/thread/OperationReceiverWrapper;->onError(Ljava/lang/Throwable;)V

    return-void
.end method

.method static makeVendorSpecificTxtAttrs([Ljava/lang/String;)Ljava/util/List;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/android/server/thread/openthread/DnsTxtAttribute;",
            ">;"
        }
    .end annotation

    .line 478
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 479
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_8
    if-ge v3, v1, :cond_83

    aget-object v4, p0, v3

    .line 480
    const-string v5, "="

    const/4 v6, 0x2

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v5

    .line 481
    array-length v7, v5

    const/4 v8, 0x1

    if-lt v7, v8, :cond_78

    .line 486
    aget-object v4, v5, v2

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const-string v7, "Invalid vendor-specific TXT key \""

    if-lt v4, v6, :cond_5f

    .line 493
    aget-object v4, v5, v2

    const-string v9, "v"

    invoke-virtual {v4, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_46

    .line 500
    new-instance v4, Lcom/android/server/thread/openthread/DnsTxtAttribute;

    aget-object v7, v5, v2

    array-length v9, v5

    if-lt v9, v6, :cond_35

    aget-object v5, v5, v8

    goto :goto_37

    :cond_35
    const-string v5, ""

    :goto_37
    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v5, v6}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    invoke-direct {v4, v7, v5}, Lcom/android/server/thread/openthread/DnsTxtAttribute;-><init>(Ljava/lang/String;[B)V

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    .line 494
    :cond_46
    new-instance p0, Ljava/lang/IllegalArgumentException;

    aget-object v0, v5, v2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\": it doesn\'t start with \"v\""

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 487
    :cond_5f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    aget-object v0, v5, v2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\": it must contain at least 2 characters"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 482
    :cond_78
    const-string p0, "Invalid vendor-specific TXT is found in resources: "

    invoke-virtual {p0, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_83
    return-object v0
.end method

.method private maybeInitializeOtDaemon()V
    .registers 3

    .line 330
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->shouldEnableThread()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 334
    :cond_7
    sget-object v0, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v1, "Starting OT daemon..."

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 337
    :try_start_e
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->getOtDaemon()Lcom/android/server/thread/openthread/IOtDaemon;
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_e .. :try_end_11} :catch_19
    .catch Landroid/net/thread/ThreadNetworkException; {:try_start_e .. :try_end_11} :catch_12

    return-void

    :catch_12
    move-exception p0

    .line 342
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0, p0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0

    :catch_19
    move-exception p0

    .line 339
    sget-object v0, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v1, "Failed to initialize ot-daemon"

    invoke-virtual {v0, v1, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private maybeSendLinkProperties()V
    .registers 2

    .line 1659
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mNetworkAgent:Landroid/net/NetworkAgent;

    if-nez v0, :cond_5

    return-void

    .line 1662
    :cond_5
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->getTunIfLinkProperties()Landroid/net/LinkProperties;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/NetworkAgent;->sendLinkProperties(Landroid/net/LinkProperties;)V

    return-void
.end method

.method private newChannelMasksReceiver(Ljava/lang/String;Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;)Lcom/android/server/thread/openthread/IChannelMasksReceiver;
    .registers 4

    .line 1102
    new-instance v0, Lcom/android/server/thread/ThreadNetworkControllerService$4;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/thread/ThreadNetworkControllerService$4;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;Ljava/lang/String;Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;)V

    return-object v0
.end method

.method private static newInfraLinkStateBuilder()Lcom/android/server/thread/openthread/InfraLinkState$Builder;
    .registers 2

    .line 1744
    new-instance v0, Lcom/android/server/thread/openthread/InfraLinkState$Builder;

    invoke-direct {v0}, Lcom/android/server/thread/openthread/InfraLinkState$Builder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/android/server/thread/openthread/InfraLinkState$Builder;->setInterfaceName(Ljava/lang/String;)Lcom/android/server/thread/openthread/InfraLinkState$Builder;

    move-result-object v0

    return-object v0
.end method

.method private static newInfraLinkStateBuilder(Landroid/net/LinkProperties;)Lcom/android/server/thread/openthread/InfraLinkState$Builder;
    .registers 4

    if-nez p0, :cond_7

    .line 1750
    invoke-static {}, Lcom/android/server/thread/ThreadNetworkControllerService;->newInfraLinkStateBuilder()Lcom/android/server/thread/openthread/InfraLinkState$Builder;

    move-result-object p0

    return-object p0

    .line 1753
    :cond_7
    invoke-virtual {p0}, Landroid/net/LinkProperties;->getNat64Prefix()Landroid/net/IpPrefix;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 1754
    invoke-virtual {p0}, Landroid/net/LinkProperties;->getNat64Prefix()Landroid/net/IpPrefix;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/IpPrefix;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    .line 1756
    :goto_17
    new-instance v1, Lcom/android/server/thread/openthread/InfraLinkState$Builder;

    invoke-direct {v1}, Lcom/android/server/thread/openthread/InfraLinkState$Builder;-><init>()V

    .line 1757
    invoke-virtual {p0}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/thread/openthread/InfraLinkState$Builder;->setInterfaceName(Ljava/lang/String;)Lcom/android/server/thread/openthread/InfraLinkState$Builder;

    move-result-object v1

    .line 1758
    invoke-virtual {v1, v0}, Lcom/android/server/thread/openthread/InfraLinkState$Builder;->setNat64Prefix(Ljava/lang/String;)Lcom/android/server/thread/openthread/InfraLinkState$Builder;

    move-result-object v0

    .line 1759
    invoke-virtual {p0}, Landroid/net/LinkProperties;->getDnsServers()Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->addressesToStrings(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/thread/openthread/InfraLinkState$Builder;->setDnsServers(Ljava/util/List;)Lcom/android/server/thread/openthread/InfraLinkState$Builder;

    move-result-object p0

    return-object p0
.end method

.method public static newInstance(Landroid/content/Context;Lcom/android/server/thread/ThreadPersistentSettings;Ljava/util/function/Supplier;)Lcom/android/server/thread/ThreadNetworkControllerService;
    .registers 19

    move-object/from16 v1, p0

    .line 285
    new-instance v0, Landroid/os/HandlerThread;

    const-string v2, "ThreadHandlerThread"

    invoke-direct {v0, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 286
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 287
    new-instance v2, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 288
    new-instance v15, Ljava/util/HashMap;

    invoke-direct {v15}, Ljava/util/HashMap;-><init>()V

    .line 289
    const-class v0, Landroid/net/ConnectivityManager;

    .line 290
    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroid/net/ConnectivityManager;

    .line 291
    new-instance v7, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorManager;

    .line 293
    invoke-virtual {v6}, Landroid/net/ConnectivityManager;->getRoutingCoordinatorService()Landroid/os/IBinder;

    move-result-object v0

    invoke-direct {v7, v1, v0}, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorManager;-><init>(Landroid/content/Context;Landroid/os/IBinder;)V

    .line 295
    new-instance v0, Lcom/android/server/thread/ThreadNetworkControllerService;

    new-instance v3, Landroid/net/connectivity/com/android/server/connectivity/MockableSystemProperties;

    invoke-direct {v3}, Landroid/net/connectivity/com/android/server/connectivity/MockableSystemProperties;-><init>()V

    .line 299
    invoke-virtual {v2}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/android/server/thread/ThreadNetworkFactory;->newInstance(Landroid/content/Context;Landroid/os/Looper;)Lcom/android/server/thread/ThreadNetworkFactory;

    move-result-object v4

    new-instance v5, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda21;

    invoke-direct {v5}, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda21;-><init>()V

    new-instance v8, Lcom/android/server/thread/TunInterfaceController;

    const-string v9, "thread-wpan"

    invoke-direct {v8, v9}, Lcom/android/server/thread/TunInterfaceController;-><init>(Ljava/lang/String;)V

    new-instance v9, Lcom/android/server/thread/InfraInterfaceController;

    invoke-direct {v9}, Lcom/android/server/thread/InfraInterfaceController;-><init>()V

    .line 306
    invoke-static {v1, v2, v15}, Lcom/android/server/thread/NsdPublisher;->newInstance(Landroid/content/Context;Landroid/os/Handler;Ljava/util/Map;)Lcom/android/server/thread/NsdPublisher;

    move-result-object v11

    const-class v10, Landroid/os/UserManager;

    .line 307
    invoke-virtual {v1, v10}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v10

    move-object v12, v10

    check-cast v12, Landroid/os/UserManager;

    new-instance v13, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    invoke-direct {v13, v1}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;-><init>(Landroid/content/Context;)V

    move-object/from16 v10, p1

    move-object/from16 v14, p2

    invoke-direct/range {v0 .. v15}, Lcom/android/server/thread/ThreadNetworkControllerService;-><init>(Landroid/content/Context;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/connectivity/MockableSystemProperties;Lcom/android/server/thread/ThreadNetworkFactory;Ljava/util/function/Supplier;Landroid/net/ConnectivityManager;Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorManager;Lcom/android/server/thread/TunInterfaceController;Lcom/android/server/thread/InfraInterfaceController;Lcom/android/server/thread/ThreadPersistentSettings;Lcom/android/server/thread/NsdPublisher;Landroid/os/UserManager;Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;Ljava/util/function/Supplier;Ljava/util/Map;)V

    return-object v0
.end method

.method private newLocalNetworkConfig()Landroid/net/connectivity/android/net/LocalNetworkConfig;
    .registers 3

    .line 991
    new-instance v0, Landroid/net/connectivity/android/net/LocalNetworkConfig$Builder;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/LocalNetworkConfig$Builder;-><init>()V

    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mUpstreamMulticastRoutingConfig:Landroid/net/connectivity/android/net/MulticastRoutingConfig;

    .line 992
    invoke-virtual {v0, v1}, Landroid/net/connectivity/android/net/LocalNetworkConfig$Builder;->setUpstreamMulticastRoutingConfig(Landroid/net/connectivity/android/net/MulticastRoutingConfig;)Landroid/net/connectivity/android/net/LocalNetworkConfig$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mDownstreamMulticastRoutingConfig:Landroid/net/connectivity/android/net/MulticastRoutingConfig;

    .line 993
    invoke-virtual {v0, v1}, Landroid/net/connectivity/android/net/LocalNetworkConfig$Builder;->setDownstreamMulticastRoutingConfig(Landroid/net/connectivity/android/net/MulticastRoutingConfig;)Landroid/net/connectivity/android/net/LocalNetworkConfig$Builder;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mUpstreamNetworkRequest:Landroid/net/NetworkRequest;

    .line 994
    invoke-virtual {v0, p0}, Landroid/net/connectivity/android/net/LocalNetworkConfig$Builder;->setUpstreamSelector(Landroid/net/NetworkRequest;)Landroid/net/connectivity/android/net/LocalNetworkConfig$Builder;

    move-result-object p0

    .line 995
    invoke-virtual {p0}, Landroid/net/connectivity/android/net/LocalNetworkConfig$Builder;->build()Landroid/net/connectivity/android/net/LocalNetworkConfig;

    move-result-object p0

    return-object p0
.end method

.method private newNetworkAgent()Landroid/net/NetworkAgent;
    .registers 14

    .line 962
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mTestNetworkAgent:Landroid/net/NetworkAgent;

    if-eqz v0, :cond_5

    return-object v0

    .line 966
    :cond_5
    new-instance v0, Landroid/net/NetworkScore$Builder;

    invoke-direct {v0}, Landroid/net/NetworkScore$Builder;-><init>()V

    const/4 v1, 0x3

    .line 967
    invoke-virtual {v0, v1}, Landroid/net/NetworkScore$Builder;->setKeepConnectedReason(I)Landroid/net/NetworkScore$Builder;

    .line 969
    new-instance v2, Lcom/android/server/thread/ThreadNetworkControllerService$3;

    iget-object v4, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mHandler:Landroid/os/Handler;

    .line 971
    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v5

    sget-object v1, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    .line 972
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->getTag()Ljava/lang/String;

    move-result-object v6

    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mOtDaemonCallbackProxy:Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;

    invoke-static {v1}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->-$$Nest$fgetmActiveDataset(Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;)Landroid/net/thread/ActiveOperationalDataset;

    move-result-object v1

    .line 973
    invoke-direct {p0, v1}, Lcom/android/server/thread/ThreadNetworkControllerService;->computeNetworkCapabilities(Landroid/net/thread/ActiveOperationalDataset;)Landroid/net/NetworkCapabilities;

    move-result-object v7

    .line 974
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->getTunIfLinkProperties()Landroid/net/LinkProperties;

    move-result-object v8

    .line 975
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->newLocalNetworkConfig()Landroid/net/connectivity/android/net/LocalNetworkConfig;

    move-result-object v9

    .line 976
    invoke-virtual {v0}, Landroid/net/NetworkScore$Builder;->build()Landroid/net/NetworkScore;

    move-result-object v10

    new-instance v0, Landroid/net/NetworkAgentConfig$Builder;

    invoke-direct {v0}, Landroid/net/NetworkAgentConfig$Builder;-><init>()V

    .line 977
    invoke-virtual {v0}, Landroid/net/NetworkAgentConfig$Builder;->build()Landroid/net/NetworkAgentConfig;

    move-result-object v11

    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mNetworkFactory:Lcom/android/server/thread/ThreadNetworkFactory;

    .line 978
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/NetworkFactory;->getProvider()Landroid/net/NetworkProvider;

    move-result-object v12

    move-object v3, p0

    invoke-direct/range {v2 .. v12}, Lcom/android/server/thread/ThreadNetworkControllerService$3;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/content/Context;Landroid/os/Looper;Ljava/lang/String;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;Landroid/net/connectivity/android/net/LocalNetworkConfig;Landroid/net/NetworkScore;Landroid/net/NetworkAgentConfig;Landroid/net/NetworkProvider;)V

    return-object v2
.end method

.method private newOtDaemonConfig(Landroid/net/thread/ThreadConfiguration;)Lcom/android/server/thread/openthread/OtDaemonConfiguration;
    .registers 7

    .line 690
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mResources:Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->get()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f05000c

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    .line 692
    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mResources:Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->get()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f050007

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    .line 693
    iget-object v2, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mResources:Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    .line 694
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->get()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f050009

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    .line 695
    new-instance v3, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;

    invoke-direct {v3}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;-><init>()V

    .line 696
    invoke-virtual {p1}, Landroid/net/thread/ThreadConfiguration;->isBorderRouterEnabled()Z

    move-result v4

    invoke-virtual {v3, v4}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->setBorderRouterEnabled(Z)Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;

    move-result-object v3

    .line 697
    invoke-virtual {p1}, Landroid/net/thread/ThreadConfiguration;->isNat64Enabled()Z

    move-result v4

    invoke-virtual {v3, v4}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->setNat64Enabled(Z)Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;

    move-result-object v3

    .line 698
    invoke-virtual {p1}, Landroid/net/thread/ThreadConfiguration;->isDhcpv6PdEnabled()Z

    move-result p1

    invoke-virtual {v3, p1}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->setDhcpv6PdEnabled(Z)Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;

    move-result-object p1

    .line 699
    invoke-virtual {p1, v0}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->setSrpServerWaitForBorderRoutingEnabled(Z)Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;

    move-result-object p1

    .line 700
    invoke-virtual {p1, v1}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->setBorderRouterAutoJoinEnabled(Z)Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;

    move-result-object p1

    .line 701
    invoke-virtual {p1, v2}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->setCountryCodeEnabled(Z)Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mResources:Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    .line 702
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->get()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mSystemProperties:Landroid/net/connectivity/com/android/server/connectivity/MockableSystemProperties;

    invoke-static {v0, v1}, Lcom/android/server/thread/ThreadNetworkControllerService;->getVendorName(Landroid/content/res/Resources;Landroid/net/connectivity/com/android/server/connectivity/MockableSystemProperties;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->setVendorName(Ljava/lang/String;)Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mResources:Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    .line 703
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->get()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mSystemProperties:Landroid/net/connectivity/com/android/server/connectivity/MockableSystemProperties;

    invoke-static {v0, v1}, Lcom/android/server/thread/ThreadNetworkControllerService;->getVendorSwVersion(Landroid/content/res/Resources;Landroid/net/connectivity/com/android/server/connectivity/MockableSystemProperties;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->setVendorSwVersion(Ljava/lang/String;)Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mResources:Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    .line 704
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->get()Landroid/content/res/Resources;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mSystemProperties:Landroid/net/connectivity/com/android/server/connectivity/MockableSystemProperties;

    invoke-static {v0, p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->getModelName(Landroid/content/res/Resources;Landroid/net/connectivity/com/android/server/connectivity/MockableSystemProperties;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->setModelName(Ljava/lang/String;)Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;

    move-result-object p0

    .line 705
    invoke-virtual {p0}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->build()Lcom/android/server/thread/openthread/OtDaemonConfiguration;

    move-result-object p0

    return-object p0
.end method

.method private newOtOutputReceiver(Lcom/android/server/thread/OutputReceiverWrapper;)Lcom/android/server/thread/openthread/IOtOutputReceiver;
    .registers 3

    .line 1302
    new-instance v0, Lcom/android/server/thread/ThreadNetworkControllerService$7;

    invoke-direct {v0, p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$7;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;Lcom/android/server/thread/OutputReceiverWrapper;)V

    return-object v0
.end method

.method private newOtStatusReceiver(Landroid/os/OutcomeReceiver;)Lcom/android/server/thread/openthread/IOtStatusReceiver;
    .registers 3

    .line 1287
    new-instance v0, Lcom/android/server/thread/ThreadNetworkControllerService$6;

    invoke-direct {v0, p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$6;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/os/OutcomeReceiver;)V

    return-object v0
.end method

.method private newOtStatusReceiver(Lcom/android/server/thread/OperationReceiverWrapper;)Lcom/android/server/thread/openthread/IOtStatusReceiver;
    .registers 3

    .line 1272
    new-instance v0, Lcom/android/server/thread/ThreadNetworkControllerService$5;

    invoke-direct {v0, p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$5;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;Lcom/android/server/thread/OperationReceiverWrapper;)V

    return-object v0
.end method

.method private static newRandomBytes(Ljava/util/Random;I)[B
    .registers 2

    .line 1184
    new-array p1, p1, [B

    .line 1185
    invoke-virtual {p0, p1}, Ljava/util/Random;->nextBytes([B)V

    return-object p1
.end method

.method private newUpstreamNetworkRequest()Landroid/net/NetworkRequest;
    .registers 3

    .line 314
    new-instance v0, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v0}, Landroid/net/NetworkRequest$Builder;-><init>()V

    .line 316
    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mUpstreamTestNetworkSpecifier:Landroid/net/TestNetworkSpecifier;

    if-eqz v1, :cond_1f

    const/16 v1, 0xe

    .line 318
    invoke-virtual {v0, v1}, Landroid/net/NetworkRequest$Builder;->removeCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    const/4 v1, 0x7

    .line 319
    invoke-virtual {v0, v1}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mUpstreamTestNetworkSpecifier:Landroid/net/TestNetworkSpecifier;

    .line 320
    invoke-virtual {v0, p0}, Landroid/net/NetworkRequest$Builder;->setNetworkSpecifier(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkRequest$Builder;

    move-result-object p0

    .line 321
    invoke-virtual {p0}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object p0

    return-object p0

    :cond_1f
    const/4 p0, 0x1

    .line 323
    invoke-virtual {v0, p0}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object p0

    const/4 v0, 0x3

    .line 324
    invoke-virtual {p0, v0}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object p0

    const/16 v0, 0xc

    .line 325
    invoke-virtual {p0, v0}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object p0

    .line 326
    invoke-virtual {p0}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object p0

    return-object p0
.end method

.method private onOtDaemonDied()V
    .registers 3

    .line 506
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->checkOnHandlerThread()V

    .line 507
    sget-object v0, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v1, "OT daemon is dead, clean up..."

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->w(Ljava/lang/String;)V

    .line 509
    invoke-static {}, Lcom/android/server/thread/OperationReceiverWrapper;->onOtDaemonDied()V

    .line 510
    invoke-static {}, Lcom/android/server/thread/OutputReceiverWrapper;->onOtDaemonDied()V

    .line 511
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mOtDaemonCallbackProxy:Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;

    invoke-virtual {v0}, Lcom/android/server/thread/ThreadNetworkControllerService$OtDaemonCallbackProxy;->onOtDaemonDied()V

    .line 512
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mTunIfController:Lcom/android/server/thread/TunInterfaceController;

    invoke-virtual {v0}, Lcom/android/server/thread/TunInterfaceController;->onOtDaemonDied()V

    .line 513
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mNsdPublisher:Lcom/android/server/thread/NsdPublisher;

    invoke-virtual {v0}, Lcom/android/server/thread/NsdPublisher;->onOtDaemonDied()V

    const/4 v0, 0x0

    .line 514
    iput-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mOtDaemon:Lcom/android/server/thread/openthread/IOtDaemon;

    .line 515
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->maybeInitializeOtDaemon()V

    return-void
.end method

.method private onUserRestrictionsChanged(Z)V
    .registers 5

    .line 767
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->checkOnHandlerThread()V

    .line 768
    iget-boolean v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mUserRestricted:Z

    if-ne v0, p1, :cond_8

    return-void

    .line 771
    :cond_8
    sget-object v0, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Thread user restriction changed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mUserRestricted:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " -> "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 776
    iput-boolean p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mUserRestricted:Z

    .line 778
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->shouldEnableThread()Z

    move-result p1

    .line 779
    new-instance v0, Lcom/android/server/thread/ThreadNetworkControllerService$2;

    invoke-direct {v0, p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$2;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;Z)V

    .line 798
    new-instance v1, Lcom/android/server/thread/OperationReceiverWrapper;

    invoke-direct {v1, v0}, Lcom/android/server/thread/OperationReceiverWrapper;-><init>(Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/thread/ThreadNetworkControllerService;->setEnabledInternal(ZZLcom/android/server/thread/OperationReceiverWrapper;)V

    return-void
.end method

.method private static otErrorToAndroidError(I)I
    .registers 5

    .line 0
    const/4 v0, -0x3

    const/4 v1, 0x6

    if-eq p0, v0, :cond_3b

    const/4 v0, -0x2

    const/16 v2, 0xc

    if-eq p0, v0, :cond_3a

    const/4 v0, -0x1

    if-eq p0, v0, :cond_38

    const/4 v0, 0x3

    if-eq p0, v0, :cond_35

    const/16 v3, 0x1c

    if-eq p0, v3, :cond_34

    const/16 v3, 0x1e

    if-eq p0, v3, :cond_34

    const/16 v0, 0x25

    if-eq p0, v0, :cond_31

    const/4 v0, 0x5

    if-eq p0, v0, :cond_30

    if-eq p0, v1, :cond_2d

    const/16 v0, 0xb

    if-eq p0, v0, :cond_2b

    if-eq p0, v2, :cond_28

    const/4 p0, 0x1

    return p0

    :cond_28
    const/16 p0, 0xd

    return p0

    :cond_2b
    const/4 p0, 0x2

    return p0

    :cond_2d
    const/16 p0, 0x9

    return p0

    :cond_30
    return v0

    :cond_31
    const/16 p0, 0x8

    return p0

    :cond_34
    return v0

    :cond_35
    const/16 p0, 0xa

    return p0

    :cond_38
    const/4 p0, 0x7

    return p0

    :cond_3a
    return v2

    :cond_3b
    return v1
.end method

.method private registerConfigurationCallbackInternal(Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;)V
    .registers 5

    .line 720
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->checkOnHandlerThread()V

    .line 721
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mConfigurationReceivers:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_27

    .line 724
    new-instance v0, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda24;

    invoke-direct {v0, p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda24;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;)V

    .line 727
    :try_start_10
    invoke-interface {p1}, Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_18} :catch_26

    .line 731
    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mConfigurationReceivers:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 733
    :try_start_1d
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mPersistentSettings:Lcom/android/server/thread/ThreadPersistentSettings;

    invoke-virtual {p0}, Lcom/android/server/thread/ThreadPersistentSettings;->getConfiguration()Landroid/net/thread/ThreadConfiguration;

    move-result-object p0

    invoke-interface {p1, p0}, Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;->onConfigurationChanged(Landroid/net/thread/ThreadConfiguration;)V
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_1d .. :try_end_26} :catch_26

    :catch_26
    return-void

    .line 722
    :cond_27
    const-string p0, "Registering the same IConfigurationReceiver twice"

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method private registerThreadNetwork()V
    .registers 2

    .line 999
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mNetworkAgent:Landroid/net/NetworkAgent;

    if-eqz v0, :cond_5

    return-void

    .line 1003
    :cond_5
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->newNetworkAgent()Landroid/net/NetworkAgent;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mNetworkAgent:Landroid/net/NetworkAgent;

    .line 1004
    invoke-virtual {v0}, Landroid/net/NetworkAgent;->register()Landroid/net/Network;

    .line 1005
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mNetworkAgent:Landroid/net/NetworkAgent;

    invoke-virtual {p0}, Landroid/net/NetworkAgent;->markConnected()V

    .line 1006
    sget-object p0, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v0, "Registered Thread network"

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    return-void
.end method

.method private registerThreadNetworkCallback()V
    .registers 4

    .line 908
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mThreadNetworkCallback:Lcom/android/server/thread/ThreadNetworkControllerService$ThreadNetworkCallback;

    if-eqz v0, :cond_5

    return-void

    .line 912
    :cond_5
    new-instance v0, Lcom/android/server/thread/ThreadNetworkControllerService$ThreadNetworkCallback;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/thread/ThreadNetworkControllerService$ThreadNetworkCallback;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;Lcom/android/server/thread/ThreadNetworkControllerService-IA;)V

    iput-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mThreadNetworkCallback:Lcom/android/server/thread/ThreadNetworkControllerService$ThreadNetworkCallback;

    .line 913
    new-instance v0, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v0}, Landroid/net/NetworkRequest$Builder;-><init>()V

    .line 917
    invoke-virtual {v0}, Landroid/net/NetworkRequest$Builder;->clearCapabilities()Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    const/16 v1, 0x9

    .line 918
    invoke-virtual {v0, v1}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    const/16 v1, 0x24

    .line 919
    invoke-virtual {v0, v1}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    .line 920
    invoke-virtual {v0}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v0

    .line 921
    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mConnectivityManager:Landroid/net/ConnectivityManager;

    iget-object v2, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mThreadNetworkCallback:Lcom/android/server/thread/ThreadNetworkControllerService$ThreadNetworkCallback;

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0, v2, p0}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V

    return-void
.end method

.method private registerUserRestrictionsReceiver()V
    .registers 5

    .line 754
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$1;

    invoke-direct {v1, p0}, Lcom/android/server/thread/ThreadNetworkControllerService$1;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;)V

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.os.action.USER_RESTRICTIONS_CHANGED"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2, v3, p0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    return-void
.end method

.method private requestUpstreamNetwork()V
    .registers 4

    .line 818
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mUpstreamNetworkCallback:Lcom/android/server/thread/ThreadNetworkControllerService$UpstreamNetworkCallback;

    if-eqz v0, :cond_5

    return-void

    .line 821
    :cond_5
    new-instance v0, Lcom/android/server/thread/ThreadNetworkControllerService$UpstreamNetworkCallback;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/thread/ThreadNetworkControllerService$UpstreamNetworkCallback;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;Lcom/android/server/thread/ThreadNetworkControllerService-IA;)V

    iput-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mUpstreamNetworkCallback:Lcom/android/server/thread/ThreadNetworkControllerService$UpstreamNetworkCallback;

    .line 822
    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mConnectivityManager:Landroid/net/ConnectivityManager;

    iget-object v2, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mUpstreamNetworkRequest:Landroid/net/NetworkRequest;

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v2, v0, p0}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V

    return-void
.end method

.method private runOtCtlCommandInternal(Ljava/lang/String;ZLcom/android/server/thread/OutputReceiverWrapper;)V
    .registers 5

    .line 1684
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->checkOnHandlerThread()V

    .line 1687
    :try_start_3
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->getOtDaemon()Lcom/android/server/thread/openthread/IOtDaemon;

    move-result-object v0

    invoke-direct {p0, p3}, Lcom/android/server/thread/ThreadNetworkControllerService;->newOtOutputReceiver(Lcom/android/server/thread/OutputReceiverWrapper;)Lcom/android/server/thread/openthread/IOtOutputReceiver;

    move-result-object p0

    invoke-interface {v0, p1, p2, p0}, Lcom/android/server/thread/openthread/IOtDaemon;->runOtCtlCommand(Ljava/lang/String;ZLcom/android/server/thread/openthread/IOtOutputReceiver;)V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_e} :catch_f
    .catch Landroid/net/thread/ThreadNetworkException; {:try_start_3 .. :try_end_e} :catch_f

    return-void

    :catch_f
    move-exception p0

    .line 1689
    sget-object p1, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string p2, "otDaemon.runOtCtlCommand failed"

    invoke-virtual {p1, p2, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    .line 1690
    new-array p0, p0, [Ljava/lang/Object;

    const/4 p1, 0x1

    const-string p2, "Thread stack error"

    invoke-virtual {p3, p1, p2, p0}, Lcom/android/server/thread/OutputReceiverWrapper;->onError(ILjava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private static selectChannel(IILjava/util/Random;)I
    .registers 4

    const v0, 0x1fff800

    and-int/2addr p1, v0

    and-int/2addr p1, p0

    if-nez p1, :cond_8

    goto :goto_9

    :cond_8
    move p0, p1

    .line 1180
    :goto_9
    invoke-static {p0, p2}, Lcom/android/server/thread/ThreadNetworkControllerService;->selectRandomChannel(ILjava/util/Random;)I

    move-result p0

    return p0
.end method

.method private static selectRandomChannel(ILjava/util/Random;)I
    .registers 5

    .line 1209
    invoke-static {p0}, Ljava/lang/Integer;->bitCount(I)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/util/Random;->nextInt(I)I

    move-result p1

    const/4 v0, 0x0

    :goto_9
    const/16 v1, 0x20

    if-ge v0, v1, :cond_1d

    and-int/lit8 v1, p0, 0x1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_18

    add-int/lit8 v1, p1, -0x1

    if-nez p1, :cond_17

    return v0

    :cond_17
    move p1, v1

    :cond_18
    ushr-int/lit8 p0, p0, 0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    :cond_1d
    const/4 p0, -0x1

    return p0
.end method

.method private sendLocalNetworkConfig()V
    .registers 4

    .line 1695
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mNetworkAgent:Landroid/net/NetworkAgent;

    if-nez v0, :cond_5

    return-void

    .line 1698
    :cond_5
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->newLocalNetworkConfig()Landroid/net/connectivity/android/net/LocalNetworkConfig;

    move-result-object v0

    .line 1699
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mNetworkAgent:Landroid/net/NetworkAgent;

    invoke-virtual {p0, v0}, Landroid/net/NetworkAgent;->sendLocalNetworkConfig(Landroid/net/connectivity/android/net/LocalNetworkConfig;)V

    .line 1700
    sget-object p0, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Sent localNetworkConfig: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->v(Ljava/lang/String;)V

    return-void
.end method

.method private setChannelMaxPowersInternal([Landroid/net/connectivity/android/net/thread/ChannelMaxPower;Lcom/android/server/thread/OperationReceiverWrapper;)V
    .registers 4

    .line 1531
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->checkOnHandlerThread()V

    .line 1534
    :try_start_3
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->getOtDaemon()Lcom/android/server/thread/openthread/IOtDaemon;

    move-result-object v0

    invoke-direct {p0, p2}, Lcom/android/server/thread/ThreadNetworkControllerService;->newOtStatusReceiver(Lcom/android/server/thread/OperationReceiverWrapper;)Lcom/android/server/thread/openthread/IOtStatusReceiver;

    move-result-object p0

    invoke-interface {v0, p1, p0}, Lcom/android/server/thread/openthread/IOtDaemon;->setChannelMaxPowers([Landroid/net/connectivity/android/net/thread/ChannelMaxPower;Lcom/android/server/thread/openthread/IOtStatusReceiver;)V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_e} :catch_f
    .catch Landroid/net/thread/ThreadNetworkException; {:try_start_3 .. :try_end_e} :catch_f

    return-void

    :catch_f
    move-exception p0

    .line 1536
    sget-object p1, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v0, "otDaemon.setChannelMaxPowers failed"

    invoke-virtual {p1, v0, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    .line 1537
    new-array p0, p0, [Ljava/lang/Object;

    const/4 p1, 0x1

    const-string v0, "Thread stack error"

    invoke-virtual {p2, p1, v0, p0}, Lcom/android/server/thread/OperationReceiverWrapper;->onError(ILjava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private setConfigurationInternal(Landroid/net/thread/ThreadConfiguration;Lcom/android/server/thread/OperationReceiverWrapper;)V
    .registers 6

    .line 648
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->checkOnHandlerThread()V

    .line 650
    sget-object v0, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Set Thread configuration: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 652
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mPersistentSettings:Lcom/android/server/thread/ThreadPersistentSettings;

    invoke-virtual {v0, p1}, Lcom/android/server/thread/ThreadPersistentSettings;->putConfiguration(Landroid/net/thread/ThreadConfiguration;)Z

    move-result v0

    if-eqz v0, :cond_34

    .line 655
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->isBorderRouterMode()Z

    move-result v1

    if-eqz v1, :cond_2b

    .line 656
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->requestUpstreamNetwork()V

    .line 657
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->registerThreadNetworkCallback()V

    goto :goto_34

    .line 659
    :cond_2b
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->cancelRequestUpstreamNetwork()V

    .line 660
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->unregisterThreadNetworkCallback()V

    .line 661
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->disableBorderRouting()V

    .line 665
    :cond_34
    :goto_34
    invoke-virtual {p2}, Lcom/android/server/thread/OperationReceiverWrapper;->onSuccess()V

    if-eqz v0, :cond_53

    .line 668
    iget-object p2, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mConfigurationReceivers:Ljava/util/Map;

    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :catch_43
    :goto_43
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_53

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;

    .line 670
    :try_start_4f
    invoke-interface {v0, p1}, Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;->onConfigurationChanged(Landroid/net/thread/ThreadConfiguration;)V
    :try_end_52
    .catch Landroid/os/RemoteException; {:try_start_4f .. :try_end_52} :catch_43

    goto :goto_43

    .line 678
    :cond_53
    :try_start_53
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->getOtDaemon()Lcom/android/server/thread/openthread/IOtDaemon;

    move-result-object p2

    .line 680
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->newOtDaemonConfig(Landroid/net/thread/ThreadConfiguration;)Lcom/android/server/thread/openthread/OtDaemonConfiguration;

    move-result-object v0

    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$LoggingOtStatusReceiver;

    const-string v2, "setConfiguration"

    invoke-direct {v1, v2}, Lcom/android/server/thread/ThreadNetworkControllerService$LoggingOtStatusReceiver;-><init>(Ljava/lang/String;)V

    .line 679
    invoke-interface {p2, v0, v1}, Lcom/android/server/thread/openthread/IOtDaemon;->setConfiguration(Lcom/android/server/thread/openthread/OtDaemonConfiguration;Lcom/android/server/thread/openthread/IOtStatusReceiver;)V
    :try_end_65
    .catch Landroid/os/RemoteException; {:try_start_53 .. :try_end_65} :catch_66
    .catch Landroid/net/thread/ThreadNetworkException; {:try_start_53 .. :try_end_65} :catch_66

    goto :goto_7a

    :catch_66
    move-exception p2

    .line 683
    sget-object v0, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "otDaemon.setConfiguration failed. Config: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 685
    :goto_7a
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mNat64CidrController:Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;

    invoke-virtual {p0}, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;->maybeUpdateNat64Cidr()V

    return-void
.end method

.method private setCountryCodeInternal(Ljava/lang/String;Lcom/android/server/thread/OperationReceiverWrapper;)V
    .registers 4

    .line 1468
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->checkOnHandlerThread()V

    .line 1471
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->shouldEnableThread()Z

    move-result v0

    if-nez v0, :cond_14

    const/4 p0, 0x0

    .line 1472
    new-array p0, p0, [Ljava/lang/Object;

    const/16 p1, 0xc

    const-string v0, "Can\'t set country code when Thread is disabled"

    invoke-virtual {p2, p1, v0, p0}, Lcom/android/server/thread/OperationReceiverWrapper;->onError(ILjava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 1478
    :cond_14
    :try_start_14
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->getOtDaemon()Lcom/android/server/thread/openthread/IOtDaemon;

    move-result-object v0

    invoke-direct {p0, p2}, Lcom/android/server/thread/ThreadNetworkControllerService;->newOtStatusReceiver(Lcom/android/server/thread/OperationReceiverWrapper;)Lcom/android/server/thread/openthread/IOtStatusReceiver;

    move-result-object p0

    invoke-interface {v0, p1, p0}, Lcom/android/server/thread/openthread/IOtDaemon;->setCountryCode(Ljava/lang/String;Lcom/android/server/thread/openthread/IOtStatusReceiver;)V
    :try_end_1f
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_1f} :catch_20
    .catch Landroid/net/thread/ThreadNetworkException; {:try_start_14 .. :try_end_1f} :catch_20

    return-void

    :catch_20
    move-exception p0

    .line 1480
    sget-object p1, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v0, "otDaemon.setCountryCode failed"

    invoke-virtual {p1, v0, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1481
    invoke-virtual {p2, p0}, Lcom/android/server/thread/OperationReceiverWrapper;->onError(Ljava/lang/Throwable;)V

    return-void
.end method

.method private setEnabledInternal(ZZLcom/android/server/thread/OperationReceiverWrapper;)V
    .registers 7

    .line 610
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->checkOnHandlerThread()V

    if-eqz p1, :cond_15

    .line 611
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->isThreadUserRestricted()Z

    move-result v0

    if-eqz v0, :cond_15

    const/4 p0, 0x0

    .line 612
    new-array p0, p0, [Ljava/lang/Object;

    const/4 p1, 0x6

    const-string p2, "Cannot enable Thread: forbidden by user restriction"

    invoke-virtual {p3, p1, p2, p0}, Lcom/android/server/thread/OperationReceiverWrapper;->onError(ILjava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 618
    :cond_15
    sget-object v0, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Set Thread enabled: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", persist: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    if-eqz p2, :cond_3d

    .line 624
    iget-object p2, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mPersistentSettings:Lcom/android/server/thread/ThreadPersistentSettings;

    sget-object v0, Lcom/android/server/thread/ThreadPersistentSettings;->KEY_THREAD_ENABLED:Lcom/android/server/thread/ThreadPersistentSettings$Key;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Lcom/android/server/thread/ThreadPersistentSettings;->put(Lcom/android/server/thread/ThreadPersistentSettings$Key;Ljava/lang/Object;)V

    .line 628
    :cond_3d
    :try_start_3d
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->getOtDaemon()Lcom/android/server/thread/openthread/IOtDaemon;

    move-result-object p2

    invoke-direct {p0, p3}, Lcom/android/server/thread/ThreadNetworkControllerService;->newOtStatusReceiver(Lcom/android/server/thread/OperationReceiverWrapper;)Lcom/android/server/thread/openthread/IOtStatusReceiver;

    move-result-object p0

    invoke-interface {p2, p1, p0}, Lcom/android/server/thread/openthread/IOtDaemon;->setThreadEnabled(ZLcom/android/server/thread/openthread/IOtStatusReceiver;)V
    :try_end_48
    .catch Landroid/os/RemoteException; {:try_start_3d .. :try_end_48} :catch_49
    .catch Landroid/net/thread/ThreadNetworkException; {:try_start_3d .. :try_end_48} :catch_49

    return-void

    :catch_49
    move-exception p0

    .line 630
    sget-object p1, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string p2, "otDaemon.setThreadEnabled failed"

    invoke-virtual {p1, p2, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 631
    invoke-virtual {p3, p0}, Lcom/android/server/thread/OperationReceiverWrapper;->onError(Ljava/lang/Throwable;)V

    return-void
.end method

.method private setInfraLinkDnsServers(Ljava/util/List;)V
    .registers 5

    .line 1589
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mInfraLinkState:Lcom/android/server/thread/openthread/InfraLinkState;

    iget-object v0, v0, Lcom/android/server/thread/openthread/InfraLinkState;->dnsServers:Ljava/util/List;

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    return-void

    .line 1593
    :cond_b
    :try_start_b
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->getOtDaemon()Lcom/android/server/thread/openthread/IOtDaemon;

    move-result-object p0

    new-instance v0, Lcom/android/server/thread/ThreadNetworkControllerService$LoggingOtStatusReceiver;

    const-string v1, "setInfraLinkDnsServers"

    invoke-direct {v0, v1}, Lcom/android/server/thread/ThreadNetworkControllerService$LoggingOtStatusReceiver;-><init>(Ljava/lang/String;)V

    .line 1594
    invoke-interface {p0, p1, v0}, Lcom/android/server/thread/openthread/IOtDaemon;->setInfraLinkDnsServers(Ljava/util/List;Lcom/android/server/thread/openthread/IOtStatusReceiver;)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_19} :catch_1a
    .catch Landroid/net/thread/ThreadNetworkException; {:try_start_b .. :try_end_19} :catch_1a

    return-void

    :catch_1a
    move-exception p0

    .line 1597
    sget-object v0, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to set infra link DNS servers "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private setInfraLinkInterfaceName(Ljava/lang/String;)V
    .registers 5

    .line 1553
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mInfraLinkState:Lcom/android/server/thread/openthread/InfraLinkState;

    iget-object v0, v0, Lcom/android/server/thread/openthread/InfraLinkState;->interfaceName:Ljava/lang/String;

    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_40

    :cond_b
    if-eqz p1, :cond_1c

    .line 1559
    :try_start_d
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mInfraIfController:Lcom/android/server/thread/InfraInterfaceController;

    invoke-virtual {v0, p1}, Lcom/android/server/thread/InfraInterfaceController;->createIcmp6Socket(Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object v0
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_13} :catch_14

    goto :goto_1d

    :catch_14
    move-exception v0

    .line 1561
    sget-object v1, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v2, "Failed to create ICMPv6 socket on infra network interface"

    invoke-virtual {v1, v2, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1c
    const/4 v0, 0x0

    .line 1565
    :goto_1d
    :try_start_1d
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->getOtDaemon()Lcom/android/server/thread/openthread/IOtDaemon;

    move-result-object p0

    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$LoggingOtStatusReceiver;

    const-string v2, "setInfraLinkInterfaceName"

    invoke-direct {v1, v2}, Lcom/android/server/thread/ThreadNetworkControllerService$LoggingOtStatusReceiver;-><init>(Ljava/lang/String;)V

    .line 1566
    invoke-interface {p0, p1, v0, v1}, Lcom/android/server/thread/openthread/IOtDaemon;->setInfraLinkInterfaceName(Ljava/lang/String;Landroid/os/ParcelFileDescriptor;Lcom/android/server/thread/openthread/IOtStatusReceiver;)V
    :try_end_2b
    .catch Landroid/os/RemoteException; {:try_start_1d .. :try_end_2b} :catch_2c
    .catch Landroid/net/thread/ThreadNetworkException; {:try_start_1d .. :try_end_2b} :catch_2c

    goto :goto_40

    :catch_2c
    move-exception p0

    .line 1571
    sget-object v0, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to set infra link interface name "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_40
    return-void
.end method

.method private setInfraLinkNat64Prefix(Ljava/lang/String;)V
    .registers 5

    .line 1576
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mInfraLinkState:Lcom/android/server/thread/openthread/InfraLinkState;

    iget-object v0, v0, Lcom/android/server/thread/openthread/InfraLinkState;->nat64Prefix:Ljava/lang/String;

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    return-void

    .line 1580
    :cond_b
    :try_start_b
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->getOtDaemon()Lcom/android/server/thread/openthread/IOtDaemon;

    move-result-object p0

    new-instance v0, Lcom/android/server/thread/ThreadNetworkControllerService$LoggingOtStatusReceiver;

    const-string v1, "setInfraLinkNat64Prefix"

    invoke-direct {v0, v1}, Lcom/android/server/thread/ThreadNetworkControllerService$LoggingOtStatusReceiver;-><init>(Ljava/lang/String;)V

    .line 1581
    invoke-interface {p0, p1, v0}, Lcom/android/server/thread/openthread/IOtDaemon;->setInfraLinkNat64Prefix(Ljava/lang/String;Lcom/android/server/thread/openthread/IOtStatusReceiver;)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_19} :catch_1a
    .catch Landroid/net/thread/ThreadNetworkException; {:try_start_b .. :try_end_19} :catch_1a

    return-void

    :catch_1a
    move-exception p0

    .line 1584
    sget-object v0, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to set infra link NAT64 prefix "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private setInfraLinkState(Lcom/android/server/thread/openthread/InfraLinkState;)V
    .registers 5

    .line 1542
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mInfraLinkState:Lcom/android/server/thread/openthread/InfraLinkState;

    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 1545
    :cond_9
    sget-object v0, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Infra link state changed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mInfraLinkState:Lcom/android/server/thread/openthread/InfraLinkState;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " -> "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 1546
    iget-object v0, p1, Lcom/android/server/thread/openthread/InfraLinkState;->interfaceName:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->setInfraLinkInterfaceName(Ljava/lang/String;)V

    .line 1547
    iget-object v0, p1, Lcom/android/server/thread/openthread/InfraLinkState;->nat64Prefix:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->setInfraLinkNat64Prefix(Ljava/lang/String;)V

    .line 1548
    iget-object v0, p1, Lcom/android/server/thread/openthread/InfraLinkState;->dnsServers:Ljava/util/List;

    invoke-direct {p0, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->setInfraLinkDnsServers(Ljava/util/List;)V

    .line 1549
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mInfraLinkState:Lcom/android/server/thread/openthread/InfraLinkState;

    return-void
.end method

.method private setTestNetworkAsUpstreamInternal(Ljava/lang/String;Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V
    .registers 4

    .line 1496
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->checkOnHandlerThread()V

    if-eqz p1, :cond_b

    .line 1500
    new-instance v0, Landroid/net/TestNetworkSpecifier;

    invoke-direct {v0, p1}, Landroid/net/TestNetworkSpecifier;-><init>(Ljava/lang/String;)V

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    .line 1503
    :goto_c
    iget-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mUpstreamTestNetworkSpecifier:Landroid/net/TestNetworkSpecifier;

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_25

    .line 1504
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->cancelRequestUpstreamNetwork()V

    .line 1505
    iput-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mUpstreamTestNetworkSpecifier:Landroid/net/TestNetworkSpecifier;

    .line 1506
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->newUpstreamNetworkRequest()Landroid/net/NetworkRequest;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mUpstreamNetworkRequest:Landroid/net/NetworkRequest;

    .line 1507
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->requestUpstreamNetwork()V

    .line 1508
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->sendLocalNetworkConfig()V

    .line 1511
    :cond_25
    :try_start_25
    invoke-interface {p2}, Landroid/net/connectivity/android/net/thread/IOperationReceiver;->onSuccess()V
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_25 .. :try_end_28} :catch_28

    :catch_28
    return-void
.end method

.method private shouldEnableThread()Z
    .registers 2

    .line 812
    iget-boolean v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mForceStopOtDaemonEnabled:Z

    if-nez v0, :cond_1a

    iget-boolean v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mUserRestricted:Z

    if-nez v0, :cond_1a

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mPersistentSettings:Lcom/android/server/thread/ThreadPersistentSettings;

    sget-object v0, Lcom/android/server/thread/ThreadPersistentSettings;->KEY_THREAD_ENABLED:Lcom/android/server/thread/ThreadPersistentSettings$Key;

    .line 814
    invoke-virtual {p0, v0}, Lcom/android/server/thread/ThreadPersistentSettings;->get(Lcom/android/server/thread/ThreadPersistentSettings$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_1a

    const/4 p0, 0x1

    return p0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method

.method private unregisterConfigurationCallbackInternal(Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;)V
    .registers 3

    .line 746
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->checkOnHandlerThread()V

    .line 747
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mConfigurationReceivers:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    return-void

    .line 750
    :cond_c
    invoke-interface {p1}, Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mConfigurationReceivers:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/IBinder$DeathRecipient;

    const/4 p1, 0x0

    invoke-interface {v0, p0, p1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    return-void
.end method

.method private unregisterThreadNetwork()V
    .registers 3

    .line 1010
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mNetworkAgent:Landroid/net/NetworkAgent;

    if-nez v0, :cond_5

    return-void

    .line 1016
    :cond_5
    sget-object v0, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v1, "Unregistering Thread network agent"

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->v(Ljava/lang/String;)V

    .line 1018
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mNetworkAgent:Landroid/net/NetworkAgent;

    invoke-virtual {v0}, Landroid/net/NetworkAgent;->unregister()V

    const/4 v0, 0x0

    .line 1019
    iput-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mNetworkAgent:Landroid/net/NetworkAgent;

    return-void
.end method

.method private unregisterThreadNetworkCallback()V
    .registers 3

    .line 925
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mThreadNetworkCallback:Lcom/android/server/thread/ThreadNetworkControllerService$ThreadNetworkCallback;

    if-nez v0, :cond_5

    return-void

    .line 928
    :cond_5
    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v1, v0}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    const/4 v0, 0x0

    .line 929
    iput-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mThreadNetworkCallback:Lcom/android/server/thread/ThreadNetworkControllerService$ThreadNetworkCallback;

    return-void
.end method


# virtual methods
.method public activateEphemeralKeyMode(JLandroid/net/connectivity/android/net/thread/IOperationReceiver;)V
    .registers 6

    .line 1029
    const-string v0, "android.permission.THREAD_NETWORK_PRIVILEGED"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->enforceAllPermissionsGranted([Ljava/lang/String;)V

    .line 1031
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;JLandroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public createRandomizedDataset(Ljava/lang/String;Landroid/net/connectivity/android/net/thread/IActiveOperationalDatasetReceiver;)V
    .registers 5

    .line 1083
    new-instance v0, Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;

    invoke-direct {v0, p2}, Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;-><init>(Landroid/net/connectivity/android/net/thread/IActiveOperationalDatasetReceiver;)V

    .line 1085
    iget-object p2, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1, v0}, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;Ljava/lang/String;Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;)V

    invoke-virtual {p2, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public deactivateEphemeralKeyMode(Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V
    .registers 4

    .line 1057
    const-string v0, "android.permission.THREAD_NETWORK_PRIVILEGED"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->enforceAllPermissionsGranted([Ljava/lang/String;)V

    .line 1059
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda14;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method forceStopOtDaemonForTest(ZLandroid/net/connectivity/android/net/thread/IOperationReceiver;)V
    .registers 5

    .line 556
    const-string v0, "android.permission.THREAD_NETWORK_PRIVILEGED"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->enforceAllPermissionsGranted([Ljava/lang/String;)V

    .line 558
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda16;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;ZLandroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public getThreadVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x4

    return p0
.end method

.method public initialize()V
    .registers 3

    .line 519
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda22;

    invoke-direct {v1, p0}, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda22;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public join(Landroid/net/thread/ActiveOperationalDataset;Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V
    .registers 5

    .line 1354
    const-string v0, "android.permission.THREAD_NETWORK_PRIVILEGED"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->enforceAllPermissionsGranted([Ljava/lang/String;)V

    .line 1356
    new-instance v0, Lcom/android/server/thread/OperationReceiverWrapper;

    invoke-direct {v0, p2}, Lcom/android/server/thread/OperationReceiverWrapper;-><init>(Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    .line 1357
    iget-object p2, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, v0}, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/thread/ActiveOperationalDataset;Lcom/android/server/thread/OperationReceiverWrapper;)V

    invoke-virtual {p2, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method joinWithSpecifier(Landroid/net/thread/ThreadNetworkSpecifier;Landroid/os/OutcomeReceiver;)V
    .registers 5

    .line 1382
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda18;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/thread/ThreadNetworkSpecifier;Landroid/os/OutcomeReceiver;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public leave(Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V
    .registers 3

    const/4 v0, 0x1

    .line 1432
    invoke-direct {p0, v0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->leave(ZLandroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    return-void
.end method

.method public registerConfigurationCallback(Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;)V
    .registers 4

    .line 715
    const-string v0, "android.permission.THREAD_NETWORK_PRIVILEGED"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->enforceAllPermissionsGranted([Ljava/lang/String;)V

    .line 716
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public registerOperationalDatasetCallback(Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;)V
    .registers 4

    .line 1248
    const-string v0, "android.permission.ACCESS_NETWORK_STATE"

    const-string v1, "android.permission.THREAD_NETWORK_PRIVILEGED"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->enforceAllPermissionsGranted([Ljava/lang/String;)V

    .line 1250
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public registerStateCallback(Landroid/net/connectivity/android/net/thread/IStateCallback;)V
    .registers 5

    .line 1228
    const-string v0, "android.permission.ACCESS_NETWORK_STATE"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->enforceAllPermissionsGranted([Ljava/lang/String;)V

    .line 1229
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.THREAD_NETWORK_PRIVILEGED"

    .line 1230
    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_15

    const/4 v0, 0x1

    goto :goto_16

    :cond_15
    const/4 v0, 0x0

    .line 1233
    :goto_16
    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/connectivity/android/net/thread/IStateCallback;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public runOtCtlCommand(Ljava/lang/String;ZLandroid/net/connectivity/android/net/thread/IOutputReceiver;)V
    .registers 6

    .line 1673
    const-string v0, "android.permission.THREAD_NETWORK_PRIVILEGED"

    const-string v1, "android.permission.THREAD_NETWORK_TESTING"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->enforceAllPermissionsGranted([Ljava/lang/String;)V

    .line 1676
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda10;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;Ljava/lang/String;ZLandroid/net/connectivity/android/net/thread/IOutputReceiver;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public scheduleMigration(Landroid/net/thread/PendingOperationalDataset;Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V
    .registers 5

    .line 1409
    const-string v0, "android.permission.THREAD_NETWORK_PRIVILEGED"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->enforceAllPermissionsGranted([Ljava/lang/String;)V

    .line 1411
    new-instance v0, Lcom/android/server/thread/OperationReceiverWrapper;

    invoke-direct {v0, p2}, Lcom/android/server/thread/OperationReceiverWrapper;-><init>(Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    .line 1412
    iget-object p2, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0, p1, v0}, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda13;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/thread/PendingOperationalDataset;Lcom/android/server/thread/OperationReceiverWrapper;)V

    invoke-virtual {p2, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public scheduleMigrationInternal(Landroid/net/thread/PendingOperationalDataset;Lcom/android/server/thread/OperationReceiverWrapper;)V
    .registers 4

    .line 1418
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->checkOnHandlerThread()V

    .line 1421
    :try_start_3
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->getOtDaemon()Lcom/android/server/thread/openthread/IOtDaemon;

    move-result-object v0

    .line 1423
    invoke-virtual {p1}, Landroid/net/thread/PendingOperationalDataset;->toThreadTlvs()[B

    move-result-object p1

    invoke-direct {p0, p2}, Lcom/android/server/thread/ThreadNetworkControllerService;->newOtStatusReceiver(Lcom/android/server/thread/OperationReceiverWrapper;)Lcom/android/server/thread/openthread/IOtStatusReceiver;

    move-result-object p0

    .line 1422
    invoke-interface {v0, p1, p0}, Lcom/android/server/thread/openthread/IOtDaemon;->scheduleMigration([BLcom/android/server/thread/openthread/IOtStatusReceiver;)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_12} :catch_13
    .catch Landroid/net/thread/ThreadNetworkException; {:try_start_3 .. :try_end_12} :catch_13

    return-void

    :catch_13
    move-exception p0

    .line 1425
    sget-object p1, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v0, "otDaemon.scheduleMigration failed"

    invoke-virtual {p1, v0, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1426
    invoke-virtual {p2, p0}, Lcom/android/server/thread/OperationReceiverWrapper;->onError(Ljava/lang/Throwable;)V

    return-void
.end method

.method public setChannelMaxPowers([Landroid/net/connectivity/android/net/thread/ChannelMaxPower;Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V
    .registers 5

    .line 1520
    const-string v0, "android.permission.THREAD_NETWORK_PRIVILEGED"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->enforceAllPermissionsGranted([Ljava/lang/String;)V

    .line 1522
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda17;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda17;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;[Landroid/net/connectivity/android/net/thread/ChannelMaxPower;Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setConfiguration(Landroid/net/thread/ThreadConfiguration;Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V
    .registers 5

    .line 638
    const-string v0, "android.permission.THREAD_NETWORK_PRIVILEGED"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->enforceAllPermissionsGranted([Ljava/lang/String;)V

    .line 639
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/thread/ThreadConfiguration;Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setCountryCode(Ljava/lang/String;Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V
    .registers 5

    .line 1460
    const-string v0, "android.permission.THREAD_NETWORK_PRIVILEGED"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->enforceAllPermissionsGranted([Ljava/lang/String;)V

    .line 1462
    new-instance v0, Lcom/android/server/thread/OperationReceiverWrapper;

    invoke-direct {v0, p2}, Lcom/android/server/thread/OperationReceiverWrapper;-><init>(Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    .line 1463
    iget-object p2, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda23;

    invoke-direct {v1, p0, p1, v0}, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda23;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;Ljava/lang/String;Lcom/android/server/thread/OperationReceiverWrapper;)V

    invoke-virtual {p2, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setEnabled(ZLandroid/net/connectivity/android/net/thread/IOperationReceiver;)V
    .registers 5

    .line 598
    const-string v0, "android.permission.THREAD_NETWORK_PRIVILEGED"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->enforceAllPermissionsGranted([Ljava/lang/String;)V

    .line 600
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;ZLandroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method setTestNetworkAgent(Landroid/net/NetworkAgent;)V
    .registers 2

    .line 935
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mTestNetworkAgent:Landroid/net/NetworkAgent;

    return-void
.end method

.method public setTestNetworkAsUpstream(Ljava/lang/String;Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V
    .registers 6

    .line 1488
    const-string v0, "android.permission.THREAD_NETWORK_PRIVILEGED"

    const-string v1, "android.permission.NETWORK_SETTINGS"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->enforceAllPermissionsGranted([Ljava/lang/String;)V

    .line 1490
    sget-object v0, Lcom/android/server/thread/ThreadNetworkControllerService;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setTestNetworkAsUpstream: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 1491
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;Ljava/lang/String;Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public unregisterConfigurationCallback(Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;)V
    .registers 4

    .line 741
    const-string v0, "android.permission.THREAD_NETWORK_PRIVILEGED"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->enforceAllPermissionsGranted([Ljava/lang/String;)V

    .line 742
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda15;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/connectivity/android/net/thread/IConfigurationReceiver;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public unregisterOperationalDatasetCallback(Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;)V
    .registers 4

    .line 1256
    const-string v0, "android.permission.ACCESS_NETWORK_STATE"

    const-string v1, "android.permission.THREAD_NETWORK_PRIVILEGED"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->enforceAllPermissionsGranted([Ljava/lang/String;)V

    .line 1258
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda11;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/connectivity/android/net/thread/IOperationalDatasetCallback;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public unregisterStateCallback(Landroid/net/connectivity/android/net/thread/IStateCallback;)V
    .registers 4

    .line 1241
    const-string v0, "android.permission.ACCESS_NETWORK_STATE"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->enforceAllPermissionsGranted([Ljava/lang/String;)V

    .line 1242
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/connectivity/android/net/thread/IStateCallback;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
