.class public Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;
.super Landroid/net/wifi/p2p/IWifiP2pManager$Stub;
.source "WifiP2pServiceImpl.java"


# static fields
.field static final DEFAULT_DEVICE_NAME_LIFE_TIME_MILLIS:J = 0x5265c00L

.field static final DEFAULT_DEVICE_NAME_PREFIX:Ljava/lang/String; = "Android_"

.field static final DEFAULT_GROUP_OWNER_INTENT:I = 0x6

.field static final DEVICE_NAME_LENGTH_MAX:I = 0x20

.field static final DEVICE_NAME_POSTFIX_LENGTH_MIN:I = 0x4

.field static final DEVICE_NAME_PREFIX_LENGTH_MAX:I = 0x1c

.field static final DROP_WIFI_USER_REJECT:I = 0x23005

.field private static final FORM_GROUP:Ljava/lang/Boolean;

.field static final GO_EAPOL_IP_ADDRESS:Ljava/lang/String; = "192.168.49.1"

.field static final GO_EAPOL_IP_RANGE_DEFAULT_END_ADDRESS:Ljava/lang/String; = "192.168.49.254"

.field static final GO_EAPOL_IP_RANGE_DEFAULT_START_ADDRESS:Ljava/lang/String; = "192.168.49.128"

.field static final GO_EAPOL_IP_SUBNET_MASK:Ljava/lang/String; = "255.255.255.0"

.field static final GROUP_NAME_POSTFIX_LENGTH_MAX:I = 0x16

.field private static final JOIN_GROUP:Ljava/lang/Boolean;

.field private static final NO_RELOAD:Ljava/lang/Boolean;

.field public static final P2P_IDLE_SHUTDOWN_MESSAGE_TIMEOUT_TAG:Ljava/lang/String; = "WifiP2pService Idle Shutdown Message Timeout"

.field static final P2P_INTERFACE_IDLE_SHUTDOWN_TIMEOUT_MS:J = 0x249f0L

.field static final PEER_CONNECTION_USER_ACCEPT:I = 0x23002

.field static final PEER_CONNECTION_USER_REJECT:I = 0x23003

.field private static final RECEIVER_PERMISSIONS_FOR_BROADCAST:[Ljava/lang/String;

.field private static final RECEIVER_PERMISSIONS_FOR_BROADCAST_LOCATION_OFF:[Ljava/lang/String;

.field private static final RECEIVER_PERMISSIONS_MAINLINE_NETWORK_STACK:[Ljava/lang/String;

.field private static final RELOAD:Ljava/lang/Boolean;

.field static final TETHER_INTERFACE_STATE_CHANGED:I = 0x23023

.field static final USD_BASED_SERVICE_ADVERTISEMENT_DISCOVERY_TIMEOUT_S:I = 0x78

.field private static sDisableP2pTimeoutIndex:I

.field private static sGroupCreatingTimeoutIndex:I

.field private static sP2pRejectionResumeAfterDelayIndex:I


# instance fields
.field private final mActiveClients:Ljava/util/Map;

.field private mAutonomousGroup:Z

.field private final mBuildProperties:Lcom/android/server/wifi/BuildProperties;

.field private mClientAttributionSource:Ljava/util/Map;

.field private final mClientChannelList:Ljava/util/Map;

.field private final mClientHandler:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientHandler;

.field private final mClientInfoList:Ljava/util/HashMap;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mCoexManager:Lcom/android/server/wifi/coex/CoexManager;

.field private final mContext:Landroid/content/Context;

.field private mCurrentUserId:I

.field private final mDeathDataByBinder:Ljava/util/Map;

.field private mDefaultDeviceName:Ljava/lang/String;

.field private mDetailedState:Landroid/net/NetworkInfo$DetailedState;

.field private mDhcpResultsParcelable:Lcom/android/wifi/x/android/net/DhcpResultsParcelable;

.field private mDiscoveryBlocked:Z

.field private mDiscoveryPostponed:Z

.field private mDiscoveryStarted:Z

.field private final mExternalApproverManager:Lcom/android/server/wifi/p2p/ExternalApproverManager;

.field private final mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

.field private final mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

.field private final mInterfaceConflictManager:Lcom/android/server/wifi/InterfaceConflictManager;

.field private mIpClient:Lcom/android/wifi/x/android/net/ip/IIpClient;

.field private mIpClientStartIndex:I

.field private mIsBootComplete:Z

.field private mIsP2pDisallowedByAdmin:Z

.field private mJoinExistingGroup:Z

.field private final mLastCallerInfoManager:Lcom/android/server/wifi/util/LastCallerInfoManager;

.field private mLastDefaultDeviceNameGeneratingTimeMillis:J

.field private mLastP2pState:Z

.field private mListenStarted:Z

.field private final mLock:Ljava/lang/Object;

.field mNetdWrapper:Lcom/android/server/wifi/util/NetdWrapper;

.field public mP2pIdleShutdownMessage:Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

.field private final mP2pStateMachine:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;

.field private final mP2pSupported:Z

.field private final mPeerAuthorizingTimestamp:Ljava/util/Map;

.field private final mReplyChannel:Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

.field private mSavedRejectedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

.field private final mServiceDiscoveryInfo:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;

.field private mServiceTransactionId:I

.field private final mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

.field private mTemporarilyDisconnectedWifi:Z

.field private mTetheringManager:Landroid/net/TetheringManager;

.field private final mThisDevice:Landroid/net/wifi/p2p/WifiP2pDevice;

.field private final mThreadLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

.field private final mThreshold:I

.field private final mUserManager:Landroid/os/UserManager;

.field private final mVendorElements:Ljava/util/Map;

.field private mVerboseHalLoggingEnabled:Z

.field private mVerboseLoggingEnabled:Z

.field private mWifiChannel:Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

.field private final mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;

.field private final mWifiNative:Lcom/android/server/wifi/p2p/WifiP2pNative;

.field private final mWifiP2pListeners:Landroid/os/RemoteCallbackList;

.field private final mWifiP2pMetrics:Lcom/android/server/wifi/p2p/WifiP2pMetrics;

.field private final mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;


# direct methods
.method public static synthetic $r8$lambda$UqrfyjtAq7KH6SzuGvvwLnIUn1I(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->lambda$onUserSwitching$1(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$bZIj9HbZSWly8qq50QVKPbgOyHQ(ILcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;)Z
    .registers 2

    .line 576
    iget p1, p1, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;->mUid:I

    if-ne p1, p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$dFyW3oKqWyXTSZ5DO1yQJ_G0-Tg(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Landroid/os/IBinder;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->lambda$getMessenger$2(Landroid/os/IBinder;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmActiveClients(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mActiveClients:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAutonomousGroup(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mAutonomousGroup:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmClientAttributionSource(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mClientAttributionSource:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmClientChannelList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mClientChannelList:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmClientInfoList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/util/HashMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mClientInfoList:Ljava/util/HashMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmClock(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/Clock;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mClock:Lcom/android/server/wifi/Clock;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCoexManager(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/coex/CoexManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mCoexManager:Lcom/android/server/wifi/coex/CoexManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCurrentUserId(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mCurrentUserId:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmDeathDataByBinder(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mDeathDataByBinder:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDefaultDeviceName(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mDefaultDeviceName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDhcpResultsParcelable(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/android/net/DhcpResultsParcelable;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mDhcpResultsParcelable:Lcom/android/wifi/x/android/net/DhcpResultsParcelable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDiscoveryBlocked(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mDiscoveryBlocked:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmDiscoveryPostponed(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mDiscoveryPostponed:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmDiscoveryStarted(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mDiscoveryStarted:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmExternalApproverManager(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/ExternalApproverManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mExternalApproverManager:Lcom/android/server/wifi/p2p/ExternalApproverManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFeatureFlags(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFrameworkFacade(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/FrameworkFacade;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHalDeviceManager(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/HalDeviceManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmInterfaceConflictManager(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/InterfaceConflictManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mInterfaceConflictManager:Lcom/android/server/wifi/InterfaceConflictManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIpClient(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/android/net/ip/IIpClient;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mIpClient:Lcom/android/wifi/x/android/net/ip/IIpClient;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIpClientStartIndex(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mIpClientStartIndex:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsBootComplete(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mIsBootComplete:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsP2pDisallowedByAdmin(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mIsP2pDisallowedByAdmin:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmJoinExistingGroup(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mJoinExistingGroup:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastCallerInfoManager(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/util/LastCallerInfoManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mLastCallerInfoManager:Lcom/android/server/wifi/util/LastCallerInfoManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastDefaultDeviceNameGeneratingTimeMillis(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mLastDefaultDeviceNameGeneratingTimeMillis:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmLastP2pState(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mLastP2pState:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmListenStarted(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mListenStarted:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmP2pStateMachine(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mP2pStateMachine:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPeerAuthorizingTimestamp(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mPeerAuthorizingTimestamp:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmReplyChannel(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mReplyChannel:Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSavedRejectedPeerConfig(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/net/wifi/p2p/WifiP2pConfig;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mSavedRejectedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmServiceDiscoveryInfo(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mServiceDiscoveryInfo:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmServiceTransactionId(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mServiceTransactionId:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSettingsConfigStore(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/WifiSettingsConfigStore;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTemporarilyDisconnectedWifi(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mTemporarilyDisconnectedWifi:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmTetheringManager(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/net/TetheringManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mTetheringManager:Landroid/net/TetheringManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmThisDevice(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/net/wifi/p2p/WifiP2pDevice;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mThisDevice:Landroid/net/wifi/p2p/WifiP2pDevice;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmThreadLocalLog(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/android/util/LocalLog;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mThreadLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmThreshold(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mThreshold:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmUserManager(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/os/UserManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mUserManager:Landroid/os/UserManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVendorElements(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mVendorElements:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseHalLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mVerboseHalLoggingEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiChannel(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiChannel:Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiGlobals(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/WifiGlobals;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/WifiInjector;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pNative;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiNative:Lcom/android/server/wifi/p2p/WifiP2pNative;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiP2pMetrics(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pMetrics;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pMetrics:Lcom/android/server/wifi/p2p/WifiP2pMetrics;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiPermissionsUtil(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/util/WifiPermissionsUtil;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmAutonomousGroup(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mAutonomousGroup:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmDefaultDeviceName(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Ljava/lang/String;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mDefaultDeviceName:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmDetailedState(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Landroid/net/NetworkInfo$DetailedState;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mDetailedState:Landroid/net/NetworkInfo$DetailedState;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmDhcpResultsParcelable(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Lcom/android/wifi/x/android/net/DhcpResultsParcelable;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mDhcpResultsParcelable:Lcom/android/wifi/x/android/net/DhcpResultsParcelable;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmDiscoveryBlocked(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mDiscoveryBlocked:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmDiscoveryPostponed(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mDiscoveryPostponed:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmDiscoveryStarted(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mDiscoveryStarted:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIpClient(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Lcom/android/wifi/x/android/net/ip/IIpClient;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mIpClient:Lcom/android/wifi/x/android/net/ip/IIpClient;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsP2pDisallowedByAdmin(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mIsP2pDisallowedByAdmin:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmJoinExistingGroup(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mJoinExistingGroup:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLastDefaultDeviceNameGeneratingTimeMillis(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;J)V
    .registers 3

    .line 0
    iput-wide p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mLastDefaultDeviceNameGeneratingTimeMillis:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLastP2pState(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mLastP2pState:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmListenStarted(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mListenStarted:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSavedRejectedPeerConfig(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Landroid/net/wifi/p2p/WifiP2pConfig;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mSavedRejectedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmServiceTransactionId(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mServiceTransactionId:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmTemporarilyDisconnectedWifi(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mTemporarilyDisconnectedWifi:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmVerboseHalLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mVerboseHalLoggingEnabled:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmWifiChannel(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiChannel:Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    return-void
.end method

.method static bridge synthetic -$$Nest$mcheckNetworkSettingsOrNetworkStackOrOverrideWifiConfigPermission(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;I)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->checkNetworkSettingsOrNetworkStackOrOverrideWifiConfigPermission(I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mcheckNetworkSettingsOrNetworkStackOrReadWifiCredentialPermission(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;I)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->checkNetworkSettingsOrNetworkStackOrReadWifiCredentialPermission(I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mgetWfdPermission(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;I)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->getWfdPermission(I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mmakeNetworkInfo(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Landroid/net/NetworkInfo;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->makeNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mmakeStaticIpConfigurationFromEapolIpAddressInfo(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Landroid/net/wifi/p2p/WifiP2pGroup$P2pGroupClientEapolIpAddressData;)Landroid/net/StaticIpConfiguration;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->makeStaticIpConfigurationFromEapolIpAddressInfo(Landroid/net/wifi/p2p/WifiP2pGroup$P2pGroupClientEapolIpAddressData;)Landroid/net/StaticIpConfiguration;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$monDeviceConfigurationChanged(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Landroid/net/wifi/p2p/WifiP2pDevice;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->onDeviceConfigurationChanged(Landroid/net/wifi/p2p/WifiP2pDevice;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monDiscoveryStateChanged(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->onDiscoveryStateChanged(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monFrequencyChanged(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Landroid/net/wifi/p2p/WifiP2pInfo;Landroid/net/wifi/p2p/WifiP2pGroup;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->onFrequencyChanged(Landroid/net/wifi/p2p/WifiP2pInfo;Landroid/net/wifi/p2p/WifiP2pGroup;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monGroupCreated(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Landroid/net/wifi/p2p/WifiP2pInfo;Landroid/net/wifi/p2p/WifiP2pGroup;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->onGroupCreated(Landroid/net/wifi/p2p/WifiP2pInfo;Landroid/net/wifi/p2p/WifiP2pGroup;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monGroupCreating(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->onGroupCreating()V

    return-void
.end method

.method static bridge synthetic -$$Nest$monGroupCreationFailed(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->onGroupCreationFailed(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monGroupNegotiationRejectedByUser(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->onGroupNegotiationRejectedByUser()V

    return-void
.end method

.method static bridge synthetic -$$Nest$monGroupRemoved(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->onGroupRemoved()V

    return-void
.end method

.method static bridge synthetic -$$Nest$monListenStateChanged(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->onListenStateChanged(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monP2pStateChanged(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->onP2pStateChanged(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monPeerClientDisconnected(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Landroid/net/wifi/p2p/WifiP2pInfo;Landroid/net/wifi/p2p/WifiP2pGroup;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->onPeerClientDisconnected(Landroid/net/wifi/p2p/WifiP2pInfo;Landroid/net/wifi/p2p/WifiP2pGroup;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monPeerClientJoined(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Landroid/net/wifi/p2p/WifiP2pInfo;Landroid/net/wifi/p2p/WifiP2pGroup;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->onPeerClientJoined(Landroid/net/wifi/p2p/WifiP2pInfo;Landroid/net/wifi/p2p/WifiP2pGroup;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monPeerListChanged(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Landroid/net/wifi/p2p/WifiP2pDeviceList;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->onPeerListChanged(Landroid/net/wifi/p2p/WifiP2pDeviceList;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monPersistentGroupsChanged(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Landroid/net/wifi/p2p/WifiP2pGroupList;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->onPersistentGroupsChanged(Landroid/net/wifi/p2p/WifiP2pGroupList;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartIpClient(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Ljava/lang/String;Landroid/os/Handler;ILandroid/net/wifi/p2p/WifiP2pGroup$P2pGroupClientEapolIpAddressData;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->startIpClient(Ljava/lang/String;Landroid/os/Handler;ILandroid/net/wifi/p2p/WifiP2pGroup$P2pGroupClientEapolIpAddressData;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopIpClient(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->stopIpClient()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateVerboseLoggingEnabled(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->updateVerboseLoggingEnabled()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateWorkSourceByUid(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;IZ)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->updateWorkSourceByUid(IZ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetFORM_GROUP()Ljava/lang/Boolean;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->FORM_GROUP:Ljava/lang/Boolean;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetJOIN_GROUP()Ljava/lang/Boolean;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->JOIN_GROUP:Ljava/lang/Boolean;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetRECEIVER_PERMISSIONS_FOR_BROADCAST()[Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->RECEIVER_PERMISSIONS_FOR_BROADCAST:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetRECEIVER_PERMISSIONS_FOR_BROADCAST_LOCATION_OFF()[Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->RECEIVER_PERMISSIONS_FOR_BROADCAST_LOCATION_OFF:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetRECEIVER_PERMISSIONS_MAINLINE_NETWORK_STACK()[Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->RECEIVER_PERMISSIONS_MAINLINE_NETWORK_STACK:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetRELOAD()Ljava/lang/Boolean;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->RELOAD:Ljava/lang/Boolean;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsDisableP2pTimeoutIndex()I
    .registers 1

    .line 0
    sget v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->sDisableP2pTimeoutIndex:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetsGroupCreatingTimeoutIndex()I
    .registers 1

    .line 0
    sget v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->sGroupCreatingTimeoutIndex:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetsP2pRejectionResumeAfterDelayIndex()I
    .registers 1

    .line 0
    sget v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->sP2pRejectionResumeAfterDelayIndex:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfputsDisableP2pTimeoutIndex(I)V
    .registers 1

    .line 0
    sput p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->sDisableP2pTimeoutIndex:I

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsGroupCreatingTimeoutIndex(I)V
    .registers 1

    .line 0
    sput p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->sGroupCreatingTimeoutIndex:I

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsP2pRejectionResumeAfterDelayIndex(I)V
    .registers 1

    .line 0
    sput p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->sP2pRejectionResumeAfterDelayIndex:I

    return-void
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 261
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sput-object v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->JOIN_GROUP:Ljava/lang/Boolean;

    .line 262
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    sput-object v1, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->FORM_GROUP:Ljava/lang/Boolean;

    .line 264
    sput-object v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->RELOAD:Ljava/lang/Boolean;

    .line 265
    sput-object v1, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->NO_RELOAD:Ljava/lang/Boolean;

    .line 267
    const-string v0, "android.permission.ACCESS_FINE_LOCATION"

    const-string v1, "android.permission.ACCESS_WIFI_STATE"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->RECEIVER_PERMISSIONS_FOR_BROADCAST:[Ljava/lang/String;

    .line 272
    const-string v2, "android.permission.NETWORK_SETTINGS"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->RECEIVER_PERMISSIONS_FOR_BROADCAST_LOCATION_OFF:[Ljava/lang/String;

    .line 278
    const-string v0, "android.permission.MAINLINE_NETWORK_STACK"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->RECEIVER_PERMISSIONS_MAINLINE_NETWORK_STACK:[Ljava/lang/String;

    const/4 v0, 0x0

    .line 289
    sput v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->sGroupCreatingTimeoutIndex:I

    .line 292
    sput v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->sDisableP2pTimeoutIndex:I

    .line 295
    sput v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->sP2pRejectionResumeAfterDelayIndex:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/wifi/WifiInjector;)V
    .registers 8

    .line 755
    invoke-direct {p0}, Landroid/net/wifi/p2p/IWifiP2pManager$Stub;-><init>()V

    const/4 v0, 0x0

    .line 206
    iput-boolean v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mVerboseLoggingEnabled:Z

    .line 207
    iput-boolean v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mVerboseHalLoggingEnabled:Z

    .line 238
    iput v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mIpClientStartIndex:I

    .line 242
    new-instance v1, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    invoke-direct {v1}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mReplyChannel:Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    const/4 v1, 0x0

    .line 255
    iput-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mTetheringManager:Landroid/net/TetheringManager;

    .line 379
    new-instance v2, Landroid/net/wifi/p2p/WifiP2pDevice;

    invoke-direct {v2}, Landroid/net/wifi/p2p/WifiP2pDevice;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mThisDevice:Landroid/net/wifi/p2p/WifiP2pDevice;

    .line 383
    iput-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mDefaultDeviceName:Ljava/lang/String;

    const-wide/16 v2, 0x0

    .line 384
    iput-wide v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mLastDefaultDeviceNameGeneratingTimeMillis:J

    .line 406
    iput-boolean v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mDiscoveryPostponed:Z

    .line 412
    iput-boolean v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mIsP2pDisallowedByAdmin:Z

    .line 415
    iput-boolean v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mLastP2pState:Z

    .line 419
    iput-boolean v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mTemporarilyDisconnectedWifi:Z

    .line 422
    iput v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mServiceTransactionId:I

    .line 425
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mClientInfoList:Ljava/util/HashMap;

    .line 428
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mClientChannelList:Ljava/util/Map;

    .line 431
    new-instance v2, Lcom/android/server/wifi/p2p/ExternalApproverManager;

    invoke-direct {v2}, Lcom/android/server/wifi/p2p/ExternalApproverManager;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mExternalApproverManager:Lcom/android/server/wifi/p2p/ExternalApproverManager;

    .line 434
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mClientAttributionSource:Ljava/util/Map;

    .line 437
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mVendorElements:Ljava/util/Map;

    .line 441
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mPeerAuthorizingTimestamp:Ljava/util/Map;

    .line 454
    iput-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mSavedRejectedPeerConfig:Landroid/net/wifi/p2p/WifiP2pConfig;

    .line 474
    new-instance v1, Landroid/os/RemoteCallbackList;

    invoke-direct {v1}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pListeners:Landroid/os/RemoteCallbackList;

    .line 594
    new-instance v1, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;

    invoke-direct {v1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mServiceDiscoveryInfo:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;

    .line 735
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mLock:Ljava/lang/Object;

    .line 736
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mDeathDataByBinder:Ljava/util/Map;

    .line 737
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mActiveClients:Ljava/util/Map;

    .line 740
    sget-object v1, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    invoke-virtual {v1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mCurrentUserId:I

    .line 756
    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mContext:Landroid/content/Context;

    .line 757
    iput-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 758
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getWifiPermissionsUtil()Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 759
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getFrameworkFacade()Lcom/android/server/wifi/FrameworkFacade;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    .line 760
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getSettingsConfigStore()Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    .line 761
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getWifiP2pMetrics()Lcom/android/server/wifi/p2p/WifiP2pMetrics;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pMetrics:Lcom/android/server/wifi/p2p/WifiP2pMetrics;

    .line 762
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getCoexManager()Lcom/android/server/wifi/coex/CoexManager;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mCoexManager:Lcom/android/server/wifi/coex/CoexManager;

    .line 763
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getWifiGlobals()Lcom/android/server/wifi/WifiGlobals;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 764
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getBuildProperties()Lcom/android/server/wifi/BuildProperties;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mBuildProperties:Lcom/android/server/wifi/BuildProperties;

    .line 765
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getUserManager()Landroid/os/UserManager;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mUserManager:Landroid/os/UserManager;

    .line 766
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getInterfaceConflictManager()Lcom/android/server/wifi/InterfaceConflictManager;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mInterfaceConflictManager:Lcom/android/server/wifi/InterfaceConflictManager;

    .line 767
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getClock()Lcom/android/server/wifi/Clock;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mClock:Lcom/android/server/wifi/Clock;

    .line 768
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getWifiHandlerLocalLog()Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mThreadLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    .line 769
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f050021

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mThreshold:I

    .line 772
    sget-object v1, Landroid/net/NetworkInfo$DetailedState;->IDLE:Landroid/net/NetworkInfo$DetailedState;

    iput-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mDetailedState:Landroid/net/NetworkInfo$DetailedState;

    .line 774
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const-string v1, "android.hardware.wifi.direct"

    invoke-virtual {p1, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mP2pSupported:Z

    .line 776
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getWifiHandlerThread()Landroid/os/HandlerThread;

    move-result-object v1

    .line 777
    new-instance v2, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientHandler;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v3

    const-string v4, "WifiP2pService"

    invoke-direct {v2, p0, v4, v3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientHandler;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Ljava/lang/String;Landroid/os/Looper;)V

    iput-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mClientHandler:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientHandler;

    .line 778
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getWifiP2pNative()Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiNative:Lcom/android/server/wifi/p2p/WifiP2pNative;

    .line 779
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getLastCallerInfoManager()Lcom/android/server/wifi/util/LastCallerInfoManager;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mLastCallerInfoManager:Lcom/android/server/wifi/util/LastCallerInfoManager;

    .line 780
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getHalDeviceManager()Lcom/android/server/wifi/HalDeviceManager;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    .line 781
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getDeviceConfigFacade()Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/server/wifi/DeviceConfigFacade;->getFeatureFlags()Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    .line 782
    new-instance p2, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {p2, p0, v4, v1, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Ljava/lang/String;Landroid/os/Looper;Z)V

    iput-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mP2pStateMachine:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;

    .line 783
    invoke-virtual {p2, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->setDbg(Z)V

    .line 784
    invoke-virtual {p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->start()V

    return-void
.end method

.method private varargs checkAnyPermissionOf([Ljava/lang/String;)Z
    .registers 7

    .line 841
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v2, v0, :cond_14

    aget-object v3, p1, v2

    .line 842
    iget-object v4, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v4, v3}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_11

    const/4 p0, 0x1

    return p0

    :cond_11
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_14
    return v1
.end method

.method private checkNetworkSettingsOrNetworkStackOrOverrideWifiConfigPermission(I)Z
    .registers 3

    .line 9041
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result v0

    if-nez v0, :cond_1b

    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 9042
    invoke-virtual {v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkStackPermission(I)Z

    move-result v0

    if-nez v0, :cond_1b

    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 9043
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkConfigOverridePermission(I)Z

    move-result p0

    if-eqz p0, :cond_19

    goto :goto_1b

    :cond_19
    const/4 p0, 0x0

    return p0

    :cond_1b
    :goto_1b
    const/4 p0, 0x1

    return p0
.end method

.method private checkNetworkSettingsOrNetworkStackOrReadWifiCredentialPermission(I)Z
    .registers 3

    .line 9056
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result v0

    if-nez v0, :cond_1b

    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 9057
    invoke-virtual {v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkStackPermission(I)Z

    move-result v0

    if-nez v0, :cond_1b

    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 9058
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkReadWifiCredentialPermission(I)Z

    move-result p0

    if-eqz p0, :cond_19

    goto :goto_1b

    :cond_19
    const/4 p0, 0x0

    return p0

    :cond_1b
    :goto_1b
    const/4 p0, 0x1

    return p0
.end method

.method private enforceAccessPermission()V
    .registers 3

    .line 831
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mContext:Landroid/content/Context;

    const-string v0, "android.permission.ACCESS_WIFI_STATE"

    const-string v1, "WifiP2pService"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private varargs enforceAnyPermissionOf([Ljava/lang/String;)V
    .registers 4

    .line 851
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->checkAnyPermissionOf([Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_7

    return-void

    .line 852
    :cond_7
    new-instance p0, Ljava/lang/SecurityException;

    const-string v0, ", "

    .line 853
    invoke-static {v0, p1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 852
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Requires one of the following permissions: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 853
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private enforceChangePermission()V
    .registers 3

    .line 836
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mContext:Landroid/content/Context;

    const-string v0, "android.permission.CHANGE_WIFI_STATE"

    const-string v1, "WifiP2pService"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private enforceNetworkStackOrLocationHardwarePermission()V
    .registers 4

    .line 858
    const-string v0, "android.permission.NETWORK_STACK"

    const-string v1, "android.permission.MAINLINE_NETWORK_STACK"

    const-string v2, "android.permission.LOCATION_HARDWARE"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->enforceAnyPermissionOf([Ljava/lang/String;)V

    return-void
.end method

.method private getWfdPermission(I)Z
    .registers 3

    .line 1381
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getWifiPermissionsWrapper()Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    move-result-object p0

    .line 1382
    const-string v0, "android.permission.CONFIGURE_WIFI_DISPLAY"

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getUidPermission(Ljava/lang/String;I)I

    move-result p0

    const/4 p1, -0x1

    if-eq p0, p1, :cond_11

    const/4 p0, 0x1

    return p0

    :cond_11
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$getMessenger$2(Landroid/os/IBinder;)V
    .registers 4

    .line 1069
    iget-boolean v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_17

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "binderDied: binder="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiP2pService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1070
    :cond_17
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->close(Landroid/os/IBinder;)V

    return-void
.end method

.method private synthetic lambda$onUserSwitching$1(I)V
    .registers 4

    .line 793
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "User switching to "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiP2pService"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 794
    iput p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mCurrentUserId:I

    return-void
.end method

.method private makeNetworkInfo()Landroid/net/NetworkInfo;
    .registers 6

    .line 706
    new-instance v0, Landroid/net/NetworkInfo;

    const-string v1, "WIFI_P2P"

    const-string v2, ""

    const/16 v3, 0xd

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Landroid/net/NetworkInfo;-><init>(IILjava/lang/String;Ljava/lang/String;)V

    .line 708
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mDetailedState:Landroid/net/NetworkInfo$DetailedState;

    sget-object v1, Landroid/net/NetworkInfo$DetailedState;->IDLE:Landroid/net/NetworkInfo$DetailedState;

    if-eq p0, v1, :cond_16

    const/4 v1, 0x0

    .line 709
    invoke-virtual {v0, p0, v1, v1}, Landroid/net/NetworkInfo;->setDetailedState(Landroid/net/NetworkInfo$DetailedState;Ljava/lang/String;Ljava/lang/String;)V

    :cond_16
    return-object v0
.end method

.method private makeStaticIpConfigurationFromEapolIpAddressInfo(Landroid/net/wifi/p2p/WifiP2pGroup$P2pGroupClientEapolIpAddressData;)Landroid/net/StaticIpConfiguration;
    .registers 8

    .line 891
    const-string v0, "WifiP2pService"

    const-string v1, "IP Addresses obtained via EAPOL H/S - CLIENT: "

    :try_start_4
    iget-object v2, p1, Landroid/net/wifi/p2p/WifiP2pGroup$P2pGroupClientEapolIpAddressData;->mIpAddressGo:Ljava/net/Inet4Address;

    .line 892
    iget-object v3, p1, Landroid/net/wifi/p2p/WifiP2pGroup$P2pGroupClientEapolIpAddressData;->mIpAddressClient:Ljava/net/Inet4Address;

    .line 893
    iget-object p1, p1, Landroid/net/wifi/p2p/WifiP2pGroup$P2pGroupClientEapolIpAddressData;->mIpAddressMask:Ljava/net/Inet4Address;

    .line 894
    new-instance v4, Landroid/net/LinkAddress;

    .line 895
    invoke-static {p1}, Lcom/android/wifi/x/com/android/net/module/util/Inet4AddressUtils;->netmaskToPrefixLength(Ljava/net/Inet4Address;)I

    move-result v5

    invoke-direct {v4, v3, v5}, Landroid/net/LinkAddress;-><init>(Ljava/net/InetAddress;I)V

    .line 897
    new-instance v5, Landroid/net/StaticIpConfiguration$Builder;

    invoke-direct {v5}, Landroid/net/StaticIpConfiguration$Builder;-><init>()V

    .line 898
    invoke-virtual {v5, v4}, Landroid/net/StaticIpConfiguration$Builder;->setIpAddress(Landroid/net/LinkAddress;)Landroid/net/StaticIpConfiguration$Builder;

    move-result-object v4

    .line 899
    invoke-virtual {v4, v2}, Landroid/net/StaticIpConfiguration$Builder;->setGateway(Ljava/net/InetAddress;)Landroid/net/StaticIpConfiguration$Builder;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/StaticIpConfiguration$Builder;->build()Landroid/net/StaticIpConfiguration;

    move-result-object v4

    .line 900
    iget-boolean p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_56

    .line 901
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 902
    invoke-virtual {v3}, Ljava/net/Inet4Address;->getHostAddress()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", GO: "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 903
    invoke-virtual {v2}, Ljava/net/Inet4Address;->getHostAddress()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " MASK: "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 904
    invoke-virtual {p1}, Ljava/net/Inet4Address;->getHostAddress()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 901
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_53} :catch_54

    return-object v4

    :catch_54
    move-exception p0

    goto :goto_57

    :cond_56
    return-object v4

    .line 908
    :goto_57
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Failed to build EAPOL static IP configuration: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private onDeviceConfigurationChanged(Landroid/net/wifi/p2p/WifiP2pDevice;)V
    .registers 7

    .line 1248
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    .line 1256
    :goto_7
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pListeners:Landroid/os/RemoteCallbackList;

    if-ge v1, v0, :cond_2c

    .line 1251
    :try_start_b
    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/p2p/IWifiP2pListener;

    invoke-interface {v2, p1}, Landroid/net/wifi/p2p/IWifiP2pListener;->onDeviceConfigurationChanged(Landroid/net/wifi/p2p/WifiP2pDevice;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_14} :catch_15

    goto :goto_29

    :catch_15
    move-exception v2

    .line 1253
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failure calling onDeviceConfigurationChanged"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiP2pService"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_29
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 1256
    :cond_2c
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method private onDiscoveryStateChanged(I)V
    .registers 7

    .line 1224
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    .line 1232
    :goto_7
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pListeners:Landroid/os/RemoteCallbackList;

    if-ge v1, v0, :cond_2c

    .line 1227
    :try_start_b
    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/p2p/IWifiP2pListener;

    invoke-interface {v2, p1}, Landroid/net/wifi/p2p/IWifiP2pListener;->onDiscoveryStateChanged(I)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_14} :catch_15

    goto :goto_29

    :catch_15
    move-exception v2

    .line 1229
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failure calling onDiscoveryStateChanged"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiP2pService"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_29
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 1232
    :cond_2c
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method private onFrequencyChanged(Landroid/net/wifi/p2p/WifiP2pInfo;Landroid/net/wifi/p2p/WifiP2pGroup;)V
    .registers 8

    .line 1357
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    .line 1365
    :goto_7
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pListeners:Landroid/os/RemoteCallbackList;

    if-ge v1, v0, :cond_2c

    .line 1360
    :try_start_b
    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/p2p/IWifiP2pListener;

    invoke-interface {v2, p1, p2}, Landroid/net/wifi/p2p/IWifiP2pListener;->onFrequencyChanged(Landroid/net/wifi/p2p/WifiP2pInfo;Landroid/net/wifi/p2p/WifiP2pGroup;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_14} :catch_15

    goto :goto_29

    :catch_15
    move-exception v2

    .line 1362
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failure calling onFrequencyChanged"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiP2pService"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_29
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 1365
    :cond_2c
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method private onGroupCreated(Landroid/net/wifi/p2p/WifiP2pInfo;Landroid/net/wifi/p2p/WifiP2pGroup;)V
    .registers 8

    .line 1320
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    .line 1328
    :goto_7
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pListeners:Landroid/os/RemoteCallbackList;

    if-ge v1, v0, :cond_2c

    .line 1323
    :try_start_b
    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/p2p/IWifiP2pListener;

    invoke-interface {v2, p1, p2}, Landroid/net/wifi/p2p/IWifiP2pListener;->onGroupCreated(Landroid/net/wifi/p2p/WifiP2pInfo;Landroid/net/wifi/p2p/WifiP2pGroup;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_14} :catch_15

    goto :goto_29

    :catch_15
    move-exception v2

    .line 1325
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failure calling onGroupCreated"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiP2pService"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_29
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 1328
    :cond_2c
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method private onGroupCreating()V
    .registers 6

    .line 1284
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    .line 1292
    :goto_7
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pListeners:Landroid/os/RemoteCallbackList;

    if-ge v1, v0, :cond_2c

    .line 1287
    :try_start_b
    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/p2p/IWifiP2pListener;

    invoke-interface {v2}, Landroid/net/wifi/p2p/IWifiP2pListener;->onGroupCreating()V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_14} :catch_15

    goto :goto_29

    :catch_15
    move-exception v2

    .line 1289
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failure calling onGroupCreating"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiP2pService"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_29
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 1292
    :cond_2c
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method private onGroupCreationFailed(I)V
    .registers 7

    .line 1308
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    .line 1316
    :goto_7
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pListeners:Landroid/os/RemoteCallbackList;

    if-ge v1, v0, :cond_2c

    .line 1311
    :try_start_b
    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/p2p/IWifiP2pListener;

    invoke-interface {v2, p1}, Landroid/net/wifi/p2p/IWifiP2pListener;->onGroupCreationFailed(I)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_14} :catch_15

    goto :goto_29

    :catch_15
    move-exception v2

    .line 1313
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failure calling onGroupCreationFailed"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiP2pService"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_29
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 1316
    :cond_2c
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method private onGroupNegotiationRejectedByUser()V
    .registers 6

    .line 1296
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    .line 1304
    :goto_7
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pListeners:Landroid/os/RemoteCallbackList;

    if-ge v1, v0, :cond_2c

    .line 1299
    :try_start_b
    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/p2p/IWifiP2pListener;

    invoke-interface {v2}, Landroid/net/wifi/p2p/IWifiP2pListener;->onGroupNegotiationRejectedByUser()V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_14} :catch_15

    goto :goto_29

    :catch_15
    move-exception v2

    .line 1301
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failure calling onGroupNegotiationRejectedByUser"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiP2pService"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_29
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 1304
    :cond_2c
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method private onGroupRemoved()V
    .registers 6

    .line 1369
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    .line 1377
    :goto_7
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pListeners:Landroid/os/RemoteCallbackList;

    if-ge v1, v0, :cond_2c

    .line 1372
    :try_start_b
    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/p2p/IWifiP2pListener;

    invoke-interface {v2}, Landroid/net/wifi/p2p/IWifiP2pListener;->onGroupRemoved()V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_14} :catch_15

    goto :goto_29

    :catch_15
    move-exception v2

    .line 1374
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failure calling onGroupRemoved"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiP2pService"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_29
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 1377
    :cond_2c
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method private onListenStateChanged(I)V
    .registers 7

    .line 1236
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    .line 1244
    :goto_7
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pListeners:Landroid/os/RemoteCallbackList;

    if-ge v1, v0, :cond_2c

    .line 1239
    :try_start_b
    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/p2p/IWifiP2pListener;

    invoke-interface {v2, p1}, Landroid/net/wifi/p2p/IWifiP2pListener;->onListenStateChanged(I)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_14} :catch_15

    goto :goto_29

    :catch_15
    move-exception v2

    .line 1241
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failure calling onListenStateChanged"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiP2pService"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_29
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 1244
    :cond_2c
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method private onP2pStateChanged(I)V
    .registers 7

    .line 1212
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    .line 1220
    :goto_7
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pListeners:Landroid/os/RemoteCallbackList;

    if-ge v1, v0, :cond_2c

    .line 1215
    :try_start_b
    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/p2p/IWifiP2pListener;

    invoke-interface {v2, p1}, Landroid/net/wifi/p2p/IWifiP2pListener;->onP2pStateChanged(I)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_14} :catch_15

    goto :goto_29

    :catch_15
    move-exception v2

    .line 1217
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failure calling onP2pStateChanged"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiP2pService"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_29
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 1220
    :cond_2c
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method private onPeerClientDisconnected(Landroid/net/wifi/p2p/WifiP2pInfo;Landroid/net/wifi/p2p/WifiP2pGroup;)V
    .registers 8

    .line 1344
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    .line 1353
    :goto_7
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pListeners:Landroid/os/RemoteCallbackList;

    if-ge v1, v0, :cond_2c

    .line 1347
    :try_start_b
    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/p2p/IWifiP2pListener;

    invoke-interface {v2, p1, p2}, Landroid/net/wifi/p2p/IWifiP2pListener;->onPeerClientDisconnected(Landroid/net/wifi/p2p/WifiP2pInfo;Landroid/net/wifi/p2p/WifiP2pGroup;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_14} :catch_15

    goto :goto_29

    :catch_15
    move-exception v2

    .line 1350
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failure calling onPeerClientDisconnected"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiP2pService"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_29
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 1353
    :cond_2c
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method private onPeerClientJoined(Landroid/net/wifi/p2p/WifiP2pInfo;Landroid/net/wifi/p2p/WifiP2pGroup;)V
    .registers 8

    .line 1332
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    .line 1340
    :goto_7
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pListeners:Landroid/os/RemoteCallbackList;

    if-ge v1, v0, :cond_2c

    .line 1335
    :try_start_b
    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/p2p/IWifiP2pListener;

    invoke-interface {v2, p1, p2}, Landroid/net/wifi/p2p/IWifiP2pListener;->onPeerClientJoined(Landroid/net/wifi/p2p/WifiP2pInfo;Landroid/net/wifi/p2p/WifiP2pGroup;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_14} :catch_15

    goto :goto_29

    :catch_15
    move-exception v2

    .line 1337
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failure calling onPeerClientJoined"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiP2pService"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_29
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 1340
    :cond_2c
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method private onPeerListChanged(Landroid/net/wifi/p2p/WifiP2pDeviceList;)V
    .registers 7

    .line 1260
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    .line 1268
    :goto_7
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pListeners:Landroid/os/RemoteCallbackList;

    if-ge v1, v0, :cond_2c

    .line 1263
    :try_start_b
    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/p2p/IWifiP2pListener;

    invoke-interface {v2, p1}, Landroid/net/wifi/p2p/IWifiP2pListener;->onPeerListChanged(Landroid/net/wifi/p2p/WifiP2pDeviceList;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_14} :catch_15

    goto :goto_29

    :catch_15
    move-exception v2

    .line 1265
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failure calling onPeerListChanged"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiP2pService"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_29
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 1268
    :cond_2c
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method private onPersistentGroupsChanged(Landroid/net/wifi/p2p/WifiP2pGroupList;)V
    .registers 7

    .line 1272
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    .line 1280
    :goto_7
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pListeners:Landroid/os/RemoteCallbackList;

    if-ge v1, v0, :cond_2c

    .line 1275
    :try_start_b
    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/p2p/IWifiP2pListener;

    invoke-interface {v2, p1}, Landroid/net/wifi/p2p/IWifiP2pListener;->onPersistentGroupsChanged(Landroid/net/wifi/p2p/WifiP2pGroupList;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_14} :catch_15

    goto :goto_29

    :catch_15
    move-exception v2

    .line 1277
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failure calling onPersistentGroupsChanged"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiP2pService"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_29
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 1280
    :cond_2c
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method private startIpClient(Ljava/lang/String;Landroid/os/Handler;ILandroid/net/wifi/p2p/WifiP2pGroup$P2pGroupClientEapolIpAddressData;)V
    .registers 13

    .line 881
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->stopIpClient()V

    .line 882
    iget v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mIpClientStartIndex:I

    add-int/lit8 v3, v0, 0x1

    iput v3, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mIpClientStartIndex:I

    .line 883
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl;

    const/4 v7, 0x0

    move-object v2, p0

    move-object v4, p2

    move v5, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v7}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;ILandroid/os/Handler;ILandroid/net/wifi/p2p/WifiP2pGroup$P2pGroupClientEapolIpAddressData;Lcom/android/server/wifi/p2p/WifiP2pServiceImpl-IA;)V

    invoke-static {v0, p1, v1}, Lcom/android/wifi/x/android/net/ip/IpClientUtil;->makeIpClient(Landroid/content/Context;Ljava/lang/String;Lcom/android/wifi/x/android/net/ip/IpClientCallbacks;)V

    return-void
.end method

.method private stopIpClient()V
    .registers 3

    .line 866
    iget v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mIpClientStartIndex:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mIpClientStartIndex:I

    .line 867
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mIpClient:Lcom/android/wifi/x/android/net/ip/IIpClient;

    const/4 v1, 0x0

    if-eqz v0, :cond_15

    .line 869
    :try_start_b
    invoke-interface {v0}, Lcom/android/wifi/x/android/net/ip/IIpClient;->shutdown()V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_e} :catch_f

    goto :goto_13

    :catch_f
    move-exception v0

    .line 871
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 873
    :goto_13
    iput-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mIpClient:Lcom/android/wifi/x/android/net/ip/IIpClient;

    .line 875
    :cond_15
    iput-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mDhcpResultsParcelable:Lcom/android/wifi/x/android/net/DhcpResultsParcelable;

    return-void
.end method

.method private updateVerboseLoggingEnabled()V
    .registers 4

    .line 824
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f05008a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    .line 826
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mBuildProperties:Lcom/android/server/wifi/BuildProperties;

    invoke-virtual {v1, v0, v2}, Lcom/android/server/wifi/FrameworkFacade;->isVerboseLoggingAlwaysOn(ILcom/android/server/wifi/BuildProperties;)Z

    move-result v0

    if-nez v0, :cond_1e

    iget-boolean v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mVerboseHalLoggingEnabled:Z

    if-eqz v0, :cond_1c

    goto :goto_1e

    :cond_1c
    const/4 v0, 0x0

    goto :goto_1f

    :cond_1e
    :goto_1e
    const/4 v0, 0x1

    :goto_1f
    iput-boolean v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method private updateWorkSourceByUid(IZ)V
    .registers 6

    const/4 v0, -0x1

    if-ne p1, v0, :cond_5

    goto/16 :goto_81

    .line 570
    :cond_5
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mActiveClients:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-ne p2, v0, :cond_12

    goto :goto_81

    .line 571
    :cond_12
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Update WorkSource UID="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " active="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiP2pService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p2, :cond_38

    .line 573
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mActiveClients:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 575
    :cond_38
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mDeathDataByBinder:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v2, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$$ExternalSyntheticLambda2;

    invoke-direct {v2, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$$ExternalSyntheticLambda2;-><init>(I)V

    .line 576
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 577
    invoke-interface {v0}, Ljava/util/stream/Stream;->findAny()Ljava/util/Optional;

    move-result-object v0

    const/4 v2, 0x0

    .line 578
    invoke-virtual {v0, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;

    if-eqz p2, :cond_6c

    if-nez v0, :cond_6c

    .line 580
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "No WorkSource for UID "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_6c
    if-eqz v0, :cond_79

    .line 585
    iget-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mActiveClients:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object v0, v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;->mWorkSource:Landroid/os/WorkSource;

    invoke-interface {p2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 589
    :cond_79
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mP2pStateMachine:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;

    invoke-virtual {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isP2pDisabled()Z

    move-result p1

    if-eqz p1, :cond_82

    :goto_81
    return-void

    .line 590
    :cond_82
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mP2pStateMachine:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;

    const p1, 0x23010

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    return-void
.end method


# virtual methods
.method public checkConfigureWifiDisplayPermission()V
    .registers 4

    .line 1164
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->getWfdPermission(I)Z

    move-result p0

    if-eqz p0, :cond_b

    return-void

    .line 1165
    :cond_b
    new-instance p0, Ljava/lang/SecurityException;

    .line 1166
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 1165
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Wifi Display Permission denied for uid = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1166
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public close(Landroid/os/IBinder;)V
    .registers 8

    .line 1107
    const-string v0, "close: Failed sending clean-up commands: e="

    const-string v1, "close binder:"

    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->enforceAccessPermission()V

    .line 1108
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->enforceChangePermission()V

    .line 1111
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1112
    :try_start_d
    const-string v3, "WifiP2pService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " from mDeathDataByBinder:"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mDeathDataByBinder:Ljava/util/Map;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1113
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mDeathDataByBinder:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;

    if-nez v1, :cond_3e

    .line 1115
    const-string p0, "WifiP2pService"

    const-string p1, "close(): no death recipient for binder"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1116
    monitor-exit v2

    return-void

    :catchall_3b
    move-exception p0

    goto/16 :goto_b6

    .line 1119
    :cond_3e
    iget-object v3, v1, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;->mDeathRecipient:Landroid/os/IBinder$DeathRecipient;

    const/4 v4, 0x0

    invoke-interface {p1, v3, v4}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 1120
    iget-object v3, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mDeathDataByBinder:Ljava/util/Map;

    invoke-interface {v3, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1121
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    invoke-direct {p0, v3, v4}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->updateWorkSourceByUid(IZ)V

    .line 1122
    iget-object v3, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mP2pStateMachine:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;

    const v5, 0x23012

    invoke-virtual {v3, v5, v4, v4, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 1124
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v3

    if-eqz v3, :cond_71

    .line 1125
    iget-object v3, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mClientAttributionSource:Ljava/util/Map;

    invoke-interface {v3, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/AttributionSource;

    if-eqz p1, :cond_71

    .line 1127
    iget-object v3, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mVendorElements:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v3, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1133
    :cond_71
    iget-object p1, v1, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;->mMessenger:Landroid/os/Messenger;

    if-eqz p1, :cond_b4

    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mDeathDataByBinder:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1
    :try_end_7b
    .catchall {:try_start_d .. :try_end_7b} :catchall_3b

    if-eqz p1, :cond_b4

    .line 1135
    :try_start_7d
    iget-object p1, v1, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;->mMessenger:Landroid/os/Messenger;

    iget-object v3, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mClientHandler:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientHandler;

    const v4, 0x22004

    .line 1136
    invoke-virtual {v3, v4}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    .line 1135
    invoke-virtual {p1, v3}, Landroid/os/Messenger;->send(Landroid/os/Message;)V

    .line 1137
    iget-object p1, v1, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;->mMessenger:Landroid/os/Messenger;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mClientHandler:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientHandler;

    const v3, 0x22010

    invoke-virtual {v1, v3}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_99
    .catch Landroid/os/RemoteException; {:try_start_7d .. :try_end_99} :catch_9a
    .catchall {:try_start_7d .. :try_end_99} :catchall_3b

    goto :goto_ac

    :catch_9a
    move-exception p1

    .line 1139
    :try_start_9b
    const-string v1, "WifiP2pService"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1141
    :goto_ac
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mP2pStateMachine:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;

    const p1, 0x23011

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    .line 1143
    :cond_b4
    monitor-exit v2

    return-void

    :goto_b6
    monitor-exit v2
    :try_end_b7
    .catchall {:try_start_9b .. :try_end_b7} :catchall_3b

    throw p0
.end method

.method public connectivityServiceReady()V
    .registers 2

    .line 802
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->makeNetdWrapper()Lcom/android/server/wifi/util/NetdWrapper;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mNetdWrapper:Lcom/android/server/wifi/util/NetdWrapper;

    return-void
.end method

.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 1389
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.DUMP"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_2c

    .line 1391
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Permission Denial: can\'t dump WifiP2pService from from pid="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1392
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", uid="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1393
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1391
    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 1396
    :cond_2c
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mP2pStateMachine:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 1397
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pMetrics:Lcom/android/server/wifi/p2p/WifiP2pMetrics;

    invoke-virtual {v0, p2}, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->dump(Ljava/io/PrintWriter;)V

    .line 1398
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mAutonomousGroup "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mAutonomousGroup:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1399
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mJoinExistingGroup "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mJoinExistingGroup:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1400
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mDiscoveryStarted "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mDiscoveryStarted:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1401
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mListenStarted "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mListenStarted:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1402
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mDetailedState "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mDetailedState:Landroid/net/NetworkInfo$DetailedState;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1403
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mTemporarilyDisconnectedWifi "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mTemporarilyDisconnectedWifi:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1404
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ServiceDiscoveryInfo "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mServiceDiscoveryInfo:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1405
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mDeathDataByBinder "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mDeathDataByBinder:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1406
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mClientInfoList "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mClientInfoList:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1407
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mActiveClients "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mActiveClients:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1408
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mPeerAuthorizingTimestamp"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mPeerAuthorizingTimestamp:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1409
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 1411
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mIpClient:Lcom/android/wifi/x/android/net/ip/IIpClient;

    if-eqz p0, :cond_11a

    .line 1413
    const-string v0, "mIpClient:"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1414
    invoke-static {p0, p1, p2, p3}, Lcom/android/wifi/x/android/net/ip/IpClientUtil;->dumpIpClient(Lcom/android/wifi/x/android/net/ip/IIpClient;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    :cond_11a
    return-void
.end method

.method public getMessenger(Landroid/os/IBinder;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Messenger;
    .registers 12

    .line 1009
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->enforceAccessPermission()V

    .line 1010
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->enforceChangePermission()V

    .line 1012
    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->getMockableCallingUid()I

    move-result v1

    .line 1018
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_64

    invoke-static {v1}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v0

    const/16 v2, 0x3e8

    if-ne v0, v2, :cond_64

    if-eqz p3, :cond_5e

    .line 1022
    const-string v0, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    invoke-virtual {p3, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/content/AttributionSource;

    if-eqz v0, :cond_58

    .line 1029
    invoke-virtual {v0}, Landroid/content/AttributionSource;->checkCallingUid()Z

    move-result v2

    if-eqz v2, :cond_52

    .line 1036
    invoke-virtual {v0}, Landroid/content/AttributionSource;->getNext()Landroid/content/AttributionSource;

    move-result-object v2

    if-eqz v2, :cond_64

    move-object v2, v0

    .line 1040
    :cond_31
    iget-object v3, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v3}, Landroid/content/AttributionSource;->isTrusted(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_4b

    .line 1044
    invoke-virtual {v0}, Landroid/content/AttributionSource;->getNext()Landroid/content/AttributionSource;

    move-result-object v0

    if-eqz v0, :cond_40

    move-object v2, v0

    :cond_40
    if-nez v0, :cond_31

    .line 1049
    invoke-virtual {v2}, Landroid/content/AttributionSource;->getUid()I

    move-result v0

    .line 1050
    invoke-virtual {v2}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v2

    goto :goto_66

    .line 1041
    :cond_4b
    const-string p0, "WifiP2pManager getMessenger invalid (isTrusted fails) attribution source="

    invoke-static {p0, v0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline3;->m(Ljava/lang/String;Ljava/lang/Object;)V

    :goto_50
    const/4 p0, 0x0

    return-object p0

    .line 1030
    :cond_52
    const-string p0, "WifiP2pManager getMessenger invalid (checkCallingUid fails) attribution source="

    invoke-static {p0, v0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline3;->m(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_50

    .line 1025
    :cond_58
    const-string p0, "WifiP2pManager getMessenger attributionSource is null"

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline4;->m(Ljava/lang/String;)V

    goto :goto_50

    .line 1020
    :cond_5e
    const-string p0, "extras bundle is null"

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline4;->m(Ljava/lang/String;)V

    goto :goto_50

    :cond_64
    move-object v2, p2

    move v0, v1

    .line 1056
    :goto_66
    iget-object v3, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v3, p2, v1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isSystem(Ljava/lang/String;I)Z

    move-result p2

    const/4 v3, 0x0

    if-eqz p2, :cond_77

    .line 1057
    const-string p2, "android.net.wifi.p2p.EXTRA_PARAM_KEY_DISPLAY_ID"

    invoke-virtual {p3, p2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p2

    move v5, p2

    goto :goto_78

    :cond_77
    move v5, v3

    .line 1061
    :goto_78
    iget-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter p2

    move p3, v3

    .line 1062
    :try_start_7c
    new-instance v3, Landroid/os/Messenger;

    iget-object v4, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mClientHandler:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientHandler;

    invoke-direct {v3, v4}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    .line 1063
    iget-boolean v4, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mVerboseLoggingEnabled:Z

    if-eqz v4, :cond_b1

    .line 1064
    const-string v4, "WifiP2pService"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getMessenger: uid="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/net/wifi/p2p/IWifiP2pManager$Stub;->getCallingUid()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", binder="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, ", messenger="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b1
    move-object v4, v2

    goto :goto_b6

    :catchall_b3
    move-exception v0

    move-object p0, v0

    goto :goto_f2

    .line 1068
    :goto_b6
    new-instance v2, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Landroid/os/IBinder;)V

    if-eqz v4, :cond_c4

    .line 1074
    new-instance v6, Landroid/os/WorkSource;

    invoke-direct {v6, v0, v4}, Landroid/os/WorkSource;-><init>(ILjava/lang/String;)V

    :goto_c2
    move-object v4, v6

    goto :goto_ca

    .line 1075
    :cond_c4
    new-instance v6, Landroid/os/WorkSource;

    invoke-direct {v6, v0}, Landroid/os/WorkSource;-><init>(I)V
    :try_end_c9
    .catchall {:try_start_7c .. :try_end_c9} :catchall_b3

    goto :goto_c2

    .line 1077
    :goto_ca
    :try_start_ca
    invoke-interface {p1, v2, p3}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 1078
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mDeathDataByBinder:Ljava/util/Map;

    new-instance v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;

    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;-><init>(ILandroid/os/IBinder$DeathRecipient;Landroid/os/Messenger;Landroid/os/WorkSource;I)V

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_d7
    .catch Landroid/os/RemoteException; {:try_start_ca .. :try_end_d7} :catch_d8
    .catchall {:try_start_ca .. :try_end_d7} :catchall_b3

    goto :goto_f0

    :catch_d8
    move-exception v0

    move-object p0, v0

    .line 1081
    :try_start_da
    const-string p1, "WifiP2pService"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Error on linkToDeath: e="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1084
    :goto_f0
    monitor-exit p2

    return-object v3

    .line 1085
    :goto_f2
    monitor-exit p2
    :try_end_f3
    .catchall {:try_start_da .. :try_end_f3} :catchall_b3

    throw p0
.end method

.method public getMockableCallingUid()I
    .registers 1

    .line 565
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p0

    return p0
.end method

.method public getP2pStateMachineMessenger()Landroid/os/Messenger;
    .registers 2

    .line 1095
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->enforceNetworkStackOrLocationHardwarePermission()V

    .line 1096
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->enforceAccessPermission()V

    .line 1097
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->enforceChangePermission()V

    .line 1098
    new-instance v0, Landroid/os/Messenger;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mP2pStateMachine:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    return-object v0
.end method

.method public getSupportedFeatures()J
    .registers 3

    .line 1175
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiNative:Lcom/android/server/wifi/p2p/WifiP2pNative;

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/WifiP2pNative;->getSupportedFeatures()J

    move-result-wide v0

    return-wide v0
.end method

.method public handleBootCompleted()V
    .registers 3

    .line 807
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->updateVerboseLoggingEnabled()V

    const/4 v0, 0x1

    .line 808
    iput-boolean v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mIsBootComplete:Z

    .line 809
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mContext:Landroid/content/Context;

    const-class v1, Landroid/net/TetheringManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/TetheringManager;

    iput-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mTetheringManager:Landroid/net/TetheringManager;

    if-nez v0, :cond_1b

    .line 811
    const-string v0, "WifiP2pService"

    const-string v1, "Tethering manager is null when WifiP2pServiceImp handles boot completed"

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 813
    :cond_1b
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    sget-object v1, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_P2P_DEVICE_ADDRESS:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 814
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiGlobals;->isP2pMacRandomizationSupported()Z

    move-result v1

    if-nez v1, :cond_37

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_37

    .line 815
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mThisDevice:Landroid/net/wifi/p2p/WifiP2pDevice;

    iput-object v0, v1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    .line 817
    :cond_37
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    sget-object v1, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_P2P_DEVICE_NAME:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 818
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4b

    .line 819
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mThisDevice:Landroid/net/wifi/p2p/WifiP2pDevice;

    iput-object v0, p0, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceName:Ljava/lang/String;

    :cond_4b
    return-void
.end method

.method public handleShellCommand(Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;[Ljava/lang/String;)I
    .registers 11

    .line 1422
    iget-boolean v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mIsBootComplete:Z

    if-nez v0, :cond_d

    .line 1423
    const-string p0, "WifiP2pService"

    const-string p1, "Received shell command when boot is not complete!"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    .line 1427
    :cond_d
    new-instance v0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;-><init>(Landroid/content/Context;)V

    .line 1429
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-virtual {p3}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    move-object v1, p0

    move-object v5, p4

    .line 1428
    invoke-virtual/range {v0 .. v5}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->exec(Landroid/os/Binder;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public onUserSwitching(I)V
    .registers 4

    .line 792
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mP2pStateMachine:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public registerWifiP2pListener(Landroid/net/wifi/p2p/IWifiP2pListener;Ljava/lang/String;Landroid/os/Bundle;)V
    .registers 6

    .line 1185
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result p2

    if-eqz p2, :cond_3b

    if-eqz p1, :cond_35

    .line 1191
    iget-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    const-string v0, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    .line 1192
    invoke-virtual {p3, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p3

    check-cast p3, Landroid/content/AttributionSource;

    const/4 v0, 0x0

    const-string v1, "WifiP2pService registerWifiP2pListener"

    .line 1191
    invoke-virtual {p2, p3, v0, v1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->enforceNearbyDevicesPermission(Landroid/content/AttributionSource;ZLjava/lang/String;)V

    .line 1194
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "registerWifiP2pListener uid="

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "WifiP2pService"

    invoke-static {p3, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1195
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    return-void

    .line 1189
    :cond_35
    const-string p0, "listener should not be null"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 1186
    :cond_3b
    invoke-static {}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline5;->m()V

    return-void
.end method

.method public setMiracastMode(I)V
    .registers 3

    .line 1158
    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->checkConfigureWifiDisplayPermission()V

    .line 1159
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mP2pStateMachine:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;

    const v0, 0x2300e

    invoke-virtual {p0, v0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(II)V

    return-void
.end method

.method public unregisterWifiP2pListener(Landroid/net/wifi/p2p/IWifiP2pListener;)V
    .registers 4

    if-eqz p1, :cond_1f

    .line 1207
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unregisterWifiP2pListener uid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiP2pService"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1208
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->mWifiP2pListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    return-void

    .line 1205
    :cond_1f
    const-string p0, "listener must not be null"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method
