.class public Lcom/android/server/wifi/ClientModeImpl;
.super Lcom/android/wifi/x/com/android/internal/util/StateMachine;
.source "ClientModeImpl.java"

# interfaces
.implements Lcom/android/server/wifi/ClientMode;


# static fields
.field public static final ARP_TABLE_PATH:Ljava/lang/String; = "/proc/net/arp"

.field static final CMD_ACCEPT_EAP_SERVER_CERTIFICATE:I = 0x2012d

.field static final CMD_PRE_DHCP_ACTION:I = 0x200ff

.field static final CMD_PRE_DHCP_ACTION_COMPLETE:I = 0x20100

.field static final CMD_REJECT_EAP_INSECURE_CONNECTION:I = 0x2012e

.field public static final CONNECTING_WATCHDOG_SHORT_TIMEOUT_MS:J = 0x1f40L

.field public static final CONNECTING_WATCHDOG_TIMEOUT_MS:J = 0x7530L

.field public static final EAP_FAILURE_CODE_CERTIFICATE_EXPIRED:I = 0x8000

.field public static final LAST_SELECTED_NETWORK_EXPIRATION_AGE_MILLIS:I = 0x7530

.field public static final NETWORK_STATUS_UNWANTED_DISABLE_AUTOJOIN:I = 0x2

.field public static final NETWORK_STATUS_UNWANTED_DISCONNECT:I = 0x0

.field public static final NUM_LOG_RECS_VERBOSE:S = 0xbb8s

.field public static final NUM_LOG_RECS_VERBOSE_LOW_MEMORY:S = 0xc8s

.field public static final PROBABILITY_WITH_INTERNET_TO_PERMANENTLY_DISABLE_NETWORK:I = 0x3c

.field public static final WAIT_FOR_L3_PROVISIONING_TIMEOUT_MS:J = 0x4650L

.field private static final WIFI_MONITOR_EVENTS:[I

.field public static final WIFI_WORK_SOURCE:Landroid/os/WorkSource;

.field public static final X509_CERTIFICATE_EXPIRED_ERROR_STRING:Ljava/lang/String; = "certificate has expired"

.field private static sIpClientCallbacksIndex:I

.field private static final sNetworkRequestForInternet:Landroid/net/NetworkRequest;


# instance fields
.field private mActiveLocalOnlyDisconnectDialogHandle:Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

.field private final mActivityManager:Landroid/app/ActivityManager;

.field private final mApplicationQosPolicyRequestHandler:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;

.field private final mBatteryStatsManager:Landroid/os/BatteryStatsManager;

.field private final mBroadcastQueue:Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;

.field private final mClientModeManager:Lcom/android/server/wifi/ConcreteClientModeManager;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mCmiMonitor:Lcom/android/server/wifi/ClientModeImplMonitor;

.field private mConnectableState:Lcom/android/wifi/x/com/android/internal/util/State;

.field private mConnectingOrConnectedState:Lcom/android/wifi/x/com/android/internal/util/State;

.field private mConnectingWatchdogCount:I

.field private final mConnectionFailureNotifier:Lcom/android/server/wifi/ConnectionFailureNotifier;

.field mConnectivityDiagnosticsCallback:Landroid/net/ConnectivityDiagnosticsManager$ConnectivityDiagnosticsCallback;

.field private final mContext:Landroid/net/wifi/WifiContext;

.field private mCurrentConnectionDetectedCaptivePortal:Z

.field private mCurrentConnectionReportedCertificateExpired:Z

.field private final mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

.field private mDhcpResultsParcelable:Lcom/android/wifi/x/android/net/DhcpResultsParcelable;

.field private final mDhcpResultsParcelableLock:Ljava/lang/Object;

.field private mDisconnectedState:Lcom/android/wifi/x/com/android/internal/util/State;

.field private final mEapFailureNotifier:Lcom/android/server/wifi/EapFailureNotifier;

.field private mEnableRssiPolling:Z

.field private mEnabledTdlsPeers:Ljava/util/Set;

.field private final mFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private mFailedToResetMacAddress:Z

.field private mFrameworkDisconnectReasonOverride:I

.field private mHasQuit:Z

.field private final mId:J

.field mInsecureEapNetworkHandler:Lcom/android/server/wifi/InsecureEapNetworkHandler;

.field mInsecureEapNetworkHandlerCallbacksImpl:Lcom/android/server/wifi/InsecureEapNetworkHandler$InsecureEapNetworkHandlerCallbacks;

.field private final mInterfaceName:Ljava/lang/String;

.field private volatile mIpClient:Lcom/android/wifi/x/android/net/ip/IpClientManager;

.field private mIpClientCallbacks:Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;

.field private mIpClientWithPreConnection:Z

.field private mIpProvisioningTimedOut:Z

.field private mIsAutoRoaming:Z

.field private mIsDeviceIdle:Z

.field private mIsLinkedNetworkRoaming:Z

.field private mIsRestrictedNetworkDebug:Z

.field private mIsUserSelected:Z

.field private mL2ConnectedState:Lcom/android/wifi/x/com/android/internal/util/State;

.field private mL2ConnectedStateTimestamp:J

.field private mL2ConnectingState:Lcom/android/wifi/x/com/android/internal/util/State;

.field private mL2ConnectingStateTimestamp:J

.field private mL3ConnectedState:Lcom/android/wifi/x/com/android/internal/util/State;

.field private mL3ConnectedStateTimestamp:J

.field private mL3ProvisioningState:Lcom/android/wifi/x/com/android/internal/util/State;

.field private mL3ProvisioningStateTimestamp:J

.field private mLastBssid:Ljava/lang/String;

.field private mLastConnectionCapabilities:Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;

.field private mLastL2KeyAndGroupHint:Landroid/util/Pair;

.field private mLastLinkLayerStats:Lcom/android/server/wifi/WifiLinkLayerStats;

.field private mLastLinkLayerStatsUpdate:J

.field private mLastNetworkId:I

.field private mLastOntimeReportTimeStamp:J

.field private mLastRxKbps:I

.field private mLastScanRssi:I

.field private mLastScreenStateChangeTimeStamp:J

.field private mLastSignalLevel:I

.field private mLastSimBasedConnectionCarrierName:Ljava/lang/String;

.field private mLastSubId:I

.field private mLastTxKbps:I

.field mLeafCertSent:Z

.field private mLinkProperties:Landroid/net/LinkProperties;

.field private final mMboOceController:Lcom/android/server/wifi/MboOceController;

.field private final mMcastLockManagerFilterController:Lcom/android/server/wifi/ClientModeImpl$McastLockManagerFilterController;

.field private mMessageHandlingStatus:I

.field private final mMultiInternetManager:Lcom/android/server/wifi/MultiInternetManager;

.field mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

.field private mNetworkAgentState:Landroid/net/NetworkInfo$DetailedState;

.field private final mNetworkCapabilitiesFilter:Landroid/net/NetworkCapabilities;

.field private final mNetworkFactory:Lcom/android/server/wifi/WifiNetworkFactory;

.field private mNetworkNotFoundEventCount:I

.field private final mNetworkPreEvaluationManager:Lcom/android/server/wifi/NetworkPreEvaluationManager;

.field private final mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

.field private mNudFailureCounter:Landroid/util/Pair;

.field private mObituary:Lcom/android/server/wifi/util/StateMachineObituary;

.field private final mOemWifiNetworkFactory:Lcom/android/server/wifi/OemWifiNetworkFactory;

.field private final mOnCarrierOffloadDisabledListener:Lcom/android/server/wifi/ClientModeImpl$OnCarrierOffloadDisabledListener;

.field private final mOnNetworkUpdateListener:Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;

.field private mOnTime:I

.field private mOnTimeLastReport:I

.field private mOnTimeScreenStateChange:I

.field private final mPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

.field private mPowerSaveDisableRequests:I

.field private mPreEvaluationActive:Z

.field private final mPseudonymUpdatingListener:Lcom/android/server/wifi/WifiPseudonymManager$PseudonymUpdatingListener;

.field private final mQosPolicyRequestHandler:Lcom/android/server/wifi/QosPolicyRequestHandler;

.field private final mRestrictedWifiNetworkFactory:Lcom/android/server/wifi/RestrictedWifiNetworkFactory;

.field private mRoamFailCount:I

.field mRoamWatchdogCount:I

.field private mRoamingState:Lcom/android/wifi/x/com/android/internal/util/State;

.field private final mRssiMonitor:Lcom/android/server/wifi/RssiMonitor;

.field private mRssiPollToken:I

.field mRunningBeaconCount:I

.field private mRxTime:I

.field private mRxTimeLastReport:I

.field private final mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

.field private final mScoringParams:Lcom/android/server/wifi/ScoringParams;

.field private mScreenOn:Z

.field private mSentHLPs:Z

.field private final mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

.field private final mSimRequiredNotifier:Lcom/android/server/wifi/SimRequiredNotifier;

.field private final mSupplicantStateTracker:Lcom/android/server/wifi/SupplicantStateTracker;

.field private mSuspendOptNeedsDisabled:I

.field private mSuspendWakeLock:Landroid/os/PowerManager$WakeLock;

.field private mTargetBand:I

.field private mTargetBssid:Ljava/lang/String;

.field private mTargetNetworkId:I

.field private mTargetWifiConfiguration:Landroid/net/wifi/WifiConfiguration;

.field private final mTelephonyManager:Landroid/telephony/TelephonyManager;

.field private mTermsAndConditionsUrl:Ljava/net/URL;

.field private final mThroughputPredictor:Lcom/android/server/wifi/ThroughputPredictor;

.field private mTxTime:I

.field private mTxTimeLastReport:I

.field private final mUntrustedNetworkFactory:Lcom/android/server/wifi/UntrustedWifiNetworkFactory;

.field private mVcnManager:Landroid/net/vcn/VcnManager;

.field private mVcnPolicyChangeListener:Lcom/android/server/wifi/ClientModeImpl$WifiVcnNetworkPolicyChangeListener;

.field private mVerboseLoggingEnabled:Z

.field private mWaitBeforeL3ProvisioningState:Lcom/android/wifi/x/com/android/internal/util/State;

.field private final mWakeupController:Lcom/android/server/wifi/WakeupController;

.field private final mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

.field private final mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

.field private final mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

.field private final mWifiConnectivityHelper:Lcom/android/server/wifi/WifiConnectivityHelper;

.field private final mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

.field private final mWifiDataStall:Lcom/android/server/wifi/WifiDataStall;

.field private final mWifiDeviceStateChangeManager:Lcom/android/server/wifi/WifiDeviceStateChangeManager;

.field private final mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

.field private final mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

.field private final mWifiHealthMonitor:Lcom/android/server/wifi/WifiHealthMonitor;

.field private final mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;

.field private final mWifiLastResortWatchdog:Lcom/android/server/wifi/WifiLastResortWatchdog;

.field private final mWifiLockManager:Lcom/android/server/wifi/WifiLockManager;

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

.field private final mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;

.field private final mWifiNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

.field private final mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

.field private final mWifiP2pConnection:Lcom/android/server/wifi/WifiP2pConnection;

.field private final mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

.field private final mWifiPseudonymManager:Lcom/android/server/wifi/WifiPseudonymManager;

.field private final mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

.field private final mWifiScoreReport:Lcom/android/server/wifi/WifiScoreReport;

.field private final mWifiStateTracker:Lcom/android/server/wifi/WifiStateTracker;

.field private final mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

.field private final mWifiTrafficPoller:Lcom/android/server/wifi/WifiTrafficPoller;

.field private final mWrongPasswordNotifier:Lcom/android/server/wifi/WrongPasswordNotifier;


# direct methods
.method public static synthetic $r8$lambda$-WAQK-IGAxegbOi5CT_k84jgIN0(Lcom/android/server/wifi/ClientModeImpl;JLjava/lang/String;)Ljava/lang/Boolean;
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/ClientModeImpl;->lambda$syncQueryPasspointIcon$10(JLjava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$1n6Kui28T-lgW_bDrSLvK6nDnYU(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;Landroid/content/Intent;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ClientModeImpl;->lambda$sendLinkConfigurationChangedBroadcast$14(Ljava/lang/String;Landroid/content/Intent;)V

    return-void
.end method

.method public static synthetic $r8$lambda$2UxRpyYsgi0_W5oIEegEk4DismY(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/ScanResult;)Z
    .registers 2

    .line 8598
    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    iget-object p1, p1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    .line 8599
    invoke-static {p1}, Landroid/net/wifi/util/ScanResultUtil;->createQuotedSsid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 8598
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$4QQyUr2Z2jHV_PzRhlPP-GTdzv8(Landroid/net/wifi/ScanResult;)Z
    .registers 1

    .line 1525
    invoke-static {p0}, Landroid/net/wifi/util/ScanResultUtil;->isScanResultForWpa2EnterpriseOnlyNetwork(Landroid/net/wifi/ScanResult;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$7KMVZRLljNlfXbDxwePBtvVeAec(Lcom/android/server/wifi/ClientModeImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->lambda$new$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$7i3Lax2Nxf8pLQOkb2r0lxeH0Fo(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;
    .registers 1

    .line 9229
    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic $r8$lambda$AA0U3aZdv4FWzi-x0oQNhv063YU(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;Landroid/content/Intent;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ClientModeImpl;->lambda$sendSupplicantConnectionChangedBroadcast$15(Ljava/lang/String;Landroid/content/Intent;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Mjx94RT82nKyrzK5lEIlrXrNMhg(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/NetworkInfo$DetailedState;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->lambda$sendNetworkChangeBroadcastWithCurrentState$16(Landroid/net/NetworkInfo$DetailedState;)V

    return-void
.end method

.method public static synthetic $r8$lambda$RxeOpk2DQhbI24aBahcYkWeAFlM(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/ScanResult;)Z
    .registers 2

    .line 1482
    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/net/wifi/ScanResult;->getWifiSsid()Landroid/net/wifi/WifiSsid;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$V4k8g8So9Je8i8jYDvt0865-gVY(Lcom/android/server/wifi/ClientModeImpl;ILjava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ClientModeImpl;->updatePseudonymFromOob(ILjava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$VvxmY8lFWqnkQJe7rsr0Ktc25dY(Landroid/net/wifi/ScanResult;)Z
    .registers 1

    .line 1504
    invoke-static {p0}, Landroid/net/wifi/util/ScanResultUtil;->isScanResultForOweNetwork(Landroid/net/wifi/ScanResult;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$ZTIh_m9A1dAxcyxWOrOBOr1idQI(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/SecurityParams;Landroid/net/wifi/WifiConfiguration;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ClientModeImpl;->lambda$updateLinkedNetworks$19(Landroid/net/wifi/SecurityParams;Landroid/net/wifi/WifiConfiguration;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ca0u7pYO6lmm-QVa0Gp4_qKj0eM(Landroid/net/wifi/ScanResult;)Z
    .registers 1

    .line 1495
    invoke-static {p0}, Landroid/net/wifi/util/ScanResultUtil;->isScanResultForPskOnlyNetwork(Landroid/net/wifi/ScanResult;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$e90bEkGUjUP1HlWxx5-EHYlDwN4(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Z
    .registers 2

    .line 8698
    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$hIyTCAyiElY3O-nlfkxWQdaD0-s(Lcom/android/server/wifi/ClientModeImpl;Landroid/content/Intent;Landroid/os/Bundle;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ClientModeImpl;->lambda$sendRssiChangeBroadcast$13(Landroid/content/Intent;Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$kjDLEWGdUggJ63BzNoSCNjxVz6c(Landroid/net/wifi/ScanResult;)Z
    .registers 1

    .line 1521
    invoke-static {p0}, Landroid/net/wifi/util/ScanResultUtil;->isScanResultForWpa3EnterpriseTransitionNetwork(Landroid/net/wifi/ScanResult;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$n7LWJgxpIoXZhL3gqvlIDGxI5o0(Landroid/net/wifi/ScanResult;)Z
    .registers 1

    .line 1508
    invoke-static {p0}, Landroid/net/wifi/util/ScanResultUtil;->isScanResultForOpenOnlyNetwork(Landroid/net/wifi/ScanResult;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$vJsh7Fv96Fr5ntH34SkXJX1y2r8(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 1

    .line 9228
    iget-boolean p0, p0, Landroid/net/wifi/WifiConfiguration;->allowAutojoin:Z

    return p0
.end method

.method public static synthetic $r8$lambda$vhegopU-OsySvQAqzDhl1ggACiM(Lcom/android/server/wifi/ClientModeImpl;ILandroid/net/wifi/hotspot2/OsuProvider;Landroid/net/wifi/hotspot2/IProvisioningCallback;)Ljava/lang/Boolean;
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/ClientModeImpl;->lambda$syncStartSubscriptionProvisioning$12(ILandroid/net/wifi/hotspot2/OsuProvider;Landroid/net/wifi/hotspot2/IProvisioningCallback;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$wih7roFBQjhucFWiykT6FdwR28M(Landroid/net/wifi/ScanResult;)Z
    .registers 1

    .line 1517
    invoke-static {p0}, Landroid/net/wifi/util/ScanResultUtil;->isScanResultForWpa3EnterpriseOnlyNetwork(Landroid/net/wifi/ScanResult;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$xCiIm9jmTHQbtZbrqJ0ZehGtv3Q(Landroid/net/wifi/ScanResult;)Z
    .registers 1

    .line 1491
    invoke-static {p0}, Landroid/net/wifi/util/ScanResultUtil;->isScanResultForSaeNetwork(Landroid/net/wifi/ScanResult;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmApplicationQosPolicyRequestHandler(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mApplicationQosPolicyRequestHandler:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmClientModeManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ConcreteClientModeManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mClientModeManager:Lcom/android/server/wifi/ConcreteClientModeManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmClock(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/Clock;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mClock:Lcom/android/server/wifi/Clock;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCmiMonitor(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ClientModeImplMonitor;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mCmiMonitor:Lcom/android/server/wifi/ClientModeImplMonitor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmConnectingWatchdogCount(Lcom/android/server/wifi/ClientModeImpl;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mConnectingWatchdogCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiContext;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCurrentConnectionDetectedCaptivePortal(Lcom/android/server/wifi/ClientModeImpl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mCurrentConnectionDetectedCaptivePortal:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmCurrentConnectionReportedCertificateExpired(Lcom/android/server/wifi/ClientModeImpl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mCurrentConnectionReportedCertificateExpired:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/DeviceConfigFacade;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDisconnectedState(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/com/android/internal/util/State;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mDisconnectedState:Lcom/android/wifi/x/com/android/internal/util/State;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmEapFailureNotifier(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/EapFailureNotifier;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mEapFailureNotifier:Lcom/android/server/wifi/EapFailureNotifier;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmEnableRssiPolling(Lcom/android/server/wifi/ClientModeImpl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mEnableRssiPolling:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmFacade(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/FrameworkFacade;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mFacade:Lcom/android/server/wifi/FrameworkFacade;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFailedToResetMacAddress(Lcom/android/server/wifi/ClientModeImpl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mFailedToResetMacAddress:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIpClient(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/android/net/ip/IpClientManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClient:Lcom/android/wifi/x/android/net/ip/IpClientManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIpClientCallbacks(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClientCallbacks:Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIpClientWithPreConnection(Lcom/android/server/wifi/ClientModeImpl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClientWithPreConnection:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsAutoRoaming(Lcom/android/server/wifi/ClientModeImpl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIsAutoRoaming:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsLinkedNetworkRoaming(Lcom/android/server/wifi/ClientModeImpl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIsLinkedNetworkRoaming:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsUserSelected(Lcom/android/server/wifi/ClientModeImpl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIsUserSelected:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmL2ConnectingState(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/com/android/internal/util/State;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mL2ConnectingState:Lcom/android/wifi/x/com/android/internal/util/State;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmL3ConnectedState(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/com/android/internal/util/State;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mL3ConnectedState:Lcom/android/wifi/x/com/android/internal/util/State;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmL3ConnectedStateTimestamp(Lcom/android/server/wifi/ClientModeImpl;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mL3ConnectedStateTimestamp:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmL3ProvisioningState(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/com/android/internal/util/State;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mL3ProvisioningState:Lcom/android/wifi/x/com/android/internal/util/State;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastBssid:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastConnectionCapabilities(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastConnectionCapabilities:Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastLinkLayerStats(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiLinkLayerStats;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastLinkLayerStats:Lcom/android/server/wifi/WifiLinkLayerStats;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastNetworkId(Lcom/android/server/wifi/ClientModeImpl;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastNetworkId:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastScanRssi(Lcom/android/server/wifi/ClientModeImpl;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastScanRssi:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastSimBasedConnectionCarrierName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastSimBasedConnectionCarrierName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastSubId(Lcom/android/server/wifi/ClientModeImpl;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastSubId:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLinkProperties(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/LinkProperties;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLinkProperties:Landroid/net/LinkProperties;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMultiInternetManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/MultiInternetManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mMultiInternetManager:Lcom/android/server/wifi/MultiInternetManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNetworkFactory(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNetworkFactory;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkFactory:Lcom/android/server/wifi/WifiNetworkFactory;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNetworkNotFoundEventCount(Lcom/android/server/wifi/ClientModeImpl;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkNotFoundEventCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmPasspointManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/hotspot2/PasspointManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPseudonymUpdatingListener(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiPseudonymManager$PseudonymUpdatingListener;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mPseudonymUpdatingListener:Lcom/android/server/wifi/WifiPseudonymManager$PseudonymUpdatingListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmQosPolicyRequestHandler(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/QosPolicyRequestHandler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mQosPolicyRequestHandler:Lcom/android/server/wifi/QosPolicyRequestHandler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRoamFailCount(Lcom/android/server/wifi/ClientModeImpl;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mRoamFailCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmRoamingState(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/com/android/internal/util/State;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mRoamingState:Lcom/android/wifi/x/com/android/internal/util/State;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRssiMonitor(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/RssiMonitor;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mRssiMonitor:Lcom/android/server/wifi/RssiMonitor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRssiPollToken(Lcom/android/server/wifi/ClientModeImpl;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mRssiPollToken:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmScanRequestProxy(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ScanRequestProxy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmScoringParams(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ScoringParams;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmScreenOn(Lcom/android/server/wifi/ClientModeImpl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mScreenOn:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSentHLPs(Lcom/android/server/wifi/ClientModeImpl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mSentHLPs:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSimRequiredNotifier(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/SimRequiredNotifier;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mSimRequiredNotifier:Lcom/android/server/wifi/SimRequiredNotifier;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSuspendWakeLock(Lcom/android/server/wifi/ClientModeImpl;)Landroid/os/PowerManager$WakeLock;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mSuspendWakeLock:Landroid/os/PowerManager$WakeLock;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTargetBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mTargetBssid:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTargetNetworkId(Lcom/android/server/wifi/ClientModeImpl;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mTargetNetworkId:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmTargetWifiConfiguration(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mTargetWifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTermsAndConditionsUrl(Lcom/android/server/wifi/ClientModeImpl;)Ljava/net/URL;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mTermsAndConditionsUrl:Ljava/net/URL;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiBlocklistMonitor(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiBlocklistMonitor;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiCarrierInfoManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiCarrierInfoManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiConnectivityManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConnectivityManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiDataStall(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiDataStall;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiDataStall:Lcom/android/server/wifi/WifiDataStall;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiDeviceStateChangeManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiDeviceStateChangeManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiDeviceStateChangeManager:Lcom/android/server/wifi/WifiDeviceStateChangeManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiDiagnostics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiDiagnostics;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiGlobals(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiGlobals;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiHealthMonitor(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiHealthMonitor;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiHealthMonitor:Lcom/android/server/wifi/WifiHealthMonitor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiInjector;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiLastResortWatchdog(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiLastResortWatchdog;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiLastResortWatchdog:Lcom/android/server/wifi/WifiLastResortWatchdog;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiLockManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiLockManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiLockManager:Lcom/android/server/wifi/WifiLockManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiNetworkSuggestionsManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNetworkSuggestionsManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiP2pConnection(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiP2pConnection;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiP2pConnection:Lcom/android/server/wifi/WifiP2pConnection;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiPermissionsUtil(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/util/WifiPermissionsUtil;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiPseudonymManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiPseudonymManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiPseudonymManager:Lcom/android/server/wifi/WifiPseudonymManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiScoreCard(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiScoreCard;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiScoreReport(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiScoreReport;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiScoreReport:Lcom/android/server/wifi/WifiScoreReport;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiStateTracker(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiStateTracker;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiStateTracker:Lcom/android/server/wifi/WifiStateTracker;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiThreadRunner;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiTrafficPoller(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiTrafficPoller;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiTrafficPoller:Lcom/android/server/wifi/WifiTrafficPoller;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWrongPasswordNotifier(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WrongPasswordNotifier;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWrongPasswordNotifier:Lcom/android/server/wifi/WrongPasswordNotifier;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmConnectingWatchdogCount(Lcom/android/server/wifi/ClientModeImpl;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mConnectingWatchdogCount:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmCurrentConnectionDetectedCaptivePortal(Lcom/android/server/wifi/ClientModeImpl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mCurrentConnectionDetectedCaptivePortal:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmCurrentConnectionReportedCertificateExpired(Lcom/android/server/wifi/ClientModeImpl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mCurrentConnectionReportedCertificateExpired:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmEnableRssiPolling(Lcom/android/server/wifi/ClientModeImpl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mEnableRssiPolling:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmFailedToResetMacAddress(Lcom/android/server/wifi/ClientModeImpl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mFailedToResetMacAddress:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmFrameworkDisconnectReasonOverride(Lcom/android/server/wifi/ClientModeImpl;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mFrameworkDisconnectReasonOverride:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIpClientWithPreConnection(Lcom/android/server/wifi/ClientModeImpl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClientWithPreConnection:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIpProvisioningTimedOut(Lcom/android/server/wifi/ClientModeImpl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpProvisioningTimedOut:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsAutoRoaming(Lcom/android/server/wifi/ClientModeImpl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mIsAutoRoaming:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsLinkedNetworkRoaming(Lcom/android/server/wifi/ClientModeImpl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mIsLinkedNetworkRoaming:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmL2ConnectedStateTimestamp(Lcom/android/server/wifi/ClientModeImpl;J)V
    .registers 3

    .line 0
    iput-wide p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mL2ConnectedStateTimestamp:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmL2ConnectingStateTimestamp(Lcom/android/server/wifi/ClientModeImpl;J)V
    .registers 3

    .line 0
    iput-wide p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mL2ConnectingStateTimestamp:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmL3ConnectedStateTimestamp(Lcom/android/server/wifi/ClientModeImpl;J)V
    .registers 3

    .line 0
    iput-wide p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mL3ConnectedStateTimestamp:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmL3ProvisioningStateTimestamp(Lcom/android/server/wifi/ClientModeImpl;J)V
    .registers 3

    .line 0
    iput-wide p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mL3ProvisioningStateTimestamp:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLastBssid(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastBssid:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLastConnectionCapabilities(Lcom/android/server/wifi/ClientModeImpl;Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastConnectionCapabilities:Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLastLinkLayerStats(Lcom/android/server/wifi/ClientModeImpl;Lcom/android/server/wifi/WifiLinkLayerStats;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastLinkLayerStats:Lcom/android/server/wifi/WifiLinkLayerStats;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLastNetworkId(Lcom/android/server/wifi/ClientModeImpl;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastNetworkId:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLastScanRssi(Lcom/android/server/wifi/ClientModeImpl;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastScanRssi:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLastSignalLevel(Lcom/android/server/wifi/ClientModeImpl;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastSignalLevel:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLastSimBasedConnectionCarrierName(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastSimBasedConnectionCarrierName:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLastSubId(Lcom/android/server/wifi/ClientModeImpl;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastSubId:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmMessageHandlingStatus(Lcom/android/server/wifi/ClientModeImpl;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mMessageHandlingStatus:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmNetworkNotFoundEventCount(Lcom/android/server/wifi/ClientModeImpl;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkNotFoundEventCount:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmPreEvaluationActive(Lcom/android/server/wifi/ClientModeImpl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mPreEvaluationActive:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRoamFailCount(Lcom/android/server/wifi/ClientModeImpl;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mRoamFailCount:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRssiPollToken(Lcom/android/server/wifi/ClientModeImpl;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mRssiPollToken:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSentHLPs(Lcom/android/server/wifi/ClientModeImpl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mSentHLPs:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmTargetBssid(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mTargetBssid:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmTargetNetworkId(Lcom/android/server/wifi/ClientModeImpl;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mTargetNetworkId:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmTargetWifiConfiguration(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mTargetWifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmTermsAndConditionsUrl(Lcom/android/server/wifi/ClientModeImpl;Ljava/net/URL;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mTermsAndConditionsUrl:Ljava/net/URL;

    return-void
.end method

.method static bridge synthetic -$$Nest$maddPasspointInfoToLinkProperties(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/LinkProperties;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->addPasspointInfoToLinkProperties(Landroid/net/LinkProperties;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcheckAndHandleLinkedNetworkRoaming(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->checkAndHandleLinkedNetworkRoaming(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mcheckIfNeedDisconnectSecondaryWifi(Lcom/android/server/wifi/ClientModeImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->checkIfNeedDisconnectSecondaryWifi()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcleanWifiScore(Lcom/android/server/wifi/ClientModeImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->cleanWifiScore()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mclearMloLinkStates(Lcom/android/server/wifi/ClientModeImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->clearMloLinkStates()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mconnectToNetwork(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->connectToNetwork(Landroid/net/wifi/WifiConfiguration;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mconnectToUserSelectNetwork(Lcom/android/server/wifi/ClientModeImpl;IIZLjava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/server/wifi/ClientModeImpl;->connectToUserSelectNetwork(IIZLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdoNetworkStatus(Lcom/android/server/wifi/ClientModeImpl;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->doNetworkStatus(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetCapabilities(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Landroid/net/NetworkCapabilities;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ClientModeImpl;->getCapabilities(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Landroid/net/NetworkCapabilities;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetClientRoleForMetrics(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;)I
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->getClientRoleForMetrics(Landroid/net/wifi/WifiConfiguration;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mgetConnectedBssidInternal(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedBssidInternal()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetConnectedWifiConfigurationInternal(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetConnectingSsidInternal(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectingSsidInternal()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetConnectingWifiConfigurationInternal(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectingWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetNetworkAgentConfigInternal(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;)Landroid/net/NetworkAgentConfig;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->getNetworkAgentConfigInternal(Landroid/net/wifi/WifiConfiguration;)Landroid/net/NetworkAgentConfig;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhandleBssTransitionRequest(Lcom/android/server/wifi/ClientModeImpl;Lcom/android/server/wifi/MboOceController$BtmFrameData;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->handleBssTransitionRequest(Lcom/android/server/wifi/MboOceController$BtmFrameData;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleEapAuthFailure(Lcom/android/server/wifi/ClientModeImpl;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ClientModeImpl;->handleEapAuthFailure(II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleIPv4Failure(Lcom/android/server/wifi/ClientModeImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->handleIPv4Failure()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleIPv4Success(Lcom/android/server/wifi/ClientModeImpl;Lcom/android/wifi/x/android/net/DhcpResultsParcelable;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->handleIPv4Success(Lcom/android/wifi/x/android/net/DhcpResultsParcelable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleIpConfigurationLost(Lcom/android/server/wifi/ClientModeImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->handleIpConfigurationLost()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleIpReachabilityFailure(Lcom/android/server/wifi/ClientModeImpl;Lcom/android/wifi/x/android/net/networkstack/aidl/ip/ReachabilityLossInfoParcelable;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->handleIpReachabilityFailure(Lcom/android/wifi/x/android/net/networkstack/aidl/ip/ReachabilityLossInfoParcelable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleIpReachabilityLost(Lcom/android/server/wifi/ClientModeImpl;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->handleIpReachabilityLost(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleL3MessagesWhenNotConnected(Lcom/android/server/wifi/ClientModeImpl;Landroid/os/Message;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->handleL3MessagesWhenNotConnected(Landroid/os/Message;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhandleNetworkConnectionEventInfo(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/NetworkConnectionEventInfo;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ClientModeImpl;->handleNetworkConnectionEventInfo(Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/NetworkConnectionEventInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleNetworkDisconnect(Lcom/android/server/wifi/ClientModeImpl;ZI)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ClientModeImpl;->handleNetworkDisconnect(ZI)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleP2pConnectionStateChanged(Lcom/android/server/wifi/ClientModeImpl;Landroid/os/Message;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->handleP2pConnectionStateChanged(Landroid/os/Message;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleScreenStateChanged(Lcom/android/server/wifi/ClientModeImpl;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->handleScreenStateChanged(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleSuccessfulIpConfiguration(Lcom/android/server/wifi/ClientModeImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->handleSuccessfulIpConfiguration()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleSupplicantStateChange(Lcom/android/server/wifi/ClientModeImpl;Lcom/android/server/wifi/StateChangeResult;)Landroid/net/wifi/SupplicantState;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->handleSupplicantStateChange(Lcom/android/server/wifi/StateChangeResult;)Landroid/net/wifi/SupplicantState;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhasConnectionRequests(Lcom/android/server/wifi/ClientModeImpl;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->hasConnectionRequests()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misFromCurrentIpClientCallbacks(Lcom/android/server/wifi/ClientModeImpl;Landroid/os/Message;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->isFromCurrentIpClientCallbacks(Landroid/os/Message;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misLocalOnly(Lcom/android/server/wifi/ClientModeImpl;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isLocalOnly()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misNewConnectionInProgress(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->isNewConnectionInProgress(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misPermanentWrongPasswordFailure(Lcom/android/server/wifi/ClientModeImpl;II)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ClientModeImpl;->isPermanentWrongPasswordFailure(II)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misPrimary(Lcom/android/server/wifi/ClientModeImpl;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isPrimary()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misSecondaryInternet(Lcom/android/server/wifi/ClientModeImpl;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isSecondaryInternet()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misTrustOnFirstUseSupported(Lcom/android/server/wifi/ClientModeImpl;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isTrustOnFirstUseSupported()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mlogEventIfManagedNetwork(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;ILandroid/net/MacAddress;Ljava/lang/String;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/ClientModeImpl;->logEventIfManagedNetwork(Landroid/net/wifi/WifiConfiguration;ILandroid/net/MacAddress;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlogStateAndMessage(Lcom/android/server/wifi/ClientModeImpl;Landroid/os/Message;Lcom/android/wifi/x/com/android/internal/util/State;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ClientModeImpl;->logStateAndMessage(Landroid/os/Message;Lcom/android/wifi/x/com/android/internal/util/State;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mmakeIpClient(Lcom/android/server/wifi/ClientModeImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->makeIpClient()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpollForFreshRssiIfStale(Lcom/android/server/wifi/ClientModeImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->pollForFreshRssiIfStale()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mremoveCurrentNetworkAndNativeData(Lcom/android/server/wifi/ClientModeImpl;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->removeCurrentNetworkAndNativeData(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreportConnectionAttemptEnd(Lcom/android/server/wifi/ClientModeImpl;IIII)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/ClientModeImpl;->reportConnectionAttemptEnd(IIII)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreportConnectionAttemptStart(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;II)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/ClientModeImpl;->reportConnectionAttemptStart(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mretrieveConnectedNetworkDefaultGateway(Lcom/android/server/wifi/ClientModeImpl;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->retrieveConnectedNetworkDefaultGateway()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$msendConnectedState(Lcom/android/server/wifi/ClientModeImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->sendConnectedState()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendNetworkChangeBroadcast(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/NetworkInfo$DetailedState;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->sendNetworkChangeBroadcast(Landroid/net/NetworkInfo$DetailedState;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendNetworkChangeBroadcastWithCurrentState(Lcom/android/server/wifi/ClientModeImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->sendNetworkChangeBroadcastWithCurrentState()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetAssociationRejectionStatusInConfig(Lcom/android/server/wifi/ClientModeImpl;ILcom/android/server/wifi/AssocRejectEventInfo;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ClientModeImpl;->setAssociationRejectionStatusInConfig(ILcom/android/server/wifi/AssocRejectEventInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetIpClientManager(Lcom/android/server/wifi/ClientModeImpl;Lcom/android/wifi/x/android/net/ip/IpClientManager;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->setIpClientManager(Lcom/android/wifi/x/android/net/ip/IpClientManager;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetMulticastFilter(Lcom/android/server/wifi/ClientModeImpl;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->setMulticastFilter(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetSelectedRcoiForPasspoint(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->setSelectedRcoiForPasspoint(Landroid/net/wifi/WifiConfiguration;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetSuspendOptimizationsNative(Lcom/android/server/wifi/ClientModeImpl;IZ)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ClientModeImpl;->setSuspendOptimizationsNative(IZ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetTargetBssid(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ClientModeImpl;->setTargetBssid(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$msetupClientMode(Lcom/android/server/wifi/ClientModeImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->setupClientMode()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartIpClient(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;Z)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ClientModeImpl;->startIpClient(Landroid/net/wifi/WifiConfiguration;Z)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mstartWifiIPPacketOffload(Lcom/android/server/wifi/ClientModeImpl;ILandroid/net/KeepalivePacketData;I)I
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/ClientModeImpl;->startWifiIPPacketOffload(ILandroid/net/KeepalivePacketData;I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mstopClientMode(Lcom/android/server/wifi/ClientModeImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->stopClientMode()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopIpClient(Lcom/android/server/wifi/ClientModeImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->stopIpClient()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopWifiIPPacketOffload(Lcom/android/server/wifi/ClientModeImpl;I)I
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->stopWifiIPPacketOffload(I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$munwantedNetwork(Lcom/android/server/wifi/ClientModeImpl;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->unwantedNetwork(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateAssociatedMloLinksFromLinksInfoWhenBssFreqChanged(Lcom/android/server/wifi/ClientModeImpl;I)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->updateAssociatedMloLinksFromLinksInfoWhenBssFreqChanged(I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mupdateBlockListAffiliatedBssids(Lcom/android/server/wifi/ClientModeImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->updateBlockListAffiliatedBssids()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateCapabilities(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->updateCapabilities(Landroid/net/wifi/WifiConfiguration;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateCurrentConnectionInfo(Lcom/android/server/wifi/ClientModeImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->updateCurrentConnectionInfo()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateLayer2Information(Lcom/android/server/wifi/ClientModeImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->updateLayer2Information()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateLinkLayerStatsRssiAndScoreReport(Lcom/android/server/wifi/ClientModeImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->updateLinkLayerStatsRssiAndScoreReport()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateLinkLayerStatsRssiSpeedFrequencyCapabilities(Lcom/android/server/wifi/ClientModeImpl;JJ)Lcom/android/server/wifi/WifiLinkLayerStats;
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/ClientModeImpl;->updateLinkLayerStatsRssiSpeedFrequencyCapabilities(JJ)Lcom/android/server/wifi/WifiLinkLayerStats;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mupdateLinkProperties(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/LinkProperties;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->updateLinkProperties(Landroid/net/LinkProperties;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateLinkedNetworks(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->updateLinkedNetworks(Landroid/net/wifi/WifiConfiguration;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateMloLinkStates(Lcom/android/server/wifi/ClientModeImpl;Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->updateMloLinkStates(Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetsIpClientCallbacksIndex()I
    .registers 1

    .line 0
    sget v0, Lcom/android/server/wifi/ClientModeImpl;->sIpClientCallbacksIndex:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfputsIpClientCallbacksIndex(I)V
    .registers 1

    .line 0
    sput p0, Lcom/android/server/wifi/ClientModeImpl;->sIpClientCallbacksIndex:I

    return-void
.end method

.method static bridge synthetic -$$Nest$smisValidBssid(Ljava/lang/String;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wifi/ClientModeImpl;->isValidBssid(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 683
    new-instance v0, Landroid/os/WorkSource;

    const/16 v1, 0x3f2

    invoke-direct {v0, v1}, Landroid/os/WorkSource;-><init>(I)V

    sput-object v0, Lcom/android/server/wifi/ClientModeImpl;->WIFI_WORK_SOURCE:Landroid/os/WorkSource;

    .line 732
    new-instance v0, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v0}, Landroid/net/NetworkRequest$Builder;-><init>()V

    .line 733
    invoke-virtual {v0}, Landroid/net/NetworkRequest$Builder;->clearCapabilities()Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    const/16 v1, 0xf

    .line 734
    invoke-virtual {v0, v1}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    const/16 v1, 0xc

    .line 735
    invoke-virtual {v0, v1}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 736
    invoke-virtual {v0, v1}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    .line 737
    invoke-virtual {v0}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/ClientModeImpl;->sNetworkRequestForInternet:Landroid/net/NetworkRequest;

    const/16 v0, 0x18

    .line 1012
    new-array v0, v0, [I

    fill-array-data v0, :array_34

    sput-object v0, Lcom/android/server/wifi/ClientModeImpl;->WIFI_MONITOR_EVENTS:[I

    return-void

    nop

    :array_34
    .array-data 4
        0x2402e
        0x2402d
        0x2402c
        0x2402b
        0x24007
        0x24034
        0x24033
        0x2403d
        0x2403e
        0x2403f
        0x24003
        0x24004
        0x24035
        0x24006
        0x2400f
        0x24010
        0x24047
        0x24048
        0x2402f
        0x24049
        0x2404a
        0x2404b
        0x2404c
        0x2404f
    .end array-data
.end method

.method public constructor <init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiScoreCard;Lcom/android/server/wifi/WifiStateTracker;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/hotspot2/PasspointManager;Lcom/android/server/wifi/WifiMonitor;Lcom/android/server/wifi/WifiDiagnostics;Lcom/android/server/wifi/WifiDataStall;Lcom/android/server/wifi/ScoringParams;Lcom/android/server/wifi/WifiThreadRunner;Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Lcom/android/server/wifi/WifiHealthMonitor;Lcom/android/server/wifi/ThroughputPredictor;Lcom/android/server/wifi/DeviceConfigFacade;Lcom/android/server/wifi/ScanRequestProxy;Lcom/android/server/wifi/ExtendedWifiInfo;Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/WifiBlocklistMonitor;Lcom/android/server/wifi/ConnectionFailureNotifier;Landroid/net/NetworkCapabilities;Lcom/android/server/wifi/WifiNetworkFactory;Lcom/android/server/wifi/UntrustedWifiNetworkFactory;Lcom/android/server/wifi/OemWifiNetworkFactory;Lcom/android/server/wifi/RestrictedWifiNetworkFactory;Lcom/android/server/wifi/MultiInternetManager;Lcom/android/server/wifi/WifiLastResortWatchdog;Lcom/android/server/wifi/WakeupController;Lcom/android/server/wifi/WifiLockManager;Lcom/android/server/wifi/FrameworkFacade;Landroid/os/Looper;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WrongPasswordNotifier;Lcom/android/server/wifi/WifiTrafficPoller;JLandroid/os/BatteryStatsManager;Lcom/android/server/wifi/SupplicantStateTracker;Lcom/android/server/wifi/MboOceController;Lcom/android/server/wifi/WifiCarrierInfoManager;Lcom/android/server/wifi/WifiPseudonymManager;Lcom/android/server/wifi/EapFailureNotifier;Lcom/android/server/wifi/SimRequiredNotifier;Lcom/android/server/wifi/WifiScoreReport;Lcom/android/server/wifi/WifiP2pConnection;Lcom/android/server/wifi/WifiGlobals;Ljava/lang/String;Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ClientModeImplMonitor;Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;Lcom/android/server/wifi/WifiNetworkSelector;Landroid/telephony/TelephonyManager;Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/WifiSettingsConfigStore;ZLcom/android/server/wifi/WifiNotificationManager;Lcom/android/server/wifi/WifiConnectivityHelper;Lcom/android/server/wifi/NetworkPreEvaluationManager;)V
    .registers 77

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p7

    move-object/from16 v3, p34

    move-object/from16 v4, p42

    move-object/from16 v5, p49

    .line 825
    const-string v6, "WifiClientModeImpl"

    move-object/from16 v7, p33

    invoke-direct {v0, v6, v7}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;-><init>(Ljava/lang/String;Landroid/os/Looper;)V

    const/4 v6, 0x0

    .line 235
    iput-boolean v6, v0, Lcom/android/server/wifi/ClientModeImpl;->mPreEvaluationActive:Z

    .line 237
    iput-boolean v6, v0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    .line 298
    iput-boolean v6, v0, Lcom/android/server/wifi/ClientModeImpl;->mScreenOn:Z

    .line 299
    iput-boolean v6, v0, Lcom/android/server/wifi/ClientModeImpl;->mIsDeviceIdle:Z

    .line 310
    iput-boolean v6, v0, Lcom/android/server/wifi/ClientModeImpl;->mFailedToResetMacAddress:Z

    const/4 v7, -0x1

    .line 311
    iput v7, v0, Lcom/android/server/wifi/ClientModeImpl;->mLastSignalLevel:I

    .line 312
    iput v7, v0, Lcom/android/server/wifi/ClientModeImpl;->mLastTxKbps:I

    .line 313
    iput v7, v0, Lcom/android/server/wifi/ClientModeImpl;->mLastRxKbps:I

    const/16 v8, -0x7f

    .line 314
    iput v8, v0, Lcom/android/server/wifi/ClientModeImpl;->mLastScanRssi:I

    .line 324
    iput v6, v0, Lcom/android/server/wifi/ClientModeImpl;->mPowerSaveDisableRequests:I

    .line 325
    iput-boolean v6, v0, Lcom/android/server/wifi/ClientModeImpl;->mIsUserSelected:Z

    .line 331
    iput-boolean v6, v0, Lcom/android/server/wifi/ClientModeImpl;->mIpProvisioningTimedOut:Z

    .line 337
    iput-boolean v6, v0, Lcom/android/server/wifi/ClientModeImpl;->mEnableRssiPolling:Z

    .line 338
    iput v6, v0, Lcom/android/server/wifi/ClientModeImpl;->mRssiPollToken:I

    .line 360
    new-instance v8, Ljava/lang/Object;

    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    iput-object v8, v0, Lcom/android/server/wifi/ClientModeImpl;->mDhcpResultsParcelableLock:Ljava/lang/Object;

    .line 361
    new-instance v8, Lcom/android/wifi/x/android/net/DhcpResultsParcelable;

    invoke-direct {v8}, Lcom/android/wifi/x/android/net/DhcpResultsParcelable;-><init>()V

    iput-object v8, v0, Lcom/android/server/wifi/ClientModeImpl;->mDhcpResultsParcelable:Lcom/android/wifi/x/android/net/DhcpResultsParcelable;

    .line 374
    iput-boolean v6, v0, Lcom/android/server/wifi/ClientModeImpl;->mIsAutoRoaming:Z

    .line 378
    iput-boolean v6, v0, Lcom/android/server/wifi/ClientModeImpl;->mIsLinkedNetworkRoaming:Z

    .line 381
    iput v6, v0, Lcom/android/server/wifi/ClientModeImpl;->mRoamFailCount:I

    .line 385
    const-string v8, "any"

    iput-object v8, v0, Lcom/android/server/wifi/ClientModeImpl;->mTargetBssid:Ljava/lang/String;

    .line 386
    iput v7, v0, Lcom/android/server/wifi/ClientModeImpl;->mTargetBand:I

    .line 391
    iput v7, v0, Lcom/android/server/wifi/ClientModeImpl;->mTargetNetworkId:I

    const/4 v8, 0x0

    .line 392
    iput-object v8, v0, Lcom/android/server/wifi/ClientModeImpl;->mTargetWifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    .line 393
    iput-object v8, v0, Lcom/android/server/wifi/ClientModeImpl;->mVcnManager:Landroid/net/vcn/VcnManager;

    .line 396
    new-instance v9, Landroid/util/ArraySet;

    invoke-direct {v9}, Landroid/util/ArraySet;-><init>()V

    iput-object v9, v0, Lcom/android/server/wifi/ClientModeImpl;->mEnabledTdlsPeers:Ljava/util/Set;

    .line 399
    new-instance v9, Landroid/util/Pair;

    const-wide/16 v10, 0x0

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-direct {v9, v12, v13}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v9, v0, Lcom/android/server/wifi/ClientModeImpl;->mNudFailureCounter:Landroid/util/Pair;

    .line 506
    iput v6, v0, Lcom/android/server/wifi/ClientModeImpl;->mRoamWatchdogCount:I

    .line 536
    iput v6, v0, Lcom/android/server/wifi/ClientModeImpl;->mConnectingWatchdogCount:I

    .line 634
    iput v6, v0, Lcom/android/server/wifi/ClientModeImpl;->mSuspendOptNeedsDisabled:I

    .line 651
    iput v6, v0, Lcom/android/server/wifi/ClientModeImpl;->mRunningBeaconCount:I

    .line 676
    iput-boolean v6, v0, Lcom/android/server/wifi/ClientModeImpl;->mSentHLPs:Z

    .line 678
    iput-boolean v6, v0, Lcom/android/server/wifi/ClientModeImpl;->mIpClientWithPreConnection:Z

    .line 709
    iput-object v8, v0, Lcom/android/server/wifi/ClientModeImpl;->mObituary:Lcom/android/server/wifi/util/StateMachineObituary;

    .line 716
    iput-boolean v6, v0, Lcom/android/server/wifi/ClientModeImpl;->mIsRestrictedNetworkDebug:Z

    .line 719
    iput v6, v0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkNotFoundEventCount:I

    .line 724
    iput-object v8, v0, Lcom/android/server/wifi/ClientModeImpl;->mActiveLocalOnlyDisconnectDialogHandle:Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    .line 730
    iput-boolean v6, v0, Lcom/android/server/wifi/ClientModeImpl;->mCurrentConnectionReportedCertificateExpired:Z

    .line 1679
    iput v6, v0, Lcom/android/server/wifi/ClientModeImpl;->mMessageHandlingStatus:I

    .line 1681
    iput v6, v0, Lcom/android/server/wifi/ClientModeImpl;->mOnTime:I

    .line 1682
    iput v6, v0, Lcom/android/server/wifi/ClientModeImpl;->mTxTime:I

    .line 1683
    iput v6, v0, Lcom/android/server/wifi/ClientModeImpl;->mRxTime:I

    .line 1685
    iput v6, v0, Lcom/android/server/wifi/ClientModeImpl;->mOnTimeScreenStateChange:I

    .line 1686
    iput-wide v10, v0, Lcom/android/server/wifi/ClientModeImpl;->mLastOntimeReportTimeStamp:J

    .line 1687
    iput-wide v10, v0, Lcom/android/server/wifi/ClientModeImpl;->mLastScreenStateChangeTimeStamp:J

    .line 1688
    iput v6, v0, Lcom/android/server/wifi/ClientModeImpl;->mOnTimeLastReport:I

    .line 1689
    iput v6, v0, Lcom/android/server/wifi/ClientModeImpl;->mTxTimeLastReport:I

    .line 1690
    iput v6, v0, Lcom/android/server/wifi/ClientModeImpl;->mRxTimeLastReport:I

    .line 1693
    iput-wide v10, v0, Lcom/android/server/wifi/ClientModeImpl;->mLastLinkLayerStatsUpdate:J

    .line 3793
    iput-object v8, v0, Lcom/android/server/wifi/ClientModeImpl;->mLastL2KeyAndGroupHint:Landroid/util/Pair;

    .line 9094
    iput-boolean v6, v0, Lcom/android/server/wifi/ClientModeImpl;->mHasQuit:Z

    move-object/from16 v9, p2

    .line 826
    iput-object v9, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    move-object/from16 v9, p3

    .line 827
    iput-object v9, v0, Lcom/android/server/wifi/ClientModeImpl;->mClock:Lcom/android/server/wifi/Clock;

    move-object/from16 v9, p4

    .line 828
    iput-object v9, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    .line 829
    iput-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    move-object/from16 v9, p32

    .line 830
    iput-object v9, v0, Lcom/android/server/wifi/ClientModeImpl;->mFacade:Lcom/android/server/wifi/FrameworkFacade;

    .line 831
    iput-object v3, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    move-object/from16 v10, p35

    .line 832
    iput-object v10, v0, Lcom/android/server/wifi/ClientModeImpl;->mWrongPasswordNotifier:Lcom/android/server/wifi/WrongPasswordNotifier;

    move-wide/from16 v10, p37

    .line 833
    iput-wide v10, v0, Lcom/android/server/wifi/ClientModeImpl;->mId:J

    move-object/from16 v10, p44

    .line 834
    iput-object v10, v0, Lcom/android/server/wifi/ClientModeImpl;->mEapFailureNotifier:Lcom/android/server/wifi/EapFailureNotifier;

    move-object/from16 v10, p45

    .line 835
    iput-object v10, v0, Lcom/android/server/wifi/ClientModeImpl;->mSimRequiredNotifier:Lcom/android/server/wifi/SimRequiredNotifier;

    move-object/from16 v10, p36

    .line 836
    iput-object v10, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiTrafficPoller:Lcom/android/server/wifi/WifiTrafficPoller;

    move-object/from16 v10, p41

    .line 837
    iput-object v10, v0, Lcom/android/server/wifi/ClientModeImpl;->mMboOceController:Lcom/android/server/wifi/MboOceController;

    .line 838
    iput-object v4, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    move-object/from16 v10, p43

    .line 839
    iput-object v10, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiPseudonymManager:Lcom/android/server/wifi/WifiPseudonymManager;

    move-object/from16 v10, p52

    .line 840
    iput-object v10, v0, Lcom/android/server/wifi/ClientModeImpl;->mBroadcastQueue:Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;

    .line 841
    sget-object v10, Landroid/net/NetworkInfo$DetailedState;->DISCONNECTED:Landroid/net/NetworkInfo$DetailedState;

    iput-object v10, v0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgentState:Landroid/net/NetworkInfo$DetailedState;

    move-object/from16 v10, p39

    .line 843
    iput-object v10, v0, Lcom/android/server/wifi/ClientModeImpl;->mBatteryStatsManager:Landroid/os/BatteryStatsManager;

    move-object/from16 v10, p5

    .line 844
    iput-object v10, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiStateTracker:Lcom/android/server/wifi/WifiStateTracker;

    move-object/from16 v10, p6

    .line 846
    iput-object v10, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 847
    iput-object v2, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    move-object/from16 v10, p8

    .line 849
    iput-object v10, v0, Lcom/android/server/wifi/ClientModeImpl;->mPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

    move-object/from16 v10, p9

    .line 851
    iput-object v10, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    move-object/from16 v10, p10

    .line 852
    iput-object v10, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

    move-object/from16 v10, p11

    .line 853
    iput-object v10, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiDataStall:Lcom/android/server/wifi/WifiDataStall;

    move-object/from16 v10, p16

    .line 854
    iput-object v10, v0, Lcom/android/server/wifi/ClientModeImpl;->mThroughputPredictor:Lcom/android/server/wifi/ThroughputPredictor;

    move-object/from16 v10, p17

    .line 855
    iput-object v10, v0, Lcom/android/server/wifi/ClientModeImpl;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    move-object/from16 v11, p19

    .line 857
    iput-object v11, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    move-object/from16 v12, p40

    .line 858
    iput-object v12, v0, Lcom/android/server/wifi/ClientModeImpl;->mSupplicantStateTracker:Lcom/android/server/wifi/SupplicantStateTracker;

    move-object/from16 v12, p20

    .line 859
    iput-object v12, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    move-object/from16 v12, p21

    .line 860
    iput-object v12, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    move-object/from16 v12, p22

    .line 861
    iput-object v12, v0, Lcom/android/server/wifi/ClientModeImpl;->mConnectionFailureNotifier:Lcom/android/server/wifi/ConnectionFailureNotifier;

    .line 863
    new-instance v12, Landroid/net/LinkProperties;

    invoke-direct {v12}, Landroid/net/LinkProperties;-><init>()V

    iput-object v12, v0, Lcom/android/server/wifi/ClientModeImpl;->mLinkProperties:Landroid/net/LinkProperties;

    .line 864
    new-instance v12, Lcom/android/server/wifi/ClientModeImpl$McastLockManagerFilterController;

    invoke-direct {v12, v0}, Lcom/android/server/wifi/ClientModeImpl$McastLockManagerFilterController;-><init>(Lcom/android/server/wifi/ClientModeImpl;)V

    iput-object v12, v0, Lcom/android/server/wifi/ClientModeImpl;->mMcastLockManagerFilterController:Lcom/android/server/wifi/ClientModeImpl$McastLockManagerFilterController;

    .line 865
    const-class v12, Landroid/app/ActivityManager;

    invoke-virtual {v1, v12}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/app/ActivityManager;

    iput-object v12, v0, Lcom/android/server/wifi/ClientModeImpl;->mActivityManager:Landroid/app/ActivityManager;

    .line 867
    iput-object v8, v0, Lcom/android/server/wifi/ClientModeImpl;->mLastBssid:Ljava/lang/String;

    .line 868
    iput-boolean v6, v0, Lcom/android/server/wifi/ClientModeImpl;->mIpProvisioningTimedOut:Z

    .line 869
    iput v7, v0, Lcom/android/server/wifi/ClientModeImpl;->mLastNetworkId:I

    .line 870
    iput v7, v0, Lcom/android/server/wifi/ClientModeImpl;->mLastSubId:I

    .line 871
    iput-object v8, v0, Lcom/android/server/wifi/ClientModeImpl;->mLastSimBasedConnectionCarrierName:Ljava/lang/String;

    .line 872
    iput v7, v0, Lcom/android/server/wifi/ClientModeImpl;->mLastSignalLevel:I

    move-object/from16 v7, p12

    .line 874
    iput-object v7, v0, Lcom/android/server/wifi/ClientModeImpl;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    move-object/from16 v7, p13

    .line 875
    iput-object v7, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    move-object/from16 v12, p18

    .line 876
    iput-object v12, v0, Lcom/android/server/wifi/ClientModeImpl;->mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

    move-object/from16 v12, p46

    .line 877
    iput-object v12, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiScoreReport:Lcom/android/server/wifi/WifiScoreReport;

    move-object/from16 v12, p23

    .line 879
    iput-object v12, v0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkCapabilitiesFilter:Landroid/net/NetworkCapabilities;

    move-object/from16 v12, p24

    .line 880
    iput-object v12, v0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkFactory:Lcom/android/server/wifi/WifiNetworkFactory;

    move-object/from16 v12, p25

    .line 882
    iput-object v12, v0, Lcom/android/server/wifi/ClientModeImpl;->mUntrustedNetworkFactory:Lcom/android/server/wifi/UntrustedWifiNetworkFactory;

    move-object/from16 v12, p26

    .line 883
    iput-object v12, v0, Lcom/android/server/wifi/ClientModeImpl;->mOemWifiNetworkFactory:Lcom/android/server/wifi/OemWifiNetworkFactory;

    move-object/from16 v12, p27

    .line 884
    iput-object v12, v0, Lcom/android/server/wifi/ClientModeImpl;->mRestrictedWifiNetworkFactory:Lcom/android/server/wifi/RestrictedWifiNetworkFactory;

    move-object/from16 v12, p28

    .line 885
    iput-object v12, v0, Lcom/android/server/wifi/ClientModeImpl;->mMultiInternetManager:Lcom/android/server/wifi/MultiInternetManager;

    move-object/from16 v12, p29

    .line 887
    iput-object v12, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiLastResortWatchdog:Lcom/android/server/wifi/WifiLastResortWatchdog;

    move-object/from16 v12, p30

    .line 888
    iput-object v12, v0, Lcom/android/server/wifi/ClientModeImpl;->mWakeupController:Lcom/android/server/wifi/WakeupController;

    move-object/from16 v12, p31

    .line 889
    iput-object v12, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiLockManager:Lcom/android/server/wifi/WifiLockManager;

    move-object/from16 v12, p14

    .line 891
    iput-object v12, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    move-object/from16 v12, p15

    .line 892
    iput-object v12, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiHealthMonitor:Lcom/android/server/wifi/WifiHealthMonitor;

    move-object/from16 v12, p47

    .line 893
    iput-object v12, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiP2pConnection:Lcom/android/server/wifi/WifiP2pConnection;

    move-object/from16 v12, p48

    .line 894
    iput-object v12, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 896
    iput-object v5, v0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    move-object/from16 v13, p50

    .line 897
    iput-object v13, v0, Lcom/android/server/wifi/ClientModeImpl;->mClientModeManager:Lcom/android/server/wifi/ConcreteClientModeManager;

    move-object/from16 v13, p51

    .line 898
    iput-object v13, v0, Lcom/android/server/wifi/ClientModeImpl;->mCmiMonitor:Lcom/android/server/wifi/ClientModeImplMonitor;

    move-object/from16 v13, p54

    .line 899
    iput-object v13, v0, Lcom/android/server/wifi/ClientModeImpl;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    move-object/from16 v13, p56

    .line 900
    iput-object v13, v0, Lcom/android/server/wifi/ClientModeImpl;->mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    .line 901
    invoke-direct {v0}, Lcom/android/server/wifi/ClientModeImpl;->updateInterfaceCapabilities()V

    .line 902
    invoke-virtual/range {p55 .. p55}, Lcom/android/server/wifi/WifiInjector;->getWifiDeviceStateChangeManager()Lcom/android/server/wifi/WifiDeviceStateChangeManager;

    move-result-object v13

    iput-object v13, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiDeviceStateChangeManager:Lcom/android/server/wifi/WifiDeviceStateChangeManager;

    .line 904
    const-string v13, "power"

    invoke-virtual {v1, v13}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/os/PowerManager;

    const/4 v14, 0x1

    .line 906
    const-string v15, "WifiSuspend"

    invoke-virtual {v13, v14, v15}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v13

    iput-object v13, v0, Lcom/android/server/wifi/ClientModeImpl;->mSuspendWakeLock:Landroid/os/PowerManager$WakeLock;

    .line 907
    invoke-virtual {v13, v6}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    .line 909
    new-instance v13, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;

    invoke-direct {v13, v0, v8}, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;-><init>(Lcom/android/server/wifi/ClientModeImpl;Lcom/android/server/wifi/ClientModeImpl-IA;)V

    iput-object v13, v0, Lcom/android/server/wifi/ClientModeImpl;->mOnNetworkUpdateListener:Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;

    .line 910
    invoke-virtual {v2, v13}, Lcom/android/server/wifi/WifiConfigManager;->addOnNetworkUpdateListener(Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;)V

    .line 912
    new-instance v13, Lcom/android/server/wifi/ClientModeImpl$OnCarrierOffloadDisabledListener;

    invoke-direct {v13, v0, v8}, Lcom/android/server/wifi/ClientModeImpl$OnCarrierOffloadDisabledListener;-><init>(Lcom/android/server/wifi/ClientModeImpl;Lcom/android/server/wifi/ClientModeImpl-IA;)V

    iput-object v13, v0, Lcom/android/server/wifi/ClientModeImpl;->mOnCarrierOffloadDisabledListener:Lcom/android/server/wifi/ClientModeImpl$OnCarrierOffloadDisabledListener;

    .line 913
    invoke-virtual {v4, v13}, Lcom/android/server/wifi/WifiCarrierInfoManager;->addOnCarrierOffloadDisabledListener(Lcom/android/server/wifi/WifiCarrierInfoManager$OnCarrierOffloadDisabledListener;)V

    move-object/from16 v4, p53

    .line 916
    iput-object v4, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

    move-object/from16 v4, p55

    .line 917
    iput-object v4, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 918
    new-instance v8, Lcom/android/server/wifi/QosPolicyRequestHandler;

    .line 919
    invoke-virtual {v4}, Lcom/android/server/wifi/WifiInjector;->getWifiHandlerThread()Landroid/os/HandlerThread;

    move-result-object v13

    invoke-direct {v8, v5, v3, v0, v13}, Lcom/android/server/wifi/QosPolicyRequestHandler;-><init>(Ljava/lang/String;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/ClientModeImpl;Landroid/os/HandlerThread;)V

    iput-object v8, v0, Lcom/android/server/wifi/ClientModeImpl;->mQosPolicyRequestHandler:Lcom/android/server/wifi/QosPolicyRequestHandler;

    .line 921
    new-instance v8, Lcom/android/server/wifi/RssiMonitor;

    new-instance v13, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda0;

    invoke-direct {v13, v0}, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/ClientModeImpl;)V

    move-object/from16 p24, v3

    move-object/from16 p25, v5

    move-object/from16 p22, v7

    move-object/from16 p20, v8

    move-object/from16 p27, v10

    move-object/from16 p23, v11

    move-object/from16 p21, v12

    move-object/from16 p26, v13

    invoke-direct/range {p20 .. p27}, Lcom/android/server/wifi/RssiMonitor;-><init>(Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/WifiThreadRunner;Landroid/net/wifi/WifiInfo;Lcom/android/server/wifi/WifiNative;Ljava/lang/String;Ljava/lang/Runnable;Lcom/android/server/wifi/DeviceConfigFacade;)V

    move-object/from16 v3, p20

    iput-object v3, v0, Lcom/android/server/wifi/ClientModeImpl;->mRssiMonitor:Lcom/android/server/wifi/RssiMonitor;

    move/from16 v3, p57

    .line 929
    invoke-virtual {v0, v3}, Lcom/android/server/wifi/ClientModeImpl;->enableVerboseLogging(Z)V

    move-object/from16 v3, p58

    .line 931
    iput-object v3, v0, Lcom/android/server/wifi/ClientModeImpl;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    move-object/from16 v5, p59

    .line 932
    iput-object v5, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConnectivityHelper:Lcom/android/server/wifi/WifiConnectivityHelper;

    move-object/from16 v5, p60

    .line 933
    iput-object v5, v0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkPreEvaluationManager:Lcom/android/server/wifi/NetworkPreEvaluationManager;

    .line 934
    new-instance v5, Lcom/android/server/wifi/ClientModeImpl$1;

    invoke-direct {v5, v0}, Lcom/android/server/wifi/ClientModeImpl$1;-><init>(Lcom/android/server/wifi/ClientModeImpl;)V

    iput-object v5, v0, Lcom/android/server/wifi/ClientModeImpl;->mInsecureEapNetworkHandlerCallbacksImpl:Lcom/android/server/wifi/InsecureEapNetworkHandler$InsecureEapNetworkHandlerCallbacks;

    .line 957
    new-instance v5, Lcom/android/server/wifi/InsecureEapNetworkHandler;

    .line 963
    invoke-virtual {v4}, Lcom/android/server/wifi/WifiInjector;->getWifiDialogManager()Lcom/android/server/wifi/WifiDialogManager;

    move-result-object v7

    .line 964
    invoke-direct {v0}, Lcom/android/server/wifi/ClientModeImpl;->isTrustOnFirstUseSupported()Z

    move-result v8

    .line 965
    invoke-virtual/range {p48 .. p48}, Lcom/android/server/wifi/WifiGlobals;->isInsecureEnterpriseConfigurationAllowed()Z

    move-result v10

    iget-object v11, v0, Lcom/android/server/wifi/ClientModeImpl;->mInsecureEapNetworkHandlerCallbacksImpl:Lcom/android/server/wifi/InsecureEapNetworkHandler$InsecureEapNetworkHandlerCallbacks;

    .line 968
    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v12

    move-object/from16 p11, p34

    move-object/from16 p18, p49

    move-object/from16 p9, v1

    move-object/from16 p10, v2

    move-object/from16 p13, v3

    move-object/from16 p8, v5

    move-object/from16 p14, v7

    move/from16 p15, v8

    move-object/from16 p12, v9

    move/from16 p16, v10

    move-object/from16 p17, v11

    move-object/from16 p19, v12

    invoke-direct/range {p8 .. p19}, Lcom/android/server/wifi/InsecureEapNetworkHandler;-><init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/WifiNotificationManager;Lcom/android/server/wifi/WifiDialogManager;ZZLcom/android/server/wifi/InsecureEapNetworkHandler$InsecureEapNetworkHandlerCallbacks;Ljava/lang/String;Landroid/os/Handler;)V

    move-object/from16 v1, p8

    iput-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mInsecureEapNetworkHandler:Lcom/android/server/wifi/InsecureEapNetworkHandler;

    .line 970
    new-instance v1, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/ClientModeImpl;)V

    iput-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mPseudonymUpdatingListener:Lcom/android/server/wifi/WifiPseudonymManager$PseudonymUpdatingListener;

    .line 971
    invoke-virtual {v4}, Lcom/android/server/wifi/WifiInjector;->getApplicationQosPolicyRequestHandler()Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mApplicationQosPolicyRequestHandler:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;

    .line 973
    invoke-virtual/range {p1 .. p1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f050021

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    .line 975
    new-instance v2, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;

    invoke-direct {v2, v0, v1}, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;-><init>(Lcom/android/server/wifi/ClientModeImpl;I)V

    iput-object v2, v0, Lcom/android/server/wifi/ClientModeImpl;->mConnectableState:Lcom/android/wifi/x/com/android/internal/util/State;

    .line 976
    new-instance v2, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;

    invoke-direct {v2, v0, v1}, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;-><init>(Lcom/android/server/wifi/ClientModeImpl;I)V

    iput-object v2, v0, Lcom/android/server/wifi/ClientModeImpl;->mConnectingOrConnectedState:Lcom/android/wifi/x/com/android/internal/util/State;

    .line 977
    new-instance v2, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;

    invoke-direct {v2, v0, v1}, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;-><init>(Lcom/android/server/wifi/ClientModeImpl;I)V

    iput-object v2, v0, Lcom/android/server/wifi/ClientModeImpl;->mL2ConnectingState:Lcom/android/wifi/x/com/android/internal/util/State;

    .line 978
    new-instance v2, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;

    invoke-direct {v2, v0, v1}, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;-><init>(Lcom/android/server/wifi/ClientModeImpl;I)V

    iput-object v2, v0, Lcom/android/server/wifi/ClientModeImpl;->mL2ConnectedState:Lcom/android/wifi/x/com/android/internal/util/State;

    .line 979
    new-instance v2, Lcom/android/server/wifi/ClientModeImpl$WaitBeforeL3ProvisioningState;

    invoke-direct {v2, v0, v1}, Lcom/android/server/wifi/ClientModeImpl$WaitBeforeL3ProvisioningState;-><init>(Lcom/android/server/wifi/ClientModeImpl;I)V

    iput-object v2, v0, Lcom/android/server/wifi/ClientModeImpl;->mWaitBeforeL3ProvisioningState:Lcom/android/wifi/x/com/android/internal/util/State;

    .line 980
    new-instance v2, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;

    invoke-direct {v2, v0, v1}, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;-><init>(Lcom/android/server/wifi/ClientModeImpl;I)V

    iput-object v2, v0, Lcom/android/server/wifi/ClientModeImpl;->mL3ProvisioningState:Lcom/android/wifi/x/com/android/internal/util/State;

    .line 981
    new-instance v2, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;

    invoke-direct {v2, v0, v1}, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;-><init>(Lcom/android/server/wifi/ClientModeImpl;I)V

    iput-object v2, v0, Lcom/android/server/wifi/ClientModeImpl;->mL3ConnectedState:Lcom/android/wifi/x/com/android/internal/util/State;

    .line 982
    new-instance v2, Lcom/android/server/wifi/ClientModeImpl$RoamingState;

    invoke-direct {v2, v0, v1}, Lcom/android/server/wifi/ClientModeImpl$RoamingState;-><init>(Lcom/android/server/wifi/ClientModeImpl;I)V

    iput-object v2, v0, Lcom/android/server/wifi/ClientModeImpl;->mRoamingState:Lcom/android/wifi/x/com/android/internal/util/State;

    .line 983
    new-instance v2, Lcom/android/server/wifi/ClientModeImpl$DisconnectedState;

    invoke-direct {v2, v0, v1}, Lcom/android/server/wifi/ClientModeImpl$DisconnectedState;-><init>(Lcom/android/server/wifi/ClientModeImpl;I)V

    iput-object v2, v0, Lcom/android/server/wifi/ClientModeImpl;->mDisconnectedState:Lcom/android/wifi/x/com/android/internal/util/State;

    .line 986
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mConnectableState:Lcom/android/wifi/x/com/android/internal/util/State;

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 987
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mConnectingOrConnectedState:Lcom/android/wifi/x/com/android/internal/util/State;

    iget-object v2, v0, Lcom/android/server/wifi/ClientModeImpl;->mConnectableState:Lcom/android/wifi/x/com/android/internal/util/State;

    invoke-virtual {v0, v1, v2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 988
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mL2ConnectingState:Lcom/android/wifi/x/com/android/internal/util/State;

    iget-object v2, v0, Lcom/android/server/wifi/ClientModeImpl;->mConnectingOrConnectedState:Lcom/android/wifi/x/com/android/internal/util/State;

    invoke-virtual {v0, v1, v2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 989
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mL2ConnectedState:Lcom/android/wifi/x/com/android/internal/util/State;

    iget-object v2, v0, Lcom/android/server/wifi/ClientModeImpl;->mConnectingOrConnectedState:Lcom/android/wifi/x/com/android/internal/util/State;

    invoke-virtual {v0, v1, v2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 990
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mWaitBeforeL3ProvisioningState:Lcom/android/wifi/x/com/android/internal/util/State;

    iget-object v2, v0, Lcom/android/server/wifi/ClientModeImpl;->mL2ConnectedState:Lcom/android/wifi/x/com/android/internal/util/State;

    invoke-virtual {v0, v1, v2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 991
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mL3ProvisioningState:Lcom/android/wifi/x/com/android/internal/util/State;

    iget-object v2, v0, Lcom/android/server/wifi/ClientModeImpl;->mL2ConnectedState:Lcom/android/wifi/x/com/android/internal/util/State;

    invoke-virtual {v0, v1, v2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 992
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mL3ConnectedState:Lcom/android/wifi/x/com/android/internal/util/State;

    iget-object v2, v0, Lcom/android/server/wifi/ClientModeImpl;->mL2ConnectedState:Lcom/android/wifi/x/com/android/internal/util/State;

    invoke-virtual {v0, v1, v2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 993
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mRoamingState:Lcom/android/wifi/x/com/android/internal/util/State;

    iget-object v2, v0, Lcom/android/server/wifi/ClientModeImpl;->mL2ConnectedState:Lcom/android/wifi/x/com/android/internal/util/State;

    invoke-virtual {v0, v1, v2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 996
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mDisconnectedState:Lcom/android/wifi/x/com/android/internal/util/State;

    iget-object v2, v0, Lcom/android/server/wifi/ClientModeImpl;->mConnectableState:Lcom/android/wifi/x/com/android/internal/util/State;

    invoke-virtual {v0, v1, v2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 999
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mDisconnectedState:Lcom/android/wifi/x/com/android/internal/util/State;

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->setInitialState(Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 1001
    invoke-virtual {v0, v6}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->setLogOnlyTransitions(Z)V

    .line 1004
    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->start()V

    .line 1007
    invoke-virtual {v0}, Lcom/android/server/wifi/ClientModeImpl;->onRoleChanged()V

    .line 1009
    invoke-direct {v0}, Lcom/android/server/wifi/ClientModeImpl;->updateCurrentConnectionInfo()V

    return-void
.end method

.method static synthetic access$000(Lcom/android/server/wifi/ClientModeImpl;IIILjava/lang/Object;)V
    .registers 5

    .line 212
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(IIILjava/lang/Object;)V

    return-void
.end method

.method static synthetic access$100(Lcom/android/server/wifi/ClientModeImpl;II)V
    .registers 3

    .line 212
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V

    return-void
.end method

.method static synthetic access$1000(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)V
    .registers 2

    .line 212
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logi(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1100(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)V
    .registers 2

    .line 212
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logi(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1200(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)V
    .registers 2

    .line 212
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logi(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1300(Lcom/android/server/wifi/ClientModeImpl;II)V
    .registers 3

    .line 212
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V

    return-void
.end method

.method static synthetic access$1400(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)V
    .registers 2

    .line 212
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logw(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1500(Lcom/android/server/wifi/ClientModeImpl;II)V
    .registers 3

    .line 212
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V

    return-void
.end method

.method static synthetic access$1600(Lcom/android/server/wifi/ClientModeImpl;II)V
    .registers 3

    .line 212
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V

    return-void
.end method

.method static synthetic access$1700(Lcom/android/server/wifi/ClientModeImpl;I)V
    .registers 2

    .line 212
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$1800(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)V
    .registers 2

    .line 212
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logw(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1900(Lcom/android/server/wifi/ClientModeImpl;II)V
    .registers 3

    .line 212
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V

    return-void
.end method

.method static synthetic access$200(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)V
    .registers 2

    .line 212
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logi(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2000(Lcom/android/server/wifi/ClientModeImpl;II)V
    .registers 3

    .line 212
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V

    return-void
.end method

.method static synthetic access$2100(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)V
    .registers 2

    .line 212
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logw(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2200(Lcom/android/server/wifi/ClientModeImpl;II)V
    .registers 3

    .line 212
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V

    return-void
.end method

.method static synthetic access$2300(Lcom/android/server/wifi/ClientModeImpl;II)V
    .registers 3

    .line 212
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V

    return-void
.end method

.method static synthetic access$2400(Lcom/android/server/wifi/ClientModeImpl;II)V
    .registers 3

    .line 212
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V

    return-void
.end method

.method static synthetic access$2500(Lcom/android/server/wifi/ClientModeImpl;I)V
    .registers 2

    .line 212
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$2600(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)V
    .registers 2

    .line 212
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logw(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2700(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)V
    .registers 2

    .line 212
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logw(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2800(Lcom/android/server/wifi/ClientModeImpl;I)V
    .registers 2

    .line 212
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$2900(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)V
    .registers 2

    .line 212
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logi(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Lcom/android/server/wifi/ClientModeImpl;II)V
    .registers 3

    .line 212
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V

    return-void
.end method

.method static synthetic access$3000(Lcom/android/server/wifi/ClientModeImpl;I)V
    .registers 2

    .line 212
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$3100(Lcom/android/server/wifi/ClientModeImpl;II)V
    .registers 3

    .line 212
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V

    return-void
.end method

.method static synthetic access$3200(Lcom/android/server/wifi/ClientModeImpl;II)V
    .registers 3

    .line 212
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V

    return-void
.end method

.method static synthetic access$400(Lcom/android/server/wifi/ClientModeImpl;II)V
    .registers 3

    .line 212
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V

    return-void
.end method

.method static synthetic access$500(Lcom/android/server/wifi/ClientModeImpl;II)V
    .registers 3

    .line 212
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V

    return-void
.end method

.method static synthetic access$600(Lcom/android/server/wifi/ClientModeImpl;II)V
    .registers 3

    .line 212
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V

    return-void
.end method

.method static synthetic access$700(Lcom/android/server/wifi/ClientModeImpl;II)V
    .registers 3

    .line 212
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V

    return-void
.end method

.method static synthetic access$800(Lcom/android/server/wifi/ClientModeImpl;II)V
    .registers 3

    .line 212
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V

    return-void
.end method

.method static synthetic access$900(Lcom/android/server/wifi/ClientModeImpl;II)V
    .registers 3

    .line 212
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V

    return-void
.end method

.method private addPasspointInfoToLinkProperties(Landroid/net/LinkProperties;)V
    .registers 5

    .line 9060
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_58

    .line 9063
    :cond_7
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-eqz v0, :cond_58

    .line 9064
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v1

    if-nez v1, :cond_14

    goto :goto_58

    .line 9067
    :cond_14
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastBssid:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/ScanRequestProxy;->getScanResult(Ljava/lang/String;)Landroid/net/wifi/ScanResult;

    move-result-object v1

    if-nez v1, :cond_1f

    goto :goto_58

    .line 9072
    :cond_1f
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

    invoke-virtual {v2, v1}, Lcom/android/server/wifi/hotspot2/PasspointManager;->getVenueUrl(Landroid/net/wifi/ScanResult;)Ljava/net/URL;

    move-result-object v1

    .line 9075
    new-instance v2, Landroid/net/CaptivePortalData$Builder;

    invoke-direct {v2}, Landroid/net/CaptivePortalData$Builder;-><init>()V

    iget-object v0, v0, Landroid/net/wifi/WifiConfiguration;->providerFriendlyName:Ljava/lang/String;

    .line 9076
    invoke-virtual {v2, v0}, Landroid/net/CaptivePortalData$Builder;->setVenueFriendlyName(Ljava/lang/CharSequence;)Landroid/net/CaptivePortalData$Builder;

    move-result-object v0

    const/4 v2, 0x1

    if-eqz v1, :cond_3e

    .line 9080
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Landroid/net/CaptivePortalData$Builder;->setVenueInfoUrl(Landroid/net/Uri;I)Landroid/net/CaptivePortalData$Builder;

    .line 9085
    :cond_3e
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mTermsAndConditionsUrl:Ljava/net/URL;

    if-eqz p0, :cond_51

    .line 9087
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    .line 9086
    invoke-virtual {v0, p0, v2}, Landroid/net/CaptivePortalData$Builder;->setUserPortalUrl(Landroid/net/Uri;I)Landroid/net/CaptivePortalData$Builder;

    move-result-object p0

    .line 9088
    invoke-virtual {p0, v2}, Landroid/net/CaptivePortalData$Builder;->setCaptive(Z)Landroid/net/CaptivePortalData$Builder;

    .line 9091
    :cond_51
    invoke-virtual {v0}, Landroid/net/CaptivePortalData$Builder;->build()Landroid/net/CaptivePortalData;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/net/LinkProperties;->setCaptivePortalData(Landroid/net/CaptivePortalData;)V

    :cond_58
    :goto_58
    return-void
.end method

.method private canEnableTdls()Z
    .registers 4

    .line 2273
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNative;->getMaxSupportedConcurrentTdlsSessions(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-gez v0, :cond_c

    return v1

    .line 2277
    :cond_c
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mEnabledTdlsPeers:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    if-lt v2, v0, :cond_37

    .line 2278
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "canEnableTdls() returned false: maxTdlsSessionCount: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "EnabledTdlsPeers count: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mEnabledTdlsPeers:Ljava/util/Set;

    .line 2279
    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2278
    const-string v0, "WifiClientModeImpl"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_37
    return v1
.end method

.method private checkAbnormalConnectionFailureAndTakeBugReport(Ljava/lang/String;)V
    .registers 6

    .line 1999
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    invoke-virtual {v0}, Lcom/android/server/wifi/DeviceConfigFacade;->isAbnormalConnectionFailureBugreportEnabled()Z

    move-result v0

    if-eqz v0, :cond_38

    .line 2000
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiScoreCard;->detectAbnormalConnectionFailure(Ljava/lang/String;)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_38

    .line 2002
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Wi-Fi BugReport: abnormal "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/android/server/wifi/WifiHealthMonitor;->FAILURE_REASON_NAME:[Ljava/lang/String;

    aget-object v2, v1, p1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2004
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Detect abnormal "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object p1, v1, p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2006
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/WifiDiagnostics;->takeBugReport(Ljava/lang/String;Ljava/lang/String;)V

    :cond_38
    return-void
.end method

.method private checkAbnormalDisconnectionAndTakeBugReport()V
    .registers 6

    .line 2012
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    invoke-virtual {v0}, Lcom/android/server/wifi/DeviceConfigFacade;->isAbnormalDisconnectionBugreportEnabled()Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 2013
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiScoreCard;->detectAbnormalDisconnection(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_3a

    .line 2015
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Wi-Fi BugReport: abnormal "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/android/server/wifi/WifiHealthMonitor;->FAILURE_REASON_NAME:[Ljava/lang/String;

    aget-object v3, v2, v0

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2017
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Detect abnormal "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v0, v2, v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2019
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

    invoke-virtual {p0, v1, v0}, Lcom/android/server/wifi/WifiDiagnostics;->takeBugReport(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3a
    return-void
.end method

.method private checkAndHandleLinkedNetworkRoaming(Ljava/lang/String;)Z
    .registers 8

    .line 9239
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f020029

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_11

    return v1

    .line 9243
    :cond_11
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/ScanRequestProxy;->getScanResult(Ljava/lang/String;)Landroid/net/wifi/ScanResult;

    move-result-object v0

    if-nez v0, :cond_1a

    return v1

    .line 9248
    :cond_1a
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 9249
    invoke-virtual {v2, v0}, Lcom/android/server/wifi/WifiConfigManager;->getSavedNetworkForScanResult(Landroid/net/wifi/ScanResult;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v2

    if-eqz v2, :cond_55

    .line 9250
    iget-object v3, v2, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/util/BitSet;->get(I)Z

    move-result v3

    if-eqz v3, :cond_55

    iget v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastNetworkId:I

    iget v5, v2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-ne v3, v5, :cond_32

    goto :goto_55

    .line 9255
    :cond_32
    iput-boolean v4, p0, Lcom/android/server/wifi/ClientModeImpl;->mIsLinkedNetworkRoaming:Z

    .line 9256
    invoke-direct {p0, v2, p1}, Lcom/android/server/wifi/ClientModeImpl;->setTargetBssid(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Z

    .line 9257
    iget v1, v2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iput v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mTargetNetworkId:I

    .line 9258
    iput-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mTargetWifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    const/4 v1, -0x1

    .line 9259
    iput v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastNetworkId:I

    .line 9260
    sget-object v1, Landroid/net/NetworkInfo$DetailedState;->CONNECTING:Landroid/net/NetworkInfo$DetailedState;

    invoke-direct {p0, v1}, Lcom/android/server/wifi/ClientModeImpl;->sendNetworkChangeBroadcast(Landroid/net/NetworkInfo$DetailedState;)V

    .line 9261
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    iget v0, v0, Landroid/net/wifi/ScanResult;->frequency:I

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/ExtendedWifiInfo;->setFrequency(I)V

    .line 9262
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setBSSID(Ljava/lang/String;)V

    .line 9263
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->updateCurrentConnectionInfo()V

    return v4

    :cond_55
    :goto_55
    return v1
.end method

.method private checkIfNeedDisconnectSecondaryWifi()V
    .registers 4

    .line 9328
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isPrimary()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_66

    .line 9331
    :cond_7
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_66

    .line 9332
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 9333
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getActiveModeWarden()Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagerInRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v0

    if-eqz v0, :cond_66

    .line 9335
    invoke-virtual {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_66

    invoke-virtual {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->isSecondaryInternet()Z

    move-result v1

    if-eqz v1, :cond_66

    .line 9336
    invoke-virtual {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v1

    if-nez v1, :cond_2e

    goto :goto_66

    .line 9338
    :cond_2e
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->is5GHz()Z

    move-result v2

    if-eqz v2, :cond_3c

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v2}, Lcom/android/server/wifi/ExtendedWifiInfo;->is5GHz()Z

    move-result v2

    if-nez v2, :cond_58

    .line 9339
    :cond_3c
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->is6GHz()Z

    move-result v2

    if-eqz v2, :cond_4a

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v2}, Lcom/android/server/wifi/ExtendedWifiInfo;->is6GHz()Z

    move-result v2

    if-nez v2, :cond_58

    .line 9340
    :cond_4a
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->is24GHz()Z

    move-result v1

    if-eqz v1, :cond_66

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->is24GHz()Z

    move-result v1

    if-eqz v1, :cond_66

    .line 9341
    :cond_58
    iget-boolean p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_63

    .line 9342
    const-string p0, "WifiClientModeImpl"

    const-string v1, "The master wifi and secondary wifi are at the same band, disconnect the secondary wifi"

    invoke-static {p0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 9345
    :cond_63
    invoke-virtual {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->disconnect()V

    :cond_66
    :goto_66
    return-void
.end method

.method private cleanWifiScore()V
    .registers 4

    .line 3143
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/ExtendedWifiInfo;->setLostTxPacketsPerSecond(D)V

    .line 3144
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/ExtendedWifiInfo;->setSuccessfulTxPacketsPerSecond(D)V

    .line 3145
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/ExtendedWifiInfo;->setRetriedTxPacketsRate(D)V

    .line 3146
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/ExtendedWifiInfo;->setSuccessfulRxPacketsPerSecond(D)V

    .line 3147
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiScoreReport:Lcom/android/server/wifi/WifiScoreReport;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiScoreReport;->reset()V

    const/4 v0, 0x0

    .line 3148
    iput-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastLinkLayerStats:Lcom/android/server/wifi/WifiLinkLayerStats;

    .line 3149
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isPrimary()Z

    move-result v0

    if-eqz v0, :cond_29

    .line 3150
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiMetrics;->resetWifiUnusableEvent()V

    .line 3152
    :cond_29
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->updateCurrentConnectionInfo()V

    return-void
.end method

.method private cleanupUserDisconnectDialog()V
    .registers 2

    .line 2101
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mActiveLocalOnlyDisconnectDialogHandle:Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    if-eqz v0, :cond_a

    .line 2102
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->dismissDialog()V

    const/4 v0, 0x0

    .line 2103
    iput-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mActiveLocalOnlyDisconnectDialogHandle:Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    :cond_a
    return-void
.end method

.method private clearLinkProperties()V
    .registers 3

    .line 3191
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mDhcpResultsParcelableLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3192
    :try_start_3
    new-instance v1, Lcom/android/wifi/x/android/net/DhcpResultsParcelable;

    invoke-direct {v1}, Lcom/android/wifi/x/android/net/DhcpResultsParcelable;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mDhcpResultsParcelable:Lcom/android/wifi/x/android/net/DhcpResultsParcelable;

    .line 3193
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_1a

    .line 3196
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-virtual {v0}, Landroid/net/LinkProperties;->clear()V

    .line 3197
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    if-eqz v0, :cond_19

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-virtual {v0, p0}, Landroid/net/NetworkAgent;->sendLinkProperties(Landroid/net/LinkProperties;)V

    :cond_19
    return-void

    :catchall_1a
    move-exception p0

    .line 3193
    :try_start_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_1b .. :try_end_1c} :catchall_1a

    throw p0
.end method

.method private clearMloLinkStates()V
    .registers 3

    .line 3662
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getAffiliatedMloLinks()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/MloLink;

    const/4 v1, 0x1

    .line 3663
    invoke-virtual {v0, v1}, Landroid/net/wifi/MloLink;->setState(I)V

    goto :goto_a

    :cond_1b
    return-void
.end method

.method private configureRandomizedMacAddress(Landroid/net/wifi/WifiConfiguration;)V
    .registers 7

    if-nez p1, :cond_c

    .line 4656
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object p0

    const-string p1, "No config to change MAC address to"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 4659
    :cond_c
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNative;->getMacAddress(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4660
    invoke-static {v0}, Lcom/android/server/wifi/util/NativeUtil;->getMacAddressOrNull(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v1

    .line 4661
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 4662
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isSecondaryInternet()Z

    move-result v3

    if-eqz v3, :cond_2a

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mClientModeManager:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {v3}, Lcom/android/server/wifi/ConcreteClientModeManager;->isSecondaryInternetDbsAp()Z

    move-result v3

    if-eqz v3, :cond_2a

    const/4 v3, 0x1

    goto :goto_2b

    :cond_2a
    const/4 v3, 0x0

    .line 4661
    :goto_2b
    invoke-virtual {v2, p1, v3}, Lcom/android/server/wifi/WifiConfigManager;->getRandomizedMacAndUpdateIfNeeded(Landroid/net/wifi/WifiConfiguration;Z)Landroid/net/MacAddress;

    move-result-object v2

    .line 4663
    invoke-static {v2}, Landroid/net/wifi/WifiConfiguration;->isValidMacAddressForRandomization(Landroid/net/MacAddress;)Z

    move-result v3

    if-nez v3, :cond_3f

    .line 4664
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Config generated an invalid MAC address"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 4665
    :cond_3f
    invoke-static {v2, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4f

    .line 4666
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object p0

    const-string p1, "No changes in MAC address"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 4668
    :cond_4f
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    const/16 v4, 0x11

    invoke-virtual {v1, v3, v4, p1}, Lcom/android/server/wifi/WifiMetrics;->logStaEvent(Ljava/lang/String;ILandroid/net/wifi/WifiConfiguration;)V

    .line 4669
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    .line 4670
    invoke-virtual {v1, v3, v2}, Lcom/android/server/wifi/WifiNative;->setStaMacAddress(Ljava/lang/String;Landroid/net/MacAddress;)Z

    move-result v1

    if-eqz v1, :cond_69

    .line 4672
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget v4, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v3, v4, v2}, Lcom/android/server/wifi/WifiNative;->removeNetworkCachedDataIfNeeded(ILandroid/net/MacAddress;)V

    .line 4674
    :cond_69
    iget-boolean v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v3, :cond_a2

    .line 4675
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object p0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "ConnectedMacRandomization SSID("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getPrintableSsid()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "). setMacAddress("

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4676
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ") from "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " = "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 4675
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a2
    return-void
.end method

.method private connectToNetwork(Landroid/net/wifi/WifiConfiguration;)V
    .registers 6

    .line 4909
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f020075

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 4911
    const-string v0, "any"

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mTargetBssid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 4912
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->enableRoaming(Z)Z

    move-result v1

    if-nez v1, :cond_2f

    if-eqz v0, :cond_22

    .line 4914
    const-string v0, "enabled"

    goto :goto_24

    :cond_22
    const-string v0, "disabled"

    :goto_24
    const-string v1, "Failed to change roaming to "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4913
    const-string v1, "WifiClientModeImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2f
    const/4 v0, 0x0

    if-eqz p1, :cond_63

    .line 4917
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v1, v2, p1}, Lcom/android/server/wifi/WifiNative;->connectToNetwork(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;)Z

    move-result v1

    if-eqz v1, :cond_63

    .line 4919
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 4920
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidateSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v3

    .line 4919
    invoke-virtual {v1, v2, v3}, Lcom/android/server/wifi/WifiConfigManager;->setNetworkLastUsedSecurityParams(ILandroid/net/wifi/SecurityParams;)Z

    .line 4921
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiLastResortWatchdog:Lcom/android/server/wifi/WifiLastResortWatchdog;

    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiLastResortWatchdog;->noteStartConnectTime(I)V

    .line 4922
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    const/16 v3, 0xb

    invoke-virtual {v1, v2, v3, p1}, Lcom/android/server/wifi/WifiMetrics;->logStaEvent(Ljava/lang/String;ILandroid/net/wifi/WifiConfiguration;)V

    .line 4923
    iput-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIsAutoRoaming:Z

    .line 4924
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mL2ConnectingState:Lcom/android/wifi/x/com/android/internal/util/State;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    return-void

    .line 4926
    :cond_63
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "CMD_START_CONNECT Failed to start connection to network "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->loge(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 4927
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mTargetWifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    .line 4928
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->stopIpClient()V

    const/4 p1, 0x5

    const/4 v1, 0x1

    .line 4929
    invoke-direct {p0, p1, v1, v0, v0}, Lcom/android/server/wifi/ClientModeImpl;->reportConnectionAttemptEnd(IIII)V

    return-void
.end method

.method private connectToUserSelectNetwork(IIZLjava/lang/String;Ljava/lang/String;)V
    .registers 14

    .line 1545
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v0, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result v0

    if-nez v0, :cond_10

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 1546
    invoke-virtual {v0, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSetupWizardPermission(I)Z

    move-result v0

    if-eqz v0, :cond_13

    :cond_10
    const/4 v0, 0x1

    .line 1547
    iput-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIsUserSelected:Z

    .line 1549
    :cond_13
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "connectToUserSelectNetwork netId "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", uid "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", package "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, ", forceReconnect = "

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p4, ", isUserSelected = "

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p4, p0, Lcom/android/server/wifi/ClientModeImpl;->mIsUserSelected:Z

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p4, ", attributionTag = "

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p0, p4}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    .line 1552
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->updateSaeAutoUpgradeFlagForUserSelectNetwork(I)V

    .line 1553
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object p4

    if-nez p3, :cond_71

    .line 1554
    iget p3, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastNetworkId:I

    if-eq p3, p1, :cond_5f

    iget p3, p0, Lcom/android/server/wifi/ClientModeImpl;->mTargetNetworkId:I

    if-ne p3, p1, :cond_71

    .line 1557
    :cond_5f
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "connectToUserSelectNetwork already connecting/connected="

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logi(Ljava/lang/String;)V

    return-void

    .line 1558
    :cond_71
    iget-boolean p3, p0, Lcom/android/server/wifi/ClientModeImpl;->mIsUserSelected:Z

    if-eqz p3, :cond_be

    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->shouldDropConnectionRequest(I)Z

    move-result p3

    if-eqz p3, :cond_be

    .line 1559
    const-string p2, "connectToUserSelectNetwork this network is disabled by admin."

    invoke-virtual {p0, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logi(Ljava/lang/String;)V

    .line 1560
    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    .line 1561
    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    const p3, 0x7f08006b

    invoke-virtual {p2, p3}, Landroid/net/wifi/WifiContext;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 1562
    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const p3, 0x7f08006a

    invoke-virtual {p2, p3, p1}, Landroid/net/wifi/WifiContext;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 1564
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    const p2, 0x7f080069

    invoke-virtual {p1, p2}, Landroid/net/wifi/WifiContext;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 1565
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiDialogManager()Lcom/android/server/wifi/WifiDialogManager;

    move-result-object v0

    new-instance v6, Lcom/android/server/wifi/ClientModeImpl$2;

    invoke-direct {v6, p0}, Lcom/android/server/wifi/ClientModeImpl$2;-><init>(Lcom/android/server/wifi/ClientModeImpl;)V

    iget-object v7, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual/range {v0 .. v7}, Lcom/android/server/wifi/WifiDialogManager;->createLegacySimpleDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;Lcom/android/server/wifi/WifiThreadRunner;)Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    move-result-object p0

    .line 1587
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->launchDialog()V

    return-void

    .line 1615
    :cond_be
    invoke-direct {p0, p4, p5, p1, p2}, Lcom/android/server/wifi/ClientModeImpl;->continueConnectToUserSelectNetwork(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;II)V

    return-void
.end method

.method private considerChangingFirmwareRoaming()V
    .registers 5

    .line 8951
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mClientModeManager:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    const-string v2, "Idle mode changed: iface "

    const-string v3, "WifiClientModeImpl"

    if-eq v0, v1, :cond_29

    .line 8952
    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_bb

    .line 8953
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " is not primary."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 8957
    :cond_29
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->isDisableFirmwareRoamingInIdleMode()Z

    move-result v0

    if-eqz v0, :cond_a1

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConnectivityHelper:Lcom/android/server/wifi/WifiConnectivityHelper;

    .line 8958
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiConnectivityHelper;->isFirmwareRoamingSupported()Z

    move-result v0

    if-nez v0, :cond_3a

    goto :goto_a1

    .line 8966
    :cond_3a
    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIsDeviceIdle:Z

    if-eqz v0, :cond_61

    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mScreenOn:Z

    if-nez v0, :cond_61

    .line 8968
    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_5c

    .line 8969
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " disabling roaming"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5c
    const/4 v0, 0x0

    .line 8972
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->enableRoaming(Z)Z

    return-void

    .line 8978
    :cond_61
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-nez v0, :cond_6b

    .line 8980
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectingWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    :cond_6b
    if-eqz v0, :cond_75

    .line 8982
    invoke-direct {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->getClientRoleForMetrics(Landroid/net/wifi/WifiConfiguration;)I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_75

    goto :goto_bb

    .line 8986
    :cond_75
    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_8f

    .line 8987
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " enabling roaming"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 8990
    :cond_8f
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiRoamingModeManager()Lcom/android/server/wifi/b2b/WifiRoamingModeManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    .line 8991
    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object p0

    .line 8990
    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/b2b/WifiRoamingModeManager;->applyWifiRoamingMode(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 8960
    :cond_a1
    :goto_a1
    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_bb

    .line 8961
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " firmware roaming not supported"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_bb
    :goto_bb
    return-void
.end method

.method private continueConnectToUserSelectNetwork(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;II)V
    .registers 7

    .line 1621
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkFactory:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiNetworkFactory;->isConnectedToConfig(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 1622
    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIsUserSelected:Z

    if-eqz v0, :cond_15

    .line 1629
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    const/16 v1, 0x3f2

    invoke-virtual {v0, p1, v1}, Lcom/android/server/wifi/WifiConfigManager;->userTemporarilyDisabledNetwork(Ljava/lang/String;I)V

    .line 1639
    :cond_15
    iget-boolean p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mIsUserSelected:Z

    if-eqz p1, :cond_29

    const-string p1, "ATTRIBUTION_TAG_DISALLOW_CONNECT_CHOICE"

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_29

    const/4 p1, 0x0

    .line 1640
    iput-boolean p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mIsUserSelected:Z

    .line 1641
    const-string p1, "connectToUserSelectNetwork attributionTag override to disable user selected"

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    .line 1643
    :cond_29
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-virtual {p1, p3}, Lcom/android/server/wifi/WifiConnectivityManager;->prepareForForcedConnection(I)V

    .line 1644
    invoke-static {p4}, Landroid/os/UserHandle;->getAppId(I)I

    move-result p1

    const/16 p2, 0x3e8

    if-ne p1, p2, :cond_3c

    .line 1645
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    const/4 p2, 0x1

    invoke-virtual {p1, p3, p2}, Lcom/android/server/wifi/WifiMetrics;->setNominatorForNetwork(II)V

    .line 1648
    :cond_3c
    const-string p1, "any"

    invoke-virtual {p0, p3, p4, p1}, Lcom/android/server/wifi/ClientModeImpl;->startConnectToNetwork(IILjava/lang/String;)V

    return-void
.end method

.method private convertDetailedStateToNetworkStateChangedCode(Landroid/net/NetworkInfo$DetailedState;)I
    .registers 2

    .line 3317
    sget-object p0, Lcom/android/server/wifi/ClientModeImpl$4;->$SwitchMap$android$net$NetworkInfo$DetailedState:[I

    invoke-virtual {p1}, Landroid/net/NetworkInfo$DetailedState;->ordinal()I

    move-result p1

    aget p0, p0, p1

    packed-switch p0, :pswitch_data_1e

    const/4 p0, -0x1

    return p0

    :pswitch_d
    const/16 p0, 0x8

    return p0

    :pswitch_10
    const/4 p0, 0x7

    return p0

    :pswitch_12
    const/4 p0, 0x6

    return p0

    :pswitch_14
    const/4 p0, 0x5

    return p0

    :pswitch_16
    const/4 p0, 0x4

    return p0

    :pswitch_18
    const/4 p0, 0x3

    return p0

    :pswitch_1a
    const/4 p0, 0x2

    return p0

    :pswitch_1c
    const/4 p0, 0x1

    return p0

    :pswitch_data_1e
    .packed-switch 0x1
        :pswitch_1c
        :pswitch_1a
        :pswitch_18
        :pswitch_16
        :pswitch_14
        :pswitch_12
        :pswitch_10
        :pswitch_d
    .end packed-switch
.end method

.method private convertToInternalDhcpOptions(Ljava/util/List;)Ljava/util/List;
    .registers 5

    .line 1271
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 1272
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_35

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/DhcpOption;

    .line 1273
    new-instance v1, Lcom/android/wifi/x/android/net/networkstack/aidl/dhcp/DhcpOption;

    invoke-direct {v1}, Lcom/android/wifi/x/android/net/networkstack/aidl/dhcp/DhcpOption;-><init>()V

    .line 1274
    invoke-virtual {v0}, Landroid/net/DhcpOption;->getType()B

    move-result v2

    iput-byte v2, v1, Lcom/android/wifi/x/android/net/networkstack/aidl/dhcp/DhcpOption;->type:B

    .line 1275
    invoke-virtual {v0}, Landroid/net/DhcpOption;->getValue()[B

    move-result-object v2

    if-eqz v2, :cond_31

    .line 1276
    invoke-virtual {v0}, Landroid/net/DhcpOption;->getValue()[B

    move-result-object v0

    .line 1277
    array-length v2, v0

    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    iput-object v0, v1, Lcom/android/wifi/x/android/net/networkstack/aidl/dhcp/DhcpOption;->value:[B

    .line 1279
    :cond_31
    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_35
    return-object p0
.end method

.method private convertToWifiBlocklistMonitorFailureReason(II)I
    .registers 7

    .line 0
    const/4 p0, 0x4

    const/4 v0, 0x5

    const/4 v1, 0x2

    if-eq p1, v1, :cond_29

    const/4 v2, 0x6

    const/4 v3, 0x3

    if-eq p1, v3, :cond_22

    const/4 p0, -0x1

    if-eq p1, v2, :cond_1d

    const/16 p2, 0xd

    if-eq p1, p2, :cond_1c

    const/16 p2, 0xa

    if-eq p1, p2, :cond_1a

    const/16 p2, 0xb

    if-eq p1, p2, :cond_19

    return p0

    :cond_19
    return v0

    :cond_1a
    const/4 p0, 0x7

    return p0

    :cond_1c
    return p2

    :cond_1d
    if-ne p2, v2, :cond_21

    const/16 p0, 0xc

    :cond_21
    return p0

    :cond_22
    if-ne p2, v3, :cond_25

    return v1

    :cond_25
    if-ne p2, p0, :cond_28

    return v3

    :cond_28
    return v2

    :cond_29
    if-ne p2, v0, :cond_2c

    const/4 p0, 0x0

    :cond_2c
    return p0
.end method

.method private createNetworkAgentSpecifier(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;Z)Landroid/net/wifi/WifiNetworkAgentSpecifier;
    .registers 5

    .line 5516
    new-instance v0, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v0, p1}, Landroid/net/wifi/WifiConfiguration;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    .line 5517
    iput-object p2, v0, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    .line 5519
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result p1

    invoke-static {p1}, Landroid/net/wifi/WifiNetworkSpecifier;->getBand(I)I

    move-result p1

    .line 5521
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isPrimary()Z

    move-result p2

    if-nez p2, :cond_31

    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {p2}, Lcom/android/server/wifi/WifiGlobals;->isSupportMultiInternetDual5G()Z

    move-result p2

    if-eqz p2, :cond_31

    const/4 p2, 0x2

    if-ne p1, p2, :cond_31

    .line 5523
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result p0

    const/16 p1, 0x14c8

    if-gt p0, p1, :cond_2f

    const/high16 p1, 0x20000000

    goto :goto_31

    :cond_2f
    const/high16 p1, 0x40000000    # 2.0f

    .line 5530
    :cond_31
    :goto_31
    new-instance p0, Landroid/net/wifi/WifiNetworkAgentSpecifier;

    invoke-direct {p0, v0, p1, p3}, Landroid/net/wifi/WifiNetworkAgentSpecifier;-><init>(Landroid/net/wifi/WifiConfiguration;IZ)V

    return-object p0
.end method

.method private deregisterForWifiMonitorEvents()V
    .registers 8

    .line 1049
    sget-object v0, Lcom/android/server/wifi/ClientModeImpl;->WIFI_MONITOR_EVENTS:[I

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_16

    aget v3, v0, v2

    .line 1050
    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v5, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v6

    invoke-virtual {v4, v5, v3, v6}, Lcom/android/server/wifi/WifiMonitor;->deregisterHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 1053
    :cond_16
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiMetrics;->deregisterForWifiMonitorEvents(Ljava/lang/String;)V

    .line 1054
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiLastResortWatchdog:Lcom/android/server/wifi/WifiLastResortWatchdog;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/WifiLastResortWatchdog;->deregisterForWifiMonitorEvents(Ljava/lang/String;)V

    return-void
.end method

.method private static dhcpResultsParcelableToString(Lcom/android/wifi/x/android/net/DhcpResultsParcelable;)Ljava/lang/String;
    .registers 3

    .line 2302
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "baseConfiguration "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2303
    iget-object v1, p0, Lcom/android/wifi/x/android/net/DhcpResultsParcelable;->baseConfiguration:Landroid/net/StaticIpConfiguration;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "leaseDuration "

    .line 2304
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/wifi/x/android/net/DhcpResultsParcelable;->leaseDuration:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "mtu "

    .line 2305
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/wifi/x/android/net/DhcpResultsParcelable;->mtu:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "serverAddress "

    .line 2306
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/wifi/x/android/net/DhcpResultsParcelable;->serverAddress:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "serverHostName "

    .line 2307
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/wifi/x/android/net/DhcpResultsParcelable;->serverHostName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "vendorInfo "

    .line 2308
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/wifi/x/android/net/DhcpResultsParcelable;->vendorInfo:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2309
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private doNetworkStatus(I)V
    .registers 3

    const v0, 0x20094

    .line 5974
    invoke-virtual {p0, v0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(II)V

    return-void
.end method

.method private findMatchingInfoElements(Ljava/lang/String;)Ljava/util/List;
    .registers 3

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 3397
    :cond_4
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ScanRequestProxy;->getScanResult(Ljava/lang/String;)Landroid/net/wifi/ScanResult;

    move-result-object p0

    if-eqz p0, :cond_18

    .line 3398
    iget-object p1, p0, Landroid/net/wifi/ScanResult;->informationElements:[Landroid/net/wifi/ScanResult$InformationElement;

    if-nez p1, :cond_11

    goto :goto_18

    .line 3401
    :cond_11
    iget-object p0, p0, Landroid/net/wifi/ScanResult;->informationElements:[Landroid/net/wifi/ScanResult$InformationElement;

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_18
    :goto_18
    return-object v0
.end method

.method private getCapabilities(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Landroid/net/NetworkCapabilities;
    .registers 9

    .line 5537
    new-instance v0, Landroid/net/NetworkCapabilities$Builder;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkCapabilitiesFilter:Landroid/net/NetworkCapabilities;

    invoke-direct {v0, v1}, Landroid/net/NetworkCapabilities$Builder;-><init>(Landroid/net/NetworkCapabilities;)V

    const/4 v1, 0x0

    .line 5541
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->setNetworkSpecifier(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkCapabilities$Builder;

    if-nez p1, :cond_12

    .line 5543
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object p0

    return-object p0

    .line 5546
    :cond_12
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->isTrusted()Z

    move-result v1

    const/16 v2, 0xe

    if-eqz v1, :cond_20

    .line 5547
    invoke-virtual {v0, v2}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    goto :goto_23

    .line 5549
    :cond_20
    invoke-virtual {v0, v2}, Landroid/net/NetworkCapabilities$Builder;->removeCapability(I)Landroid/net/NetworkCapabilities$Builder;

    .line 5552
    :goto_23
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->isRestricted()Z

    move-result v1

    const/16 v3, 0xd

    if-eqz v1, :cond_30

    .line 5553
    invoke-virtual {v0, v3}, Landroid/net/NetworkCapabilities$Builder;->removeCapability(I)Landroid/net/NetworkCapabilities$Builder;

    .line 5556
    :cond_30
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    if-eqz v1, :cond_5e

    .line 5557
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->isOemPaid()Z

    move-result v1

    const/16 v4, 0x16

    if-eqz v1, :cond_47

    .line 5558
    invoke-virtual {v0, v4}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    .line 5559
    invoke-virtual {v0, v3}, Landroid/net/NetworkCapabilities$Builder;->removeCapability(I)Landroid/net/NetworkCapabilities$Builder;

    goto :goto_4a

    .line 5561
    :cond_47
    invoke-virtual {v0, v4}, Landroid/net/NetworkCapabilities$Builder;->removeCapability(I)Landroid/net/NetworkCapabilities$Builder;

    .line 5563
    :goto_4a
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->isOemPrivate()Z

    move-result v1

    const/16 v4, 0x1a

    if-eqz v1, :cond_5b

    .line 5564
    invoke-virtual {v0, v4}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    .line 5565
    invoke-virtual {v0, v3}, Landroid/net/NetworkCapabilities$Builder;->removeCapability(I)Landroid/net/NetworkCapabilities$Builder;

    goto :goto_5e

    .line 5567
    :cond_5b
    invoke-virtual {v0, v4}, Landroid/net/NetworkCapabilities$Builder;->removeCapability(I)Landroid/net/NetworkCapabilities$Builder;

    .line 5571
    :cond_5e
    :goto_5e
    iget v1, p1, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->setOwnerUid(I)Landroid/net/NetworkCapabilities$Builder;

    .line 5572
    iget v1, p1, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->setAdministratorUids([I)Landroid/net/NetworkCapabilities$Builder;

    .line 5573
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v1

    if-eqz v1, :cond_7f

    .line 5574
    iget v1, p1, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->setAllowedUids(Ljava/util/Set;)Landroid/net/NetworkCapabilities$Builder;

    .line 5577
    :cond_7f
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-static {p1, v1}, Landroid/net/wifi/WifiConfiguration;->isMetered(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiInfo;)Z

    move-result v1

    const/16 v4, 0xb

    if-nez v1, :cond_9a

    .line 5578
    iget-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->carrierMerged:Z

    if-eqz v1, :cond_96

    .line 5579
    invoke-virtual {v0, v4}, Landroid/net/NetworkCapabilities$Builder;->removeCapability(I)Landroid/net/NetworkCapabilities$Builder;

    const/16 v1, 0x19

    .line 5580
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    goto :goto_9d

    .line 5582
    :cond_96
    invoke-virtual {v0, v4}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    goto :goto_9d

    .line 5585
    :cond_9a
    invoke-virtual {v0, v4}, Landroid/net/NetworkCapabilities$Builder;->removeCapability(I)Landroid/net/NetworkCapabilities$Builder;

    .line 5588
    :goto_9d
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v1

    const/16 v4, -0x7f

    if-eq v1, v4, :cond_b1

    .line 5589
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->setSignalStrength(I)Landroid/net/NetworkCapabilities$Builder;

    goto :goto_b6

    :cond_b1
    const/high16 v1, -0x80000000

    .line 5591
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->setSignalStrength(I)Landroid/net/NetworkCapabilities$Builder;

    .line 5594
    :goto_b6
    iget-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->osu:Z

    const/16 v4, 0xc

    if-eqz v1, :cond_bf

    .line 5595
    invoke-virtual {v0, v4}, Landroid/net/NetworkCapabilities$Builder;->removeCapability(I)Landroid/net/NetworkCapabilities$Builder;

    .line 5598
    :cond_bf
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v1

    const-string v5, "<unknown ssid>"

    invoke-virtual {v5, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d6

    .line 5599
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->setSsid(Ljava/lang/String;)Landroid/net/NetworkCapabilities$Builder;

    .line 5603
    :cond_d6
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    if-eqz v1, :cond_108

    .line 5604
    new-instance v1, Landroid/net/wifi/WifiInfo;

    iget-object v5, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-direct {v1, v5}, Landroid/net/wifi/WifiInfo;-><init>(Landroid/net/wifi/WifiInfo;)V

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->setTransportInfo(Landroid/net/TransportInfo;)Landroid/net/NetworkCapabilities$Builder;

    .line 5606
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getSubscriptionId()I

    move-result v1

    const/4 v5, -0x1

    if-eq v1, v5, :cond_108

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    .line 5607
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->isCarrierMerged()Z

    move-result v1

    if-eqz v1, :cond_108

    .line 5608
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getSubscriptionId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->setSubscriptionIds(Ljava/util/Set;)Landroid/net/NetworkCapabilities$Builder;

    .line 5612
    :cond_108
    new-instance v1, Ljava/util/ArrayList;

    iget-object v5, p0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkFactory:Lcom/android/server/wifi/WifiNetworkFactory;

    .line 5613
    invoke-virtual {v5, p1, p2}, Lcom/android/server/wifi/WifiNetworkFactory;->getSpecificNetworkRequestUids(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v5

    invoke-direct {v1, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 5616
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_157

    .line 5618
    iget-object v5, p0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkFactory:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-virtual {v5}, Lcom/android/server/wifi/WifiNetworkFactory;->shouldHaveInternetCapabilities()Z

    move-result v5

    if-nez v5, :cond_124

    .line 5619
    invoke-virtual {v0, v4}, Landroid/net/NetworkCapabilities$Builder;->removeCapability(I)Landroid/net/NetworkCapabilities$Builder;

    .line 5621
    :cond_124
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v4

    if-eqz v4, :cond_132

    .line 5622
    invoke-direct {p0, v1}, Lcom/android/server/wifi/ClientModeImpl;->getUidRangeSet(Ljava/util/List;)Ljava/util/Set;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/net/NetworkCapabilities$Builder;->setUids(Ljava/util/Set;)Landroid/net/NetworkCapabilities$Builder;

    goto :goto_14a

    .line 5625
    :cond_132
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkFactory:Lcom/android/server/wifi/WifiNetworkFactory;

    .line 5626
    invoke-virtual {v1, p1, p2}, Lcom/android/server/wifi/WifiNetworkFactory;->getSpecificNetworkRequestUidAndPackageName(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object p2

    .line 5629
    iget-object v1, p2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->setRequestorUid(I)Landroid/net/NetworkCapabilities$Builder;

    .line 5630
    iget-object p2, p2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p2, Ljava/lang/String;

    invoke-virtual {v0, p2}, Landroid/net/NetworkCapabilities$Builder;->setRequestorPackageName(Ljava/lang/String;)Landroid/net/NetworkCapabilities$Builder;

    .line 5636
    :goto_14a
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedBssidInternal()Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x1

    .line 5635
    invoke-direct {p0, p1, p2, v1}, Lcom/android/server/wifi/ClientModeImpl;->createNetworkAgentSpecifier(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;Z)Landroid/net/wifi/WifiNetworkAgentSpecifier;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/net/NetworkCapabilities$Builder;->setNetworkSpecifier(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkCapabilities$Builder;

    goto :goto_163

    .line 5641
    :cond_157
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedBssidInternal()Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x0

    .line 5640
    invoke-direct {p0, p1, p2, v1}, Lcom/android/server/wifi/ClientModeImpl;->createNetworkAgentSpecifier(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;Z)Landroid/net/wifi/WifiNetworkAgentSpecifier;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/net/NetworkCapabilities$Builder;->setNetworkSpecifier(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkCapabilities$Builder;

    .line 5644
    :goto_163
    invoke-direct {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->updateLinkBandwidth(Landroid/net/NetworkCapabilities$Builder;)V

    .line 5645
    iget-boolean p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mIsRestrictedNetworkDebug:Z

    const-string v1, "NET_CAPABILITY_NOT_RESTRICTED is removed"

    if-eqz p2, :cond_172

    .line 5646
    invoke-virtual {v0, v3}, Landroid/net/NetworkCapabilities$Builder;->removeCapability(I)Landroid/net/NetworkCapabilities$Builder;

    .line 5647
    invoke-virtual {p0, v1}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    .line 5649
    :cond_172
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object p2

    .line 5650
    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl;->mVcnManager:Landroid/net/vcn/VcnManager;

    if-eqz v4, :cond_1d1

    iget-boolean p1, p1, Landroid/net/wifi/WifiConfiguration;->carrierMerged:Z

    if-eqz p1, :cond_1d1

    .line 5651
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p1

    if-nez p1, :cond_185

    goto :goto_1d1

    .line 5654
    :cond_185
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mVcnManager:Landroid/net/vcn/VcnManager;

    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl;->mLinkProperties:Landroid/net/LinkProperties;

    .line 5655
    invoke-virtual {p1, p2, v4}, Landroid/net/vcn/VcnManager;->applyVcnNetworkPolicy(Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;)Landroid/net/vcn/VcnNetworkPolicyResult;

    move-result-object p1

    .line 5656
    invoke-virtual {p1}, Landroid/net/vcn/VcnNetworkPolicyResult;->isTeardownRequested()Z

    move-result p2

    if-eqz p2, :cond_19d

    const/16 p2, 0x2725

    .line 5657
    iput p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mFrameworkDisconnectReasonOverride:I

    const p2, 0x20049

    .line 5659
    invoke-virtual {p0, p2, v2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V

    .line 5661
    :cond_19d
    invoke-virtual {p1}, Landroid/net/vcn/VcnNetworkPolicyResult;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object p1

    const/16 p2, 0x1c

    .line 5662
    invoke-virtual {p1, p2}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v2

    if-nez v2, :cond_1b5

    .line 5663
    iget-boolean v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_1b2

    .line 5664
    const-string v2, "NET_CAPABILITY_NOT_VCN_MANAGED is removed"

    invoke-virtual {p0, v2}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    .line 5666
    :cond_1b2
    invoke-virtual {v0, p2}, Landroid/net/NetworkCapabilities$Builder;->removeCapability(I)Landroid/net/NetworkCapabilities$Builder;

    .line 5668
    :cond_1b5
    invoke-virtual {p1, v3}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p1

    if-nez p1, :cond_1c5

    .line 5669
    iget-boolean p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_1c2

    .line 5670
    invoke-virtual {p0, v1}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    .line 5672
    :cond_1c2
    invoke-virtual {v0, v3}, Landroid/net/NetworkCapabilities$Builder;->removeCapability(I)Landroid/net/NetworkCapabilities$Builder;

    .line 5674
    :cond_1c5
    iget-boolean p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mPreEvaluationActive:Z

    if-eqz p0, :cond_1cc

    .line 5675
    invoke-virtual {v0, v3}, Landroid/net/NetworkCapabilities$Builder;->removeCapability(I)Landroid/net/NetworkCapabilities$Builder;

    .line 5677
    :cond_1cc
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object p0

    return-object p0

    :cond_1d1
    :goto_1d1
    return-object p2
.end method

.method private getClientRoleForMetrics(Landroid/net/wifi/WifiConfiguration;)I
    .registers 5

    .line 4064
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mClientModeManager:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    .line 4065
    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    const/4 v2, 0x5

    if-ne v0, v1, :cond_14

    if-eqz p1, :cond_12

    .line 4066
    iget-boolean p0, p1, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSpecifier:Z

    if-eqz p0, :cond_12

    return v2

    :cond_12
    const/4 p0, 0x1

    return p0

    .line 4069
    :cond_14
    sget-object p1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_LOCAL_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    if-ne v0, p1, :cond_19

    return v2

    .line 4071
    :cond_19
    sget-object p1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v0, p1, :cond_29

    .line 4072
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mClientModeManager:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->isSecondaryInternet()Z

    move-result p0

    if-eqz p0, :cond_27

    const/4 p0, 0x4

    return p0

    :cond_27
    const/4 p0, 0x2

    return p0

    .line 4075
    :cond_29
    sget-object p0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_TRANSIENT:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    if-ne v0, p0, :cond_2f

    const/4 p0, 0x3

    return p0

    :cond_2f
    const/4 p0, 0x6

    return p0
.end method

.method private getConnectedBssidInternal()Ljava/lang/String;
    .registers 1

    .line 4846
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastBssid:Ljava/lang/String;

    return-object p0
.end method

.method private getConnectedWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;
    .registers 3

    .line 4828
    iget v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastNetworkId:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_7

    const/4 p0, 0x0

    return-object p0

    .line 4831
    :cond_7
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    return-object p0
.end method

.method private getConnectingBssidInternal()Ljava/lang/String;
    .registers 1

    .line 4850
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mTargetBssid:Ljava/lang/String;

    return-object p0
.end method

.method private getConnectingSsidInternal()Ljava/lang/String;
    .registers 1

    .line 8360
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectingWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-eqz p0, :cond_9

    .line 8361
    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    return-object p0

    :cond_9
    const/4 p0, 0x0

    return-object p0
.end method

.method private getConnectingWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;
    .registers 3

    .line 4839
    iget v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mTargetNetworkId:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_7

    const/4 p0, 0x0

    return-object p0

    .line 4842
    :cond_7
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    return-object p0
.end method

.method private getCurrentBssidInternalMacAddress()Landroid/net/MacAddress;
    .registers 1

    .line 4905
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastBssid:Ljava/lang/String;

    invoke-static {p0}, Lcom/android/server/wifi/util/NativeUtil;->getMacAddressOrNull(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object p0

    return-object p0
.end method

.method private getDstMacForKeepalive(Landroid/net/KeepalivePacketData;)[B
    .registers 3

    .line 1840
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLinkProperties:Landroid/net/LinkProperties;

    .line 1841
    invoke-virtual {v0}, Landroid/net/LinkProperties;->getRoutes()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1}, Landroid/net/KeepalivePacketData;->getDstAddress()Ljava/net/InetAddress;

    move-result-object p1

    .line 1840
    invoke-static {v0, p1}, Lcom/android/wifi/x/com/android/net/module/util/NetUtils;->selectBestRoute(Ljava/util/Collection;Ljava/net/InetAddress;)Landroid/net/RouteInfo;

    move-result-object p1

    .line 1841
    invoke-virtual {p1}, Landroid/net/RouteInfo;->getGateway()Ljava/net/InetAddress;

    move-result-object p1

    .line 1842
    invoke-virtual {p1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->macAddressFromRoute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1843
    invoke-static {p0}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object p0
    :try_end_1e
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_1e} :catch_1f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_1e} :catch_1f

    return-object p0

    .line 1845
    :catch_1f
    new-instance p0, Landroid/net/InvalidPacketException;

    const/16 p1, -0x15

    invoke-direct {p0, p1}, Landroid/net/InvalidPacketException;-><init>(I)V

    throw p0
.end method

.method private static getEtherProtoForKeepalive(Landroid/net/KeepalivePacketData;)I
    .registers 2

    .line 1851
    invoke-virtual {p0}, Landroid/net/KeepalivePacketData;->getDstAddress()Ljava/net/InetAddress;

    move-result-object v0

    instance-of v0, v0, Ljava/net/Inet4Address;

    if-eqz v0, :cond_b

    .line 1852
    sget p0, Landroid/system/OsConstants;->ETH_P_IP:I

    return p0

    .line 1853
    :cond_b
    invoke-virtual {p0}, Landroid/net/KeepalivePacketData;->getDstAddress()Ljava/net/InetAddress;

    move-result-object p0

    instance-of p0, p0, Ljava/net/Inet6Address;

    if-eqz p0, :cond_16

    .line 1854
    sget p0, Landroid/system/OsConstants;->ETH_P_IPV6:I

    return p0

    .line 1856
    :cond_16
    new-instance p0, Landroid/net/InvalidPacketException;

    const/16 v0, -0x15

    invoke-direct {p0, v0}, Landroid/net/InvalidPacketException;-><init>(I)V

    throw p0
.end method

.method private static getLinkPropertiesSummary(Landroid/net/LinkProperties;)Ljava/lang/String;
    .registers 3

    .line 8332
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 8333
    invoke-virtual {p0}, Landroid/net/LinkProperties;->hasIpv4Address()Z

    move-result v1

    if-eqz v1, :cond_11

    .line 8334
    const-string v1, "v4"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 8336
    :cond_11
    invoke-virtual {p0}, Landroid/net/LinkProperties;->hasIpv4DefaultRoute()Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 8337
    const-string v1, "v4r"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 8339
    :cond_1c
    invoke-virtual {p0}, Landroid/net/LinkProperties;->hasIpv4DnsServer()Z

    move-result v1

    if-eqz v1, :cond_27

    .line 8340
    const-string v1, "v4dns"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 8342
    :cond_27
    invoke-virtual {p0}, Landroid/net/LinkProperties;->hasGlobalIpv6Address()Z

    move-result v1

    if-eqz v1, :cond_32

    .line 8343
    const-string v1, "v6"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 8345
    :cond_32
    invoke-virtual {p0}, Landroid/net/LinkProperties;->hasIpv6DefaultRoute()Z

    move-result v1

    if-eqz v1, :cond_3d

    .line 8346
    const-string v1, "v6r"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 8348
    :cond_3d
    invoke-virtual {p0}, Landroid/net/LinkProperties;->hasIpv6DnsServer()Z

    move-result p0

    if-eqz p0, :cond_48

    .line 8349
    const-string p0, "v6dns"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 8352
    :cond_48
    const-string p0, " "

    invoke-static {p0, v0}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getNetworkAgentConfigInternal(Landroid/net/wifi/WifiConfiguration;)Landroid/net/NetworkAgentConfig;
    .registers 7

    .line 4535
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isPrimary()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_35

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->isRecentlySelectedByTheUser(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v0

    if-eqz v0, :cond_35

    .line 4540
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->lastConnectUid:I

    .line 4541
    invoke-virtual {v0, v2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result v0

    .line 4542
    iget-boolean v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_36

    .line 4543
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Network selected by UID "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p1, Landroid/net/wifi/WifiConfiguration;->lastConnectUid:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " explicitlySelected="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    goto :goto_36

    :cond_35
    move v0, v1

    .line 4547
    :cond_36
    :goto_36
    new-instance v2, Landroid/net/NetworkAgentConfig$Builder;

    invoke-direct {v2}, Landroid/net/NetworkAgentConfig$Builder;-><init>()V

    const/4 v3, 0x1

    .line 4548
    invoke-virtual {v2, v3}, Landroid/net/NetworkAgentConfig$Builder;->setLegacyType(I)Landroid/net/NetworkAgentConfig$Builder;

    move-result-object v2

    const-string v4, "WIFI"

    .line 4549
    invoke-virtual {v2, v4}, Landroid/net/NetworkAgentConfig$Builder;->setLegacyTypeName(Ljava/lang/String;)Landroid/net/NetworkAgentConfig$Builder;

    move-result-object v2

    .line 4550
    invoke-virtual {v2, v0}, Landroid/net/NetworkAgentConfig$Builder;->setExplicitlySelected(Z)Landroid/net/NetworkAgentConfig$Builder;

    move-result-object v2

    if-eqz v0, :cond_51

    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->noInternetAccessExpected:Z

    if-eqz v0, :cond_51

    move v1, v3

    .line 4551
    :cond_51
    invoke-virtual {v2, v1}, Landroid/net/NetworkAgentConfig$Builder;->setUnvalidatedConnectivityAcceptable(Z)Landroid/net/NetworkAgentConfig$Builder;

    move-result-object v0

    iget-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->noInternetAccessExpected:Z

    .line 4553
    invoke-virtual {v0, v1}, Landroid/net/NetworkAgentConfig$Builder;->setPartialConnectivityAcceptable(Z)Landroid/net/NetworkAgentConfig$Builder;

    move-result-object v0

    .line 4554
    iget-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->carrierMerged:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_75

    .line 4556
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    invoke-virtual {v1, p1}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object p1

    if-eqz p1, :cond_6f

    .line 4559
    invoke-virtual {p1}, Landroid/telephony/TelephonyManager;->getSubscriberId()Ljava/lang/String;

    move-result-object p1

    goto :goto_70

    :cond_6f
    move-object p1, v2

    :goto_70
    if-eqz p1, :cond_75

    .line 4562
    invoke-virtual {v0, p1}, Landroid/net/NetworkAgentConfig$Builder;->setSubscriberId(Ljava/lang/String;)Landroid/net/NetworkAgentConfig$Builder;

    .line 4565
    :cond_75
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mVcnManager:Landroid/net/vcn/VcnManager;

    if-nez p1, :cond_8b

    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p1

    if-eqz p1, :cond_8b

    .line 4566
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    const-class v1, Landroid/net/vcn/VcnManager;

    invoke-virtual {p1, v1}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/vcn/VcnManager;

    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mVcnManager:Landroid/net/vcn/VcnManager;

    .line 4568
    :cond_8b
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mVcnManager:Landroid/net/vcn/VcnManager;

    if-eqz p1, :cond_b0

    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mVcnPolicyChangeListener:Lcom/android/server/wifi/ClientModeImpl$WifiVcnNetworkPolicyChangeListener;

    if-nez p1, :cond_b0

    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p1

    if-eqz p1, :cond_b0

    .line 4569
    new-instance p1, Lcom/android/server/wifi/ClientModeImpl$WifiVcnNetworkPolicyChangeListener;

    invoke-direct {p1, p0, v2}, Lcom/android/server/wifi/ClientModeImpl$WifiVcnNetworkPolicyChangeListener;-><init>(Lcom/android/server/wifi/ClientModeImpl;Lcom/android/server/wifi/ClientModeImpl-IA;)V

    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mVcnPolicyChangeListener:Lcom/android/server/wifi/ClientModeImpl$WifiVcnNetworkPolicyChangeListener;

    .line 4570
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mVcnManager:Landroid/net/vcn/VcnManager;

    new-instance v1, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVcnPolicyChangeListener:Lcom/android/server/wifi/ClientModeImpl$WifiVcnNetworkPolicyChangeListener;

    invoke-virtual {p1, v1, p0}, Landroid/net/vcn/VcnManager;->addVcnNetworkPolicyChangeListener(Ljava/util/concurrent/Executor;Landroid/net/vcn/VcnManager$VcnNetworkPolicyChangeListener;)V

    .line 4573
    :cond_b0
    invoke-virtual {v0}, Landroid/net/NetworkAgentConfig$Builder;->build()Landroid/net/NetworkAgentConfig;

    move-result-object p0

    return-object p0
.end method

.method private getNetworkStateListenerCmmRole()I
    .registers 2

    .line 3299
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isPrimary()Z

    move-result v0

    if-nez v0, :cond_1f

    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isScanOnly()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_1f

    .line 3306
    :cond_d
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isSecondaryInternet()Z

    move-result v0

    if-eqz v0, :cond_15

    const/4 p0, 0x2

    return p0

    .line 3309
    :cond_15
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isLocalOnly()Z

    move-result p0

    if-eqz p0, :cond_1d

    const/4 p0, 0x3

    return p0

    :cond_1d
    const/4 p0, -0x1

    return p0

    :cond_1f
    :goto_1f
    const/4 p0, 0x1

    return p0
.end method

.method private getOuiInternal(Landroid/net/wifi/WifiConfiguration;)Ljava/util/List;
    .registers 3

    .line 8840
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 8841
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->getScanResultInternal(Landroid/net/wifi/WifiConfiguration;)Landroid/net/wifi/ScanResult;

    move-result-object p0

    if-nez p0, :cond_c

    goto :goto_2a

    .line 8845
    :cond_c
    iget-object p0, p0, Landroid/net/wifi/ScanResult;->informationElements:[Landroid/net/wifi/ScanResult$InformationElement;

    invoke-static {p0}, Lcom/android/server/wifi/util/InformationElementUtil;->getVendorSpecificIE([Landroid/net/wifi/ScanResult$InformationElement;)Ljava/util/List;

    move-result-object p0

    .line 8847
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_16
    :goto_16
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;

    .line 8848
    iget-object p1, p1, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->oui:[B

    if-eqz p1, :cond_16

    .line 8850
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_16

    :cond_2a
    :goto_2a
    return-object v0
.end method

.method private getScanResultInternal(Landroid/net/wifi/WifiConfiguration;)Landroid/net/wifi/ScanResult;
    .registers 4

    .line 8857
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 8858
    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getScanDetailCacheForNetwork(I)Lcom/android/server/wifi/ScanDetailCache;

    move-result-object p1

    .line 8860
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastBssid:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_1e

    if-eqz p1, :cond_13

    .line 8862
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/ScanDetailCache;->getScanResult(Ljava/lang/String;)Landroid/net/wifi/ScanResult;

    move-result-object v1

    :cond_13
    if-nez v1, :cond_1e

    .line 8868
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastBssid:Ljava/lang/String;

    invoke-virtual {p1, p0}, Lcom/android/server/wifi/ScanRequestProxy;->getScanResult(Ljava/lang/String;)Landroid/net/wifi/ScanResult;

    move-result-object p0

    return-object p0

    :cond_1e
    return-object v1
.end method

.method private getTag()Ljava/lang/String;
    .registers 4

    .line 334
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "WifiClientModeImpl["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    if-nez p0, :cond_17

    const-string p0, "unknown"

    :cond_17
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getUidRangeSet(Ljava/util/List;)Ljava/util/Set;
    .registers 6

    .line 5681
    invoke-static {p1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 5682
    new-instance p0, Landroid/util/ArraySet;

    invoke-direct {p0}, Landroid/util/ArraySet;-><init>()V

    .line 5685
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    move v1, v0

    :goto_e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v0, v1, :cond_25

    :goto_20
    add-int/lit8 v0, v2, 0x1

    move v1, v0

    move v0, v2

    goto :goto_e

    :cond_25
    if-ne v2, v1, :cond_2a

    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    .line 5692
    :cond_2a
    new-instance v3, Landroid/util/Range;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    add-int/lit8 v1, v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {v3, v0, v1}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    invoke-interface {p0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_20

    .line 5697
    :cond_3d
    new-instance p1, Landroid/util/Range;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    add-int/lit8 v1, v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method private handleBssTransitionRequest(Lcom/android/server/wifi/MboOceController$BtmFrameData;)V
    .registers 10

    if-nez p1, :cond_3

    goto :goto_6c

    .line 8487
    :cond_3
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v2

    .line 8488
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v0

    if-eqz v2, :cond_6d

    if-eqz v0, :cond_6d

    .line 8489
    const-string v1, "<unknown ssid>"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    goto :goto_6d

    .line 8494
    :cond_1c
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiMetrics;->incrementSteeringRequestCount()V

    .line 8496
    iget v0, p1, Lcom/android/server/wifi/MboOceController$BtmFrameData;->mBssTmDataFlagsMask:I

    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_2c

    .line 8499
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiMetrics;->incrementMboCellularSwitchRequestCount()V

    .line 8503
    :cond_2c
    iget v0, p1, Lcom/android/server/wifi/MboOceController$BtmFrameData;->mBssTmDataFlagsMask:I

    and-int/lit8 v1, v0, 0x4

    if-eqz v1, :cond_5c

    and-int/lit8 v0, v0, 0x40

    const-wide/16 v3, 0x0

    if-eqz v0, :cond_40

    .line 8508
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiMetrics;->incrementSteeringRequestCountIncludingMboAssocRetryDelay()V

    .line 8509
    iget-wide v0, p1, Lcom/android/server/wifi/MboOceController$BtmFrameData;->mBlockListDurationMs:J

    goto :goto_41

    :cond_40
    move-wide v0, v3

    :goto_41
    cmp-long v3, v0, v3

    if-nez v3, :cond_48

    const-wide/32 v0, 0x493e0

    :cond_48
    move-wide v4, v0

    .line 8520
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedWifiConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-nez v0, :cond_53

    .line 8522
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectingWifiConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    :cond_53
    move-object v3, v0

    .line 8524
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    const/16 v6, 0x9

    const/4 v7, 0x0

    invoke-virtual/range {v1 .. v7}, Lcom/android/server/wifi/WifiBlocklistMonitor;->blockBssidForDurationMs(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;JII)V

    .line 8528
    :cond_5c
    iget p1, p1, Lcom/android/server/wifi/MboOceController$BtmFrameData;->mStatus:I

    if-eqz p1, :cond_6c

    .line 8530
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiMetrics;->incrementForceScanCountDueToSteeringRequest()V

    .line 8531
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    sget-object p1, Lcom/android/server/wifi/ClientModeImpl;->WIFI_WORK_SOURCE:Landroid/os/WorkSource;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->forceConnectivityScan(Landroid/os/WorkSource;)V

    :cond_6c
    :goto_6c
    return-void

    .line 8490
    :cond_6d
    :goto_6d
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Failed to handle BSS transition: bssid: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ssid: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private handleConnectionAttemptEndForDiagnostics(I)V
    .registers 4

    const/4 v0, 0x1

    if-eq p1, v0, :cond_19

    const/4 v0, 0x5

    if-eq p1, v0, :cond_19

    .line 4118
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

    const/16 v1, 0xd

    if-eq p1, v1, :cond_13

    const/4 p1, 0x2

    .line 4122
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mClientModeManager:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {v0, p1, p0}, Lcom/android/server/wifi/WifiDiagnostics;->reportConnectionEvent(BLcom/android/server/wifi/ClientModeManager;)V

    return-void

    :cond_13
    const/4 p1, 0x3

    .line 4118
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mClientModeManager:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {v0, p1, p0}, Lcom/android/server/wifi/WifiDiagnostics;->reportConnectionEvent(BLcom/android/server/wifi/ClientModeManager;)V

    :cond_19
    return-void
.end method

.method private handleEapAuthFailure(II)V
    .registers 6

    .line 5786
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mTargetNetworkId:I

    .line 5787
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-eqz v0, :cond_36

    .line 5789
    iget-object v1, v0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v1}, Landroid/net/wifi/WifiEnterpriseConfig;->getEapMethod()I

    move-result v1

    const/4 v2, 0x4

    if-eq v1, v2, :cond_1a

    const/4 v2, 0x5

    if-eq v1, v2, :cond_1a

    const/4 v2, 0x6

    if-eq v1, v2, :cond_1a

    goto :goto_36

    :cond_1a
    const/16 v1, 0x4001

    if-ne p2, v1, :cond_27

    .line 5794
    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {p2, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->resetCarrierKeysForImsiEncryption(Landroid/net/wifi/WifiConfiguration;)V

    .line 5795
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->removeCurrentNetworkAndNativeData(I)V

    return-void

    .line 5797
    :cond_27
    iget p1, v0, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    .line 5798
    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isOobPseudonymFeatureEnabled(I)Z

    move-result p2

    if-eqz p2, :cond_36

    .line 5799
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiPseudonymManager:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiPseudonymManager;->retrieveOobPseudonymWithRateLimit(I)V

    :cond_36
    :goto_36
    return-void
.end method

.method private handleIPv4Failure()V
    .registers 4

    .line 4355
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiDiagnostics;->triggerBugReportDataCapture(I)V

    .line 4356
    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2c

    .line 4358
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-eqz v0, :cond_1a

    .line 4360
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getDisableReasonCounter(I)I

    move-result v0

    goto :goto_1b

    :cond_1a
    const/4 v0, -0x1

    .line 4363
    :goto_1b
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DHCP failure count="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    .line 4365
    :cond_2c
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mDhcpResultsParcelableLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4366
    :try_start_2f
    new-instance v1, Lcom/android/wifi/x/android/net/DhcpResultsParcelable;

    invoke-direct {v1}, Lcom/android/wifi/x/android/net/DhcpResultsParcelable;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mDhcpResultsParcelable:Lcom/android/wifi/x/android/net/DhcpResultsParcelable;

    .line 4367
    monitor-exit v0
    :try_end_37
    .catchall {:try_start_2f .. :try_end_37} :catchall_41

    .line 4368
    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_40

    .line 4369
    const-string v0, "handleIPv4Failure"

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    :cond_40
    return-void

    :catchall_41
    move-exception p0

    .line 4367
    :try_start_42
    monitor-exit v0
    :try_end_43
    .catchall {:try_start_42 .. :try_end_43} :catchall_41

    throw p0
.end method

.method private handleIPv4Success(Lcom/android/wifi/x/android/net/DhcpResultsParcelable;)V
    .registers 6

    .line 4301
    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_35

    .line 4302
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "handleIPv4Success <"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/wifi/x/android/net/DhcpResultsParcelable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ">"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    .line 4303
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "link address "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/android/wifi/x/android/net/DhcpResultsParcelable;->baseConfiguration:Landroid/net/StaticIpConfiguration;

    invoke-virtual {v1}, Landroid/net/StaticIpConfiguration;->getIpAddress()Landroid/net/LinkAddress;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    .line 4307
    :cond_35
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mDhcpResultsParcelableLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4308
    :try_start_38
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mDhcpResultsParcelable:Lcom/android/wifi/x/android/net/DhcpResultsParcelable;

    .line 4309
    iget-object v1, p1, Lcom/android/wifi/x/android/net/DhcpResultsParcelable;->baseConfiguration:Landroid/net/StaticIpConfiguration;

    invoke-virtual {v1}, Landroid/net/StaticIpConfiguration;->getIpAddress()Landroid/net/LinkAddress;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v1

    check-cast v1, Ljava/net/Inet4Address;

    .line 4310
    monitor-exit v0
    :try_end_47
    .catchall {:try_start_38 .. :try_end_47} :catchall_ba

    .line 4312
    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIsAutoRoaming:Z

    if-eqz v0, :cond_72

    .line 4313
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getIpAddress()I

    move-result v0

    .line 4314
    invoke-static {v1}, Lcom/android/wifi/x/com/android/net/module/util/Inet4AddressUtils;->inet4AddressToIntHTL(Ljava/net/Inet4Address;)I

    move-result v2

    if-eq v0, v2, :cond_72

    .line 4316
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "handleIPv4Success, roaming and address changed"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " got: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    .line 4321
    :cond_72
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setInetAddress(Ljava/net/InetAddress;)V

    .line 4323
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-eqz v0, :cond_95

    .line 4325
    invoke-direct {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->updateWifiInfoWhenConnected(Landroid/net/wifi/WifiConfiguration;)V

    .line 4326
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v2, p1, Lcom/android/wifi/x/android/net/DhcpResultsParcelable;->leaseDuration:I

    int-to-long v2, v2

    invoke-virtual {v1, v0, v2, v3}, Lcom/android/server/wifi/WifiConfigManager;->updateRandomizedMacExpireTime(Landroid/net/wifi/WifiConfiguration;J)V

    .line 4327
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastBssid:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/android/server/wifi/WifiBlocklistMonitor;->handleDhcpProvisioningSuccess(Ljava/lang/String;Ljava/lang/String;)V

    .line 4331
    :cond_95
    iget-object p1, p1, Lcom/android/wifi/x/android/net/DhcpResultsParcelable;->vendorInfo:Ljava/lang/String;

    if-eqz p1, :cond_ad

    const-string v1, "ANDROID_METERED"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_ad

    .line 4332
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setMeteredHint(Z)V

    .line 4333
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p1, v0, v1}, Lcom/android/server/wifi/WifiMetrics;->addMeteredStat(Landroid/net/wifi/WifiConfiguration;Z)V

    goto :goto_b3

    .line 4335
    :cond_ad
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/android/server/wifi/WifiMetrics;->addMeteredStat(Landroid/net/wifi/WifiConfiguration;Z)V

    .line 4338
    :goto_b3
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->updateCapabilities()V

    .line 4339
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->updateCurrentConnectionInfo()V

    return-void

    :catchall_ba
    move-exception p0

    .line 4310
    :try_start_bb
    monitor-exit v0
    :try_end_bc
    .catchall {:try_start_bb .. :try_end_bc} :catchall_ba

    throw p0
.end method

.method private handleIpConfigurationLost()V
    .registers 5

    .line 4374
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setInetAddress(Ljava/net/InetAddress;)V

    .line 4375
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setMeteredHint(Z)V

    .line 4377
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastNetworkId:I

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiConfigManager;->updateNetworkSelectionStatus(II)Z

    const/16 v0, 0x271c

    .line 4383
    iput v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mFrameworkDisconnectReasonOverride:I

    .line 4384
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    const/16 v2, 0xf

    const/16 v3, 0x12

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/WifiMetrics;->logStaEvent(Ljava/lang/String;II)V

    .line 4386
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNative;->disconnect(Ljava/lang/String;)Z

    .line 4387
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->updateCurrentConnectionInfo()V

    return-void
.end method

.method private handleIpReachabilityFailure(Lcom/android/wifi/x/android/net/networkstack/aidl/ip/ReachabilityLossInfoParcelable;)V
    .registers 4

    if-nez p1, :cond_10

    .line 4503
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object p1

    const-string v0, "lossInfo should never be null"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, -0x1

    .line 4504
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->processLegacyIpReachabilityLost(I)V

    return-void

    .line 4508
    :cond_10
    iget v0, p1, Lcom/android/wifi/x/android/net/networkstack/aidl/ip/ReachabilityLossInfoParcelable;->reason:I

    if-eqz v0, :cond_51

    const/4 v1, 0x1

    if-eq v0, v1, :cond_33

    const/4 v1, 0x2

    if-eq v0, v1, :cond_33

    .line 4527
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid failure reason "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Lcom/android/wifi/x/android/net/networkstack/aidl/ip/ReachabilityLossInfoParcelable;->reason:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "from onIpReachabilityFailure"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    return-void

    .line 4514
    :cond_33
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->shouldIgnoreNudDisconnectForWapiInCn()Z

    move-result v0

    if-eqz v0, :cond_3f

    .line 4515
    const-string p1, "CMD_IP_REACHABILITY_FAILURE but disconnect disabled for WAPI -- ignore"

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    return-void

    .line 4519
    :cond_3f
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    invoke-virtual {v0}, Lcom/android/server/wifi/DeviceConfigFacade;->isHandleRssiOrganicKernelFailuresEnabled()Z

    move-result v0

    .line 4522
    iget p1, p1, Lcom/android/wifi/x/android/net/networkstack/aidl/ip/ReachabilityLossInfoParcelable;->reason:I

    if-eqz v0, :cond_4d

    .line 4520
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->processIpReachabilityFailure(I)V

    return-void

    .line 4522
    :cond_4d
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->processLegacyIpReachabilityLost(I)V

    return-void

    .line 4510
    :cond_51
    invoke-direct {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->processIpReachabilityFailure(I)V

    return-void
.end method

.method private handleIpReachabilityLost(I)V
    .registers 7

    .line 4391
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v1

    .line 4392
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedWifiConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    .line 4393
    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v3

    const/16 v4, 0x8

    .line 4391
    invoke-virtual {v0, v1, v2, v4, v3}, Lcom/android/server/wifi/WifiBlocklistMonitor;->handleBssidConnectionFailure(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;II)Z

    .line 4394
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiScoreCard;->noteIpReachabilityLost(Lcom/android/server/wifi/ExtendedWifiInfo;)V

    .line 4395
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setInetAddress(Ljava/net/InetAddress;)V

    .line 4396
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setMeteredHint(Z)V

    const/16 v0, 0x2716

    .line 4398
    iput v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mFrameworkDisconnectReasonOverride:I

    if-nez p1, :cond_35

    const/16 p1, 0x2717

    .line 4400
    iput p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mFrameworkDisconnectReasonOverride:I

    goto :goto_44

    :cond_35
    const/4 v0, 0x1

    if-ne p1, v0, :cond_3d

    const/16 p1, 0x2718

    .line 4402
    iput p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mFrameworkDisconnectReasonOverride:I

    goto :goto_44

    :cond_3d
    const/4 v0, 0x2

    if-ne p1, v0, :cond_44

    const/16 p1, 0x2719

    .line 4404
    iput p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mFrameworkDisconnectReasonOverride:I

    :cond_44
    :goto_44
    const p1, 0x20049

    const/16 v0, 0x13

    .line 4407
    invoke-virtual {p0, p1, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V

    .line 4408
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->updateCurrentConnectionInfo()V

    return-void
.end method

.method private handleL3MessagesWhenNotConnected(Landroid/os/Message;)Z
    .registers 5

    .line 5482
    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClientWithPreConnection:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 5486
    :cond_6
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x1

    sparse-switch v0, :sswitch_data_2e

    return v1

    .line 5492
    :sswitch_d
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClient:Lcom/android/wifi/x/android/net/ip/IpClientManager;

    if-eqz p1, :cond_1d

    .line 5493
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClient:Lcom/android/wifi/x/android/net/ip/IpClientManager;

    invoke-virtual {p0}, Lcom/android/wifi/x/android/net/ip/IpClientManager;->completedPreDhcpAction()Z

    return v2

    .line 5488
    :sswitch_17
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->isFromCurrentIpClientCallbacks(Landroid/os/Message;)Z

    move-result p1

    if-nez p1, :cond_1e

    :cond_1d
    return v2

    .line 5489
    :cond_1e
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->handlePreDhcpSetup()V

    return v2

    .line 5497
    :sswitch_22
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->stopDhcpSetup()V

    .line 5498
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->deferMessage(Landroid/os/Message;)V

    return v2

    .line 5503
    :sswitch_29
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->deferMessage(Landroid/os/Message;)V

    return v2

    nop

    :sswitch_data_2e
    .sparse-switch
        0x2008a -> :sswitch_29
        0x200c8 -> :sswitch_29
        0x200c9 -> :sswitch_22
        0x200ff -> :sswitch_17
        0x20100 -> :sswitch_d
        0x20101 -> :sswitch_29
    .end sparse-switch
.end method

.method private handleNetworkConnectionEventInfo(Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/NetworkConnectionEventInfo;)V
    .registers 6

    if-nez p2, :cond_4

    goto/16 :goto_85

    .line 3583
    :cond_4
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    iget-object v1, p2, Lcom/android/server/wifi/NetworkConnectionEventInfo;->bssid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setBSSID(Ljava/lang/String;)V

    .line 3584
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    iget v1, p2, Lcom/android/server/wifi/NetworkConnectionEventInfo;->networkId:I

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setNetworkId(I)V

    if-eqz p1, :cond_85

    .line 3586
    iget-object v0, p2, Lcom/android/server/wifi/NetworkConnectionEventInfo;->keyMgmtMask:Ljava/util/BitSet;

    if-eqz v0, :cond_85

    .line 3590
    new-instance v0, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v0, p1}, Landroid/net/wifi/WifiConfiguration;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    .line 3592
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getLastUsedSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v1

    .line 3593
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->isRequirePmf()Z

    move-result v2

    iput-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->requirePmf:Z

    .line 3594
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->getAllowedProtocols()Ljava/util/BitSet;

    move-result-object v2

    iput-object v2, v0, Landroid/net/wifi/WifiConfiguration;->allowedProtocols:Ljava/util/BitSet;

    .line 3595
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->getAllowedPairwiseCiphers()Ljava/util/BitSet;

    move-result-object v2

    iput-object v2, v0, Landroid/net/wifi/WifiConfiguration;->allowedPairwiseCiphers:Ljava/util/BitSet;

    .line 3596
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->getAllowedGroupCiphers()Ljava/util/BitSet;

    move-result-object v1

    iput-object v1, v0, Landroid/net/wifi/WifiConfiguration;->allowedGroupCiphers:Ljava/util/BitSet;

    .line 3597
    iget-object p2, p2, Lcom/android/server/wifi/NetworkConnectionEventInfo;->keyMgmtMask:Ljava/util/BitSet;

    invoke-virtual {v0, p2}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(Ljava/util/BitSet;)V

    .line 3598
    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getDefaultSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result v1

    invoke-virtual {p2, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setCurrentSecurityType(I)V

    .line 3600
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p2

    .line 3601
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getDefaultSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v1

    .line 3600
    invoke-virtual {p2, v1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setLastUsedSecurityParams(Landroid/net/wifi/SecurityParams;)V

    .line 3602
    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 3603
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getDefaultSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v0

    .line 3602
    invoke-virtual {p2, p1, v0}, Lcom/android/server/wifi/WifiConfigManager;->setNetworkLastUsedSecurityParams(ILandroid/net/wifi/SecurityParams;)Z

    .line 3604
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Update current security type to "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getCurrentSecurityType()I

    move-result p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " from network connection event."

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_85
    :goto_85
    return-void
.end method

.method private handleNetworkDisconnect(ZI)V
    .registers 11

    if-eqz p1, :cond_d

    .line 3804
    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIsUserSelected:Z

    if-eqz v0, :cond_9

    const/16 v0, 0x2727

    goto :goto_b

    :cond_9
    const/16 v0, 0x2728

    .line 3806
    :goto_b
    iput v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mFrameworkDisconnectReasonOverride:I

    .line 3808
    :cond_d
    iget v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mFrameworkDisconnectReasonOverride:I

    if-eqz v0, :cond_13

    move v3, v0

    goto :goto_14

    :cond_13
    move v3, p2

    :goto_14
    const/4 v0, 0x0

    .line 3810
    iput v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mFrameworkDisconnectReasonOverride:I

    .line 3811
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    .line 3812
    invoke-virtual {v4}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v4

    iget-object v5, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    .line 3813
    invoke-virtual {v5}, Landroid/net/wifi/WifiInfo;->getLinkSpeed()I

    move-result v5

    iget-object v6, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    .line 3814
    invoke-virtual {v6}, Lcom/android/server/wifi/ExtendedWifiInfo;->getLastRssiUpdateMillis()J

    move-result-wide v6

    .line 3811
    invoke-virtual/range {v1 .. v7}, Lcom/android/server/wifi/WifiMetrics;->reportNetworkDisconnect(Ljava/lang/String;IIIJ)V

    .line 3816
    iget-boolean v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_4e

    .line 3817
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "handleNetworkDisconnect: newConnectionInProgress: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1, v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3821
    :cond_4e
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isPrimary()Z

    move-result v1

    if-eqz v1, :cond_6e

    .line 3822
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    if-eqz v1, :cond_63

    .line 3825
    invoke-static {v1}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object v1

    .line 3827
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWakeupController:Lcom/android/server/wifi/WakeupController;

    invoke-virtual {v2, v1}, Lcom/android/server/wifi/WakeupController;->setLastDisconnectInfo(Lcom/android/server/wifi/ScanResultMatchInfo;)V

    .line 3829
    :cond_63
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mRssiMonitor:Lcom/android/server/wifi/RssiMonitor;

    invoke-virtual {v1}, Lcom/android/server/wifi/RssiMonitor;->reset()V

    if-nez p1, :cond_6e

    const/4 v1, 0x1

    .line 3832
    invoke-virtual {p0, v1}, Lcom/android/server/wifi/ClientModeImpl;->enableRoaming(Z)Z

    .line 3845
    :cond_6e
    const-string v1, "handleNetworkDisconnect"

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/ClientModeImpl;->clearTargetBssid(Ljava/lang/String;)Z

    if-eqz p1, :cond_9b

    .line 3848
    iget-boolean v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClientWithPreConnection:Z

    if-eqz v1, :cond_9b

    .line 3849
    iget-boolean v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_9e

    .line 3850
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "handleNetworkDisconnect: Don\'t stop IpClient as fils connection in progress:  mLastNetworkId: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastNetworkId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " mTargetNetworkId"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mTargetNetworkId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    goto :goto_9e

    .line 3855
    :cond_9b
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->stopDhcpSetup()V

    .line 3857
    :cond_9e
    :goto_9e
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkFactory:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiNetworkFactory;->isConnectedToConfig(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v1

    if-eqz v1, :cond_af

    .line 3862
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkFactory:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiNetworkFactory;->teardownForConnectedNetwork()V

    .line 3866
    :cond_af
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->cleanupUserDisconnectDialog()V

    const/4 v1, 0x5

    if-ne p2, v1, :cond_de

    .line 3871
    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    .line 3872
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v1

    const/16 v2, 0x3ec

    .line 3871
    invoke-virtual {p2, v1, v2}, Lcom/android/server/wifi/WifiConfigManager;->setRecentFailureAssociationStatus(II)V

    .line 3875
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object p2

    if-nez p2, :cond_cc

    .line 3877
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectingWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object p2

    :cond_cc
    move-object v3, p2

    .line 3879
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastBssid:Ljava/lang/String;

    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    .line 3881
    invoke-virtual {p2}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v7

    const-wide/32 v4, 0x493e0

    const/4 v6, 0x0

    .line 3879
    invoke-virtual/range {v1 .. v7}, Lcom/android/server/wifi/WifiBlocklistMonitor;->blockBssidForDurationMs(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;JII)V

    .line 3884
    :cond_de
    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiScoreReport:Lcom/android/server/wifi/WifiScoreReport;

    invoke-virtual {p2}, Lcom/android/server/wifi/WifiScoreReport;->stopConnectedNetworkScorer()V

    .line 3886
    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiScoreReport:Lcom/android/server/wifi/WifiScoreReport;

    invoke-virtual {p2}, Lcom/android/server/wifi/WifiScoreReport;->reset()V

    .line 3887
    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->removeAffiliatedBssids(Ljava/lang/String;)V

    .line 3888
    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p2}, Lcom/android/server/wifi/ExtendedWifiInfo;->reset()V

    .line 3890
    iput-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIsAutoRoaming:Z

    .line 3892
    sget-object p2, Landroid/net/NetworkInfo$DetailedState;->DISCONNECTED:Landroid/net/NetworkInfo$DetailedState;

    invoke-direct {p0, p2}, Lcom/android/server/wifi/ClientModeImpl;->sendNetworkChangeBroadcast(Landroid/net/NetworkInfo$DetailedState;)V

    .line 3893
    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    const/4 v1, 0x0

    if-eqz p2, :cond_10e

    .line 3894
    invoke-virtual {p2}, Landroid/net/NetworkAgent;->unregister()V

    .line 3895
    iput-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    .line 3896
    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mQosPolicyRequestHandler:Lcom/android/server/wifi/QosPolicyRequestHandler;

    invoke-virtual {p2, v1}, Lcom/android/server/wifi/QosPolicyRequestHandler;->setNetworkAgent(Lcom/android/server/wifi/WifiNetworkAgent;)V

    .line 3900
    :cond_10e
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->clearLinkProperties()V

    .line 3902
    iput-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastBssid:Ljava/lang/String;

    .line 3903
    iput-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpProvisioningTimedOut:Z

    .line 3904
    iput-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastLinkLayerStats:Lcom/android/server/wifi/WifiLinkLayerStats;

    .line 3905
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->registerDisconnected()V

    const/4 p2, -0x1

    .line 3906
    iput p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastNetworkId:I

    .line 3907
    iput p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastSubId:I

    .line 3908
    iput-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mCurrentConnectionDetectedCaptivePortal:Z

    .line 3909
    iput-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mCurrentConnectionReportedCertificateExpired:Z

    .line 3910
    iput-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastSimBasedConnectionCarrierName:Ljava/lang/String;

    .line 3911
    new-instance p2, Landroid/util/Pair;

    const-wide/16 v1, 0x0

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {p2, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mNudFailureCounter:Landroid/util/Pair;

    .line 3912
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->checkAbnormalDisconnectionAndTakeBugReport()V

    .line 3913
    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {p2, v1}, Lcom/android/server/wifi/WifiScoreCard;->resetConnectionState(Ljava/lang/String;)V

    .line 3914
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->updateLayer2Information()V

    if-nez p1, :cond_147

    .line 3917
    iput-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIsUserSelected:Z

    .line 3919
    :cond_147
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->updateCurrentConnectionInfo()V

    return-void
.end method

.method private handleP2pConnectionStateChanged(Landroid/os/Message;)V
    .registers 2

    if-eqz p1, :cond_11

    .line 1102
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz p1, :cond_11

    .line 1103
    check-cast p1, Landroid/net/NetworkInfo;

    .line 1104
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiLockManager:Lcom/android/server/wifi/WifiLockManager;

    invoke-virtual {p1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiLockManager;->updateP2pConnected(Z)V

    :cond_11
    return-void
.end method

.method private handleScreenStateChanged(Z)V
    .registers 8

    .line 2865
    iput-boolean p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mScreenOn:Z

    .line 2866
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->considerChangingFirmwareRoaming()V

    .line 2867
    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    const v1, 0x7f02006f

    if-eqz v0, :cond_3f

    .line 2868
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, " handleScreenStateChanged Enter: screenOn="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mSuspendOptimizationsEnabled="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    .line 2870
    invoke-virtual {v2}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " state "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2872
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getCurrentState()Lcom/android/wifi/x/com/android/internal/util/IState;

    move-result-object v2

    invoke-interface {v2}, Lcom/android/wifi/x/com/android/internal/util/IState;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2868
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    .line 2874
    :cond_3f
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isPrimary()Z

    move-result v0

    if-nez v0, :cond_4b

    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isSecondaryInternet()Z

    move-result v0

    if-eqz v0, :cond_4e

    .line 2882
    :cond_4b
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->enableRssiPolling(Z)V

    .line 2884
    :cond_4e
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_76

    const v0, 0x20056

    const/4 v1, 0x0

    if-eqz p1, :cond_64

    .line 2887
    invoke-virtual {p0, v0, v1, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(III)V

    goto :goto_76

    .line 2889
    :cond_64
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->isConnected()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_73

    .line 2891
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mSuspendWakeLock:Landroid/os/PowerManager$WakeLock;

    const-wide/16 v4, 0x7d0

    invoke-virtual {v1, v4, v5}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    move v1, v3

    .line 2894
    :cond_73
    invoke-virtual {p0, v0, v3, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(III)V

    .line 2898
    :cond_76
    :goto_76
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_7f

    .line 2899
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->getWifiLinkLayerStats()Lcom/android/server/wifi/WifiLinkLayerStats;

    .line 2901
    :cond_7f
    iget v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mOnTime:I

    iput v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mOnTimeScreenStateChange:I

    .line 2902
    iget-wide v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastLinkLayerStatsUpdate:J

    iput-wide v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastScreenStateChangeTimeStamp:J

    .line 2904
    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_9c

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "handleScreenStateChanged Exit: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    :cond_9c
    return-void
.end method

.method private handleSuccessfulIpConfiguration()V
    .registers 2

    const/4 v0, -0x1

    .line 4343
    iput v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastSignalLevel:I

    .line 4344
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-eqz p0, :cond_11

    .line 4347
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p0

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->clearDisableReasonCounter(I)V

    :cond_11
    return-void
.end method

.method private handleSupplicantStateChange(Lcom/android/server/wifi/StateChangeResult;)Landroid/net/wifi/SupplicantState;
    .registers 7

    .line 3478
    iget-object v0, p1, Lcom/android/server/wifi/StateChangeResult;->state:Landroid/net/wifi/SupplicantState;

    .line 3479
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v1, v2, v0}, Lcom/android/server/wifi/WifiScoreCard;->noteSupplicantStateChanging(Lcom/android/server/wifi/ExtendedWifiInfo;Landroid/net/wifi/SupplicantState;)V

    .line 3484
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/ExtendedWifiInfo;->setSupplicantState(Landroid/net/wifi/SupplicantState;)V

    .line 3486
    invoke-static {v0}, Landroid/net/wifi/SupplicantState;->isConnecting(Landroid/net/wifi/SupplicantState;)Z

    move-result v1

    if-eqz v1, :cond_8e

    .line 3487
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    iget v2, p1, Lcom/android/server/wifi/StateChangeResult;->networkId:I

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/ExtendedWifiInfo;->setNetworkId(I)V

    .line 3488
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    iget-object v2, p1, Lcom/android/server/wifi/StateChangeResult;->bssid:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/ExtendedWifiInfo;->setBSSID(Ljava/lang/String;)V

    .line 3489
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    iget-object v2, p1, Lcom/android/server/wifi/StateChangeResult;->wifiSsid:Landroid/net/wifi/WifiSsid;

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/ExtendedWifiInfo;->setSSID(Landroid/net/wifi/WifiSsid;)V

    .line 3490
    iget v1, p1, Lcom/android/server/wifi/StateChangeResult;->frequencyMhz:I

    if-lez v1, :cond_32

    .line 3491
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v2, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setFrequency(I)V

    .line 3497
    :cond_32
    invoke-direct {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->isMultiLinkInfoSettableFromScanCache(Landroid/net/wifi/SupplicantState;)Z

    move-result v1

    if-eqz v1, :cond_3d

    .line 3498
    iget-object v1, p1, Lcom/android/server/wifi/StateChangeResult;->bssid:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/android/server/wifi/ClientModeImpl;->setMultiLinkInfoFromScanCache(Ljava/lang/String;)V

    .line 3500
    :cond_3d
    sget-object v1, Landroid/net/wifi/SupplicantState;->ASSOCIATED:Landroid/net/wifi/SupplicantState;

    if-ne v0, v1, :cond_82

    .line 3501
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiNative;->signalPoll(Ljava/lang/String;)Lcom/android/server/wifi/WifiSignalPollResults;

    move-result-object v1

    if-eqz v1, :cond_7f

    .line 3503
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiSignalPollResults;->getRssi()I

    move-result v1

    invoke-static {v1}, Lcom/android/server/wifi/util/RssiUtil;->calculateAdjustedRssi(I)I

    move-result v1

    const/16 v2, -0x7f

    if-le v1, v2, :cond_7f

    .line 3505
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v2

    .line 3506
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v3, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setRssi(I)V

    .line 3517
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    invoke-static {v3, v1}, Lcom/android/server/wifi/util/RssiUtil;->calculateSignalLevel(Landroid/content/Context;I)I

    move-result v3

    .line 3518
    iget v4, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastSignalLevel:I

    if-eq v3, v4, :cond_70

    .line 3519
    invoke-direct {p0, v1}, Lcom/android/server/wifi/ClientModeImpl;->sendRssiChangeBroadcast(I)V

    goto :goto_7d

    :cond_70
    if-eq v1, v2, :cond_7d

    .line 3520
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 3521
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiGlobals;->getVerboseLoggingLevel()I

    move-result v2

    if-eqz v2, :cond_7d

    .line 3523
    invoke-direct {p0, v1}, Lcom/android/server/wifi/ClientModeImpl;->sendRssiChangeBroadcast(I)V

    .line 3525
    :cond_7d
    :goto_7d
    iput v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastSignalLevel:I

    .line 3529
    :cond_7f
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->updateWifiInfoLinkParamsAfterAssociation()V

    .line 3531
    :cond_82
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    iget-object v2, p1, Lcom/android/server/wifi/StateChangeResult;->bssid:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/android/server/wifi/ClientModeImpl;->findMatchingInfoElements(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/ExtendedWifiInfo;->setInformationElements(Ljava/util/List;)V

    goto :goto_bf

    .line 3534
    :cond_8e
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiBlocklistMonitor;->removeAffiliatedBssids(Ljava/lang/String;)V

    .line 3535
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/ExtendedWifiInfo;->setNetworkId(I)V

    .line 3536
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/ExtendedWifiInfo;->setBSSID(Ljava/lang/String;)V

    .line 3537
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/ExtendedWifiInfo;->setSSID(Landroid/net/wifi/WifiSsid;)V

    .line 3538
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lcom/android/server/wifi/ExtendedWifiInfo;->setWifiStandard(I)V

    .line 3539
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/ExtendedWifiInfo;->setInformationElements(Ljava/util/List;)V

    .line 3540
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->clearCurrentSecurityType()V

    .line 3541
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->resetMultiLinkInfo()V

    .line 3543
    :goto_bf
    sget-object v1, Landroid/net/wifi/SupplicantState;->SCANNING:Landroid/net/wifi/SupplicantState;

    if-ne v0, v1, :cond_ca

    .line 3545
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    iget v2, p1, Lcom/android/server/wifi/StateChangeResult;->networkId:I

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/ExtendedWifiInfo;->setNetworkId(I)V

    .line 3549
    :cond_ca
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->updateCapabilities()V

    .line 3551
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    if-nez v1, :cond_d7

    .line 3554
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectingWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    :cond_d7
    if-eqz v1, :cond_117

    .line 3556
    iget v2, v1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v3

    if-ne v2, v3, :cond_117

    .line 3557
    invoke-direct {p0, v1}, Lcom/android/server/wifi/ClientModeImpl;->updateWifiInfoWhenConnected(Landroid/net/wifi/WifiConfiguration;)V

    .line 3560
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v1, v1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v2, v1}, Lcom/android/server/wifi/WifiConfigManager;->getScanDetailCacheForNetwork(I)Lcom/android/server/wifi/ScanDetailCache;

    move-result-object v1

    if-eqz v1, :cond_117

    .line 3563
    iget-object p1, p1, Lcom/android/server/wifi/StateChangeResult;->bssid:Ljava/lang/String;

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/ScanDetailCache;->getScanDetail(Ljava/lang/String;)Lcom/android/server/wifi/ScanDetail;

    move-result-object p1

    if-eqz p1, :cond_117

    .line 3565
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p1}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v2

    iget v2, v2, Landroid/net/wifi/ScanResult;->frequency:I

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/ExtendedWifiInfo;->setFrequency(I)V

    .line 3566
    invoke-virtual {p1}, Lcom/android/server/wifi/ScanDetail;->getNetworkDetail()Lcom/android/server/wifi/hotspot2/NetworkDetail;

    move-result-object p1

    if-eqz p1, :cond_117

    .line 3568
    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->getAnt()Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    move-result-object p1

    sget-object v1, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->ChargeablePublic:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    if-ne p1, v1, :cond_117

    .line 3569
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setMeteredHint(Z)V

    .line 3574
    :cond_117
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p1, v1}, Lcom/android/server/wifi/WifiScoreCard;->noteSupplicantStateChanged(Lcom/android/server/wifi/ExtendedWifiInfo;)V

    .line 3575
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->updateCurrentConnectionInfo()V

    return-object v0
.end method

.method private hasConnectionRequests()Z
    .registers 2

    .line 8368
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkFactory:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNetworkFactory;->hasConnectionRequests()Z

    move-result v0

    if-nez v0, :cond_2b

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mUntrustedNetworkFactory:Lcom/android/server/wifi/UntrustedWifiNetworkFactory;

    .line 8369
    invoke-virtual {v0}, Lcom/android/server/wifi/UntrustedWifiNetworkFactory;->hasConnectionRequests()Z

    move-result v0

    if-nez v0, :cond_2b

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mOemWifiNetworkFactory:Lcom/android/server/wifi/OemWifiNetworkFactory;

    .line 8370
    invoke-virtual {v0}, Lcom/android/server/wifi/OemWifiNetworkFactory;->hasConnectionRequests()Z

    move-result v0

    if-nez v0, :cond_2b

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mRestrictedWifiNetworkFactory:Lcom/android/server/wifi/RestrictedWifiNetworkFactory;

    .line 8371
    invoke-virtual {v0}, Lcom/android/server/wifi/RestrictedWifiNetworkFactory;->hasConnectionRequests()Z

    move-result v0

    if-nez v0, :cond_2b

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mMultiInternetManager:Lcom/android/server/wifi/MultiInternetManager;

    .line 8372
    invoke-virtual {p0}, Lcom/android/server/wifi/MultiInternetManager;->hasPendingConnectionRequests()Z

    move-result p0

    if-eqz p0, :cond_29

    goto :goto_2b

    :cond_29
    const/4 p0, 0x0

    return p0

    :cond_2b
    :goto_2b
    const/4 p0, 0x1

    return p0
.end method

.method private isFilsSha256Supported()Z
    .registers 2

    .line 8539
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->getSupportedFeaturesBitSet()Ljava/util/BitSet;

    move-result-object p0

    const/16 v0, 0x26

    invoke-virtual {p0, v0}, Ljava/util/BitSet;->get(I)Z

    move-result p0

    return p0
.end method

.method private isFilsSha384Supported()Z
    .registers 2

    .line 8546
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->getSupportedFeaturesBitSet()Ljava/util/BitSet;

    move-result-object p0

    const/16 v0, 0x27

    invoke-virtual {p0, v0}, Ljava/util/BitSet;->get(I)Z

    move-result p0

    return p0
.end method

.method private isFromCurrentIpClientCallbacks(Landroid/os/Message;)Z
    .registers 3

    .line 4959
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClientCallbacks:Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;

    const/4 v0, 0x0

    if-eqz p0, :cond_12

    if-nez p1, :cond_8

    goto :goto_12

    .line 4960
    :cond_8
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->getCallbackIndex()I

    move-result p0

    iget p1, p1, Landroid/os/Message;->arg1:I

    if-ne p0, p1, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    :goto_12
    return v0
.end method

.method private isLinkLayerStatsSupported()Z
    .registers 2

    .line 1769
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->getSupportedFeaturesBitSet()Ljava/util/BitSet;

    move-result-object p0

    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Ljava/util/BitSet;->get(I)Z

    move-result p0

    return p0
.end method

.method private isLocalOnly()Z
    .registers 2

    .line 2841
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mClientModeManager:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object p0

    sget-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_LOCAL_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    if-ne p0, v0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method private isMacRandomizationForceDisabledOnSsid(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 5

    .line 8694
    new-instance v0, Landroid/util/ArraySet;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f01000e

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>([Ljava/lang/Object;)V

    .line 8696
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiGlobals;->getMacRandomizationUnsupportedSsidPrefixes()Ljava/util/Set;

    move-result-object p0

    .line 8698
    invoke-interface {p0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v1, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda5;

    invoke-direct {v1, p1}, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda5;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    if-nez p0, :cond_32

    .line 8699
    iget-object p0, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_30

    goto :goto_32

    :cond_30
    const/4 p0, 0x0

    return p0

    :cond_32
    :goto_32
    const/4 p0, 0x1

    return p0
.end method

.method private isMultiLinkInfoSettableFromScanCache(Landroid/net/wifi/SupplicantState;)Z
    .registers 2

    .line 3442
    sget-object p0, Landroid/net/wifi/SupplicantState;->FOUR_WAY_HANDSHAKE:Landroid/net/wifi/SupplicantState;

    if-eq p1, p0, :cond_e

    sget-object p0, Landroid/net/wifi/SupplicantState;->GROUP_HANDSHAKE:Landroid/net/wifi/SupplicantState;

    if-eq p1, p0, :cond_e

    sget-object p0, Landroid/net/wifi/SupplicantState;->COMPLETED:Landroid/net/wifi/SupplicantState;

    if-eq p1, p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method private isNewConnectionInProgress(Ljava/lang/String;)Z
    .registers 7

    .line 5946
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectingSsidInternal()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 5956
    :cond_8
    iget v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastNetworkId:I

    const/4 v3, -0x1

    const/4 v4, 0x1

    if-eq v2, v3, :cond_14

    iget p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mTargetNetworkId:I

    if-eq v2, p0, :cond_14

    move p0, v4

    goto :goto_15

    :cond_14
    move p0, v1

    .line 5965
    :goto_15
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p0, :cond_1f

    if-nez p1, :cond_1e

    goto :goto_1f

    :cond_1e
    return v1

    :cond_1f
    :goto_1f
    return v4
.end method

.method private isPermanentWrongPasswordFailure(II)Z
    .registers 5

    const/4 v0, 0x2

    const/4 v1, 0x0

    if-eq p2, v0, :cond_5

    return v1

    .line 4641
    :cond_5
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-eqz p0, :cond_18

    .line 4642
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->hasEverConnected()Z

    move-result p0

    if-eqz p0, :cond_18

    return v1

    :cond_18
    const/4 p0, 0x1

    return p0
.end method

.method private isPrimary()Z
    .registers 2

    .line 2826
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mClientModeManager:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object p0

    sget-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne p0, v0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method private isScanOnly()Z
    .registers 2

    .line 2830
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mClientModeManager:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object p0

    sget-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SCAN_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    if-ne p0, v0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method private isSecondaryInternet()Z
    .registers 3

    .line 2835
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mClientModeManager:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v0, v1, :cond_14

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mClientModeManager:Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 2836
    invoke-virtual {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->isSecondaryInternet()Z

    move-result p0

    if-eqz p0, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method private isTrustOnFirstUseSupported()Z
    .registers 2

    .line 8553
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->getSupportedFeaturesBitSet()Ljava/util/BitSet;

    move-result-object p0

    const/16 v0, 0x34

    invoke-virtual {p0, v0}, Ljava/util/BitSet;->get(I)Z

    move-result p0

    return p0
.end method

.method private static isValidBssid(Ljava/lang/String;)Z
    .registers 2

    .line 1059
    :try_start_0
    invoke-static {p0}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object p0

    .line 1060
    sget-object v0, Landroid/net/wifi/WifiManager;->ALL_ZEROS_MAC_ADDRESS:Landroid/net/MacAddress;

    invoke-static {p0, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0
    :try_end_a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_a} :catch_d

    xor-int/lit8 p0, p0, 0x1

    return p0

    :catch_d
    const/4 p0, 0x0

    return p0
.end method

.method private isWpa3SaeSupported()Z
    .registers 2

    .line 1776
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->getSupportedFeaturesBitSet()Ljava/util/BitSet;

    move-result-object p0

    const/16 v0, 0x1b

    invoke-virtual {p0, v0}, Ljava/util/BitSet;->get(I)Z

    move-result p0

    return p0
.end method

.method private synthetic lambda$new$0()V
    .registers 1

    .line 924
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->updateCapabilities()V

    .line 925
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->updateCurrentConnectionInfo()V

    return-void
.end method

.method private synthetic lambda$sendLinkConfigurationChangedBroadcast$14(Ljava/lang/String;Landroid/content/Intent;)V
    .registers 6

    .line 3233
    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_19

    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Sending "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3234
    :cond_19
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    sget-object p1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {p0, p2, p1}, Landroid/net/wifi/WifiContext;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    return-void
.end method

.method private synthetic lambda$sendNetworkChangeBroadcastWithCurrentState$16(Landroid/net/NetworkInfo$DetailedState;)V
    .registers 3

    .line 3360
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    iget-boolean p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    invoke-static {v0, p1, p0}, Lcom/android/server/wifi/ClientModeImpl;->sendNetworkChangeBroadcast(Landroid/content/Context;Landroid/net/NetworkInfo$DetailedState;Z)V

    return-void
.end method

.method private synthetic lambda$sendRssiChangeBroadcast$13(Landroid/content/Intent;Landroid/os/Bundle;)V
    .registers 5

    .line 3221
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    sget-object v0, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    const-string v1, "android.permission.ACCESS_WIFI_STATE"

    invoke-virtual {p0, p1, v0, v1, p2}, Landroid/net/wifi/WifiContext;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method private synthetic lambda$sendSupplicantConnectionChangedBroadcast$15(Ljava/lang/String;Landroid/content/Intent;)V
    .registers 6

    .line 3254
    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_19

    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Sending "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3255
    :cond_19
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    sget-object p1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {p0, p2, p1}, Landroid/net/wifi/WifiContext;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    return-void
.end method

.method private synthetic lambda$syncQueryPasspointIcon$10(JLjava/lang/String;)Ljava/lang/Boolean;
    .registers 4

    .line 2041
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/hotspot2/PasspointManager;->queryPasspointIcon(JLjava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$syncStartSubscriptionProvisioning$12(ILandroid/net/wifi/hotspot2/OsuProvider;Landroid/net/wifi/hotspot2/IProvisioningCallback;)Ljava/lang/Boolean;
    .registers 4

    .line 2182
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/hotspot2/PasspointManager;->startSubscriptionProvisioning(ILandroid/net/wifi/hotspot2/OsuProvider;Landroid/net/wifi/hotspot2/IProvisioningCallback;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$updateLinkedNetworks$19(Landroid/net/wifi/SecurityParams;Landroid/net/wifi/WifiConfiguration;)V
    .registers 3

    .line 9224
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget p2, p2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {p0, p2, p1}, Lcom/android/server/wifi/WifiConfigManager;->setNetworkLastUsedSecurityParams(ILandroid/net/wifi/SecurityParams;)Z

    return-void
.end method

.method private logEventIfManagedNetwork(Landroid/net/wifi/WifiConfiguration;ILandroid/net/MacAddress;Ljava/lang/String;)V
    .registers 7

    if-eqz p1, :cond_42

    .line 1077
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    iget v1, p1, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    .line 1078
    invoke-virtual {v0, v1, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isAdmin(ILjava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_f

    goto :goto_42

    .line 1082
    :cond_f
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result p1

    if-eqz p1, :cond_42

    .line 1083
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f05006f

    .line 1084
    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    .line 1085
    invoke-static {p3, p0}, Landroid/net/wifi/util/ScanResultUtil;->redactBssid(Landroid/net/MacAddress;I)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x1

    if-ne p2, p1, :cond_34

    const p1, 0x33476

    .line 1087
    filled-new-array {p0, p4}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/app/admin/SecurityLog;->writeEvent(I[Ljava/lang/Object;)I

    return-void

    .line 1091
    :cond_34
    invoke-static {p2}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->supplicantEventCodeToString(I)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p0, p1, p4}, [Ljava/lang/Object;

    move-result-object p0

    const p1, 0x33475

    .line 1090
    invoke-static {p1, p0}, Landroid/app/admin/SecurityLog;->writeEvent(I[Ljava/lang/Object;)I

    :cond_42
    :goto_42
    return-void
.end method

.method private logStateAndMessage(Landroid/os/Message;Lcom/android/wifi/x/com/android/internal/util/State;)V
    .registers 5

    const/4 v0, 0x0

    .line 2359
    iput v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mMessageHandlingStatus:I

    .line 2360
    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2a

    .line 2361
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->getLogRecString(Landroid/os/Message;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    :cond_2a
    return-void
.end method

.method private macAddressFromRoute(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    const/4 v0, 0x0

    .line 4584
    :try_start_1
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    const-string v2, "/proc/net/arp"

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiInjector;->createBufferedReader(Ljava/lang/String;)Ljava/io/BufferedReader;

    move-result-object v1
    :try_end_9
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_9} :catch_57
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_9} :catch_55
    .catchall {:try_start_1 .. :try_end_9} :catchall_53

    .line 4587
    :try_start_9
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    .line 4589
    :cond_c
    :goto_c
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_34

    .line 4590
    const-string v3, "[ ]+"

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 4591
    array-length v3, v2

    const/4 v4, 0x6

    if-ge v3, v4, :cond_1d

    goto :goto_c

    :cond_1d
    const/4 v3, 0x0

    .line 4597
    aget-object v3, v2, v3

    const/4 v4, 0x3

    .line 4598
    aget-object v2, v2, v4

    .line 4600
    invoke-static {p1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_c

    move-object v0, v2

    goto :goto_34

    :catchall_2b
    move-exception p0

    move-object v0, v1

    goto :goto_6e

    :catch_2e
    move-object p1, v0

    move-object v0, v1

    goto :goto_59

    :catch_31
    move-object p1, v0

    move-object v0, v1

    goto :goto_65

    :cond_34
    :goto_34
    if-nez v0, :cond_4f

    .line 4607
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Did not find remoteAddress {"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "} in /proc/net/arp"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->loge(Ljava/lang/String;)V
    :try_end_4f
    .catch Ljava/io/FileNotFoundException; {:try_start_9 .. :try_end_4f} :catch_31
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_4f} :catch_2e
    .catchall {:try_start_9 .. :try_end_4f} :catchall_2b

    .line 4617
    :cond_4f
    :try_start_4f
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_52
    .catch Ljava/io/IOException; {:try_start_4f .. :try_end_52} :catch_6d

    goto :goto_6d

    :catchall_53
    move-exception p0

    goto :goto_6e

    :catch_55
    move-object p1, v0

    goto :goto_59

    :catch_57
    move-object p1, v0

    goto :goto_65

    .line 4613
    :goto_59
    :try_start_59
    const-string v1, "Could not read /proc/net/arp to lookup mac address"

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/ClientModeImpl;->loge(Ljava/lang/String;)V
    :try_end_5e
    .catchall {:try_start_59 .. :try_end_5e} :catchall_53

    if-eqz v0, :cond_63

    .line 4617
    :goto_60
    :try_start_60
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_63
    .catch Ljava/io/IOException; {:try_start_60 .. :try_end_63} :catch_63

    :catch_63
    :cond_63
    move-object v0, p1

    goto :goto_6d

    .line 4611
    :goto_65
    :try_start_65
    const-string v1, "Could not open /proc/net/arp to lookup mac address"

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/ClientModeImpl;->loge(Ljava/lang/String;)V
    :try_end_6a
    .catchall {:try_start_65 .. :try_end_6a} :catchall_53

    if-eqz v0, :cond_63

    goto :goto_60

    :catch_6d
    :goto_6d
    return-object v0

    :goto_6e
    if-eqz v0, :cond_73

    .line 4617
    :try_start_70
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_73
    .catch Ljava/io/IOException; {:try_start_70 .. :try_end_73} :catch_73

    .line 4622
    :catch_73
    :cond_73
    throw p0
.end method

.method private makeIpClient()V
    .registers 5

    .line 4937
    new-instance v0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;-><init>(Lcom/android/server/wifi/ClientModeImpl;Lcom/android/server/wifi/ClientModeImpl-IA;)V

    iput-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClientCallbacks:Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;

    .line 4938
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v1, v2, v3, v0}, Lcom/android/server/wifi/FrameworkFacade;->makeIpClient(Landroid/content/Context;Ljava/lang/String;Lcom/android/wifi/x/android/net/ip/IpClientCallbacks;)V

    .line 4939
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClientCallbacks:Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->awaitCreation()Z

    return-void
.end method

.method private static makeNetworkInfo(Landroid/net/NetworkInfo$DetailedState;)Landroid/net/NetworkInfo;
    .registers 6

    .line 3390
    new-instance v0, Landroid/net/NetworkInfo;

    const-string v1, "WIFI"

    const-string v2, ""

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Landroid/net/NetworkInfo;-><init>(IILjava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 3391
    invoke-virtual {v0, p0, v1, v1}, Landroid/net/NetworkInfo;->setDetailedState(Landroid/net/NetworkInfo$DetailedState;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private maybeShutdownIpclient()V
    .registers 2

    .line 4943
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClient:Lcom/android/wifi/x/android/net/ip/IpClientManager;

    if-nez v0, :cond_5

    return-void

    .line 4944
    :cond_5
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClient:Lcom/android/wifi/x/android/net/ip/IpClientManager;

    invoke-virtual {v0}, Lcom/android/wifi/x/android/net/ip/IpClientManager;->shutdown()Z

    move-result v0

    if-nez v0, :cond_13

    .line 4945
    const-string v0, "Fail to shut down IpClient"

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    return-void

    .line 4951
    :cond_13
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClientCallbacks:Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->awaitShutdown()Z

    const/4 v0, 0x0

    .line 4952
    iput-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClientCallbacks:Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;

    .line 4953
    invoke-direct {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->setIpClientManager(Lcom/android/wifi/x/android/net/ip/IpClientManager;)V

    return-void
.end method

.method private mboAssocDisallowedReasonCodeToWifiConfigurationRecentFailureReason(I)I
    .registers 2

    .line 0
    const/4 p0, 0x2

    if-eq p1, p0, :cond_18

    const/4 p0, 0x3

    if-eq p1, p0, :cond_15

    const/4 p0, 0x4

    if-eq p1, p0, :cond_12

    const/4 p0, 0x5

    if-eq p1, p0, :cond_f

    const/16 p0, 0x3ed

    return p0

    :cond_f
    const/16 p0, 0x3f1

    return p0

    :cond_12
    const/16 p0, 0x3f0

    return p0

    :cond_15
    const/16 p0, 0x3ef

    return p0

    :cond_18
    const/16 p0, 0x3ee

    return p0
.end method

.method private pollForFreshRssiIfStale()V
    .registers 5

    .line 8116
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v2}, Lcom/android/server/wifi/ExtendedWifiInfo;->getLastRssiUpdateMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiHealthMonitor:Lcom/android/server/wifi/WifiHealthMonitor;

    .line 8117
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiHealthMonitor;->getScanRssiValidTimeMs()I

    move-result v2

    int-to-long v2, v2

    cmp-long v0, v0, v2

    if-lez v0, :cond_3c

    .line 8118
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RSSI is stale, performing a one-shot poll before blocklisting."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8119
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNative;->signalPoll(Ljava/lang/String;)Lcom/android/server/wifi/WifiSignalPollResults;

    move-result-object v0

    if-eqz v0, :cond_3c

    .line 8121
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiSignalPollResults;->getRssi()I

    move-result v0

    invoke-static {v0}, Lcom/android/server/wifi/util/RssiUtil;->calculateAdjustedRssi(I)I

    move-result v0

    .line 8122
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    const/16 v1, -0x7f

    if-le v0, v1, :cond_3c

    .line 8123
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/ExtendedWifiInfo;->setRssi(I)V

    :cond_3c
    return-void
.end method

.method private processIpReachabilityFailure(I)V
    .registers 10

    .line 4419
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-nez v0, :cond_10

    .line 4424
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectingWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-nez v0, :cond_10

    .line 4428
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->handleIpReachabilityLost(I)V

    return-void

    .line 4432
    :cond_10
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    .line 4433
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mNudFailureCounter:Landroid/util/Pair;

    iget-object v3, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    sub-long v3, v1, v3

    iget-object v5, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v5}, Lcom/android/server/wifi/WifiGlobals;->getRepeatedNudFailuresWindowMs()I

    move-result v5

    int-to-long v5, v5

    cmp-long v3, v3, v5

    const/4 v4, 0x1

    if-gtz v3, :cond_49

    .line 4434
    new-instance v3, Landroid/util/Pair;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mNudFailureCounter:Landroid/util/Pair;

    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    add-int/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v3, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mNudFailureCounter:Landroid/util/Pair;

    goto :goto_58

    .line 4436
    :cond_49
    new-instance v3, Landroid/util/Pair;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v3, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mNudFailureCounter:Landroid/util/Pair;

    .line 4438
    :goto_58
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mNudFailureCounter:Landroid/util/Pair;

    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v2}, Lcom/android/server/wifi/WifiGlobals;->getRepeatedNudFailuresThreshold()I

    move-result v2

    if-lt v1, v2, :cond_89

    .line 4440
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v0, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    const/16 v2, 0xf

    invoke-virtual {v1, v0, v2}, Lcom/android/server/wifi/WifiConfigManager;->updateNetworkSelectionStatus(II)Z

    .line 4442
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->handleIpReachabilityLost(I)V

    .line 4443
    new-instance p1, Landroid/util/Pair;

    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mNudFailureCounter:Landroid/util/Pair;

    return-void

    .line 4447
    :cond_89
    invoke-direct {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->getNetworkAgentConfigInternal(Landroid/net/wifi/WifiConfiguration;)Landroid/net/NetworkAgentConfig;

    move-result-object v5

    .line 4449
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedBssidInternal()Ljava/lang/String;

    move-result-object v1

    .line 4448
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/ClientModeImpl;->getCapabilities(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Landroid/net/NetworkCapabilities;

    move-result-object v3

    .line 4451
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setInetAddress(Ljava/net/InetAddress;)V

    .line 4452
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    if-eqz p1, :cond_b4

    .line 4453
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result p1

    .line 4456
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    if-eqz p1, :cond_b1

    const/16 p1, 0x1388

    .line 4454
    invoke-virtual {v2, p1}, Landroid/net/NetworkAgent;->unregisterAfterReplacement(I)V

    goto :goto_b4

    .line 4456
    :cond_b1
    invoke-virtual {v2}, Landroid/net/NetworkAgent;->unregister()V

    .line 4459
    :cond_b4
    :goto_b4
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl;->mLinkProperties:Landroid/net/LinkProperties;

    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkFactory:Lcom/android/server/wifi/WifiNetworkFactory;

    .line 4460
    invoke-virtual {p1}, Lcom/android/wifi/x/android/net/NetworkFactory;->getProvider()Landroid/net/NetworkProvider;

    move-result-object v6

    new-instance v7, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;

    invoke-direct {v7, p0, v1}, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;-><init>(Lcom/android/server/wifi/ClientModeImpl;Lcom/android/server/wifi/ClientModeImpl-IA;)V

    .line 4459
    invoke-virtual/range {v2 .. v7}, Lcom/android/server/wifi/WifiInjector;->makeWifiNetworkAgent(Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;Landroid/net/NetworkAgentConfig;Landroid/net/NetworkProvider;Lcom/android/server/wifi/WifiNetworkAgent$Callback;)Lcom/android/server/wifi/WifiNetworkAgent;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    .line 4461
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiScoreReport:Lcom/android/server/wifi/WifiScoreReport;

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/WifiScoreReport;->setNetworkAgent(Lcom/android/server/wifi/WifiNetworkAgent;)V

    .line 4462
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result p1

    if-eqz p1, :cond_db

    .line 4463
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mQosPolicyRequestHandler:Lcom/android/server/wifi/QosPolicyRequestHandler;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    invoke-virtual {p1, v1}, Lcom/android/server/wifi/QosPolicyRequestHandler;->setNetworkAgent(Lcom/android/server/wifi/WifiNetworkAgent;)V

    .line 4470
    :cond_db
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->maybeShutdownIpclient()V

    .line 4471
    iget p1, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iput p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mTargetNetworkId:I

    .line 4472
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWaitBeforeL3ProvisioningState:Lcom/android/wifi/x/com/android/internal/util/State;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    .line 4474
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->updateCurrentConnectionInfo()V

    return-void
.end method

.method private processLegacyIpReachabilityLost(I)V
    .registers 5

    .line 4478
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    const/16 v2, 0x9

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiMetrics;->logStaEvent(Ljava/lang/String;I)V

    .line 4479
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    const/4 v2, 0x5

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiMetrics;->logWifiIsUnusableEvent(Ljava/lang/String;I)V

    .line 4481
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->getIpReachabilityDisconnectEnabled()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 4482
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->handleIpReachabilityLost(I)V

    return-void

    .line 4484
    :cond_1d
    const-string p1, "CMD_IP_REACHABILITY_LOST but disconnect disabled -- ignore"

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    return-void
.end method

.method private registerForWifiMonitorEvents()V
    .registers 8

    .line 1040
    sget-object v0, Lcom/android/server/wifi/ClientModeImpl;->WIFI_MONITOR_EVENTS:[I

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_16

    aget v3, v0, v2

    .line 1041
    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v5, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v6

    invoke-virtual {v4, v5, v3, v6}, Lcom/android/server/wifi/WifiMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 1044
    :cond_16
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiMetrics;->registerForWifiMonitorEvents(Ljava/lang/String;)V

    .line 1045
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiLastResortWatchdog:Lcom/android/server/wifi/WifiLastResortWatchdog;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/WifiLastResortWatchdog;->registerForWifiMonitorEvents(Ljava/lang/String;)V

    return-void
.end method

.method private removeCurrentNetworkAndNativeData(I)V
    .registers 3

    .line 5780
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiNative;->removeNetworkCachedData(I)V

    .line 5782
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {p1, p0}, Lcom/android/server/wifi/WifiNative;->removeAllNetworks(Ljava/lang/String;)Z

    return-void
.end method

.method private reportConnectionAttemptEnd(IIII)V
    .registers 28

    move-object/from16 v0, p0

    move/from16 v3, p1

    move/from16 v4, p3

    .line 4134
    invoke-direct {v0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    if-nez v1, :cond_10

    .line 4137
    invoke-direct {v0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectingWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    :cond_10
    move-object v8, v1

    if-nez v8, :cond_1b

    .line 4140
    const-string v0, "WifiClientModeImpl"

    const-string v1, "Unexpected null WifiConfiguration. Config may have been removed."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 4144
    :cond_1b
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mLastBssid:Ljava/lang/String;

    if-nez v1, :cond_21

    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mTargetBssid:Ljava/lang/String;

    :cond_21
    move-object v9, v1

    .line 4145
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v1

    .line 4146
    const-string v2, "<unknown ssid>"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_34

    .line 4147
    invoke-direct {v0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectingSsidInternal()Ljava/lang/String;

    move-result-object v1

    :cond_34
    const/4 v2, 0x2

    const/4 v5, 0x0

    const/4 v6, -0x1

    const/4 v7, 0x3

    const/4 v10, 0x1

    if-eq v3, v10, :cond_9a

    .line 4150
    invoke-direct {v0, v3, v4}, Lcom/android/server/wifi/ClientModeImpl;->convertToWifiBlocklistMonitorFailureReason(II)I

    move-result v11

    if-eq v11, v6, :cond_9a

    .line 4153
    iget-object v12, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    iget-object v13, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    iget v14, v0, Lcom/android/server/wifi/ClientModeImpl;->mLastScanRssi:I

    invoke-virtual {v12, v13, v14, v1, v11}, Lcom/android/server/wifi/WifiScoreCard;->noteConnectionFailure(Lcom/android/server/wifi/ExtendedWifiInfo;ILjava/lang/String;I)V

    .line 4155
    invoke-direct {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->checkAbnormalConnectionFailureAndTakeBugReport(Ljava/lang/String;)V

    .line 4156
    iget-object v12, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    iget v13, v0, Lcom/android/server/wifi/ClientModeImpl;->mLastScanRssi:I

    invoke-virtual {v12, v9, v8, v11, v13}, Lcom/android/server/wifi/WifiBlocklistMonitor;->handleBssidConnectionFailure(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;II)Z

    .line 4158
    iget-object v11, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    invoke-virtual {v11, v1}, Lcom/android/server/wifi/WifiScoreCard;->lookupNetwork(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$PerNetwork;

    move-result-object v1

    .line 4159
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->getRecentStats()Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    move-result-object v1

    .line 4161
    invoke-direct {v0}, Lcom/android/server/wifi/ClientModeImpl;->isSecondaryInternet()Z

    move-result v11

    const/16 v12, 0xb

    if-eqz v11, :cond_6c

    if-eq v3, v12, :cond_6a

    if-ne v3, v2, :cond_6c

    :cond_6a
    move v11, v10

    goto :goto_6d

    :cond_6c
    move v11, v5

    :goto_6d
    const/16 v13, 0x9

    .line 4166
    invoke-virtual {v1, v13}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getCount(I)I

    move-result v13

    const/4 v14, 0x5

    if-lt v13, v14, :cond_8b

    .line 4168
    invoke-virtual {v8}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v13

    invoke-virtual {v13}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->isNetworkEnabled()Z

    move-result v13

    if-eqz v13, :cond_8b

    if-nez v11, :cond_8b

    .line 4170
    iget-object v11, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v13, v0, Lcom/android/server/wifi/ClientModeImpl;->mTargetNetworkId:I

    const/16 v14, 0xc

    invoke-virtual {v11, v13, v14}, Lcom/android/server/wifi/WifiConfigManager;->updateNetworkSelectionStatus(II)Z

    .line 4173
    :cond_8b
    invoke-virtual {v1, v12}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getCount(I)I

    move-result v1

    if-lt v1, v7, :cond_9a

    .line 4175
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v11, v0, Lcom/android/server/wifi/ClientModeImpl;->mTargetNetworkId:I

    const/16 v12, 0x8

    invoke-virtual {v1, v11, v12}, Lcom/android/server/wifi/WifiConfigManager;->updateNetworkSelectionStatus(II)Z

    .line 4181
    :cond_9a
    iget v1, v8, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    if-eq v1, v6, :cond_b5

    if-ne v3, v10, :cond_a6

    .line 4183
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiMetrics;->incrementNumOfCarrierWifiConnectionSuccess()V

    goto :goto_b5

    :cond_a6
    if-ne v3, v7, :cond_b0

    if-eq v4, v10, :cond_b0

    .line 4188
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiMetrics;->incrementNumOfCarrierWifiConnectionAuthFailure()V

    goto :goto_b5

    .line 4190
    :cond_b0
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiMetrics;->incrementNumOfCarrierWifiConnectionNonAuthFailure()V

    :cond_b5
    :goto_b5
    if-ne v3, v2, :cond_b9

    move v1, v10

    goto :goto_ba

    :cond_b9
    move v1, v5

    :goto_ba
    if-ne v3, v7, :cond_bf

    if-eq v4, v7, :cond_bf

    move v5, v10

    :cond_bf
    if-nez v1, :cond_c3

    if-eqz v5, :cond_da

    .line 4199
    :cond_c3
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v2, v0, Lcom/android/server/wifi/ClientModeImpl;->mTargetNetworkId:I

    .line 4200
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiConfigManager;->isInFlakyRandomizationSsidHotlist(I)Z

    move-result v1

    if-eqz v1, :cond_da

    .line 4201
    invoke-direct {v0}, Lcom/android/server/wifi/ClientModeImpl;->isPrimary()Z

    move-result v1

    if-eqz v1, :cond_da

    .line 4202
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mConnectionFailureNotifier:Lcom/android/server/wifi/ConnectionFailureNotifier;

    iget v2, v0, Lcom/android/server/wifi/ClientModeImpl;->mTargetNetworkId:I

    .line 4203
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/ConnectionFailureNotifier;->showFailedToConnectDueToNoRandomizedMacSupportNotification(I)V

    .line 4206
    :cond_da
    invoke-virtual {v8}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidate()Landroid/net/wifi/ScanResult;

    move-result-object v10

    .line 4207
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result v1

    if-ne v1, v6, :cond_ee

    if-eqz v10, :cond_ee

    .line 4209
    iget v1, v10, Landroid/net/wifi/ScanResult;->frequency:I

    :cond_ee
    move v6, v1

    .line 4213
    iget-wide v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mL2ConnectedStateTimestamp:J

    iget-wide v11, v0, Lcom/android/server/wifi/ClientModeImpl;->mL2ConnectingStateTimestamp:J

    sub-long v13, v1, v11

    const-wide/16 v15, 0x0

    cmp-long v5, v13, v15

    if-lez v5, :cond_ff

    sub-long/2addr v1, v11

    move-wide/from16 v19, v1

    goto :goto_101

    :cond_ff
    move-wide/from16 v19, v15

    .line 4215
    :goto_101
    iget-wide v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mL3ConnectedStateTimestamp:J

    iget-wide v11, v0, Lcom/android/server/wifi/ClientModeImpl;->mL3ProvisioningStateTimestamp:J

    sub-long v13, v1, v11

    cmp-long v5, v13, v15

    if-lez v5, :cond_10d

    sub-long v15, v1, v11

    :cond_10d
    move-wide/from16 v21, v15

    .line 4217
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v2, v0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    move-object/from16 v17, v1

    move-object/from16 v18, v2

    invoke-virtual/range {v17 .. v22}, Lcom/android/server/wifi/WifiMetrics;->reportConnectingDuration(Ljava/lang/String;JJ)V

    .line 4220
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v2, v0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    move/from16 v7, p4

    move v5, v4

    move/from16 v4, p2

    invoke-virtual/range {v1 .. v7}, Lcom/android/server/wifi/WifiMetrics;->endConnectionEvent(Ljava/lang/String;IIIII)V

    .line 4222
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    iget-object v2, v0, Lcom/android/server/wifi/ClientModeImpl;->mClientModeManager:Lcom/android/server/wifi/ConcreteClientModeManager;

    move/from16 v3, p1

    move/from16 v4, p3

    move-object v6, v8

    move-object v5, v9

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/wifi/WifiConnectivityManager;->handleConnectionAttemptEnded(Lcom/android/server/wifi/ClientModeManager;IILjava/lang/String;Landroid/net/wifi/WifiConfiguration;)V

    .line 4225
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkFactory:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-virtual {v1, v3, v6, v5, v4}, Lcom/android/server/wifi/WifiNetworkFactory;->handleConnectionAttemptEnded(ILandroid/net/wifi/WifiConfiguration;Ljava/lang/String;I)V

    .line 4227
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    .line 4228
    invoke-direct {v0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedBssidInternal()Ljava/lang/String;

    move-result-object v2

    .line 4227
    invoke-virtual {v1, v3, v6, v2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->handleConnectionAttemptEnded(ILandroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V

    if-eqz v10, :cond_154

    .line 4229
    iget-object v1, v10, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    .line 4230
    invoke-direct {v0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedBssidInternal()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_154

    .line 4231
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiMetrics;->incrementNumBssidDifferentSelectionBetweenFrameworkAndFirmware()V

    .line 4233
    :cond_154
    invoke-direct/range {p0 .. p1}, Lcom/android/server/wifi/ClientModeImpl;->handleConnectionAttemptEndForDiagnostics(I)V

    return-void
.end method

.method private reportConnectionAttemptStart(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;II)V
    .registers 15

    .line 4087
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    const/4 v1, 0x0

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->isAuthenticationSimBased()Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    .line 4088
    invoke-virtual {v0, v2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isOobPseudonymFeatureEnabled(I)Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 v0, 0x1

    move v7, v0

    goto :goto_19

    :cond_18
    move v7, v1

    .line 4091
    :goto_19
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    .line 4094
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->getClientRoleForMetrics(Landroid/net/wifi/WifiConfiguration;)I

    move-result v8

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    move v9, p4

    .line 4092
    invoke-virtual/range {v2 .. v9}, Lcom/android/server/wifi/WifiMetrics;->startConnectionEvent(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;IZII)I

    move-result p1

    .line 4095
    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    invoke-virtual {p2}, Lcom/android/server/wifi/DeviceConfigFacade;->isOverlappingConnectionBugreportEnabled()Z

    move-result p2

    if-eqz p2, :cond_42

    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 4097
    invoke-virtual {p2}, Lcom/android/server/wifi/DeviceConfigFacade;->getOverlappingConnectionDurationThresholdMs()I

    move-result p2

    if-le p1, p2, :cond_42

    .line 4099
    const-string p1, "Detect abnormal overlapping connection"

    .line 4100
    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

    const-string p3, "Wi-Fi BugReport: overlapping connection"

    invoke-virtual {p2, p3, p1}, Lcom/android/server/wifi/WifiDiagnostics;->takeBugReport(Ljava/lang/String;Ljava/lang/String;)V

    .line 4102
    :cond_42
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mClientModeManager:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {p1, v1, p2}, Lcom/android/server/wifi/WifiDiagnostics;->reportConnectionEvent(BLcom/android/server/wifi/ClientModeManager;)V

    .line 4104
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isPrimary()Z

    move-result p1

    if-eqz p1, :cond_54

    .line 4105
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWrongPasswordNotifier:Lcom/android/server/wifi/WrongPasswordNotifier;

    invoke-virtual {p0}, Lcom/android/server/wifi/WrongPasswordNotifier;->onNewConnectionAttempt()V

    :cond_54
    return-void
.end method

.method private retrieveConnectedNetworkDefaultGateway()Z
    .registers 6

    .line 9132
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedWifiConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_1b

    .line 9134
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "can\'t fetch config of current network id "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastNetworkId:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logi(Ljava/lang/String;)V

    return v1

    .line 9139
    :cond_1b
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mLinkProperties:Landroid/net/LinkProperties;

    if-nez v2, :cond_25

    .line 9140
    const-string v0, "cannot retrieve default gateway from null link properties"

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logi(Ljava/lang/String;)V

    return v1

    .line 9144
    :cond_25
    invoke-virtual {v2}, Landroid/net/LinkProperties;->getRoutes()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/RouteInfo;

    .line 9145
    invoke-virtual {v3}, Landroid/net/RouteInfo;->isDefaultRoute()Z

    move-result v4

    if-eqz v4, :cond_2d

    .line 9146
    invoke-virtual {v3}, Landroid/net/RouteInfo;->getDestination()Landroid/net/IpPrefix;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/IpPrefix;->getAddress()Ljava/net/InetAddress;

    move-result-object v4

    instance-of v4, v4, Ljava/net/Inet4Address;

    if-eqz v4, :cond_2d

    .line 9147
    invoke-virtual {v3}, Landroid/net/RouteInfo;->hasGateway()Z

    move-result v4

    if-eqz v4, :cond_2d

    .line 9148
    invoke-virtual {v3}, Landroid/net/RouteInfo;->getGateway()Ljava/net/InetAddress;

    move-result-object v2

    invoke-virtual {v2}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v2

    goto :goto_5b

    :cond_5a
    const/4 v2, 0x0

    .line 9153
    :goto_5b
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_67

    .line 9154
    const-string v0, "default gateway ipv4 is null"

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logi(Ljava/lang/String;)V

    return v1

    .line 9158
    :cond_67
    invoke-direct {p0, v2}, Lcom/android/server/wifi/ClientModeImpl;->macAddressFromRoute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 9159
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_83

    .line 9160
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "default gateway mac fetch failed for ipv4 addr = "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logi(Ljava/lang/String;)V

    return v1

    .line 9164
    :cond_83
    iget-boolean v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_a2

    .line 9165
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Default Gateway MAC address of "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastBssid:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " from routes is : "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logi(Ljava/lang/String;)V

    .line 9168
    :cond_a2
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v4, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastNetworkId:I

    invoke-virtual {v2, v4, v3}, Lcom/android/server/wifi/WifiConfigManager;->setNetworkDefaultGwMacAddress(ILjava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_c7

    .line 9169
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "default gateway mac set failed for "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " network"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logi(Ljava/lang/String;)V

    return v1

    .line 9173
    :cond_c7
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    move-result p0

    return p0
.end method

.method private retrieveFactoryMacAddressAndStoreIfNecessary()Landroid/net/MacAddress;
    .registers 8

    .line 8385
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 8386
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->isSaveFactoryMacToConfigStoreEnabled()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 8389
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isPrimary()Z

    move-result v2

    if-eqz v2, :cond_13

    .line 8390
    sget-object v2, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_STA_FACTORY_MAC_ADDRESS:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    goto :goto_15

    :cond_13
    sget-object v2, Lcom/android/server/wifi/WifiSettingsConfigStore;->SECONDARY_WIFI_STA_FACTORY_MAC_ADDRESS:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 8389
    :goto_15
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_22

    .line 8391
    invoke-static {v1}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object p0

    return-object p0

    .line 8393
    :cond_22
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiNative;->getStaFactoryMacAddress(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v1

    .line 8394
    const-string v2, "Secondary"

    const-string v3, "Primary"

    const-string v4, "WifiClientModeImpl"

    if-nez v1, :cond_44

    .line 8396
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isPrimary()Z

    move-result p0

    if-eqz p0, :cond_39

    move-object v2, v3

    :cond_39
    const-string p0, " failed to retrieve factory MAC address"

    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    :cond_44
    if-eqz v0, :cond_7a

    .line 8401
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isPrimary()Z

    move-result v5

    if-eqz v5, :cond_51

    .line 8402
    sget-object v5, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_STA_FACTORY_MAC_ADDRESS:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    goto :goto_53

    :cond_51
    sget-object v5, Lcom/android/server/wifi/WifiSettingsConfigStore;->SECONDARY_WIFI_STA_FACTORY_MAC_ADDRESS:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 8403
    :goto_53
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    .line 8401
    invoke-virtual {v0, v5, v6}, Lcom/android/server/wifi/WifiSettingsConfigStore;->put(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Object;)V

    .line 8404
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isPrimary()Z

    move-result v5

    if-eqz v5, :cond_67

    move-object v5, v3

    goto :goto_68

    :cond_67
    move-object v5, v2

    :goto_68
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " factory MAC address stored in config store: "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 8407
    :cond_7a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isPrimary()Z

    move-result p0

    if-eqz p0, :cond_86

    move-object v2, v3

    :cond_86
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " factory MAC address retrieved: "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method private selectCandidateSecurityParamsIfNecessary(Landroid/net/wifi/WifiConfiguration;Ljava/util/List;)V
    .registers 8

    .line 8590
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidateSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v0

    if-eqz v0, :cond_b

    return-void

    .line 8591
    :cond_b
    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_28

    .line 8592
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Select candidate security params for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8597
    :cond_28
    invoke-interface {p2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p2

    new-instance v0, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda10;

    invoke-direct {v0, p1}, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda10;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    .line 8598
    invoke-interface {p2, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p2

    new-instance v0, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda11;

    invoke-direct {v0}, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda11;-><init>()V

    .line 8600
    invoke-interface {p2, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p2

    .line 8601
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    .line 8602
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

    .line 8603
    invoke-virtual {v0, p1, p2}, Lcom/android/server/wifi/WifiNetworkSelector;->getCandidatesForUserSelection(Landroid/net/wifi/WifiConfiguration;Ljava/util/List;)Ljava/util/List;

    move-result-object p2

    .line 8604
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

    invoke-virtual {v0, p2}, Lcom/android/server/wifi/WifiNetworkSelector;->selectNetwork(Ljava/util/List;)Landroid/net/wifi/WifiConfiguration;

    .line 8608
    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {p2, v0}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p2

    const/4 v0, 0x0

    if-eqz p2, :cond_8b

    .line 8610
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidateSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v1

    if-eqz v1, :cond_8b

    .line 8611
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidateSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v1

    .line 8612
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Select best-fit security params: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_105

    .line 8613
    :cond_8b
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getLastUsedSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v1

    if-eqz v1, :cond_c5

    .line 8614
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getLastUsedSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_c5

    .line 8615
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getLastUsedSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v1

    .line 8616
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Select the last used security params: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_105

    .line 8618
    :cond_c5
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getSecurityParamsList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda12;

    invoke-direct {v2}, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda12;-><init>()V

    .line 8619
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 8620
    invoke-interface {v1}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/SecurityParams;

    if-eqz v1, :cond_fc

    .line 8622
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Select the first available security params: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 8623
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 8622
    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_105

    .line 8625
    :cond_fc
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object v2

    const-string v3, "No available security params."

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 8629
    :goto_105
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setCandidateSecurityParams(Landroid/net/wifi/SecurityParams;)V

    .line 8632
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-nez p2, :cond_113

    goto :goto_11b

    .line 8634
    :cond_113
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidate()Landroid/net/wifi/ScanResult;

    move-result-object v0

    :goto_11b
    const/4 p2, 0x0

    .line 8632
    invoke-virtual {p0, p1, v0, p2, v1}, Lcom/android/server/wifi/WifiConfigManager;->setNetworkCandidateScanResult(ILandroid/net/wifi/ScanResult;ILandroid/net/wifi/SecurityParams;)Z

    return-void
.end method

.method private sendConnectedState()V
    .registers 2

    .line 7559
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    invoke-virtual {v0}, Landroid/net/NetworkAgent;->markConnected()V

    .line 7560
    sget-object v0, Landroid/net/NetworkInfo$DetailedState;->CONNECTED:Landroid/net/NetworkInfo$DetailedState;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->sendNetworkChangeBroadcast(Landroid/net/NetworkInfo$DetailedState;)V

    return-void
.end method

.method private sendLinkConfigurationChangedBroadcast()V
    .registers 6

    .line 3226
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.net.wifi.LINK_CONFIGURATION_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x4000000

    .line 3227
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 3229
    iget-boolean v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_19

    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Queuing broadcast=ACTION_LINK_CONFIGURATION_CHANGED"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3230
    :cond_19
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mBroadcastQueue:Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mClientModeManager:Lcom/android/server/wifi/ConcreteClientModeManager;

    new-instance v3, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda4;

    const-string v4, "broadcast=ACTION_LINK_CONFIGURATION_CHANGED"

    invoke-direct {v3, p0, v4, v0}, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;Landroid/content/Intent;)V

    invoke-virtual {v1, v2, v3}, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;->queueOrSendBroadcast(Lcom/android/server/wifi/ClientModeManager;Lcom/android/server/wifi/ClientModeManagerBroadcastQueue$QueuedBroadcast;)V

    return-void
.end method

.method public static sendNetworkChangeBroadcast(Landroid/content/Context;Landroid/net/NetworkInfo$DetailedState;Z)V
    .registers 6

    .line 3367
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x4000000

    .line 3368
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 3369
    invoke-static {p1}, Lcom/android/server/wifi/ClientModeImpl;->makeNetworkInfo(Landroid/net/NetworkInfo$DetailedState;)Landroid/net/NetworkInfo;

    move-result-object v1

    .line 3370
    const-string v2, "networkInfo"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    if-eqz p2, :cond_2a

    .line 3372
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Sending broadcast=NETWORK_STATE_CHANGED_ACTION networkAgentState="

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "WifiClientModeImpl"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3376
    :cond_2a
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result p1

    if-eqz p1, :cond_4d

    .line 3377
    sget-object p1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p0

    .line 3379
    invoke-static {}, Landroid/app/BroadcastOptions;->makeBasic()Landroid/app/BroadcastOptions;

    move-result-object p1

    const/4 p2, 0x1

    .line 3380
    invoke-virtual {p1, p2}, Landroid/app/BroadcastOptions;->setDeliveryGroupPolicy(I)Landroid/app/BroadcastOptions;

    move-result-object p1

    const/4 p2, 0x2

    .line 3381
    invoke-virtual {p1, p2}, Landroid/app/BroadcastOptions;->setDeferralPolicy(I)Landroid/app/BroadcastOptions;

    move-result-object p1

    .line 3382
    invoke-virtual {p1}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object p1

    .line 3383
    invoke-virtual {p0, v0, p1}, Landroid/content/Context;->sendStickyBroadcast(Landroid/content/Intent;Landroid/os/Bundle;)V

    return-void

    .line 3385
    :cond_4d
    sget-object p1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {p0, v0, p1}, Landroid/content/Context;->sendStickyBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    return-void
.end method

.method private sendNetworkChangeBroadcast(Landroid/net/NetworkInfo$DetailedState;)V
    .registers 5

    .line 3267
    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIsAutoRoaming:Z

    .line 3282
    iget-boolean v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_29

    .line 3283
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "sendNetworkChangeBroadcast oldState="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgentState:Landroid/net/NetworkInfo$DetailedState;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " newState="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " hidden="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    :cond_29
    if-nez v0, :cond_36

    .line 3288
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgentState:Landroid/net/NetworkInfo$DetailedState;

    if-ne p1, v0, :cond_30

    goto :goto_36

    .line 3294
    :cond_30
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgentState:Landroid/net/NetworkInfo$DetailedState;

    .line 3295
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->sendNetworkChangeBroadcastWithCurrentState()V

    return-void

    .line 3289
    :cond_36
    :goto_36
    iget-boolean p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_3f

    .line 3290
    const-string p1, "sendNetworkChangeBroadcast skipped due to hidden or same state"

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    :cond_3f
    return-void
.end method

.method private sendNetworkChangeBroadcastWithCurrentState()V
    .registers 5

    .line 3346
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgentState:Landroid/net/NetworkInfo$DetailedState;

    .line 3347
    iget-boolean v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_1b

    .line 3348
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Queueing broadcast=NETWORK_STATE_CHANGED_ACTION networkAgentState="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3351
    :cond_1b
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getNetworkStateListenerCmmRole()I

    move-result v1

    .line 3352
    invoke-direct {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->convertDetailedStateToNetworkStateChangedCode(Landroid/net/NetworkInfo$DetailedState;)I

    move-result v2

    const/4 v3, -0x1

    if-eq v1, v3, :cond_31

    if-eq v2, v3, :cond_31

    .line 3355
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v3}, Lcom/android/server/wifi/WifiInjector;->getActiveModeWarden()Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Lcom/android/server/wifi/ActiveModeWarden;->onNetworkStateChanged(II)V

    .line 3358
    :cond_31
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mBroadcastQueue:Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mClientModeManager:Lcom/android/server/wifi/ConcreteClientModeManager;

    new-instance v3, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda13;

    invoke-direct {v3, p0, v0}, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda13;-><init>(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/NetworkInfo$DetailedState;)V

    invoke-virtual {v1, v2, v3}, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;->queueOrSendBroadcast(Lcom/android/server/wifi/ClientModeManager;Lcom/android/server/wifi/ClientModeManagerBroadcastQueue$QueuedBroadcast;)V

    return-void
.end method

.method private sendRssiChangeBroadcast(I)V
    .registers 6

    .line 3203
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mBatteryStatsManager:Landroid/os/BatteryStatsManager;

    invoke-virtual {v0, p1}, Landroid/os/BatteryStatsManager;->reportWifiRssiChanged(I)V

    .line 3204
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    .line 3205
    invoke-static {v0, p1}, Lcom/android/server/wifi/util/RssiUtil;->calculateSignalLevel(Landroid/content/Context;I)I

    move-result v0

    const/16 v1, 0x26

    .line 3204
    invoke-static {v1, v0}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(II)V

    .line 3207
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.net.wifi.RSSI_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x4000000

    .line 3208
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 3209
    const-string v1, "newRssi"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 3211
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result p1

    if-eqz p1, :cond_3a

    .line 3212
    invoke-static {}, Landroid/app/BroadcastOptions;->makeBasic()Landroid/app/BroadcastOptions;

    move-result-object p1

    const/4 v1, 0x1

    .line 3213
    invoke-virtual {p1, v1}, Landroid/app/BroadcastOptions;->setDeliveryGroupPolicy(I)Landroid/app/BroadcastOptions;

    move-result-object p1

    const/4 v1, 0x2

    .line 3214
    invoke-virtual {p1, v1}, Landroid/app/BroadcastOptions;->setDeferralPolicy(I)Landroid/app/BroadcastOptions;

    move-result-object p1

    .line 3215
    invoke-virtual {p1}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object p1

    goto :goto_3b

    :cond_3a
    const/4 p1, 0x0

    .line 3219
    :goto_3b
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mBroadcastQueue:Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mClientModeManager:Lcom/android/server/wifi/ConcreteClientModeManager;

    new-instance v3, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda9;

    invoke-direct {v3, p0, v0, p1}, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/wifi/ClientModeImpl;Landroid/content/Intent;Landroid/os/Bundle;)V

    invoke-virtual {v1, v2, v3}, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;->queueOrSendBroadcast(Lcom/android/server/wifi/ClientModeManager;Lcom/android/server/wifi/ClientModeManagerBroadcastQueue$QueuedBroadcast;)V

    return-void
.end method

.method private sendSupplicantConnectionChangedBroadcast(Z)V
    .registers 6

    .line 3245
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.net.wifi.supplicant.CONNECTION_CHANGE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x4000000

    .line 3246
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 3247
    const-string v1, "connected"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 3248
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "broadcast=SUPPLICANT_CONNECTION_CHANGE_ACTION EXTRA_SUPPLICANT_CONNECTED="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3250
    iget-boolean v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_30

    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Queuing "

    invoke-virtual {v2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3251
    :cond_30
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mBroadcastQueue:Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mClientModeManager:Lcom/android/server/wifi/ConcreteClientModeManager;

    new-instance v3, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda14;

    invoke-direct {v3, p0, p1, v0}, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda14;-><init>(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;Landroid/content/Intent;)V

    invoke-virtual {v1, v2, v3}, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;->queueOrSendBroadcast(Lcom/android/server/wifi/ClientModeManager;Lcom/android/server/wifi/ClientModeManagerBroadcastQueue$QueuedBroadcast;)V

    return-void
.end method

.method private setAssociationRejectionStatusInConfig(ILcom/android/server/wifi/AssocRejectEventInfo;)V
    .registers 5

    .line 9296
    iget v0, p2, Lcom/android/server/wifi/AssocRejectEventInfo;->statusCode:I

    const/16 v1, 0x11

    if-eq v0, v1, :cond_14

    const/16 v1, 0x1e

    if-eq v0, v1, :cond_12

    const/16 v1, 0x22

    if-eq v0, v1, :cond_f

    return-void

    :cond_f
    const/16 v1, 0x3eb

    goto :goto_14

    :cond_12
    const/16 v1, 0x3ea

    .line 9314
    :cond_14
    :goto_14
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 9315
    iget-object v0, p2, Lcom/android/server/wifi/AssocRejectEventInfo;->mboAssocDisallowedInfo:Lcom/android/server/wifi/MboOceController$MboAssocDisallowedAttr;

    if-eqz v0, :cond_25

    .line 9316
    iget p2, v0, Lcom/android/server/wifi/MboOceController$MboAssocDisallowedAttr;->mReasonCode:I

    invoke-direct {p0, p2}, Lcom/android/server/wifi/ClientModeImpl;->mboAssocDisallowedReasonCodeToWifiConfigurationRecentFailureReason(I)I

    move-result v1

    goto :goto_2b

    .line 9318
    :cond_25
    iget-object p2, p2, Lcom/android/server/wifi/AssocRejectEventInfo;->oceRssiBasedAssocRejectInfo:Lcom/android/server/wifi/MboOceController$OceRssiBasedAssocRejectAttr;

    if-eqz p2, :cond_2b

    const/16 v1, 0x3f2

    .line 9323
    :cond_2b
    :goto_2b
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/WifiConfigManager;->setRecentFailureAssociationStatus(II)V

    return-void
.end method

.method private setConfigurationsPriorToIpClientProvisioning(Landroid/net/wifi/WifiConfiguration;)V
    .registers 3

    .line 8703
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClient:Lcom/android/wifi/x/android/net/ip/IpClientManager;

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getHttpProxy()Landroid/net/ProxyInfo;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/wifi/x/android/net/ip/IpClientManager;->setHttpProxy(Landroid/net/ProxyInfo;)Z

    .line 8704
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f080012

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2b

    .line 8706
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClient:Lcom/android/wifi/x/android/net/ip/IpClientManager;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/wifi/x/android/net/ip/IpClientManager;->setTcpBufferSizes(Ljava/lang/String;)Z

    :cond_2b
    return-void
.end method

.method private setCurrentMacToFactoryMac(Landroid/net/wifi/WifiConfiguration;)V
    .registers 5

    .line 4686
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->retrieveFactoryMacAddressAndStoreIfNecessary()Landroid/net/MacAddress;

    move-result-object v0

    if-nez v0, :cond_10

    .line 4688
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Fail to set factory MAC address. Factory MAC is null."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 4691
    :cond_10
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiNative;->getMacAddress(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 4692
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5b

    .line 4693
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Lcom/android/server/wifi/WifiNative;->setStaMacAddress(Ljava/lang/String;Landroid/net/MacAddress;)Z

    move-result v1

    if-eqz v1, :cond_3d

    .line 4694
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v1, v2, v0}, Lcom/android/server/wifi/WifiNative;->removeNetworkCachedDataIfNeeded(ILandroid/net/MacAddress;)V

    .line 4695
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    const/16 v1, 0x11

    invoke-virtual {v0, p0, v1, p1}, Lcom/android/server/wifi/WifiMetrics;->logStaEvent(Ljava/lang/String;ILandroid/net/wifi/WifiConfiguration;)V

    return-void

    .line 4697
    :cond_3d
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Failed to set MAC address to \'"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 4698
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 4697
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5b
    return-void
.end method

.method private setIpClientManager(Lcom/android/wifi/x/android/net/ip/IpClientManager;)V
    .registers 2

    .line 9404
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClient:Lcom/android/wifi/x/android/net/ip/IpClientManager;

    .line 9405
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiScoreReport:Lcom/android/server/wifi/WifiScoreReport;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiScoreReport;->setIpClientManager(Lcom/android/wifi/x/android/net/ip/IpClientManager;)V

    return-void
.end method

.method private setMultiLinkInfoFromScanCache(Ljava/lang/String;)V
    .registers 7

    if-nez p1, :cond_3

    return-void

    .line 3406
    :cond_3
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    .line 3407
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v1

    .line 3406
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiConfigManager;->getScanDetailCacheForNetwork(I)Lcom/android/server/wifi/ScanDetailCache;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_17

    .line 3410
    invoke-virtual {v0, p1}, Lcom/android/server/wifi/ScanDetailCache;->getScanResult(Ljava/lang/String;)Landroid/net/wifi/ScanResult;

    move-result-object p1

    goto :goto_18

    :cond_17
    move-object p1, v1

    :goto_18
    if-eqz p1, :cond_5c

    .line 3419
    invoke-virtual {p1}, Landroid/net/wifi/ScanResult;->getApMldMacAddress()Landroid/net/MacAddress;

    move-result-object v0

    if-eqz v0, :cond_5c

    .line 3420
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p1}, Landroid/net/wifi/ScanResult;->getApMldMacAddress()Landroid/net/MacAddress;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setApMldMacAddress(Landroid/net/MacAddress;)V

    .line 3421
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p1}, Landroid/net/wifi/ScanResult;->getApMloLinkId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setApMloLinkId(I)V

    .line 3423
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3424
    invoke-virtual {p1}, Landroid/net/wifi/ScanResult;->getAffiliatedMloLinks()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_56

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/MloLink;

    .line 3425
    new-instance v2, Landroid/net/wifi/MloLink;

    const-wide/16 v3, 0x0

    invoke-direct {v2, v1, v3, v4}, Landroid/net/wifi/MloLink;-><init>(Landroid/net/wifi/MloLink;J)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3f

    .line 3427
    :cond_56
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/ExtendedWifiInfo;->setAffiliatedMloLinks(Ljava/util/List;)V

    goto :goto_6e

    .line 3429
    :cond_5c
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p1, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setApMldMacAddress(Landroid/net/MacAddress;)V

    .line 3430
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/ExtendedWifiInfo;->setApMloLinkId(I)V

    .line 3431
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/ExtendedWifiInfo;->setAffiliatedMloLinks(Ljava/util/List;)V

    .line 3433
    :goto_6e
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->updateCurrentConnectionInfo()V

    return-void
.end method

.method private setMulticastFilter(Z)V
    .registers 3

    .line 1067
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClient:Lcom/android/wifi/x/android/net/ip/IpClientManager;

    if-eqz v0, :cond_9

    .line 1068
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClient:Lcom/android/wifi/x/android/net/ip/IpClientManager;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/net/ip/IpClientManager;->setMulticastFilter(Z)Z

    :cond_9
    return-void
.end method

.method private setSelectedRcoiForPasspoint(Landroid/net/wifi/WifiConfiguration;)V
    .registers 6

    .line 9353
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v0

    if-eqz v0, :cond_24

    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->roamingConsortiumIds:[J

    if-eqz v0, :cond_24

    array-length v0, v0

    if-lez v0, :cond_24

    .line 9355
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

    .line 9356
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getPasspointUniqueId()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 9355
    invoke-virtual {p0, v0, v1}, Lcom/android/server/wifi/hotspot2/PasspointManager;->getSelectedRcoiForNetwork(Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-eqz p0, :cond_24

    .line 9358
    iget-object p0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {p0, v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setSelectedRcoi(J)V

    :cond_24
    return-void
.end method

.method private setSuspendOptimizationsNative(IZ)V
    .registers 13

    .line 2908
    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    const/4 v1, 0x5

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x2

    const-string v5, " stack:"

    const v6, 0x7f02006f

    const-string v7, " "

    const-string v8, " - "

    if-eqz v0, :cond_8a

    .line 2909
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v9, "setSuspendOptimizationsNative: "

    invoke-direct {v0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v9, " -want "

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    .line 2910
    invoke-virtual {v9}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9, v6}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2912
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v9

    aget-object v9, v9, v4

    invoke-virtual {v9}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2913
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v9

    aget-object v9, v9, v3

    invoke-virtual {v9}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2914
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v9

    aget-object v9, v9, v2

    invoke-virtual {v9}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2915
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v9

    aget-object v9, v9, v1

    invoke-virtual {v9}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2909
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    .line 2935
    :cond_8a
    iget v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mSuspendOptNeedsDisabled:I

    if-eqz p2, :cond_114

    not-int v9, p1

    and-int/2addr v0, v9

    .line 2920
    iput v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mSuspendOptNeedsDisabled:I

    if-nez v0, :cond_113

    .line 2922
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    .line 2923
    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_113

    .line 2925
    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_10b

    .line 2926
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v6, "setSuspendOptimizationsNative do it "

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2927
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p1

    aget-object p1, p1, v4

    invoke-virtual {p1}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2928
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p1

    aget-object p1, p1, v3

    invoke-virtual {p1}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2929
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p1

    aget-object p1, p1, v2

    invoke-virtual {p1}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2930
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p1

    aget-object p1, p1, v1

    invoke-virtual {p1}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2926
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    .line 2932
    :cond_10b
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    const/4 p2, 0x1

    invoke-virtual {p1, p0, p2}, Lcom/android/server/wifi/WifiNative;->setSuspendOptimizations(Ljava/lang/String;Z)Z

    :cond_113
    return-void

    :cond_114
    or-int/2addr p1, v0

    .line 2935
    iput p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mSuspendOptNeedsDisabled:I

    .line 2936
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    const/4 p2, 0x0

    invoke-virtual {p1, p0, p2}, Lcom/android/server/wifi/WifiNative;->setSuspendOptimizations(Ljava/lang/String;Z)Z

    return-void
.end method

.method private setTargetBssid(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Z
    .registers 6

    if-eqz p1, :cond_58

    if-nez p2, :cond_5

    goto :goto_58

    .line 435
    :cond_5
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    if-eqz v0, :cond_28

    .line 437
    iget-boolean p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz p2, :cond_27

    .line 438
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "force BSSID to "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "due to config"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_27
    move-object p2, v0

    .line 441
    :cond_28
    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_4d

    .line 442
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setTargetBssid set to "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " key="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 443
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 442
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 445
    :cond_4d
    iput-object p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mTargetBssid:Ljava/lang/String;

    .line 446
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setNetworkSelectionBSSID(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_58
    :goto_58
    const/4 p0, 0x0

    return p0
.end method

.method private setupClientMode()V
    .registers 7

    .line 4707
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setupClientMode() ifacename = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    .line 4709
    invoke-direct {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->setMulticastFilter(Z)V

    .line 4710
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->registerForWifiMonitorEvents()V

    .line 4711
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isPrimary()Z

    move-result v1

    if-eqz v1, :cond_29

    .line 4712
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiLastResortWatchdog:Lcom/android/server/wifi/WifiLastResortWatchdog;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiLastResortWatchdog;->clearAllFailureCounts()V

    .line 4714
    :cond_29
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-boolean v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiNative;->setSupplicantLogLevel(Z)V

    .line 4717
    const-string v1, "any"

    iput-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mTargetBssid:Ljava/lang/String;

    const/4 v1, -0x1

    .line 4718
    iput v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mTargetNetworkId:I

    const/4 v2, 0x0

    .line 4719
    iput-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastBssid:Ljava/lang/String;

    const/4 v3, 0x0

    .line 4720
    iput-boolean v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpProvisioningTimedOut:Z

    .line 4721
    iput v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastNetworkId:I

    .line 4722
    iput v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastSubId:I

    .line 4723
    iput-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastSimBasedConnectionCarrierName:Ljava/lang/String;

    .line 4724
    iput v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastSignalLevel:I

    .line 4725
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mEnabledTdlsPeers:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    .line 4727
    invoke-direct {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->sendSupplicantConnectionChangedBroadcast(Z)V

    .line 4729
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Lcom/android/server/wifi/WifiNative;->setExternalSim(Ljava/lang/String;Z)Z

    .line 4731
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiDiagnostics;->startPktFateMonitoring(Ljava/lang/String;)V

    .line 4732
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiDiagnostics;->startLogging(Ljava/lang/String;)V

    .line 4734
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mMboOceController:Lcom/android/server/wifi/MboOceController;

    invoke-virtual {v1}, Lcom/android/server/wifi/MboOceController;->enable()V

    .line 4739
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 4740
    invoke-virtual {v4}, Lcom/android/server/wifi/WifiGlobals;->isBluetoothConnected()Z

    move-result v4

    .line 4739
    invoke-virtual {v1, v2, v4}, Lcom/android/server/wifi/WifiNative;->setBluetoothCoexistenceScanMode(Ljava/lang/String;Z)Z

    .line 4741
    sget-object v1, Landroid/net/NetworkInfo$DetailedState;->DISCONNECTED:Landroid/net/NetworkInfo$DetailedState;

    invoke-direct {p0, v1}, Lcom/android/server/wifi/ClientModeImpl;->sendNetworkChangeBroadcast(Landroid/net/NetworkInfo$DetailedState;)V

    .line 4747
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiNative;->stopFilteringMulticastV4Packets(Ljava/lang/String;)Z

    .line 4748
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiNative;->stopFilteringMulticastV6Packets(Ljava/lang/String;)Z

    .line 4751
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    iget v4, p0, Lcom/android/server/wifi/ClientModeImpl;->mSuspendOptNeedsDisabled:I

    if-nez v4, :cond_a0

    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    .line 4752
    invoke-virtual {v4}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f02006f

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v4

    if-eqz v4, :cond_a0

    move v4, v0

    goto :goto_a1

    :cond_a0
    move v4, v3

    .line 4751
    :goto_a1
    invoke-virtual {v1, v2, v4}, Lcom/android/server/wifi/WifiNative;->setSuspendOptimizations(Ljava/lang/String;Z)Z

    .line 4755
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->enablePowerSave()Z

    .line 4758
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lcom/android/server/wifi/WifiNative;->enableStaAutoReconnect(Ljava/lang/String;Z)Z

    .line 4760
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiNative;->setConcurrencyPriority(Z)Z

    .line 4761
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mClientModeManager:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v0, v1, :cond_c2

    .line 4763
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConnectivityHelper:Lcom/android/server/wifi/WifiConnectivityHelper;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiConnectivityHelper;->getFirmwareRoamingInfo()Z

    .line 4767
    :cond_c2
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->retrieveFactoryMacAddressAndStoreIfNecessary()Landroid/net/MacAddress;

    .line 4768
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->updateCurrentConnectionInfo()V

    return-void
.end method

.method private shouldDropConnectionRequest(I)Z
    .registers 5

    .line 1478
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_a

    return v0

    .line 1481
    :cond_a
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

    invoke-virtual {p0}, Lcom/android/server/wifi/ScanRequestProxy;->getScanResults()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v1, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda15;

    invoke-direct {v1, p1}, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda15;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    .line 1482
    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 1483
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 1484
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_2e

    return v0

    :cond_2e
    const/4 v1, 0x2

    .line 1488
    invoke-virtual {p1, v1}, Landroid/net/wifi/WifiConfiguration;->getSecurityParams(I)Landroid/net/wifi/SecurityParams;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_5d

    .line 1489
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->isEnabled()Z

    move-result v1

    if-nez v1, :cond_5d

    .line 1490
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v1, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda16;

    invoke-direct {v1}, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda16;-><init>()V

    invoke-interface {p1, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p1

    if-eqz p1, :cond_4c

    return v0

    .line 1494
    :cond_4c
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda17;

    invoke-direct {p1}, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda17;-><init>()V

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    if-nez p0, :cond_5c

    return v0

    :cond_5c
    return v2

    .line 1501
    :cond_5d
    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiConfiguration;->getSecurityParams(I)Landroid/net/wifi/SecurityParams;

    move-result-object v1

    if-eqz v1, :cond_8a

    .line 1502
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->isEnabled()Z

    move-result v1

    if-nez v1, :cond_8a

    .line 1503
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v1, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda18;

    invoke-direct {v1}, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda18;-><init>()V

    invoke-interface {p1, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p1

    if-eqz p1, :cond_79

    return v0

    .line 1507
    :cond_79
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda19;

    invoke-direct {p1}, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda19;-><init>()V

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    if-nez p0, :cond_89

    return v0

    :cond_89
    return v2

    :cond_8a
    const/4 v1, 0x3

    .line 1514
    invoke-virtual {p1, v1}, Landroid/net/wifi/WifiConfiguration;->getSecurityParams(I)Landroid/net/wifi/SecurityParams;

    move-result-object p1

    if-eqz p1, :cond_c8

    .line 1515
    invoke-virtual {p1}, Landroid/net/wifi/SecurityParams;->isEnabled()Z

    move-result p1

    if-nez p1, :cond_c8

    .line 1516
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v1, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda20;

    invoke-direct {v1}, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda20;-><init>()V

    invoke-interface {p1, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p1

    if-eqz p1, :cond_a7

    return v0

    .line 1520
    :cond_a7
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v1, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda21;

    invoke-direct {v1}, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda21;-><init>()V

    invoke-interface {p1, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p1

    if-eqz p1, :cond_b7

    return v0

    .line 1524
    :cond_b7
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda22;

    invoke-direct {p1}, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda22;-><init>()V

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    if-nez p0, :cond_c7

    return v0

    :cond_c7
    return v2

    :cond_c8
    return v0
.end method

.method private shouldIgnoreNudDisconnectForWapiInCn()Z
    .registers 4

    .line 4490
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    .line 4492
    :cond_8
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->disableNudDisconnectsForWapiInSpecificCc()Z

    move-result v0

    if-eqz v0, :cond_3a

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 4493
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiCountryCode()Lcom/android/server/wifi/WifiCountryCode;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiCountryCode;->getCountryCode()Ljava/lang/String;

    move-result-object v0

    .line 4492
    const-string v2, "CN"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_23

    goto :goto_3a

    .line 4496
    :cond_23
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-eqz p0, :cond_3a

    .line 4497
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedProtocols:Ljava/util/BitSet;

    const/4 v2, 0x3

    invoke-virtual {v0, v2}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-nez v0, :cond_38

    .line 4498
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getAuthType()I

    move-result p0

    if-nez p0, :cond_3a

    :cond_38
    const/4 p0, 0x1

    return p0

    :cond_3a
    :goto_3a
    return v1
.end method

.method private shouldSendLinkSpeedUpdate(FF)Z
    .registers 6

    const/4 p0, 0x0

    cmpg-float v0, p2, p0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-gtz v0, :cond_d

    cmpl-float p0, p1, p0

    if-lez p0, :cond_c

    return v2

    :cond_c
    return v1

    :cond_d
    div-float/2addr p1, p2

    const/high16 p0, 0x3f800000    # 1.0f

    sub-float/2addr p0, p1

    .line 3106
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const p1, 0x3e4ccccd    # 0.2f

    cmpl-float p0, p0, p1

    if-ltz p0, :cond_1d

    return v2

    :cond_1d
    return v1
.end method

.method private startIpClient(Landroid/net/wifi/WifiConfiguration;Z)Z
    .registers 13

    .line 8712
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClient:Lcom/android/wifi/x/android/net/ip/IpClientManager;

    const/4 v1, 0x0

    if-eqz v0, :cond_1ab

    if-nez p1, :cond_9

    goto/16 :goto_1ab

    .line 8717
    :cond_9
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getIpAssignment()Landroid/net/IpConfiguration$IpAssignment;

    move-result-object v0

    sget-object v2, Landroid/net/IpConfiguration$IpAssignment;->STATIC:Landroid/net/IpConfiguration$IpAssignment;

    const/4 v3, 0x1

    if-ne v0, v2, :cond_14

    move v0, v3

    goto :goto_15

    :cond_14
    move v0, v1

    .line 8718
    :goto_15
    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    if-eqz v2, :cond_23

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 8721
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiGlobals;->isConnectedMacRandomizationEnabled()Z

    move-result v2

    if-eqz v2, :cond_23

    move v2, v3

    goto :goto_24

    :cond_23
    move v2, v1

    .line 8722
    :goto_24
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->getOuiInternal(Landroid/net/wifi/WifiConfiguration;)Ljava/util/List;

    move-result-object v4

    .line 8723
    iget-object v5, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object v6, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 8724
    invoke-static {v6}, Landroid/net/wifi/WifiSsid;->fromString(Ljava/lang/String;)Landroid/net/wifi/WifiSsid;

    move-result-object v6

    invoke-virtual {v5, v6, v4}, Lcom/android/server/wifi/WifiConfigManager;->getCustomDhcpOptions(Landroid/net/wifi/WifiSsid;Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    .line 8725
    iget-boolean v5, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v5, :cond_7d

    .line 8726
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v5

    .line 8727
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "startIpClient netId="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v7, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastNetworkId:I

    invoke-static {v7}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "  roam="

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v5, p0, Lcom/android/server/wifi/ClientModeImpl;->mIsAutoRoaming:Z

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, " static="

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, " randomMac="

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, " isFilsConnection="

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    .line 8735
    :cond_7d
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getCurrentBssidInternalMacAddress()Landroid/net/MacAddress;

    move-result-object v5

    .line 8736
    iget-object v6, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastL2KeyAndGroupHint:Landroid/util/Pair;

    const/4 v7, 0x0

    if-eqz v6, :cond_8b

    .line 8737
    iget-object v8, v6, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    goto :goto_8c

    :cond_8b
    move-object v8, v7

    :goto_8c
    if-eqz v6, :cond_93

    .line 8739
    iget-object v6, v6, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    goto :goto_94

    :cond_93
    move-object v6, v7

    .line 8740
    :goto_94
    new-instance v9, Lcom/android/wifi/x/android/net/shared/Layer2Information;

    invoke-direct {v9, v8, v6, v5}, Lcom/android/wifi/x/android/net/shared/Layer2Information;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/MacAddress;)V

    .line 8743
    new-instance v5, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;

    invoke-direct {v5}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;-><init>()V

    iget-object v6, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 8745
    invoke-virtual {v5, v6}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->withDisplayName(Ljava/lang/String;)Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;

    move-result-object v5

    iget v6, p1, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    .line 8746
    invoke-virtual {v5, v6}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->withCreatorUid(I)Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;

    move-result-object v5

    .line 8747
    invoke-virtual {v5, v9}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->withLayer2Information(Lcom/android/wifi/x/android/net/shared/Layer2Information;)Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;

    move-result-object v5

    .line 8748
    invoke-direct {p0, v4}, Lcom/android/server/wifi/ClientModeImpl;->convertToInternalDhcpOptions(Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    invoke-virtual {v5, v4}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->withDhcpOptions(Ljava/util/List;)Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;

    move-result-object v4

    if-eqz v2, :cond_bb

    .line 8751
    invoke-virtual {v4}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->withRandomMacAddress()Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;

    .line 8753
    :cond_bb
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v2}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v5, 0x7f020028

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-nez v2, :cond_d0

    .line 8754
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isPrimary()Z

    move-result v2

    if-eqz v2, :cond_db

    .line 8757
    :cond_d0
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v5, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v2, v5}, Lcom/android/server/wifi/WifiNative;->getApfCapabilities(Ljava/lang/String;)Landroid/net/apf/ApfCapabilities;

    move-result-object v2

    invoke-virtual {v4, v2}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->withApfCapabilities(Landroid/net/apf/ApfCapabilities;)Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;

    .line 8759
    :cond_db
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v2

    if-eqz v2, :cond_103

    .line 8761
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isSendDhcpHostnameEnabled()Z

    move-result v2

    const/4 v5, 0x2

    if-eqz v2, :cond_ea

    move v2, v3

    goto :goto_eb

    :cond_ea
    move v2, v5

    .line 8764
    :goto_eb
    iget-object v6, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v6}, Lcom/android/server/wifi/WifiGlobals;->getSendDhcpHostnameRestriction()I

    move-result v6

    .line 8766
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isOpenNetwork()Z

    move-result v8

    if-eqz v8, :cond_fb

    and-int/2addr v6, v3

    if-eqz v6, :cond_ff

    goto :goto_100

    :cond_fb
    and-int/2addr v6, v5

    if-eqz v6, :cond_ff

    goto :goto_100

    :cond_ff
    move v5, v2

    .line 8777
    :goto_100
    invoke-virtual {v4, v5}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->withHostnameSetting(I)Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;

    :cond_103
    if-eqz p2, :cond_124

    .line 8780
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->stopIpClient()V

    if-eqz v0, :cond_112

    .line 8782
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {p1, p0}, Lcom/android/server/wifi/WifiNative;->flushAllHlp(Ljava/lang/String;)Z

    return v1

    .line 8785
    :cond_112
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->setConfigurationsPriorToIpClientProvisioning(Landroid/net/wifi/WifiConfiguration;)V

    .line 8786
    invoke-virtual {v4}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->withPreconnection()Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;

    move-result-object p1

    .line 8787
    invoke-virtual {p1}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->withPreDhcpAction()Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;

    move-result-object p1

    const p2, 0x8ca0

    .line 8788
    invoke-virtual {p1, p2}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->withProvisioningTimeoutMs(I)Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;

    goto :goto_18f

    .line 8790
    :cond_124
    sget-object p2, Landroid/net/NetworkInfo$DetailedState;->OBTAINING_IPADDR:Landroid/net/NetworkInfo$DetailedState;

    invoke-direct {p0, p2}, Lcom/android/server/wifi/ClientModeImpl;->sendNetworkChangeBroadcast(Landroid/net/NetworkInfo$DetailedState;)V

    .line 8794
    const-string p2, "ObtainingIpAddress"

    invoke-virtual {p0, p2}, Lcom/android/server/wifi/ClientModeImpl;->clearTargetBssid(Ljava/lang/String;)Z

    .line 8804
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->stopDhcpSetup()V

    .line 8805
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->setConfigurationsPriorToIpClientProvisioning(Landroid/net/wifi/WifiConfiguration;)V

    .line 8807
    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    if-eqz p2, :cond_13d

    invoke-virtual {p2}, Landroid/net/NetworkAgent;->getNetwork()Landroid/net/Network;

    move-result-object p2

    goto :goto_13e

    :cond_13d
    move-object p2, v7

    .line 8808
    :goto_13e
    invoke-virtual {v4, p2}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->withNetwork(Landroid/net/Network;)Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;

    if-nez v0, :cond_184

    .line 8811
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->getScanResultInternal(Landroid/net/wifi/WifiConfiguration;)Landroid/net/wifi/ScanResult;

    move-result-object p1

    if-eqz p1, :cond_17c

    .line 8813
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 8815
    invoke-virtual {p1}, Landroid/net/wifi/ScanResult;->getInformationElements()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_156
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_173

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/ScanResult$InformationElement;

    .line 8816
    new-instance v5, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$ScanResultInfo$InformationElement;

    .line 8817
    invoke-virtual {v2}, Landroid/net/wifi/ScanResult$InformationElement;->getId()I

    move-result v6

    invoke-virtual {v2}, Landroid/net/wifi/ScanResult$InformationElement;->getBytes()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-direct {v5, v6, v2}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$ScanResultInfo$InformationElement;-><init>(ILjava/nio/ByteBuffer;)V

    .line 8818
    invoke-interface {p2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_156

    .line 8820
    :cond_173
    new-instance v7, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$ScanResultInfo;

    iget-object v0, p1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    iget-object p1, p1, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-direct {v7, v0, p1, p2}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$ScanResultInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 8823
    :cond_17c
    invoke-virtual {v4, v7}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->withScanResultInfo(Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$ScanResultInfo;)Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;

    move-result-object p1

    .line 8824
    invoke-virtual {p1}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->withPreDhcpAction()Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;

    goto :goto_18f

    .line 8826
    :cond_184
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getStaticIpConfiguration()Landroid/net/StaticIpConfiguration;

    move-result-object p1

    .line 8827
    invoke-virtual {v4, p1}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->withStaticConfiguration(Landroid/net/StaticIpConfiguration;)Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;

    move-result-object p1

    .line 8828
    invoke-virtual {p1}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->withoutIpReachabilityMonitor()Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;

    .line 8831
    :goto_18f
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f020048

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p1

    if-eqz p1, :cond_1a1

    .line 8833
    invoke-virtual {v4, v1}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->withProvisioningTimeoutMs(I)Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;

    .line 8835
    :cond_1a1
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClient:Lcom/android/wifi/x/android/net/ip/IpClientManager;

    invoke-virtual {v4}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->build()Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/net/ip/IpClientManager;->startProvisioning(Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;)Z

    return v3

    :cond_1ab
    :goto_1ab
    return v1
.end method

.method private startWifiIPPacketOffload(ILandroid/net/KeepalivePacketData;I)I
    .registers 11

    .line 1867
    :try_start_0
    invoke-virtual {p2}, Landroid/net/KeepalivePacketData;->getPacket()[B

    move-result-object v4

    .line 1868
    invoke-direct {p0, p2}, Lcom/android/server/wifi/ClientModeImpl;->getDstMacForKeepalive(Landroid/net/KeepalivePacketData;)[B

    move-result-object v3

    .line 1869
    invoke-static {p2}, Lcom/android/server/wifi/ClientModeImpl;->getEtherProtoForKeepalive(Landroid/net/KeepalivePacketData;)I

    move-result v5
    :try_end_c
    .catch Landroid/net/InvalidPacketException; {:try_start_0 .. :try_end_c} :catch_3f

    .line 1874
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    mul-int/lit16 v6, p3, 0x3e8

    move v2, p1

    invoke-virtual/range {v0 .. v6}, Lcom/android/server/wifi/WifiNative;->startSendingOffloadedPacket(Ljava/lang/String;I[B[BII)I

    move-result p1

    if-eqz p1, :cond_3d

    .line 1877
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "startWifiIPPacketOffload("

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, "): hardware error "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->loge(Ljava/lang/String;)V

    const/16 p0, -0x1f

    return p0

    :cond_3d
    const/4 p0, 0x0

    return p0

    :catch_3f
    move-exception v0

    move-object p0, v0

    .line 1871
    invoke-virtual {p0}, Landroid/net/InvalidPacketException;->getError()I

    move-result p0

    return p0
.end method

.method private stopClientMode()V
    .registers 4

    const/16 v0, 0x2711

    const/4 v1, 0x0

    .line 4775
    invoke-direct {p0, v1, v0}, Lcom/android/server/wifi/ClientModeImpl;->handleNetworkDisconnect(ZI)V

    .line 4778
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/WifiDiagnostics;->stopLogging(Ljava/lang/String;)V

    .line 4780
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mMboOceController:Lcom/android/server/wifi/MboOceController;

    invoke-virtual {v0}, Lcom/android/server/wifi/MboOceController;->disable()V

    .line 4781
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->maybeShutdownIpclient()V

    .line 4782
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->deregisterForWifiMonitorEvents()V

    .line 4784
    invoke-direct {p0, v1}, Lcom/android/server/wifi/ClientModeImpl;->sendSupplicantConnectionChangedBroadcast(Z)V

    return-void
.end method

.method private stopDhcpSetup()V
    .registers 1

    .line 1266
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->handlePostDhcpSetup()V

    .line 1267
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->stopIpClient()V

    return-void
.end method

.method private stopIpClient()V
    .registers 4

    .line 1250
    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_1b

    .line 1251
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "stopIpClient IpClientWithPreConnection: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClientWithPreConnection:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1254
    :cond_1b
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClient:Lcom/android/wifi/x/android/net/ip/IpClientManager;

    const/4 v1, 0x0

    if-eqz v0, :cond_2e

    .line 1255
    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClientWithPreConnection:Z

    if-eqz v0, :cond_29

    .line 1256
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClient:Lcom/android/wifi/x/android/net/ip/IpClientManager;

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/android/net/ip/IpClientManager;->notifyPreconnectionComplete(Z)Z

    .line 1258
    :cond_29
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClient:Lcom/android/wifi/x/android/net/ip/IpClientManager;

    invoke-virtual {v0}, Lcom/android/wifi/x/android/net/ip/IpClientManager;->stop()Z

    .line 1260
    :cond_2e
    iput-boolean v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClientWithPreConnection:Z

    .line 1261
    iput-boolean v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mSentHLPs:Z

    return-void
.end method

.method private stopWifiIPPacketOffload(I)I
    .registers 5

    .line 1886
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/android/server/wifi/WifiNative;->stopSendingOffloadedPacket(Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_26

    .line 1888
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "stopWifiIPPacketOffload("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "): hardware error "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->loge(Ljava/lang/String;)V

    const/16 p0, -0x1f

    return p0

    :cond_26
    const/4 p0, 0x0

    return p0
.end method

.method static unexpectedDisconnectedReason(I)Z
    .registers 2

    .line 0
    const/4 v0, 0x2

    if-eq p0, v0, :cond_30

    const/4 v0, 0x6

    if-eq p0, v0, :cond_30

    const/4 v0, 0x7

    if-eq p0, v0, :cond_30

    const/16 v0, 0x8

    if-eq p0, v0, :cond_30

    const/16 v0, 0x9

    if-eq p0, v0, :cond_30

    const/16 v0, 0xe

    if-eq p0, v0, :cond_30

    const/16 v0, 0xf

    if-eq p0, v0, :cond_30

    const/16 v0, 0x10

    if-eq p0, v0, :cond_30

    const/16 v0, 0x12

    if-eq p0, v0, :cond_30

    const/16 v0, 0x13

    if-eq p0, v0, :cond_30

    const/16 v0, 0x17

    if-eq p0, v0, :cond_30

    const/16 v0, 0x22

    if-ne p0, v0, :cond_2e

    goto :goto_30

    :cond_2e
    const/4 p0, 0x0

    return p0

    :cond_30
    :goto_30
    const/4 p0, 0x1

    return p0
.end method

.method private unwantedNetwork(I)V
    .registers 3

    const v0, 0x20090

    .line 5970
    invoke-virtual {p0, v0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(II)V

    return-void
.end method

.method private updateAllowedKeyManagementSchemesFromScanResult(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/ScanResult;)V
    .registers 7

    .line 8566
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isFilsSha256Supported()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_10

    .line 8567
    invoke-static {p2}, Landroid/net/wifi/util/ScanResultUtil;->isScanResultForFilsSha256Network(Landroid/net/wifi/ScanResult;)Z

    move-result v0

    if-eqz v0, :cond_10

    move v0, v2

    goto :goto_11

    :cond_10
    move v0, v1

    .line 8568
    :goto_11
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isFilsSha384Supported()Z

    move-result v3

    if-eqz v3, :cond_1e

    .line 8569
    invoke-static {p2}, Landroid/net/wifi/util/ScanResultUtil;->isScanResultForFilsSha384Network(Landroid/net/wifi/ScanResult;)Z

    move-result p2

    if-eqz p2, :cond_1e

    move v1, v2

    .line 8565
    :cond_1e
    invoke-virtual {p1, v0, v1}, Landroid/net/wifi/WifiConfiguration;->enableFils(ZZ)V

    .line 8570
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget p2, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 8571
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isFilsSha256Enabled()Z

    move-result v0

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isFilsSha384Enabled()Z

    move-result p1

    .line 8570
    invoke-virtual {p0, p2, v0, p1}, Lcom/android/server/wifi/WifiConfigManager;->updateFilsAkms(IZZ)V

    return-void
.end method

.method private updateApfCapabilitiesOnRoleChangedToPrimary()V
    .registers 3

    .line 9023
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f020028

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_28

    .line 9026
    :cond_10
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClient:Lcom/android/wifi/x/android/net/ip/IpClientManager;

    if-eqz v0, :cond_28

    .line 9027
    const-string v0, "WifiClientModeImpl"

    const-string v1, "Role changed to primary - Update APF capabilities in IpClient"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 9028
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClient:Lcom/android/wifi/x/android/net/ip/IpClientManager;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v1, p0}, Lcom/android/server/wifi/WifiNative;->getApfCapabilities(Ljava/lang/String;)Landroid/net/apf/ApfCapabilities;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/wifi/x/android/net/ip/IpClientManager;->updateApfCapabilities(Landroid/net/apf/ApfCapabilities;)Z

    :cond_28
    :goto_28
    return-void
.end method

.method private updateAssociatedMloLinksFromLinksInfoWhenBssFreqChanged(I)Z
    .registers 8

    .line 3451
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNative;->getConnectionMloLinksInfo(Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return v1

    :cond_c
    move v2, v1

    .line 3456
    :goto_d
    iget-object v3, v0, Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;->links:[Lcom/android/server/wifi/WifiNative$ConnectionMloLink;

    array-length v4, v3

    if-ge v2, v4, :cond_73

    .line 3457
    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    aget-object v3, v3, v2

    invoke-virtual {v3}, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->getLinkId()I

    move-result v3

    invoke-virtual {v4, v3}, Lcom/android/server/wifi/ExtendedWifiInfo;->getAffiliatedMloLink(I)Landroid/net/wifi/MloLink;

    move-result-object v3

    if-eqz v3, :cond_70

    .line 3458
    iget-object v4, v0, Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;->links:[Lcom/android/server/wifi/WifiNative$ConnectionMloLink;

    aget-object v4, v4, v2

    invoke-virtual {v4}, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->getFrequencyMHz()I

    move-result v4

    if-ne v4, p1, :cond_70

    .line 3460
    invoke-virtual {v3}, Landroid/net/wifi/MloLink;->getChannel()I

    move-result v4

    invoke-virtual {v3}, Landroid/net/wifi/MloLink;->getBand()I

    move-result v5

    .line 3459
    invoke-static {v4, v5}, Landroid/net/wifi/ScanResult;->convertChannelToFrequencyMhzIfSupported(II)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_70

    if-eq p1, v4, :cond_70

    .line 3462
    invoke-virtual {v3}, Landroid/net/wifi/MloLink;->getRssi()I

    move-result v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v1

    if-ne v0, v1, :cond_60

    .line 3463
    invoke-virtual {v3}, Landroid/net/wifi/MloLink;->getChannel()I

    move-result v0

    .line 3464
    invoke-virtual {v3}, Landroid/net/wifi/MloLink;->getBand()I

    move-result v1

    .line 3463
    invoke-static {v0, v1}, Landroid/net/wifi/ScanResult;->convertChannelToFrequencyMhzIfSupported(II)I

    move-result v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    .line 3464
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result v1

    if-ne v0, v1, :cond_60

    .line 3465
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setFrequency(I)V

    .line 3468
    :cond_60
    invoke-static {p1}, Landroid/net/wifi/ScanResult;->convertFrequencyMhzToChannelIfSupported(I)I

    move-result p0

    invoke-virtual {v3, p0}, Landroid/net/wifi/MloLink;->setChannel(I)V

    .line 3469
    invoke-static {p1}, Landroid/net/wifi/ScanResult;->toBand(I)I

    move-result p0

    invoke-virtual {v3, p0}, Landroid/net/wifi/MloLink;->setBand(I)V

    const/4 p0, 0x1

    return p0

    :cond_70
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_73
    return v1
.end method

.method private updateBlockListAffiliatedBssids()V
    .registers 6

    .line 3648
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3649
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getAffiliatedMloLinks()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_f
    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_41

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/MloLink;

    .line 3650
    invoke-virtual {v2}, Landroid/net/wifi/MloLink;->getApMacAddress()Landroid/net/MacAddress;

    move-result-object v3

    if-eqz v3, :cond_f

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v3

    .line 3651
    invoke-virtual {v2}, Landroid/net/wifi/MloLink;->getApMacAddress()Landroid/net/MacAddress;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 3650
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f

    .line 3652
    invoke-virtual {v2}, Landroid/net/wifi/MloLink;->getApMacAddress()Landroid/net/MacAddress;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_f

    .line 3655
    :cond_41
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0, v0}, Lcom/android/server/wifi/WifiBlocklistMonitor;->setAffiliatedBssids(Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method private updateCapabilities(Landroid/net/NetworkCapabilities;)V
    .registers 2

    .line 5772
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    if-nez p0, :cond_5

    return-void

    .line 5775
    :cond_5
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNetworkAgent;->sendNetworkCapabilitiesAndCache(Landroid/net/NetworkCapabilities;)V

    return-void
.end method

.method private updateCapabilities(Landroid/net/wifi/WifiConfiguration;)V
    .registers 3

    .line 5768
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedBssidInternal()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/ClientModeImpl;->getCapabilities(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Landroid/net/NetworkCapabilities;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->updateCapabilities(Landroid/net/NetworkCapabilities;)V

    return-void
.end method

.method private updateCurrentConnectionInfo()V
    .registers 2

    .line 9364
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isPrimary()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 9365
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getActiveModeWarden()Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->updateCurrentConnectionInfo()V

    :cond_f
    return-void
.end method

.method private updateInterfaceCapabilities()V
    .registers 5

    .line 1784
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->getDeviceWiphyCapabilities()Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;

    move-result-object v0

    if-eqz v0, :cond_60

    .line 1788
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f020009

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1b

    const/16 v1, 0x8

    .line 1789
    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->setWifiStandardSupport(IZ)V

    .line 1791
    :cond_1b
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f020008

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    if-eqz v1, :cond_2e

    const/4 v1, 0x6

    .line 1792
    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->setWifiStandardSupport(IZ)V

    .line 1800
    :cond_2e
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v1

    const/4 v2, 0x3

    if-eqz v1, :cond_40

    .line 1801
    invoke-virtual {v0}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->getMaxNumberAkms()I

    move-result v1

    if-lt v1, v2, :cond_40

    .line 1802
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiGlobals;->setWpa3SaeUpgradeOffloadEnabled()V

    .line 1804
    :cond_40
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v1

    if-eqz v1, :cond_59

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiNative;->isSupplicantAidlServiceVersionAtLeast(I)Z

    move-result v1

    if-eqz v1, :cond_59

    .line 1805
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isWpa3SaeSupported()Z

    move-result v1

    if-eqz v1, :cond_59

    .line 1806
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiGlobals;->enableWpa3SaeH2eSupport()V

    .line 1809
    :cond_59
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v1, p0, v0}, Lcom/android/server/wifi/WifiNative;->setDeviceWiphyCapabilities(Ljava/lang/String;Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;)V

    :cond_60
    return-void
.end method

.method private updateLayer2Information()V
    .registers 6

    .line 3773
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClient:Lcom/android/wifi/x/android/net/ip/IpClientManager;

    if-eqz v0, :cond_39

    .line 3774
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiScoreCard;->getL2KeyAndGroupHint(Lcom/android/server/wifi/ExtendedWifiInfo;)Landroid/util/Pair;

    move-result-object v0

    .line 3775
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastL2KeyAndGroupHint:Landroid/util/Pair;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_39

    .line 3776
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    .line 3777
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/wifi/util/NativeUtil;->getMacAddressOrNull(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v1

    .line 3778
    new-instance v2, Lcom/android/wifi/x/android/net/shared/Layer2Information;

    iget-object v3, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v4, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-direct {v2, v3, v4, v1}, Lcom/android/wifi/x/android/net/shared/Layer2Information;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/MacAddress;)V

    .line 3785
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClient:Lcom/android/wifi/x/android/net/ip/IpClientManager;

    invoke-virtual {v1, v2}, Lcom/android/wifi/x/android/net/ip/IpClientManager;->updateLayer2Information(Lcom/android/wifi/x/android/net/shared/Layer2Information;)Z

    move-result v1

    if-eqz v1, :cond_36

    .line 3786
    iput-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastL2KeyAndGroupHint:Landroid/util/Pair;

    return-void

    :cond_36
    const/4 v0, 0x0

    .line 3788
    iput-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastL2KeyAndGroupHint:Landroid/util/Pair;

    :cond_39
    return-void
.end method

.method private updateLinkBandwidth(Landroid/net/NetworkCapabilities$Builder;)V
    .registers 7

    .line 5704
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v0

    const/16 v1, -0x7f

    if-eq v0, v1, :cond_1f

    .line 5706
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiScoreCard;->lookupNetwork(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$PerNetwork;

    move-result-object v0

    .line 5707
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->getTxLinkBandwidthKbps()I

    move-result v1

    .line 5708
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->getRxLinkBandwidthKbps()I

    move-result v0

    goto :goto_32

    .line 5711
    :cond_1f
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getMaxSupportedTxLinkSpeedMbps()I

    move-result v0

    .line 5712
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getMaxSupportedRxLinkSpeedMbps()I

    move-result v1

    mul-int/lit16 v0, v0, 0x3e8

    mul-int/lit16 v1, v1, 0x3e8

    move v4, v1

    move v1, v0

    move v0, v4

    .line 5716
    :goto_32
    iget-boolean v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_4f

    .line 5717
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "reported txKbps "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " rxKbps "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    :cond_4f
    if-lez v1, :cond_54

    .line 5720
    invoke-virtual {p1, v1}, Landroid/net/NetworkCapabilities$Builder;->setLinkUpstreamBandwidthKbps(I)Landroid/net/NetworkCapabilities$Builder;

    :cond_54
    if-lez v0, :cond_59

    .line 5723
    invoke-virtual {p1, v0}, Landroid/net/NetworkCapabilities$Builder;->setLinkDownstreamBandwidthKbps(I)Landroid/net/NetworkCapabilities$Builder;

    :cond_59
    return-void
.end method

.method private updateLinkBandwidthAndCapabilities(Lcom/android/server/wifi/WifiLinkLayerStats;ZJJ)V
    .registers 17

    .line 3115
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiScoreCard;->lookupNetwork(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$PerNetwork;

    move-result-object v2

    .line 3116
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastLinkLayerStats:Lcom/android/server/wifi/WifiLinkLayerStats;

    iget-object v5, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    move-object v4, p1

    move-wide v6, p3

    move-wide v8, p5

    invoke-virtual/range {v2 .. v9}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->updateLinkBandwidth(Lcom/android/server/wifi/WifiLinkLayerStats;Lcom/android/server/wifi/WifiLinkLayerStats;Lcom/android/server/wifi/ExtendedWifiInfo;JJ)V

    .line 3117
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->getTxLinkBandwidthKbps()I

    move-result p1

    .line 3118
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->getRxLinkBandwidthKbps()I

    move-result p3

    .line 3119
    iget p4, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastTxKbps:I

    sub-int p4, p1, p4

    invoke-static {p4}, Ljava/lang/Math;->abs(I)I

    move-result p4

    .line 3120
    iget v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastRxKbps:I

    sub-int v0, p3, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    .line 3121
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f050064

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    mul-int/lit8 p4, p4, 0x64

    .line 3123
    iget v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastTxKbps:I

    mul-int/2addr v3, v1

    if-gt p4, v3, :cond_4b

    mul-int/lit8 v0, v0, 0x64

    iget p4, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastRxKbps:I

    mul-int/2addr v1, p4

    if-gt v0, v1, :cond_4b

    if-eqz p2, :cond_52

    .line 3126
    :cond_4b
    iput p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastTxKbps:I

    .line 3127
    iput p3, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastRxKbps:I

    .line 3128
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->updateCapabilities()V

    .line 3131
    :cond_52
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiDataStall:Lcom/android/server/wifi/WifiDataStall;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiDataStall;->getTxThroughputKbps()I

    move-result p1

    .line 3132
    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiDataStall:Lcom/android/server/wifi/WifiDataStall;

    invoke-virtual {p2}, Lcom/android/server/wifi/WifiDataStall;->getRxThroughputKbps()I

    move-result p2

    if-gez p2, :cond_63

    if-lez p1, :cond_63

    move p2, p1

    .line 3136
    :cond_63
    iget p3, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastTxKbps:I

    iget p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastRxKbps:I

    filled-new-array {p3, p0}, [I

    move-result-object p0

    .line 3137
    filled-new-array {p1, p2}, [I

    move-result-object p1

    .line 3138
    invoke-virtual {v2, p0, p1}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->updateBwMetrics([I[I)V

    return-void
.end method

.method private updateLinkLayerStatsRssiAndScoreReport()V
    .registers 2

    const v0, 0x20054

    .line 7362
    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    return-void
.end method

.method private updateLinkLayerStatsRssiSpeedFrequencyCapabilities(JJ)Lcom/android/server/wifi/WifiLinkLayerStats;
    .registers 17

    .line 2996
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->getWifiLinkLayerStats()Lcom/android/server/wifi/WifiLinkLayerStats;

    move-result-object v1

    .line 2997
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/WifiNative;->signalPoll(Ljava/lang/String;)Lcom/android/server/wifi/WifiSignalPollResults;

    move-result-object v0

    if-nez v0, :cond_f

    return-object v1

    .line 3002
    :cond_f
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiSignalPollResults;->getRssi()I

    move-result v2

    invoke-static {v2}, Lcom/android/server/wifi/util/RssiUtil;->calculateAdjustedRssi(I)I

    move-result v2

    .line 3003
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiSignalPollResults;->getTxLinkSpeed()I

    move-result v3

    .line 3004
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiSignalPollResults;->getFrequency()I

    move-result v4

    .line 3005
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiSignalPollResults;->getRxLinkSpeed()I

    move-result v5

    .line 3007
    iget-object v6, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v6}, Landroid/net/wifi/WifiInfo;->getTxLinkSpeedMbps()I

    move-result v6

    int-to-float v6, v6

    .line 3008
    iget-object v7, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v7}, Landroid/net/wifi/WifiInfo;->getRxLinkSpeedMbps()I

    move-result v7

    int-to-float v7, v7

    .line 3010
    iget-boolean v8, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v8, :cond_5e

    .line 3011
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "updateLinkLayerStatsRssiSpeedFrequencyCapabilities rssi="

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " TxLinkspeed="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " freq="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " RxLinkSpeed="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v8}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    .line 3016
    :cond_5e
    iget-object v8, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v8}, Landroid/net/wifi/WifiInfo;->getAffiliatedMloLinks()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_68
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_94

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/net/wifi/MloLink;

    .line 3017
    invoke-virtual {v9}, Landroid/net/wifi/MloLink;->getLinkId()I

    move-result v10

    invoke-virtual {v0, v10}, Lcom/android/server/wifi/WifiSignalPollResults;->isAvailable(I)Z

    move-result v10

    if-eqz v10, :cond_90

    .line 3018
    invoke-virtual {v9}, Landroid/net/wifi/MloLink;->getState()I

    move-result v10

    const/4 v11, 0x2

    if-eq v10, v11, :cond_8c

    .line 3019
    invoke-virtual {v9}, Landroid/net/wifi/MloLink;->getState()I

    move-result v10

    const/4 v11, 0x3

    if-ne v10, v11, :cond_90

    .line 3020
    :cond_8c
    invoke-direct {p0, v9, v0}, Lcom/android/server/wifi/ClientModeImpl;->updateMloLinkFromPollResults(Landroid/net/wifi/MloLink;Lcom/android/server/wifi/WifiSignalPollResults;)V

    goto :goto_68

    .line 3022
    :cond_90
    invoke-direct {p0, v9}, Lcom/android/server/wifi/ClientModeImpl;->updateMloLinkFromScanResult(Landroid/net/wifi/MloLink;)V

    goto :goto_68

    :cond_94
    const/4 v0, 0x1

    if-lez v3, :cond_aa

    int-to-float v8, v3

    .line 3030
    invoke-direct {p0, v8, v6}, Lcom/android/server/wifi/ClientModeImpl;->shouldSendLinkSpeedUpdate(FF)Z

    move-result v6

    if-eqz v6, :cond_aa

    .line 3032
    iget-object v6, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v6, v3}, Lcom/android/server/wifi/ExtendedWifiInfo;->setLinkSpeed(I)V

    .line 3033
    iget-object v6, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v6, v3}, Lcom/android/server/wifi/ExtendedWifiInfo;->setTxLinkSpeedMbps(I)V

    move v3, v0

    goto :goto_ab

    :cond_aa
    const/4 v3, 0x0

    :goto_ab
    if-lez v5, :cond_ba

    int-to-float v6, v5

    .line 3041
    invoke-direct {p0, v6, v7}, Lcom/android/server/wifi/ClientModeImpl;->shouldSendLinkSpeedUpdate(FF)Z

    move-result v6

    if-eqz v6, :cond_ba

    .line 3043
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v3, v5}, Lcom/android/server/wifi/ExtendedWifiInfo;->setRxLinkSpeedMbps(I)V

    move v3, v0

    :cond_ba
    if-lez v4, :cond_ca

    .line 3047
    iget-object v5, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v5}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result v5

    if-eq v5, v4, :cond_c5

    move v3, v0

    .line 3050
    :cond_c5
    iget-object v5, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v5, v4}, Lcom/android/server/wifi/ExtendedWifiInfo;->setFrequency(I)V

    :cond_ca
    const/16 v4, -0x7f

    if-le v2, v4, :cond_101

    .line 3055
    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v4}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v4

    .line 3056
    iget-object v5, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v5, v2}, Lcom/android/server/wifi/ExtendedWifiInfo;->setRssi(I)V

    .line 3067
    iget-object v5, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    invoke-static {v5, v2}, Lcom/android/server/wifi/util/RssiUtil;->calculateSignalLevel(Landroid/content/Context;I)I

    move-result v7

    .line 3068
    iget v5, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastSignalLevel:I

    if-eq v7, v5, :cond_eb

    .line 3069
    invoke-direct {p0, v2}, Lcom/android/server/wifi/ClientModeImpl;->sendRssiChangeBroadcast(I)V

    move v2, v0

    move-wide v3, p1

    move-wide v5, p3

    move-object v0, p0

    goto :goto_fc

    :cond_eb
    if-eq v2, v4, :cond_f8

    .line 3071
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 3072
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->getVerboseLoggingLevel()I

    move-result v0

    if-eqz v0, :cond_f8

    .line 3076
    invoke-direct {p0, v2}, Lcom/android/server/wifi/ClientModeImpl;->sendRssiChangeBroadcast(I)V

    :cond_f8
    move v2, v3

    move-object v0, p0

    move-wide v5, p3

    move-wide v3, p1

    .line 3078
    :goto_fc
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/ClientModeImpl;->updateLinkBandwidthAndCapabilities(Lcom/android/server/wifi/WifiLinkLayerStats;ZJJ)V

    .line 3080
    iput v7, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastSignalLevel:I

    .line 3082
    :cond_101
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/WifiConfigManager;->updateScanDetailCacheFromWifiInfo(Landroid/net/wifi/WifiInfo;)V

    .line 3086
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p1, p2, v2}, Lcom/android/server/wifi/WifiMetrics;->handlePollResult(Ljava/lang/String;Landroid/net/wifi/WifiInfo;)V

    .line 3087
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->updateCurrentConnectionInfo()V

    return-object v1
.end method

.method private updateLinkProperties(Landroid/net/LinkProperties;)V
    .registers 4

    .line 3156
    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_29

    .line 3157
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Link configuration changed for netId: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastNetworkId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " old: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " new: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    .line 3161
    :cond_29
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLinkProperties:Landroid/net/LinkProperties;

    .line 3163
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    if-eqz v0, :cond_32

    .line 3164
    invoke-virtual {v0, p1}, Landroid/net/NetworkAgent;->sendLinkProperties(Landroid/net/LinkProperties;)V

    .line 3167
    :cond_32
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgentState:Landroid/net/NetworkInfo$DetailedState;

    sget-object v0, Landroid/net/NetworkInfo$DetailedState;->CONNECTED:Landroid/net/NetworkInfo$DetailedState;

    if-ne p1, v0, :cond_3b

    .line 3170
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->sendLinkConfigurationChangedBroadcast()V

    .line 3172
    :cond_3b
    iget-boolean p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_83

    .line 3173
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 3174
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "updateLinkProperties nid: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastNetworkId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3175
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " state: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgentState:Landroid/net/NetworkInfo$DetailedState;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3177
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLinkProperties:Landroid/net/LinkProperties;

    if-eqz v0, :cond_7c

    .line 3178
    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3179
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->getLinkPropertiesSummary(Landroid/net/LinkProperties;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3181
    :cond_7c
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    :cond_83
    return-void
.end method

.method private updateLinkedNetworks(Landroid/net/wifi/WifiConfiguration;)V
    .registers 7

    .line 9181
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isPrimary()Z

    move-result v0

    if-nez v0, :cond_8

    goto/16 :goto_9e

    .line 9184
    :cond_8
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f020029

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-nez v0, :cond_19

    goto/16 :goto_9e

    .line 9188
    :cond_19
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNative;->getCurrentNetworkSecurityParams(Ljava/lang/String;)Landroid/net/wifi/SecurityParams;

    move-result-object v0

    if-nez v0, :cond_25

    goto/16 :goto_9e

    .line 9191
    :cond_25
    new-instance v1, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v1}, Landroid/net/wifi/WifiConfiguration;-><init>()V

    .line 9192
    invoke-virtual {v1, v0}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(Landroid/net/wifi/SecurityParams;)V

    .line 9193
    invoke-static {v1}, Lcom/android/server/wifi/WifiConfigurationUtil;->isConfigLinkable(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v1

    if-nez v1, :cond_34

    goto :goto_9e

    .line 9196
    :cond_34
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiConfigManager;->getScanDetailCacheForNetwork(I)Lcom/android/server/wifi/ScanDetailCache;

    move-result-object v1

    .line 9198
    const-string v2, "WifiClientModeImpl"

    if-nez v1, :cond_54

    .line 9199
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Do not update linked networks - no ScanDetailCache found for netId: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 9203
    :cond_54
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastBssid:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/android/server/wifi/ScanDetailCache;->getScanResult(Ljava/lang/String;)Landroid/net/wifi/ScanResult;

    move-result-object v1

    if-nez v1, :cond_70

    .line 9205
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Do not update linked networks - no matching ScanResult found for BSSID: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastBssid:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 9209
    :cond_70
    iget-object v1, v1, Landroid/net/wifi/ScanResult;->capabilities:Ljava/lang/String;

    .line 9210
    const-string v3, "FT/PSK"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_f1

    const-string v3, "FT/SAE"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_83

    goto :goto_f1

    .line 9215
    :cond_83
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiConfigManager;->updateLinkedNetworks(I)V

    .line 9216
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 9217
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiConfigManager;->getLinkedNetworksWithoutMasking(I)Ljava/util/Map;

    move-result-object v1

    .line 9219
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    iget v4, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v2, v3, v4, v1}, Lcom/android/server/wifi/WifiNative;->updateLinkedNetworks(Ljava/lang/String;ILjava/util/Map;)Z

    move-result v2

    if-nez v2, :cond_9f

    :goto_9e
    return-void

    .line 9223
    :cond_9f
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    new-instance v3, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda6;

    invoke-direct {v3, p0, v0}, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/SecurityParams;)V

    invoke-interface {v2, v3}, Ljava/util/Collection;->forEach(Ljava/util/function/Consumer;)V

    .line 9227
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda7;

    invoke-direct {v2}, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda7;-><init>()V

    .line 9228
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda8;

    invoke-direct {v2}, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda8;-><init>()V

    .line 9229
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 9230
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 9231
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_df

    .line 9232
    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 9234
    :cond_df
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v1, p1, v0}, Lcom/android/server/wifi/WifiBlocklistMonitor;->setAllowlistSsids(Ljava/lang/String;Ljava/util/List;)V

    .line 9235
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    new-instance p1, Landroid/util/ArraySet;

    invoke-direct {p1, v0}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->updateFirmwareRoamingConfiguration(Ljava/util/Set;)V

    return-void

    .line 9211
    :cond_f1
    :goto_f1
    const-string p0, "Do not update linked networks - current connection is FT-PSK/FT-SAE"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private updateMloLinkAddrAndStates(Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;)V
    .registers 10

    if-nez p1, :cond_4

    goto/16 :goto_110

    .line 3694
    :cond_4
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNative;->getConnectionCapabilities(Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;

    move-result-object v0

    .line 3696
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getAffiliatedMloLinks()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x3

    const/4 v4, 0x0

    if-eqz v1, :cond_ad

    .line 3697
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    iget-object v5, p1, Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;->apMldMacAddress:Landroid/net/MacAddress;

    invoke-virtual {v1, v5}, Lcom/android/server/wifi/ExtendedWifiInfo;->setApMldMacAddress(Landroid/net/MacAddress;)V

    .line 3698
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    iget v5, p1, Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;->apMloLinkId:I

    invoke-virtual {v1, v5}, Lcom/android/server/wifi/ExtendedWifiInfo;->setApMloLinkId(I)V

    .line 3699
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 3700
    :goto_2e
    iget-object v5, p1, Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;->links:[Lcom/android/server/wifi/WifiNative$ConnectionMloLink;

    array-length v5, v5

    if-ge v4, v5, :cond_a7

    .line 3701
    new-instance v5, Landroid/net/wifi/MloLink;

    invoke-direct {v5}, Landroid/net/wifi/MloLink;-><init>()V

    .line 3702
    iget-object v6, p1, Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;->links:[Lcom/android/server/wifi/WifiNative$ConnectionMloLink;

    aget-object v6, v6, v4

    invoke-virtual {v6}, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->getLinkId()I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/net/wifi/MloLink;->setLinkId(I)V

    .line 3703
    iget-object v6, p1, Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;->links:[Lcom/android/server/wifi/WifiNative$ConnectionMloLink;

    aget-object v6, v6, v4

    invoke-virtual {v6}, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->getStaMacAddress()Landroid/net/MacAddress;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/net/wifi/MloLink;->setStaMacAddress(Landroid/net/MacAddress;)V

    .line 3704
    iget-object v6, p1, Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;->links:[Lcom/android/server/wifi/WifiNative$ConnectionMloLink;

    aget-object v6, v6, v4

    invoke-virtual {v6}, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->getApMacAddress()Landroid/net/MacAddress;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/net/wifi/MloLink;->setApMacAddress(Landroid/net/MacAddress;)V

    .line 3705
    iget-object v6, p1, Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;->links:[Lcom/android/server/wifi/WifiNative$ConnectionMloLink;

    aget-object v6, v6, v4

    .line 3706
    invoke-virtual {v6}, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->getFrequencyMHz()I

    move-result v6

    .line 3705
    invoke-static {v6}, Landroid/net/wifi/ScanResult;->convertFrequencyMhzToChannelIfSupported(I)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/net/wifi/MloLink;->setChannel(I)V

    .line 3707
    iget-object v6, p1, Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;->links:[Lcom/android/server/wifi/WifiNative$ConnectionMloLink;

    aget-object v6, v6, v4

    invoke-virtual {v6}, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->getFrequencyMHz()I

    move-result v6

    invoke-static {v6}, Landroid/net/wifi/ScanResult;->toBand(I)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/net/wifi/MloLink;->setBand(I)V

    .line 3708
    iget-object v6, p1, Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;->links:[Lcom/android/server/wifi/WifiNative$ConnectionMloLink;

    aget-object v6, v6, v4

    invoke-virtual {v6}, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->isAnyTidMapped()Z

    move-result v6

    if-eqz v6, :cond_83

    move v6, v3

    goto :goto_84

    :cond_83
    move v6, v2

    :goto_84
    invoke-virtual {v5, v6}, Landroid/net/wifi/MloLink;->setState(I)V

    .line 3710
    iget-object v6, p0, Lcom/android/server/wifi/ClientModeImpl;->mThroughputPredictor:Lcom/android/server/wifi/ThroughputPredictor;

    iget-object v7, p1, Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;->links:[Lcom/android/server/wifi/WifiNative$ConnectionMloLink;

    aget-object v7, v7, v4

    .line 3711
    invoke-virtual {v6, v0, v7}, Lcom/android/server/wifi/ThroughputPredictor;->predicMaxRxThroughputForMloLink(Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;Lcom/android/server/wifi/WifiNative$ConnectionMloLink;)I

    move-result v6

    .line 3710
    invoke-virtual {v5, v6}, Landroid/net/wifi/MloLink;->setMaxSupportedRxLinkSpeedMbps(I)V

    .line 3713
    iget-object v6, p0, Lcom/android/server/wifi/ClientModeImpl;->mThroughputPredictor:Lcom/android/server/wifi/ThroughputPredictor;

    iget-object v7, p1, Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;->links:[Lcom/android/server/wifi/WifiNative$ConnectionMloLink;

    aget-object v7, v7, v4

    .line 3714
    invoke-virtual {v6, v0, v7}, Lcom/android/server/wifi/ThroughputPredictor;->predicMaxTxThroughputForMloLink(Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;Lcom/android/server/wifi/WifiNative$ConnectionMloLink;)I

    move-result v6

    .line 3713
    invoke-virtual {v5, v6}, Landroid/net/wifi/MloLink;->setMaxSupportedTxLinkSpeedMbps(I)V

    .line 3716
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_2e

    .line 3718
    :cond_a7
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setAffiliatedMloLinks(Ljava/util/List;)V

    return-void

    .line 3720
    :cond_ad
    :goto_ad
    iget-object v1, p1, Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;->links:[Lcom/android/server/wifi/WifiNative$ConnectionMloLink;

    array-length v5, v1

    if-ge v4, v5, :cond_110

    .line 3721
    iget-object v5, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    aget-object v1, v1, v4

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->getLinkId()I

    move-result v1

    iget-object v6, p1, Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;->links:[Lcom/android/server/wifi/WifiNative$ConnectionMloLink;

    aget-object v6, v6, v4

    .line 3722
    invoke-virtual {v6}, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->getStaMacAddress()Landroid/net/MacAddress;

    move-result-object v6

    .line 3721
    invoke-virtual {v5, v1, v6}, Lcom/android/server/wifi/ExtendedWifiInfo;->updateMloLinkStaAddress(ILandroid/net/MacAddress;)Z

    .line 3723
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    iget-object v5, p1, Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;->links:[Lcom/android/server/wifi/WifiNative$ConnectionMloLink;

    aget-object v5, v5, v4

    invoke-virtual {v5}, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->getLinkId()I

    move-result v5

    .line 3724
    iget-object v6, p1, Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;->links:[Lcom/android/server/wifi/WifiNative$ConnectionMloLink;

    aget-object v6, v6, v4

    invoke-virtual {v6}, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->isAnyTidMapped()Z

    move-result v6

    if-eqz v6, :cond_db

    move v6, v3

    goto :goto_dc

    :cond_db
    move v6, v2

    .line 3723
    :goto_dc
    invoke-virtual {v1, v5, v6}, Lcom/android/server/wifi/ExtendedWifiInfo;->updateMloLinkState(II)Z

    .line 3726
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    iget-object v5, p1, Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;->links:[Lcom/android/server/wifi/WifiNative$ConnectionMloLink;

    aget-object v5, v5, v4

    invoke-virtual {v5}, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->getLinkId()I

    move-result v5

    iget-object v6, p0, Lcom/android/server/wifi/ClientModeImpl;->mThroughputPredictor:Lcom/android/server/wifi/ThroughputPredictor;

    iget-object v7, p1, Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;->links:[Lcom/android/server/wifi/WifiNative$ConnectionMloLink;

    aget-object v7, v7, v4

    .line 3727
    invoke-virtual {v6, v0, v7}, Lcom/android/server/wifi/ThroughputPredictor;->predicMaxTxThroughputForMloLink(Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;Lcom/android/server/wifi/WifiNative$ConnectionMloLink;)I

    move-result v6

    .line 3726
    invoke-virtual {v1, v5, v6}, Lcom/android/server/wifi/ExtendedWifiInfo;->updateMaxSupportedMloTxLinkSpeedMbps(II)Z

    .line 3729
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    iget-object v5, p1, Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;->links:[Lcom/android/server/wifi/WifiNative$ConnectionMloLink;

    aget-object v5, v5, v4

    invoke-virtual {v5}, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->getLinkId()I

    move-result v5

    iget-object v6, p0, Lcom/android/server/wifi/ClientModeImpl;->mThroughputPredictor:Lcom/android/server/wifi/ThroughputPredictor;

    iget-object v7, p1, Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;->links:[Lcom/android/server/wifi/WifiNative$ConnectionMloLink;

    aget-object v7, v7, v4

    .line 3730
    invoke-virtual {v6, v0, v7}, Lcom/android/server/wifi/ThroughputPredictor;->predicMaxRxThroughputForMloLink(Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;Lcom/android/server/wifi/WifiNative$ConnectionMloLink;)I

    move-result v6

    .line 3729
    invoke-virtual {v1, v5, v6}, Lcom/android/server/wifi/ExtendedWifiInfo;->updateMaxSupportedMloRxLinkSpeedMbps(II)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_ad

    :cond_110
    :goto_110
    return-void
.end method

.method private updateMloLinkFromPollResults(Landroid/net/wifi/MloLink;Lcom/android/server/wifi/WifiSignalPollResults;)V
    .registers 6

    if-nez p1, :cond_4

    goto/16 :goto_8c

    .line 2955
    :cond_4
    invoke-virtual {p1}, Landroid/net/wifi/MloLink;->getLinkId()I

    move-result v0

    .line 2956
    invoke-virtual {p2, v0}, Lcom/android/server/wifi/WifiSignalPollResults;->getRssi(I)I

    move-result v1

    invoke-static {v1}, Lcom/android/server/wifi/util/RssiUtil;->calculateAdjustedRssi(I)I

    move-result v1

    const/16 v2, -0x7f

    if-le v1, v2, :cond_17

    .line 2958
    invoke-virtual {p1, v1}, Landroid/net/wifi/MloLink;->setRssi(I)V

    .line 2960
    :cond_17
    invoke-virtual {p2, v0}, Lcom/android/server/wifi/WifiSignalPollResults;->getTxLinkSpeed(I)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/net/wifi/MloLink;->setTxLinkSpeedMbps(I)V

    .line 2961
    invoke-virtual {p2, v0}, Lcom/android/server/wifi/WifiSignalPollResults;->getRxLinkSpeed(I)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/net/wifi/MloLink;->setRxLinkSpeedMbps(I)V

    .line 2963
    invoke-virtual {p2, v0}, Lcom/android/server/wifi/WifiSignalPollResults;->getFrequency(I)I

    move-result v1

    .line 2962
    invoke-static {v1}, Landroid/net/wifi/ScanResult;->convertFrequencyMhzToChannelIfSupported(I)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/net/wifi/MloLink;->setChannel(I)V

    .line 2964
    invoke-virtual {p2, v0}, Lcom/android/server/wifi/WifiSignalPollResults;->getFrequency(I)I

    move-result p2

    invoke-static {p2}, Landroid/net/wifi/ScanResult;->toBand(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/net/wifi/MloLink;->setBand(I)V

    .line 2965
    iget-boolean p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz p2, :cond_8c

    .line 2966
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "updateMloLinkFromPollResults: linkId="

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " rssi="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/net/wifi/MloLink;->getRssi()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " channel="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2967
    invoke-virtual {p1}, Landroid/net/wifi/MloLink;->getChannel()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " band="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2968
    invoke-virtual {p1}, Landroid/net/wifi/MloLink;->getBand()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " TxLinkspeed="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2969
    invoke-virtual {p1}, Landroid/net/wifi/MloLink;->getTxLinkSpeedMbps()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " RxLinkSpeed="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2970
    invoke-virtual {p1}, Landroid/net/wifi/MloLink;->getRxLinkSpeedMbps()I

    move-result p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2966
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    :cond_8c
    :goto_8c
    return-void
.end method

.method private updateMloLinkFromScanResult(Landroid/net/wifi/MloLink;)V
    .registers 4

    if-eqz p1, :cond_51

    .line 2976
    invoke-virtual {p1}, Landroid/net/wifi/MloLink;->getApMacAddress()Landroid/net/MacAddress;

    move-result-object v0

    if-nez v0, :cond_9

    goto :goto_51

    .line 2977
    :cond_9
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    .line 2978
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v1

    .line 2977
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiConfigManager;->getScanDetailCacheForNetwork(I)Lcom/android/server/wifi/ScanDetailCache;

    move-result-object v0

    if-nez v0, :cond_18

    goto :goto_51

    .line 2981
    :cond_18
    invoke-virtual {p1}, Landroid/net/wifi/MloLink;->getApMacAddress()Landroid/net/MacAddress;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2980
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ScanDetailCache;->getScanResult(Ljava/lang/String;)Landroid/net/wifi/ScanResult;

    move-result-object v0

    if-nez v0, :cond_27

    goto :goto_51

    .line 2983
    :cond_27
    iget v0, v0, Landroid/net/wifi/ScanResult;->level:I

    invoke-virtual {p1, v0}, Landroid/net/wifi/MloLink;->setRssi(I)V

    .line 2984
    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_51

    .line 2985
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "updateMloLinkFromScanResult: linkId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/wifi/MloLink;->getLinkId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " rssi="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2986
    invoke-virtual {p1}, Landroid/net/wifi/MloLink;->getRssi()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2985
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    :cond_51
    :goto_51
    return-void
.end method

.method private updateMloLinkStates(Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;)V
    .registers 6

    if-nez p1, :cond_3

    goto :goto_24

    :cond_3
    const/4 v0, 0x0

    .line 3675
    :goto_4
    iget-object v1, p1, Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;->links:[Lcom/android/server/wifi/WifiNative$ConnectionMloLink;

    array-length v2, v1

    if-ge v0, v2, :cond_24

    .line 3676
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->getLinkId()I

    move-result v1

    .line 3677
    iget-object v3, p1, Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;->links:[Lcom/android/server/wifi/WifiNative$ConnectionMloLink;

    aget-object v3, v3, v0

    invoke-virtual {v3}, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->isAnyTidMapped()Z

    move-result v3

    if-eqz v3, :cond_1d

    const/4 v3, 0x3

    goto :goto_1e

    :cond_1d
    const/4 v3, 0x2

    .line 3676
    :goto_1e
    invoke-virtual {v2, v1, v3}, Lcom/android/server/wifi/ExtendedWifiInfo;->updateMloLinkState(II)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_24
    :goto_24
    return-void
.end method

.method private updatePseudonymFromOob(ILjava/lang/String;)V
    .registers 5

    const v0, 0x20066

    const/4 v1, 0x0

    .line 5978
    invoke-virtual {p0, v0, p1, v1, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method private updateSaeAutoUpgradeFlagForUserSelectNetwork(I)V
    .registers 5

    .line 1450
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_55

    .line 1451
    :cond_7
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->isWpa3SaeUpgradeEnabled()Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_55

    .line 1453
    :cond_10
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    if-nez p1, :cond_19

    goto :goto_55

    :cond_19
    const/4 v0, 0x4

    .line 1455
    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiConfiguration;->getSecurityParams(I)Landroid/net/wifi/SecurityParams;

    move-result-object v1

    if-eqz v1, :cond_55

    .line 1456
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->isAddedByAutoUpgrade()Z

    move-result v1

    if-nez v1, :cond_27

    goto :goto_55

    .line 1458
    :cond_27
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/ScanRequestProxy;->isWpa3PersonalOnlyNetworkInRange(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_32

    goto :goto_55

    .line 1459
    :cond_32
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/ScanRequestProxy;->isWpa2PersonalOnlyNetworkInRange(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3d

    goto :goto_55

    .line 1460
    :cond_3d
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/ScanRequestProxy;->isWpa2Wpa3PersonalTransitionNetworkInRange(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_48

    goto :goto_55

    .line 1462
    :cond_48
    const-string v1, "update auto-upgrade flag for SAE"

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    .line 1463
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lcom/android/server/wifi/WifiConfigManager;->updateIsAddedByAutoUpgradeFlag(IIZ)V

    :cond_55
    :goto_55
    return-void
.end method

.method private updateWifiConfigFromMatchingScanResult(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/ScanResult;)V
    .registers 3

    .line 8581
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ClientModeImpl;->updateAllowedKeyManagementSchemesFromScanResult(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/ScanResult;)V

    .line 8582
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isFilsSha256Enabled()Z

    move-result p0

    if-nez p0, :cond_11

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isFilsSha384Enabled()Z

    move-result p0

    if-eqz p0, :cond_10

    goto :goto_11

    :cond_10
    return-void

    .line 8583
    :cond_11
    :goto_11
    iget-object p0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    const-string p1, "eap_erp"

    const-string p2, "1"

    invoke-virtual {p0, p1, p2}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private updateWifiInfoLinkParamsAfterAssociation()V
    .registers 6

    .line 3737
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNative;->getConnectionCapabilities(Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastConnectionCapabilities:Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;

    .line 3738
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mThroughputPredictor:Lcom/android/server/wifi/ThroughputPredictor;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/ThroughputPredictor;->predictMaxTxThroughput(Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;)I

    move-result v0

    .line 3740
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mThroughputPredictor:Lcom/android/server/wifi/ThroughputPredictor;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastConnectionCapabilities:Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/ThroughputPredictor;->predictMaxRxThroughput(Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;)I

    move-result v1

    .line 3742
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastConnectionCapabilities:Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;

    iget v3, v3, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->wifiStandard:I

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/ExtendedWifiInfo;->setWifiStandard(I)V

    .line 3743
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/ExtendedWifiInfo;->setMaxSupportedTxLinkSpeedMbps(I)V

    .line 3744
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v2, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setMaxSupportedRxLinkSpeedMbps(I)V

    .line 3745
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastConnectionCapabilities:Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;

    iget-boolean v3, v3, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->apTidToLinkMapNegotiationSupported:Z

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/ExtendedWifiInfo;->enableApTidToLinkMappingNegotiationSupport(Z)V

    .line 3747
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v2, v3, v0, v1}, Lcom/android/server/wifi/WifiMetrics;->setConnectionMaxSupportedLinkSpeedMbps(Ljava/lang/String;II)V

    .line 3749
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastConnectionCapabilities:Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;

    iget v4, v4, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->channelBandwidth:I

    invoke-virtual {v2, v3, v4}, Lcom/android/server/wifi/WifiMetrics;->setConnectionChannelWidth(Ljava/lang/String;I)V

    .line 3751
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastConnectionCapabilities:Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;

    iget v2, v2, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->wifiStandard:I

    const/16 v3, 0x8

    if-ne v2, v3, :cond_5c

    .line 3752
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/WifiNative;->getConnectionMloLinksInfo(Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/ClientModeImpl;->updateMloLinkAddrAndStates(Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;)V

    .line 3753
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->updateBlockListAffiliatedBssids()V

    .line 3755
    :cond_5c
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v2

    if-eqz v2, :cond_6d

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastConnectionCapabilities:Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;

    iget-object v2, v2, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->vendorData:Ljava/util/List;

    if-eqz v2, :cond_6d

    .line 3756
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v3, v2}, Landroid/net/wifi/WifiInfo;->setVendorData(Ljava/util/List;)V

    .line 3758
    :cond_6d
    iget-boolean v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_9a

    .line 3759
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "WifiStandard: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3760
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastConnectionCapabilities:Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;

    iget v3, v3, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->wifiStandard:I

    invoke-static {v3}, Landroid/net/wifi/ScanResult;->wifiStandardToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " maxTxSpeed: "

    .line 3762
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " maxRxSpeed: "

    .line 3763
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 3764
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3760
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    .line 3766
    :cond_9a
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->updateCurrentConnectionInfo()V

    return-void
.end method

.method private updateWifiInfoWhenConnected(Landroid/net/wifi/WifiConfiguration;)V
    .registers 5

    .line 3610
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    iget-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setEphemeral(Z)V

    .line 3611
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    iget-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->trusted:Z

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setTrusted(Z)V

    .line 3612
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    iget-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->oemPaid:Z

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setOemPaid(Z)V

    .line 3613
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    iget-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->oemPrivate:Z

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setOemPrivate(Z)V

    .line 3614
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    iget-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->carrierMerged:Z

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setCarrierMerged(Z)V

    .line 3615
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    iget v1, p1, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setSubscriptionId(I)V

    .line 3616
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    iget-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->osu:Z

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setOsuAp(Z)V

    .line 3617
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    iget-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->restricted:Z

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setRestricted(Z)V

    .line 3618
    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSpecifier:Z

    if-nez v0, :cond_40

    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    if-eqz v0, :cond_47

    .line 3619
    :cond_40
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setRequestingPackageName(Ljava/lang/String;)V

    .line 3621
    :cond_47
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isPrimary()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setIsPrimary(Z)V

    .line 3622
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p1

    .line 3623
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getLastUsedSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object p1

    if-eqz p1, :cond_7d

    .line 3625
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Update current security type to "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3626
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p1}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setCurrentSecurityType(I)V

    goto :goto_89

    .line 3628
    :cond_7d
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p1}, Lcom/android/server/wifi/ExtendedWifiInfo;->clearCurrentSecurityType()V

    .line 3629
    const-string p1, "WifiClientModeImpl"

    const-string v0, "Network connection candidate with no security parameters"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3631
    :goto_89
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->updateCurrentConnectionInfo()V

    return-void
.end method


# virtual methods
.method addLayer2PacketsToHlpReq(Ljava/util/List;)V
    .registers 7

    if-eqz p1, :cond_37

    .line 3975
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_37

    .line 3976
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNative;->flushAllHlp(Ljava/lang/String;)Z

    const/4 v0, 0x0

    .line 3978
    :goto_10
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_37

    .line 3979
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/android/net/Layer2PacketParcelable;

    iget-object v1, v1, Lcom/android/wifi/x/android/net/Layer2PacketParcelable;->payload:[B

    const/16 v2, 0xc

    .line 3980
    array-length v3, v1

    invoke-static {v1, v2, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    .line 3981
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/net/Layer2PacketParcelable;

    iget-object v2, v2, Lcom/android/wifi/x/android/net/Layer2PacketParcelable;->dstMacAddress:Landroid/net/MacAddress;

    .line 3983
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v3, v4, v2, v1}, Lcom/android/server/wifi/WifiNative;->addHlpReq(Ljava/lang/String;Landroid/net/MacAddress;[B)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_10

    :cond_37
    return-void
.end method

.method public blockNetwork(Landroid/net/wifi/BlockingOption;)V
    .registers 14

    .line 9371
    iget v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastNetworkId:I

    const/4 v1, -0x1

    const-string v2, "WifiClientModeImpl"

    if-ne v0, v1, :cond_d

    .line 9372
    const-string p0, "Calling blockNetwork when disconnected"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 9375
    :cond_d
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-nez v0, :cond_29

    .line 9377
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "No available config for networkId: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastNetworkId:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 9380
    :cond_29
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastBssid:Ljava/lang/String;

    if-nez v1, :cond_41

    .line 9381
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "No available BSSID for networkId: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastNetworkId:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 9384
    :cond_41
    invoke-virtual {p1}, Landroid/net/wifi/BlockingOption;->isBlockingBssidOnly()Z

    move-result v1

    const-wide/16 v2, 0x3e8

    if-eqz v1, :cond_62

    .line 9385
    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    iget-object v5, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastBssid:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v6, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastNetworkId:I

    .line 9386
    invoke-virtual {v1, v6}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v6

    .line 9387
    invoke-virtual {p1}, Landroid/net/wifi/BlockingOption;->getBlockingTimeSeconds()I

    move-result p1

    int-to-long v7, p1

    mul-long/2addr v7, v2

    const/16 v9, 0xe

    const/4 v10, 0x0

    .line 9385
    invoke-virtual/range {v4 .. v10}, Lcom/android/server/wifi/WifiBlocklistMonitor;->blockBssidForDurationMs(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;JII)V

    goto :goto_a4

    .line 9389
    :cond_62
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v4, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastNetworkId:I

    .line 9390
    invoke-virtual {v1, v4}, Lcom/android/server/wifi/WifiConfigManager;->getScanDetailCacheForNetwork(I)Lcom/android/server/wifi/ScanDetailCache;

    move-result-object v1

    .line 9391
    invoke-virtual {v1}, Lcom/android/server/wifi/ScanDetailCache;->keySet()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_72
    :goto_72
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ljava/lang/String;

    .line 9392
    iget-object v8, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastBssid:Ljava/lang/String;

    const/4 v9, 0x0

    const/16 v10, 0x10

    const/4 v6, 0x1

    const/4 v7, 0x0

    invoke-virtual/range {v5 .. v10}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v4

    if-eqz v4, :cond_72

    move-object v6, v5

    .line 9394
    iget-object v5, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v7, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastNetworkId:I

    .line 9395
    invoke-virtual {v4, v7}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v7

    .line 9396
    invoke-virtual {p1}, Landroid/net/wifi/BlockingOption;->getBlockingTimeSeconds()I

    move-result v4

    int-to-long v8, v4

    mul-long/2addr v8, v2

    const/16 v10, 0xe

    const/4 v11, 0x0

    .line 9394
    invoke-virtual/range {v5 .. v11}, Lcom/android/server/wifi/WifiBlocklistMonitor;->blockBssidForDurationMs(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;JII)V

    goto :goto_72

    .line 9400
    :cond_a4
    :goto_a4
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    iget-object p1, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {p1}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->updateAndGetBssidBlocklistForSsids(Ljava/util/Set;)Ljava/util/Set;

    return-void
.end method

.method clearNetworkCachedDataIfNeeded(Landroid/net/wifi/WifiConfiguration;I)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    :cond_3
    const/4 v0, 0x1

    if-eq p2, v0, :cond_11

    const/4 v0, 0x3

    if-eq p2, v0, :cond_11

    .line 4246
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative;->removeNetworkCachedData(I)V

    return-void

    .line 4243
    :cond_11
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Keep PMK cache for network disconnection reason "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logi(Ljava/lang/String;)V

    return-void
.end method

.method protected clearQueuedQosMessages()V
    .registers 2

    const v0, 0x2404b

    .line 1097
    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->removeMessages(I)V

    const v0, 0x2404c

    .line 1098
    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->removeMessages(I)V

    return-void
.end method

.method public clearTargetBssid(Ljava/lang/String;)Z
    .registers 7

    .line 406
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mTargetNetworkId:I

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-nez v0, :cond_c

    const/4 p0, 0x0

    return p0

    .line 411
    :cond_c
    iget-object v1, v0, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    if-eqz v1, :cond_2f

    .line 413
    iget-boolean v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_31

    .line 414
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "force BSSID to "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "due to config"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_31

    .line 411
    :cond_2f
    const-string v1, "any"

    .line 417
    :cond_31
    :goto_31
    iget-boolean v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_58

    .line 418
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " clearTargetBssid "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " key="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    .line 420
    :cond_58
    iput-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mTargetBssid:Ljava/lang/String;

    .line 421
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {p1, p0, v1}, Lcom/android/server/wifi/WifiNative;->setNetworkBSSID(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public clearWifiConnectedNetworkScorer()V
    .registers 1

    .line 8882
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiScoreReport:Lcom/android/server/wifi/WifiScoreReport;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiScoreReport;->clearWifiConnectedNetworkScorer()V

    return-void
.end method

.method public configureRoaming(Lcom/android/server/wifi/WifiNative$RoamingConfig;)Z
    .registers 3

    .line 8938
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0, p1}, Lcom/android/server/wifi/WifiNative;->configureRoaming(Ljava/lang/String;Lcom/android/server/wifi/WifiNative$RoamingConfig;)Z

    move-result p0

    return p0
.end method

.method public connectNetwork(Lcom/android/server/wifi/NetworkUpdateResult;Lcom/android/server/wifi/util/ActionListenerWrapper;ILjava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 8460
    new-instance v0, Lcom/android/server/wifi/ClientModeImpl$ConnectNetworkMessage;

    invoke-direct {v0, p1, p2, p4, p5}, Lcom/android/server/wifi/ClientModeImpl$ConnectNetworkMessage;-><init>(Lcom/android/server/wifi/NetworkUpdateResult;Lcom/android/server/wifi/util/ActionListenerWrapper;Ljava/lang/String;Ljava/lang/String;)V

    const p1, 0x20102

    .line 8461
    invoke-virtual {p0, p1, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 8463
    iput p3, p1, Landroid/os/Message;->sendingUid:I

    .line 8464
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public disconnect()V
    .registers 3

    const/16 v0, 0x2715

    .line 2064
    iput v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mFrameworkDisconnectReasonOverride:I

    const v0, 0x20049

    const/4 v1, 0x2

    .line 2066
    invoke-virtual {p0, v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(II)V

    return-void
.end method

.method public disconnect(I)V
    .registers 2

    .line 2155
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->disconnect()V

    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 7

    .line 2314
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Dump of ClientModeImpl id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2315
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mObituary:Lcom/android/server/wifi/util/StateMachineObituary;

    if-nez v0, :cond_20

    .line 2318
    new-instance v0, Lcom/android/server/wifi/util/StateMachineObituary;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/util/StateMachineObituary;-><init>(Lcom/android/wifi/x/com/android/internal/util/StateMachine;)V

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/wifi/util/StateMachineObituary;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    goto :goto_23

    .line 2322
    :cond_20
    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/wifi/util/StateMachineObituary;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 2324
    :goto_23
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mSupplicantStateTracker:Lcom/android/server/wifi/SupplicantStateTracker;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStateTracker;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 2327
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->updateLinkLayerStatsRssiAndScoreReport()V

    .line 2328
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mIsRestrictedNetworkDebug "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mIsRestrictedNetworkDebug:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2329
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mLinkProperties "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2330
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mWifiInfo "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2331
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mDhcpResultsParcelable "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mDhcpResultsParcelable:Lcom/android/wifi/x/android/net/DhcpResultsParcelable;

    .line 2332
    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->dhcpResultsParcelableToString(Lcom/android/wifi/x/android/net/DhcpResultsParcelable;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2331
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2333
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mLastSignalLevel "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastSignalLevel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2334
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mLastTxKbps "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastTxKbps:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2335
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mLastRxKbps "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastRxKbps:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2336
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mLastBssid "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastBssid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2337
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mLastNetworkId "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastNetworkId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2338
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mLastSubId "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastSubId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2339
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mLastSimBasedConnectionCarrierName "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastSimBasedConnectionCarrierName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2340
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mSuspendOptimizationsEnabled "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f02006f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2342
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mSuspendOptNeedsDisabled "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mSuspendOptNeedsDisabled:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2343
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mPowerSaveDisableRequests "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mPowerSaveDisableRequests:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2344
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/ClientModeImpl;->dumpIpClient(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 2345
    const-string v0, "WifiScoreReport:"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2346
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiScoreReport:Lcom/android/server/wifi/WifiScoreReport;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/wifi/WifiScoreReport;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 2347
    const-string v0, "QosPolicyRequestHandler:"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2348
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mQosPolicyRequestHandler:Lcom/android/server/wifi/QosPolicyRequestHandler;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/QosPolicyRequestHandler;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 2349
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    return-void
.end method

.method public dumpIpClient(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 2294
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpClient:Lcom/android/wifi/x/android/net/ip/IpClientManager;

    if-eqz p0, :cond_9

    .line 2297
    const-string p0, "IpClient logs have moved to dumpsys network_stack"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_9
    return-void
.end method

.method public dumpWifiScoreReport(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 8907
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiScoreReport:Lcom/android/server/wifi/WifiScoreReport;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiScoreReport;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public enablePowerSave()Z
    .registers 3

    const/4 v0, -0x1

    const/4 v1, 0x1

    .line 4042
    invoke-virtual {p0, v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->setPowerSave(IZ)Z

    move-result p0

    return p0
.end method

.method public enableRoaming(Z)Z
    .registers 3

    .line 8943
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0, p1}, Lcom/android/server/wifi/WifiNative;->enableFirmwareRoaming(Ljava/lang/String;I)I

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public enableRssiPolling(Z)V
    .registers 4

    const v0, 0x20052

    const/4 v1, 0x0

    .line 2200
    invoke-virtual {p0, v0, p1, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(III)V

    return-void
.end method

.method public enableTdls(Ljava/lang/String;Z)Z
    .registers 5

    if-eqz p2, :cond_a

    .line 2225
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->canEnableTdls()Z

    move-result v0

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return p0

    .line 2228
    :cond_a
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/server/wifi/WifiNative;->startTdls(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz p2, :cond_1c

    if-eqz v0, :cond_1c

    .line 2230
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mEnabledTdlsPeers:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return v0

    .line 2232
    :cond_1c
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mEnabledTdlsPeers:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return v0
.end method

.method public enableTdlsWithRemoteIpAddress(Ljava/lang/String;Z)Z
    .registers 3

    .line 2242
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->macAddressFromRoute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_8

    const/4 p0, 0x0

    return p0

    .line 2246
    :cond_8
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/ClientModeImpl;->enableTdls(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public enableVerboseLogging(Z)V
    .registers 3

    if-eqz p1, :cond_16

    const/4 p1, 0x1

    .line 1426
    iput-boolean p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    .line 1427
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mActivityManager:Landroid/app/ActivityManager;

    invoke-virtual {p1}, Landroid/app/ActivityManager;->isLowRamDevice()Z

    move-result p1

    if-eqz p1, :cond_10

    const/16 p1, 0xc8

    goto :goto_12

    :cond_10
    const/16 p1, 0xbb8

    :goto_12
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->setLogRecSize(I)V

    goto :goto_22

    :cond_16
    const/4 p1, 0x0

    .line 1430
    iput-boolean p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    .line 1431
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiGlobals;->getClientModeImplNumLogRecs()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->setLogRecSize(I)V

    .line 1434
    :goto_22
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiScoreReport:Lcom/android/server/wifi/WifiScoreReport;

    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiScoreReport;->enableVerboseLogging(Z)V

    .line 1435
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mSupplicantStateTracker:Lcom/android/server/wifi/SupplicantStateTracker;

    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/SupplicantStateTracker;->enableVerboseLogging(Z)V

    .line 1436
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    invoke-virtual {p1, v0, v0}, Lcom/android/server/wifi/WifiNative;->enableVerboseLogging(ZZ)V

    .line 1437
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mQosPolicyRequestHandler:Lcom/android/server/wifi/QosPolicyRequestHandler;

    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/QosPolicyRequestHandler;->enableVerboseLogging(Z)V

    .line 1438
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mRssiMonitor:Lcom/android/server/wifi/RssiMonitor;

    iget-boolean p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    invoke-virtual {p1, p0}, Lcom/android/server/wifi/RssiMonitor;->enableVerboseLogging(Z)V

    return-void
.end method

.method public getConnectedBssid()Ljava/lang/String;
    .registers 2

    .line 4875
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->isConnected()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 4876
    :cond_8
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedBssidInternal()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getConnectedWifiConfiguration()Landroid/net/wifi/WifiConfiguration;
    .registers 2

    .line 4859
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->isConnected()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 4860
    :cond_8
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    return-object p0
.end method

.method public getConnectingBssid()Ljava/lang/String;
    .registers 2

    .line 4881
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->isConnecting()Z

    move-result v0

    if-nez v0, :cond_e

    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->isRoaming()Z

    move-result v0

    if-nez v0, :cond_e

    const/4 p0, 0x0

    return-object p0

    .line 4882
    :cond_e
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectingBssidInternal()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getConnectingWifiConfiguration()Landroid/net/wifi/WifiConfiguration;
    .registers 2

    .line 4869
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->isConnecting()Z

    move-result v0

    if-nez v0, :cond_e

    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->isRoaming()Z

    move-result v0

    if-nez v0, :cond_e

    const/4 p0, 0x0

    return-object p0

    .line 4870
    :cond_e
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectingWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    return-object p0
.end method

.method public getConnectionInfo()Landroid/net/wifi/WifiInfo;
    .registers 2

    .line 1951
    new-instance v0, Landroid/net/wifi/WifiInfo;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-direct {v0, p0}, Landroid/net/wifi/WifiInfo;-><init>(Landroid/net/wifi/WifiInfo;)V

    return-object v0
.end method

.method public getCurrentNetwork()Landroid/net/Network;
    .registers 4

    .line 2215
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getCurrentState()Lcom/android/wifi/x/com/android/internal/util/IState;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mL3ConnectedState:Lcom/android/wifi/x/com/android/internal/util/State;

    const/4 v2, 0x0

    if-eq v0, v1, :cond_12

    .line 2216
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getCurrentState()Lcom/android/wifi/x/com/android/internal/util/IState;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mRoamingState:Lcom/android/wifi/x/com/android/internal/util/State;

    if-eq v0, v1, :cond_12

    return-object v2

    .line 2217
    :cond_12
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    if-eqz p0, :cond_1b

    invoke-virtual {p0}, Landroid/net/NetworkAgent;->getNetwork()Landroid/net/Network;

    move-result-object p0

    return-object p0

    :cond_1b
    return-object v2
.end method

.method public getDeviceWiphyCapabilities()Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;
    .registers 3

    .line 1815
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Lcom/android/server/wifi/WifiNative;->getDeviceWiphyCapabilities(Ljava/lang/String;Z)Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;

    move-result-object p0

    return-object p0
.end method

.method public getFactoryMacAddress()Ljava/lang/String;
    .registers 3

    .line 8418
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->retrieveFactoryMacAddressAndStoreIfNecessary()Landroid/net/MacAddress;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 8419
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 8424
    :cond_b
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->isConnectedMacRandomizationEnabled()Z

    move-result v0

    if-nez v0, :cond_23

    .line 8425
    const-string v0, "WifiClientModeImpl"

    const-string v1, "Can\'t get factory MAC address, return the MAC address"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 8426
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/WifiNative;->getMacAddress(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_23
    const/4 p0, 0x0

    return-object p0
.end method

.method protected getLogRecString(Landroid/os/Message;)Ljava/lang/String;
    .registers 13

    .line 2387
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "screen="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2388
    iget-boolean v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mScreenOn:Z

    if-eqz v1, :cond_e

    const-string v1, "on"

    goto :goto_10

    :cond_e
    const-string v1, "off"

    :goto_10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2389
    iget v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mMessageHandlingStatus:I

    if-eqz v1, :cond_26

    .line 2390
    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mMessageHandlingStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2392
    :cond_26
    iget v1, p1, Landroid/os/Message;->sendingUid:I

    if-lez v1, :cond_41

    const/16 v2, 0x3f2

    if-eq v1, v2, :cond_41

    .line 2393
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " uid="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p1, Landroid/os/Message;->sendingUid:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2395
    :cond_41
    iget v1, p1, Landroid/os/Message;->what:I

    const-string v2, " cur="

    const-string v3, " bcn="

    const-string v4, "/"

    const-string v5, " nid="

    const-string v6, " rssi="

    const/4 v7, -0x1

    const-string v8, " BSSID="

    const-string v9, " roam="

    const-string v10, " "

    sparse-switch v1, :sswitch_data_5ba

    .line 2664
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2665
    iget p0, p1, Landroid/os/Message;->arg1:I

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2666
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2667
    iget p0, p1, Landroid/os/Message;->arg2:I

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_5b5

    .line 2655
    :sswitch_71
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, " frequency="

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_5b5

    .line 2658
    :sswitch_86
    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/wifi/SupplicantEventInfo;

    if-eqz p0, :cond_5b5

    .line 2660
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantEventInfo;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_5b5

    .line 2646
    :sswitch_98
    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/wifi/MboOceController$BtmFrameData;

    if-eqz p0, :cond_5b5

    .line 2648
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/server/wifi/MboOceController$BtmFrameData;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_5b5

    .line 2652
    :sswitch_aa
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, " ssid="

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_5b5

    .line 2455
    :sswitch_bf
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2456
    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2457
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2458
    iget v1, p1, Landroid/os/Message;->arg2:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2459
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v1, :cond_e5

    .line 2460
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2462
    :cond_e5
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mTargetBssid:Ljava/lang/String;

    if-eqz p1, :cond_f3

    .line 2463
    const-string p1, " Target Bssid="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mTargetBssid:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2465
    :cond_f3
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastBssid:Ljava/lang/String;

    if-eqz p1, :cond_101

    .line 2466
    const-string p1, " Last Bssid="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastBssid:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2468
    :cond_101
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIsAutoRoaming:Z

    invoke-static {p0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_5b5

    .line 2431
    :sswitch_10f
    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz p0, :cond_5b5

    .line 2432
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/wifi/AssocRejectEventInfo;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto/16 :goto_5b5

    .line 2397
    :sswitch_11f
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2398
    iget p0, p1, Landroid/os/Message;->arg1:I

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2399
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2400
    iget p0, p1, Landroid/os/Message;->arg2:I

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2401
    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/wifi/StateChangeResult;

    if-eqz p0, :cond_5b5

    .line 2403
    invoke-virtual {p0}, Lcom/android/server/wifi/StateChangeResult;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_5b5

    .line 2471
    :sswitch_146
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v1, :cond_154

    .line 2472
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/wifi/DisconnectEventInfo;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 2474
    :cond_154
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastBssid:Ljava/lang/String;

    if-eqz p1, :cond_162

    .line 2475
    const-string p1, " lastbssid="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastBssid:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2477
    :cond_162
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result p1

    if-eq p1, v7, :cond_5b5

    .line 2478
    const-string p1, " freq="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 2479
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto/16 :goto_5b5

    .line 2436
    :sswitch_186
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/wifi/NetworkConnectionEventInfo;

    .line 2437
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2438
    iget v1, p1, Lcom/android/server/wifi/NetworkConnectionEventInfo;->networkId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 2439
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2440
    iget-boolean p1, p1, Lcom/android/server/wifi/NetworkConnectionEventInfo;->isFilsConnection:Z

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 2441
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastBssid:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2442
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastNetworkId:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 2443
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    if-eqz p1, :cond_1ba

    .line 2445
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2447
    :cond_1ba
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->getLastSelectedNetworkConfigKey()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_5b5

    .line 2449
    const-string p1, " last="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_5b5

    .line 2561
    :sswitch_1cc
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2562
    iget p0, p1, Landroid/os/Message;->arg1:I

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2563
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2564
    iget p0, p1, Landroid/os/Message;->arg2:I

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2565
    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz p0, :cond_5b5

    .line 2566
    check-cast p0, Landroid/net/NetworkInfo;

    .line 2567
    invoke-virtual {p0}, Landroid/net/NetworkInfo;->getState()Landroid/net/NetworkInfo$State;

    move-result-object p1

    .line 2568
    invoke-virtual {p0}, Landroid/net/NetworkInfo;->getDetailedState()Landroid/net/NetworkInfo$DetailedState;

    move-result-object p0

    if-eqz p1, :cond_1fc

    .line 2570
    const-string v1, " st="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    :cond_1fc
    if-eqz p0, :cond_5b5

    .line 2573
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto/16 :goto_5b5

    .line 2408
    :sswitch_206
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/wifi/ClientModeImpl$ConnectNetworkMessage;

    .line 2409
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2410
    iget-object v1, p1, Lcom/android/server/wifi/ClientModeImpl$ConnectNetworkMessage;->result:Lcom/android/server/wifi/NetworkUpdateResult;

    invoke-virtual {v1}, Lcom/android/server/wifi/NetworkUpdateResult;->getNetworkId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 2411
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object p1, p1, Lcom/android/server/wifi/ClientModeImpl$ConnectNetworkMessage;->result:Lcom/android/server/wifi/NetworkUpdateResult;

    invoke-virtual {p1}, Lcom/android/server/wifi/NetworkUpdateResult;->getNetworkId()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-eqz p0, :cond_5b5

    .line 2413
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2414
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 2415
    iget-boolean p1, p0, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    if-eqz p1, :cond_23f

    .line 2416
    const-string p1, " hidden"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2418
    :cond_23f
    iget-object p1, p0, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    if-eqz p1, :cond_250

    const-string v1, "*"

    .line 2419
    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_250

    .line 2420
    const-string p1, " hasPSK"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2422
    :cond_250
    iget-boolean p1, p0, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    if-eqz p1, :cond_259

    .line 2423
    const-string p1, " ephemeral"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2425
    :cond_259
    const-string p1, " cuid="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 2426
    const-string p1, " suid="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Landroid/net/wifi/WifiConfiguration;->lastUpdateUid:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto/16 :goto_5b5

    .line 2555
    :sswitch_26f
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLinkProperties:Landroid/net/LinkProperties;

    if-eqz p1, :cond_5b5

    .line 2556
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2557
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-static {p0}, Lcom/android/server/wifi/ClientModeImpl;->getLinkPropertiesSummary(Landroid/net/LinkProperties;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_5b5

    .line 2546
    :sswitch_281
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2547
    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2548
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2549
    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2550
    const-string p1, " txpkts="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    iget-wide v1, p1, Lcom/android/server/wifi/ExtendedWifiInfo;->txSuccess:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 2551
    const-string p1, ","

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    iget-wide v1, v1, Lcom/android/server/wifi/ExtendedWifiInfo;->txBad:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 2552
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    iget-wide p0, p0, Lcom/android/server/wifi/ExtendedWifiInfo;->txRetries:J

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    goto/16 :goto_5b5

    .line 2625
    :sswitch_2bd
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, " maximum multiplier="

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_5b5

    .line 2622
    :sswitch_2d2
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, " enabled="

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_5b5

    .line 2619
    :sswitch_2ed
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, " len="

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, [B

    array-length p1, p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_5b5

    .line 2642
    :sswitch_305
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2643
    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto/16 :goto_5b5

    .line 2614
    :sswitch_30f
    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz p0, :cond_5b5

    .line 2615
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto/16 :goto_5b5

    .line 2609
    :sswitch_31d
    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz p0, :cond_5b5

    .line 2610
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_5b5

    .line 2533
    :sswitch_32d
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2534
    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2535
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2536
    iget v1, p1, Landroid/os/Message;->arg2:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2537
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    .line 2538
    const-string v1, " bssid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2539
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mTargetBssid:Ljava/lang/String;

    if-eqz p1, :cond_35d

    .line 2540
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mTargetBssid:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2542
    :cond_35d
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mIsAutoRoaming:Z

    invoke-static {p1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2543
    const-string p1, " fail count="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mRoamFailCount:I

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_5b5

    .line 2514
    :sswitch_379
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2515
    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2516
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2517
    iget v1, p1, Landroid/os/Message;->arg2:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2518
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    if-eqz p1, :cond_3b8

    .line 2520
    const-string v1, " targetConfigKey="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2521
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2523
    :cond_3b8
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mTargetBssid:Ljava/lang/String;

    if-eqz p1, :cond_3c6

    .line 2524
    const-string p1, " targetBssid="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mTargetBssid:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2526
    :cond_3c6
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mIsAutoRoaming:Z

    invoke-static {p1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2527
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-eqz p0, :cond_5b5

    .line 2529
    const-string p1, " currentConfigKey="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_5b5

    .line 2599
    :sswitch_3e6
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2600
    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2601
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2602
    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2603
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mLinkProperties:Landroid/net/LinkProperties;

    if-eqz p1, :cond_5b5

    .line 2604
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2605
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-static {p0}, Lcom/android/server/wifi/ClientModeImpl;->getLinkPropertiesSummary(Landroid/net/LinkProperties;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_5b5

    .line 2579
    :sswitch_410
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    if-eqz v1, :cond_41f

    .line 2581
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getDisableReasonCounter(I)I

    move-result v7

    .line 2584
    :cond_41f
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2585
    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2586
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2587
    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2588
    const-string p1, " failures: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2589
    invoke-static {v7}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2590
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2591
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    const-string v2, "wifi_max_dhcp_retry_count"

    const/4 v4, 0x0

    invoke-virtual {p1, v1, v2, v4}, Lcom/android/server/wifi/FrameworkFacade;->getIntegerSetting(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2593
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_46c

    .line 2594
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2596
    :cond_46c
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mRunningBeaconCount:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_5b5

    .line 2635
    :sswitch_47f
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2636
    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2637
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2638
    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2639
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mConnectingWatchdogCount:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto/16 :goto_5b5

    .line 2628
    :sswitch_4a1
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2629
    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2630
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2631
    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2632
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mRoamWatchdogCount:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto/16 :goto_5b5

    .line 2485
    :sswitch_4c3
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2486
    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2487
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2488
    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2489
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_4ef

    .line 2490
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2492
    :cond_4ef
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_503

    .line 2493
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2495
    :cond_503
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 2496
    const-string p1, " f="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 2497
    const-string p1, " sc="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getScore()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 2498
    const-string p1, " link="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getLinkSpeed()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 2499
    const-string p1, " tx="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    .line 2500
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getSuccessfulTxPacketsPerSecond()D

    move-result-wide v1

    const-wide/high16 v4, 0x4024000000000000L    # 10.0

    mul-double/2addr v1, v4

    double-to-int p1, v1

    int-to-double v1, p1

    div-double/2addr v1, v4

    .line 2499
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    .line 2501
    const-string p1, ", "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    .line 2502
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getRetriedTxPacketsPerSecond()D

    move-result-wide v1

    mul-double/2addr v1, v4

    double-to-int v1, v1

    int-to-double v1, v1

    div-double/2addr v1, v4

    .line 2501
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    .line 2503
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getLostTxPacketsPerSecond()D

    move-result-wide v1

    mul-double/2addr v1, v4

    double-to-int p1, v1

    int-to-double v1, p1

    div-double/2addr v1, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    .line 2504
    const-string p1, " rx="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    .line 2505
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getSuccessfulRxPacketsPerSecond()D

    move-result-wide v1

    mul-double/2addr v1, v4

    double-to-int p1, v1

    int-to-double v1, p1

    div-double/2addr v1, v4

    .line 2504
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    .line 2506
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mRunningBeaconCount:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2507
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->reportOnTime()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_59e

    .line 2509
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2511
    :cond_59e
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, " score="

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getScore()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2671
    :cond_5b5
    :goto_5b5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :sswitch_data_5ba
    .sparse-switch
        0x20053 -> :sswitch_4c3
        0x20054 -> :sswitch_4c3
        0x2005e -> :sswitch_4a1
        0x20060 -> :sswitch_47f
        0x2008b -> :sswitch_410
        0x2008c -> :sswitch_3e6
        0x2008f -> :sswitch_379
        0x20090 -> :sswitch_4c3
        0x20091 -> :sswitch_32d
        0x20095 -> :sswitch_31d
        0x20096 -> :sswitch_30f
        0x200c8 -> :sswitch_305
        0x200ca -> :sswitch_2ed
        0x200cb -> :sswitch_2d2
        0x200d3 -> :sswitch_2bd
        0x200ff -> :sswitch_281
        0x20101 -> :sswitch_26f
        0x20102 -> :sswitch_206
        0x20103 -> :sswitch_206
        0x2300b -> :sswitch_1cc
        0x24003 -> :sswitch_186
        0x24004 -> :sswitch_146
        0x24006 -> :sswitch_11f
        0x2402b -> :sswitch_10f
        0x2402d -> :sswitch_bf
        0x2402e -> :sswitch_bf
        0x2402f -> :sswitch_aa
        0x24047 -> :sswitch_98
        0x2404a -> :sswitch_86
        0x2404f -> :sswitch_71
    .end sparse-switch
.end method

.method public getMaxSupportedConcurrentTdlsSessions()I
    .registers 2

    .line 2268
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/WifiNative;->getMaxSupportedConcurrentTdlsSessions(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public getMcastLockManagerFilterController()Lcom/android/server/wifi/WifiMulticastLockManager$FilterController;
    .registers 1

    .line 2028
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mMcastLockManagerFilterController:Lcom/android/server/wifi/ClientModeImpl$McastLockManagerFilterController;

    return-object p0
.end method

.method public getNumberOfEnabledTdlsSessions()I
    .registers 1

    .line 2261
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mEnabledTdlsPeers:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result p0

    return p0
.end method

.method public getRoamingCapabilities()Lcom/android/server/wifi/WifiNative$RoamingCapabilities;
    .registers 2

    .line 8933
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/WifiNative;->getRoamingCapabilities(Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$RoamingCapabilities;

    move-result-object p0

    return-object p0
.end method

.method public getRxPktFates()Ljava/util/List;
    .registers 2

    .line 9012
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/WifiNative;->getRxPktFates(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getSupportedFeaturesBitSet()Ljava/util/BitSet;
    .registers 2

    .line 2191
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/WifiNative;->getSupportedFeatureSet(Ljava/lang/String;)Ljava/util/BitSet;

    move-result-object p0

    return-object p0
.end method

.method public getTxPktFates()Ljava/util/List;
    .registers 2

    .line 9007
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/WifiNative;->getTxPktFates(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method protected getWhatToString(I)Ljava/lang/String;
    .registers 3

    sparse-switch p1, :sswitch_data_e8

    .line 2820
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "what:"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2814
    :sswitch_12
    const-string p0, "BSS_FREQUENCY_CHANGED_EVENT"

    return-object p0

    .line 2812
    :sswitch_15
    const-string p0, "TOFU_CERTIFICATE_EVENT"

    return-object p0

    .line 2796
    :sswitch_18
    const-string p0, "TRANSITION_DISABLE_INDICATION"

    return-object p0

    .line 2794
    :sswitch_1b
    const-string p0, "MBO_OCE_BSS_TM_HANDLING_DONE"

    return-object p0

    .line 2790
    :sswitch_1e
    const-string p0, "HS20_TERMS_AND_CONDITIONS_ACCEPTANCE_REQUIRED_EVENT"

    return-object p0

    .line 2788
    :sswitch_21
    const-string p0, "HS20_DEAUTH_IMMINENT_EVENT"

    return-object p0

    .line 2786
    :sswitch_24
    const-string p0, "HS20_REMEDIATION_EVENT"

    return-object p0

    .line 2782
    :sswitch_27
    const-string p0, "RX_HS20_ANQP_ICON_EVENT"

    return-object p0

    .line 2784
    :sswitch_2a
    const-string p0, "GAS_QUERY_DONE_EVENT"

    return-object p0

    .line 2792
    :sswitch_2d
    const-string p0, "GAS_QUERY_START_EVENT"

    return-object p0

    .line 2810
    :sswitch_30
    const-string p0, "NETWORK_NOT_FOUND_EVENT"

    return-object p0

    .line 2776
    :sswitch_33
    const-string p0, "TARGET_BSSID_EVENT"

    return-object p0

    .line 2774
    :sswitch_36
    const-string p0, "ASSOCIATED_BSSID_EVENT"

    return-object p0

    .line 2780
    :sswitch_39
    const-string p0, "ANQP_DONE_EVENT"

    return-object p0

    .line 2778
    :sswitch_3c
    const-string p0, "ASSOCIATION_REJECTION_EVENT"

    return-object p0

    .line 2768
    :sswitch_3f
    const-string p0, "SUP_REQUEST_IDENTITY"

    return-object p0

    .line 2766
    :sswitch_42
    const-string p0, "AUTHENTICATION_FAILURE_EVENT"

    return-object p0

    .line 2764
    :sswitch_45
    const-string p0, "SUPPLICANT_STATE_CHANGE_EVENT"

    return-object p0

    .line 2772
    :sswitch_48
    const-string p0, "NETWORK_DISCONNECTION_EVENT"

    return-object p0

    .line 2770
    :sswitch_4b
    const-string p0, "NETWORK_CONNECTION_EVENT"

    return-object p0

    .line 2808
    :sswitch_4e
    const-string p0, "BLOCK_DISCOVERY"

    return-object p0

    .line 2806
    :sswitch_51
    const-string p0, "SET_MIRACAST_MODE"

    return-object p0

    .line 2804
    :sswitch_54
    const-string p0, "DISCONNECT_WIFI_RESPONSE"

    return-object p0

    .line 2802
    :sswitch_57
    const-string p0, "DISCONNECT_WIFI_REQUEST"

    return-object p0

    .line 2800
    :sswitch_5a
    const-string p0, "P2P_CONNECTION_CHANGED"

    return-object p0

    .line 2798
    :sswitch_5d
    const-string p0, "GROUP_CREATING_TIMED_OUT"

    return-object p0

    .line 2762
    :sswitch_60
    const-string p0, "CMD_REJECT_EAP_SERVER_CERTIFICATE"

    return-object p0

    .line 2760
    :sswitch_63
    const-string p0, "CMD_ACCEPT_EAP_SERVER_CERTIFICATE"

    return-object p0

    .line 2758
    :sswitch_66
    const-string p0, "CMD_IPCLIENT_CREATED"

    return-object p0

    .line 2746
    :sswitch_69
    const-string p0, "CMD_START_FILS_CONNECTION"

    return-object p0

    .line 2734
    :sswitch_6c
    const-string p0, "CMD_SAVE_NETWORK"

    return-object p0

    .line 2688
    :sswitch_6f
    const-string p0, "CMD_CONNECT_NETWORK"

    return-object p0

    .line 2714
    :sswitch_72
    const-string p0, "CMD_POST_DHCP_ACTION"

    return-object p0

    .line 2718
    :sswitch_75
    const-string p0, "CMD_PRE_DHCP_ACTION_COMPLETE"

    return-object p0

    .line 2716
    :sswitch_78
    const-string p0, "CMD_PRE_DHCP_ACTION"

    return-object p0

    .line 2740
    :sswitch_7b
    const-string p0, "CMD_SET_MAX_DTIM_MULTIPLIER"

    return-object p0

    .line 2726
    :sswitch_7e
    const-string p0, "CMD_REMOVE_KEEPALIVE_PACKET_FILTER_FROM_APF"

    return-object p0

    .line 2680
    :sswitch_81
    const-string p0, "CMD_ADD_KEEPALIVE_PACKET_FILTER_TO_APF"

    return-object p0

    .line 2720
    :sswitch_84
    const-string p0, "CMD_READ_PACKET_FILTER"

    return-object p0

    .line 2684
    :sswitch_87
    const-string p0, "CMD_CONFIG_ND_OFFLOAD"

    return-object p0

    .line 2738
    :sswitch_8a
    const-string p0, "CMD_SET_FALLBACK_PACKET_FILTERING"

    return-object p0

    .line 2694
    :sswitch_8d
    const-string p0, "CMD_INSTALL_PACKET_FILTER"

    return-object p0

    .line 2706
    :sswitch_90
    const-string p0, "CMD_IPV4_PROVISIONING_FAILURE"

    return-object p0

    .line 2708
    :sswitch_93
    const-string p0, "CMD_IPV4_PROVISIONING_SUCCESS"

    return-object p0

    .line 2704
    :sswitch_96
    const-string p0, "CMD_IPCLIENT_STARTUP_TIMEOUT"

    return-object p0

    .line 2752
    :sswitch_99
    const-string p0, "CMD_STOP_IP_PACKET_OFFLOAD"

    return-object p0

    .line 2748
    :sswitch_9c
    const-string p0, "CMD_START_IP_PACKET_OFFLOAD"

    return-object p0

    .line 2678
    :sswitch_9f
    const-string p0, "CMD_ACCEPT_UNVALIDATED"

    return-object p0

    .line 2702
    :sswitch_a2
    const-string p0, "CMD_IP_REACHABILITY_FAILURE"

    return-object p0

    .line 2700
    :sswitch_a5
    const-string p0, "CMD_IP_REACHABILITY_LOST"

    return-object p0

    .line 2710
    :sswitch_a8
    const-string p0, "CMD_NETWORK_STATUS"

    return-object p0

    .line 2750
    :sswitch_ab
    const-string p0, "CMD_START_ROAM"

    return-object p0

    .line 2754
    :sswitch_ae
    const-string p0, "CMD_UNWANTED_NETWORK"

    return-object p0

    .line 2744
    :sswitch_b1
    const-string p0, "CMD_START_CONNECT"

    return-object p0

    .line 2756
    :sswitch_b4
    const-string p0, "CMD_UPDATE_LINKPROPERTIES"

    return-object p0

    .line 2696
    :sswitch_b7
    const-string p0, "CMD_IP_CONFIGURATION_LOST"

    return-object p0

    .line 2698
    :sswitch_ba
    const-string p0, "CMD_IP_CONFIGURATION_SUCCESSFUL"

    return-object p0

    .line 2728
    :sswitch_bd
    const-string p0, "CMD_RESET_SIM_NETWORKS"

    return-object p0

    .line 2686
    :sswitch_c0
    const-string p0, "CMD_CONNECTING_WATCHDOG_TIMER"

    return-object p0

    .line 2736
    :sswitch_c3
    const-string p0, "CMD_SCREEN_STATE_CHANGED"

    return-object p0

    .line 2730
    :sswitch_c6
    const-string p0, "CMD_ROAM_WATCHDOG_TIMER"

    return-object p0

    .line 2742
    :sswitch_c9
    const-string p0, "CMD_SET_SUSPEND_OPT_ENABLED"

    return-object p0

    .line 2712
    :sswitch_cc
    const-string p0, "CMD_ONESHOT_RSSI_POLL"

    return-object p0

    .line 2732
    :sswitch_cf
    const-string p0, "CMD_RSSI_POLL"

    return-object p0

    .line 2692
    :sswitch_d2
    const-string p0, "CMD_ENABLE_RSSI_POLL"

    return-object p0

    .line 2722
    :sswitch_d5
    const-string p0, "CMD_REASSOCIATE"

    return-object p0

    .line 2724
    :sswitch_d8
    const-string p0, "CMD_RECONNECT"

    return-object p0

    .line 2690
    :sswitch_db
    const-string p0, "CMD_DISCONNECT"

    return-object p0

    .line 2682
    :sswitch_de
    const-string p0, "CMD_BLUETOOTH_CONNECTION_STATE_CHANGE"

    return-object p0

    .line 2816
    :sswitch_e1
    const-string p0, "Enter"

    return-object p0

    .line 2818
    :sswitch_e4
    const-string p0, "Exit"

    return-object p0

    nop

    :sswitch_data_e8
    .sparse-switch
        -0x4 -> :sswitch_e4
        -0x3 -> :sswitch_e1
        0x2001f -> :sswitch_de
        0x20049 -> :sswitch_db
        0x2004a -> :sswitch_d8
        0x2004b -> :sswitch_d5
        0x20052 -> :sswitch_d2
        0x20053 -> :sswitch_cf
        0x20054 -> :sswitch_cc
        0x20056 -> :sswitch_c9
        0x2005e -> :sswitch_c6
        0x2005f -> :sswitch_c3
        0x20060 -> :sswitch_c0
        0x20065 -> :sswitch_bd
        0x2008a -> :sswitch_ba
        0x2008b -> :sswitch_b7
        0x2008c -> :sswitch_b4
        0x2008f -> :sswitch_b1
        0x20090 -> :sswitch_ae
        0x20091 -> :sswitch_ab
        0x20094 -> :sswitch_a8
        0x20095 -> :sswitch_a5
        0x20096 -> :sswitch_a2
        0x20099 -> :sswitch_9f
        0x200a0 -> :sswitch_9c
        0x200a1 -> :sswitch_99
        0x200a5 -> :sswitch_96
        0x200c8 -> :sswitch_93
        0x200c9 -> :sswitch_90
        0x200ca -> :sswitch_8d
        0x200cb -> :sswitch_8a
        0x200cc -> :sswitch_87
        0x200d0 -> :sswitch_84
        0x200d1 -> :sswitch_81
        0x200d2 -> :sswitch_7e
        0x200d3 -> :sswitch_7b
        0x200ff -> :sswitch_78
        0x20100 -> :sswitch_75
        0x20101 -> :sswitch_72
        0x20102 -> :sswitch_6f
        0x20103 -> :sswitch_6c
        0x20106 -> :sswitch_69
        0x2012c -> :sswitch_66
        0x2012d -> :sswitch_63
        0x2012e -> :sswitch_60
        0x23001 -> :sswitch_5d
        0x2300b -> :sswitch_5a
        0x2300c -> :sswitch_57
        0x2300d -> :sswitch_54
        0x2300e -> :sswitch_51
        0x2300f -> :sswitch_4e
        0x24003 -> :sswitch_4b
        0x24004 -> :sswitch_48
        0x24006 -> :sswitch_45
        0x24007 -> :sswitch_42
        0x2400f -> :sswitch_3f
        0x2402b -> :sswitch_3c
        0x2402c -> :sswitch_39
        0x2402d -> :sswitch_36
        0x2402e -> :sswitch_33
        0x2402f -> :sswitch_30
        0x24033 -> :sswitch_2d
        0x24034 -> :sswitch_2a
        0x24035 -> :sswitch_27
        0x2403d -> :sswitch_24
        0x2403e -> :sswitch_21
        0x2403f -> :sswitch_1e
        0x24047 -> :sswitch_1b
        0x24048 -> :sswitch_18
        0x24049 -> :sswitch_15
        0x2404f -> :sswitch_12
    .end sparse-switch
.end method

.method public getWifiLinkLayerStats()Lcom/android/server/wifi/WifiLinkLayerStats;
    .registers 11

    .line 1737
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_b

    .line 1738
    const-string v0, "getWifiLinkLayerStats called without an interface"

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->loge(Ljava/lang/String;)V

    return-object v1

    .line 1741
    :cond_b
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastLinkLayerStatsUpdate:J

    .line 1743
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isLinkLayerStatsSupported()Z

    move-result v0

    if-eqz v0, :cond_35

    .line 1744
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isPrimary()Z

    move-result v0

    if-eqz v0, :cond_28

    .line 1745
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNative;->getWifiLinkLayerStats(Ljava/lang/String;)Lcom/android/server/wifi/WifiLinkLayerStats;

    move-result-object v1

    goto :goto_35

    .line 1747
    :cond_28
    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_35

    .line 1748
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Can\'t getWifiLinkLayerStats on secondary iface"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_35
    :goto_35
    if-eqz v1, :cond_4f

    .line 1753
    iget v0, v1, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time:I

    iput v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mOnTime:I

    .line 1754
    iget v0, v1, Lcom/android/server/wifi/WifiLinkLayerStats;->tx_time:I

    iput v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mTxTime:I

    .line 1755
    iget v0, v1, Lcom/android/server/wifi/WifiLinkLayerStats;->rx_time:I

    iput v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mRxTime:I

    .line 1756
    iget v0, v1, Lcom/android/server/wifi/WifiLinkLayerStats;->beacon_rx:I

    iput v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mRunningBeaconCount:I

    .line 1757
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    iget-wide v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastLinkLayerStatsUpdate:J

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/ExtendedWifiInfo;->updatePacketRates(Lcom/android/server/wifi/WifiLinkLayerStats;J)V

    goto :goto_66

    .line 1759
    :cond_4f
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/FrameworkFacade;->getTxPackets(Ljava/lang/String;)J

    move-result-wide v4

    .line 1760
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/FrameworkFacade;->getRxPackets(Ljava/lang/String;)J

    move-result-wide v6

    .line 1761
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    iget-wide v8, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastLinkLayerStatsUpdate:J

    invoke-virtual/range {v3 .. v9}, Lcom/android/server/wifi/ExtendedWifiInfo;->updatePacketRates(JJJ)V

    .line 1763
    :goto_66
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Lcom/android/server/wifi/WifiMetrics;->incrementWifiLinkLayerUsageStats(Ljava/lang/String;Lcom/android/server/wifi/WifiLinkLayerStats;)V

    .line 1764
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->updateCurrentConnectionInfo()V

    return-object v1
.end method

.method handle3GAuthRequest(Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthRequestData;)V
    .registers 5

    .line 8265
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mTargetWifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    if-eqz v0, :cond_10

    iget v1, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget v2, p1, Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthRequestData;->networkId:I

    if-ne v1, v2, :cond_10

    .line 8269
    const-string v1, "id matches targetWifiConfiguration"

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    goto :goto_24

    .line 8270
    :cond_10
    iget v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastNetworkId:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_23

    iget v1, p1, Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthRequestData;->networkId:I

    if-ne v0, v1, :cond_23

    .line 8272
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    .line 8273
    const-string v1, "id matches currentWifiConfiguration"

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    goto :goto_24

    :cond_23
    const/4 v0, 0x0

    :goto_24
    if-nez v0, :cond_2c

    .line 8277
    const-string p1, "3GAuthRequest received with null target/current WifiConfiguration."

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    return-void

    .line 8281
    :cond_2c
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 8282
    invoke-virtual {v1, p1, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->get3GAuthResponse(Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthRequestData;Landroid/net/wifi/WifiConfiguration;)Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthResponseData;

    move-result-object p1

    .line 8287
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    if-eqz p1, :cond_40

    .line 8284
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    iget-object v1, p1, Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthResponseData;->type:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthResponseData;->response:Ljava/lang/String;

    invoke-virtual {v0, p0, v1, p1}, Lcom/android/server/wifi/WifiNative;->simAuthResponse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    return-void

    .line 8287
    :cond_40
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/WifiNative;->umtsAuthFailedResponse(Ljava/lang/String;)Z

    return-void
.end method

.method handleGsmAuthRequest(Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthRequestData;)V
    .registers 5

    .line 8214
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mTargetWifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    if-eqz v0, :cond_10

    iget v1, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget v2, p1, Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthRequestData;->networkId:I

    if-ne v1, v2, :cond_10

    .line 8218
    const-string v1, "id matches targetWifiConfiguration"

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    goto :goto_24

    .line 8219
    :cond_10
    iget v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastNetworkId:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_23

    iget v1, p1, Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthRequestData;->networkId:I

    if-ne v0, v1, :cond_23

    .line 8221
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    .line 8222
    const-string v1, "id matches currentWifiConfiguration"

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    goto :goto_24

    :cond_23
    const/4 v0, 0x0

    :goto_24
    if-nez v0, :cond_2c

    .line 8226
    const-string p1, "GsmAuthRequest received with null target/current WifiConfiguration."

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    return-void

    .line 8242
    :cond_2c
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    iget-object v2, p1, Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthRequestData;->data:[Ljava/lang/String;

    .line 8243
    invoke-virtual {v1, v2, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getGsmSimAuthResponse([Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_48

    .line 8246
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    iget-object v2, p1, Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthRequestData;->data:[Ljava/lang/String;

    .line 8247
    invoke-virtual {v1, v2, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getGsmSimpleSimAuthResponse([Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_48

    .line 8250
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    iget-object p1, p1, Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthRequestData;->data:[Ljava/lang/String;

    invoke-virtual {v1, p1, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getGsmSimpleSimNoLengthAuthResponse([Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;

    move-result-object v1

    :cond_48
    if-eqz v1, :cond_64

    .line 8254
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_51

    goto :goto_64

    .line 8257
    :cond_51
    const-string p1, "Supplicant Response -"

    invoke-virtual {p1, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logv(Ljava/lang/String;)V

    .line 8258
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    const-string v0, "GSM-AUTH"

    invoke-virtual {p1, p0, v0, v1}, Lcom/android/server/wifi/WifiNative;->simAuthResponse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    return-void

    .line 8255
    :cond_64
    :goto_64
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {p1, p0}, Lcom/android/server/wifi/WifiNative;->simAuthFailedResponse(Ljava/lang/String;)Z

    return-void
.end method

.method public handleIfaceDestroyed()V
    .registers 3

    const/4 v0, 0x0

    const/16 v1, 0x2710

    .line 1971
    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->handleNetworkDisconnect(ZI)V

    return-void
.end method

.method handlePostDhcpSetup()V
    .registers 4

    const/4 v0, 0x1

    .line 3990
    invoke-direct {p0, v0, v0}, Lcom/android/server/wifi/ClientModeImpl;->setSuspendOptimizationsNative(IZ)V

    .line 3991
    invoke-virtual {p0, v0, v0}, Lcom/android/server/wifi/ClientModeImpl;->setPowerSave(IZ)Z

    .line 3993
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiP2pConnection:Lcom/android/server/wifi/WifiP2pConnection;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiP2pConnection;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 3994
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiP2pConnection:Lcom/android/server/wifi/WifiP2pConnection;

    const v1, 0x2300f

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiP2pConnection;->sendMessage(II)Z

    .line 3999
    :cond_18
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    const/4 v1, 0x2

    invoke-virtual {v0, p0, v1}, Lcom/android/server/wifi/WifiNative;->setBluetoothCoexistenceMode(Ljava/lang/String;I)Z

    return-void
.end method

.method handlePreDhcpSetup()V
    .registers 4

    .line 3923
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->isBluetoothConnected()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_10

    .line 3941
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Lcom/android/server/wifi/WifiNative;->setBluetoothCoexistenceMode(Ljava/lang/String;I)Z

    :cond_10
    const/4 v0, 0x0

    .line 3949
    invoke-direct {p0, v1, v0}, Lcom/android/server/wifi/ClientModeImpl;->setSuspendOptimizationsNative(IZ)V

    .line 3950
    invoke-virtual {p0, v1, v0}, Lcom/android/server/wifi/ClientModeImpl;->setPowerSave(IZ)Z

    .line 3953
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->getWifiLinkLayerStats()Lcom/android/server/wifi/WifiLinkLayerStats;

    .line 3955
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiP2pConnection:Lcom/android/server/wifi/WifiP2pConnection;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiP2pConnection;->isConnected()Z

    move-result v0

    const v2, 0x20100

    if-eqz v0, :cond_36

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiP2pConnection:Lcom/android/server/wifi/WifiP2pConnection;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiP2pConnection;->isP2pInDisabledState()Z

    move-result v0

    if-nez v0, :cond_36

    .line 3963
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiP2pConnection:Lcom/android/server/wifi/WifiP2pConnection;

    const v0, 0x2300f

    invoke-virtual {p0, v0, v1, v2}, Lcom/android/server/wifi/WifiP2pConnection;->sendMessage(III)Z

    return-void

    .line 3969
    :cond_36
    invoke-virtual {p0, v2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    return-void
.end method

.method public hasQuit()Z
    .registers 1

    .line 9104
    iget-boolean p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mHasQuit:Z

    return p0
.end method

.method public isAffiliatedLinkBssid(Landroid/net/MacAddress;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 5750
    :cond_4
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getAffiliatedMloLinks()Ljava/util/List;

    move-result-object p0

    .line 5751
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/MloLink;

    .line 5752
    invoke-virtual {v1}, Landroid/net/wifi/MloLink;->getApMacAddress()Landroid/net/MacAddress;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_26
    return v0
.end method

.method public isConnected()Z
    .registers 2

    .line 1897
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getCurrentState()Lcom/android/wifi/x/com/android/internal/util/IState;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mL3ConnectedState:Lcom/android/wifi/x/com/android/internal/util/State;

    if-ne v0, p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public isConnecting()Z
    .registers 3

    .line 1902
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getCurrentState()Lcom/android/wifi/x/com/android/internal/util/IState;

    move-result-object v0

    .line 1903
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mL2ConnectingState:Lcom/android/wifi/x/com/android/internal/util/State;

    if-eq v0, v1, :cond_17

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mL2ConnectedState:Lcom/android/wifi/x/com/android/internal/util/State;

    if-eq v0, v1, :cond_17

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWaitBeforeL3ProvisioningState:Lcom/android/wifi/x/com/android/internal/util/State;

    if-eq v0, v1, :cond_17

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mL3ProvisioningState:Lcom/android/wifi/x/com/android/internal/util/State;

    if-ne v0, p0, :cond_15

    goto :goto_17

    :cond_15
    const/4 p0, 0x0

    return p0

    :cond_17
    :goto_17
    const/4 p0, 0x1

    return p0
.end method

.method public isDisconnected()Z
    .registers 2

    .line 1914
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getCurrentState()Lcom/android/wifi/x/com/android/internal/util/IState;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mDisconnectedState:Lcom/android/wifi/x/com/android/internal/util/State;

    if-ne v0, p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public isIpProvisioningTimedOut()Z
    .registers 1

    .line 2847
    iget-boolean p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mIpProvisioningTimedOut:Z

    return p0
.end method

.method public isMlo()Z
    .registers 1

    .line 5764
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getAssociatedMloLinks()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public isRecentlySelectedByTheUser(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 5

    .line 7552
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    .line 7553
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v2}, Lcom/android/server/wifi/WifiConfigManager;->getLastSelectedNetwork()I

    move-result v2

    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-ne v2, p1, :cond_1f

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 7554
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->getLastSelectedTimeStamp()J

    move-result-wide p0

    sub-long/2addr v0, p0

    const-wide/16 p0, 0x7530

    cmp-long p0, v0, p0

    if-gez p0, :cond_1f

    const/4 p0, 0x1

    return p0

    :cond_1f
    const/4 p0, 0x0

    return p0
.end method

.method public isRequestedForLocalOnly(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Z
    .registers 3

    .line 2857
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkFactory:Lcom/android/server/wifi/WifiNetworkFactory;

    .line 2858
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiNetworkFactory;->getSpecificNetworkRequestUids(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Ljava/util/Set;

    move-result-object p0

    .line 2861
    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public isRoaming()Z
    .registers 2

    .line 1909
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getCurrentState()Lcom/android/wifi/x/com/android/internal/util/IState;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mRoamingState:Lcom/android/wifi/x/com/android/internal/util/State;

    if-ne v0, p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public isTdlsOperationCurrentlyAvailable()Z
    .registers 3

    .line 2254
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->getSupportedFeaturesBitSet()Ljava/util/BitSet;

    move-result-object v0

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->canEnableTdls()Z

    move-result p0

    if-eqz p0, :cond_1a

    const/4 p0, 0x1

    return p0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method

.method public isWifiStandardSupported(I)Z
    .registers 3

    .line 1825
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0, p1}, Lcom/android/server/wifi/WifiNative;->isWifiStandardSupported(Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method protected log(Ljava/lang/String;)V
    .registers 3

    .line 254
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method protected logd(Ljava/lang/String;)V
    .registers 3

    .line 250
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method protected loge(Ljava/lang/String;)V
    .registers 3

    .line 246
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public mostRecentConnectionSupports11ax()Z
    .registers 2

    .line 1832
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastConnectionCapabilities:Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;

    if-eqz p0, :cond_f

    iget p0, p0, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->wifiStandard:I

    const/4 v0, 0x6

    if-eq p0, v0, :cond_d

    const/16 v0, 0x8

    if-ne p0, v0, :cond_f

    :cond_d
    const/4 p0, 0x1

    return p0

    :cond_f
    const/4 p0, 0x0

    return p0
.end method

.method public onBluetoothConnectionStateChanged()V
    .registers 2

    const v0, 0x2001f

    .line 2287
    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    return-void
.end method

.method public onCellularConnectivityChanged(I)V
    .registers 3

    .line 8915
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiConfigManager;->onCellularConnectivityChanged(I)V

    const/4 v0, 0x2

    if-ne p1, v0, :cond_24

    .line 8918
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    if-nez p1, :cond_24

    .line 8919
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f02004f

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p1

    if-eqz p1, :cond_24

    .line 8921
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    sget-object p1, Lcom/android/server/wifi/ClientModeImpl;->WIFI_WORK_SOURCE:Landroid/os/WorkSource;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->forceConnectivityScan(Landroid/os/WorkSource;)V

    :cond_24
    return-void
.end method

.method public onDeviceMobilityStateUpdated(I)V
    .registers 3

    .line 5932
    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mScreenOn:Z

    if-nez v0, :cond_5

    goto :goto_10

    .line 5935
    :cond_5
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isPrimary()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 5936
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mRssiMonitor:Lcom/android/server/wifi/RssiMonitor;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/RssiMonitor;->updatePollRssiInterval(I)V

    :cond_10
    :goto_10
    return-void
.end method

.method public onIdleModeChanged(Z)V
    .registers 2

    .line 8996
    iput-boolean p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mIsDeviceIdle:Z

    .line 8997
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->considerChangingFirmwareRoaming()V

    return-void
.end method

.method public onNetworkSwitchAccepted(ILjava/lang/String;)V
    .registers 3

    .line 8887
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiScoreReport:Lcom/android/server/wifi/WifiScoreReport;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiScoreReport;->onNetworkSwitchAccepted(ILjava/lang/String;)V

    return-void
.end method

.method public onNetworkSwitchRejected(ILjava/lang/String;)V
    .registers 3

    .line 8892
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiScoreReport:Lcom/android/server/wifi/WifiScoreReport;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiScoreReport;->onNetworkSwitchRejected(ILjava/lang/String;)V

    return-void
.end method

.method protected onQuitting()V
    .registers 2

    const/4 v0, 0x1

    .line 9098
    iput-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mHasQuit:Z

    .line 9099
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mClientModeManager:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->onClientModeImplQuit()V

    return-void
.end method

.method public onRoleChanged()V
    .registers 3

    .line 9036
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mClientModeManager:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    .line 9037
    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v0, v1, :cond_16

    .line 9038
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->updateApfCapabilitiesOnRoleChangedToPrimary()V

    .line 9039
    iget-boolean v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mScreenOn:Z

    if-eqz v1, :cond_24

    const/4 v1, 0x1

    .line 9041
    invoke-virtual {p0, v1}, Lcom/android/server/wifi/ClientModeImpl;->enableRssiPolling(Z)V

    goto :goto_24

    .line 9044
    :cond_16
    iget-boolean v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mScreenOn:Z

    if-eqz v1, :cond_24

    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isSecondaryInternet()Z

    move-result v1

    if-nez v1, :cond_24

    const/4 v1, 0x0

    .line 9046
    invoke-virtual {p0, v1}, Lcom/android/server/wifi/ClientModeImpl;->enableRssiPolling(Z)V

    .line 9049
    :cond_24
    :goto_24
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedWifiConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    if-eqz v1, :cond_30

    .line 9051
    invoke-direct {p0, v1}, Lcom/android/server/wifi/ClientModeImpl;->updateWifiInfoWhenConnected(Landroid/net/wifi/WifiConfiguration;)V

    .line 9053
    invoke-direct {p0, v1}, Lcom/android/server/wifi/ClientModeImpl;->updateCapabilities(Landroid/net/wifi/WifiConfiguration;)V

    .line 9055
    :cond_30
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiScoreReport:Lcom/android/server/wifi/WifiScoreReport;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiScoreReport;->onRoleChanged(Lcom/android/server/wifi/ActiveModeManager$ClientRole;)V

    return-void
.end method

.method public onUpChanged(Z)V
    .registers 4

    if-eqz p1, :cond_29

    .line 1721
    iget-boolean p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mFailedToResetMacAddress:Z

    if-eqz p1, :cond_29

    .line 1725
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiGlobals;->isConnectedMacRandomizationEnabled()Z

    move-result p1

    if-eqz p1, :cond_29

    .line 1726
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    .line 1727
    invoke-static {}, Lcom/android/wifi/x/com/android/net/module/util/MacAddressUtils;->createRandomUnicastAddress()Landroid/net/MacAddress;

    move-result-object v1

    .line 1726
    invoke-virtual {p1, v0, v1}, Lcom/android/server/wifi/WifiNative;->setStaMacAddress(Ljava/lang/String;Landroid/net/MacAddress;)Z

    move-result p1

    xor-int/lit8 v0, p1, 0x1

    iput-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mFailedToResetMacAddress:Z

    if-nez p1, :cond_29

    .line 1729
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Failed to set random MAC address on interface up"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_29
    return-void
.end method

.method public probeLink(Lcom/android/server/wifi/ClientMode$LinkProbeCallback;I)V
    .registers 5

    .line 8433
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_17

    .line 8435
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object p0

    const-string p2, "Attempted to send link probe when not connected!"

    invoke-static {p0, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p0, 0x3e8

    .line 8436
    invoke-interface {p1, p0}, Lcom/android/server/wifi/ClientMode$LinkProbeCallback;->onFailure(I)V

    return-void

    .line 8439
    :cond_17
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v0

    invoke-virtual {v1, p0, v0, p1, p2}, Lcom/android/server/wifi/WifiNative;->probeLink(Ljava/lang/String;Landroid/net/MacAddress;Landroid/net/wifi/nl80211/WifiNl80211Manager$SendMgmtFrameCallback;I)V

    return-void
.end method

.method public reassociate()V
    .registers 2

    const v0, 0x2004b

    .line 2169
    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    return-void
.end method

.method public reconnect(Landroid/os/WorkSource;)V
    .registers 3

    const v0, 0x2004a

    .line 2162
    invoke-virtual {p0, v0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(ILjava/lang/Object;)V

    return-void
.end method

.method protected recordLogRec(Landroid/os/Message;)Z
    .registers 3

    .line 2367
    iget p1, p1, Landroid/os/Message;->what:I

    const v0, 0x20053

    if-eq p1, v0, :cond_9

    const/4 p0, 0x1

    return p0

    .line 2369
    :cond_9
    iget-boolean p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method registerConnected()V
    .registers 6

    .line 4791
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isPrimary()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 4792
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getActiveModeWarden()Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->getCurrentNetwork()Landroid/net/Network;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ActiveModeWarden;->setCurrentNetwork(Landroid/net/Network;)V

    .line 4794
    :cond_13
    iget v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastNetworkId:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_61

    .line 4795
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-eqz v0, :cond_3a

    .line 4796
    iget-boolean v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mIsUserSelected:Z

    if-eqz v1, :cond_3a

    .line 4798
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->isRecentlySelectedByTheUser(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v1

    if-eqz v1, :cond_3a

    .line 4799
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->hasEverConnected()Z

    move-result v1

    if-nez v1, :cond_38

    .line 4800
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->isEphemeral()Z

    move-result v0

    if-eqz v0, :cond_3a

    :cond_38
    const/4 v0, 0x1

    goto :goto_3b

    :cond_3a
    const/4 v0, 0x0

    .line 4801
    :goto_3b
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastNetworkId:I

    iget-boolean v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mIsUserSelected:Z

    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    .line 4802
    invoke-virtual {v4}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v4

    .line 4801
    invoke-virtual {v1, v2, v3, v0, v4}, Lcom/android/server/wifi/WifiConfigManager;->updateNetworkAfterConnect(IZZI)Z

    .line 4804
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-eqz v0, :cond_61

    .line 4805
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v1

    if-eqz v1, :cond_61

    .line 4806
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

    .line 4807
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v1

    iget-object v0, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 4806
    invoke-virtual {p0, v1, v0}, Lcom/android/server/wifi/hotspot2/PasspointManager;->onPasspointNetworkConnected(Ljava/lang/String;Ljava/lang/String;)V

    :cond_61
    return-void
.end method

.method registerDisconnected()V
    .registers 3

    .line 4815
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->isPrimary()Z

    move-result v0

    if-nez v0, :cond_10

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mClientModeManager:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SCAN_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    if-ne v0, v1, :cond_1d

    .line 4816
    :cond_10
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getActiveModeWarden()Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->getCurrentNetwork()Landroid/net/Network;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ActiveModeWarden;->setCurrentNetwork(Landroid/net/Network;)V

    .line 4818
    :cond_1d
    iget v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastNetworkId:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_27

    .line 4819
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiConfigManager;->updateNetworkAfterDisconnect(I)Z

    :cond_27
    return-void
.end method

.method reportOnTime()Ljava/lang/String;
    .registers 9

    .line 1696
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v0

    .line 1699
    iget v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mOnTime:I

    iget v3, p0, Lcom/android/server/wifi/ClientModeImpl;->mOnTimeLastReport:I

    sub-int v3, v2, v3

    .line 1700
    iput v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mOnTimeLastReport:I

    .line 1701
    iget v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mTxTime:I

    iget v4, p0, Lcom/android/server/wifi/ClientModeImpl;->mTxTimeLastReport:I

    sub-int v4, v2, v4

    .line 1702
    iput v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mTxTimeLastReport:I

    .line 1703
    iget v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mRxTime:I

    iget v5, p0, Lcom/android/server/wifi/ClientModeImpl;->mRxTimeLastReport:I

    sub-int v5, v2, v5

    .line 1704
    iput v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mRxTimeLastReport:I

    .line 1705
    iget-wide v6, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastOntimeReportTimeStamp:J

    sub-long v6, v0, v6

    long-to-int v2, v6

    .line 1706
    iput-wide v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastOntimeReportTimeStamp:J

    .line 1707
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "[on:"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " tx:"

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " rx:"

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " period:"

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1709
    iget v5, p0, Lcom/android/server/wifi/ClientModeImpl;->mOnTime:I

    iget v6, p0, Lcom/android/server/wifi/ClientModeImpl;->mOnTimeScreenStateChange:I

    sub-int/2addr v5, v6

    .line 1710
    iget-wide v6, p0, Lcom/android/server/wifi/ClientModeImpl;->mLastScreenStateChangeTimeStamp:J

    sub-long/2addr v0, v6

    long-to-int p0, v0

    .line 1711
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " from screen [on:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1712
    invoke-virtual {v4, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public requestAnqp(Ljava/lang/String;Ljava/util/Set;Ljava/util/Set;)Z
    .registers 5

    .line 2047
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/android/server/wifi/WifiNative;->requestAnqp(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Ljava/util/Set;)Z

    move-result p0

    return p0
.end method

.method public requestIcon(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    .line 2057
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0, p1, p2}, Lcom/android/server/wifi/WifiNative;->requestIcon(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public requestVenueUrlAnqp(Ljava/lang/String;)Z
    .registers 3

    .line 2052
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0, p1}, Lcom/android/server/wifi/WifiNative;->requestVenueUrlAnqp(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public resetSimAuthNetworks(I)V
    .registers 3

    const v0, 0x20065

    .line 2207
    invoke-virtual {p0, v0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(II)V

    return-void
.end method

.method public saveNetwork(Lcom/android/server/wifi/NetworkUpdateResult;Lcom/android/server/wifi/util/ActionListenerWrapper;ILjava/lang/String;)V
    .registers 7

    .line 8470
    new-instance v0, Lcom/android/server/wifi/ClientModeImpl$ConnectNetworkMessage;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p2, p4, v1}, Lcom/android/server/wifi/ClientModeImpl$ConnectNetworkMessage;-><init>(Lcom/android/server/wifi/NetworkUpdateResult;Lcom/android/server/wifi/util/ActionListenerWrapper;Ljava/lang/String;Ljava/lang/String;)V

    const p1, 0x20103

    .line 8471
    invoke-virtual {p0, p1, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 8473
    iput p3, p1, Landroid/os/Message;->sendingUid:I

    .line 8474
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public sendMessageToClientModeImpl(Landroid/os/Message;)V
    .registers 2

    .line 8897
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method public setCountryCode(Ljava/lang/String;)Z
    .registers 3

    .line 9002
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0, p1}, Lcom/android/server/wifi/WifiNative;->setStaCountryCode(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public setLinkLayerStatsPollingInterval(I)V
    .registers 2

    .line 5942
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mRssiMonitor:Lcom/android/server/wifi/RssiMonitor;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/RssiMonitor;->overridePollRssiInterval(I)V

    return-void
.end method

.method public setLowLatencyMode(Z)Z
    .registers 5

    .line 4053
    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_19

    .line 4054
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Setting low latency mode to "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4056
    :cond_19
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiNative;->setLowLatencyMode(Z)Z

    move-result p1

    if-nez p1, :cond_2c

    .line 4057
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Failed to setLowLatencyMode"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_2c
    const/4 p0, 0x1

    return p0
.end method

.method public setMboCellularDataStatus(Z)V
    .registers 3

    .line 8928
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0, p1}, Lcom/android/server/wifi/WifiNative;->setMboCellularDataStatus(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPowerSave(IZ)Z
    .registers 8

    .line 4011
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_75

    .line 4012
    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    const-string v2, ", mPowerSaveDisableRequests = "

    if-eqz v0, :cond_3a

    .line 4013
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Request to set power save for: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " to: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " requested by: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/android/server/wifi/ClientModeImpl;->mPowerSaveDisableRequests:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4020
    :cond_3a
    iget v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mPowerSaveDisableRequests:I

    if-eqz p2, :cond_43

    not-int p1, p1

    and-int/2addr p1, v0

    .line 4018
    iput p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mPowerSaveDisableRequests:I

    goto :goto_46

    :cond_43
    or-int/2addr p1, v0

    .line 4020
    iput p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mPowerSaveDisableRequests:I

    .line 4022
    :goto_46
    iget p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mPowerSaveDisableRequests:I

    const/4 p2, 0x1

    if-nez p1, :cond_4c

    move v1, p2

    .line 4023
    :cond_4c
    iget-boolean p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_6d

    .line 4024
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Setting power save to: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/wifi/ClientModeImpl;->mPowerSaveDisableRequests:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4028
    :cond_6d
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {p1, p0, v1}, Lcom/android/server/wifi/WifiNative;->setPowerSave(Ljava/lang/String;Z)V

    return p2

    .line 4030
    :cond_75
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getTag()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Failed to setPowerSave, interfaceName is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method public setRestrictedNetworkDebug(Z)V
    .registers 2

    .line 5740
    iput-boolean p1, p0, Lcom/android/server/wifi/ClientModeImpl;->mIsRestrictedNetworkDebug:Z

    return-void
.end method

.method public setShouldReduceNetworkScore(Z)V
    .registers 2

    .line 9017
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiScoreReport:Lcom/android/server/wifi/WifiScoreReport;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiScoreReport;->setShouldReduceNetworkScore(Z)V

    return-void
.end method

.method public setWifiConnectedNetworkScorer(Landroid/os/IBinder;Landroid/net/wifi/IWifiConnectedNetworkScorer;I)Z
    .registers 4

    .line 8877
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiScoreReport:Lcom/android/server/wifi/WifiScoreReport;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiScoreReport;->setWifiConnectedNetworkScorer(Landroid/os/IBinder;Landroid/net/wifi/IWifiConnectedNetworkScorer;I)Z

    move-result p0

    return p0
.end method

.method public startConnectToNetwork(IILjava/lang/String;)V
    .registers 5

    const v0, 0x2008f

    .line 8299
    invoke-virtual {p0, v0, p1, p2, p3}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method public startRoamToNetwork(ILjava/lang/String;)V
    .registers 5

    const v0, 0x20091

    const/4 v1, 0x0

    .line 8309
    invoke-virtual {p0, v0, p1, v1, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method public stop()V
    .registers 3

    .line 1977
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mInsecureEapNetworkHandler:Lcom/android/server/wifi/InsecureEapNetworkHandler;

    invoke-virtual {v0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->cleanup()V

    .line 1978
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mSupplicantStateTracker:Lcom/android/server/wifi/SupplicantStateTracker;

    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStateTracker;->stop()V

    .line 1979
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiScoreCard;->noteWifiDisabled(Lcom/android/server/wifi/ExtendedWifiInfo;)V

    .line 1982
    new-instance v0, Lcom/android/server/wifi/util/StateMachineObituary;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/util/StateMachineObituary;-><init>(Lcom/android/wifi/x/com/android/internal/util/StateMachine;)V

    iput-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mObituary:Lcom/android/server/wifi/util/StateMachineObituary;

    .line 1987
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->quitNow()V

    .line 1989
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mOnNetworkUpdateListener:Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiConfigManager;->removeOnNetworkUpdateListener(Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;)V

    .line 1990
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mOnCarrierOffloadDisabledListener:Lcom/android/server/wifi/ClientModeImpl$OnCarrierOffloadDisabledListener;

    .line 1991
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->removeOnCarrierOffloadDisabledListener(Lcom/android/server/wifi/WifiCarrierInfoManager$OnCarrierOffloadDisabledListener;)V

    .line 1992
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVcnPolicyChangeListener:Lcom/android/server/wifi/ClientModeImpl$WifiVcnNetworkPolicyChangeListener;

    if-eqz v0, :cond_3d

    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_3d

    .line 1993
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVcnManager:Landroid/net/vcn/VcnManager;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl;->mVcnPolicyChangeListener:Lcom/android/server/wifi/ClientModeImpl$WifiVcnNetworkPolicyChangeListener;

    invoke-virtual {v0, v1}, Landroid/net/vcn/VcnManager;->removeVcnNetworkPolicyChangeListener(Landroid/net/vcn/VcnManager$VcnNetworkPolicyChangeListener;)V

    const/4 v0, 0x0

    .line 1994
    iput-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mVcnPolicyChangeListener:Lcom/android/server/wifi/ClientModeImpl$WifiVcnNetworkPolicyChangeListener;

    :cond_3d
    return-void
.end method

.method public syncGetDhcpResultsParcelable()Lcom/android/wifi/x/android/net/DhcpResultsParcelable;
    .registers 2

    .line 1961
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mDhcpResultsParcelableLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1962
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mDhcpResultsParcelable:Lcom/android/wifi/x/android/net/DhcpResultsParcelable;

    monitor-exit v0

    return-object p0

    :catchall_7
    move-exception p0

    .line 1963
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public syncQueryPasspointIcon(JLjava/lang/String;)Z
    .registers 6

    .line 2040
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v1, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/ClientModeImpl;JLjava/lang/String;)V

    .line 2041
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const-string p1, "WifiClientModeImpl#syncQueryPasspointIcon"

    .line 2040
    invoke-virtual {v0, v1, p0, p1}, Lcom/android/server/wifi/WifiThreadRunner;->call(Ljava/util/function/Supplier;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public syncStartSubscriptionProvisioning(ILandroid/net/wifi/hotspot2/OsuProvider;Landroid/net/wifi/hotspot2/IProvisioningCallback;)Z
    .registers 6

    .line 2181
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v1, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/ClientModeImpl;ILandroid/net/wifi/hotspot2/OsuProvider;Landroid/net/wifi/hotspot2/IProvisioningCallback;)V

    .line 2183
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const-string p1, "WifiClientModeImpl#syncStartSubscriptionProvisioning"

    .line 2181
    invoke-virtual {v0, v1, p0, p1}, Lcom/android/server/wifi/WifiThreadRunner;->call(Ljava/util/function/Supplier;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public updateCapabilities()V
    .registers 2

    .line 5732
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedWifiConfigurationInternal()Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->updateCapabilities(Landroid/net/wifi/WifiConfiguration;)V

    return-void
.end method

.method updateWifiConfigOnStartConnection(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V
    .registers 8

    .line 8646
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ClientModeImpl;->setTargetBssid(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Z

    .line 8649
    invoke-static {p1}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object p2

    .line 8650
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl;->mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

    invoke-virtual {v0}, Lcom/android/server/wifi/ScanRequestProxy;->getScanResults()Ljava/util/List;

    move-result-object v0

    .line 8651
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/ScanResult;

    .line 8652
    iget-object v3, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    iget-object v4, v2, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-static {v4}, Landroid/net/wifi/util/ScanResultUtil;->createQuotedSsid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2c

    goto :goto_11

    .line 8655
    :cond_2c
    invoke-static {v2}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromScanResult(Landroid/net/wifi/ScanResult;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object v3

    .line 8656
    invoke-virtual {p2, v3}, Lcom/android/server/wifi/ScanResultMatchInfo;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_37

    goto :goto_11

    .line 8659
    :cond_37
    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/ClientModeImpl;->updateWifiConfigFromMatchingScanResult(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/ScanResult;)V

    goto :goto_11

    .line 8662
    :cond_3b
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/ClientModeImpl;->selectCandidateSecurityParamsIfNecessary(Landroid/net/wifi/WifiConfiguration;Ljava/util/List;)V

    .line 8664
    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {p2}, Lcom/android/server/wifi/WifiGlobals;->isConnectedMacRandomizationEnabled()Z

    move-result p2

    if-eqz p2, :cond_68

    .line 8665
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->isMacRandomizationForceDisabledOnSsid(Landroid/net/wifi/WifiConfiguration;)Z

    move-result p2

    .line 8666
    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    if-eqz v0, :cond_55

    if-eqz p2, :cond_51

    goto :goto_55

    .line 8670
    :cond_51
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->configureRandomizedMacAddress(Landroid/net/wifi/WifiConfiguration;)V

    goto :goto_58

    .line 8668
    :cond_55
    :goto_55
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->setCurrentMacToFactoryMac(Landroid/net/wifi/WifiConfiguration;)V

    :goto_58
    if-eqz p2, :cond_68

    .line 8672
    iget p2, p1, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    if-eqz p2, :cond_68

    const/4 p2, 0x0

    .line 8676
    iput p2, p1, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    .line 8677
    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    const/16 v0, 0x3e8

    invoke-virtual {p2, p1, v0}, Lcom/android/server/wifi/WifiConfigManager;->addOrUpdateNetwork(Landroid/net/wifi/WifiConfiguration;I)Lcom/android/server/wifi/NetworkUpdateResult;

    .line 8681
    :cond_68
    iget-object p2, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz p2, :cond_95

    .line 8682
    invoke-virtual {p2}, Landroid/net/wifi/WifiEnterpriseConfig;->isAuthenticationSimBased()Z

    move-result p2

    if-eqz p2, :cond_95

    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 8684
    invoke-virtual {p2, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getBestMatchSubscriptionId(Landroid/net/wifi/WifiConfiguration;)I

    move-result v0

    .line 8683
    invoke-virtual {p2, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isImsiEncryptionInfoAvailable(I)Z

    move-result p2

    if-eqz p2, :cond_95

    iget-object p2, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 8685
    invoke-virtual {p2}, Landroid/net/wifi/WifiEnterpriseConfig;->getAnonymousIdentity()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_95

    .line 8686
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 8687
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getAnonymousIdentityWith3GppRealm(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;

    move-result-object p0

    .line 8689
    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {p1, p0}, Landroid/net/wifi/WifiEnterpriseConfig;->setAnonymousIdentity(Ljava/lang/String;)V

    :cond_95
    return-void
.end method
