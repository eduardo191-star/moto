.class public Lcom/android/server/wifi/aware/WifiAwareStateManager;
.super Ljava/lang/Object;
.source "WifiAwareStateManager.java"

# interfaces
.implements Lcom/android/server/wifi/aware/WifiAwareShellCommand$DelegatedShellCommand;


# static fields
.field private static final ALL_ZERO_MAC:[B

.field public static final HAL_BOOTSTRAPPING_CONFIRM_TIMEOUT_TAG:Ljava/lang/String; = "WifiAwareStateManager HAL Bootstrapping Confirm Timeout"

.field public static final HAL_COMMAND_TIMEOUT_TAG:Ljava/lang/String; = "WifiAwareStateManager HAL Command Timeout"

.field public static final HAL_DATA_PATH_CONFIRM_TIMEOUT_TAG:Ljava/lang/String; = "WifiAwareStateManager HAL Data Path Confirm Timeout"

.field public static final HAL_PAIRING_CONFIRM_TIMEOUT_TAG:Ljava/lang/String; = "WifiAwareStateManager HAL Pairing Confirm Timeout"

.field public static final HAL_SEND_MESSAGE_TIMEOUT_TAG:Ljava/lang/String; = "WifiAwareStateManager HAL Send Message Timeout"

.field private static final sSmToString:Landroid/util/SparseArray;


# instance fields
.field private final mActiveNdps:Landroid/util/SparseArray;

.field private mAwareBand5InstantCommunicationChannelFreq:I

.field private mAwareIsDisabling:Z

.field private mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

.field private final mBootstrappingRequest:Landroid/util/SparseArray;

.field private volatile mCapabilities:Lcom/android/server/wifi/aware/Capabilities;

.field private final mClients:Landroid/util/SparseArray;

.field private mClusterEventType:I

.field private mClusterId:[B

.field private mClusterIdInt:I

.field private mContext:Landroid/content/Context;

.field private mCurrentAwareConfiguration:Landroid/net/wifi/aware/ConfigRequest;

.field private mCurrentDiscoveryInterfaceMac:[B

.field private mCurrentIdentityNotification:Z

.field private mCurrentRangingEnabled:Z

.field private mCurrentUserId:I

.field public mDataPathMgr:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

.field private final mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

.field private mHandler:Landroid/os/Handler;

.field private mInstantCommModeClientRequest:I

.field private mInstantCommModeGlobalEnable:Z

.field private mInterfaceConflictMgr:Lcom/android/server/wifi/InterfaceConflictManager;

.field private mMaxNdpSessionLimit:I

.field private mNdiName:Ljava/lang/String;

.field private final mOpportunisticSet:Ljava/util/Set;

.field private mOverrideInstantMode:I

.field private final mPairingConfigManager:Lcom/android/server/wifi/aware/PairingConfigManager;

.field private final mPairingRequest:Landroid/util/SparseArray;

.field private final mPendingRequest:Landroid/util/SparseIntArray;

.field private mPowerManager:Landroid/os/PowerManager;

.field private final mSettableParameters:Ljava/util/Map;

.field private final mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

.field private mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

.field private mStartTime:J

.field private volatile mUsageEnabled:Z

.field private mVdbg:Z

.field private mVerboseLoggingEnabled:Z

.field private mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;

.field private mWifiAwareNativeManager:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

.field private mWifiAwarePullAtomCallback:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwarePullAtomCallback;

.field private final mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;

.field private mWifiManager:Landroid/net/wifi/WifiManager;

.field private mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;


# direct methods
.method public static synthetic $r8$lambda$3pRqJX-AguEKv93pMHE86fN1hv0(Lcom/android/server/wifi/aware/WifiAwareStateManager;ILandroid/net/wifi/IIntegerListener;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->lambda$getMasterPreference$8(ILandroid/net/wifi/IIntegerListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$8UycvBt_lEQa6YyuJSxljmq2ixY(Lcom/android/server/wifi/aware/WifiAwareStateManager;ZLjava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->lambda$setOpportunisticPackage$9(ZLjava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$AZWZWZZy0jSf-qb06KTiqw9sdPo(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/net/wifi/IListListener;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->lambda$getPairedDevices$6(Landroid/net/wifi/IListListener;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$IxzX20ZfrO4LTyDvXWjF7OQeFX4(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/net/wifi/aware/AwareParams;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->lambda$setAwareParams$3(Landroid/net/wifi/aware/AwareParams;)V

    return-void
.end method

.method public static synthetic $r8$lambda$MlP7omc3PIG8QUFt1BBW8u8ymo4(Lcom/android/server/wifi/aware/WifiAwareStateManager;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->lambda$setMasterPreference$7(II)V

    return-void
.end method

.method public static synthetic $r8$lambda$OiRrgC5zHoKBOrE5yI_1rZHxCns(Lcom/android/server/wifi/aware/WifiAwareStateManager;I)Ljava/util/List;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->lambda$onCommand$0(I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$S8ySAKgoDmLCDvWtWJAU6YxYw9Y(Lcom/android/server/wifi/aware/WifiAwareStateManager;Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Boolean;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->lambda$startLate$1(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic $r8$lambda$VLjgCECxT90Qvafe7K6eFF7O-60(Lcom/android/server/wifi/aware/WifiAwareStateManager;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->lambda$removePairedDevice$5(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$XM4Quv9M_dQ37ExkOA1KSEPR044(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Ljava/util/List;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->lambda$getAwareInstantCommunicationChannel$11()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$YfqWvek6BaccR-rCytyUZmPhi-s(Lcom/android/server/wifi/aware/WifiAwareStateManager;I[ILandroid/net/wifi/aware/IWifiAwareMacAddressProvider;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->lambda$requestMacAddresses$2(I[ILandroid/net/wifi/aware/IWifiAwareMacAddressProvider;)V

    return-void
.end method

.method public static synthetic $r8$lambda$rGoVzjIvRcfcnLr5awHzCHCoWWE(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/net/wifi/IBooleanListener;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->lambda$isOpportunistic$10(Landroid/net/wifi/IBooleanListener;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$wXt4flZ__PApHhdL9Kykme1NOSM(Lcom/android/server/wifi/aware/WifiAwareStateManager;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->lambda$resetPairedDevices$4(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmActiveNdps(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Landroid/util/SparseArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mActiveNdps:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAwareIsDisabling(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareIsDisabling:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmAwareMetrics(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Lcom/android/server/wifi/aware/WifiAwareMetrics;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCapabilities(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Lcom/android/server/wifi/aware/Capabilities;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCapabilities:Lcom/android/server/wifi/aware/Capabilities;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmClients(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Landroid/util/SparseArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmInterfaceConflictMgr(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Lcom/android/server/wifi/InterfaceConflictManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mInterfaceConflictMgr:Lcom/android/server/wifi/InterfaceConflictManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNdiName(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mNdiName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOpportunisticSet(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Ljava/util/Set;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mOpportunisticSet:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStartTime(Lcom/android/server/wifi/aware/WifiAwareStateManager;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mStartTime:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmVdbg(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiAwareNativeApi(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Lcom/android/server/wifi/aware/WifiAwareNativeApi;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiAwareNativeManager(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Lcom/android/server/wifi/aware/WifiAwareNativeManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiAwareNativeManager:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Lcom/android/server/wifi/WifiInjector;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiManager(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Landroid/net/wifi/WifiManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiManager:Landroid/net/wifi/WifiManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiPermissionsUtil(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Lcom/android/server/wifi/util/WifiPermissionsUtil;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmAwareBand5InstantCommunicationChannelFreq(Lcom/android/server/wifi/aware/WifiAwareStateManager;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareBand5InstantCommunicationChannelFreq:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmAwareIsDisabling(Lcom/android/server/wifi/aware/WifiAwareStateManager;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareIsDisabling:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmStartTime(Lcom/android/server/wifi/aware/WifiAwareStateManager;J)V
    .registers 3

    .line 0
    iput-wide p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mStartTime:J

    return-void
.end method

.method static bridge synthetic -$$Nest$mcleanupNdi(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->cleanupNdi()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mconnectLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SIIILjava/lang/String;Ljava/lang/String;Landroid/net/wifi/aware/IWifiAwareEventCallback;Landroid/net/wifi/aware/ConfigRequest;ZLjava/lang/Object;ZZI)Z
    .registers 14

    .line 0
    invoke-direct/range {p0 .. p13}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->connectLocal(SIIILjava/lang/String;Ljava/lang/String;Landroid/net/wifi/aware/IWifiAwareEventCallback;Landroid/net/wifi/aware/ConfigRequest;ZLjava/lang/Object;ZZI)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mdisableUsageLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SZ)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->disableUsageLocal(SZ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdisconnectLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SI)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->disconnectLocal(SI)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$menableUsageLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->enableUsageLocal()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mendDataPathLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SI)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->endDataPathLocal(SI)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mendPairingLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SI)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->endPairingLocal(SI)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mgetClientSessionForPubSubId(Lcom/android/server/wifi/aware/WifiAwareStateManager;I)Landroid/util/Pair;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getClientSessionForPubSubId(I)Landroid/util/Pair;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhandleLocationModeDisabled(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->handleLocationModeDisabled()V

    return-void
.end method

.method static bridge synthetic -$$Nest$minitiateBootstrappingRequestLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SIIII[BZ[B)Z
    .registers 9

    .line 0
    invoke-direct/range {p0 .. p8}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->initiateBootstrappingRequestLocal(SIIII[BZ[B)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$minitiateDataPathSetupLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SLandroid/net/wifi/aware/WifiAwareNetworkSpecifier;III[BLjava/lang/String;Z[BIILandroid/net/wifi/aware/AwareDataPathRequest;)Z
    .registers 13

    .line 0
    invoke-direct/range {p0 .. p12}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->initiateDataPathSetupLocal(SLandroid/net/wifi/aware/WifiAwareNetworkSpecifier;III[BLjava/lang/String;Z[BIILandroid/net/wifi/aware/AwareDataPathRequest;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$minitiateNanPairingRequestLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SIIILjava/lang/String;II[BI)Z
    .registers 10

    .line 0
    invoke-direct/range {p0 .. p9}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->initiateNanPairingRequestLocal(SIIILjava/lang/String;II[BI)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$monAwareDownLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onAwareDownLocal()V

    return-void
.end method

.method static bridge synthetic -$$Nest$monBootStrappingConfirmReceivedLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;IIII[B)Z
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onBootStrappingConfirmReceivedLocal(IIII[B)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$monBootstrappingRequestReceivedLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;II[BII[B)V
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onBootstrappingRequestReceivedLocal(II[BII[B)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monCapabilitiesUpdatedResponseLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Lcom/android/server/wifi/aware/Capabilities;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onCapabilitiesUpdatedResponseLocal(Lcom/android/server/wifi/aware/Capabilities;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monClusterChangeLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;I[B)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onClusterChangeLocal(I[B)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monConfigCompletedLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onConfigCompletedLocal(Landroid/os/Message;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monConfigFailedLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onConfigFailedLocal(Landroid/os/Message;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monCreateDataPathInterfaceResponseLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;ZI)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onCreateDataPathInterfaceResponseLocal(Landroid/os/Message;ZI)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monDataPathConfirmLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;I[BZI[BLjava/util/List;)Z
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onDataPathConfirmLocal(I[BZI[BLjava/util/List;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$monDataPathRequestLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;I[BI[B)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onDataPathRequestLocal(I[BI[B)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monDeleteDataPathInterfaceResponseLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;ZI)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onDeleteDataPathInterfaceResponseLocal(Landroid/os/Message;ZI)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monDisableResponseLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onDisableResponseLocal(Landroid/os/Message;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monEndPathEndResponseLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;ZI)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onEndPathEndResponseLocal(Landroid/os/Message;ZI)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monInitiateBootStrappingResponseFailLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onInitiateBootStrappingResponseFailLocal(Landroid/os/Message;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monInitiateBootstrappingResponseSuccessLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;I)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onInitiateBootstrappingResponseSuccessLocal(Landroid/os/Message;I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$monInitiateDataPathResponseFailLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onInitiateDataPathResponseFailLocal(Landroid/os/Message;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monInitiateDataPathResponseSuccessLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;I)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onInitiateDataPathResponseSuccessLocal(Landroid/os/Message;I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$monInitiatePairingResponseFailLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onInitiatePairingResponseFailLocal(Landroid/os/Message;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monInitiatePairingResponseSuccessLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;I)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onInitiatePairingResponseSuccessLocal(Landroid/os/Message;I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$monInterfaceAddressChangeLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;[B)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onInterfaceAddressChangeLocal([B)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monMatchExpiredLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onMatchExpiredLocal(II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monMatchLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;II[B[B[BIII[B[B[BLandroid/net/wifi/aware/AwarePairingConfig;Ljava/util/List;)V
    .registers 14

    .line 0
    invoke-direct/range {p0 .. p13}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onMatchLocal(II[B[B[BIII[B[B[BLandroid/net/wifi/aware/AwarePairingConfig;Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monMessageReceivedLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;II[B[B)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onMessageReceivedLocal(II[B[B)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monMessageSendFailLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onMessageSendFailLocal(Landroid/os/Message;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monMessageSendSuccessLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onMessageSendSuccessLocal(Landroid/os/Message;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monPairingConfirmReceivedLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;IZIIZLcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;)Z
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onPairingConfirmReceivedLocal(IZIIZLcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$monPairingEndResponseLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;ZI)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onPairingEndResponseLocal(Landroid/os/Message;ZI)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monPairingRequestReceivedLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;II[BII[B[B)V
    .registers 8

    .line 0
    invoke-direct/range {p0 .. p7}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onPairingRequestReceivedLocal(II[BII[B[B)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monRangingResultsReceivedLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Ljava/util/List;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onRangingResultsReceivedLocal(Ljava/util/List;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monRespondToBootStrappingRequestSuccessLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onRespondToBootStrappingRequestSuccessLocal(Landroid/os/Message;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monRespondToDataPathSetupRequestResponseLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;ZI)Z
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onRespondToDataPathSetupRequestResponseLocal(Landroid/os/Message;ZI)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$monRespondToPairingIndicationResponseFail(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onRespondToPairingIndicationResponseFail(Landroid/os/Message;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monRespondToPairingIndicationResponseSuccessLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onRespondToPairingIndicationResponseSuccessLocal(Landroid/os/Message;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$monResumeResponseLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;ZI)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onResumeResponseLocal(Landroid/os/Message;ZI)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monSessionConfigFailLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;ZI)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onSessionConfigFailLocal(Landroid/os/Message;ZI)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monSessionConfigSuccessLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;BZ)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onSessionConfigSuccessLocal(Landroid/os/Message;BZ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monSessionTerminatedLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;IZI)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onSessionTerminatedLocal(IZI)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monSuspendResponseLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;ZI)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onSuspendResponseLocal(Landroid/os/Message;ZI)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monSuspensionModeChangedLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onSuspensionModeChangedLocal(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpublishLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SILandroid/net/wifi/aware/PublishConfig;Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;)Z
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->publishLocal(SILandroid/net/wifi/aware/PublishConfig;Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mreconfigureLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;S)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->reconfigureLocal(S)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mrecordHalApiCall(Lcom/android/server/wifi/aware/WifiAwareStateManager;IIJ)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->recordHalApiCall(IIJ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrespondToBootstrappingRequestLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SIIIIZI)Z
    .registers 8

    .line 0
    invoke-direct/range {p0 .. p7}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->respondToBootstrappingRequestLocal(SIIIIZI)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mrespondToDataPathRequestLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SZILjava/lang/String;[BZLandroid/net/wifi/aware/WifiAwareNetworkSpecifier;[BIIILandroid/net/wifi/aware/AwareDataPathRequest;)Z
    .registers 13

    .line 0
    invoke-direct/range {p0 .. p12}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->respondToDataPathRequestLocal(SZILjava/lang/String;[BZLandroid/net/wifi/aware/WifiAwareNetworkSpecifier;[BIIILandroid/net/wifi/aware/AwareDataPathRequest;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mrespondToPairingRequestLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SIIIIZI[BLjava/lang/String;II)Z
    .registers 12

    .line 0
    invoke-direct/range {p0 .. p11}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->respondToPairingRequestLocal(SIIIIZI[BLjava/lang/String;II)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mresumeSessionLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SII)Z
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->resumeSessionLocal(SII)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$msendAwareResourcesChangedBroadcast(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->sendAwareResourcesChangedBroadcast()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendAwareStateChangedBroadcast(Lcom/android/server/wifi/aware/WifiAwareStateManager;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->sendAwareStateChangedBroadcast(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendFollowonMessageLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SIII[BI)Z
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->sendFollowonMessageLocal(SIII[BI)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$msubscribeLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SILandroid/net/wifi/aware/SubscribeConfig;Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;)Z
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->subscribeLocal(SILandroid/net/wifi/aware/SubscribeConfig;Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$msuspendSessionLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SII)Z
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->suspendSessionLocal(SII)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mterminateSessionLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->terminateSessionLocal(II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtransmitNextMessage(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->transmitNextMessage()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdatePublishLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SIILandroid/net/wifi/aware/PublishConfig;)Z
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->updatePublishLocal(SIILandroid/net/wifi/aware/PublishConfig;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mupdateSubscribeLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SIILandroid/net/wifi/aware/SubscribeConfig;)Z
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->updateSubscribeLocal(SIILandroid/net/wifi/aware/SubscribeConfig;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 5

    const/4 v0, 0x1

    .line 297
    new-array v0, v0, [Ljava/lang/Class;

    const/4 v1, 0x0

    const-class v2, Lcom/android/server/wifi/aware/WifiAwareStateManager;

    aput-object v2, v0, v1

    const-string v1, "RESPONSE_TYPE"

    const-string v2, "NOTIFICATION_TYPE"

    const-string v3, "MESSAGE_TYPE"

    const-string v4, "COMMAND_TYPE"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/MessageUtils;->findMessageNames([Ljava/lang/Class;[Ljava/lang/String;)Landroid/util/SparseArray;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->sSmToString:Landroid/util/SparseArray;

    const/4 v0, 0x6

    .line 414
    new-array v0, v0, [B

    fill-array-data v0, :array_24

    sput-object v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->ALL_ZERO_MAC:[B

    return-void

    nop

    :array_24
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method public constructor <init>(Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/aware/PairingConfigManager;)V
    .registers 7

    .line 469
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 165
    iput-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    .line 166
    iput-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    .line 378
    iput-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mUsageEnabled:Z

    .line 400
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    const/4 v1, 0x0

    .line 401
    iput-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentAwareConfiguration:Landroid/net/wifi/aware/ConfigRequest;

    .line 402
    iput-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentIdentityNotification:Z

    .line 403
    iput-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentRangingEnabled:Z

    .line 404
    iput-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mInstantCommModeGlobalEnable:Z

    .line 405
    iput v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mOverrideInstantMode:I

    .line 406
    iput v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mInstantCommModeClientRequest:I

    const/4 v2, -0x1

    .line 407
    iput v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClusterIdInt:I

    .line 409
    iput v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareBand5InstantCommunicationChannelFreq:I

    .line 415
    sget-object v3, Lcom/android/server/wifi/aware/WifiAwareStateManager;->ALL_ZERO_MAC:[B

    iput-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentDiscoveryInterfaceMac:[B

    .line 416
    iput-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClusterId:[B

    .line 417
    iput v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClusterEventType:I

    .line 420
    iput-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareIsDisabling:Z

    .line 421
    new-instance v2, Landroid/util/SparseArray;

    invoke-direct {v2}, Landroid/util/SparseArray;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPairingRequest:Landroid/util/SparseArray;

    .line 422
    new-instance v2, Landroid/util/SparseArray;

    invoke-direct {v2}, Landroid/util/SparseArray;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mBootstrappingRequest:Landroid/util/SparseArray;

    .line 423
    iput-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiAwarePullAtomCallback:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwarePullAtomCallback;

    .line 424
    new-instance v2, Landroid/util/SparseArray;

    invoke-direct {v2}, Landroid/util/SparseArray;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mActiveNdps:Landroid/util/SparseArray;

    .line 425
    new-instance v2, Landroid/util/SparseIntArray;

    invoke-direct {v2}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPendingRequest:Landroid/util/SparseIntArray;

    .line 426
    iput-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mNdiName:Ljava/lang/String;

    .line 429
    iput v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mMaxNdpSessionLimit:I

    .line 433
    sget-object v0, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    invoke-virtual {v0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentUserId:I

    .line 505
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSettableParameters:Ljava/util/Map;

    .line 507
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mOpportunisticSet:Ljava/util/Set;

    .line 470
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 471
    iput-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPairingConfigManager:Lcom/android/server/wifi/aware/PairingConfigManager;

    .line 472
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiGlobals()Lcom/android/server/wifi/WifiGlobals;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 473
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getDeviceConfigFacade()Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/server/wifi/DeviceConfigFacade;->getFeatureFlags()Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    .line 474
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getSettingsConfigStore()Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    .line 475
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onReset()V

    return-void
.end method

.method private cleanupNdi()V
    .registers 3

    .line 6280
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mActiveNdps:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-nez v0, :cond_12

    .line 6281
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mDataPathMgr:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mNdiName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->releaseNdi(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 6282
    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mNdiName:Ljava/lang/String;

    :cond_12
    return-void
.end method

.method private connectLocal(SIIILjava/lang/String;Ljava/lang/String;Landroid/net/wifi/aware/IWifiAwareEventCallback;Landroid/net/wifi/aware/ConfigRequest;ZLjava/lang/Object;ZZI)Z
    .registers 42

    move-object/from16 v1, p0

    move/from16 v4, p2

    move/from16 v3, p3

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move/from16 v11, p9

    move/from16 v0, p11

    move/from16 v2, p12

    move/from16 v6, p13

    .line 3954
    const-string v5, "Connect success for clientId:"

    const-string v12, "Connect failure for clientId:"

    iget-boolean v13, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    const-string v14, "WifiAwareStateManager"

    if-eqz v13, :cond_80

    .line 3955
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v15, "connectLocal(): transactionId="

    invoke-direct {v13, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v15, p1

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v16, v5

    const-string v5, ", clientId="

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", uid="

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", pid="

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v5, p4

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", callingPackage="

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", callback="

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ", configRequest="

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ", notifyIdentityChange="

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ", awareOffload"

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ", reEnableAware"

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v14, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_84

    :cond_80
    move/from16 v15, p1

    move-object/from16 v16, v5

    .line 3963
    :goto_84
    iget-boolean v5, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mUsageEnabled:Z

    const-string v13, "connectLocal onConnectFail(): RemoteException (FYI): "

    const/16 v18, 0x0

    const/4 v0, 0x1

    if-nez v5, :cond_ac

    .line 3964
    const-string v2, "connect(): called with mUsageEnabled=false"

    invoke-static {v14, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3966
    :try_start_92
    invoke-interface {v9, v0}, Landroid/net/wifi/aware/IWifiAwareEventCallback;->onConnectFail(I)V

    .line 3967
    iget-object v1, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    invoke-virtual {v1, v0, v6, v8, v3}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordAttachStatus(IILjava/lang/String;I)V
    :try_end_9a
    .catch Landroid/os/RemoteException; {:try_start_92 .. :try_end_9a} :catch_9b

    goto :goto_ab

    :catch_9b
    move-exception v0

    .line 3970
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_ab
    return v18

    .line 3975
    :cond_ac
    iget-object v5, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_c5

    .line 3976
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v0, "connectLocal: entry already exists for clientId="

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3979
    :cond_c5
    iget-boolean v0, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    if-eqz v0, :cond_e6

    .line 3980
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "mCurrentAwareConfiguration="

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentAwareConfiguration:Landroid/net/wifi/aware/ConfigRequest;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ", mCurrentIdentityNotification="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v5, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentIdentityNotification:Z

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3984
    :cond_e6
    invoke-direct {v1, v10}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mergeConfigRequests(Landroid/net/wifi/aware/ConfigRequest;)Landroid/net/wifi/aware/ConfigRequest;

    move-result-object v0

    if-nez v0, :cond_11d

    .line 3986
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "connectLocal: requested configRequest="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", incompatible with current configurations"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    .line 3989
    :try_start_103
    invoke-interface {v9, v0}, Landroid/net/wifi/aware/IWifiAwareEventCallback;->onConnectFail(I)V

    .line 3990
    iget-object v1, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    invoke-virtual {v1, v0, v6, v8, v3}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordAttachStatus(IILjava/lang/String;I)V
    :try_end_10b
    .catch Landroid/os/RemoteException; {:try_start_103 .. :try_end_10b} :catch_10c

    goto :goto_11c

    :catch_10c
    move-exception v0

    .line 3993
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_11c
    return v18

    .line 3996
    :cond_11d
    iget-boolean v5, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    if-eqz v5, :cond_132

    .line 3997
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v2, "connectLocal: merged="

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v14, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 4000
    :cond_132
    iget-object v2, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentAwareConfiguration:Landroid/net/wifi/aware/ConfigRequest;

    if-eqz v2, :cond_143

    invoke-virtual {v2, v0}, Landroid/net/wifi/aware/ConfigRequest;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_143

    iget-boolean v2, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentIdentityNotification:Z

    if-nez v2, :cond_146

    if-nez v11, :cond_143

    goto :goto_146

    :cond_143
    move-object v5, v14

    goto/16 :goto_201

    :cond_146
    :goto_146
    if-nez p12, :cond_143

    if-eqz p11, :cond_17a

    .line 4003
    invoke-direct {v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->isAwareOffloading()Z

    move-result v0

    if-nez v0, :cond_17a

    .line 4005
    :try_start_150
    iget-boolean v0, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    if-eqz v0, :cond_166

    .line 4006
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_166

    :catch_164
    move-exception v0

    goto :goto_16a

    .line 4008
    :cond_166
    :goto_166
    invoke-interface {v9, v4}, Landroid/net/wifi/aware/IWifiAwareEventCallback;->onConnectFail(I)V
    :try_end_169
    .catch Landroid/os/RemoteException; {:try_start_150 .. :try_end_169} :catch_164

    goto :goto_179

    .line 4010
    :goto_16a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_179
    return v18

    .line 4014
    :cond_17a
    new-instance v2, Lcom/android/server/wifi/aware/WifiAwareClientState;

    iget-object v3, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mContext:Landroid/content/Context;

    .line 4016
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    move-object v5, v14

    iget-object v14, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-object/from16 v15, p10

    move-object/from16 v27, v5

    move/from16 v17, v6

    move-object/from16 v0, v16

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v16, p11

    invoke-direct/range {v2 .. v17}, Lcom/android/server/wifi/aware/WifiAwareClientState;-><init>(Landroid/content/Context;IIILjava/lang/String;Ljava/lang/String;Landroid/net/wifi/aware/IWifiAwareEventCallback;Landroid/net/wifi/aware/ConfigRequest;ZJLcom/android/server/wifi/util/WifiPermissionsUtil;Ljava/lang/Object;ZI)V

    .line 4018
    iget-boolean v3, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    iget-boolean v5, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    invoke-virtual {v2, v3, v5}, Lcom/android/server/wifi/aware/WifiAwareClientState;->enableVerboseLogging(ZZ)V

    .line 4019
    iget v3, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClusterEventType:I

    iget-object v5, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClusterId:[B

    iget-object v6, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentDiscoveryInterfaceMac:[B

    invoke-virtual {v2, v3, v5, v6}, Lcom/android/server/wifi/aware/WifiAwareClientState;->onClusterChange(I[B[B)V

    .line 4020
    iget-object v3, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v3, v4, v2}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 4021
    iget-object v2, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    iget-object v5, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    move/from16 v3, p3

    move-object/from16 v7, p6

    move/from16 v6, p13

    move v8, v4

    move/from16 v4, p9

    invoke-virtual/range {v2 .. v8}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordAttachSession(IZLandroid/util/SparseArray;ILjava/lang/String;I)V

    move v4, v8

    .line 4024
    :try_start_1bc
    iget-boolean v2, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    if-eqz v2, :cond_1d8

    .line 4025
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1cc
    .catch Landroid/os/RemoteException; {:try_start_1bc .. :try_end_1cc} :catch_1d4

    move-object/from16 v5, v27

    :try_start_1ce
    invoke-static {v5, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1da

    :catch_1d2
    move-exception v0

    goto :goto_1de

    :catch_1d4
    move-exception v0

    move-object/from16 v5, v27

    goto :goto_1de

    :cond_1d8
    move-object/from16 v5, v27

    .line 4027
    :goto_1da
    invoke-interface {v9, v4}, Landroid/net/wifi/aware/IWifiAwareEventCallback;->onConnectSuccess(I)V
    :try_end_1dd
    .catch Landroid/os/RemoteException; {:try_start_1ce .. :try_end_1dd} :catch_1d2

    goto :goto_1ef

    .line 4029
    :goto_1de
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "connectLocal onConnectSuccess(): RemoteException (FYI): "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4031
    :goto_1ef
    iget-object v0, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiAwareNativeManager:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-direct {v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->createMergedRequestorWs()Landroid/os/WorkSource;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->replaceRequestorWs(Landroid/os/WorkSource;)Z

    move-result v0

    if-nez v0, :cond_200

    .line 4032
    const-string v0, "Failed to replace requestorWs"

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_200
    return v18

    .line 4037
    :goto_201
    invoke-direct {v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->doesAnyClientNeedIdentityChangeNotifications()Z

    move-result v2

    if-nez v2, :cond_20d

    if-eqz p9, :cond_20a

    goto :goto_20d

    :cond_20a
    move/from16 v19, v18

    goto :goto_20f

    :cond_20d
    :goto_20d
    const/16 v19, 0x1

    .line 4038
    :goto_20f
    invoke-direct {v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->doesAnyClientNeedRanging()Z

    move-result v23

    .line 4039
    invoke-direct {v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getInstantModeFromAllClients()I

    move-result v2

    if-nez v2, :cond_223

    .line 4042
    iget-boolean v4, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mInstantCommModeGlobalEnable:Z

    if-eqz v4, :cond_21e

    goto :goto_223

    :cond_21e
    move/from16 v24, v18

    move/from16 v25, v24

    goto :goto_22b

    .line 4044
    :cond_223
    :goto_223
    invoke-direct {v1, v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getAwareInstantCommunicationChannel(I)I

    move-result v2

    move/from16 v25, v2

    const/16 v24, 0x1

    .line 4047
    :goto_22b
    iget-object v2, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentAwareConfiguration:Landroid/net/wifi/aware/ConfigRequest;

    if-nez v2, :cond_24c

    if-nez p11, :cond_240

    .line 4049
    iget-object v2, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mOpportunisticSet:Ljava/util/Set;

    invoke-interface {v2, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_23a

    goto :goto_240

    .line 4052
    :cond_23a
    new-instance v2, Landroid/os/WorkSource;

    invoke-direct {v2, v3, v7}, Landroid/os/WorkSource;-><init>(ILjava/lang/String;)V

    goto :goto_247

    .line 4050
    :cond_240
    :goto_240
    new-instance v2, Landroid/os/WorkSource;

    const/16 v4, 0x3f2

    invoke-direct {v2, v4}, Landroid/os/WorkSource;-><init>(I)V

    .line 4054
    :goto_247
    iget-object v4, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiAwareNativeManager:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {v4, v2}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->tryToGetAware(Landroid/os/WorkSource;)V

    .line 4056
    :cond_24c
    iget-object v2, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentAwareConfiguration:Landroid/net/wifi/aware/ConfigRequest;

    if-eqz v2, :cond_256

    if-eqz p12, :cond_253

    goto :goto_256

    :cond_253
    move/from16 v20, v18

    goto :goto_258

    :cond_256
    :goto_256
    const/16 v20, 0x1

    .line 4058
    :goto_258
    iget-object v2, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    iget-object v4, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPowerManager:Landroid/os/PowerManager;

    .line 4060
    invoke-virtual {v4}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v21

    iget-object v4, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPowerManager:Landroid/os/PowerManager;

    invoke-virtual {v4}, Landroid/os/PowerManager;->isDeviceIdleMode()Z

    move-result v22

    iget v4, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClusterIdInt:I

    move-object/from16 v18, v0

    move-object/from16 v16, v2

    move/from16 v26, v4

    move/from16 v17, v15

    .line 4058
    invoke-virtual/range {v16 .. v26}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->enableAndConfigure(SLandroid/net/wifi/aware/ConfigRequest;ZZZZZZII)Z

    move-result v2

    if-nez v2, :cond_29b

    .line 4063
    iget-object v0, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentAwareConfiguration:Landroid/net/wifi/aware/ConfigRequest;

    if-nez v0, :cond_27f

    .line 4064
    iget-object v0, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiAwareNativeManager:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->releaseAware()V

    :cond_27f
    const/4 v0, 0x1

    .line 4067
    :try_start_280
    invoke-interface {v9, v0}, Landroid/net/wifi/aware/IWifiAwareEventCallback;->onConnectFail(I)V

    .line 4068
    iget-object v1, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    invoke-virtual {v1, v0, v6, v8, v3}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordAttachStatus(IILjava/lang/String;I)V
    :try_end_288
    .catch Landroid/os/RemoteException; {:try_start_280 .. :try_end_288} :catch_289

    return v2

    :catch_289
    move-exception v0

    .line 4071
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "connectLocal onConnectFail(): RemoteException (FYI):  "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_29b
    return v2
.end method

.method private convertFrameworkHalCommandToEnum(I)I
    .registers 2

    .line 0
    const/16 p0, 0x64

    if-eq p1, p0, :cond_43

    const/16 p0, 0x6f

    if-eq p1, p0, :cond_41

    packed-switch p1, :pswitch_data_46

    packed-switch p1, :pswitch_data_52

    packed-switch p1, :pswitch_data_64

    const/4 p0, 0x0

    return p0

    :pswitch_13
    const/16 p0, 0x16

    return p0

    :pswitch_16
    const/16 p0, 0x10

    return p0

    :pswitch_19
    const/16 p0, 0xf

    return p0

    :pswitch_1c
    const/16 p0, 0x15

    return p0

    :pswitch_1f
    const/16 p0, 0x14

    return p0

    :pswitch_22
    const/16 p0, 0x13

    return p0

    :pswitch_25
    const/16 p0, 0x12

    return p0

    :pswitch_28
    const/4 p0, 0x4

    return p0

    :pswitch_2a
    const/4 p0, 0x1

    return p0

    :pswitch_2c
    const/16 p0, 0x11

    return p0

    :pswitch_2f
    const/16 p0, 0xe

    return p0

    :pswitch_32
    const/16 p0, 0x9

    return p0

    :pswitch_35
    const/4 p0, 0x7

    return p0

    :pswitch_37
    const/4 p0, 0x3

    return p0

    :pswitch_39
    const/4 p0, 0x2

    return p0

    :pswitch_3b
    const/16 p0, 0xb

    return p0

    :pswitch_3e
    const/16 p0, 0xa

    return p0

    :cond_41
    const/4 p0, 0x6

    return p0

    :cond_43
    const/4 p0, 0x5

    return p0

    nop

    :pswitch_data_46
    .packed-switch 0x67
        :pswitch_3e
        :pswitch_3e
        :pswitch_3b
        :pswitch_3b
    .end packed-switch

    :pswitch_data_52
    .packed-switch 0x72
        :pswitch_39
        :pswitch_37
        :pswitch_35
        :pswitch_32
        :pswitch_2f
        :pswitch_2c
        :pswitch_2a
    .end packed-switch

    :pswitch_data_64
    .packed-switch 0x7c
        :pswitch_28
        :pswitch_25
        :pswitch_22
        :pswitch_1f
        :pswitch_1c
        :pswitch_19
        :pswitch_16
        :pswitch_13
    .end packed-switch
.end method

.method private convertFrameworkStatusToResumptionFailedReasonCode(I)I
    .registers 2

    .line 0
    const/16 p0, 0xf

    if-eq p1, p0, :cond_c

    const/16 p0, 0x10

    if-eq p1, p0, :cond_a

    const/4 p0, 0x2

    return p0

    :cond_a
    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method private convertFrameworkStatusToSuspensionFailedReason(I)I
    .registers 2

    .line 0
    packed-switch p1, :pswitch_data_c

    const/4 p0, 0x3

    return p0

    :pswitch_5
    const/4 p0, 0x2

    return p0

    :pswitch_7
    const/4 p0, 0x1

    return p0

    :pswitch_9
    const/4 p0, 0x0

    return p0

    nop

    :pswitch_data_c
    .packed-switch 0xf
        :pswitch_9
        :pswitch_7
        :pswitch_5
    .end packed-switch
.end method

.method private createAllDataInterfaces()V
    .registers 3

    .line 1569
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x84

    .line 1570
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1571
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method private createMergedRequestorWs()Landroid/os/WorkSource;
    .registers 7

    .line 5997
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_1e

    .line 5998
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "createMergedRequestorWs(): mClients=["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareStateManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 6000
    :cond_1e
    new-instance v0, Landroid/os/WorkSource;

    invoke-direct {v0}, Landroid/os/WorkSource;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 6002
    :goto_25
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v1, v3, :cond_5d

    .line 6003
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/aware/WifiAwareClientState;

    .line 6004
    invoke-virtual {v3}, Lcom/android/server/wifi/aware/WifiAwareClientState;->isAwareOffload()Z

    move-result v4

    if-nez v4, :cond_59

    iget-object v4, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mOpportunisticSet:Ljava/util/Set;

    .line 6005
    invoke-virtual {v3}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getCallingPackage()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_48

    goto :goto_59

    .line 6008
    :cond_48
    new-instance v4, Landroid/os/WorkSource;

    .line 6009
    invoke-virtual {v3}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getUid()I

    move-result v5

    invoke-virtual {v3}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getCallingPackage()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, v5, v3}, Landroid/os/WorkSource;-><init>(ILjava/lang/String;)V

    .line 6008
    invoke-virtual {v0, v4}, Landroid/os/WorkSource;->add(Landroid/os/WorkSource;)Z

    goto :goto_5a

    :cond_59
    :goto_59
    const/4 v2, 0x1

    :goto_5a
    add-int/lit8 v1, v1, 0x1

    goto :goto_25

    .line 6012
    :cond_5d
    invoke-virtual {v0}, Landroid/os/WorkSource;->size()I

    move-result p0

    if-nez p0, :cond_6d

    if-eqz v2, :cond_6d

    .line 6014
    new-instance p0, Landroid/os/WorkSource;

    const/16 v0, 0x3f2

    invoke-direct {p0, v0}, Landroid/os/WorkSource;-><init>(I)V

    return-object p0

    :cond_6d
    return-object v0
.end method

.method private deferDisableAware(Z)V
    .registers 4

    const/4 v0, 0x1

    .line 1301
    iput-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareIsDisabling:Z

    .line 1302
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {v1, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x7c

    .line 1303
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1304
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1305
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method private disableUsageLocal(SZ)V
    .registers 5

    .line 4460
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "disableUsageLocal: transactionId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", mUsageEnabled="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mUsageEnabled:Z

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "WifiAwareStateManager"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4463
    iget-boolean p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mUsageEnabled:Z

    if-nez p1, :cond_22

    goto :goto_41

    .line 4466
    :cond_22
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onAwareDownLocal()V

    .line 4468
    iput-boolean p2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mUsageEnabled:Z

    const/4 p1, 0x0

    .line 4469
    iput-boolean p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentRangingEnabled:Z

    .line 4470
    iput-boolean p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentIdentityNotification:Z

    .line 4471
    iput p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mInstantCommModeClientRequest:I

    .line 4472
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->reportAwareInstantModeEnabled(Z)V

    const/4 p1, 0x1

    .line 4473
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->deferDisableAware(Z)V

    .line 4474
    invoke-direct {p0, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->sendAwareStateChangedBroadcast(Z)V

    if-nez p2, :cond_41

    .line 4476
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordDisableUsage()V

    :cond_41
    :goto_41
    return-void
.end method

.method private disconnectLocal(SI)Z
    .registers 19

    move-object/from16 v0, p0

    move/from16 v1, p2

    .line 4079
    iget-boolean v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    const-string v3, "WifiAwareStateManager"

    if-eqz v2, :cond_26

    .line 4080
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "disconnectLocal(): transactionId="

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v6, p1

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", clientId="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_28

    :cond_26
    move/from16 v6, p1

    .line 4084
    :goto_28
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/aware/WifiAwareClientState;

    const/4 v4, 0x0

    if-nez v2, :cond_45

    .line 4086
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "disconnectLocal: no entry for clientId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v4

    .line 4089
    :cond_45
    iget-object v5, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v5, v1}, Landroid/util/SparseArray;->delete(I)V

    .line 4090
    iget-object v5, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    invoke-virtual {v2}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getCreationTime()J

    move-result-wide v7

    invoke-virtual {v5, v7, v8, v1}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordAttachSessionDuration(JI)V

    .line 4091
    invoke-virtual {v2}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getSessions()Landroid/util/SparseArray;

    move-result-object v1

    .line 4092
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v5

    move v7, v4

    .line 4093
    :goto_5c
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v8

    if-ge v7, v8, :cond_88

    .line 4094
    iget-object v8, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    invoke-virtual {v1, v7}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    invoke-virtual {v9}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getCreationTime()J

    move-result-wide v9

    .line 4095
    invoke-virtual {v1, v7}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    invoke-virtual {v11}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->isPublishSession()Z

    move-result v11

    invoke-virtual {v1, v7}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    invoke-virtual {v12}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getSessionId()I

    move-result v12

    .line 4094
    invoke-virtual {v8, v9, v10, v11, v12}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordDiscoverySessionDuration(JZI)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_5c

    .line 4097
    :cond_88
    invoke-virtual {v2}, Lcom/android/server/wifi/aware/WifiAwareClientState;->destroy()V

    if-lez v5, :cond_90

    .line 4100
    invoke-direct {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->sendAwareResourcesChangedBroadcast()V

    .line 4103
    :cond_90
    iget-object v1, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v5, 0x1

    if-nez v1, :cond_ba

    .line 4104
    iput-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentAwareConfiguration:Landroid/net/wifi/aware/ConfigRequest;

    .line 4105
    iget-object v1, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPairingRequest:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->clear()V

    .line 4106
    iget-object v1, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mDataPathMgr:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-virtual {v1}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->deleteAllInterfaces()V

    .line 4107
    iput-boolean v4, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentRangingEnabled:Z

    .line 4108
    iput-boolean v4, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentIdentityNotification:Z

    .line 4109
    iput v4, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mInstantCommModeClientRequest:I

    .line 4110
    iget-object v1, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    invoke-virtual {v1, v4}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->reportAwareInstantModeEnabled(Z)V

    .line 4111
    iget-object v1, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->onAwareDownCleanupSendQueueState()V

    .line 4112
    invoke-direct {v0, v5}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->deferDisableAware(Z)V

    return v4

    .line 4116
    :cond_ba
    iget-object v1, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiAwareNativeManager:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-direct {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->createMergedRequestorWs()Landroid/os/WorkSource;

    move-result-object v7

    invoke-virtual {v1, v7}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->replaceRequestorWs(Landroid/os/WorkSource;)Z

    move-result v1

    if-nez v1, :cond_cb

    .line 4117
    const-string v1, "Failed to replace requestorWs"

    invoke-static {v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4120
    :cond_cb
    invoke-direct {v0, v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mergeConfigRequests(Landroid/net/wifi/aware/ConfigRequest;)Landroid/net/wifi/aware/ConfigRequest;

    move-result-object v7

    if-nez v7, :cond_d7

    .line 4122
    const-string v0, "disconnectLocal: got an incompatible merge on remaining configs!?"

    invoke-static {v3, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return v4

    .line 4125
    :cond_d7
    invoke-direct {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->doesAnyClientNeedIdentityChangeNotifications()Z

    move-result v8

    .line 4126
    invoke-direct {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->doesAnyClientNeedRanging()Z

    move-result v12

    .line 4127
    invoke-direct {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getInstantModeFromAllClients()I

    move-result v1

    if-nez v1, :cond_ed

    .line 4130
    iget-boolean v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mInstantCommModeGlobalEnable:Z

    if-eqz v2, :cond_ea

    goto :goto_ed

    :cond_ea
    move v13, v4

    move v14, v13

    goto :goto_f3

    .line 4132
    :cond_ed
    :goto_ed
    invoke-direct {v0, v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getAwareInstantCommunicationChannel(I)I

    move-result v2

    move v14, v2

    move v13, v5

    .line 4134
    :goto_f3
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentAwareConfiguration:Landroid/net/wifi/aware/ConfigRequest;

    invoke-virtual {v7, v2}, Landroid/net/wifi/aware/ConfigRequest;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_108

    iget-boolean v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentIdentityNotification:Z

    if-ne v2, v8, :cond_108

    iget-boolean v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentRangingEnabled:Z

    if-ne v2, v12, :cond_108

    iget v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mInstantCommModeClientRequest:I

    if-ne v2, v1, :cond_108

    return v4

    .line 4141
    :cond_108
    iget-object v5, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    iget-object v1, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPowerManager:Landroid/os/PowerManager;

    .line 4142
    invoke-virtual {v1}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v10

    iget-object v1, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPowerManager:Landroid/os/PowerManager;

    invoke-virtual {v1}, Landroid/os/PowerManager;->isDeviceIdleMode()Z

    move-result v11

    iget v15, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClusterIdInt:I

    const/4 v9, 0x0

    .line 4141
    invoke-virtual/range {v5 .. v15}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->enableAndConfigure(SLandroid/net/wifi/aware/ConfigRequest;ZZZZZZII)Z

    move-result v0

    return v0
.end method

.method private doesAnyClientNeedIdentityChangeNotifications()Z
    .registers 4

    const/4 v0, 0x0

    move v1, v0

    .line 6020
    :goto_2
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1d

    .line 6021
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/aware/WifiAwareClientState;

    invoke-virtual {v2}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getNotifyIdentityChange()Z

    move-result v2

    if-eqz v2, :cond_1a

    const/4 p0, 0x1

    return p0

    :cond_1a
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_1d
    return v0
.end method

.method private doesAnyClientNeedRanging()Z
    .registers 4

    const/4 v0, 0x0

    move v1, v0

    .line 6029
    :goto_2
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1d

    .line 6030
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/aware/WifiAwareClientState;

    invoke-virtual {v2}, Lcom/android/server/wifi/aware/WifiAwareClientState;->isRangingEnabled()Z

    move-result v2

    if-eqz v2, :cond_1a

    const/4 p0, 0x1

    return p0

    :cond_1a
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_1d
    return v0
.end method

.method private enableUsageLocal()V
    .registers 3

    .line 4448
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "enableUsageLocal: mUsageEnabled="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mUsageEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareStateManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4450
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mUsageEnabled:Z

    if-eqz v0, :cond_1a

    return-void

    :cond_1a
    const/4 v0, 0x1

    .line 4453
    iput-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mUsageEnabled:Z

    .line 4454
    invoke-direct {p0, v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->sendAwareStateChangedBroadcast(Z)V

    .line 4456
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordEnableUsage()V

    return-void
.end method

.method private endDataPathLocal(SI)Z
    .registers 5

    .line 4600
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_1f

    .line 4601
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "endDataPathLocal: transactionId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", ndpId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareStateManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 4603
    :cond_1f
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->sendAwareResourcesChangedBroadcast()V

    .line 4604
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->endDataPath(SI)Z

    move-result p0

    return p0
.end method

.method private endPairingLocal(SI)Z
    .registers 5

    .line 4608
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_1f

    .line 4609
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "endPairingLocal: transactionId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", pairId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareStateManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 4611
    :cond_1f
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->endPairing(SI)Z

    move-result p0

    return p0
.end method

.method private getAwareInstantCommunicationChannel(I)I
    .registers 7

    const/4 v0, 0x3

    const/16 v1, 0x985

    if-eq p1, v0, :cond_6

    return v1

    .line 6108
    :cond_6
    iget p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareBand5InstantCommunicationChannelFreq:I

    if-nez p1, :cond_b

    return v1

    :cond_b
    if-lez p1, :cond_e

    return p1

    .line 6115
    :cond_e
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiThreadRunner()Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object p1

    new-instance v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V

    const/4 v2, 0x0

    const-string v3, "WifiAwareStateManager#getAwareInstantCommunicationChannel"

    invoke-virtual {p1, v0, v2, v3}, Lcom/android/server/wifi/WifiThreadRunner;->call(Ljava/util/function/Supplier;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    const/4 v0, 0x0

    .line 6119
    const-string v2, "WifiAwareStateManager"

    if-eqz p1, :cond_7d

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2e

    goto :goto_7d

    .line 6125
    :cond_2e
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    if-le v3, v4, :cond_4e

    .line 6126
    iget-boolean v3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    if-eqz v3, :cond_4e

    .line 6127
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "should have only one 5G instant communication channel,but size="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6128
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 6127
    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 6133
    :cond_4e
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_52
    :goto_52
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_70

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/WifiAvailableChannel;

    .line 6134
    invoke-virtual {v3}, Landroid/net/wifi/WifiAvailableChannel;->getFrequencyMhz()I

    move-result v3

    const/16 v4, 0x1671

    if-ne v3, v4, :cond_69

    .line 6136
    iput v4, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareBand5InstantCommunicationChannelFreq:I

    goto :goto_70

    :cond_69
    const/16 v4, 0x1464

    if-ne v3, v4, :cond_52

    .line 6140
    iput v4, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareBand5InstantCommunicationChannelFreq:I

    goto :goto_52

    .line 6144
    :cond_70
    :goto_70
    iget p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareBand5InstantCommunicationChannelFreq:I

    const/4 v3, -0x1

    if-ne p1, v3, :cond_88

    .line 6145
    const-string p1, "Both channel 149 and 44 are not available when the 5G WI-FI is supported"

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 6147
    iput v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareBand5InstantCommunicationChannelFreq:I

    goto :goto_88

    .line 6120
    :cond_7d
    :goto_7d
    iget-boolean p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_86

    .line 6121
    const-string p1, "No available instant communication mode channel"

    invoke-static {v2, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 6123
    :cond_86
    iput v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareBand5InstantCommunicationChannelFreq:I

    .line 6150
    :cond_88
    :goto_88
    iget p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareBand5InstantCommunicationChannelFreq:I

    if-nez p0, :cond_8d

    return v1

    :cond_8d
    return p0
.end method

.method private getClientSession(IILjava/lang/String;)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;
    .registers 6

    .line 5870
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/aware/WifiAwareClientState;

    const/4 v0, 0x0

    .line 5871
    const-string v1, "WifiAwareStateManager"

    if-nez p0, :cond_25

    .line 5872
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ": no client exists for clientId="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 5878
    :cond_25
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getSession(I)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object p0

    if-nez p0, :cond_4b

    .line 5880
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ": no session exists for clientId="

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", sessionId="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    :cond_4b
    return-object p0
.end method

.method private getClientSessionForPubSubId(I)Landroid/util/Pair;
    .registers 5

    const/4 v0, 0x0

    .line 5855
    :goto_1
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_20

    .line 5856
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/aware/WifiAwareClientState;

    .line 5857
    invoke-virtual {v1, p1}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getAwareSessionStateForPubSubId(I)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object v2

    if-eqz v2, :cond_1d

    .line 5860
    new-instance p0, Landroid/util/Pair;

    invoke-direct {p0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    :cond_1d
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_20
    const/4 p0, 0x0

    return-object p0
.end method

.method private getInstantModeFromAllClients()I
    .registers 6

    .line 6038
    iget v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mOverrideInstantMode:I

    if-eqz v0, :cond_5

    return v0

    :cond_5
    const/4 v0, 0x0

    move v1, v0

    .line 6042
    :goto_7
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v0, v2, :cond_34

    .line 6043
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/aware/WifiAwareClientState;

    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f050007

    .line 6044
    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    int-to-long v3, v3

    .line 6043
    invoke-virtual {v2, v3, v4}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getInstantMode(J)I

    move-result v2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_2d

    return v2

    :cond_2d
    const/4 v3, 0x1

    if-ne v2, v3, :cond_31

    move v1, v2

    :cond_31
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_34
    return v1
.end method

.method private getNumOfDiscoverySessions()Landroid/util/Pair;
    .registers 8

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    move v3, v2

    .line 905
    :goto_4
    iget-object v4, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v4}, Landroid/util/SparseArray;->size()I

    move-result v4

    if-ge v1, v4, :cond_3a

    .line 906
    iget-object v4, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v4, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/aware/WifiAwareClientState;

    move v5, v0

    .line 907
    :goto_15
    invoke-virtual {v4}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getSessions()Landroid/util/SparseArray;

    move-result-object v6

    invoke-virtual {v6}, Landroid/util/SparseArray;->size()I

    move-result v6

    if-ge v5, v6, :cond_37

    .line 908
    invoke-virtual {v4}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getSessions()Landroid/util/SparseArray;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    .line 909
    invoke-virtual {v6}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->isPublishSession()Z

    move-result v6

    if-eqz v6, :cond_32

    add-int/lit8 v2, v2, 0x1

    goto :goto_34

    :cond_32
    add-int/lit8 v3, v3, 0x1

    :goto_34
    add-int/lit8 v5, v5, 0x1

    goto :goto_15

    :cond_37
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 916
    :cond_3a
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0
.end method

.method private handleLocationModeDisabled()V
    .registers 7

    const/4 v0, 0x0

    .line 6086
    :goto_1
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_38

    .line 6087
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/aware/WifiAwareClientState;

    .line 6088
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v2

    if-eqz v2, :cond_2e

    .line 6092
    :try_start_17
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 6093
    invoke-virtual {v1}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getAttributionSource()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/AttributionSource;

    const-string v4, "Wifi Aware location mode change."

    const/4 v5, 0x1

    .line 6092
    invoke-virtual {v2, v3, v5, v4}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->enforceNearbyDevicesPermission(Landroid/content/AttributionSource;ZLjava/lang/String;)V
    :try_end_25
    .catch Ljava/lang/SecurityException; {:try_start_17 .. :try_end_25} :catch_26

    goto :goto_35

    .line 6096
    :catch_26
    invoke-virtual {v1}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getClientId()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->disconnect(I)V

    goto :goto_35

    .line 6099
    :cond_2e
    invoke-virtual {v1}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getClientId()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->disconnect(I)V

    :goto_35
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_38
    return-void
.end method

.method private initiateBootstrappingRequestLocal(SIIII[BZ[B)Z
    .registers 11

    .line 4399
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    if-eqz v0, :cond_2f

    .line 4400
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "initiateBootstrappingRequestLocal: transactionId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", clientId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sessionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", peerId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareStateManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 4403
    :cond_2f
    const-string v0, "initiateBootstrappingRequestLocal"

    invoke-direct {p0, p2, p3, v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getClientSession(IILjava/lang/String;)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object p0

    if-nez p0, :cond_39

    const/4 p0, 0x0

    return p0

    :cond_39
    move p2, p4

    move p3, p5

    move-object p4, p6

    move p5, p7

    move-object p6, p8

    .line 4408
    invoke-virtual/range {p0 .. p6}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->initiateBootstrapping(SII[BZ[B)Z

    move-result p0

    return p0
.end method

.method private initiateDataPathSetupLocal(SLandroid/net/wifi/aware/WifiAwareNetworkSpecifier;III[BLjava/lang/String;Z[BIILandroid/net/wifi/aware/AwareDataPathRequest;)Z
    .registers 39

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v8, p7

    move/from16 v2, p8

    move/from16 v3, p10

    move/from16 v4, p11

    move-object/from16 v5, p12

    const/4 v15, 0x1

    const/4 v6, 0x0

    if-nez v5, :cond_15

    move/from16 v25, v15

    goto :goto_17

    :cond_15
    move/from16 v25, v6

    :goto_17
    if-eqz v25, :cond_20

    .line 4487
    invoke-virtual {v1}, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->getWifiAwareDataPathSecurityConfig()Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    move-result-object v7

    :goto_1d
    move-object/from16 v24, v7

    goto :goto_25

    :cond_20
    invoke-virtual {v5}, Landroid/net/wifi/aware/AwareDataPathRequest;->getDataPathSecurityConfig()Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    move-result-object v7

    goto :goto_1d

    .line 4488
    :goto_25
    iget-boolean v7, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    const-string v9, ", sessionId="

    const-string v10, "WifiAwareStateManager"

    if-eqz v7, :cond_ab

    .line 4489
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v11, "initiateDataPathSetupLocal(): transactionId="

    invoke-direct {v7, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v11, p1

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, ", networkSpecifier="

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v12, ", datapathRequest="

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ", peerId="

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v5, p3

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, ", clientId="

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, ", channelRequestType="

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v12, p4

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, ", channel="

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v13, p5

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, ", interfaceName="

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, ", securityConfig="

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v24, :cond_87

    .line 4498
    const-string v14, ""

    goto :goto_89

    :cond_87
    move-object/from16 v14, v24

    :goto_89
    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v14, ", isOutOfBand="

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v14, ", appInfo="

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p9, :cond_9e

    .line 4500
    const-string v14, "<null>"

    goto :goto_a0

    :cond_9e
    const-string v14, "<non-null>"

    :goto_a0
    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 4489
    invoke-static {v10, v7}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_b3

    :cond_ab
    move/from16 v11, p1

    move/from16 v5, p3

    move/from16 v12, p4

    move/from16 v13, p5

    :goto_b3
    if-nez v2, :cond_113

    .line 4504
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v2, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/aware/WifiAwareClientState;

    if-nez v2, :cond_d1

    .line 4506
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "initiateDataPathSetupLocal: no client exists for clientId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v6

    .line 4511
    :cond_d1
    invoke-virtual {v2, v4}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getSession(I)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object v16

    if-nez v16, :cond_ef

    .line 4513
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "initiateDataPathSetupLocal: no session exists for clientId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v6

    :cond_ef
    if-nez v8, :cond_fe

    .line 4518
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mNdiName:Ljava/lang/String;

    if-nez v2, :cond_fb

    .line 4519
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mDataPathMgr:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-virtual {v2}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->getAvailableNdi()Ljava/lang/String;

    move-result-object v2

    :cond_fb
    move-object/from16 v21, v2

    goto :goto_100

    :cond_fe
    move-object/from16 v21, v8

    .line 4524
    :goto_100
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCapabilities:Lcom/android/server/wifi/aware/Capabilities;

    move-object/from16 v22, p9

    move-object/from16 v23, v2

    move/from16 v18, v5

    move/from16 v17, v11

    move/from16 v19, v12

    move/from16 v20, v13

    invoke-virtual/range {v16 .. v25}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->initiateDataPath(SIIILjava/lang/String;[BLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;Z)Z

    move-result v2

    goto :goto_12c

    .line 4528
    :cond_113
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    iget-object v11, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCapabilities:Lcom/android/server/wifi/aware/Capabilities;

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v9, 0x1

    move/from16 v3, p1

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v10, p9

    move-object/from16 v12, v24

    invoke-virtual/range {v2 .. v14}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->initiateDataPath(SIII[BLjava/lang/String;Z[BLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;BZ)Z

    move-result v2

    :goto_12c
    if-nez v2, :cond_135

    if-eqz v25, :cond_135

    .line 4534
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mDataPathMgr:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-virtual {v0, v1, v15}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->onDataPathInitiateFail(Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;I)V

    :cond_135
    return v2
.end method

.method private initiateNanPairingRequest(IIILjava/lang/String;Ljava/lang/String;I[BII)V
    .registers 12

    .line 1424
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x7d

    .line 1425
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1426
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1427
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "session_id"

    invoke-virtual {p1, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1428
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "peer_id"

    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1429
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "pairing_alias"

    invoke-virtual {p1, p2, p5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1430
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "pairing_password"

    invoke-virtual {p1, p2, p4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1431
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "pairing_type"

    invoke-virtual {p1, p2, p6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1432
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "pairing_akm"

    invoke-virtual {p1, p2, p8}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1433
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "pairing_cipher_suite"

    invoke-virtual {p1, p2, p9}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1434
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "pairing_pmk"

    invoke-virtual {p1, p2, p7}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 1435
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method private initiateNanPairingRequestLocal(SIIILjava/lang/String;II[BI)Z
    .registers 15

    .line 4348
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    const-string v1, ", sessionId="

    const-string v2, "WifiAwareStateManager"

    if-eqz v0, :cond_2f

    .line 4349
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "initiateNanPairingRequestLocal: transactionId="

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", clientId="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", peerId="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 4352
    :cond_2f
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/aware/WifiAwareClientState;

    const/4 v3, 0x0

    if-nez v0, :cond_4c

    .line 4354
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "initiateNanPairingRequestLocal: no client exists for clientId="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    :cond_4c
    move v4, p2

    move p2, p1

    .line 4358
    invoke-virtual {v0, p3}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getSession(I)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object p1

    if-nez p1, :cond_6c

    .line 4360
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "initiateNanPairingRequestLocal: no session exists for clientId="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 4364
    :cond_6c
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPairingConfigManager:Lcom/android/server/wifi/aware/PairingConfigManager;

    .line 4365
    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getCallingPackage()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p3}, Lcom/android/server/wifi/aware/PairingConfigManager;->getNikForCallingPackage(Ljava/lang/String;)[B

    move-result-object p0

    move-object p3, p8

    move p8, p7

    move-object p7, p3

    move p3, p4

    move-object p4, p5

    move p5, p6

    move-object p6, p0

    .line 4364
    invoke-virtual/range {p1 .. p9}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->initiatePairing(SILjava/lang/String;I[B[BII)Z

    move-result p0

    return p0
.end method

.method private initiateNanPairingVerificationRequest(IIILjava/lang/String;[BII)V
    .registers 18

    const/4 v4, 0x0

    const/4 v6, 0x1

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move-object v5, p4

    move-object v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    .line 1417
    invoke-direct/range {v0 .. v9}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->initiateNanPairingRequest(IIILjava/lang/String;Ljava/lang/String;I[BII)V

    return-void
.end method

.method private isAwareOffloading()Z
    .registers 4

    const/4 v0, 0x0

    move v1, v0

    .line 6156
    :goto_2
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1d

    .line 6157
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/aware/WifiAwareClientState;

    .line 6158
    invoke-virtual {v2}, Lcom/android/server/wifi/aware/WifiAwareClientState;->isAwareOffload()Z

    move-result v2

    if-eqz v2, :cond_1a

    const/4 p0, 0x1

    return p0

    :cond_1a
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_1d
    return v0
.end method

.method private synthetic lambda$getAwareInstantCommunicationChannel$11()Ljava/util/List;
    .registers 4

    .line 6116
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getWifiNative()Lcom/android/server/wifi/WifiNative;

    move-result-object p0

    const/16 v0, 0x10

    const/4 v1, 0x4

    const/4 v2, 0x2

    invoke-virtual {p0, v2, v0, v1}, Lcom/android/server/wifi/WifiNative;->getUsableChannels(III)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getMasterPreference$8(ILandroid/net/wifi/IIntegerListener;)V
    .registers 3

    .line 1155
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/aware/WifiAwareClientState;

    .line 1156
    const-string p1, "WifiAwareStateManager"

    if-nez p0, :cond_12

    .line 1157
    const-string p0, "client state is missing"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1161
    :cond_12
    :try_start_12
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getConfigRequest()Landroid/net/wifi/aware/ConfigRequest;

    move-result-object p0

    iget p0, p0, Landroid/net/wifi/aware/ConfigRequest;->mMasterPreference:I

    invoke-interface {p2, p0}, Landroid/net/wifi/IIntegerListener;->onResult(I)V
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_12 .. :try_end_1b} :catch_1c

    return-void

    :catch_1c
    move-exception p0

    .line 1163
    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private synthetic lambda$getPairedDevices$6(Landroid/net/wifi/IListListener;Ljava/lang/String;)V
    .registers 3

    .line 1126
    :try_start_0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPairingConfigManager:Lcom/android/server/wifi/aware/PairingConfigManager;

    .line 1127
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/aware/PairingConfigManager;->getAllPairedDevices(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 1126
    invoke-interface {p1, p0}, Landroid/net/wifi/IListListener;->onResult(Ljava/util/List;)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_9} :catch_a

    return-void

    :catch_a
    move-exception p0

    .line 1129
    const-string p1, "WifiAwareStateManager"

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private synthetic lambda$isOpportunistic$10(Landroid/net/wifi/IBooleanListener;Ljava/lang/String;)V
    .registers 3

    .line 1193
    :try_start_0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mOpportunisticSet:Ljava/util/Set;

    invoke-interface {p0, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    invoke-interface {p1, p0}, Landroid/net/wifi/IBooleanListener;->onResult(Z)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_9} :catch_a

    return-void

    :catch_a
    move-exception p0

    .line 1195
    const-string p1, "WifiAwareStateManager"

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private synthetic lambda$onCommand$0(I)Ljava/util/List;
    .registers 4

    .line 616
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getWifiNative()Lcom/android/server/wifi/WifiNative;

    move-result-object p0

    const/16 v0, 0x10

    const/4 v1, 0x4

    invoke-virtual {p0, p1, v0, v1}, Lcom/android/server/wifi/WifiNative;->getUsableChannels(III)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$removePairedDevice$5(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 1117
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPairingConfigManager:Lcom/android/server/wifi/aware/PairingConfigManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/aware/PairingConfigManager;->removePairedDevice(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$requestMacAddresses$2(I[ILandroid/net/wifi/aware/IWifiAwareMacAddressProvider;)V
    .registers 16

    .line 947
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    const-string v1, "WifiAwareStateManager"

    if-eqz v0, :cond_23

    .line 948
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "requestMacAddresses: uid="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", peerIds="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 949
    invoke-static {p2}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 948
    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 951
    :cond_23
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v2, 0x0

    move v3, v2

    .line 952
    :goto_2a
    iget-object v4, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v4}, Landroid/util/SparseArray;->size()I

    move-result v4

    if-ge v3, v4, :cond_79

    .line 953
    iget-object v4, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/aware/WifiAwareClientState;

    .line 954
    invoke-virtual {v4}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getUid()I

    move-result v5

    if-eq v5, p1, :cond_41

    goto :goto_76

    .line 958
    :cond_41
    invoke-virtual {v4}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getSessions()Landroid/util/SparseArray;

    move-result-object v4

    move v5, v2

    .line 959
    :goto_46
    invoke-virtual {v4}, Landroid/util/SparseArray;->size()I

    move-result v6

    if-ge v5, v6, :cond_76

    .line 960
    invoke-virtual {v4, v5}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    .line 962
    array-length v7, p2

    move v8, v2

    :goto_54
    if-ge v8, v7, :cond_73

    aget v9, p2, v8

    .line 963
    invoke-virtual {v6, v9}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getPeerInfo(I)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;

    move-result-object v10

    if-eqz v10, :cond_70

    .line 966
    new-instance v11, Landroid/net/wifi/aware/MacAddrMapping;

    invoke-direct {v11}, Landroid/net/wifi/aware/MacAddrMapping;-><init>()V

    .line 967
    iput v9, v11, Landroid/net/wifi/aware/MacAddrMapping;->peerId:I

    .line 968
    iget-object v10, v10, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;->mMac:[B

    iput-object v10, v11, Landroid/net/wifi/aware/MacAddrMapping;->macAddress:[B

    .line 969
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v0, v9, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_70
    add-int/lit8 v8, v8, 0x1

    goto :goto_54

    :cond_73
    add-int/lit8 v5, v5, 0x1

    goto :goto_46

    :cond_76
    :goto_76
    add-int/lit8 v3, v3, 0x1

    goto :goto_2a

    .line 976
    :cond_79
    :try_start_79
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    new-array p2, v2, [Landroid/net/wifi/aware/MacAddrMapping;

    .line 977
    invoke-interface {p1, p2}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/net/wifi/aware/MacAddrMapping;

    .line 978
    iget-boolean p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_c1

    .line 979
    const-string p0, "requestMacAddresses: peerIdToMacList begin"

    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 980
    array-length p0, p1

    :goto_8f
    if-ge v2, p0, :cond_bc

    aget-object p2, p1, v2

    .line 981
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "    "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p2, Landroid/net/wifi/aware/MacAddrMapping;->peerId:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ": "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p2, Landroid/net/wifi/aware/MacAddrMapping;->macAddress:[B

    .line 982
    invoke-static {p2}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 981
    invoke-static {v1, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v2, v2, 0x1

    goto :goto_8f

    :catch_ba
    move-exception p0

    goto :goto_c5

    .line 984
    :cond_bc
    const-string p0, "requestMacAddresses: peerIdToMacList end"

    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 986
    :cond_c1
    invoke-interface {p3, p1}, Landroid/net/wifi/aware/IWifiAwareMacAddressProvider;->macAddress([Landroid/net/wifi/aware/MacAddrMapping;)V
    :try_end_c4
    .catch Landroid/os/RemoteException; {:try_start_79 .. :try_end_c4} :catch_ba

    return-void

    .line 988
    :goto_c5
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "requestMacAddress (sync): exception on callback -- "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private synthetic lambda$resetPairedDevices$4(Ljava/lang/String;)V
    .registers 2

    .line 1109
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPairingConfigManager:Lcom/android/server/wifi/aware/PairingConfigManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/PairingConfigManager;->removePackage(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$setAwareParams$3(Landroid/net/wifi/aware/AwareParams;)V
    .registers 3

    .line 1096
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->setAwareParams(Landroid/net/wifi/aware/AwareParams;)V

    .line 1097
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->reconfigure()V

    if-nez p1, :cond_c

    const/4 p1, 0x0

    goto :goto_10

    .line 1098
    :cond_c
    invoke-virtual {p1}, Landroid/net/wifi/aware/AwareParams;->getNdpSessionLimit()I

    move-result p1

    :goto_10
    iput p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mMaxNdpSessionLimit:I

    .line 1099
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCapabilities:Lcom/android/server/wifi/aware/Capabilities;

    if-eqz p1, :cond_1c

    .line 1100
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCapabilities:Lcom/android/server/wifi/aware/Capabilities;

    iget p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mMaxNdpSessionLimit:I

    iput p0, p1, Lcom/android/server/wifi/aware/Capabilities;->ndpSessionLimit:I

    :cond_1c
    return-void
.end method

.method private synthetic lambda$setMasterPreference$7(II)V
    .registers 4

    .line 1140
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/aware/WifiAwareClientState;

    if-nez p1, :cond_12

    .line 1142
    const-string p0, "WifiAwareStateManager"

    const-string p1, "client state is missing"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1145
    :cond_12
    invoke-virtual {p1}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getConfigRequest()Landroid/net/wifi/aware/ConfigRequest;

    move-result-object p1

    iput p2, p1, Landroid/net/wifi/aware/ConfigRequest;->mMasterPreference:I

    .line 1146
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->reconfigure()V

    return-void
.end method

.method private synthetic lambda$setOpportunisticPackage$9(ZLjava/lang/String;)V
    .registers 4

    .line 1176
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mOpportunisticSet:Ljava/util/Set;

    if-eqz p1, :cond_8

    .line 1174
    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 1176
    :cond_8
    invoke-interface {v0, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 1178
    :goto_b
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result p1

    if-nez p1, :cond_14

    goto :goto_27

    .line 1181
    :cond_14
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiAwareNativeManager:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->createMergedRequestorWs()Landroid/os/WorkSource;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->replaceRequestorWs(Landroid/os/WorkSource;)Z

    move-result p0

    if-nez p0, :cond_27

    .line 1182
    const-string p0, "WifiAwareStateManager"

    const-string p1, "Failed to replace requestorWs"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_27
    :goto_27
    return-void
.end method

.method private synthetic lambda$startLate$1(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Boolean;)V
    .registers 3

    .line 813
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiGlobals;->isD2dSupportedWhenInfraStaDisabled()Z

    move-result p1

    if-eqz p1, :cond_29

    .line 814
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    sget-object p2, Lcom/android/server/wifi/WifiSettingsConfigStore;->D2D_ALLOWED_WHEN_INFRA_STA_DISABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1c

    .line 815
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->enableUsage()V

    return-void

    .line 816
    :cond_1c
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {p1}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result p1

    const/4 p2, 0x3

    if-eq p1, p2, :cond_29

    const/4 p1, 0x0

    .line 818
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->disableUsage(Z)V

    :cond_29
    return-void
.end method

.method private mergeConfigRequests(Landroid/net/wifi/aware/ConfigRequest;)Landroid/net/wifi/aware/ConfigRequest;
    .registers 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 5894
    iget-boolean v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    const-string v3, "WifiAwareStateManager"

    if-eqz v2, :cond_25

    .line 5895
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "mergeConfigRequests(): mClients=["

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, "], configRequest="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 5899
    :cond_25
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    const/4 v4, 0x0

    if-nez v2, :cond_36

    if-nez v1, :cond_36

    .line 5900
    const-string v0, "mergeConfigRequests: invalid state - called with 0 clients registered!"

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v4

    :cond_36
    const/4 v2, 0x2

    .line 5916
    new-array v2, v2, [I

    const/4 v3, 0x0

    const/4 v5, -0x1

    aput v5, v2, v3

    const/4 v6, 0x1

    aput v5, v2, v6

    if-eqz v1, :cond_50

    .line 5920
    iget-boolean v2, v1, Landroid/net/wifi/aware/ConfigRequest;->mSupport5gBand:Z

    .line 5921
    iget-boolean v7, v1, Landroid/net/wifi/aware/ConfigRequest;->mSupport6gBand:Z

    .line 5922
    iget v7, v1, Landroid/net/wifi/aware/ConfigRequest;->mMasterPreference:I

    .line 5924
    iget v8, v1, Landroid/net/wifi/aware/ConfigRequest;->mClusterLow:I

    .line 5925
    iget v9, v1, Landroid/net/wifi/aware/ConfigRequest;->mClusterHigh:I

    .line 5926
    iget-object v10, v1, Landroid/net/wifi/aware/ConfigRequest;->mDiscoveryWindowInterval:[I

    move v11, v6

    goto :goto_58

    :cond_50
    const v9, 0xffff

    move-object v10, v2

    move v2, v3

    move v7, v2

    move v8, v7

    move v11, v8

    :goto_58
    move v12, v3

    move-object v13, v4

    .line 5928
    :goto_5a
    iget-object v14, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v14}, Landroid/util/SparseArray;->size()I

    move-result v14

    if-ge v12, v14, :cond_df

    .line 5929
    iget-object v14, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v14, v12}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/android/server/wifi/aware/WifiAwareClientState;

    invoke-virtual {v14}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getConfigRequest()Landroid/net/wifi/aware/ConfigRequest;

    move-result-object v14

    .line 5932
    iget-boolean v15, v14, Landroid/net/wifi/aware/ConfigRequest;->mSupport5gBand:Z

    if-eqz v15, :cond_73

    move v2, v6

    .line 5937
    :cond_73
    iget-boolean v15, v14, Landroid/net/wifi/aware/ConfigRequest;->mSupport6gBand:Z

    .line 5942
    iget v15, v14, Landroid/net/wifi/aware/ConfigRequest;->mMasterPreference:I

    invoke-static {v7, v15}, Ljava/lang/Math;->max(II)I

    move-result v7

    if-nez v11, :cond_83

    .line 5947
    iget v8, v14, Landroid/net/wifi/aware/ConfigRequest;->mClusterLow:I

    .line 5948
    iget v9, v14, Landroid/net/wifi/aware/ConfigRequest;->mClusterHigh:I

    move v11, v6

    goto :goto_8d

    .line 5950
    :cond_83
    iget v15, v14, Landroid/net/wifi/aware/ConfigRequest;->mClusterLow:I

    if-eq v8, v15, :cond_88

    return-object v4

    .line 5951
    :cond_88
    iget v15, v14, Landroid/net/wifi/aware/ConfigRequest;->mClusterHigh:I

    if-eq v9, v15, :cond_8d

    return-object v4

    :cond_8d
    :goto_8d
    move v15, v3

    :goto_8e
    if-gt v15, v6, :cond_c5

    .line 5956
    aget v3, v10, v15

    if-ne v3, v5, :cond_9b

    .line 5957
    iget-object v3, v14, Landroid/net/wifi/aware/ConfigRequest;->mDiscoveryWindowInterval:[I

    aget v3, v3, v15

    aput v3, v10, v15

    goto :goto_c0

    .line 5958
    :cond_9b
    iget-object v3, v14, Landroid/net/wifi/aware/ConfigRequest;->mDiscoveryWindowInterval:[I

    aget v3, v3, v15

    if-ne v3, v5, :cond_a2

    goto :goto_c0

    .line 5961
    :cond_a2
    aget v3, v10, v15

    if-nez v3, :cond_ad

    .line 5962
    iget-object v3, v14, Landroid/net/wifi/aware/ConfigRequest;->mDiscoveryWindowInterval:[I

    aget v3, v3, v15

    aput v3, v10, v15

    goto :goto_c0

    .line 5963
    :cond_ad
    iget-object v3, v14, Landroid/net/wifi/aware/ConfigRequest;->mDiscoveryWindowInterval:[I

    aget v3, v3, v15

    if-nez v3, :cond_b4

    goto :goto_c0

    .line 5966
    :cond_b4
    aget v3, v10, v15

    iget-object v4, v14, Landroid/net/wifi/aware/ConfigRequest;->mDiscoveryWindowInterval:[I

    aget v4, v4, v15

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    aput v3, v10, v15

    :goto_c0
    add-int/lit8 v15, v15, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    goto :goto_8e

    .line 5971
    :cond_c5
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v3

    if-eqz v3, :cond_d9

    invoke-virtual {v14}, Landroid/net/wifi/aware/ConfigRequest;->getVendorData()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_d9

    .line 5972
    invoke-virtual {v14}, Landroid/net/wifi/aware/ConfigRequest;->getVendorData()Ljava/util/List;

    move-result-object v13

    :cond_d9
    add-int/lit8 v12, v12, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    goto/16 :goto_5a

    .line 5975
    :cond_df
    new-instance v0, Landroid/net/wifi/aware/ConfigRequest$Builder;

    invoke-direct {v0}, Landroid/net/wifi/aware/ConfigRequest$Builder;-><init>()V

    invoke-virtual {v0, v2}, Landroid/net/wifi/aware/ConfigRequest$Builder;->setSupport5gBand(Z)Landroid/net/wifi/aware/ConfigRequest$Builder;

    move-result-object v0

    .line 5976
    invoke-virtual {v0, v7}, Landroid/net/wifi/aware/ConfigRequest$Builder;->setMasterPreference(I)Landroid/net/wifi/aware/ConfigRequest$Builder;

    move-result-object v0

    invoke-virtual {v0, v8}, Landroid/net/wifi/aware/ConfigRequest$Builder;->setClusterLow(I)Landroid/net/wifi/aware/ConfigRequest$Builder;

    move-result-object v0

    .line 5977
    invoke-virtual {v0, v9}, Landroid/net/wifi/aware/ConfigRequest$Builder;->setClusterHigh(I)Landroid/net/wifi/aware/ConfigRequest$Builder;

    move-result-object v0

    const/4 v3, 0x0

    :goto_f5
    if-gt v3, v6, :cond_101

    .line 5979
    aget v2, v10, v3

    if-eq v2, v5, :cond_fe

    .line 5980
    invoke-virtual {v0, v3, v2}, Landroid/net/wifi/aware/ConfigRequest$Builder;->setDiscoveryWindowInterval(II)Landroid/net/wifi/aware/ConfigRequest$Builder;

    :cond_fe
    add-int/lit8 v3, v3, 0x1

    goto :goto_f5

    .line 5983
    :cond_101
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v2

    if-eqz v2, :cond_11c

    if-eqz v1, :cond_117

    .line 5986
    invoke-virtual {v1}, Landroid/net/wifi/aware/ConfigRequest;->getVendorData()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_117

    .line 5987
    invoke-virtual {v1}, Landroid/net/wifi/aware/ConfigRequest;->getVendorData()Ljava/util/List;

    move-result-object v13

    :cond_117
    if-eqz v13, :cond_11c

    .line 5990
    invoke-virtual {v0, v13}, Landroid/net/wifi/aware/ConfigRequest$Builder;->setVendorData(Ljava/util/List;)Landroid/net/wifi/aware/ConfigRequest$Builder;

    .line 5993
    :cond_11c
    invoke-virtual {v0}, Landroid/net/wifi/aware/ConfigRequest$Builder;->build()Landroid/net/wifi/aware/ConfigRequest;

    move-result-object v0

    return-object v0
.end method

.method private onAwareDownLocal()V
    .registers 11

    .line 5651
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onAwareDown: mCurrentAwareConfiguration="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentAwareConfiguration:Landroid/net/wifi/aware/ConfigRequest;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareStateManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5653
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentAwareConfiguration:Landroid/net/wifi/aware/ConfigRequest;

    if-nez v0, :cond_1a

    return-void

    :cond_1a
    const/4 v0, 0x0

    move v1, v0

    .line 5657
    :goto_1c
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_72

    .line 5658
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/aware/WifiAwareClientState;

    .line 5659
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    invoke-virtual {v2}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getCreationTime()J

    move-result-wide v4

    iget-object v6, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v6, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v6

    invoke-virtual {v3, v4, v5, v6}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordAttachSessionDuration(JI)V

    .line 5660
    invoke-virtual {v2}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getSessions()Landroid/util/SparseArray;

    move-result-object v3

    move v4, v0

    .line 5661
    :goto_40
    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v5

    if-ge v4, v5, :cond_6c

    .line 5662
    iget-object v5, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    invoke-virtual {v3, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    invoke-virtual {v6}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getCreationTime()J

    move-result-wide v6

    .line 5663
    invoke-virtual {v3, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    invoke-virtual {v8}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->isPublishSession()Z

    move-result v8

    invoke-virtual {v3, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    invoke-virtual {v9}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getSessionId()I

    move-result v9

    .line 5662
    invoke-virtual {v5, v6, v7, v8, v9}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordDiscoverySessionDuration(JZI)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_40

    .line 5665
    :cond_6c
    invoke-virtual {v2}, Lcom/android/server/wifi/aware/WifiAwareClientState;->destroy()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1c

    .line 5667
    :cond_72
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordDisableAware()V

    .line 5669
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 5670
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPairingRequest:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    const/4 v0, 0x0

    .line 5671
    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentAwareConfiguration:Landroid/net/wifi/aware/ConfigRequest;

    .line 5672
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->onAwareDownCleanupSendQueueState()V

    .line 5673
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mDataPathMgr:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->onAwareDownCleanupDataPaths()V

    .line 5674
    sget-object v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->ALL_ZERO_MAC:[B

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentDiscoveryInterfaceMac:[B

    .line 5675
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mDataPathMgr:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->deleteAllInterfaces()V

    .line 5676
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->sendAwareResourcesChangedBroadcast()V

    return-void
.end method

.method private onBootStrappingConfirmReceivedLocal(IIII[B)Z
    .registers 18

    move/from16 v3, p4

    .line 5773
    iget-object v4, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mBootstrappingRequest:Landroid/util/SparseArray;

    invoke-virtual {v4, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;

    .line 5774
    iget-object v5, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mBootstrappingRequest:Landroid/util/SparseArray;

    invoke-virtual {v5, p1}, Landroid/util/SparseArray;->remove(I)V

    const/4 v1, 0x0

    if-nez v4, :cond_13

    return v1

    :cond_13
    const/4 v5, 0x2

    .line 5778
    const-string v6, "WifiAwareStateManager"

    const/4 v9, 0x1

    if-ne p3, v5, :cond_3f

    if-lez v3, :cond_3f

    .line 5779
    iget-boolean v5, v4, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;->mIsComeBackFollowUp:Z

    if-nez v5, :cond_3a

    .line 5780
    iget v1, v4, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;->mClientId:I

    iget v2, v4, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;->mSessionId:I

    iget v5, v4, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;->mPeerId:I

    iget v6, v4, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;->mMethod:I

    mul-int/lit16 v3, v3, 0x400

    div-int/lit16 v3, v3, 0x3e8

    int-to-long v7, v3

    move v3, v5

    move-wide v10, v7

    move v7, v6

    move-wide v5, v10

    iget-object v8, v4, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;->mSsi:[B

    move-object v0, p0

    move v4, v7

    move-object/from16 v7, p5

    invoke-virtual/range {v0 .. v8}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->initiateBootStrappingSetupRequest(IIIIJ[B[B)V

    return v9

    .line 5784
    :cond_3a
    const-string v3, "onBootStrappingConfirmReceivedLocal come back event on acomback followup request, handle it as reject!"

    invoke-static {v6, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 5788
    :cond_3f
    iget v3, v4, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;->mClientId:I

    iget v5, v4, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;->mSessionId:I

    const-string v7, "onBootStrappingConfirmReceivedLocal"

    invoke-direct {p0, v3, v5, v7}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getClientSession(IILjava/lang/String;)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object v3

    if-nez v3, :cond_4c

    return v1

    :cond_4c
    if-nez p3, :cond_4f

    move v1, v9

    .line 5794
    :cond_4f
    iget v2, v4, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;->mPeerId:I

    iget v4, v4, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;->mMethod:I

    invoke-virtual {v3, v2, v1, v4}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onBootStrappingConfirmReceived(IZI)V

    if-nez v1, :cond_6d

    .line 5796
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_6d

    .line 5797
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "bootstrapping request reject, reason="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6d
    return v9
.end method

.method private onBootstrappingRequestReceivedLocal(II[BII[B)V
    .registers 16

    .line 5759
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getClientSessionForPubSubId(I)Landroid/util/Pair;

    move-result-object v0

    if-nez v0, :cond_1a

    .line 5761
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "onBootstrappingRequestReceivedLocal: no session found for pubSubId="

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiAwareStateManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 5765
    :cond_1a
    iget-object p1, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    invoke-virtual {p1, p5}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getMatchedBootstrappingMethod(I)I

    move-result v7

    .line 5766
    iget-object p1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/wifi/aware/WifiAwareClientState;

    invoke-virtual {p1}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getClientId()I

    move-result v2

    iget-object p1, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    invoke-virtual {p1}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getSessionId()I

    move-result v3

    iget-object p1, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    .line 5767
    invoke-virtual {p1, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getPeerIdOrAddIfNew(I[B)I

    move-result v4

    if-eqz v7, :cond_42

    const/4 p1, 0x1

    :goto_3d
    move-object v1, p0

    move v6, p1

    move v5, p4

    move-object v8, p6

    goto :goto_44

    :cond_42
    const/4 p1, 0x0

    goto :goto_3d

    .line 5766
    :goto_44
    invoke-direct/range {v1 .. v8}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->respondToBootstrappingRequest(IIIIZI[B)V

    return-void
.end method

.method private onCapabilitiesUpdatedResponseLocal(Lcom/android/server/wifi/aware/Capabilities;)V
    .registers 5

    .line 5003
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    if-eqz v0, :cond_17

    .line 5004
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onCapabilitiesUpdatedResponseLocal: capabilites="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareStateManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 5007
    :cond_17
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCapabilities:Lcom/android/server/wifi/aware/Capabilities;

    .line 5008
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCapabilities:Lcom/android/server/wifi/aware/Capabilities;

    iget v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mMaxNdpSessionLimit:I

    iput v0, p1, Lcom/android/server/wifi/aware/Capabilities;->ndpSessionLimit:I

    .line 5009
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiAwarePullAtomCallback:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwarePullAtomCallback;

    if-eqz p1, :cond_24

    goto :goto_46

    .line 5013
    :cond_24
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mContext:Landroid/content/Context;

    const-class v0, Landroid/app/StatsManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/StatsManager;

    if-eqz p1, :cond_46

    .line 5015
    new-instance v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwarePullAtomCallback;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwarePullAtomCallback;-><init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;Lcom/android/server/wifi/aware/WifiAwareStateManager-IA;)V

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiAwarePullAtomCallback:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwarePullAtomCallback;

    .line 5016
    new-instance v0, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mHandler:Landroid/os/Handler;

    invoke-direct {v0, v2}, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiAwarePullAtomCallback:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwarePullAtomCallback;

    const/16 v2, 0x27ce

    invoke-virtual {p1, v2, v1, v0, p0}, Landroid/app/StatsManager;->setPullAtomCallback(ILandroid/app/StatsManager$PullAtomMetadata;Ljava/util/concurrent/Executor;Landroid/app/StatsManager$StatsPullAtomCallback;)V

    :cond_46
    :goto_46
    return-void
.end method

.method private onClusterChangeLocal(I[B)V
    .registers 6

    .line 5516
    iput-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClusterId:[B

    .line 5517
    iput p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClusterEventType:I

    .line 5519
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    if-eqz v0, :cond_2b

    .line 5520
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onClusterChange: clusterEventType="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", clusterId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5521
    invoke-static {p2}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 5520
    const-string v1, "WifiAwareStateManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2b
    const/4 v0, 0x0

    .line 5524
    :goto_2c
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_44

    .line 5525
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/aware/WifiAwareClientState;

    .line 5526
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentDiscoveryInterfaceMac:[B

    invoke-virtual {v1, p1, p2, v2}, Lcom/android/server/wifi/aware/WifiAwareClientState;->onClusterChange(I[B[B)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2c

    .line 5529
    :cond_44
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordEnableAware()V

    return-void
.end method

.method private onConfigCompletedLocal(Landroid/os/Message;)V
    .registers 25

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    .line 4619
    const-string v2, "Connect success for clientId:"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onConfigCompleted: completedCommand="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "WifiAwareStateManager"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4621
    iget v3, v0, Landroid/os/Message;->arg1:I

    const/16 v5, 0x78

    const/4 v6, 0x0

    const/16 v7, 0x64

    if-ne v3, v7, :cond_e8

    .line 4622
    iget-object v3, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentAwareConfiguration:Landroid/net/wifi/aware/ConfigRequest;

    if-nez v3, :cond_3c

    .line 4623
    iget-object v3, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCapabilities:Lcom/android/server/wifi/aware/Capabilities;

    if-nez v3, :cond_31

    .line 4624
    invoke-virtual {v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->queryCapabilities()V

    .line 4625
    invoke-direct {v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->createAllDataInterfaces()V

    goto :goto_36

    .line 4627
    :cond_31
    iget-object v3, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mDataPathMgr:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-virtual {v3}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->createAllInterfaces()V

    .line 4629
    :goto_36
    iget-wide v8, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mStartTime:J

    invoke-direct {v1, v7, v6, v8, v9}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->recordHalApiCall(IIJ)V

    goto :goto_41

    .line 4631
    :cond_3c
    iget-wide v7, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mStartTime:J

    invoke-direct {v1, v5, v6, v7, v8}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->recordHalApiCall(IIJ)V

    .line 4634
    :goto_41
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v3

    .line 4636
    iget v9, v0, Landroid/os/Message;->arg2:I

    .line 4637
    iget-object v0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/util/Pair;

    .line 4639
    iget-object v5, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v14, v5

    check-cast v14, Landroid/net/wifi/aware/IWifiAwareEventCallback;

    .line 4640
    const-string v5, "config"

    .line 4641
    invoke-virtual {v3, v5}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v5

    move-object v15, v5

    check-cast v15, Landroid/net/wifi/aware/ConfigRequest;

    .line 4642
    const-string v5, "uid"

    invoke-virtual {v3, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v8

    .line 4643
    const-string v5, "pid"

    invoke-virtual {v3, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v11

    .line 4644
    const-string v5, "notify_identity_chg"

    invoke-virtual {v3, v5}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v16

    .line 4646
    const-string v5, "calling_package"

    invoke-virtual {v3, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 4647
    const-string v5, "calling_feature_id"

    invoke-virtual {v3, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 4648
    const-string v5, "aware_offload"

    invoke-virtual {v3, v5}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v21

    .line 4649
    const-string v5, "caller_type"

    invoke-virtual {v3, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v22

    .line 4651
    new-instance v7, Lcom/android/server/wifi/aware/WifiAwareClientState;

    move v10, v8

    iget-object v8, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mContext:Landroid/content/Context;

    .line 4653
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v17

    iget-object v3, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object/from16 v20, v0

    move-object/from16 v19, v3

    invoke-direct/range {v7 .. v22}, Lcom/android/server/wifi/aware/WifiAwareClientState;-><init>(Landroid/content/Context;IIILjava/lang/String;Ljava/lang/String;Landroid/net/wifi/aware/IWifiAwareEventCallback;Landroid/net/wifi/aware/ConfigRequest;ZJLcom/android/server/wifi/util/WifiPermissionsUtil;Ljava/lang/Object;ZI)V

    move-object v3, v7

    move-object v12, v13

    .line 4655
    iget-boolean v0, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    iget-boolean v5, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    invoke-virtual {v3, v0, v5}, Lcom/android/server/wifi/aware/WifiAwareClientState;->enableVerboseLogging(ZZ)V

    .line 4656
    iget-object v0, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v0, v9, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 4657
    iget-object v7, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    move v8, v10

    iget-object v10, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    move v13, v9

    move/from16 v9, v16

    move/from16 v11, v22

    invoke-virtual/range {v7 .. v13}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordAttachSession(IZLandroid/util/SparseArray;ILjava/lang/String;I)V

    move v9, v13

    .line 4660
    :try_start_b3
    iget-boolean v0, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    if-eqz v0, :cond_c9

    .line 4661
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_c9

    :catch_c7
    move-exception v0

    goto :goto_cd

    .line 4663
    :cond_c9
    :goto_c9
    invoke-interface {v14, v9}, Landroid/net/wifi/aware/IWifiAwareEventCallback;->onConnectSuccess(I)V
    :try_end_cc
    .catch Landroid/os/RemoteException; {:try_start_b3 .. :try_end_cc} :catch_c7

    goto :goto_de

    .line 4665
    :goto_cd
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "onConfigCompletedLocal onConnectSuccess(): RemoteException (FYI): "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4668
    :goto_de
    iget v0, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClusterEventType:I

    iget-object v2, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClusterId:[B

    iget-object v5, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentDiscoveryInterfaceMac:[B

    invoke-virtual {v3, v0, v2, v5}, Lcom/android/server/wifi/aware/WifiAwareClientState;->onClusterChange(I[B[B)V

    goto :goto_f9

    :cond_e8
    const/16 v2, 0x65

    if-ne v3, v2, :cond_f2

    .line 4670
    iget-wide v2, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mStartTime:J

    invoke-direct {v1, v5, v6, v2, v3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->recordHalApiCall(IIJ)V

    goto :goto_f9

    :cond_f2
    if-ne v3, v5, :cond_142

    .line 4675
    iget-wide v2, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mStartTime:J

    invoke-direct {v1, v5, v6, v2, v3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->recordHalApiCall(IIJ)V

    :goto_f9
    const/4 v0, 0x0

    .line 4684
    invoke-direct {v1, v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mergeConfigRequests(Landroid/net/wifi/aware/ConfigRequest;)Landroid/net/wifi/aware/ConfigRequest;

    move-result-object v0

    iput-object v0, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentAwareConfiguration:Landroid/net/wifi/aware/ConfigRequest;

    if-nez v0, :cond_107

    .line 4686
    const-string v0, "onConfigCompletedLocal: got a null merged configuration after config!?"

    invoke-static {v4, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 4688
    :cond_107
    invoke-direct {v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->doesAnyClientNeedIdentityChangeNotifications()Z

    move-result v0

    iput-boolean v0, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentIdentityNotification:Z

    .line 4689
    invoke-direct {v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->doesAnyClientNeedRanging()Z

    move-result v0

    iput-boolean v0, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentRangingEnabled:Z

    .line 4690
    invoke-direct {v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getInstantModeFromAllClients()I

    move-result v0

    iput v0, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mInstantCommModeClientRequest:I

    .line 4695
    iget-object v2, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    if-nez v0, :cond_121

    .line 4692
    invoke-virtual {v2, v6}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->reportAwareInstantModeEnabled(Z)V

    return-void

    :cond_121
    const/4 v0, 0x1

    .line 4695
    invoke-virtual {v2, v0}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->reportAwareInstantModeEnabled(Z)V

    .line 4696
    iget-boolean v0, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mInstantCommModeGlobalEnable:Z

    if-nez v0, :cond_141

    .line 4698
    iget-object v0, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda11;

    invoke-direct {v2, v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda11;-><init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V

    iget-object v1, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f050007

    .line 4699
    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    int-to-long v3, v1

    .line 4698
    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_141
    return-void

    .line 4680
    :cond_142
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onConfigCompletedLocal: unexpected completedCommand="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private onConfigFailedLocal(Landroid/os/Message;I)V
    .registers 7

    .line 4704
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    const-string v1, "WifiAwareStateManager"

    if-eqz v0, :cond_1f

    .line 4705
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onConfigFailedLocal: failedCommand="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", reason="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 4709
    :cond_1f
    iget v0, p1, Landroid/os/Message;->arg1:I

    const/16 v2, 0x64

    if-ne v0, v2, :cond_55

    .line 4710
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiAwareNativeManager:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->releaseAware()V

    .line 4711
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/util/Pair;

    .line 4713
    iget-object p1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Landroid/net/wifi/aware/IWifiAwareEventCallback;

    .line 4715
    :try_start_32
    invoke-interface {p1, p2}, Landroid/net/wifi/aware/IWifiAwareEventCallback;->onConnectFail(I)V

    .line 4716
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    const/4 v0, 0x0

    const/4 v3, 0x0

    invoke-virtual {p1, p2, v3, v0, v3}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordAttachStatus(IILjava/lang/String;I)V
    :try_end_3c
    .catch Landroid/os/RemoteException; {:try_start_32 .. :try_end_3c} :catch_3d

    goto :goto_4f

    :catch_3d
    move-exception p1

    .line 4718
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "onConfigFailedLocal onConnectFail(): RemoteException (FYI): "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4720
    :goto_4f
    iget-wide v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mStartTime:J

    invoke-direct {p0, v2, p2, v0, v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->recordHalApiCall(IIJ)V

    return-void

    :cond_55
    const/16 v2, 0x65

    const/16 v3, 0x78

    if-ne v0, v2, :cond_61

    .line 4722
    iget-wide v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mStartTime:J

    invoke-direct {p0, v3, p2, v0, v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->recordHalApiCall(IIJ)V

    return-void

    :cond_61
    if-ne v0, v3, :cond_69

    .line 4731
    iget-wide v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mStartTime:J

    invoke-direct {p0, v3, p2, v0, v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->recordHalApiCall(IIJ)V

    return-void

    .line 4737
    :cond_69
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "onConfigFailedLocal: unexpected failedCommand="

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private onCreateDataPathInterfaceResponseLocal(Landroid/os/Message;ZI)V
    .registers 7

    .line 5041
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    const-string v1, "WifiAwareStateManager"

    if-eqz v0, :cond_27

    .line 5042
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onCreateDataPathInterfaceResponseLocal: command="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", success="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", reasonOnFailure="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_27
    if-eqz p2, :cond_4a

    .line 5047
    iget-boolean p2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    if-eqz p2, :cond_40

    .line 5048
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "onCreateDataPathInterfaceResponseLocal: successfully created interface "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 5051
    :cond_40
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mDataPathMgr:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->onInterfaceCreated(Ljava/lang/String;)V

    return-void

    .line 5053
    :cond_4a
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "onCreateDataPathInterfaceResponseLocal: failed when trying to create interface "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ". Reason code="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private onDataPathConfirmLocal(I[BZI[BLjava/util/List;)Z
    .registers 14

    .line 5836
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mActiveNdps:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    if-eqz v0, :cond_1a

    if-nez p3, :cond_14

    .line 5839
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mActiveNdps:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 5840
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->cleanupNdi()V

    :cond_14
    move-object p0, v0

    .line 5842
    invoke-virtual/range {p0 .. p6}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onDataPathConfirm(I[BZI[BLjava/util/List;)Z

    move-result p0

    return p0

    .line 5844
    :cond_1a
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mDataPathMgr:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    move v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->onDataPathConfirm(I[BZI[BLjava/util/List;)Z

    move-result p0

    return p0
.end method

.method private onDataPathRequestLocal(I[BI[B)V
    .registers 6

    .line 5820
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mDataPathMgr:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->onDataPathRequest(I[BI[B)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 5825
    :cond_9
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getClientSessionForPubSubId(I)Landroid/util/Pair;

    move-result-object v0

    if-nez v0, :cond_23

    .line 5827
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "onDatePathRequestLocal: no session found for pubSubId="

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiAwareStateManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 5830
    :cond_23
    iget-object p1, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    invoke-virtual {p1, p2, p3, p4}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onDataPathRequestReceived([BI[B)I

    move-result p1

    .line 5831
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPendingRequest:Landroid/util/SparseIntArray;

    invoke-virtual {p0, p1, p3}, Landroid/util/SparseIntArray;->append(II)V

    return-void
.end method

.method private onDeleteDataPathInterfaceResponseLocal(Landroid/os/Message;ZI)V
    .registers 7

    .line 5062
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    const-string v1, "WifiAwareStateManager"

    if-eqz v0, :cond_27

    .line 5063
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onDeleteDataPathInterfaceResponseLocal: command="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", success="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", reasonOnFailure="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_27
    if-eqz p2, :cond_51

    .line 5068
    iget-boolean p2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    if-eqz p2, :cond_40

    .line 5069
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "onDeleteDataPathInterfaceResponseLocal: successfully deleted interface "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 5072
    :cond_40
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    .line 5073
    iget-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mDataPathMgr:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->onInterfaceDeleted(Ljava/lang/String;)V

    .line 5074
    iget-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mNdiName:Ljava/lang/String;

    if-ne p2, p1, :cond_50

    const/4 p1, 0x0

    .line 5075
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mNdiName:Ljava/lang/String;

    :cond_50
    return-void

    .line 5078
    :cond_51
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "onDeleteDataPathInterfaceResponseLocal: failed when trying to delete interface "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ". Reason code="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private onDisableResponseLocal(Landroid/os/Message;I)V
    .registers 7

    .line 4742
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onDisableResponseLocal: command="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "WifiAwareStateManager"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p2, :cond_34

    .line 4749
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "onDisableResponseLocal: FAILED!? command="

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4753
    :cond_34
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_43

    .line 4756
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiAwareNativeManager:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-virtual {p1}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->releaseAware()V

    .line 4758
    :cond_43
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordDisableAware()V

    return-void
.end method

.method private onEndPathEndResponseLocal(Landroid/os/Message;ZI)V
    .registers 5

    .line 5421
    iget-boolean p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    if-eqz p0, :cond_27

    .line 5422
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "onEndPathEndResponseLocal: command="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", success="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ", reasonOnFailure="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiAwareStateManager"

    invoke-static {p1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_27
    return-void
.end method

.method private onInitiateBootStrappingResponseFailLocal(Landroid/os/Message;I)V
    .registers 10

    .line 5229
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    if-eqz v0, :cond_1f

    .line 5230
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onInitiateBootStrappingResponseFailLocal: command="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "WifiAwareStateManager"

    invoke-static {v0, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 5233
    :cond_1f
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p2

    .line 5234
    new-instance v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;

    iget v1, p1, Landroid/os/Message;->arg2:I

    const-string p1, "session_id"

    .line 5235
    invoke-virtual {p2, p1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    const-string p1, "peer_id"

    .line 5236
    invoke-virtual {p2, p1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    const-string p1, "bootstrapping_method"

    .line 5237
    invoke-virtual {p2, p1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    const-string p1, "bootstrapping_is_come_back"

    .line 5238
    invoke-virtual {p2, p1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v5

    const-string p1, "ssi_data"

    .line 5239
    invoke-virtual {p2, p1}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v6

    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;-><init>(IIIIZ[B)V

    .line 5241
    iget p1, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;->mClientId:I

    iget p2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;->mSessionId:I

    const-string v1, "onInitiateBootStrappingResponseFailLocal"

    invoke-direct {p0, p1, p2, v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getClientSession(IILjava/lang/String;)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object p0

    if-nez p0, :cond_55

    return-void

    .line 5246
    :cond_55
    iget p1, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;->mPeerId:I

    const/4 p2, 0x0

    iget v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;->mMethod:I

    invoke-virtual {p0, p1, p2, v0}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onBootStrappingConfirmReceived(IZI)V

    return-void
.end method

.method private onInitiateBootstrappingResponseSuccessLocal(Landroid/os/Message;I)Z
    .registers 11

    .line 5206
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    if-eqz v0, :cond_1f

    .line 5207
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onInitiateBootstrappingResponseSuccessLocal: command="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", ndpId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareStateManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 5210
    :cond_1f
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    .line 5211
    new-instance v1, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;

    iget v2, p1, Landroid/os/Message;->arg2:I

    const-string p1, "session_id"

    .line 5212
    invoke-virtual {v0, p1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    const-string p1, "peer_id"

    .line 5213
    invoke-virtual {v0, p1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    const-string p1, "bootstrapping_method"

    .line 5214
    invoke-virtual {v0, p1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v5

    const-string p1, "bootstrapping_is_come_back"

    .line 5215
    invoke-virtual {v0, p1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v6

    const-string p1, "ssi_data"

    .line 5216
    invoke-virtual {v0, p1}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v7

    invoke-direct/range {v1 .. v7}, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;-><init>(IIIIZ[B)V

    .line 5217
    iget p1, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;->mClientId:I

    iget v0, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;->mSessionId:I

    const-string v2, "onInitiateBootstrappingResponseSuccessLocal"

    invoke-direct {p0, p1, v0, v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getClientSession(IILjava/lang/String;)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object p1

    if-nez p1, :cond_56

    const/4 p0, 0x0

    return p0

    .line 5223
    :cond_56
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mBootstrappingRequest:Landroid/util/SparseArray;

    invoke-virtual {p0, p2, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/4 p0, 0x1

    return p0
.end method

.method private onInitiateDataPathResponseFailLocal(Landroid/os/Message;I)V
    .registers 6

    .line 5345
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    const-string v1, "WifiAwareStateManager"

    if-eqz v0, :cond_1f

    .line 5346
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onInitiateDataPathResponseFailLocal: command="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", reason="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 5350
    :cond_1f
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-nez v0, :cond_25

    const/4 v2, 0x0

    goto :goto_28

    .line 5351
    :cond_25
    move-object v2, v0

    check-cast v2, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    :goto_28
    if-eqz v2, :cond_31

    .line 5353
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mDataPathMgr:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    check-cast v0, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    invoke-virtual {v2, v0, p2}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->onDataPathInitiateFail(Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;I)V

    .line 5355
    :cond_31
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p2

    .line 5356
    const-string v0, "peer_id"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 5357
    iget p1, p1, Landroid/os/Message;->arg2:I

    .line 5358
    const-string v2, "session_id"

    invoke-virtual {p2, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p2

    .line 5359
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/aware/WifiAwareClientState;

    if-nez p0, :cond_5f

    .line 5361
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "onInitiateDataPathResponseFailLocal: no client exists for clientId="

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 5366
    :cond_5f
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getSession(I)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object p0

    if-nez p0, :cond_7f

    .line 5368
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "onInitiateDataPathResponseFailLocal: no session exists for clientId="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", sessionId="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_7f
    const/4 p1, 0x5

    .line 5372
    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onDataPathRequestFailure(II)V

    return-void
.end method

.method private onInitiateDataPathResponseSuccessLocal(Landroid/os/Message;I)Z
    .registers 8

    .line 5130
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-nez v0, :cond_6

    const/4 v1, 0x0

    goto :goto_9

    .line 5131
    :cond_6
    move-object v1, v0

    check-cast v1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    :goto_9
    if-eqz v1, :cond_14

    .line 5133
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mDataPathMgr:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    check-cast v0, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    .line 5134
    invoke-virtual {p0, v0, p2}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->onDataPathInitiateSuccess(Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;I)Z

    move-result p0

    return p0

    .line 5136
    :cond_14
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    .line 5137
    const-string v1, "peer_id"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 5138
    iget p1, p1, Landroid/os/Message;->arg2:I

    .line 5139
    const-string v2, "session_id"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 5140
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/aware/WifiAwareClientState;

    const/4 v3, 0x0

    .line 5141
    const-string v4, "WifiAwareStateManager"

    if-nez v2, :cond_48

    .line 5142
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onInitiateDataPathResponseFailLocal: no client exists for clientId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 5144
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->endDataPath(I)V

    return v3

    .line 5148
    :cond_48
    invoke-virtual {v2, v0}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getSession(I)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object v2

    if-nez v2, :cond_6b

    .line 5150
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onInitiateDataPathResponseFailLocal: no session exists for clientId="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", sessionId="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 5152
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->endDataPath(I)V

    return v3

    .line 5155
    :cond_6b
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mActiveNdps:Landroid/util/SparseArray;

    invoke-virtual {p0, p2, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 5156
    invoke-virtual {v2, v1, p2}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onDataPathRequestSuccess(II)Z

    move-result p0

    return p0
.end method

.method private onInitiatePairingResponseFailLocal(Landroid/os/Message;I)V
    .registers 7

    .line 5183
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    if-eqz v0, :cond_1f

    .line 5184
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onInitiatePairingResponseFailLocal: command="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "WifiAwareStateManager"

    invoke-static {v0, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 5187
    :cond_1f
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p2

    .line 5188
    new-instance v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;

    iget p1, p1, Landroid/os/Message;->arg2:I

    const-string v1, "session_id"

    .line 5189
    invoke-virtual {p2, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    const-string v2, "peer_id"

    .line 5190
    invoke-virtual {p2, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    const-string v3, "pairing_alias"

    .line 5191
    invoke-virtual {p2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, p1, v1, v2, v3}, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;-><init>(IIILjava/lang/String;)V

    .line 5193
    iget p1, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;->mClientId:I

    iget v1, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;->mSessionId:I

    const-string v2, "onInitiatePairingResponseFailLocal"

    invoke-direct {p0, p1, v1, v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getClientSession(IILjava/lang/String;)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object p0

    if-nez p0, :cond_49

    goto :goto_59

    .line 5198
    :cond_49
    const-string p1, "pairing_type"

    invoke-virtual {p2, p1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_59

    .line 5199
    iget p1, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;->mPeerId:I

    iget-object p2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;->mAlias:Ljava/lang/String;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2, v0}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onPairingConfirmReceived(IZLjava/lang/String;I)V

    :cond_59
    :goto_59
    return-void
.end method

.method private onInitiatePairingResponseSuccessLocal(Landroid/os/Message;I)Z
    .registers 8

    .line 5161
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    if-eqz v0, :cond_1f

    .line 5162
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onInitiatePairingResponseSuccessLocal: command="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", ndpId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareStateManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 5165
    :cond_1f
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    .line 5166
    new-instance v1, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;

    iget p1, p1, Landroid/os/Message;->arg2:I

    const-string v2, "session_id"

    .line 5167
    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    const-string v3, "peer_id"

    .line 5168
    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    const-string v4, "pairing_alias"

    .line 5169
    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, p1, v2, v3, v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;-><init>(IIILjava/lang/String;)V

    .line 5171
    iget p1, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;->mClientId:I

    iget v0, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;->mSessionId:I

    const-string v2, "onInitiatePairingResponseSuccessLocal"

    invoke-direct {p0, p1, v0, v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getClientSession(IILjava/lang/String;)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object p1

    if-nez p1, :cond_4a

    const/4 p0, 0x0

    return p0

    .line 5177
    :cond_4a
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPairingRequest:Landroid/util/SparseArray;

    invoke-virtual {p0, p2, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/4 p0, 0x1

    return p0
.end method

.method private onInterfaceAddressChangeLocal([B)V
    .registers 4

    .line 5488
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onInterfaceAddressChange: mac="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareStateManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5490
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentDiscoveryInterfaceMac:[B

    const/4 v0, 0x0

    .line 5492
    :goto_1e
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_34

    .line 5493
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/aware/WifiAwareClientState;

    .line 5494
    invoke-virtual {v1, p1}, Lcom/android/server/wifi/aware/WifiAwareClientState;->onInterfaceAddressChange([B)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1e

    .line 5497
    :cond_34
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordEnableAware()V

    return-void
.end method

.method private onMatchExpiredLocal(II)V
    .registers 7

    .line 5581
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    const-string v1, "WifiAwareStateManager"

    if-eqz v0, :cond_1f

    .line 5582
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onMatchExpiredNotification: pubSubId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", requestorInstanceId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 5588
    :cond_1f
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getClientSessionForPubSubId(I)Landroid/util/Pair;

    move-result-object v0

    if-nez v0, :cond_37

    .line 5590
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "onMatch: no session found for pubSubId="

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 5594
    :cond_37
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    iget-object p1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/wifi/aware/WifiAwareClientState;

    invoke-virtual {p1}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getClientId()I

    move-result p1

    iget-object v1, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    invoke-virtual {v1}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getSessionId()I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-virtual {p0, p1, v1, v2, v3}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->updatePeerFoundResult(IIII)V

    .line 5597
    iget-object p0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    invoke-virtual {p0, p2}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onMatchExpired(I)V

    return-void
.end method

.method private onMatchLocal(II[B[B[BIII[B[B[BLandroid/net/wifi/aware/AwarePairingConfig;Ljava/util/List;)V
    .registers 28

    move/from16 v5, p6

    .line 5536
    iget-boolean v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    const-string v2, "WifiAwareStateManager"

    if-eqz v1, :cond_80

    .line 5537
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "onMatch: pubSubId="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", requestorInstanceId="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v3, p2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", peerDiscoveryMac="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5539
    invoke-static/range {p3 .. p3}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", serviceSpecificInfo="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5540
    invoke-static/range {p4 .. p4}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", matchFilter="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5541
    invoke-static/range {p5 .. p5}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", rangingIndication="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", rangeMm="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v6, p7

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", nonce="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5543
    invoke-static/range {p10 .. p10}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", tag="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5544
    invoke-static/range {p11 .. p11}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", pairingConfig="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v10, p12

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 5537
    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_86

    :cond_80
    move/from16 v3, p2

    move/from16 v6, p7

    move-object/from16 v10, p12

    .line 5549
    :goto_86
    invoke-direct/range {p0 .. p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getClientSessionForPubSubId(I)Landroid/util/Pair;

    move-result-object v12

    if-nez v12, :cond_9e

    .line 5551
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "onMatch: no session found for pubSubId="

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 5555
    :cond_9e
    iget-object v0, v12, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->isRangingEnabled()Z

    move-result v0

    const/4 v13, 0x1

    if-eqz v0, :cond_b3

    .line 5556
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    if-eqz v5, :cond_af

    move v1, v13

    goto :goto_b0

    :cond_af
    const/4 v1, 0x0

    :goto_b0
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordMatchIndicationForRangeEnabledSubscribe(Z)V

    .line 5558
    :cond_b3
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPairingConfigManager:Lcom/android/server/wifi/aware/PairingConfigManager;

    iget-object v1, v12, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Lcom/android/server/wifi/aware/WifiAwareClientState;

    .line 5559
    invoke-virtual {v1}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getCallingPackage()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v2, p3

    move-object/from16 v4, p10

    move-object/from16 v7, p11

    .line 5558
    invoke-virtual {v0, v1, v4, v7, v2}, Lcom/android/server/wifi/aware/PairingConfigManager;->getPairedDeviceAlias(Ljava/lang/String;[B[B[B)Ljava/lang/String;

    move-result-object v9

    .line 5560
    iget-object v0, v12, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-object/from16 v4, p5

    move/from16 v7, p8

    move-object/from16 v8, p9

    move-object/from16 v11, p13

    move v1, v3

    move-object/from16 v3, p4

    invoke-virtual/range {v0 .. v11}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onMatch(I[B[B[BIII[BLjava/lang/String;Landroid/net/wifi/aware/AwarePairingConfig;Ljava/util/List;)I

    move-result v0

    .line 5564
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    iget-object v2, v12, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Lcom/android/server/wifi/aware/WifiAwareClientState;

    invoke-virtual {v2}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getClientId()I

    move-result v2

    iget-object v3, v12, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    invoke-virtual {v3}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getSessionId()I

    move-result v3

    invoke-virtual {v1, v2, v3, v13, v5}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->updatePeerFoundResult(IIII)V

    .line 5567
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_f6

    goto :goto_fe

    .line 5570
    :cond_f6
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPairingConfigManager:Lcom/android/server/wifi/aware/PairingConfigManager;

    .line 5571
    invoke-virtual {v1, v9}, Lcom/android/server/wifi/aware/PairingConfigManager;->getSecurityInfoPairedDevice(Ljava/lang/String;)Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;

    move-result-object v1

    if-nez v1, :cond_ff

    :goto_fe
    return-void

    .line 5575
    :cond_ff
    iget-object v2, v12, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Lcom/android/server/wifi/aware/WifiAwareClientState;

    invoke-virtual {v2}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getClientId()I

    move-result v2

    iget-object v3, v12, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    invoke-virtual {v3}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getSessionId()I

    move-result v3

    iget-object v4, v1, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->mNpk:[B

    iget v5, v1, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->mAkm:I

    iget v1, v1, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->mCipherSuite:I

    move-object p1, p0

    move/from16 p4, v0

    move/from16 p8, v1

    move/from16 p2, v2

    move/from16 p3, v3

    move-object/from16 p6, v4

    move/from16 p7, v5

    move-object/from16 p5, v9

    invoke-direct/range {p1 .. p8}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->initiateNanPairingVerificationRequest(IIILjava/lang/String;[BII)V

    return-void
.end method

.method private onMessageReceivedLocal(II[B[B)V
    .registers 8

    .line 5634
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiAwareStateManager"

    if-eqz v0, :cond_2f

    .line 5635
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onMessageReceivedLocal: pubSubId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", requestorInstanceId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", peerDiscoveryMac="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5637
    invoke-static {p3}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 5635
    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 5641
    :cond_2f
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getClientSessionForPubSubId(I)Landroid/util/Pair;

    move-result-object p0

    if-nez p0, :cond_47

    .line 5643
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "onMessageReceivedLocal: no session found for pubSubId="

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 5647
    :cond_47
    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    invoke-virtual {p0, p2, p3, p4}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onMessageReceived(I[B[B)V

    return-void
.end method

.method private onMessageSendFailLocal(Landroid/os/Message;I)V
    .registers 7

    .line 4981
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    const-string v1, "WifiAwareStateManager"

    if-eqz v0, :cond_1f

    .line 4982
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onMessageSendFailLocal: failedCommand="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", reason="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 4985
    :cond_1f
    iget v0, p1, Landroid/os/Message;->arg2:I

    .line 4986
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "session_id"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 4987
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v3, "message_id"

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    .line 4989
    const-string v3, "onMessageSendFailLocal"

    invoke-direct {p0, v0, v2, v3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getClientSession(IILjava/lang/String;)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object p0

    if-nez p0, :cond_3e

    return-void

    .line 4996
    :cond_3e
    :try_start_3e
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getCallback()Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onMessageSendFail(II)V
    :try_end_45
    .catch Landroid/os/RemoteException; {:try_start_3e .. :try_end_45} :catch_46

    return-void

    :catch_46
    move-exception p0

    .line 4998
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "onMessageSendFailLocal: onMessageSendFail RemoteException="

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private onMessageSendSuccessLocal(Landroid/os/Message;)V
    .registers 6

    .line 4958
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    const-string v1, "WifiAwareStateManager"

    if-eqz v0, :cond_17

    .line 4959
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onMessageSendSuccessLocal: completedCommand="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 4962
    :cond_17
    iget v0, p1, Landroid/os/Message;->arg2:I

    .line 4963
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "session_id"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 4964
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v3, "message_id"

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    .line 4966
    const-string v3, "onMessageSendSuccessLocal"

    invoke-direct {p0, v0, v2, v3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getClientSession(IILjava/lang/String;)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object p0

    if-nez p0, :cond_36

    return-void

    .line 4973
    :cond_36
    :try_start_36
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getCallback()Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    move-result-object p0

    invoke-interface {p0, p1}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onMessageSendSuccess(I)V
    :try_end_3d
    .catch Landroid/os/RemoteException; {:try_start_36 .. :try_end_3d} :catch_3e

    return-void

    :catch_3e
    move-exception p0

    .line 4975
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "onMessageSendSuccessLocal: RemoteException (FYI): "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private onPairingConfirmReceivedLocal(IZIIZLcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;)Z
    .registers 12

    .line 5721
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPairingRequest:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;

    .line 5722
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPairingRequest:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->remove(I)V

    const/4 p1, 0x0

    if-nez v0, :cond_11

    return p1

    .line 5726
    :cond_11
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    iget v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;->mClientId:I

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/aware/WifiAwareClientState;

    .line 5727
    const-string v2, "WifiAwareStateManager"

    if-nez v1, :cond_33

    .line 5728
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "onPairingConfirmReceivedLocal: no client exists for clientId="

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;->mClientId:I

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return p1

    .line 5734
    :cond_33
    iget v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;->mSessionId:I

    invoke-virtual {v1, v3}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getSession(I)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object v3

    if-nez v3, :cond_59

    .line 5736
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "onPairingConfirmReceivedLocal: no session exists for clientId="

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;->mClientId:I

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", sessionId="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;->mSessionId:I

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return p1

    .line 5741
    :cond_59
    iget p1, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;->mPeerId:I

    iget-object v4, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;->mAlias:Ljava/lang/String;

    invoke-virtual {v3, p1, p2, v4, p4}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onPairingConfirmReceived(IZLjava/lang/String;I)V

    const/4 p1, 0x1

    if-eqz p2, :cond_88

    if-eqz p5, :cond_87

    if-nez p4, :cond_87

    .line 5744
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPairingConfigManager:Lcom/android/server/wifi/aware/PairingConfigManager;

    .line 5745
    invoke-virtual {v1}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getCallingPackage()Ljava/lang/String;

    move-result-object p2

    iget-object p3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;->mAlias:Ljava/lang/String;

    .line 5744
    invoke-virtual {p0, p2, p3, p6}, Lcom/android/server/wifi/aware/PairingConfigManager;->addPairedDeviceSecurityAssociation(Ljava/lang/String;Ljava/lang/String;Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;)V

    .line 5746
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "onPairingConfirmReceivedLocal:"

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p6}, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_87
    return p1

    .line 5750
    :cond_88
    iget-boolean p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_9d

    .line 5751
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Pairing request reject, reason="

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9d
    return p1
.end method

.method private onPairingEndResponseLocal(Landroid/os/Message;ZI)V
    .registers 5

    .line 5429
    iget-boolean p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    if-eqz p0, :cond_27

    .line 5430
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "onPairingEndResponseLocal: command="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", success="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ", reasonOnFailure="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiAwareStateManager"

    invoke-static {p1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_27
    return-void
.end method

.method private onPairingRequestReceivedLocal(II[BII[B[B)V
    .registers 18

    .line 5682
    invoke-direct/range {p0 .. p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getClientSessionForPubSubId(I)Landroid/util/Pair;

    move-result-object v2

    if-nez v2, :cond_1a

    .line 5684
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onPairingRequestReceivedLocal: no session found for pubSubId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareStateManager"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1a
    if-nez p5, :cond_24

    .line 5689
    iget-object v0, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    invoke-virtual {v0, p3, p4}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onPairingRequestReceived([BI)V

    return-void

    .line 5693
    :cond_24
    iget-object v5, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPairingConfigManager:Lcom/android/server/wifi/aware/PairingConfigManager;

    iget-object v6, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v6, Lcom/android/server/wifi/aware/WifiAwareClientState;

    .line 5694
    invoke-virtual {v6}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getCallingPackage()Ljava/lang/String;

    move-result-object v6

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    .line 5693
    invoke-virtual {v5, v6, v7, v8, p3}, Lcom/android/server/wifi/aware/PairingConfigManager;->getPairedDeviceAlias(Ljava/lang/String;[B[B[B)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_3f

    .line 5697
    iget-object v6, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPairingConfigManager:Lcom/android/server/wifi/aware/PairingConfigManager;

    invoke-virtual {v6, v5}, Lcom/android/server/wifi/aware/PairingConfigManager;->getSecurityInfoPairedDevice(Ljava/lang/String;)Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;

    move-result-object v6

    goto :goto_40

    :cond_3f
    const/4 v6, 0x0

    .line 5699
    :goto_40
    iget-object v7, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v7, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    invoke-virtual {v7, p3}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getPeerHandleFromPeerMac([B)Landroid/net/wifi/aware/PeerHandle;

    move-result-object v7

    if-nez v7, :cond_53

    .line 5702
    iget-object v7, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v7, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    invoke-virtual {v7, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getPeerIdOrAddIfNew(I[B)I

    move-result v1

    goto :goto_55

    .line 5704
    :cond_53
    iget v1, v7, Landroid/net/wifi/aware/PeerHandle;->peerId:I

    .line 5713
    :goto_55
    iget-object v7, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-eqz v6, :cond_77

    .line 5707
    check-cast v7, Lcom/android/server/wifi/aware/WifiAwareClientState;

    invoke-virtual {v7}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getClientId()I

    move-result v3

    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    .line 5708
    invoke-virtual {v2}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getSessionId()I

    move-result v2

    iget-object v7, v6, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->mNpk:[B

    iget v8, v6, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->mAkm:I

    iget v9, v6, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->mCipherSuite:I

    const/4 v6, 0x1

    move v0, v3

    move v3, v1

    move v1, v0

    move-object v0, p0

    move v4, p4

    .line 5707
    invoke-direct/range {v0 .. v9}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->responseNanPairingVerificationRequest(IIIILjava/lang/String;Z[BII)V

    return-void

    :cond_77
    move v3, v1

    .line 5713
    check-cast v7, Lcom/android/server/wifi/aware/WifiAwareClientState;

    invoke-virtual {v7}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getClientId()I

    move-result v1

    const/4 v8, 0x0

    const/16 v9, 0x10

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move v2, p1

    move v4, p4

    invoke-direct/range {v0 .. v9}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->responseNanPairingVerificationRequest(IIIILjava/lang/String;Z[BII)V

    return-void
.end method

.method private onRangingResultsReceivedLocal(Ljava/util/List;I)V
    .registers 6

    .line 5502
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    const-string v1, "WifiAwareStateManager"

    if-eqz v0, :cond_17

    .line 5503
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onRangingResultsReceivedNotification: pubSubId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 5507
    :cond_17
    invoke-direct {p0, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getClientSessionForPubSubId(I)Landroid/util/Pair;

    move-result-object p0

    if-nez p0, :cond_2f

    .line 5509
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "onRangingResultsReceivedLocal: no session found for pubSubId="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 5512
    :cond_2f
    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onRangingResultsReceived(Ljava/util/List;)V

    return-void
.end method

.method private onRespondToBootStrappingRequestSuccessLocal(Landroid/os/Message;)V
    .registers 10

    .line 5251
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    if-eqz v0, :cond_17

    .line 5252
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onRespondToBootStrappingRequestSuccessLocal: command="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareStateManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 5255
    :cond_17
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    .line 5256
    new-instance v1, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;

    iget v2, p1, Landroid/os/Message;->arg2:I

    const-string p1, "session_id"

    .line 5257
    invoke-virtual {v0, p1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    const-string p1, "peer_id"

    .line 5258
    invoke-virtual {v0, p1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    const-string p1, "bootstrapping_method"

    .line 5259
    invoke-virtual {v0, p1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v5

    const-string p1, "bootstrapping_is_come_back"

    .line 5260
    invoke-virtual {v0, p1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v6

    const-string p1, "ssi_data"

    .line 5261
    invoke-virtual {v0, p1}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v7

    invoke-direct/range {v1 .. v7}, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;-><init>(IIIIZ[B)V

    .line 5263
    iget p1, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;->mClientId:I

    iget v2, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;->mSessionId:I

    const-string v3, "onRespondToBootStrappingRequestSuccessLocal"

    invoke-direct {p0, p1, v2, v3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getClientSession(IILjava/lang/String;)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object p0

    if-nez p0, :cond_4d

    goto :goto_5e

    .line 5268
    :cond_4d
    const-string p1, "bootstrapping_accept"

    invoke-virtual {v0, p1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5e

    .line 5269
    iget p1, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;->mPeerId:I

    iget v0, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;->mMethod:I

    iget-object v1, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;->mSsi:[B

    invoke-virtual {p0, p1, v0, v1}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onBootstrappingResponseConfirmed(II[B)V

    :cond_5e
    :goto_5e
    return-void
.end method

.method private onRespondToDataPathSetupRequestResponseLocal(Landroid/os/Message;ZI)Z
    .registers 9

    .line 5378
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    const-string v1, "WifiAwareStateManager"

    if-eqz v0, :cond_27

    .line 5379
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onRespondToDataPathSetupRequestResponseLocal: command="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", success="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", reasonOnFailure="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 5382
    :cond_27
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    const-string v2, "ndp_id"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 5383
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-nez v2, :cond_37

    const/4 v2, 0x0

    goto :goto_39

    .line 5384
    :cond_37
    check-cast v2, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    :goto_39
    if-eqz v2, :cond_42

    .line 5386
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mDataPathMgr:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-virtual {p0, v0, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->onRespondToDataPathRequest(IZI)Z

    move-result p0

    return p0

    .line 5388
    :cond_42
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p3

    .line 5389
    const-string v2, "peer_id"

    invoke-virtual {p3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 5390
    iget p1, p1, Landroid/os/Message;->arg2:I

    .line 5391
    const-string v3, "session_id"

    invoke-virtual {p3, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    .line 5392
    const-string v4, "accept_state"

    invoke-virtual {p3, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p3

    const/4 v4, 0x0

    if-eqz p3, :cond_b0

    .line 5394
    iget-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {p3, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/server/wifi/aware/WifiAwareClientState;

    if-nez p3, :cond_7c

    .line 5396
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "onInitiateDataPathResponseFailLocal: no client exists for clientId="

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 5398
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->endDataPath(I)V

    return v4

    .line 5402
    :cond_7c
    invoke-virtual {p3, v3}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getSession(I)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object p3

    if-nez p3, :cond_9f

    .line 5404
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "onInitiateDataPathResponseFailLocal: no session exists for clientId="

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", sessionId="

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 5406
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->endDataPath(I)V

    return v4

    :cond_9f
    if-nez p2, :cond_a6

    const/4 p0, 0x5

    .line 5410
    invoke-virtual {p3, v2, p0}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onDataPathRequestFailure(II)V

    return v4

    .line 5414
    :cond_a6
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mActiveNdps:Landroid/util/SparseArray;

    invoke-virtual {p0, v0, p3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 5415
    invoke-virtual {p3, v2, v0}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onDataPathRequestSuccess(II)Z

    move-result p0

    return p0

    :cond_b0
    return v4
.end method

.method private onRespondToPairingIndicationResponseFail(Landroid/os/Message;I)V
    .registers 7

    .line 5108
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    if-eqz v0, :cond_1f

    .line 5109
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onRespondToPairingIndicationResponseFail: command="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "WifiAwareStateManager"

    invoke-static {v0, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 5112
    :cond_1f
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p2

    .line 5113
    new-instance v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;

    iget p1, p1, Landroid/os/Message;->arg2:I

    const-string v1, "session_id"

    .line 5114
    invoke-virtual {p2, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    const-string v2, "peer_id"

    .line 5115
    invoke-virtual {p2, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    const-string v3, "pairing_alias"

    .line 5116
    invoke-virtual {p2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, p1, v1, v2, v3}, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;-><init>(IIILjava/lang/String;)V

    .line 5118
    iget p1, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;->mClientId:I

    iget v1, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;->mSessionId:I

    const-string v2, "onRespondToPairingIndicationResponseFail"

    invoke-direct {p0, p1, v1, v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getClientSession(IILjava/lang/String;)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object p0

    if-nez p0, :cond_49

    goto :goto_59

    .line 5123
    :cond_49
    const-string p1, "pairing_type"

    invoke-virtual {p2, p1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_59

    .line 5124
    iget p1, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;->mPeerId:I

    iget-object p2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;->mAlias:Ljava/lang/String;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2, v0}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onPairingConfirmReceived(IZLjava/lang/String;I)V

    :cond_59
    :goto_59
    return-void
.end method

.method private onRespondToPairingIndicationResponseSuccessLocal(Landroid/os/Message;)Z
    .registers 7

    .line 5087
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    if-eqz v0, :cond_17

    .line 5088
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onRespondToPairingIndicationResponseSuccessLocal: command="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareStateManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 5090
    :cond_17
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    .line 5091
    new-instance v1, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;

    iget p1, p1, Landroid/os/Message;->arg2:I

    const-string v2, "session_id"

    .line 5092
    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    const-string v3, "peer_id"

    .line 5093
    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    const-string v4, "pairing_alias"

    .line 5094
    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, p1, v2, v3, v4}, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;-><init>(IIILjava/lang/String;)V

    .line 5095
    const-string p1, "pairing_request_id"

    invoke-virtual {v0, p1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    .line 5097
    iget v0, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;->mClientId:I

    iget v2, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;->mSessionId:I

    const-string v3, "onRespondToPairingIndicationResponseSuccessLocal"

    invoke-direct {p0, v0, v2, v3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getClientSession(IILjava/lang/String;)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object v0

    if-nez v0, :cond_48

    const/4 p0, 0x0

    return p0

    .line 5102
    :cond_48
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPairingRequest:Landroid/util/SparseArray;

    invoke-virtual {p0, p1, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/4 p0, 0x1

    return p0
.end method

.method private onResumeResponseLocal(Landroid/os/Message;ZI)V
    .registers 6

    .line 5312
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    if-eqz v0, :cond_27

    .line 5313
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onResumeResponseLocal: command="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", success="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareStateManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 5317
    :cond_27
    iget v0, p1, Landroid/os/Message;->arg2:I

    .line 5318
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "session_id"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    .line 5320
    const-string v1, "onResumeResponseLocal"

    invoke-direct {p0, v0, p1, v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getClientSession(IILjava/lang/String;)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object p1

    if-nez p1, :cond_3c

    goto :goto_45

    :cond_3c
    if-nez p2, :cond_45

    .line 5326
    invoke-direct {p0, p3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->convertFrameworkStatusToResumptionFailedReasonCode(I)I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onResumeFail(I)V

    :cond_45
    :goto_45
    return-void
.end method

.method private onSessionConfigFailLocal(Landroid/os/Message;ZI)V
    .registers 16

    .line 4889
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    const-string v3, "WifiAwareStateManager"

    if-eqz v0, :cond_27

    .line 4890
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "onSessionConfigFailLocal: failedCommand="

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ", isPublish="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ", reason="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 4894
    :cond_27
    iget v0, p1, Landroid/os/Message;->arg1:I

    const/4 v5, 0x0

    const/4 v6, 0x1

    const-string v7, "onSessionConfigFailLocal: no client exists for clientId="

    const/16 v8, 0x67

    if-eq v0, v8, :cond_e3

    const/16 v9, 0x69

    if-ne v0, v9, :cond_37

    goto/16 :goto_e3

    :cond_37
    const/16 v8, 0x68

    if-eq v0, v8, :cond_52

    const/16 v9, 0x6a

    if-ne v0, v9, :cond_40

    goto :goto_52

    .line 4952
    :cond_40
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onSessionConfigFailLocal: unexpected failedCommand="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 4917
    :cond_52
    :goto_52
    iget v0, p1, Landroid/os/Message;->arg2:I

    .line 4918
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v9

    const-string v10, "session_id"

    invoke-virtual {v9, v10}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v9

    .line 4920
    iget-object v10, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v10, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/android/server/wifi/aware/WifiAwareClientState;

    if-nez v10, :cond_78

    .line 4922
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 4926
    :cond_78
    invoke-virtual {v10, v9}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getSession(I)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object v7

    if-nez v7, :cond_98

    .line 4928
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onSessionConfigFailLocal: no session exists for clientId="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", sessionId="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 4934
    :cond_98
    :try_start_98
    invoke-virtual {v7}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getCallback()Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    move-result-object v0

    invoke-interface {v0, p3}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onSessionConfigFail(I)V
    :try_end_9f
    .catch Landroid/os/RemoteException; {:try_start_98 .. :try_end_9f} :catch_a0

    goto :goto_b2

    :catch_a0
    move-exception v0

    .line 4936
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v11, "onSessionConfigFailLocal: onSessionConfigFail() RemoteException="

    invoke-direct {v7, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4938
    :goto_b2
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    invoke-virtual {v10}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getUid()I

    move-result v3

    iget v2, p1, Landroid/os/Message;->arg1:I

    if-ne v2, v8, :cond_bd

    move v5, v6

    :cond_bd
    iget v6, v10, Lcom/android/server/wifi/aware/WifiAwareClientState;->mCallerType:I

    iget-object v7, v10, Lcom/android/server/wifi/aware/WifiAwareClientState;->mCallingFeatureId:Ljava/lang/String;

    move v4, p3

    move-object v2, v0

    invoke-virtual/range {v2 .. v7}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordDiscoveryStatus(IIZILjava/lang/String;)V

    const/4 v0, 0x3

    if-ne p3, v0, :cond_12e

    .line 4943
    invoke-virtual {v10, v9}, Lcom/android/server/wifi/aware/WifiAwareClientState;->removeSession(I)V

    .line 4945
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentRangingEnabled:Z

    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->doesAnyClientNeedRanging()Z

    move-result v2

    if-ne v0, v2, :cond_dc

    iget v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mInstantCommModeClientRequest:I

    .line 4946
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getInstantModeFromAllClients()I

    move-result v2

    if-eq v0, v2, :cond_df

    .line 4947
    :cond_dc
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->reconfigure()V

    .line 4949
    :cond_df
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->sendAwareResourcesChangedBroadcast()V

    goto :goto_12e

    .line 4896
    :cond_e3
    :goto_e3
    iget v0, p1, Landroid/os/Message;->arg2:I

    .line 4897
    iget-object v9, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v9, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    .line 4900
    iget-object v10, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v10, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/android/server/wifi/aware/WifiAwareClientState;

    if-nez v10, :cond_103

    .line 4902
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 4907
    :cond_103
    :try_start_103
    invoke-interface {v9, p3}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onSessionConfigFail(I)V
    :try_end_106
    .catch Landroid/os/RemoteException; {:try_start_103 .. :try_end_106} :catch_107

    goto :goto_119

    :catch_107
    move-exception v0

    .line 4909
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v9, "onSessionConfigFailLocal onSessionConfigFail(): RemoteException (FYI): "

    invoke-direct {v7, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4912
    :goto_119
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    invoke-virtual {v10}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getUid()I

    move-result v1

    iget v2, p1, Landroid/os/Message;->arg1:I

    if-ne v2, v8, :cond_125

    move v3, v6

    goto :goto_126

    :cond_125
    move v3, v5

    :goto_126
    iget v4, v10, Lcom/android/server/wifi/aware/WifiAwareClientState;->mCallerType:I

    iget-object v5, v10, Lcom/android/server/wifi/aware/WifiAwareClientState;->mCallingFeatureId:Ljava/lang/String;

    move v2, p3

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordDiscoveryStatus(IIZILjava/lang/String;)V

    :cond_12e
    :goto_12e
    return-void
.end method

.method private onSessionConfigSuccessLocal(Landroid/os/Message;BZ)V
    .registers 30

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v8, p3

    .line 4763
    iget-boolean v0, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    const-string v3, "WifiAwareStateManager"

    if-eqz v0, :cond_30

    .line 4764
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "onSessionConfigSuccessLocal: completedCommand="

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", pubSubId="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v6, p2

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", isPublish="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_32

    :cond_30
    move/from16 v6, p2

    .line 4775
    :goto_32
    const-string v0, "config"

    const/4 v4, -0x1

    const/16 v16, 0x0

    const/16 v17, 0x1

    if-eqz v8, :cond_6d

    .line 4776
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v5

    invoke-virtual {v5, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/aware/PublishConfig;

    .line 4778
    iget-boolean v5, v0, Landroid/net/wifi/aware/PublishConfig;->mEnableRanging:Z

    .line 4779
    invoke-virtual {v0}, Landroid/net/wifi/aware/PublishConfig;->isInstantCommunicationModeEnabled()Z

    move-result v7

    .line 4780
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v9

    if-eqz v9, :cond_5a

    invoke-virtual {v0}, Landroid/net/wifi/aware/PublishConfig;->isSuspendable()Z

    move-result v9

    if-eqz v9, :cond_5a

    move/from16 v9, v17

    goto :goto_5c

    :cond_5a
    move/from16 v9, v16

    .line 4781
    :goto_5c
    invoke-virtual {v0}, Landroid/net/wifi/aware/PublishConfig;->getInstantCommunicationBand()I

    move-result v10

    .line 4782
    invoke-virtual {v0}, Landroid/net/wifi/aware/PublishConfig;->getPairingConfig()Landroid/net/wifi/aware/AwarePairingConfig;

    move-result-object v0

    move-object v15, v0

    move v0, v4

    move/from16 v18, v0

    move v12, v7

    move v13, v10

    :goto_6a
    move v14, v9

    move v9, v5

    goto :goto_bb

    .line 4784
    :cond_6d
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v5

    invoke-virtual {v5, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/aware/SubscribeConfig;

    .line 4786
    iget-boolean v5, v0, Landroid/net/wifi/aware/SubscribeConfig;->mEgressDistanceMmSet:Z

    if-nez v5, :cond_87

    iget-boolean v5, v0, Landroid/net/wifi/aware/SubscribeConfig;->mIngressDistanceMmSet:Z

    if-nez v5, :cond_87

    iget-boolean v5, v0, Landroid/net/wifi/aware/SubscribeConfig;->mPeriodicRangingEnabled:Z

    if-eqz v5, :cond_84

    goto :goto_87

    :cond_84
    move/from16 v5, v16

    goto :goto_89

    :cond_87
    :goto_87
    move/from16 v5, v17

    .line 4789
    :goto_89
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v7

    if-eqz v7, :cond_98

    invoke-virtual {v0}, Landroid/net/wifi/aware/SubscribeConfig;->isSuspendable()Z

    move-result v7

    if-eqz v7, :cond_98

    move/from16 v9, v17

    goto :goto_9a

    :cond_98
    move/from16 v9, v16

    .line 4790
    :goto_9a
    iget-boolean v7, v0, Landroid/net/wifi/aware/SubscribeConfig;->mEgressDistanceMmSet:Z

    if-eqz v7, :cond_a1

    .line 4791
    iget v7, v0, Landroid/net/wifi/aware/SubscribeConfig;->mEgressDistanceMm:I

    goto :goto_a2

    :cond_a1
    move v7, v4

    .line 4793
    :goto_a2
    iget-boolean v10, v0, Landroid/net/wifi/aware/SubscribeConfig;->mIngressDistanceMmSet:Z

    if-eqz v10, :cond_a8

    .line 4794
    iget v4, v0, Landroid/net/wifi/aware/SubscribeConfig;->mIngressDistanceMm:I

    .line 4796
    :cond_a8
    invoke-virtual {v0}, Landroid/net/wifi/aware/SubscribeConfig;->isInstantCommunicationModeEnabled()Z

    move-result v10

    .line 4797
    invoke-virtual {v0}, Landroid/net/wifi/aware/SubscribeConfig;->getInstantCommunicationBand()I

    move-result v11

    .line 4798
    invoke-virtual {v0}, Landroid/net/wifi/aware/SubscribeConfig;->getPairingConfig()Landroid/net/wifi/aware/AwarePairingConfig;

    move-result-object v0

    move-object v15, v0

    move/from16 v18, v4

    move v0, v7

    move v12, v10

    move v13, v11

    goto :goto_6a

    .line 4801
    :goto_bb
    iget v4, v2, Landroid/os/Message;->arg1:I

    const-string v5, "onSessionConfigSuccessLocal: no client exists for clientId="

    const/16 v7, 0x67

    if-eq v4, v7, :cond_16d

    const/16 v10, 0x69

    if-ne v4, v10, :cond_c9

    goto/16 :goto_16d

    :cond_c9
    const/16 v6, 0x68

    if-eq v4, v6, :cond_e4

    const/16 v0, 0x6a

    if-ne v4, v0, :cond_d2

    goto :goto_e4

    .line 4877
    :cond_d2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onSessionConfigSuccessLocal: unexpected completedCommand="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 4847
    :cond_e4
    :goto_e4
    iget v0, v2, Landroid/os/Message;->arg2:I

    .line 4848
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    const-string v7, "session_id"

    invoke-virtual {v4, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 4850
    iget-object v7, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v7, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/wifi/aware/WifiAwareClientState;

    if-nez v7, :cond_10a

    .line 4852
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 4857
    :cond_10a
    invoke-virtual {v7, v4}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getSession(I)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object v5

    if-nez v5, :cond_12a

    .line 4859
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onSessionConfigSuccessLocal: no session exists for clientId="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", sessionId="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 4865
    :cond_12a
    :try_start_12a
    invoke-virtual {v5}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getCallback()Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    move-result-object v0

    invoke-interface {v0}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onSessionConfigSuccess()V
    :try_end_131
    .catch Landroid/os/RemoteException; {:try_start_12a .. :try_end_131} :catch_132

    goto :goto_144

    :catch_132
    move-exception v0

    .line 4867
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v8, "onSessionConfigSuccessLocal: onSessionConfigSuccess() RemoteException="

    invoke-direct {v4, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4870
    :goto_144
    invoke-virtual {v5, v9}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->setRangingEnabled(Z)V

    .line 4871
    invoke-virtual {v5, v12}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->setInstantModeEnabled(Z)V

    .line 4872
    invoke-virtual {v5, v13}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->setInstantModeBand(I)V

    .line 4873
    iget-object v0, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    invoke-virtual {v7}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getUid()I

    move-result v19

    iget v2, v2, Landroid/os/Message;->arg1:I

    if-ne v2, v6, :cond_15a

    move/from16 v21, v17

    goto :goto_15c

    :cond_15a
    move/from16 v21, v16

    :goto_15c
    iget v2, v7, Lcom/android/server/wifi/aware/WifiAwareClientState;->mCallerType:I

    iget-object v3, v7, Lcom/android/server/wifi/aware/WifiAwareClientState;->mCallingFeatureId:Ljava/lang/String;

    const/16 v20, 0x0

    move-object/from16 v18, v0

    move/from16 v22, v2

    move-object/from16 v23, v3

    invoke-virtual/range {v18 .. v23}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordDiscoveryStatus(IIZILjava/lang/String;)V

    goto/16 :goto_222

    .line 4803
    :cond_16d
    :goto_16d
    iget v4, v2, Landroid/os/Message;->arg2:I

    .line 4804
    iget-object v10, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v10, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    .line 4807
    iget-object v11, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v11, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/android/server/wifi/aware/WifiAwareClientState;

    if-nez v11, :cond_18d

    .line 4809
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 4814
    :cond_18d
    iget-object v4, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    iget v5, v4, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mNextSessionId:I

    add-int/lit8 v7, v5, 0x1

    iput v7, v4, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mNextSessionId:I

    .line 4816
    :try_start_195
    iget-boolean v4, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    if-eqz v4, :cond_1ba

    .line 4817
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v8, :cond_1a6

    .line 4818
    const-string v7, "publish"

    goto :goto_1a8

    :catch_1a3
    move-exception v0

    goto/16 :goto_236

    :cond_1a6
    const-string v7, "subscribe"

    :goto_1a8
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " session started, sessionId="

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 4817
    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 4821
    :cond_1ba
    invoke-interface {v10, v5}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onSessionStarted(I)V
    :try_end_1bd
    .catch Landroid/os/RemoteException; {:try_start_195 .. :try_end_1bd} :catch_1a3

    .line 4827
    new-instance v3, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    iget-object v4, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    move-object v7, v10

    move-object/from16 v20, v11

    .line 4829
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    move/from16 v21, v0

    move-object/from16 v0, v20

    invoke-direct/range {v3 .. v15}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;-><init>(Lcom/android/server/wifi/aware/WifiAwareNativeApi;IBLandroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;ZZJZIZLandroid/net/wifi/aware/AwarePairingConfig;)V

    move/from16 v23, v5

    .line 4831
    iget-boolean v4, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    invoke-virtual {v3, v4}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->enableVerboseLogging(Z)V

    .line 4832
    invoke-virtual {v0, v3}, Lcom/android/server/wifi/aware/WifiAwareClientState;->addSession(Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;)V

    .line 4839
    iget-object v4, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    if-eqz v9, :cond_1f6

    .line 4835
    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getUid()I

    move-result v5

    iget v3, v2, Landroid/os/Message;->arg1:I

    const/16 v10, 0x67

    if-eq v3, v10, :cond_1ea

    move/from16 v6, v17

    goto :goto_1ec

    :cond_1ea
    move/from16 v6, v16

    :goto_1ec
    iget-object v9, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    move/from16 v8, v18

    move/from16 v7, v21

    invoke-virtual/range {v4 .. v9}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordDiscoverySessionWithRanging(IZIILandroid/util/SparseArray;)V

    goto :goto_201

    :cond_1f6
    const/16 v10, 0x67

    .line 4839
    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getUid()I

    move-result v3

    iget-object v5, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v4, v3, v5}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordDiscoverySession(ILandroid/util/SparseArray;)V

    .line 4841
    :goto_201
    iget-object v3, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getUid()I

    move-result v20

    iget v2, v2, Landroid/os/Message;->arg1:I

    if-ne v2, v10, :cond_20e

    move/from16 v22, v17

    goto :goto_210

    :cond_20e
    move/from16 v22, v16

    :goto_210
    iget v2, v0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mCallerType:I

    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mCallingFeatureId:Ljava/lang/String;

    const/16 v21, 0x0

    move-object/from16 v25, v0

    move/from16 v24, v2

    move-object/from16 v19, v3

    invoke-virtual/range {v19 .. v25}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordDiscoveryStatus(IIZIILjava/lang/String;)V

    .line 4844
    invoke-direct {v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->sendAwareResourcesChangedBroadcast()V

    .line 4882
    :goto_222
    iget-boolean v0, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentRangingEnabled:Z

    invoke-direct {v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->doesAnyClientNeedRanging()Z

    move-result v2

    if-ne v0, v2, :cond_232

    iget v0, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mInstantCommModeClientRequest:I

    .line 4883
    invoke-direct {v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getInstantModeFromAllClients()I

    move-result v2

    if-eq v0, v2, :cond_235

    .line 4884
    :cond_232
    invoke-virtual {v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->reconfigure()V

    :cond_235
    return-void

    .line 4823
    :goto_236
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onSessionConfigSuccessLocal: onSessionStarted() RemoteException="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private onSessionTerminatedLocal(IZI)V
    .registers 7

    .line 5601
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiAwareStateManager"

    if-eqz v0, :cond_27

    .line 5602
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onSessionTerminatedLocal: pubSubId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", isPublish="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p2, ", reason="

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 5607
    :cond_27
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getClientSessionForPubSubId(I)Landroid/util/Pair;

    move-result-object p2

    if-nez p2, :cond_3f

    .line 5609
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "onSessionTerminatedLocal: no session found for pubSubId="

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 5614
    :cond_3f
    :try_start_3f
    iget-object p1, p2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    invoke-virtual {p1}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getCallback()Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    move-result-object p1

    invoke-interface {p1, p3}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onSessionTerminated(I)V
    :try_end_4a
    .catch Landroid/os/RemoteException; {:try_start_3f .. :try_end_4a} :catch_4b

    goto :goto_5d

    :catch_4b
    move-exception p1

    .line 5616
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "onSessionTerminatedLocal onSessionTerminated(): RemoteException (FYI): "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 5619
    :goto_5d
    iget-object p1, p2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/wifi/aware/WifiAwareClientState;

    iget-object p3, p2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p3, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    invoke-virtual {p3}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getSessionId()I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/server/wifi/aware/WifiAwareClientState;->removeSession(I)V

    .line 5621
    iget-boolean p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentRangingEnabled:Z

    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->doesAnyClientNeedRanging()Z

    move-result p3

    if-ne p1, p3, :cond_7c

    iget p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mInstantCommModeClientRequest:I

    .line 5622
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getInstantModeFromAllClients()I

    move-result p3

    if-eq p1, p3, :cond_7f

    .line 5623
    :cond_7c
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->reconfigure()V

    .line 5625
    :cond_7f
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    iget-object p3, p2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p3, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    invoke-virtual {p3}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getCreationTime()J

    move-result-wide v0

    iget-object p3, p2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p3, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    .line 5626
    invoke-virtual {p3}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->isPublishSession()Z

    move-result p3

    iget-object v2, p2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    invoke-virtual {v2}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getSessionId()I

    move-result v2

    .line 5625
    invoke-virtual {p1, v0, v1, p3, v2}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordDiscoverySessionDuration(JZI)V

    .line 5628
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    iget-object p3, p2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p3, Lcom/android/server/wifi/aware/WifiAwareClientState;

    invoke-virtual {p3}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getClientId()I

    move-result p3

    iget-object p2, p2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p2, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    invoke-virtual {p2}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getSessionId()I

    move-result p2

    invoke-virtual {p1, p3, p2}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordPeerFoundResult(II)V

    .line 5629
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->sendAwareResourcesChangedBroadcast()V

    return-void
.end method

.method private onSuspendResponseLocal(Landroid/os/Message;ZI)V
    .registers 6

    .line 5275
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    if-eqz v0, :cond_27

    .line 5276
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onSuspendResponseLocal: command="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", success="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareStateManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 5280
    :cond_27
    iget v0, p1, Landroid/os/Message;->arg2:I

    .line 5281
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "session_id"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    .line 5283
    const-string v1, "onSuspendResponseLocal"

    invoke-direct {p0, v0, p1, v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getClientSession(IILjava/lang/String;)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object p1

    if-nez p1, :cond_3c

    return-void

    :cond_3c
    if-eqz p2, :cond_42

    .line 5289
    invoke-virtual {p1}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onSuspendSuccess()V

    return-void

    .line 5291
    :cond_42
    invoke-direct {p0, p3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->convertFrameworkStatusToSuspensionFailedReason(I)I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onSuspendFail(I)V

    return-void
.end method

.method private onSuspensionModeChangedLocal(Z)V
    .registers 7

    if-eqz p1, :cond_3

    goto :goto_37

    :cond_3
    const/4 p1, 0x0

    move v0, p1

    .line 5807
    :goto_5
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_37

    .line 5808
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/aware/WifiAwareClientState;

    .line 5809
    invoke-virtual {v1}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getSessions()Landroid/util/SparseArray;

    move-result-object v1

    move v2, p1

    .line 5810
    :goto_1a
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_34

    .line 5811
    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    if-eqz v3, :cond_31

    .line 5812
    invoke-virtual {v3}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->isSessionSuspended()Z

    move-result v4

    if-eqz v4, :cond_31

    .line 5813
    invoke-virtual {v3}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onResumeSuccess()V

    :cond_31
    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    :cond_34
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_37
    :goto_37
    return-void
.end method

.method private publishLocal(SILandroid/net/wifi/aware/PublishConfig;Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;)Z
    .registers 14

    .line 4197
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiAwareStateManager"

    if-eqz v0, :cond_2f

    .line 4198
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "publishLocal(): transactionId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", clientId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", publishConfig="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", callback="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 4202
    :cond_2f
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/android/server/wifi/aware/WifiAwareClientState;

    const/4 v3, 0x0

    .line 4203
    const-string v4, "publishLocal onSessionConfigFail(): RemoteException (FYI): "

    const/4 v0, 0x1

    if-nez v2, :cond_65

    .line 4204
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "publishLocal: no client exists for clientId="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4206
    :try_start_4f
    invoke-interface {p4, v0}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onSessionConfigFail(I)V
    :try_end_52
    .catch Landroid/os/RemoteException; {:try_start_4f .. :try_end_52} :catch_53

    goto :goto_64

    :catch_53
    move-exception v0

    move-object p0, v0

    .line 4208
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_64
    return v3

    .line 4212
    :cond_65
    invoke-virtual {p3}, Landroid/net/wifi/aware/PublishConfig;->getPairingConfig()Landroid/net/wifi/aware/AwarePairingConfig;

    move-result-object p2

    if-eqz p2, :cond_7c

    .line 4214
    invoke-virtual {p2}, Landroid/net/wifi/aware/AwarePairingConfig;->isPairingVerificationEnabled()Z

    move-result p2

    if-eqz p2, :cond_7c

    .line 4215
    iget-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPairingConfigManager:Lcom/android/server/wifi/aware/PairingConfigManager;

    .line 4216
    invoke-virtual {v2}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getCallingPackage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5}, Lcom/android/server/wifi/aware/PairingConfigManager;->getNikForCallingPackage(Ljava/lang/String;)[B

    move-result-object p2

    goto :goto_7d

    :cond_7c
    const/4 p2, 0x0

    .line 4218
    :goto_7d
    iget-object v5, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    invoke-virtual {v5, p1, v3, p3, p2}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->publish(SBLandroid/net/wifi/aware/PublishConfig;[B)Z

    move-result p1

    if-nez p1, :cond_b6

    .line 4221
    :try_start_85
    invoke-interface {p4, v0}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onSessionConfigFail(I)V
    :try_end_88
    .catch Landroid/os/RemoteException; {:try_start_85 .. :try_end_88} :catch_89

    goto :goto_9a

    :catch_89
    move-exception v0

    move-object p2, v0

    .line 4223
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4225
    :goto_9a
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    invoke-virtual {v2}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getUid()I

    move-result v4

    iget v7, v2, Lcom/android/server/wifi/aware/WifiAwareClientState;->mCallerType:I

    iget-object v8, v2, Lcom/android/server/wifi/aware/WifiAwareClientState;->mCallingFeatureId:Ljava/lang/String;

    const/4 v5, 0x1

    const/4 v6, 0x1

    invoke-virtual/range {v3 .. v8}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordDiscoveryStatus(IIZILjava/lang/String;)V

    .line 4227
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getWifiDiagnostics()Lcom/android/server/wifi/WifiDiagnostics;

    move-result-object p0

    const-string p2, "WifiAware BugReport:"

    const-string p3, "Aware publish failed"

    invoke-virtual {p0, p2, p3}, Lcom/android/server/wifi/WifiDiagnostics;->takeBugReport(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b6
    return p1
.end method

.method private reconfigureLocal(S)Z
    .registers 15

    .line 4147
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    if-eqz v0, :cond_17

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "reconfigureLocal(): transactionId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareStateManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 4149
    :cond_17
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_21

    return v1

    .line 4154
    :cond_21
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->doesAnyClientNeedIdentityChangeNotifications()Z

    move-result v5

    .line 4155
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->doesAnyClientNeedRanging()Z

    move-result v9

    .line 4156
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getInstantModeFromAllClients()I

    move-result v0

    if-nez v0, :cond_37

    .line 4159
    iget-boolean v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mInstantCommModeGlobalEnable:Z

    if-eqz v2, :cond_34

    goto :goto_37

    :cond_34
    move v10, v1

    move v11, v10

    goto :goto_3e

    .line 4161
    :cond_37
    :goto_37
    invoke-direct {p0, v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getAwareInstantCommunicationChannel(I)I

    move-result v1

    const/4 v0, 0x1

    move v10, v0

    move v11, v1

    .line 4164
    :goto_3e
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mergeConfigRequests(Landroid/net/wifi/aware/ConfigRequest;)Landroid/net/wifi/aware/ConfigRequest;

    move-result-object v4

    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPowerManager:Landroid/os/PowerManager;

    .line 4165
    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v7

    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPowerManager:Landroid/os/PowerManager;

    .line 4166
    invoke-virtual {v0}, Landroid/os/PowerManager;->isDeviceIdleMode()Z

    move-result v8

    iget v12, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClusterIdInt:I

    const/4 v6, 0x0

    move v3, p1

    .line 4164
    invoke-virtual/range {v2 .. v12}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->enableAndConfigure(SLandroid/net/wifi/aware/ConfigRequest;ZZZZZZII)Z

    move-result p0

    return p0
.end method

.method private recordHalApiCall(IIJ)V
    .registers 7

    .line 6225
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->convertFrameworkHalCommandToEnum(I)I

    move-result p0

    .line 6226
    invoke-static {p2}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->convertNanStatusCodeToWifiStatsLogEnum(I)I

    move-result p1

    .line 6227
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sub-long/2addr v0, p3

    long-to-int p2, v0

    const/16 p3, 0x2b3

    .line 6223
    invoke-static {p3, p0, p1, p2}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(IIII)V

    return-void
.end method

.method private respondToBootstrappingRequest(IIIIZI[B)V
    .registers 10

    .line 1500
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x80

    .line 1501
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1502
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1503
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "session_id"

    invoke-virtual {p1, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1504
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "peer_id"

    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1505
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "bootstrapping_accept"

    invoke-virtual {p1, p2, p5}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1506
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "bootstrapping_method"

    invoke-virtual {p1, p2, p6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1507
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "bootstrapping_request_id"

    invoke-virtual {p1, p2, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1508
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "ssi_data"

    invoke-virtual {p1, p2, p7}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 1509
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method private respondToBootstrappingRequestLocal(SIIIIZI)Z
    .registers 10

    .line 4415
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    if-eqz v0, :cond_3f

    .line 4416
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "respondToBootstrappingRequestLocal: transactionId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", clientId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sessionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", peerId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", accept="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", method"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareStateManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 4420
    :cond_3f
    const-string v0, "respondToBootstrappingRequestLocal"

    invoke-direct {p0, p2, p3, v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getClientSession(IILjava/lang/String;)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object p0

    if-nez p0, :cond_49

    const/4 p0, 0x0

    return p0

    :cond_49
    move p2, p4

    move p3, p5

    move p4, p6

    move p5, p7

    .line 4425
    invoke-virtual/range {p0 .. p5}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->respondToBootstrapping(SIIZI)Z

    move-result p0

    return p0
.end method

.method private respondToDataPathRequestLocal(SZILjava/lang/String;[BZLandroid/net/wifi/aware/WifiAwareNetworkSpecifier;[BIIILandroid/net/wifi/aware/AwareDataPathRequest;)Z
    .registers 29

    move-object/from16 v0, p0

    move/from16 v3, p2

    move/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v1, p6

    move/from16 v2, p10

    move/from16 v6, p11

    const/4 v12, 0x1

    const/4 v13, 0x0

    if-nez p12, :cond_14

    move v9, v12

    goto :goto_15

    :cond_14
    move v9, v13

    :goto_15
    if-nez v3, :cond_1a

    const/4 v7, 0x0

    :goto_18
    move-object v8, v7

    goto :goto_26

    :cond_1a
    if-eqz v9, :cond_21

    .line 4549
    invoke-virtual/range {p7 .. p7}, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->getWifiAwareDataPathSecurityConfig()Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    move-result-object v7

    goto :goto_18

    .line 4550
    :cond_21
    invoke-virtual/range {p12 .. p12}, Landroid/net/wifi/aware/AwareDataPathRequest;->getDataPathSecurityConfig()Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    move-result-object v7

    goto :goto_18

    .line 4552
    :goto_26
    iget-boolean v7, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    const-string v10, "WifiAwareStateManager"

    if-eqz v7, :cond_8b

    .line 4553
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v11, "respondToDataPathRequestLocal(): transactionId="

    invoke-direct {v7, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v11, p1

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, ", accept="

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v14, ", ndpId="

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, ", interfaceName="

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, ", securityConfig="

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v14, ", isOutOfBand="

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v14, ", appInfo="

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4557
    const-string v14, "<null>"

    if-nez p5, :cond_6b

    move-object v15, v14

    goto :goto_6d

    :cond_6b
    const-string v15, "<non-null>"

    :goto_6d
    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, ", peerDiscoveryMac="

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p8, :cond_78

    goto :goto_80

    .line 4559
    :cond_78
    invoke-static/range {p8 .. p8}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v14

    invoke-static {v14}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v14

    :goto_80
    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 4553
    invoke-static {v10, v7}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_8d

    :cond_8b
    move/from16 v11, p1

    :goto_8d
    if-nez v1, :cond_ed

    .line 4563
    iget-object v1, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/aware/WifiAwareClientState;

    if-nez v1, :cond_ab

    .line 4565
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "respondToDataPathRequestLocal: no client exists for clientId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v13

    .line 4570
    :cond_ab
    invoke-virtual {v1, v6}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getSession(I)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object v1

    if-nez v1, :cond_cb

    .line 4572
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "respondToDataPathRequestLocal: no session exists for clientId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sessionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v13

    :cond_cb
    if-nez v5, :cond_d9

    .line 4577
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mNdiName:Ljava/lang/String;

    if-nez v2, :cond_d7

    .line 4578
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mDataPathMgr:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-virtual {v2}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->getAvailableNdi()Ljava/lang/String;

    move-result-object v2

    :cond_d7
    move-object v6, v2

    goto :goto_da

    :cond_d9
    move-object v6, v5

    .line 4583
    :goto_da
    iget-object v7, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCapabilities:Lcom/android/server/wifi/aware/Capabilities;

    move-object/from16 v10, p5

    move v5, v4

    move v2, v11

    move-object/from16 v11, p8

    move v4, v3

    move/from16 v3, p9

    invoke-virtual/range {v1 .. v11}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->respondToDataPathRequest(SIZILjava/lang/String;Lcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;Z[B[B)Z

    move-result v1

    move v14, v9

    move/from16 v4, p3

    goto :goto_102

    :cond_ed
    move v14, v9

    .line 4587
    iget-object v1, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    move-object v9, v8

    iget-object v8, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCapabilities:Lcom/android/server/wifi/aware/Capabilities;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v7, 0x1

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move-object/from16 v6, p5

    invoke-virtual/range {v1 .. v11}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->respondToDataPathRequest(SZILjava/lang/String;[BZLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;BZ)Z

    move-result v1

    :goto_102
    if-nez v1, :cond_10c

    if-eqz v14, :cond_10c

    .line 4592
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mDataPathMgr:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-virtual {v0, v4, v13, v12}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->onRespondToDataPathRequest(IZI)Z

    return v1

    .line 4594
    :cond_10c
    invoke-direct {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->sendAwareResourcesChangedBroadcast()V

    return v1
.end method

.method private respondToPairingRequestLocal(SIIIIZI[BLjava/lang/String;II)Z
    .registers 30

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    .line 4372
    iget-boolean v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    const-string v4, ", sessionId="

    const-string v5, "WifiAwareStateManager"

    if-eqz v3, :cond_3a

    .line 4373
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "respondToPairingRequestLocal: transactionId="

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v8, p1

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", clientId="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", peerId="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v9, p4

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3e

    :cond_3a
    move/from16 v8, p1

    move/from16 v9, p4

    .line 4378
    :goto_3e
    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/aware/WifiAwareClientState;

    const/4 v6, 0x0

    if-nez v3, :cond_5b

    .line 4380
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "respondToPairingRequestLocal: no client exists for clientId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v6

    .line 4384
    :cond_5b
    invoke-virtual {v3, v2}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getSession(I)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object v7

    if-nez v7, :cond_79

    .line 4386
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "respondToPairingRequestLocal: no session exists for clientId="

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v6

    .line 4390
    :cond_79
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPairingConfigManager:Lcom/android/server/wifi/aware/PairingConfigManager;

    .line 4392
    invoke-virtual {v3}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getCallingPackage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/aware/PairingConfigManager;->getNikForCallingPackage(Ljava/lang/String;)[B

    move-result-object v12

    move/from16 v10, p5

    move/from16 v11, p6

    move/from16 v13, p7

    move-object/from16 v14, p8

    move-object/from16 v15, p9

    move/from16 v16, p10

    move/from16 v17, p11

    .line 4390
    invoke-virtual/range {v7 .. v17}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->respondToPairingRequest(SIIZ[BI[BLjava/lang/String;II)Z

    move-result v0

    return v0
.end method

.method private responseNanPairingRequest(IIIILjava/lang/String;Ljava/lang/String;I[BIZI)V
    .registers 14

    .line 1461
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x7e

    .line 1462
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1463
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1464
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "session_id"

    invoke-virtual {p1, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1465
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "peer_id"

    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1466
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "pairing_request_id"

    invoke-virtual {p1, p2, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1467
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "pairing_alias"

    invoke-virtual {p1, p2, p6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1468
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "pairing_password"

    invoke-virtual {p1, p2, p5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1469
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "pairing_type"

    invoke-virtual {p1, p2, p7}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1470
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "pairing_akm"

    invoke-virtual {p1, p2, p9}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1471
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "pairing_cipher_suite"

    invoke-virtual {p1, p2, p11}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1472
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "pairing_pmk"

    invoke-virtual {p1, p2, p8}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 1473
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "pairing_accept"

    invoke-virtual {p1, p2, p10}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1474
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method private responseNanPairingVerificationRequest(IIIILjava/lang/String;Z[BII)V
    .registers 22

    const/4 v5, 0x0

    const/4 v7, 0x1

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move/from16 v4, p4

    move-object/from16 v6, p5

    move/from16 v10, p6

    move-object/from16 v8, p7

    move/from16 v9, p8

    move/from16 v11, p9

    .line 1453
    invoke-direct/range {v0 .. v11}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->responseNanPairingRequest(IIIILjava/lang/String;Ljava/lang/String;I[BIZI)V

    return-void
.end method

.method private resumeSessionLocal(SII)Z
    .registers 6

    .line 5460
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    if-eqz v0, :cond_27

    .line 5461
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "resumeSessionLocal(): transactionId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", clientId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sessionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareStateManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 5465
    :cond_27
    const-string v0, "resumeSessionLocal"

    .line 5466
    invoke-direct {p0, p2, p3, v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getClientSession(IILjava/lang/String;)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object p0

    const/4 p2, 0x0

    if-nez p0, :cond_31

    return p2

    .line 5471
    :cond_31
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->isSuspendable()Z

    move-result p3

    if-nez p3, :cond_3c

    const/4 p1, 0x1

    .line 5472
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onResumeFail(I)V

    return p2

    .line 5475
    :cond_3c
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->isSessionSuspended()Z

    move-result p3

    if-nez p3, :cond_46

    .line 5476
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onResumeFail(I)V

    return p2

    .line 5480
    :cond_46
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->resume(S)Z

    move-result p0

    return p0
.end method

.method private sendAwareResourcesChangedBroadcast()V
    .registers 4

    .line 3933
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 3936
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    if-eqz v0, :cond_12

    .line 3937
    const-string v0, "WifiAwareStateManager"

    const-string v1, "sendAwareResourcesChangedBroadcast"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3939
    :cond_12
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.net.wifi.aware.action.WIFI_AWARE_RESOURCE_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x40000000    # 2.0f

    .line 3940
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 3941
    const-string v1, "android.net.wifi.aware.extra.AWARE_RESOURCES"

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getAvailableAwareResources()Landroid/net/wifi/aware/AwareResources;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 3942
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mContext:Landroid/content/Context;

    sget-object v1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    const-string v2, "android.permission.ACCESS_WIFI_STATE"

    invoke-virtual {p0, v0, v1, v2}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;)V

    return-void
.end method

.method private sendAwareStateChangedBroadcast(Z)V
    .registers 4

    .line 3924
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    if-eqz v0, :cond_17

    .line 3925
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sendAwareStateChangedBroadcast: enabled="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "WifiAwareStateManager"

    invoke-static {v0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3927
    :cond_17
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.net.wifi.aware.action.WIFI_AWARE_STATE_CHANGED"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v0, 0x40000000    # 2.0f

    .line 3928
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 3929
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mContext:Landroid/content/Context;

    sget-object v0, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    return-void
.end method

.method private sendFollowonMessageLocal(SIII[BI)Z
    .registers 9

    .line 4432
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    if-eqz v0, :cond_37

    .line 4433
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sendFollowonMessageLocal(): transactionId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", clientId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sessionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", peerId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", messageId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareStateManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 4438
    :cond_37
    const-string v0, "sendFollowonMessageLocal"

    invoke-direct {p0, p2, p3, v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getClientSession(IILjava/lang/String;)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object p0

    if-nez p0, :cond_41

    const/4 p0, 0x0

    return p0

    .line 4444
    :cond_41
    invoke-virtual {p0, p1, p4, p5, p6}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->sendMessage(SI[BI)Z

    move-result p0

    return p0
.end method

.method private setClusterId(I)Z
    .registers 5

    .line 1056
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCapabilities:Lcom/android/server/wifi/aware/Capabilities;

    const/4 v1, 0x0

    const-string v2, "WifiAwareStateManager"

    if-nez v0, :cond_d

    .line 1057
    const-string p0, "Aware capability is not loaded."

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1061
    :cond_d
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCapabilities:Lcom/android/server/wifi/aware/Capabilities;

    iget-boolean v0, v0, Lcom/android/server/wifi/aware/Capabilities;->isSetClusterIdSupported:Z

    if-nez v0, :cond_19

    .line 1062
    const-string p0, "Device does not support setting cluster ID."

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1065
    :cond_19
    iget v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClusterIdInt:I

    const/4 v1, 0x1

    if-ne v0, p1, :cond_1f

    return v1

    .line 1067
    :cond_1f
    iput p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClusterIdInt:I

    .line 1068
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->reconfigure()V

    return v1
.end method

.method private subscribeLocal(SILandroid/net/wifi/aware/SubscribeConfig;Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;)Z
    .registers 14

    .line 4271
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiAwareStateManager"

    if-eqz v0, :cond_2f

    .line 4272
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "subscribeLocal(): transactionId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", clientId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", subscribeConfig="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", callback="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 4276
    :cond_2f
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/android/server/wifi/aware/WifiAwareClientState;

    const/4 v3, 0x0

    .line 4277
    const-string v4, "subscribeLocal onSessionConfigFail(): RemoteException (FYI): "

    const/4 v0, 0x1

    if-nez v2, :cond_65

    .line 4279
    :try_start_3e
    invoke-interface {p4, v0}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onSessionConfigFail(I)V
    :try_end_41
    .catch Landroid/os/RemoteException; {:try_start_3e .. :try_end_41} :catch_42

    goto :goto_53

    :catch_42
    move-exception v0

    move-object p0, v0

    .line 4281
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4283
    :goto_53
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "subscribeLocal: no client exists for clientId="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 4286
    :cond_65
    invoke-virtual {p3}, Landroid/net/wifi/aware/SubscribeConfig;->getPairingConfig()Landroid/net/wifi/aware/AwarePairingConfig;

    move-result-object p2

    if-eqz p2, :cond_7c

    .line 4288
    invoke-virtual {p2}, Landroid/net/wifi/aware/AwarePairingConfig;->isPairingVerificationEnabled()Z

    move-result p2

    if-eqz p2, :cond_7c

    .line 4289
    iget-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPairingConfigManager:Lcom/android/server/wifi/aware/PairingConfigManager;

    .line 4290
    invoke-virtual {v2}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getCallingPackage()Ljava/lang/String;

    move-result-object v5

    .line 4289
    invoke-virtual {p2, v5}, Lcom/android/server/wifi/aware/PairingConfigManager;->getNikForCallingPackage(Ljava/lang/String;)[B

    move-result-object p2

    goto :goto_7d

    :cond_7c
    const/4 p2, 0x0

    .line 4293
    :goto_7d
    iget-object v5, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    invoke-virtual {v5, p1, v3, p3, p2}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->subscribe(SBLandroid/net/wifi/aware/SubscribeConfig;[B)Z

    move-result p1

    if-nez p1, :cond_b6

    .line 4297
    :try_start_85
    invoke-interface {p4, v0}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onSessionConfigFail(I)V
    :try_end_88
    .catch Landroid/os/RemoteException; {:try_start_85 .. :try_end_88} :catch_89

    goto :goto_9a

    :catch_89
    move-exception v0

    move-object p2, v0

    .line 4299
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4301
    :goto_9a
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    invoke-virtual {v2}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getUid()I

    move-result v4

    iget v7, v2, Lcom/android/server/wifi/aware/WifiAwareClientState;->mCallerType:I

    iget-object v8, v2, Lcom/android/server/wifi/aware/WifiAwareClientState;->mCallingFeatureId:Ljava/lang/String;

    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-virtual/range {v3 .. v8}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordDiscoveryStatus(IIZILjava/lang/String;)V

    .line 4303
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getWifiDiagnostics()Lcom/android/server/wifi/WifiDiagnostics;

    move-result-object p0

    const-string p2, "WifiAware BugReport:"

    const-string p3, "Aware subscribe failed"

    invoke-virtual {p0, p2, p3}, Lcom/android/server/wifi/WifiDiagnostics;->takeBugReport(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b6
    return p1
.end method

.method private suspendSessionLocal(SII)Z
    .registers 6

    .line 5437
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    if-eqz v0, :cond_27

    .line 5438
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "suspendSessionLocal(): transactionId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", clientId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sessionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareStateManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 5442
    :cond_27
    const-string v0, "suspendSessionLocal"

    invoke-direct {p0, p2, p3, v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getClientSession(IILjava/lang/String;)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object p0

    const/4 p2, 0x0

    if-nez p0, :cond_31

    return p2

    .line 5447
    :cond_31
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->isSuspendable()Z

    move-result p3

    if-nez p3, :cond_3c

    const/4 p1, 0x1

    .line 5448
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onSuspendFail(I)V

    return p2

    .line 5451
    :cond_3c
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->isSessionSuspended()Z

    move-result p3

    if-eqz p3, :cond_46

    .line 5452
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onSuspendFail(I)V

    return p2

    .line 5456
    :cond_46
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->suspend(S)Z

    move-result p0

    return p0
.end method

.method private terminateSessionLocal(II)V
    .registers 6

    .line 4171
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiAwareStateManager"

    if-eqz v0, :cond_1f

    .line 4172
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "terminateSessionLocal(): clientId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", sessionId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 4176
    :cond_1f
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/aware/WifiAwareClientState;

    if-nez v0, :cond_3b

    .line 4178
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "terminateSession: no client exists for clientId="

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 4182
    :cond_3b
    invoke-virtual {v0, p2}, Lcom/android/server/wifi/aware/WifiAwareClientState;->terminateSession(I)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object p1

    .line 4184
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentRangingEnabled:Z

    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->doesAnyClientNeedRanging()Z

    move-result v1

    if-ne v0, v1, :cond_4f

    iget v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mInstantCommModeClientRequest:I

    .line 4185
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getInstantModeFromAllClients()I

    move-result v1

    if-eq v0, v1, :cond_52

    .line 4186
    :cond_4f
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->reconfigure()V

    :cond_52
    if-eqz p1, :cond_61

    .line 4189
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    invoke-virtual {p1}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getCreationTime()J

    move-result-wide v1

    .line 4190
    invoke-virtual {p1}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->isPublishSession()Z

    move-result p1

    .line 4189
    invoke-virtual {v0, v1, v2, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordDiscoverySessionDuration(JZI)V

    .line 4192
    :cond_61
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->sendAwareResourcesChangedBroadcast()V

    return-void
.end method

.method private transmitNextMessage()V
    .registers 3

    .line 1714
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x77

    .line 1715
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1716
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method private updatePublishLocal(SIILandroid/net/wifi/aware/PublishConfig;)Z
    .registers 12

    .line 4236
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    const-string v1, ", sessionId="

    const-string v2, "WifiAwareStateManager"

    if-eqz v0, :cond_2f

    .line 4237
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "updatePublishLocal(): transactionId="

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", clientId="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", publishConfig="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 4241
    :cond_2f
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/aware/WifiAwareClientState;

    const/4 v3, 0x0

    if-nez v0, :cond_4c

    .line 4243
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "updatePublishLocal: no client exists for clientId="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 4247
    :cond_4c
    invoke-virtual {v0, p3}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getSession(I)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object v4

    if-nez v4, :cond_6a

    .line 4249
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "updatePublishLocal: no session exists for clientId="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 4254
    :cond_6a
    invoke-virtual {p4}, Landroid/net/wifi/aware/PublishConfig;->getPairingConfig()Landroid/net/wifi/aware/AwarePairingConfig;

    move-result-object p2

    if-eqz p2, :cond_81

    .line 4256
    invoke-virtual {p2}, Landroid/net/wifi/aware/AwarePairingConfig;->isPairingVerificationEnabled()Z

    move-result p2

    if-eqz p2, :cond_81

    .line 4257
    iget-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPairingConfigManager:Lcom/android/server/wifi/aware/PairingConfigManager;

    .line 4258
    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getCallingPackage()Ljava/lang/String;

    move-result-object p3

    .line 4257
    invoke-virtual {p2, p3}, Lcom/android/server/wifi/aware/PairingConfigManager;->getNikForCallingPackage(Ljava/lang/String;)[B

    move-result-object p2

    goto :goto_82

    :cond_81
    const/4 p2, 0x0

    .line 4261
    :goto_82
    invoke-virtual {v4, p1, p4, p2}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->updatePublish(SLandroid/net/wifi/aware/PublishConfig;[B)Z

    move-result p1

    if-nez p1, :cond_97

    .line 4263
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getUid()I

    move-result v2

    iget v5, v0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mCallerType:I

    iget-object v6, v0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mCallingFeatureId:Ljava/lang/String;

    const/4 v3, 0x1

    const/4 v4, 0x1

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordDiscoveryStatus(IIZILjava/lang/String;)V

    :cond_97
    return p1
.end method

.method private updateSubscribeLocal(SIILandroid/net/wifi/aware/SubscribeConfig;)Z
    .registers 12

    .line 4312
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    const-string v1, ", sessionId="

    const-string v2, "WifiAwareStateManager"

    if-eqz v0, :cond_2f

    .line 4313
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "updateSubscribeLocal(): transactionId="

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", clientId="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", subscribeConfig="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 4319
    :cond_2f
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/aware/WifiAwareClientState;

    const/4 v3, 0x0

    if-nez v0, :cond_4c

    .line 4321
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "updateSubscribeLocal: no client exists for clientId="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 4325
    :cond_4c
    invoke-virtual {v0, p3}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getSession(I)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object v4

    if-nez v4, :cond_6a

    .line 4327
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "updateSubscribeLocal: no session exists for clientId="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 4331
    :cond_6a
    invoke-virtual {p4}, Landroid/net/wifi/aware/SubscribeConfig;->getPairingConfig()Landroid/net/wifi/aware/AwarePairingConfig;

    move-result-object p2

    if-eqz p2, :cond_81

    .line 4333
    invoke-virtual {p2}, Landroid/net/wifi/aware/AwarePairingConfig;->isPairingVerificationEnabled()Z

    move-result p2

    if-eqz p2, :cond_81

    .line 4334
    iget-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPairingConfigManager:Lcom/android/server/wifi/aware/PairingConfigManager;

    .line 4335
    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getCallingPackage()Ljava/lang/String;

    move-result-object p3

    .line 4334
    invoke-virtual {p2, p3}, Lcom/android/server/wifi/aware/PairingConfigManager;->getNikForCallingPackage(Ljava/lang/String;)[B

    move-result-object p2

    goto :goto_82

    :cond_81
    const/4 p2, 0x0

    .line 4337
    :goto_82
    invoke-virtual {v4, p1, p4, p2}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->updateSubscribe(SLandroid/net/wifi/aware/SubscribeConfig;[B)Z

    move-result p1

    if-nez p1, :cond_97

    .line 4339
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getUid()I

    move-result v2

    iget v5, v0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mCallerType:I

    iget-object v6, v0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mCallingFeatureId:Ljava/lang/String;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordDiscoveryStatus(IIZILjava/lang/String;)V

    :cond_97
    return p1
.end method


# virtual methods
.method public connect(IIILjava/lang/String;Ljava/lang/String;Landroid/net/wifi/aware/IWifiAwareEventCallback;Landroid/net/wifi/aware/ConfigRequest;ZLandroid/os/Bundle;Z)V
    .registers 19

    move-object/from16 v0, p9

    move/from16 v1, p10

    .line 1242
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f020018

    .line 1243
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v2, :cond_22

    .line 1244
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->isAwareOffloading()Z

    move-result v2

    if-eqz v2, :cond_22

    if-nez v1, :cond_22

    .line 1246
    invoke-direct {p0, v4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->deferDisableAware(Z)V

    move v2, v3

    goto :goto_23

    :cond_22
    move v2, v4

    .line 1250
    :goto_23
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v5

    const-string v6, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    if-eqz v5, :cond_38

    .line 1252
    invoke-virtual {v0, v6}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v5

    check-cast v5, Landroid/content/AttributionSource;

    .line 1253
    iget-object v7, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v7, v5}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->getWifiCallerType(Landroid/content/AttributionSource;)I

    move-result v5

    goto :goto_3e

    .line 1255
    :cond_38
    iget-object v5, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v5, p2, p4}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->getWifiCallerType(ILjava/lang/String;)I

    move-result v5

    .line 1257
    :goto_3e
    iget-object v7, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {v7, v3}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    const/16 v7, 0x64

    .line 1258
    iput v7, v3, Landroid/os/Message;->arg1:I

    .line 1259
    iput p1, v3, Landroid/os/Message;->arg2:I

    .line 1260
    new-instance p1, Landroid/util/Pair;

    .line 1261
    invoke-virtual {v0, v6}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    invoke-direct {p1, p6, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1262
    iput-object p1, v3, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1263
    invoke-virtual {v3}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "config"

    invoke-virtual {p1, v0, p7}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 1264
    invoke-virtual {v3}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "uid"

    invoke-virtual {p1, v0, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1265
    invoke-virtual {v3}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "pid"

    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1266
    invoke-virtual {v3}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "calling_package"

    invoke-virtual {p1, p2, p4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1267
    invoke-virtual {v3}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "calling_feature_id"

    invoke-virtual {p1, p2, p5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1268
    invoke-virtual {v3}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "notify_identity_chg"

    move/from16 p3, p8

    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1270
    invoke-virtual {v3}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "aware_offload"

    invoke-virtual {p1, p2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1271
    invoke-virtual {v3}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "aware_re_enable_from_offload"

    invoke-virtual {p1, p2, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1272
    invoke-virtual {v3}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "caller_type"

    invoke-virtual {p1, p2, v5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1273
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p1, v3}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    if-nez v1, :cond_cf

    .line 1276
    :goto_af
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result p1

    if-ge v4, p1, :cond_cf

    .line 1277
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {p1, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/aware/WifiAwareClientState;

    .line 1278
    invoke-virtual {p1}, Lcom/android/server/wifi/aware/WifiAwareClientState;->isAwareOffload()Z

    move-result p2

    if-eqz p2, :cond_cc

    .line 1279
    invoke-virtual {p1}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getClientId()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->disconnect(I)V

    :cond_cc
    add-int/lit8 v4, v4, 0x1

    goto :goto_af

    :cond_cf
    return-void
.end method

.method public createAllDataPathInterfaces()V
    .registers 1

    .line 6060
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mDataPathMgr:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->createAllInterfaces()V

    return-void
.end method

.method public createDataPathInterface(Ljava/lang/String;)V
    .registers 4

    .line 1587
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x72

    .line 1588
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1589
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1590
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public delayedInitialization()V
    .registers 3

    .line 1001
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x79

    .line 1002
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1003
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public deleteDataPathInterface(Ljava/lang/String;)V
    .registers 4

    .line 1597
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x73

    .line 1598
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1599
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1600
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public disableUsage(Z)V
    .registers 4

    .line 1542
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x6d

    .line 1543
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1544
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1545
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public disconnect(I)V
    .registers 4

    .line 1290
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x65

    .line 1291
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1292
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1293
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 7

    .line 6067
    const-string v0, "AwareStateManager:"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 6068
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mClients: ["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 6069
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "  mUsageEnabled: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mUsageEnabled:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 6070
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "  mCapabilities: ["

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCapabilities:Lcom/android/server/wifi/aware/Capabilities;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 6071
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mCurrentAwareConfiguration: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentAwareConfiguration:Landroid/net/wifi/aware/ConfigRequest;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 6072
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mCurrentIdentityNotification: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentIdentityNotification:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 6073
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mOpportunisticSet: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mOpportunisticSet:Ljava/util/Set;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 6074
    :goto_80
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_96

    .line 6075
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/aware/WifiAwareClientState;

    invoke-virtual {v1, p1, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareClientState;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_80

    .line 6077
    :cond_96
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mSettableParameters: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSettableParameters:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 6078
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 6079
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mDataPathMgr:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 6080
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 6081
    const-string v0, "mAwareMetrics:"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 6082
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public enableInstantCommunicationMode(Z)V
    .registers 4

    .line 1032
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCapabilities:Lcom/android/server/wifi/aware/Capabilities;

    const-string v1, "WifiAwareStateManager"

    if-nez v0, :cond_10

    .line 1033
    iget-boolean p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_24

    .line 1034
    const-string p0, "Aware capability is not loaded."

    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1039
    :cond_10
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCapabilities:Lcom/android/server/wifi/aware/Capabilities;

    iget-boolean v0, v0, Lcom/android/server/wifi/aware/Capabilities;->isInstantCommunicationModeSupported:Z

    if-nez v0, :cond_20

    .line 1040
    iget-boolean p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_24

    .line 1041
    const-string p0, "Device does not support instant communication mode."

    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1045
    :cond_20
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mInstantCommModeGlobalEnable:Z

    if-ne v0, p1, :cond_25

    :cond_24
    return-void

    .line 1047
    :cond_25
    iput-boolean p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mInstantCommModeGlobalEnable:Z

    .line 1048
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->reconfigure()V

    return-void
.end method

.method public enableUsage()V
    .registers 4

    .line 1517
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    const-string v1, "WifiAwareStateManager"

    if-nez v0, :cond_1a

    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isLocationModeEnabled()Z

    move-result v0

    if-nez v0, :cond_1a

    .line 1518
    iget-boolean p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_32

    .line 1519
    const-string p0, "enableUsage(): while location is disabled - ignoring"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1523
    :cond_1a
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result v0

    const/4 v2, 0x3

    if-eq v0, v2, :cond_33

    .line 1524
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->isD2dAllowedWhenStaDisabled()Z

    move-result v0

    if-nez v0, :cond_33

    .line 1525
    iget-boolean p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_32

    .line 1526
    const-string p0, "enableUsage(): while Wi-Fi is disabled & D2D isn\'t allowed - ignoring"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_32
    return-void

    .line 1532
    :cond_33
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x6c

    .line 1533
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1534
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public enableVerboseLogging(ZZZ)V
    .registers 4

    .line 483
    iput-boolean p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    .line 484
    iget-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mDataPathMgr:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-virtual {p2, p1, p3}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->enableVerboseLogging(ZZ)V

    .line 485
    iput-boolean p3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    .line 486
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    if-eqz p1, :cond_10

    const/16 p1, 0x400

    goto :goto_12

    :cond_10
    const/16 p1, 0x100

    :goto_12
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->setLogRecSize(I)V

    return-void
.end method

.method public endDataPath(I)V
    .registers 6

    .line 1653
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v2, 0x76

    .line 1654
    iput v2, v0, Landroid/os/Message;->arg1:I

    .line 1655
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "ndp_id"

    invoke-virtual {v2, v3, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1656
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v2, "is_legacy_api"

    invoke-virtual {p1, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1657
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public endDataPath(III)V
    .registers 6

    .line 1664
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x76

    .line 1665
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1666
    iput p2, v0, Landroid/os/Message;->arg2:I

    .line 1667
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p2

    const-string v1, "session_id"

    invoke-virtual {p2, v1, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1668
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p2

    const-string p3, "peer_id"

    invoke-virtual {p2, p3, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1669
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "is_legacy_api"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1670
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public endPairing(I)V
    .registers 4

    .line 1677
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x83

    .line 1678
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1679
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1680
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public getAvailableAwareResources()Landroid/net/wifi/aware/AwareResources;
    .registers 6

    .line 877
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCapabilities:Lcom/android/server/wifi/aware/Capabilities;

    const-string v1, "WifiAwareStateManager"

    if-nez v0, :cond_11

    .line 878
    iget-boolean p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_f

    .line 879
    const-string p0, "Aware capability hasn\'t loaded, resources is unknown."

    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_f
    const/4 p0, 0x0

    return-object p0

    .line 883
    :cond_11
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getNumOfDiscoverySessions()Landroid/util/Pair;

    move-result-object v0

    .line 884
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCapabilities:Lcom/android/server/wifi/aware/Capabilities;

    invoke-virtual {v2}, Lcom/android/server/wifi/aware/Capabilities;->getMaxNdpSessions()I

    move-result v2

    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mDataPathMgr:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-virtual {v3}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->getNumOfNdps()I

    move-result v3

    sub-int/2addr v2, v3

    .line 885
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCapabilities:Lcom/android/server/wifi/aware/Capabilities;

    iget v3, v3, Lcom/android/server/wifi/aware/Capabilities;->maxPublishes:I

    iget-object v4, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    .line 886
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    sub-int/2addr v3, v4

    .line 887
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCapabilities:Lcom/android/server/wifi/aware/Capabilities;

    iget p0, p0, Lcom/android/server/wifi/aware/Capabilities;->maxSubscribes:I

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    .line 888
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sub-int/2addr p0, v0

    if-gez v2, :cond_43

    .line 890
    const-string v0, "Available NDPs number is negative, wrong capability?"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_43
    if-gez v3, :cond_4a

    .line 893
    const-string v0, "Available publish session number is negative, wrong capability?"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4a
    if-gez p0, :cond_51

    .line 896
    const-string v0, "Available subscribe session number is negative, wrong capability?"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 898
    :cond_51
    new-instance v0, Landroid/net/wifi/aware/AwareResources;

    invoke-direct {v0, v2, v3, p0}, Landroid/net/wifi/aware/AwareResources;-><init>(III)V

    return-object v0
.end method

.method public getAwareInterface(Landroid/os/WorkSource;)V
    .registers 4

    .line 1011
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x7a

    .line 1012
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1013
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1014
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public getCapabilities()Lcom/android/server/wifi/aware/Capabilities;
    .registers 1

    .line 870
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCapabilities:Lcom/android/server/wifi/aware/Capabilities;

    return-object p0
.end method

.method public getCharacteristics()Landroid/net/wifi/aware/Characteristics;
    .registers 2

    .line 923
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCapabilities:Lcom/android/server/wifi/aware/Capabilities;

    if-eqz v0, :cond_b

    .line 924
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCapabilities:Lcom/android/server/wifi/aware/Capabilities;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/Capabilities;->toPublicCharacteristics()Landroid/net/wifi/aware/Characteristics;

    move-result-object p0

    return-object p0

    :cond_b
    const/4 p0, 0x0

    return-object p0
.end method

.method getClient(I)Lcom/android/server/wifi/aware/WifiAwareClientState;
    .registers 2

    .line 863
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/aware/WifiAwareClientState;

    return-object p0
.end method

.method public getMasterPreference(ILandroid/net/wifi/IIntegerListener;)V
    .registers 5

    .line 1154
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;ILandroid/net/wifi/IIntegerListener;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public getPairedDevices(Ljava/lang/String;Landroid/net/wifi/IListListener;)V
    .registers 5

    .line 1124
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p2, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/net/wifi/IListListener;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public handleUserStop(I)V
    .registers 5

    .line 6266
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiAwareStateManager"

    if-eqz v0, :cond_17

    .line 6267
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Handling user stop for "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 6269
    :cond_17
    iget p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentUserId:I

    if-eq p1, p0, :cond_2c

    .line 6270
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Ignore user stop for non current user "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2c
    return-void
.end method

.method public handleUserSwitch(I)V
    .registers 5

    .line 6234
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiAwareStateManager"

    if-eqz v0, :cond_17

    .line 6235
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Handling user switch for "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 6237
    :cond_17
    iget v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentUserId:I

    if-ne p1, v0, :cond_2d

    .line 6238
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "User already in foreground "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 6241
    :cond_2d
    iput p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentUserId:I

    return-void
.end method

.method public handleUserUnlock(I)V
    .registers 5

    .line 6252
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiAwareStateManager"

    if-eqz v0, :cond_17

    .line 6253
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Handling user unlock for "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 6255
    :cond_17
    iget p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCurrentUserId:I

    if-eq p1, p0, :cond_2c

    .line 6256
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Ignore user unlock for non current user "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2c
    return-void
.end method

.method public initiateBootStrappingSetupRequest(IIIIJ[B[B)V
    .registers 12

    .line 1482
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v2, 0x7f

    .line 1483
    iput v2, v0, Landroid/os/Message;->arg1:I

    .line 1484
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1485
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v2, "session_id"

    invoke-virtual {p1, v2, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1486
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "peer_id"

    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1487
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "bootstrapping_method"

    invoke-virtual {p1, p2, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1488
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "bootstrapping_come_back_cookie"

    invoke-virtual {p1, p2, p7}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 1489
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-wide/16 p2, 0x0

    cmp-long p2, p5, p2

    if-lez p2, :cond_3c

    goto :goto_3d

    :cond_3c
    const/4 v1, 0x0

    :goto_3d
    const-string p2, "bootstrapping_is_come_back"

    invoke-virtual {p1, p2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1491
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "ssi_data"

    invoke-virtual {p1, p2, p8}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 1492
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0, p5, p6}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    return-void
.end method

.method public initiateDataPathSetup(Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;III[BLjava/lang/String;Z[BIILandroid/net/wifi/aware/AwareDataPathRequest;)V
    .registers 14

    .line 1610
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x74

    .line 1611
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1612
    iput p9, v0, Landroid/os/Message;->arg2:I

    .line 1613
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1614
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p9, "session_id"

    invoke-virtual {p1, p9, p10}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1615
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p9, "peer_id"

    invoke-virtual {p1, p9, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1616
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "channel_request_type"

    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1617
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "channel"

    invoke-virtual {p1, p2, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1618
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "mac_address"

    invoke-virtual {p1, p2, p5}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 1619
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "interface_name"

    invoke-virtual {p1, p2, p6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1620
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "out_of_band"

    invoke-virtual {p1, p2, p7}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1621
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "app_info"

    invoke-virtual {p1, p2, p8}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 1622
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "data_path_request"

    invoke-virtual {p1, p2, p11}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 1623
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public initiateNanPairingSetupRequest(IIILjava/lang/String;Ljava/lang/String;I)V
    .registers 17

    const/4 v7, 0x0

    .line 1411
    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move-object v5, p5

    move/from16 v9, p6

    .line 1409
    invoke-direct/range {v0 .. v9}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->initiateNanPairingRequest(IIILjava/lang/String;Ljava/lang/String;I[BII)V

    return-void
.end method

.method public isD2dAllowedWhenStaDisabled()Z
    .registers 2

    .line 828
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->isD2dSupportedWhenInfraStaDisabled()Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    sget-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->D2D_ALLOWED_WHEN_INFRA_STA_DISABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 829
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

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

.method public isDeviceAttached()Z
    .registers 1

    .line 934
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mClients:Landroid/util/SparseArray;

    if-eqz p0, :cond_c

    invoke-virtual {p0}, Landroid/util/SparseArray;->size()I

    move-result p0

    if-lez p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public isInstantCommModeGlobalEnable()Z
    .registers 1

    .line 1077
    iget-boolean p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mInstantCommModeGlobalEnable:Z

    return p0
.end method

.method public isOpportunistic(Ljava/lang/String;Landroid/net/wifi/IBooleanListener;)V
    .registers 5

    .line 1191
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p2, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/net/wifi/IBooleanListener;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public isSetChannelOnDataPathSupported()Z
    .registers 2

    .line 1085
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f02006e

    .line 1086
    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public isUsageEnabled()Z
    .registers 1

    .line 1556
    iget-boolean p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mUsageEnabled:Z

    return p0
.end method

.method public onAwareDownNotification(I)V
    .registers 4

    .line 2141
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x132

    .line 2142
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 2143
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 2144
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onBootstrappingConfirmNotification(IIII[B)V
    .registers 8

    .line 2282
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x13d

    .line 2283
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 2284
    iput p3, v0, Landroid/os/Message;->arg2:I

    .line 2285
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p3

    const-string v1, "bootstrapping_request_id"

    invoke-virtual {p3, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2286
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p3, "bootstrapping_response_state"

    invoke-virtual {p1, p3, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2287
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "bootstrapping_come_back_delay"

    invoke-virtual {p1, p2, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2288
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "bootstrapping_come_back_cookie"

    invoke-virtual {p1, p2, p5}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 2289
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onBootstrappingRequestNotification(II[BII[B)V
    .registers 9

    .line 2266
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x13c

    .line 2267
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 2268
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 2269
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "mac_address"

    invoke-virtual {p1, v1, p3}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 2270
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p3, "bootstrapping_request_id"

    invoke-virtual {p1, p3, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2271
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p3, "req_instance_id"

    invoke-virtual {p1, p3, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2272
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "bootstrapping_method"

    invoke-virtual {p1, p2, p5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2273
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "ssi_data"

    invoke-virtual {p1, p2, p6}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 2274
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onCapabilitiesUpdateResponse(SLcom/android/server/wifi/aware/Capabilities;)V
    .registers 5

    .line 1812
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xce

    .line 1813
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1814
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1815
    iput-object p2, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1816
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onClusterChangeNotification(I[B)V
    .registers 5

    .line 2062
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x12e

    .line 2063
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 2064
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 2065
    iput-object p2, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 2066
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onCommand(Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;)I
    .registers 18

    move-object/from16 v0, p0

    .line 516
    invoke-virtual/range {p1 .. p1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v1

    .line 517
    invoke-virtual/range {p1 .. p1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v2

    .line 519
    invoke-virtual/range {p1 .. p1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    .line 520
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/4 v5, 0x3

    const/4 v7, 0x1

    const/4 v8, -0x1

    const/4 v9, 0x0

    sparse-switch v4, :sswitch_data_294

    :goto_1c
    move v3, v8

    goto/16 :goto_90

    :sswitch_1f
    const-string v4, "set_cluster_id"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_28

    goto :goto_1c

    :cond_28
    const/16 v3, 0x9

    goto/16 :goto_90

    :sswitch_2c
    const-string v4, "get_aware_resources"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_35

    goto :goto_1c

    :cond_35
    const/16 v3, 0x8

    goto/16 :goto_90

    :sswitch_39
    const-string v4, "allow_ndp_any"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_42

    goto :goto_1c

    :cond_42
    const/4 v3, 0x7

    goto :goto_90

    :sswitch_44
    const-string v4, "clear_override_instant_communication_mode"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4d

    goto :goto_1c

    :cond_4d
    const/4 v3, 0x6

    goto :goto_90

    :sswitch_4f
    const-string v4, "set"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_58

    goto :goto_1c

    :cond_58
    const/4 v3, 0x5

    goto :goto_90

    :sswitch_5a
    const-string v4, "get"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_63

    goto :goto_1c

    :cond_63
    const/4 v3, 0x4

    goto :goto_90

    :sswitch_65
    const-string v4, "update_capabilities"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6e

    goto :goto_1c

    :cond_6e
    move v3, v5

    goto :goto_90

    :sswitch_70
    const-string v4, "get_instant_communication_channel"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_79

    goto :goto_1c

    :cond_79
    const/4 v3, 0x2

    goto :goto_90

    :sswitch_7b
    const-string v4, "get_capabilities"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_84

    goto :goto_1c

    :cond_84
    move v3, v7

    goto :goto_90

    :sswitch_86
    const-string v4, "set_override_instant_communication_mode"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8f

    goto :goto_1c

    :cond_8f
    move v3, v9

    .line 664
    :goto_90
    const-string v4, "Unknown band -- "

    const-string v10, "5G"

    const-string v11, "2G"

    const/4 v12, 0x0

    const-string v13, "Unknown parameter name -- \'"

    const-string v14, "WifiAwareStateManager"

    const-string v15, "Can\'t convert value to integer -- \'"

    const-string v6, "\'"

    packed-switch v3, :pswitch_data_2be

    const-string v0, "Unknown \'wifiaware state_mgr <cmd>\'"

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v8

    .line 645
    :pswitch_a8
    invoke-virtual/range {p1 .. p1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 648
    :try_start_ac
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3
    :try_end_b4
    .catch Ljava/lang/NumberFormatException; {:try_start_ac .. :try_end_b4} :catch_d6

    if-ltz v3, :cond_c4

    const v4, 0xffff

    if-le v3, v4, :cond_bc

    goto :goto_c4

    .line 661
    :cond_bc
    invoke-direct {v0, v3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->setClusterId(I)Z

    move-result v0

    if-eqz v0, :cond_c3

    return v9

    :cond_c3
    return v8

    .line 656
    :cond_c4
    :goto_c4
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "cluster ID must be in the range of 0x0000, 0xFFFF. Cluster ID ="

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v8

    .line 650
    :catch_d6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v8

    .line 565
    :pswitch_e9
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    if-nez v1, :cond_f0

    return v8

    .line 568
    :cond_f0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 569
    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getAvailableAwareResources()Landroid/net/wifi/aware/AwareResources;

    move-result-object v0

    if-eqz v0, :cond_129

    .line 572
    :try_start_fb
    const-string v3, "numOfAvailableNdps"

    invoke-virtual {v0}, Landroid/net/wifi/aware/AwareResources;->getAvailableDataPathsCount()I

    move-result v4

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 573
    const-string v3, "numOfAvailablePublishSessions"

    .line 574
    invoke-virtual {v0}, Landroid/net/wifi/aware/AwareResources;->getAvailablePublishSessionsCount()I

    move-result v4

    .line 573
    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 575
    const-string v3, "numOfAvailableSubscribeSessions"

    .line 576
    invoke-virtual {v0}, Landroid/net/wifi/aware/AwareResources;->getAvailableSubscribeSessionsCount()I

    move-result v0

    .line 575
    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_116
    .catch Lorg/json/JSONException; {:try_start_fb .. :try_end_116} :catch_117

    goto :goto_129

    :catch_117
    move-exception v0

    .line 578
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onCommand: get_aware_resources e="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 581
    :cond_129
    :goto_129
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v9

    .line 585
    :pswitch_131
    invoke-virtual/range {p1 .. p1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 586
    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mDataPathMgr:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    if-nez v3, :cond_13f

    .line 587
    const-string v0, "Null Aware data-path manager - can\'t configure"

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v8

    .line 590
    :cond_13f
    const-string v3, "true"

    invoke-static {v3, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_14c

    .line 591
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mDataPathMgr:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    iput-boolean v7, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mAllowNdpResponderFromAnyOverride:Z

    return v9

    .line 593
    :cond_14c
    const-string v3, "false"

    invoke-static {v3, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_159

    .line 594
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mDataPathMgr:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    iput-boolean v9, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mAllowNdpResponderFromAnyOverride:Z

    return v9

    .line 597
    :cond_159
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Unknown configuration flag for \'allow_ndp_any\' - true|false expected -- \'"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v8

    .line 641
    :pswitch_16e
    iput v9, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mOverrideInstantMode:I

    return v9

    .line 522
    :pswitch_171
    invoke-virtual/range {p1 .. p1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 523
    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSettableParameters:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_190

    .line 524
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v8

    .line 528
    :cond_190
    invoke-virtual/range {p1 .. p1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    .line 531
    :try_start_194
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I
    :try_end_19b
    .catch Ljava/lang/NumberFormatException; {:try_start_194 .. :try_end_19b} :catch_1a1

    .line 536
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSettableParameters:Ljava/util/Map;

    invoke-interface {v0, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return v9

    .line 533
    :catch_1a1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v8

    .line 540
    :pswitch_1b4
    invoke-virtual/range {p1 .. p1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    .line 541
    iget-object v4, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSettableParameters:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1d3

    .line 542
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v8

    .line 546
    :cond_1d3
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSettableParameters:Ljava/util/Map;

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->println(I)V

    return v9

    .line 560
    :pswitch_1e3
    iput-object v12, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCapabilities:Lcom/android/server/wifi/aware/Capabilities;

    .line 561
    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->tryToGetAwareCapability()V

    return v9

    .line 605
    :pswitch_1e9
    invoke-virtual/range {p1 .. p1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    .line 607
    invoke-static {v3, v11}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1f5

    move v6, v7

    goto :goto_1fc

    .line 609
    :cond_1f5
    invoke-static {v3, v10}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_239

    const/4 v6, 0x2

    .line 615
    :goto_1fc
    iget-object v1, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiInjector;->getWifiThreadRunner()Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object v1

    new-instance v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda7;

    invoke-direct {v3, v0, v6}, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;I)V

    const-string v0, "WifiAwareStateManager#get_instant_communication_channel"

    invoke-virtual {v1, v3, v12, v0}, Lcom/android/server/wifi/WifiThreadRunner;->call(Ljava/util/function/Supplier;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 620
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 621
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_218
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_231

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/WifiAvailableChannel;

    .line 622
    invoke-virtual {v3}, Landroid/net/wifi/WifiAvailableChannel;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 623
    const-string v3, ", "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_218

    .line 625
    :cond_231
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v9

    .line 612
    :cond_239
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v8

    .line 550
    :pswitch_249
    iget-object v1, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCapabilities:Lcom/android/server/wifi/aware/Capabilities;

    if-eqz v1, :cond_26d

    .line 552
    :try_start_24d
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCapabilities:Lcom/android/server/wifi/aware/Capabilities;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/Capabilities;->toJSON()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_25a
    .catch Lorg/json/JSONException; {:try_start_24d .. :try_end_25a} :catch_25b

    goto :goto_26d

    :catch_25b
    move-exception v0

    .line 554
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onCommand: get_capabilities e="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_26d
    :goto_26d
    return v9

    .line 629
    :pswitch_26e
    invoke-virtual/range {p1 .. p1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 630
    invoke-static {v2, v11}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_27b

    .line 631
    iput v7, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mOverrideInstantMode:I

    goto :goto_283

    .line 632
    :cond_27b
    invoke-static {v2, v10}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_284

    .line 633
    iput v5, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mOverrideInstantMode:I

    :goto_283
    return v9

    .line 635
    :cond_284
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v8

    :sswitch_data_294
    .sparse-switch
        -0x5c414180 -> :sswitch_86
        -0x484afa01 -> :sswitch_7b
        -0x2733a56d -> :sswitch_70
        -0x8cd7094 -> :sswitch_65
        0x18f56 -> :sswitch_5a
        0x1bc62 -> :sswitch_4f
        0x1ba95eeb -> :sswitch_44
        0x3f32f6b1 -> :sswitch_39
        0x557ace9b -> :sswitch_2c
        0x5c02cd7d -> :sswitch_1f
    .end sparse-switch

    :pswitch_data_2be
    .packed-switch 0x0
        :pswitch_26e
        :pswitch_249
        :pswitch_1e9
        :pswitch_1e3
        :pswitch_1b4
        :pswitch_171
        :pswitch_16e
        :pswitch_131
        :pswitch_e9
        :pswitch_a8
    .end packed-switch
.end method

.method public onConfigFailedResponse(SI)V
    .registers 5

    .line 1739
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xc9

    .line 1740
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1741
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1742
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1743
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onConfigSuccessResponse(S)V
    .registers 4

    .line 1728
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xc8

    .line 1729
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1730
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1731
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onCreateDataPathInterfaceResponse(SZI)V
    .registers 6

    .line 1837
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xcf

    .line 1838
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1839
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1840
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "success_flag"

    invoke-virtual {p1, v1, p2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1841
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "status_code"

    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1842
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onDataPathConfirmNotification(I[BZI[BLjava/util/List;)V
    .registers 9

    .line 2188
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x136

    .line 2189
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 2190
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 2191
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "mac_address"

    invoke-virtual {p1, v1, p2}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 2192
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "success_flag"

    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2193
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "status_code"

    invoke-virtual {p1, p2, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2194
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "message"

    invoke-virtual {p1, p2, p5}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 2195
    iput-object p6, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 2196
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onDataPathEndNotification(I)V
    .registers 4

    .line 2204
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x137

    .line 2205
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 2206
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 2207
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onDataPathRequestNotification(I[BI[B)V
    .registers 7

    .line 2173
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x135

    .line 2174
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 2175
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 2176
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 2177
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p3, "mac_address"

    invoke-virtual {p1, p3, p2}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 2178
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "message"

    invoke-virtual {p1, p2, p4}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 2179
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onDataPathScheduleUpdateNotification([BLjava/util/ArrayList;Ljava/util/List;)V
    .registers 7

    .line 2216
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x138

    .line 2217
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 2218
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "mac_address"

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 2219
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "ndp_ids"

    invoke-virtual {p1, v1, p2}, Landroid/os/Bundle;->putIntegerArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 2220
    iput-object p3, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 2221
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onDeleteDataPathInterfaceResponse(SZI)V
    .registers 6

    .line 1851
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xd0

    .line 1852
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1853
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1854
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "success_flag"

    invoke-virtual {p1, v1, p2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1855
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "status_code"

    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1856
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onDisableResponse(SI)V
    .registers 5

    .line 1751
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xd5

    .line 1752
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1753
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1754
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1755
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onEndDataPathResponse(SZI)V
    .registers 6

    .line 1995
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xd4

    .line 1996
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1997
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1998
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "success_flag"

    invoke-virtual {p1, v1, p2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1999
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "status_code"

    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2000
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onEndPairingResponse(SZI)V
    .registers 6

    .line 2007
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xe0

    .line 2008
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 2009
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 2010
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "success_flag"

    invoke-virtual {p1, v1, p2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2011
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "status_code"

    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2012
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onHelp(Ljava/lang/String;Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;)V
    .registers 5

    .line 680
    invoke-virtual {p2}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object p2

    .line 682
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 683
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "    set <name> <value>: sets named parameter to value. Names: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSettableParameters:Ljava/util/Map;

    .line 684
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 683
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 685
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "    get <name>: gets named parameter value. Names: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSettableParameters:Ljava/util/Map;

    .line 686
    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 685
    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 687
    const-string p0, "    get_capabilities: prints out the capabilities as a JSON string"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 688
    const-string p0, "    allow_ndp_any true|false: configure whether Responders can be specified to accept requests from ANY requestor (null peer spec)"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 691
    const-string p0, " get_instant_communication_channel 2G|5G: get instant communication mode channel available for the target band"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 693
    const-string p0, " set_override_instant_communication_mode 2G|5G: override the instant communication mode to \'enabled\' with the specified band"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 695
    const-string p0, " clear_override_instant_communication_mode: clear the override of the instant communication mode"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 697
    const-string p0, " set_cluster_id <value>: set the cluster id to request to join a cluster"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 698
    const-string p0, " get_aware_resources: get the available aware resources"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 699
    const-string p0, " update_capabilities: update the capabilities from device"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public onInitiateBootStrappingResponseFail(SI)V
    .registers 5

    .line 1947
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xdb

    .line 1948
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1949
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1950
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1951
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onInitiateBootStrappingResponseSuccess(SI)V
    .registers 5

    .line 1935
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xda

    .line 1936
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1937
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1938
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1939
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onInitiateDataPathResponseFail(SI)V
    .registers 5

    .line 1876
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xd2

    .line 1877
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1878
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1879
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1880
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onInitiateDataPathResponseSuccess(SI)V
    .registers 5

    .line 1864
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xd1

    .line 1865
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1866
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1867
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1868
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onInitiatePairingResponseFail(SI)V
    .registers 5

    .line 1900
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xd7

    .line 1901
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1902
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1903
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1904
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onInitiatePairingResponseSuccess(SI)V
    .registers 5

    .line 1888
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xd6

    .line 1889
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1890
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1891
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1892
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onInterfaceAddressChangeNotification([B)V
    .registers 4

    .line 2048
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x12d

    .line 2049
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 2050
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 2051
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onMatchExpiredNotification(II)V
    .registers 5

    .line 2102
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x139

    .line 2103
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 2104
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 2105
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "req_instance_id"

    invoke-virtual {p1, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2106
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onMatchNotification(II[B[B[BII[BI[B[BLandroid/net/wifi/aware/AwarePairingConfig;Ljava/util/List;)V
    .registers 16

    .line 2078
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x12f

    .line 2079
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 2080
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 2081
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "req_instance_id"

    invoke-virtual {p1, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2082
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "mac_address"

    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 2083
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "ssi_data"

    invoke-virtual {p1, p2, p4}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 2084
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "filter_data"

    invoke-virtual {p1, p2, p5}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 2085
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "ranging_indication"

    invoke-virtual {p1, p2, p6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2086
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "range_mm"

    invoke-virtual {p1, p2, p7}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2087
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "cipher_suite"

    invoke-virtual {p1, p2, p9}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2088
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "scid"

    invoke-virtual {p1, p2, p8}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 2089
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "nonce"

    invoke-virtual {p1, p2, p10}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 2090
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "tag"

    invoke-virtual {p1, p2, p11}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 2091
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "pairing_config"

    invoke-virtual {p1, p2, p12}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 2092
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    .line 2093
    new-instance p2, Ljava/util/ArrayList;

    if-eqz p13, :cond_7c

    invoke-direct {p2, p13}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_7f

    :cond_7c
    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 2092
    :goto_7f
    const-string p3, "vendor_data"

    invoke-virtual {p1, p3, p2}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 2094
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onMessageReceivedNotification(II[B[B)V
    .registers 7

    .line 2128
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x131

    .line 2129
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 2130
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 2131
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 2132
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "mac_address"

    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 2133
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "message"

    invoke-virtual {p1, p2, p4}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 2134
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onMessageSendFailNotification(SI)V
    .registers 5

    .line 2162
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x134

    .line 2163
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 2164
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 2165
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 2166
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onMessageSendQueuedFailResponse(SI)V
    .registers 5

    .line 1799
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xcd

    .line 1800
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1801
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1802
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1803
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onMessageSendQueuedSuccessResponse(S)V
    .registers 4

    .line 1789
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xcc

    .line 1790
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1791
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1792
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onMessageSendSuccessNotification(S)V
    .registers 4

    .line 2151
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x133

    .line 2152
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 2153
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 2154
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onPairingConfirmNotification(IZIIZLcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;)V
    .registers 9

    .line 2249
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x13b

    .line 2250
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 2251
    iput p3, v0, Landroid/os/Message;->arg2:I

    .line 2252
    iput-object p6, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 2253
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p3

    const-string p6, "pairing_request_id"

    invoke-virtual {p3, p6, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2254
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p3, "pairing_type"

    invoke-virtual {p1, p3, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2255
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p3, "pairing_cache"

    invoke-virtual {p1, p3, p5}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2256
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p3, "pairing_accept"

    invoke-virtual {p1, p3, p2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2257
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onPairingRequestNotification(II[BIIZ[B[B)V
    .registers 11

    .line 2230
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x13a

    .line 2231
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 2232
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 2233
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "mac_address"

    invoke-virtual {p1, v1, p3}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 2234
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p3, "pairing_request_id"

    invoke-virtual {p1, p3, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2235
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p3, "req_instance_id"

    invoke-virtual {p1, p3, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2236
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "pairing_type"

    invoke-virtual {p1, p2, p5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2237
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "pairing_cache"

    invoke-virtual {p1, p2, p6}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2238
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "nonce"

    invoke-virtual {p1, p2, p7}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 2239
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "tag"

    invoke-virtual {p1, p2, p8}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 2240
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onRangingResults(Ljava/util/List;I)V
    .registers 5

    .line 1824
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x13f

    .line 1825
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1826
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1827
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "session_id"

    invoke-virtual {p1, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1828
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onReset()V
    .registers 4

    .line 672
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSettableParameters:Ljava/util/Map;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "on_idle_disable_aware"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 673
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mDataPathMgr:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    if-eqz p0, :cond_13

    const/4 v0, 0x0

    .line 674
    iput-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mAllowNdpResponderFromAnyOverride:Z

    :cond_13
    return-void
.end method

.method public onRespondToBootstrappingIndicationResponseFail(SI)V
    .registers 5

    .line 1970
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xdd

    .line 1971
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1972
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1973
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1974
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onRespondToBootstrappingIndicationResponseSuccess(S)V
    .registers 4

    .line 1959
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xdc

    .line 1960
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1961
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1962
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onRespondToDataPathSetupRequestResponse(SZI)V
    .registers 6

    .line 1983
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xd3

    .line 1984
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1985
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1986
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "success_flag"

    invoke-virtual {p1, v1, p2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1987
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "status_code"

    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1988
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onRespondToPairingIndicationResponseFail(SI)V
    .registers 5

    .line 1923
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xd9

    .line 1924
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1925
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1926
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1927
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onRespondToPairingIndicationResponseSuccess(S)V
    .registers 4

    .line 1912
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xd8

    .line 1913
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1914
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1915
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onResumeResponse(SI)V
    .registers 6

    .line 2031
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xdf

    .line 2032
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 2033
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 2034
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    if-nez p2, :cond_15

    const/4 v1, 0x1

    goto :goto_16

    :cond_15
    const/4 v1, 0x0

    :goto_16
    const-string v2, "success_flag"

    invoke-virtual {p1, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2035
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "status_code"

    invoke-virtual {p1, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2036
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onSessionConfigFailResponse(SZI)V
    .registers 6

    .line 1777
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xcb

    .line 1778
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1779
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1780
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1781
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p3, "session_type"

    invoke-virtual {p1, p3, p2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1782
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onSessionConfigSuccessResponse(SZB)V
    .registers 6

    .line 1764
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xca

    .line 1765
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1766
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1767
    invoke-static {p3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1768
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p3, "session_type"

    invoke-virtual {p1, p3, p2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1769
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onSessionTerminatedNotification(IIZ)V
    .registers 6

    .line 2114
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x130

    .line 2115
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 2116
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 2117
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 2118
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "session_type"

    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2119
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onSuspendResponse(SI)V
    .registers 6

    .line 2019
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xde

    .line 2020
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 2021
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 2022
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    if-nez p2, :cond_15

    const/4 v1, 0x1

    goto :goto_16

    :cond_15
    const/4 v1, 0x0

    :goto_16
    const-string v2, "success_flag"

    invoke-virtual {p1, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2023
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "status_code"

    invoke-virtual {p1, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2024
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public onSuspensionModeChangedNotification(Z)V
    .registers 5

    .line 2296
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x13e

    .line 2297
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 2298
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "suspension_mode"

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2299
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public publish(ILandroid/net/wifi/aware/PublishConfig;Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;)V
    .registers 6

    .line 1337
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x67

    .line 1338
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1339
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1340
    iput-object p3, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1341
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p3, "config"

    invoke-virtual {p1, p3, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 1342
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public queryCapabilities()V
    .registers 3

    .line 1563
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x6f

    .line 1564
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1565
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public reconfigure()V
    .registers 3

    .line 1314
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x78

    .line 1315
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1316
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public releaseAwareInterface()V
    .registers 3

    .line 1022
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x7b

    .line 1023
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1024
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public releaseDataPathRequest(III)V
    .registers 4

    .line 1230
    invoke-virtual {p0, p3, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->endDataPath(III)V

    return-void
.end method

.method public removePairedDevice(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 1116
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public requestDataPath(IIILandroid/net/wifi/aware/AwareDataPathRequest;)V
    .registers 17

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v1, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move v9, p1

    move v10, p2

    move v2, p3

    move-object/from16 v11, p4

    .line 1205
    invoke-virtual/range {v0 .. v11}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->initiateDataPathSetup(Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;III[BLjava/lang/String;Z[BIILandroid/net/wifi/aware/AwareDataPathRequest;)V

    return-void
.end method

.method public requestMacAddresses(I[ILandroid/net/wifi/aware/IWifiAwareMacAddressProvider;)V
    .registers 6

    .line 946
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;I[ILandroid/net/wifi/aware/IWifiAwareMacAddressProvider;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public resetPairedDevices(Ljava/lang/String;)V
    .registers 4

    .line 1109
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public respondToDataPathRequest(IIILandroid/net/wifi/aware/AwareDataPathRequest;Z)V
    .registers 18

    if-eqz p4, :cond_10

    .line 1218
    invoke-virtual/range {p4 .. p4}, Landroid/net/wifi/aware/AwareDataPathRequest;->getPort()I

    move-result v1

    invoke-virtual/range {p4 .. p4}, Landroid/net/wifi/aware/AwareDataPathRequest;->getTransportProtocol()I

    move-result v2

    invoke-static {v1, v2}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInformationData;->buildTlv(II)[B

    move-result-object v1

    :goto_e
    move-object v4, v1

    goto :goto_12

    :cond_10
    const/4 v1, 0x0

    goto :goto_e

    .line 1220
    :goto_12
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPendingRequest:Landroid/util/SparseIntArray;

    invoke-virtual {v1, p3}, Landroid/util/SparseIntArray;->get(I)I

    move-result v2

    .line 1221
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPendingRequest:Landroid/util/SparseIntArray;

    invoke-virtual {v1, p3}, Landroid/util/SparseIntArray;->delete(I)V

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move v9, p1

    move v10, p2

    move v8, p3

    move-object/from16 v11, p4

    move/from16 v1, p5

    .line 1222
    invoke-virtual/range {v0 .. v11}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->respondToDataPathRequest(ZILjava/lang/String;[BZLandroid/net/wifi/aware/WifiAwareNetworkSpecifier;[BIIILandroid/net/wifi/aware/AwareDataPathRequest;)V

    return-void
.end method

.method public respondToDataPathRequest(ZILjava/lang/String;[BZLandroid/net/wifi/aware/WifiAwareNetworkSpecifier;[BIIILandroid/net/wifi/aware/AwareDataPathRequest;)V
    .registers 14

    .line 1633
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x75

    .line 1634
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1635
    iput p9, v0, Landroid/os/Message;->arg2:I

    .line 1636
    iput-object p6, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1637
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p6

    const-string p9, "ndp_id"

    invoke-virtual {p6, p9, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1638
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p2

    const-string p6, "peer_id"

    invoke-virtual {p2, p6, p8}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1639
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p2

    const-string p6, "session_id"

    invoke-virtual {p2, p6, p10}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1640
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p2

    const-string p6, "data_path_request"

    invoke-virtual {p2, p6, p11}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 1641
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p2

    const-string p6, "accept_state"

    invoke-virtual {p2, p6, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1642
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "interface_name"

    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1643
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "app_info"

    invoke-virtual {p1, p2, p4}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 1644
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "out_of_band"

    invoke-virtual {p1, p2, p5}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1645
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "mac_address"

    invoke-virtual {p1, p2, p7}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 1646
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public responseNanPairingSetupRequest(IIIILjava/lang/String;Ljava/lang/String;ZI)V
    .registers 21

    const/4 v8, 0x0

    .line 1446
    invoke-static/range {p5 .. p5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    const/4 v7, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v10, p7

    move/from16 v11, p8

    .line 1444
    invoke-direct/range {v0 .. v11}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->responseNanPairingRequest(IIIILjava/lang/String;Ljava/lang/String;I[BIZI)V

    return-void
.end method

.method public resume(II)V
    .registers 6

    .line 1698
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x82

    .line 1699
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1700
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "session_id"

    invoke-virtual {v1, v2, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1701
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1702
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public sendMessage(IIII[BII)V
    .registers 10

    .line 1392
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x6b

    .line 1393
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1394
    iput p2, v0, Landroid/os/Message;->arg2:I

    .line 1395
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p2

    const-string v1, "session_id"

    invoke-virtual {p2, v1, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1396
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p2

    const-string p3, "message_peer_id"

    invoke-virtual {p2, p3, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1397
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p2

    const-string p3, "message"

    invoke-virtual {p2, p3, p5}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 1398
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p2

    const-string p3, "message_id"

    invoke-virtual {p2, p3, p6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1399
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p2

    const-string p3, "retry_count"

    invoke-virtual {p2, p3, p7}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1400
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p2

    const-string p3, "uid"

    invoke-virtual {p2, p3, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1401
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public setAwareParams(Landroid/net/wifi/aware/AwareParams;)V
    .registers 4

    .line 1095
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/net/wifi/aware/AwareParams;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setMasterPreference(II)V
    .registers 5

    .line 1139
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;II)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setNative(Lcom/android/server/wifi/aware/WifiAwareNativeManager;Lcom/android/server/wifi/aware/WifiAwareNativeApi;)V
    .registers 3

    .line 495
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiAwareNativeManager:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    .line 496
    iput-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    return-void
.end method

.method public setOpportunisticPackage(Ljava/lang/String;Z)V
    .registers 5

    .line 1172
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p2, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;ZLjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public start(Landroid/content/Context;Landroid/os/Looper;Lcom/android/server/wifi/aware/WifiAwareMetrics;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/util/WifiPermissionsWrapper;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/util/NetdWrapper;Lcom/android/server/wifi/InterfaceConflictManager;Lcom/android/server/wifi/WifiLockManager;)V
    .registers 12

    .line 712
    const-string v0, "start()"

    const-string v1, "WifiAwareStateManager"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 714
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mContext:Landroid/content/Context;

    .line 715
    iput-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    .line 716
    iput-object p4, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 717
    iput-object p8, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mInterfaceConflictMgr:Lcom/android/server/wifi/InterfaceConflictManager;

    .line 718
    new-instance p1, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-direct {p1, p0, v1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;-><init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;Ljava/lang/String;Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    .line 719
    iget-boolean p8, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mVdbg:Z

    invoke-virtual {p1, p8}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->setDbg(Z)V

    .line 720
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->start()V

    .line 721
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mHandler:Landroid/os/Handler;

    .line 723
    new-instance p2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-direct {p2, p0, p6}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;-><init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;Lcom/android/server/wifi/Clock;)V

    iput-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mDataPathMgr:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    move-object p8, p7

    move-object p7, p5

    move-object p5, p3

    .line 724
    iget-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mContext:Landroid/content/Context;

    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p1

    move-object p6, p4

    move-object p4, p1

    invoke-virtual/range {p2 .. p9}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->start(Landroid/content/Context;Landroid/os/Looper;Lcom/android/server/wifi/aware/WifiAwareMetrics;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/util/WifiPermissionsWrapper;Lcom/android/server/wifi/util/NetdWrapper;Lcom/android/server/wifi/WifiLockManager;)V

    .line 727
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mContext:Landroid/content/Context;

    const-class p2, Landroid/os/PowerManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/PowerManager;

    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mPowerManager:Landroid/os/PowerManager;

    .line 728
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mContext:Landroid/content/Context;

    const-string p2, "wifi"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiManager;

    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mWifiManager:Landroid/net/wifi/WifiManager;

    return-void
.end method

.method public startLate()V
    .registers 5

    .line 735
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->delayedInitialization()V

    .line 736
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 737
    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 738
    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 739
    const-string v1, "android.os.action.DEVICE_IDLE_MODE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 740
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/android/server/wifi/aware/WifiAwareStateManager$1;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager$1;-><init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 760
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 761
    const-string v1, "android.location.MODE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 762
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/android/server/wifi/aware/WifiAwareStateManager$2;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager$2;-><init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v0, v3, v3}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 784
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 785
    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 786
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/android/server/wifi/aware/WifiAwareStateManager$3;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager$3;-><init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 810
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    sget-object v1, Lcom/android/server/wifi/WifiSettingsConfigStore;->D2D_ALLOWED_WHEN_INFRA_STA_DISABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    new-instance v2, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda10;-><init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V

    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore;->registerChangeListener(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Lcom/android/server/wifi/WifiSettingsConfigStore$OnSettingsChangedListener;Landroid/os/Handler;)V

    .line 822
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->isD2dAllowedWhenStaDisabled()Z

    move-result v0

    if-eqz v0, :cond_61

    .line 823
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->enableUsage()V

    :cond_61
    return-void
.end method

.method public subscribe(ILandroid/net/wifi/aware/SubscribeConfig;Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;)V
    .registers 6

    .line 1364
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x69

    .line 1365
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1366
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1367
    iput-object p3, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1368
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p3

    const-string v1, "config"

    invoke-virtual {p3, v1, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 1369
    iget-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    const/4 p3, 0x0

    invoke-virtual {p2, p1, p3}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordPeerFoundStart(IZ)V

    .line 1370
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public suspend(II)V
    .registers 5

    .line 1687
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x81

    .line 1688
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1689
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1690
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "session_id"

    invoke-virtual {p1, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1691
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public terminateSession(II)V
    .registers 5

    .line 1323
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x66

    .line 1324
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1325
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1326
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1327
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    invoke-virtual {v1, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordPeerFoundResult(II)V

    .line 1328
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public tryToGetAwareCapability()V
    .registers 3

    .line 852
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mCapabilities:Lcom/android/server/wifi/aware/Capabilities;

    if-eqz v0, :cond_5

    return-void

    .line 854
    :cond_5
    new-instance v0, Landroid/os/WorkSource;

    const/16 v1, 0x3f2

    invoke-direct {v0, v1}, Landroid/os/WorkSource;-><init>(I)V

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getAwareInterface(Landroid/os/WorkSource;)V

    .line 855
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->queryCapabilities()V

    .line 856
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->releaseAwareInterface()V

    return-void
.end method

.method public updatePublish(IILandroid/net/wifi/aware/PublishConfig;)V
    .registers 6

    .line 1350
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x68

    .line 1351
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1352
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1353
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "config"

    invoke-virtual {p1, v1, p3}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 1354
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p3, "session_id"

    invoke-virtual {p1, p3, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1355
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public updateSubscribe(IILandroid/net/wifi/aware/SubscribeConfig;)V
    .registers 6

    .line 1378
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x6a

    .line 1379
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 1380
    iput p1, v0, Landroid/os/Message;->arg2:I

    .line 1381
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "config"

    invoke-virtual {p1, v1, p3}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 1382
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p3, "session_id"

    invoke-virtual {p1, p3, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1383
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mSm:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method
