.class public Lcom/android/server/wifi/WifiInjector;
.super Ljava/lang/Object;
.source "WifiInjector.java"


# static fields
.field private static final OEM_NETWORK_CAPABILITIES_FILTER:Landroid/net/NetworkCapabilities;

.field public static final REGULAR_NETWORK_CAPABILITIES_FILTER:Landroid/net/NetworkCapabilities;

.field private static final RESTRICTED_NETWORK_CAPABILITIES_FILTER:Landroid/net/NetworkCapabilities;

.field static sWifiInjector:Lcom/android/server/wifi/WifiInjector;


# instance fields
.field private final mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

.field private final mAdaptiveConnectivityEnabledSettingObserver:Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;

.field private final mAfcClient:Lcom/android/server/wifi/AfcClient;

.field private final mAfcLocationUtil:Lcom/android/server/wifi/AfcLocationUtil;

.field private final mAfcManager:Lcom/android/server/wifi/AfcManager;

.field private final mAlarmManager:Landroid/app/AlarmManager;

.field private final mApplicationQosPolicyRequestHandler:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;

.field private final mBackupManagerProxy:Lcom/android/server/wifi/BackupManagerProxy;

.field private final mBackupRestoreController:Lcom/android/server/wifi/BackupRestoreController;

.field private final mBatteryStats:Landroid/os/BatteryStatsManager;

.field private final mBroadcastQueue:Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;

.field private final mBuildProperties:Lcom/android/server/wifi/BuildProperties;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mCmiMonitor:Lcom/android/server/wifi/ClientModeImplMonitor;

.field private final mCoexManager:Lcom/android/server/wifi/coex/CoexManager;

.field private final mConnectHelper:Lcom/android/server/wifi/ConnectHelper;

.field private final mConnectedScorerHelper:Lcom/android/server/wifi/ConnectedScorerHelper;

.field private final mConnectionFailureNotificationBuilder:Lcom/android/server/wifi/ConnectionFailureNotificationBuilder;

.field private final mConnectionFailureNotifier:Lcom/android/server/wifi/ConnectionFailureNotifier;

.field private final mConnectivityLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

.field private final mContext:Landroid/net/wifi/WifiContext;

.field private final mContextWithAttributionTag:Landroid/net/wifi/WifiContext;

.field private final mCountryCode:Lcom/android/server/wifi/WifiCountryCode;

.field private final mDefaultClientModeManager:Lcom/android/server/wifi/DefaultClientModeManager;

.field private final mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

.field private final mDppManager:Lcom/android/server/wifi/DppManager;

.field private final mDppMetrics:Lcom/android/server/wifi/DppMetrics;

.field private final mExternalPnoScanRequestManager:Lcom/android/server/wifi/ExternalPnoScanRequestManager;

.field private final mExternalScoreUpdateObserverProxy:Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;

.field private final mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

.field private final mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private final mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

.field private final mHasActiveModem:Z

.field private final mHostapdHal:Lcom/android/server/wifi/HostapdHal;

.field private final mInterfaceConflictManager:Lcom/android/server/wifi/InterfaceConflictManager;

.field private mIpMemoryStore:Lcom/android/wifi/x/android/net/IpMemoryStore;

.field private final mKeyStore:Ljava/security/KeyStore;

.field private final mLastCallerInfoManager:Lcom/android/server/wifi/util/LastCallerInfoManager;

.field private final mLockManager:Lcom/android/server/wifi/WifiLockManager;

.field private final mLruConnectionTracker:Lcom/android/server/wifi/util/LruConnectionTracker;

.field private final mMacAddressUtil:Lcom/android/server/wifi/MacAddressUtil;

.field private final mMainlineSupplicant:Lcom/android/server/wifi/MainlineSupplicantAidlManager;

.field private final mMakeBeforeBreakManager:Lcom/android/server/wifi/MakeBeforeBreakManager;

.field private final mMboOceController:Lcom/android/server/wifi/MboOceController;

.field private mMockWifiModem:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

.field private final mMultiInternetManager:Lcom/android/server/wifi/MultiInternetManager;

.field private final mMultiInternetWifiNetworkFactory:Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;

.field private mNetdWrapper:Lcom/android/server/wifi/util/NetdWrapper;

.field private final mNetworkPreEvaluationManager:Lcom/android/server/wifi/NetworkPreEvaluationManager;

.field private final mNetworkSuggestionNominator:Lcom/android/server/wifi/NetworkSuggestionNominator;

.field private final mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

.field private final mNominateHelper:Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;

.field private final mOemWifiNetworkFactory:Lcom/android/server/wifi/OemWifiNetworkFactory;

.field private final mOpenNetworkNotifier:Lcom/android/server/wifi/OpenNetworkNotifier;

.field private final mPairingConfigManager:Lcom/android/server/wifi/aware/PairingConfigManager;

.field private final mPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

.field private final mPasspointProvisionerHandlerThread:Landroid/os/HandlerThread;

.field private final mPropertyService:Lcom/android/server/wifi/PropertyService;

.field private final mRestrictedWifiNetworkFactory:Lcom/android/server/wifi/RestrictedWifiNetworkFactory;

.field private mRttServiceImpl:Lcom/android/server/wifi/rtt/RttServiceImpl;

.field private final mSarManager:Lcom/android/server/wifi/SarManager;

.field private final mSavedNetworkNominator:Lcom/android/server/wifi/SavedNetworkNominator;

.field private final mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

.field private final mScoringParams:Lcom/android/server/wifi/ScoringParams;

.field private final mSelfRecovery:Lcom/android/server/wifi/SelfRecovery;

.field private final mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

.field private final mSettingsMigrationDataHolder:Lcom/android/server/wifi/util/SettingsMigrationDataHolder;

.field private final mSettingsStore:Lcom/android/server/wifi/WifiSettingsStore;

.field private final mSimRequiredNotifier:Lcom/android/server/wifi/SimRequiredNotifier;

.field private final mSoftApBackupRestore:Lcom/android/server/wifi/SoftApBackupRestore;

.field private final mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

.field private final mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

.field private final mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

.field private final mThroughputPredictor:Lcom/android/server/wifi/ThroughputPredictor;

.field private final mThroughputScorer:Lcom/android/server/wifi/ThroughputScorer;

.field private final mTwtManager:Lcom/android/server/wifi/TwtManager;

.field private final mUntrustedWifiNetworkFactory:Lcom/android/server/wifi/UntrustedWifiNetworkFactory;

.field private final mUserManager:Landroid/os/UserManager;

.field private mVerboseLoggingEnabled:Z

.field private final mWakeupController:Lcom/android/server/wifi/WakeupController;

.field private final mWifiApConfigStore:Lcom/android/server/wifi/WifiApConfigStore;

.field private final mWifiBackupRestore:Lcom/android/server/wifi/WifiBackupRestore;

.field private final mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

.field private final mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

.field private final mWifiChannelUtilizationScan:Lcom/android/server/wifi/WifiChannelUtilization;

.field private final mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

.field private final mWifiConfigStore:Lcom/android/server/wifi/WifiConfigStore;

.field private final mWifiConnectivityHelper:Lcom/android/server/wifi/WifiConnectivityHelper;

.field private final mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

.field private final mWifiDataStall:Lcom/android/server/wifi/WifiDataStall;

.field private final mWifiDeviceStateChangeManager:Lcom/android/server/wifi/WifiDeviceStateChangeManager;

.field private final mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

.field private final mWifiDiagnosticsHandlerThread:Landroid/os/HandlerThread;

.field private final mWifiDialogManager:Lcom/android/server/wifi/WifiDialogManager;

.field private final mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

.field private final mWifiHandler:Lcom/android/server/wifi/RunnerHandler;

.field private final mWifiHandlerLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

.field private final mWifiHandlerThread:Landroid/os/HandlerThread;

.field private final mWifiHealthMonitor:Lcom/android/server/wifi/WifiHealthMonitor;

.field private final mWifiKeyStore:Lcom/android/server/wifi/WifiKeyStore;

.field private final mWifiLastResortWatchdog:Lcom/android/server/wifi/WifiLastResortWatchdog;

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

.field private final mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

.field private final mWifiMulticastLockManager:Lcom/android/server/wifi/WifiMulticastLockManager;

.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;

.field private final mWifiNetworkFactory:Lcom/android/server/wifi/WifiNetworkFactory;

.field private final mWifiNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

.field private final mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

.field private final mWifiNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

.field private final mWifiP2pConnection:Lcom/android/server/wifi/WifiP2pConnection;

.field private final mWifiP2pMetrics:Lcom/android/server/wifi/p2p/WifiP2pMetrics;

.field private final mWifiP2pMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

.field private final mWifiP2pNative:Lcom/android/server/wifi/p2p/WifiP2pNative;

.field private final mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

.field private final mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

.field private final mWifiPseudonymManager:Lcom/android/server/wifi/WifiPseudonymManager;

.field private final mWifiPulledAtomLogger:Lcom/android/server/wifi/WifiPulledAtomLogger;

.field private final mWifiRoamingModeManager:Lcom/android/server/wifi/b2b/WifiRoamingModeManager;

.field private final mWifiScanAlwaysAvailableSettingsCompatibility:Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;

.field private mWifiScanner:Landroid/net/wifi/WifiScanner;

.field private final mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

.field private final mWifiSettingsBackupRestore:Lcom/android/server/wifi/WifiSettingsBackupRestore;

.field private final mWifiStateTracker:Lcom/android/server/wifi/WifiStateTracker;

.field private final mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

.field private final mWifiTrafficPoller:Lcom/android/server/wifi/WifiTrafficPoller;

.field private mWifiUsabilityClassifierFactory:Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityClassifierFactory;

.field private final mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

.field private final mWifiVoipDetector:Lcom/android/server/wifi/WifiVoipDetector;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 140
    invoke-static {}, Lcom/android/server/wifi/WifiInjector;->makeBaseNetworkCapatibilitiesFilterBuilder()Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0xd

    .line 141
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    .line 142
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/WifiInjector;->REGULAR_NETWORK_CAPABILITIES_FILTER:Landroid/net/NetworkCapabilities;

    .line 156
    invoke-static {}, Lcom/android/server/wifi/WifiInjector;->makeOemNetworkCapatibilitiesFilter()Landroid/net/NetworkCapabilities;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/WifiInjector;->OEM_NETWORK_CAPABILITIES_FILTER:Landroid/net/NetworkCapabilities;

    .line 159
    invoke-static {}, Lcom/android/server/wifi/WifiInjector;->makeBaseNetworkCapatibilitiesFilterBuilder()Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    .line 160
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->removeCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    .line 161
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/WifiInjector;->RESTRICTED_NETWORK_CAPABILITIES_FILTER:Landroid/net/NetworkCapabilities;

    const/4 v0, 0x0

    .line 164
    sput-object v0, Lcom/android/server/wifi/WifiInjector;->sWifiInjector:Lcom/android/server/wifi/WifiInjector;

    return-void
.end method

.method public constructor <init>(Landroid/net/wifi/WifiContext;)V
    .registers 69

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    .line 296
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 168
    new-instance v3, Lcom/android/server/wifi/FrameworkFacade;

    invoke-direct {v3}, Lcom/android/server/wifi/FrameworkFacade;-><init>()V

    iput-object v3, v1, Lcom/android/server/wifi/WifiInjector;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    .line 177
    new-instance v0, Lcom/android/server/wifi/BackupManagerProxy;

    invoke-direct {v0}, Lcom/android/server/wifi/BackupManagerProxy;-><init>()V

    iput-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mBackupManagerProxy:Lcom/android/server/wifi/BackupManagerProxy;

    .line 193
    new-instance v5, Lcom/android/server/wifi/Clock;

    invoke-direct {v5}, Lcom/android/server/wifi/Clock;-><init>()V

    iput-object v5, v1, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    .line 197
    new-instance v15, Lcom/android/server/wifi/SystemPropertyService;

    invoke-direct {v15}, Lcom/android/server/wifi/SystemPropertyService;-><init>()V

    iput-object v15, v1, Lcom/android/server/wifi/WifiInjector;->mPropertyService:Lcom/android/server/wifi/PropertyService;

    .line 198
    new-instance v0, Lcom/android/server/wifi/SystemBuildProperties;

    invoke-direct {v0}, Lcom/android/server/wifi/SystemBuildProperties;-><init>()V

    iput-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mBuildProperties:Lcom/android/server/wifi/BuildProperties;

    .line 239
    new-instance v4, Lcom/android/server/wifi/MacAddressUtil;

    new-instance v6, Lcom/android/server/wifi/util/KeystoreWrapper;

    invoke-direct {v6}, Lcom/android/server/wifi/util/KeystoreWrapper;-><init>()V

    invoke-direct {v4, v6}, Lcom/android/server/wifi/MacAddressUtil;-><init>(Lcom/android/server/wifi/util/KeystoreWrapper;)V

    iput-object v4, v1, Lcom/android/server/wifi/WifiInjector;->mMacAddressUtil:Lcom/android/server/wifi/MacAddressUtil;

    .line 272
    new-instance v4, Lcom/android/server/wifi/ClientModeImplMonitor;

    invoke-direct {v4}, Lcom/android/server/wifi/ClientModeImplMonitor;-><init>()V

    iput-object v4, v1, Lcom/android/server/wifi/WifiInjector;->mCmiMonitor:Lcom/android/server/wifi/ClientModeImplMonitor;

    if-eqz v2, :cond_a2f

    .line 302
    sget-object v4, Lcom/android/server/wifi/WifiInjector;->sWifiInjector:Lcom/android/server/wifi/WifiInjector;

    if-nez v4, :cond_a28

    .line 307
    sput-object v1, Lcom/android/server/wifi/WifiInjector;->sWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 308
    new-instance v4, Lcom/android/server/wifi/util/LastCallerInfoManager;

    invoke-direct {v4}, Lcom/android/server/wifi/util/LastCallerInfoManager;-><init>()V

    iput-object v4, v1, Lcom/android/server/wifi/WifiInjector;->mLastCallerInfoManager:Lcom/android/server/wifi/util/LastCallerInfoManager;

    .line 309
    iput-object v2, v1, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    .line 310
    const-class v4, Landroid/app/AlarmManager;

    invoke-virtual {v2, v4}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/AlarmManager;

    iput-object v4, v1, Lcom/android/server/wifi/WifiInjector;->mAlarmManager:Landroid/app/AlarmManager;

    .line 313
    new-instance v4, Landroid/os/HandlerThread;

    const-string v6, "WifiHandlerThread"

    invoke-direct {v4, v6}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v4, v1, Lcom/android/server/wifi/WifiInjector;->mWifiHandlerThread:Landroid/os/HandlerThread;

    .line 314
    invoke-virtual {v4}, Landroid/os/HandlerThread;->start()V

    .line 315
    invoke-virtual {v4}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v6

    .line 316
    new-instance v4, Lcom/android/wifi/x/android/util/LocalLog;

    const/16 v7, 0x400

    invoke-direct {v4, v7}, Lcom/android/wifi/x/android/util/LocalLog;-><init>(I)V

    iput-object v4, v1, Lcom/android/server/wifi/WifiInjector;->mWifiHandlerLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    .line 317
    new-instance v7, Lcom/android/server/wifi/aware/WifiAwareMetrics;

    invoke-direct {v7, v5, v2}, Lcom/android/server/wifi/aware/WifiAwareMetrics;-><init>(Lcom/android/server/wifi/Clock;Landroid/content/Context;)V

    .line 318
    new-instance v8, Lcom/android/server/wifi/rtt/RttMetrics;

    invoke-direct {v8, v5}, Lcom/android/server/wifi/rtt/RttMetrics;-><init>(Lcom/android/server/wifi/Clock;)V

    .line 319
    new-instance v11, Lcom/android/server/wifi/DppMetrics;

    invoke-direct {v11}, Lcom/android/server/wifi/DppMetrics;-><init>()V

    iput-object v11, v1, Lcom/android/server/wifi/WifiInjector;->mDppMetrics:Lcom/android/server/wifi/DppMetrics;

    .line 320
    new-instance v12, Lcom/android/server/wifi/WifiMonitor;

    invoke-direct {v12}, Lcom/android/server/wifi/WifiMonitor;-><init>()V

    iput-object v12, v1, Lcom/android/server/wifi/WifiInjector;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    .line 321
    const-class v9, Landroid/os/BatteryStatsManager;

    invoke-virtual {v2, v9}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/os/BatteryStatsManager;

    iput-object v9, v1, Lcom/android/server/wifi/WifiInjector;->mBatteryStats:Landroid/os/BatteryStatsManager;

    .line 322
    new-instance v10, Lcom/android/server/wifi/p2p/WifiP2pMetrics;

    invoke-direct {v10, v5, v2}, Lcom/android/server/wifi/p2p/WifiP2pMetrics;-><init>(Lcom/android/server/wifi/Clock;Landroid/content/Context;)V

    iput-object v10, v1, Lcom/android/server/wifi/WifiInjector;->mWifiP2pMetrics:Lcom/android/server/wifi/p2p/WifiP2pMetrics;

    .line 323
    new-instance v13, Lcom/android/server/wifi/RunnerHandler;

    invoke-virtual {v2}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v14

    move-object/from16 v16, v0

    const v0, 0x7f050021

    invoke-virtual {v14, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    invoke-direct {v13, v6, v0, v4}, Lcom/android/server/wifi/RunnerHandler;-><init>(Landroid/os/Looper;ILcom/android/wifi/x/android/util/LocalLog;)V

    iput-object v13, v1, Lcom/android/server/wifi/WifiInjector;->mWifiHandler:Lcom/android/server/wifi/RunnerHandler;

    .line 326
    new-instance v0, Lcom/android/server/wifi/WifiThreadRunner;

    invoke-direct {v0, v13}, Lcom/android/server/wifi/WifiThreadRunner;-><init>(Landroid/os/Handler;)V

    iput-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    move-object v4, v13

    .line 327
    new-instance v13, Lcom/android/server/wifi/WifiDeviceStateChangeManager;

    invoke-direct {v13, v2, v0, v1}, Lcom/android/server/wifi/WifiDeviceStateChangeManager;-><init>(Landroid/content/Context;Lcom/android/server/wifi/WifiThreadRunner;Lcom/android/server/wifi/WifiInjector;)V

    iput-object v13, v1, Lcom/android/server/wifi/WifiInjector;->mWifiDeviceStateChangeManager:Lcom/android/server/wifi/WifiDeviceStateChangeManager;

    .line 329
    new-instance v14, Lcom/android/server/wifi/WifiGlobals;

    invoke-direct {v14, v2}, Lcom/android/server/wifi/WifiGlobals;-><init>(Landroid/net/wifi/WifiContext;)V

    iput-object v14, v1, Lcom/android/server/wifi/WifiInjector;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    move-object/from16 v17, v3

    .line 330
    new-instance v3, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityClassifierFactory;

    move-object/from16 v18, v4

    new-instance v4, Lcom/android/server/wifi/ml_connected_scorer/RandomForestModule;

    invoke-direct {v4}, Lcom/android/server/wifi/ml_connected_scorer/RandomForestModule;-><init>()V

    invoke-direct {v3, v2, v4}, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityClassifierFactory;-><init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/ml_connected_scorer/RandomForestModule;)V

    iput-object v3, v1, Lcom/android/server/wifi/WifiInjector;->mWifiUsabilityClassifierFactory:Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityClassifierFactory;

    .line 332
    new-instance v3, Lcom/android/server/wifi/WifiMetrics;

    new-instance v4, Lcom/android/server/wifi/WifiPowerMetrics;

    invoke-direct {v4, v9}, Lcom/android/server/wifi/WifiPowerMetrics;-><init>(Landroid/os/BatteryStatsManager;)V

    move-object/from16 v19, v3

    move-object v3, v2

    move-object/from16 v2, v19

    move-object/from16 v19, v15

    move-object/from16 v31, v18

    move-object v15, v9

    move-object v9, v4

    move-object/from16 v4, v17

    invoke-direct/range {v2 .. v14}, Lcom/android/server/wifi/WifiMetrics;-><init>(Landroid/content/Context;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/Clock;Landroid/os/Looper;Lcom/android/server/wifi/aware/WifiAwareMetrics;Lcom/android/server/wifi/rtt/RttMetrics;Lcom/android/server/wifi/WifiPowerMetrics;Lcom/android/server/wifi/p2p/WifiP2pMetrics;Lcom/android/server/wifi/DppMetrics;Lcom/android/server/wifi/WifiMonitor;Lcom/android/server/wifi/WifiDeviceStateChangeManager;Lcom/android/server/wifi/WifiGlobals;)V

    move-object v9, v2

    move-object v2, v3

    move-object v3, v4

    move-object v8, v5

    move-object/from16 v17, v6

    iput-object v9, v1, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 336
    new-instance v4, Landroid/os/HandlerThread;

    const-string v5, "WifiDiagnostics"

    invoke-direct {v4, v5}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v4, v1, Lcom/android/server/wifi/WifiInjector;->mWifiDiagnosticsHandlerThread:Landroid/os/HandlerThread;

    .line 337
    invoke-virtual {v4}, Landroid/os/HandlerThread;->start()V

    .line 340
    new-instance v4, Lcom/android/server/wifi/WifiNotificationManager;

    invoke-direct {v4, v2}, Lcom/android/server/wifi/WifiNotificationManager;-><init>(Landroid/content/Context;)V

    iput-object v4, v1, Lcom/android/server/wifi/WifiInjector;->mWifiNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    .line 341
    new-instance v4, Lcom/android/server/wifi/ScoringParams;

    invoke-direct {v4, v2}, Lcom/android/server/wifi/ScoringParams;-><init>(Landroid/content/Context;)V

    iput-object v4, v1, Lcom/android/server/wifi/WifiInjector;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    .line 342
    new-instance v4, Lcom/android/server/wifi/WifiChannelUtilization;

    invoke-direct {v4, v8, v2}, Lcom/android/server/wifi/WifiChannelUtilization;-><init>(Lcom/android/server/wifi/Clock;Landroid/content/Context;)V

    iput-object v4, v1, Lcom/android/server/wifi/WifiInjector;->mWifiChannelUtilizationScan:Lcom/android/server/wifi/WifiChannelUtilization;

    .line 343
    new-instance v4, Lcom/android/server/wifi/util/SettingsMigrationDataHolder;

    invoke-direct {v4, v2}, Lcom/android/server/wifi/util/SettingsMigrationDataHolder;-><init>(Landroid/content/Context;)V

    iput-object v4, v1, Lcom/android/server/wifi/WifiInjector;->mSettingsMigrationDataHolder:Lcom/android/server/wifi/util/SettingsMigrationDataHolder;

    .line 344
    new-instance v5, Lcom/android/server/wifi/ConnectionFailureNotificationBuilder;

    invoke-direct {v5, v2, v3}, Lcom/android/server/wifi/ConnectionFailureNotificationBuilder;-><init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/FrameworkFacade;)V

    iput-object v5, v1, Lcom/android/server/wifi/WifiInjector;->mConnectionFailureNotificationBuilder:Lcom/android/server/wifi/ConnectionFailureNotificationBuilder;

    .line 347
    new-instance v5, Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    invoke-direct {v5, v2}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;-><init>(Landroid/content/Context;)V

    iput-object v5, v1, Lcom/android/server/wifi/WifiInjector;->mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    .line 348
    const-class v6, Landroid/os/UserManager;

    invoke-virtual {v2, v6}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/os/UserManager;

    iput-object v6, v1, Lcom/android/server/wifi/WifiInjector;->mUserManager:Landroid/os/UserManager;

    .line 349
    new-instance v7, Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-direct {v7, v5, v2, v6, v1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;-><init>(Lcom/android/server/wifi/util/WifiPermissionsWrapper;Landroid/content/Context;Landroid/os/UserManager;Lcom/android/server/wifi/WifiInjector;)V

    iput-object v7, v1, Lcom/android/server/wifi/WifiInjector;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 351
    new-instance v5, Lcom/android/server/wifi/WifiBackupRestore;

    invoke-direct {v5, v7}, Lcom/android/server/wifi/WifiBackupRestore;-><init>(Lcom/android/server/wifi/util/WifiPermissionsUtil;)V

    iput-object v5, v1, Lcom/android/server/wifi/WifiInjector;->mWifiBackupRestore:Lcom/android/server/wifi/WifiBackupRestore;

    .line 352
    new-instance v5, Lcom/android/server/wifi/SoftApBackupRestore;

    invoke-direct {v5, v2, v4}, Lcom/android/server/wifi/SoftApBackupRestore;-><init>(Landroid/content/Context;Lcom/android/server/wifi/util/SettingsMigrationDataHolder;)V

    iput-object v5, v1, Lcom/android/server/wifi/WifiInjector;->mSoftApBackupRestore:Lcom/android/server/wifi/SoftApBackupRestore;

    .line 353
    new-instance v4, Lcom/android/server/wifi/WifiStateTracker;

    invoke-direct {v4, v15}, Lcom/android/server/wifi/WifiStateTracker;-><init>(Landroid/os/BatteryStatsManager;)V

    iput-object v4, v1, Lcom/android/server/wifi/WifiInjector;->mWifiStateTracker:Lcom/android/server/wifi/WifiStateTracker;

    .line 354
    new-instance v6, Lcom/android/server/wifi/WifiDialogManager;

    invoke-direct {v6, v2, v0, v3, v1}, Lcom/android/server/wifi/WifiDialogManager;-><init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiThreadRunner;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/WifiInjector;)V

    iput-object v6, v1, Lcom/android/server/wifi/WifiInjector;->mWifiDialogManager:Lcom/android/server/wifi/WifiDialogManager;

    .line 356
    new-instance v10, Lcom/android/server/wifi/SsidTranslator;

    move-object/from16 v11, v31

    invoke-direct {v10, v2, v11}, Lcom/android/server/wifi/SsidTranslator;-><init>(Landroid/net/wifi/WifiContext;Landroid/os/Handler;)V

    iput-object v10, v1, Lcom/android/server/wifi/WifiInjector;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    .line 357
    new-instance v4, Landroid/os/HandlerThread;

    const-string v5, "PasspointProvisionerHandlerThread"

    invoke-direct {v4, v5}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v4, v1, Lcom/android/server/wifi/WifiInjector;->mPasspointProvisionerHandlerThread:Landroid/os/HandlerThread;

    .line 359
    invoke-virtual {v4}, Landroid/os/HandlerThread;->start()V

    .line 360
    new-instance v4, Lcom/android/server/wifi/DeviceConfigFacade;

    invoke-direct {v4, v2, v11, v9}, Lcom/android/server/wifi/DeviceConfigFacade;-><init>(Landroid/content/Context;Landroid/os/Handler;Lcom/android/server/wifi/WifiMetrics;)V

    iput-object v4, v1, Lcom/android/server/wifi/WifiInjector;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 361
    invoke-virtual {v4}, Lcom/android/server/wifi/DeviceConfigFacade;->getFeatureFlags()Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    move-result-object v4

    iput-object v4, v1, Lcom/android/server/wifi/WifiInjector;->mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    .line 362
    new-instance v4, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;

    invoke-direct {v4, v11, v9, v3, v2}, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;-><init>(Landroid/os/Handler;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/FrameworkFacade;Landroid/content/Context;)V

    iput-object v4, v1, Lcom/android/server/wifi/WifiInjector;->mAdaptiveConnectivityEnabledSettingObserver:Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;

    .line 366
    new-instance v4, Lcom/android/server/wifi/HalDeviceManager;

    invoke-direct {v4, v2, v8, v1, v11}, Lcom/android/server/wifi/HalDeviceManager;-><init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiInjector;Landroid/os/Handler;)V

    iput-object v4, v1, Lcom/android/server/wifi/WifiInjector;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    .line 367
    new-instance v5, Lcom/android/server/wifi/MainlineSupplicantAidlManager;

    invoke-direct {v5, v1}, Lcom/android/server/wifi/MainlineSupplicantAidlManager;-><init>(Lcom/android/server/wifi/WifiInjector;)V

    iput-object v5, v1, Lcom/android/server/wifi/WifiInjector;->mMainlineSupplicant:Lcom/android/server/wifi/MainlineSupplicantAidlManager;

    move-object v5, v0

    .line 368
    new-instance v0, Lcom/android/server/wifi/InterfaceConflictManager;

    new-instance v7, Lcom/android/wifi/x/android/util/LocalLog;

    .line 370
    const-class v13, Landroid/app/ActivityManager;

    invoke-virtual {v2, v13}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/app/ActivityManager;

    invoke-virtual {v13}, Landroid/app/ActivityManager;->isLowRamDevice()Z

    move-result v13

    const/16 v15, 0x100

    const/16 v18, 0x80

    if-eqz v13, :cond_1a7

    move/from16 v13, v18

    goto :goto_1a8

    :cond_1a7
    move v13, v15

    :goto_1a8
    invoke-direct {v7, v13}, Lcom/android/wifi/x/android/util/LocalLog;-><init>(I)V

    invoke-direct/range {v0 .. v7}, Lcom/android/server/wifi/InterfaceConflictManager;-><init>(Lcom/android/server/wifi/WifiInjector;Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/HalDeviceManager;Lcom/android/server/wifi/WifiThreadRunner;Lcom/android/server/wifi/WifiDialogManager;Lcom/android/wifi/x/android/util/LocalLog;)V

    move-object v6, v1

    move-object v7, v3

    move-object v2, v4

    iput-object v0, v6, Lcom/android/server/wifi/WifiInjector;->mInterfaceConflictManager:Lcom/android/server/wifi/InterfaceConflictManager;

    .line 371
    new-instance v0, Lcom/android/server/wifi/WifiVendorHal;

    move-object/from16 v1, p1

    move-object v5, v10

    move-object v3, v11

    move-object v4, v14

    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/WifiVendorHal;-><init>(Landroid/content/Context;Lcom/android/server/wifi/HalDeviceManager;Landroid/os/Handler;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/SsidTranslator;)V

    move-object v10, v0

    move-object v13, v2

    move-object v4, v3

    iput-object v10, v6, Lcom/android/server/wifi/WifiInjector;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    .line 373
    new-instance v0, Lcom/android/server/wifi/SupplicantStaIfaceHal;

    move-object v1, v8

    move-object v8, v5

    move-object v5, v1

    move-object v1, v9

    move-object v9, v6

    move-object v6, v1

    move-object/from16 v1, p1

    move-object v3, v7

    move-object v2, v12

    move-object v7, v14

    invoke-direct/range {v0 .. v9}, Lcom/android/server/wifi/SupplicantStaIfaceHal;-><init>(Landroid/content/Context;Lcom/android/server/wifi/WifiMonitor;Lcom/android/server/wifi/FrameworkFacade;Landroid/os/Handler;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/SsidTranslator;Lcom/android/server/wifi/WifiInjector;)V

    move-object v11, v0

    move-object v12, v1

    move-object v8, v4

    move-object v1, v9

    move-object v7, v2

    move-object v9, v6

    iput-object v11, v1, Lcom/android/server/wifi/WifiInjector;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    .line 376
    new-instance v0, Lcom/android/server/wifi/HostapdHal;

    invoke-direct {v0, v12, v8}, Lcom/android/server/wifi/HostapdHal;-><init>(Landroid/net/wifi/WifiContext;Landroid/os/Handler;)V

    iput-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mHostapdHal:Lcom/android/server/wifi/HostapdHal;

    .line 377
    new-instance v1, Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    invoke-direct {v1, v8, v9}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;-><init>(Landroid/os/Handler;Lcom/android/server/wifi/WifiMetrics;)V

    .line 378
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    .line 380
    new-instance v4, Lcom/android/server/wifi/nl80211/Nl80211Native;

    new-instance v2, Lcom/android/server/wifi/nl80211/Nl80211Utils;

    invoke-direct {v2, v1}, Lcom/android/server/wifi/nl80211/Nl80211Utils;-><init>(Lcom/android/server/wifi/nl80211/Nl80211Proxy;)V

    .line 383
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/wifi/WifiInjector;->makeNetdWrapper()Lcom/android/server/wifi/util/NetdWrapper;

    move-result-object v3

    const-string v5, "wifinl80211"

    .line 384
    invoke-virtual {v12, v5}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/wifi/nl80211/WifiNl80211Manager;

    const/4 v6, 0x1

    move-object/from16 v20, v0

    move-object v0, v4

    move-object v4, v5

    move-object/from16 v5, p0

    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/nl80211/Nl80211Native;-><init>(Lcom/android/server/wifi/nl80211/Nl80211Proxy;Lcom/android/server/wifi/nl80211/Nl80211Utils;Lcom/android/server/wifi/util/NetdWrapper;Landroid/net/wifi/nl80211/WifiNl80211Manager;Lcom/android/server/wifi/WifiInjector;Z)V

    move-object v1, v5

    iput-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    .line 387
    new-instance v2, Lcom/android/server/wifi/WifiNative;

    move-object v3, v9

    new-instance v9, Ljava/util/Random;

    invoke-direct {v9}, Ljava/util/Random;-><init>()V

    move-object v4, v0

    move-object v0, v2

    move-object v5, v7

    move-object v2, v11

    move-object/from16 v6, v19

    move-object v11, v1

    move-object v7, v3

    move-object v1, v10

    move-object/from16 v10, v16

    move-object/from16 v3, v20

    invoke-direct/range {v0 .. v11}, Lcom/android/server/wifi/WifiNative;-><init>(Lcom/android/server/wifi/WifiVendorHal;Lcom/android/server/wifi/SupplicantStaIfaceHal;Lcom/android/server/wifi/HostapdHal;Lcom/android/server/wifi/nl80211/Nl80211Native;Lcom/android/server/wifi/WifiMonitor;Lcom/android/server/wifi/PropertyService;Lcom/android/server/wifi/WifiMetrics;Landroid/os/Handler;Ljava/util/Random;Lcom/android/server/wifi/BuildProperties;Lcom/android/server/wifi/WifiInjector;)V

    move-object v2, v0

    move-object v0, v1

    move-object v3, v7

    move-object/from16 v31, v8

    move-object v1, v11

    iput-object v2, v1, Lcom/android/server/wifi/WifiInjector;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 391
    new-instance v5, Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    invoke-direct {v5}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;-><init>()V

    iput-object v5, v1, Lcom/android/server/wifi/WifiInjector;->mWifiP2pMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    .line 392
    new-instance v6, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-direct {v6, v5, v14, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;-><init>(Lcom/android/server/wifi/p2p/WifiP2pMonitor;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/WifiInjector;)V

    iput-object v6, v1, Lcom/android/server/wifi/WifiInjector;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    move-object v10, v0

    .line 393
    new-instance v0, Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-object v8, v1

    move-object v1, v4

    move-object v5, v6

    move-object v4, v10

    move-object v6, v13

    move-object/from16 v7, v19

    invoke-direct/range {v0 .. v8}, Lcom/android/server/wifi/p2p/WifiP2pNative;-><init>(Lcom/android/server/wifi/nl80211/Nl80211Native;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WifiVendorHal;Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;Lcom/android/server/wifi/HalDeviceManager;Lcom/android/server/wifi/PropertyService;Lcom/android/server/wifi/WifiInjector;)V

    iput-object v0, v8, Lcom/android/server/wifi/WifiInjector;->mWifiP2pNative:Lcom/android/server/wifi/p2p/WifiP2pNative;

    .line 395
    const-class v0, Landroid/telephony/SubscriptionManager;

    .line 396
    invoke-virtual {v12, v0}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/telephony/SubscriptionManager;

    .line 397
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    const/4 v14, 0x0

    if-eqz v0, :cond_26f

    .line 398
    new-instance v0, Lcom/android/server/wifi/coex/CoexManager;

    invoke-virtual {v8}, Lcom/android/server/wifi/WifiInjector;->makeTelephonyManager()Landroid/telephony/TelephonyManager;

    move-result-object v3

    const-class v1, Landroid/telephony/CarrierConfigManager;

    .line 399
    invoke-virtual {v12, v1}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroid/telephony/CarrierConfigManager;

    move-object v1, v12

    move-object/from16 v6, v31

    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/coex/CoexManager;-><init>(Landroid/content/Context;Lcom/android/server/wifi/WifiNative;Landroid/telephony/TelephonyManager;Landroid/telephony/SubscriptionManager;Landroid/telephony/CarrierConfigManager;Landroid/os/Handler;)V

    move-object v6, v4

    iput-object v0, v8, Lcom/android/server/wifi/WifiInjector;->mCoexManager:Lcom/android/server/wifi/coex/CoexManager;

    goto :goto_272

    :cond_26f
    move-object v6, v4

    .line 402
    iput-object v14, v8, Lcom/android/server/wifi/WifiInjector;->mCoexManager:Lcom/android/server/wifi/coex/CoexManager;

    .line 406
    :goto_272
    new-instance v0, Lcom/android/server/wifi/WifiTrafficPoller;

    invoke-direct {v0, v12}, Lcom/android/server/wifi/WifiTrafficPoller;-><init>(Landroid/content/Context;)V

    iput-object v0, v8, Lcom/android/server/wifi/WifiInjector;->mWifiTrafficPoller:Lcom/android/server/wifi/WifiTrafficPoller;

    const/16 v0, 0x3f2

    .line 410
    :try_start_27b
    invoke-static {v0}, Landroid/security/keystore/AndroidKeyStoreProvider;->getKeyStoreForUid(I)Ljava/security/KeyStore;

    move-result-object v0
    :try_end_27f
    .catch Ljava/security/KeyStoreException; {:try_start_27b .. :try_end_27f} :catch_280
    .catch Ljava/security/NoSuchProviderException; {:try_start_27b .. :try_end_27f} :catch_280

    goto :goto_289

    :catch_280
    move-exception v0

    .line 412
    const-string v1, "WifiInjector"

    const-string v2, "Failed to load keystore"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v0, v14

    .line 414
    :goto_289
    iput-object v0, v8, Lcom/android/server/wifi/WifiInjector;->mKeyStore:Ljava/security/KeyStore;

    .line 415
    new-instance v11, Lcom/android/server/wifi/WifiKeyStore;

    iget-object v1, v8, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v2, v8, Lcom/android/server/wifi/WifiInjector;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    invoke-direct {v11, v1, v0, v2}, Lcom/android/server/wifi/WifiKeyStore;-><init>(Landroid/content/Context;Ljava/security/KeyStore;Lcom/android/server/wifi/FrameworkFacade;)V

    iput-object v11, v8, Lcom/android/server/wifi/WifiInjector;->mWifiKeyStore:Lcom/android/server/wifi/WifiKeyStore;

    .line 417
    new-instance v7, Lcom/android/server/wifi/WifiConfigStore;

    iget-object v0, v8, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    iget-object v1, v8, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v2, v8, Lcom/android/server/wifi/WifiInjector;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v3, v8, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    .line 418
    invoke-virtual {v2, v3}, Lcom/android/server/wifi/FrameworkFacade;->isNiapModeOn(Landroid/content/Context;)Z

    move-result v2

    invoke-static {v2}, Lcom/android/server/wifi/WifiConfigStore;->createSharedFiles(Z)Ljava/util/List;

    move-result-object v2

    invoke-direct {v7, v0, v1, v2}, Lcom/android/server/wifi/WifiConfigStore;-><init>(Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiMetrics;Ljava/util/List;)V

    iput-object v7, v8, Lcom/android/server/wifi/WifiInjector;->mWifiConfigStore:Lcom/android/server/wifi/WifiConfigStore;

    .line 419
    new-instance v0, Lcom/android/server/wifi/WifiPseudonymManager;

    iget-object v1, v8, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v3, v8, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    iget-object v4, v8, Lcom/android/server/wifi/WifiInjector;->mAlarmManager:Landroid/app/AlarmManager;

    move-object v2, v8

    move-object/from16 v5, v17

    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/WifiPseudonymManager;-><init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/Clock;Landroid/app/AlarmManager;Landroid/os/Looper;)V

    move-object v1, v2

    iput-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mWifiPseudonymManager:Lcom/android/server/wifi/WifiPseudonymManager;

    .line 426
    new-instance v23, Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiInjector;->makeTelephonyManager()Landroid/telephony/TelephonyManager;

    move-result-object v2

    iget-object v4, v1, Lcom/android/server/wifi/WifiInjector;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v5, v1, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    move-object v3, v7

    iget-object v7, v1, Lcom/android/server/wifi/WifiInjector;->mWifiHandler:Lcom/android/server/wifi/RunnerHandler;

    iget-object v8, v1, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v9, v1, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    move-object v10, v3

    move-object v3, v1

    move-object v1, v2

    move-object v2, v6

    move-object v6, v10

    move-object v10, v0

    move-object/from16 v0, v23

    invoke-direct/range {v0 .. v10}, Lcom/android/server/wifi/WifiCarrierInfoManager;-><init>(Landroid/telephony/TelephonyManager;Landroid/telephony/SubscriptionManager;Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/FrameworkFacade;Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiConfigStore;Landroid/os/Handler;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiPseudonymManager;)V

    move-object v13, v0

    move-object v1, v3

    move-object/from16 v23, v6

    move-object/from16 v16, v10

    iput-object v13, v1, Lcom/android/server/wifi/WifiInjector;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 429
    new-instance v0, Lcom/android/server/wifi/aware/PairingConfigManager;

    invoke-direct {v0, v1}, Lcom/android/server/wifi/aware/PairingConfigManager;-><init>(Lcom/android/server/wifi/WifiInjector;)V

    iput-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mPairingConfigManager:Lcom/android/server/wifi/aware/PairingConfigManager;

    .line 430
    iget-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v2, "android_id"

    invoke-static {v0, v2}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 431
    new-instance v30, Lcom/android/server/wifi/WifiScoreCard;

    iget-object v4, v1, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    iget-object v6, v1, Lcom/android/server/wifi/WifiInjector;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    iget-object v7, v1, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v8, v1, Lcom/android/server/wifi/WifiInjector;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    move-object/from16 v3, v30

    invoke-direct/range {v3 .. v8}, Lcom/android/server/wifi/WifiScoreCard;-><init>(Lcom/android/server/wifi/Clock;Ljava/lang/String;Lcom/android/server/wifi/DeviceConfigFacade;Landroid/content/Context;Lcom/android/server/wifi/WifiGlobals;)V

    move-object v10, v3

    move-object/from16 v35, v5

    iput-object v10, v1, Lcom/android/server/wifi/WifiInjector;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    .line 433
    iget-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0, v10}, Lcom/android/server/wifi/WifiMetrics;->setWifiScoreCard(Lcom/android/server/wifi/WifiScoreCard;)V

    .line 434
    new-instance v8, Lcom/android/server/wifi/util/LruConnectionTracker;

    const/16 v0, 0x64

    iget-object v2, v1, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    invoke-direct {v8, v0, v2}, Lcom/android/server/wifi/util/LruConnectionTracker;-><init>(ILandroid/content/Context;)V

    iput-object v8, v1, Lcom/android/server/wifi/WifiInjector;->mLruConnectionTracker:Lcom/android/server/wifi/util/LruConnectionTracker;

    .line 436
    new-instance v9, Lcom/android/server/wifi/WifiConnectivityHelper;

    invoke-direct {v9, v1}, Lcom/android/server/wifi/WifiConnectivityHelper;-><init>(Lcom/android/server/wifi/WifiInjector;)V

    iput-object v9, v1, Lcom/android/server/wifi/WifiInjector;->mWifiConnectivityHelper:Lcom/android/server/wifi/WifiConnectivityHelper;

    .line 437
    iget-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f050024

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    .line 439
    iget-object v2, v1, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v2}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f050023

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    .line 441
    new-instance v3, Lcom/android/wifi/x/android/util/LocalLog;

    .line 442
    iget-object v4, v1, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    const-class v5, Landroid/app/ActivityManager;

    invoke-virtual {v4, v5}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/ActivityManager;

    invoke-virtual {v4}, Landroid/app/ActivityManager;->isLowRamDevice()Z

    move-result v4

    if-eqz v4, :cond_34d

    goto :goto_34e

    :cond_34d
    move v0, v2

    .line 443
    :goto_34e
    invoke-direct {v3, v0}, Lcom/android/wifi/x/android/util/LocalLog;-><init>(I)V

    iput-object v3, v1, Lcom/android/server/wifi/WifiInjector;->mConnectivityLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    .line 444
    new-instance v0, Lcom/android/server/wifi/WifiDiagnostics;

    iget-object v2, v1, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    move-object/from16 v22, v3

    iget-object v3, v1, Lcom/android/server/wifi/WifiInjector;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v4, v1, Lcom/android/server/wifi/WifiInjector;->mBuildProperties:Lcom/android/server/wifi/BuildProperties;

    new-instance v5, Lcom/android/server/wifi/LastMileLogger;

    invoke-direct {v5, v1}, Lcom/android/server/wifi/LastMileLogger;-><init>(Lcom/android/server/wifi/WifiInjector;)V

    iget-object v6, v1, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    iget-object v7, v1, Lcom/android/server/wifi/WifiInjector;->mWifiDiagnosticsHandlerThread:Landroid/os/HandlerThread;

    .line 447
    invoke-virtual {v7}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v7

    move-object/from16 v66, v2

    move-object v2, v1

    move-object/from16 v1, v66

    invoke-direct/range {v0 .. v7}, Lcom/android/server/wifi/WifiDiagnostics;-><init>(Landroid/content/Context;Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/BuildProperties;Lcom/android/server/wifi/LastMileLogger;Lcom/android/server/wifi/Clock;Landroid/os/Looper;)V

    move-object v1, v2

    iput-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

    .line 448
    new-instance v26, Lcom/android/server/wifi/WifiLastResortWatchdog;

    iget-object v2, v1, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v3, v1, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    iget-object v4, v1, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v7, v1, Lcom/android/server/wifi/WifiInjector;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    move-object v5, v8

    iget-object v8, v1, Lcom/android/server/wifi/WifiInjector;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    move-object/from16 v25, v9

    iget-object v9, v1, Lcom/android/server/wifi/WifiInjector;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    move-object/from16 v6, v17

    move-object/from16 v17, v5

    move-object v5, v0

    move-object/from16 v0, v26

    invoke-direct/range {v0 .. v9}, Lcom/android/server/wifi/WifiLastResortWatchdog;-><init>(Lcom/android/server/wifi/WifiInjector;Landroid/content/Context;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WifiDiagnostics;Landroid/os/Looper;Lcom/android/server/wifi/DeviceConfigFacade;Lcom/android/server/wifi/WifiThreadRunner;Lcom/android/server/wifi/WifiMonitor;)V

    move-object/from16 v36, v5

    move-object/from16 v19, v6

    iput-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mWifiLastResortWatchdog:Lcom/android/server/wifi/WifiLastResortWatchdog;

    .line 451
    new-instance v33, Lcom/android/server/wifi/WifiBlocklistMonitor;

    iget-object v2, v1, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v3, v1, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    new-instance v4, Lcom/android/wifi/x/android/util/LocalLog;

    .line 458
    const-class v5, Landroid/app/ActivityManager;

    invoke-virtual {v2, v5}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/ActivityManager;

    invoke-virtual {v5}, Landroid/app/ActivityManager;->isLowRamDevice()Z

    move-result v5

    if-eqz v5, :cond_3ae

    move/from16 v15, v18

    .line 460
    :cond_3ae
    invoke-direct {v4, v15}, Lcom/android/wifi/x/android/util/LocalLog;-><init>(I)V

    iget-object v5, v1, Lcom/android/server/wifi/WifiInjector;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    iget-object v6, v1, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v7, v1, Lcom/android/server/wifi/WifiInjector;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    iget-object v8, v1, Lcom/android/server/wifi/WifiInjector;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    move-object/from16 v27, v0

    move-object/from16 v28, v3

    move-object/from16 v29, v4

    move-object/from16 v31, v5

    move-object/from16 v32, v6

    move-object/from16 v34, v8

    move-object/from16 v30, v10

    move-object/from16 v26, v25

    move-object/from16 v24, v33

    move-object/from16 v25, v2

    move-object/from16 v33, v7

    invoke-direct/range {v24 .. v34}, Lcom/android/server/wifi/WifiBlocklistMonitor;-><init>(Landroid/content/Context;Lcom/android/server/wifi/WifiConnectivityHelper;Lcom/android/server/wifi/WifiLastResortWatchdog;Lcom/android/server/wifi/Clock;Lcom/android/wifi/x/android/util/LocalLog;Lcom/android/server/wifi/WifiScoreCard;Lcom/android/server/wifi/ScoringParams;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/WifiGlobals;)V

    move-object/from16 v10, v24

    move-object/from16 v15, v26

    move-object/from16 v31, v27

    iput-object v10, v1, Lcom/android/server/wifi/WifiInjector;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    .line 466
    iget-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0, v10}, Lcom/android/server/wifi/WifiMetrics;->setWifiBlocklistMonitor(Lcom/android/server/wifi/WifiBlocklistMonitor;)V

    .line 468
    new-instance v4, Lcom/android/server/wifi/WifiConfigManager;

    iget-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    move-object v5, v4

    new-instance v4, Lcom/android/server/wifi/NetworkListSharedStoreData;

    iget-object v2, v1, Lcom/android/server/wifi/WifiInjector;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-direct {v4, v0, v2}, Lcom/android/server/wifi/NetworkListSharedStoreData;-><init>(Landroid/content/Context;Lcom/android/server/wifi/util/WifiPermissionsUtil;)V

    move-object/from16 v21, v5

    new-instance v5, Lcom/android/server/wifi/NetworkListUserStoreData;

    iget-object v2, v1, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v3, v1, Lcom/android/server/wifi/WifiInjector;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-direct {v5, v2, v3}, Lcom/android/server/wifi/NetworkListUserStoreData;-><init>(Landroid/content/Context;Lcom/android/server/wifi/util/WifiPermissionsUtil;)V

    new-instance v6, Lcom/android/server/wifi/RandomizedMacStoreData;

    invoke-direct {v6}, Lcom/android/server/wifi/RandomizedMacStoreData;-><init>()V

    iget-object v9, v1, Lcom/android/server/wifi/WifiInjector;->mWifiHandler:Lcom/android/server/wifi/RunnerHandler;

    move-object v8, v1

    move-object v2, v11

    move-object/from16 v7, v17

    move-object/from16 v3, v23

    move-object v1, v0

    move-object/from16 v0, v21

    invoke-direct/range {v0 .. v9}, Lcom/android/server/wifi/WifiConfigManager;-><init>(Landroid/content/Context;Lcom/android/server/wifi/WifiKeyStore;Lcom/android/server/wifi/WifiConfigStore;Lcom/android/server/wifi/NetworkListSharedStoreData;Lcom/android/server/wifi/NetworkListUserStoreData;Lcom/android/server/wifi/RandomizedMacStoreData;Lcom/android/server/wifi/util/LruConnectionTracker;Lcom/android/server/wifi/WifiInjector;Landroid/os/Handler;)V

    move-object v4, v0

    move-object/from16 v17, v2

    move-object/from16 v18, v7

    move-object v9, v8

    iput-object v4, v9, Lcom/android/server/wifi/WifiInjector;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 479
    new-instance v0, Lcom/android/server/wifi/WifiSettingsConfigStore;

    iget-object v2, v9, Lcom/android/server/wifi/WifiInjector;->mWifiHandler:Lcom/android/server/wifi/RunnerHandler;

    move-object v5, v3

    iget-object v3, v9, Lcom/android/server/wifi/WifiInjector;->mSettingsMigrationDataHolder:Lcom/android/server/wifi/util/SettingsMigrationDataHolder;

    iget-object v6, v9, Lcom/android/server/wifi/WifiInjector;->mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    iget-object v7, v9, Lcom/android/server/wifi/WifiInjector;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v8, v9, Lcom/android/server/wifi/WifiInjector;->mUserManager:Landroid/os/UserManager;

    move-object v1, v12

    invoke-direct/range {v0 .. v8}, Lcom/android/server/wifi/WifiSettingsConfigStore;-><init>(Landroid/content/Context;Landroid/os/Handler;Lcom/android/server/wifi/util/SettingsMigrationDataHolder;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/WifiConfigStore;Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;Lcom/android/server/wifi/FrameworkFacade;Landroid/os/UserManager;)V

    move-object/from16 v23, v5

    iput-object v0, v9, Lcom/android/server/wifi/WifiInjector;->mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    .line 482
    new-instance v11, Lcom/android/server/wifi/WifiSettingsBackupRestore;

    invoke-direct {v11, v0}, Lcom/android/server/wifi/WifiSettingsBackupRestore;-><init>(Lcom/android/server/wifi/WifiSettingsConfigStore;)V

    iput-object v11, v9, Lcom/android/server/wifi/WifiInjector;->mWifiSettingsBackupRestore:Lcom/android/server/wifi/WifiSettingsBackupRestore;

    .line 483
    new-instance v37, Lcom/android/server/wifi/WifiSettingsStore;

    iget-object v1, v9, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v2, v9, Lcom/android/server/wifi/WifiInjector;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    iget-object v3, v9, Lcom/android/server/wifi/WifiInjector;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v5, v9, Lcom/android/server/wifi/WifiInjector;->mWifiNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    iget-object v6, v9, Lcom/android/server/wifi/WifiInjector;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    iget-object v7, v9, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v8, v9, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    move-object/from16 v39, v0

    move-object/from16 v38, v1

    move-object/from16 v40, v2

    move-object/from16 v41, v3

    move-object/from16 v42, v5

    move-object/from16 v43, v6

    move-object/from16 v44, v7

    move-object/from16 v45, v8

    invoke-direct/range {v37 .. v45}, Lcom/android/server/wifi/WifiSettingsStore;-><init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiSettingsConfigStore;Lcom/android/server/wifi/WifiThreadRunner;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/WifiNotificationManager;Lcom/android/server/wifi/DeviceConfigFacade;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/Clock;)V

    move-object/from16 v12, v37

    iput-object v12, v9, Lcom/android/server/wifi/WifiInjector;->mSettingsStore:Lcom/android/server/wifi/WifiSettingsStore;

    .line 486
    iget-object v1, v9, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v1, v4}, Lcom/android/server/wifi/WifiMetrics;->setWifiConfigManager(Lcom/android/server/wifi/WifiConfigManager;)V

    .line 487
    iget-object v1, v9, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v1, v12}, Lcom/android/server/wifi/WifiMetrics;->setWifiSettingsStore(Lcom/android/server/wifi/WifiSettingsStore;)V

    .line 489
    iget-object v1, v9, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v2, v9, Lcom/android/server/wifi/WifiInjector;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiMetrics;->setScoringParams(Lcom/android/server/wifi/ScoringParams;)V

    .line 490
    new-instance v1, Lcom/android/server/wifi/ThroughputPredictor;

    iget-object v2, v9, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    invoke-direct {v1, v2}, Lcom/android/server/wifi/ThroughputPredictor;-><init>(Landroid/content/Context;)V

    iput-object v1, v9, Lcom/android/server/wifi/WifiInjector;->mThroughputPredictor:Lcom/android/server/wifi/ThroughputPredictor;

    .line 491
    new-instance v7, Lcom/android/server/wifi/ScanRequestProxy;

    move-object/from16 v44, v1

    iget-object v1, v9, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    const-class v2, Landroid/app/AppOpsManager;

    .line 492
    invoke-virtual {v1, v2}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/AppOpsManager;

    iget-object v3, v9, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    const-class v5, Landroid/app/ActivityManager;

    .line 493
    invoke-virtual {v3, v5}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/ActivityManager;

    iget-object v6, v9, Lcom/android/server/wifi/WifiInjector;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-object v0, v7

    iget-object v7, v9, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v8, v9, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    move-object v5, v9

    iget-object v9, v5, Lcom/android/server/wifi/WifiInjector;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    move-object/from16 v32, v5

    move-object v5, v4

    move-object/from16 v4, v32

    move-object/from16 v32, v15

    move-object v15, v10

    move-object/from16 v10, v39

    invoke-direct/range {v0 .. v10}, Lcom/android/server/wifi/ScanRequestProxy;-><init>(Landroid/content/Context;Landroid/app/AppOpsManager;Landroid/app/ActivityManager;Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiThreadRunner;Lcom/android/server/wifi/WifiSettingsConfigStore;)V

    move-object v1, v4

    move-object v4, v5

    move-object/from16 v29, v10

    iput-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

    .line 496
    invoke-virtual {v15, v0}, Lcom/android/server/wifi/WifiBlocklistMonitor;->setScanRequestProxy(Lcom/android/server/wifi/ScanRequestProxy;)V

    .line 497
    new-instance v7, Lcom/android/server/wifi/SarManager;

    iget-object v8, v1, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiInjector;->makeTelephonyManager()Landroid/telephony/TelephonyManager;

    move-result-object v9

    move-object v2, v11

    iget-object v11, v1, Lcom/android/server/wifi/WifiInjector;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v12, v1, Lcom/android/server/wifi/WifiInjector;->mWifiDeviceStateChangeManager:Lcom/android/server/wifi/WifiDeviceStateChangeManager;

    move-object/from16 v10, v19

    invoke-direct/range {v7 .. v12}, Lcom/android/server/wifi/SarManager;-><init>(Landroid/content/Context;Landroid/telephony/TelephonyManager;Landroid/os/Looper;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiDeviceStateChangeManager;)V

    move-object/from16 v27, v10

    iput-object v7, v1, Lcom/android/server/wifi/WifiInjector;->mSarManager:Lcom/android/server/wifi/SarManager;

    .line 499
    new-instance v24, Lcom/android/server/wifi/WifiNetworkSelector;

    iget-object v3, v1, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    move-object v5, v3

    iget-object v3, v1, Lcom/android/server/wifi/WifiInjector;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    move-object v6, v5

    iget-object v5, v1, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    iget-object v7, v1, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v10, v1, Lcom/android/server/wifi/WifiInjector;->mWifiChannelUtilizationScan:Lcom/android/server/wifi/WifiChannelUtilization;

    iget-object v11, v1, Lcom/android/server/wifi/WifiInjector;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    move-object v8, v13

    iget-object v13, v1, Lcom/android/server/wifi/WifiInjector;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    move-object v9, v8

    move-object v8, v1

    move-object v1, v6

    move-object/from16 v6, v22

    move-object/from16 v22, v9

    move-object v12, v0

    move-object/from16 v49, v2

    move-object/from16 v0, v24

    move-object/from16 v2, v30

    move-object/from16 v9, v44

    invoke-direct/range {v0 .. v13}, Lcom/android/server/wifi/WifiNetworkSelector;-><init>(Landroid/content/Context;Lcom/android/server/wifi/WifiScoreCard;Lcom/android/server/wifi/ScoringParams;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/Clock;Lcom/android/wifi/x/android/util/LocalLog;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/ThroughputPredictor;Lcom/android/server/wifi/WifiChannelUtilization;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/ScanRequestProxy;Lcom/android/server/wifi/WifiNative;)V

    move-object/from16 v21, v6

    move-object v1, v8

    move-object/from16 v28, v12

    move-object v12, v0

    iput-object v12, v1, Lcom/android/server/wifi/WifiInjector;->mWifiNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

    .line 503
    new-instance v0, Lcom/android/server/wifi/CompatibilityScorer;

    iget-object v2, v1, Lcom/android/server/wifi/WifiInjector;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    invoke-direct {v0, v2}, Lcom/android/server/wifi/CompatibilityScorer;-><init>(Lcom/android/server/wifi/ScoringParams;)V

    .line 504
    invoke-virtual {v12, v0}, Lcom/android/server/wifi/WifiNetworkSelector;->registerCandidateScorer(Lcom/android/server/wifi/WifiCandidates$CandidateScorer;)V

    .line 505
    new-instance v0, Lcom/android/server/wifi/ScoreCardBasedScorer;

    iget-object v2, v1, Lcom/android/server/wifi/WifiInjector;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    invoke-direct {v0, v2}, Lcom/android/server/wifi/ScoreCardBasedScorer;-><init>(Lcom/android/server/wifi/ScoringParams;)V

    .line 506
    invoke-virtual {v12, v0}, Lcom/android/server/wifi/WifiNetworkSelector;->registerCandidateScorer(Lcom/android/server/wifi/WifiCandidates$CandidateScorer;)V

    .line 507
    new-instance v0, Lcom/android/server/wifi/BubbleFunScorer;

    iget-object v2, v1, Lcom/android/server/wifi/WifiInjector;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    invoke-direct {v0, v2}, Lcom/android/server/wifi/BubbleFunScorer;-><init>(Lcom/android/server/wifi/ScoringParams;)V

    .line 508
    invoke-virtual {v12, v0}, Lcom/android/server/wifi/WifiNetworkSelector;->registerCandidateScorer(Lcom/android/server/wifi/WifiCandidates$CandidateScorer;)V

    .line 509
    new-instance v0, Lcom/android/server/wifi/ThroughputScorer;

    iget-object v2, v1, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v3, v1, Lcom/android/server/wifi/WifiInjector;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    invoke-direct {v0, v2, v3}, Lcom/android/server/wifi/ThroughputScorer;-><init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/ScoringParams;)V

    iput-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mThroughputScorer:Lcom/android/server/wifi/ThroughputScorer;

    .line 510
    invoke-virtual {v12, v0}, Lcom/android/server/wifi/WifiNetworkSelector;->registerCandidateScorer(Lcom/android/server/wifi/WifiCandidates$CandidateScorer;)V

    .line 511
    iget-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0, v12}, Lcom/android/server/wifi/WifiMetrics;->setWifiNetworkSelector(Lcom/android/server/wifi/WifiNetworkSelector;)V

    .line 512
    new-instance v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    iget-object v2, v1, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    move-object v3, v2

    iget-object v2, v1, Lcom/android/server/wifi/WifiInjector;->mWifiHandler:Lcom/android/server/wifi/RunnerHandler;

    move-object v5, v4

    iget-object v4, v1, Lcom/android/server/wifi/WifiInjector;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    iget-object v7, v1, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v11, v1, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    move-object v6, v3

    move-object v3, v1

    move-object v1, v6

    move-object/from16 v9, v17

    move-object/from16 v10, v18

    move-object/from16 v8, v22

    move-object/from16 v6, v23

    invoke-direct/range {v0 .. v11}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;-><init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/RunnerHandler;Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/WifiConfigStore;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WifiCarrierInfoManager;Lcom/android/server/wifi/WifiKeyStore;Lcom/android/server/wifi/util/LruConnectionTracker;Lcom/android/server/wifi/Clock;)V

    move-object v1, v3

    move-object v4, v5

    move-object v3, v6

    iput-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    .line 516
    new-instance v20, Lcom/android/server/wifi/hotspot2/PasspointManager;

    iget-object v2, v1, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    move-object v5, v3

    iget-object v3, v1, Lcom/android/server/wifi/WifiInjector;->mWifiHandler:Lcom/android/server/wifi/RunnerHandler;

    move-object v6, v4

    iget-object v4, v1, Lcom/android/server/wifi/WifiInjector;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    move-object v8, v6

    iget-object v6, v1, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    new-instance v7, Lcom/android/server/wifi/hotspot2/PasspointObjectFactory;

    invoke-direct {v7}, Lcom/android/server/wifi/hotspot2/PasspointObjectFactory;-><init>()V

    iget-object v11, v1, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v13, v1, Lcom/android/server/wifi/WifiInjector;->mMacAddressUtil:Lcom/android/server/wifi/MacAddressUtil;

    move-object v9, v14

    iget-object v14, v1, Lcom/android/server/wifi/WifiInjector;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-object v9, v2

    move-object v2, v1

    move-object v1, v9

    move-object v9, v5

    move-object/from16 v33, v12

    move-object/from16 v5, v17

    move-object/from16 v12, v22

    move-object/from16 v10, v37

    move-object/from16 v17, v0

    move-object/from16 v0, v20

    invoke-direct/range {v0 .. v14}, Lcom/android/server/wifi/hotspot2/PasspointManager;-><init>(Landroid/content/Context;Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/RunnerHandler;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiKeyStore;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/hotspot2/PasspointObjectFactory;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/WifiConfigStore;Lcom/android/server/wifi/WifiSettingsStore;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WifiCarrierInfoManager;Lcom/android/server/wifi/MacAddressUtil;Lcom/android/server/wifi/util/WifiPermissionsUtil;)V

    move-object v1, v2

    move-object v4, v8

    move-object/from16 v18, v9

    iput-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

    .line 520
    new-instance v19, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;

    iget-object v2, v1, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    .line 522
    invoke-virtual {v2}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v24

    iget-object v2, v1, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    move-object/from16 v25, v2

    move-object/from16 v23, v22

    move-object/from16 v22, v21

    move-object/from16 v21, v4

    invoke-direct/range {v19 .. v25}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;-><init>(Lcom/android/server/wifi/hotspot2/PasspointManager;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/wifi/x/android/util/LocalLog;Lcom/android/server/wifi/WifiCarrierInfoManager;Landroid/content/res/Resources;Lcom/android/server/wifi/Clock;)V

    move-object/from16 v0, v19

    move-object/from16 v9, v20

    move-object/from16 v21, v22

    move-object/from16 v22, v23

    iput-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mNominateHelper:Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;

    .line 524
    invoke-virtual {v9, v0}, Lcom/android/server/wifi/hotspot2/PasspointManager;->setPasspointNetworkNominateHelper(Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;)V

    .line 525
    new-instance v19, Lcom/android/server/wifi/SavedNetworkNominator;

    iget-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    iget-object v2, v1, Lcom/android/server/wifi/WifiInjector;->mWifiDeviceStateChangeManager:Lcom/android/server/wifi/WifiDeviceStateChangeManager;

    move-object/from16 v24, v0

    move-object/from16 v26, v2

    move-object/from16 v20, v4

    move-object/from16 v23, v16

    move-object/from16 v25, v17

    invoke-direct/range {v19 .. v26}, Lcom/android/server/wifi/SavedNetworkNominator;-><init>(Lcom/android/server/wifi/WifiConfigManager;Lcom/android/wifi/x/android/util/LocalLog;Lcom/android/server/wifi/WifiCarrierInfoManager;Lcom/android/server/wifi/WifiPseudonymManager;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Lcom/android/server/wifi/WifiDeviceStateChangeManager;)V

    move-object/from16 v10, v19

    move-object/from16 v0, v23

    iput-object v10, v1, Lcom/android/server/wifi/WifiInjector;->mSavedNetworkNominator:Lcom/android/server/wifi/SavedNetworkNominator;

    .line 529
    new-instance v19, Lcom/android/server/wifi/NetworkSuggestionNominator;

    iget-object v2, v1, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v3, v1, Lcom/android/server/wifi/WifiInjector;->mWifiDeviceStateChangeManager:Lcom/android/server/wifi/WifiDeviceStateChangeManager;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    move-object/from16 v26, v3

    move-object/from16 v20, v17

    move-object/from16 v23, v22

    move-object/from16 v22, v21

    move-object/from16 v21, v4

    invoke-direct/range {v19 .. v26}, Lcom/android/server/wifi/NetworkSuggestionNominator;-><init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/wifi/x/android/util/LocalLog;Lcom/android/server/wifi/WifiCarrierInfoManager;Lcom/android/server/wifi/WifiPseudonymManager;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WifiDeviceStateChangeManager;)V

    move-object/from16 v11, v19

    move-object/from16 v50, v20

    move-object/from16 v34, v23

    move-object/from16 v48, v31

    move-object/from16 v31, v22

    iput-object v11, v1, Lcom/android/server/wifi/WifiInjector;->mNetworkSuggestionNominator:Lcom/android/server/wifi/NetworkSuggestionNominator;

    .line 533
    iget-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0, v9}, Lcom/android/server/wifi/WifiMetrics;->setPasspointManager(Lcom/android/server/wifi/hotspot2/PasspointManager;)V

    .line 534
    new-instance v12, Lcom/android/server/wifi/WifiChannelUtilization;

    iget-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    iget-object v2, v1, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    invoke-direct {v12, v0, v2}, Lcom/android/server/wifi/WifiChannelUtilization;-><init>(Lcom/android/server/wifi/Clock;Landroid/content/Context;)V

    .line 536
    iget-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0, v12}, Lcom/android/server/wifi/WifiMetrics;->setWifiChannelUtilization(Lcom/android/server/wifi/WifiChannelUtilization;)V

    .line 537
    new-instance v13, Lcom/android/server/wifi/DefaultClientModeManager;

    invoke-direct {v13}, Lcom/android/server/wifi/DefaultClientModeManager;-><init>()V

    iput-object v13, v1, Lcom/android/server/wifi/WifiInjector;->mDefaultClientModeManager:Lcom/android/server/wifi/DefaultClientModeManager;

    move-object/from16 v41, v12

    .line 538
    new-instance v12, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;

    iget-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    invoke-direct {v12, v0}, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;-><init>(Lcom/android/server/wifi/WifiThreadRunner;)V

    iput-object v12, v1, Lcom/android/server/wifi/WifiInjector;->mExternalScoreUpdateObserverProxy:Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;

    .line 540
    new-instance v0, Lcom/android/server/wifi/DppManager;

    iget-object v2, v1, Lcom/android/server/wifi/WifiInjector;->mWifiHandler:Lcom/android/server/wifi/RunnerHandler;

    iget-object v3, v1, Lcom/android/server/wifi/WifiInjector;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v5, v1, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v6, v1, Lcom/android/server/wifi/WifiInjector;->mDppMetrics:Lcom/android/server/wifi/DppMetrics;

    iget-object v8, v1, Lcom/android/server/wifi/WifiInjector;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-object/from16 v7, v28

    invoke-direct/range {v0 .. v8}, Lcom/android/server/wifi/DppManager;-><init>(Lcom/android/server/wifi/WifiInjector;Landroid/os/Handler;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiConfigManager;Landroid/content/Context;Lcom/android/server/wifi/DppMetrics;Lcom/android/server/wifi/ScanRequestProxy;Lcom/android/server/wifi/util/WifiPermissionsUtil;)V

    iput-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mDppManager:Lcom/android/server/wifi/DppManager;

    .line 542
    new-instance v38, Lcom/android/server/wifi/ActiveModeWarden;

    iget-object v3, v1, Lcom/android/server/wifi/WifiInjector;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v5, v1, Lcom/android/server/wifi/WifiInjector;->mBatteryStats:Landroid/os/BatteryStatsManager;

    iget-object v7, v1, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    move-object/from16 v20, v9

    iget-object v9, v1, Lcom/android/server/wifi/WifiInjector;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    move-object/from16 v19, v10

    iget-object v10, v1, Lcom/android/server/wifi/WifiInjector;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-object v2, v11

    iget-object v11, v1, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v14, v1, Lcom/android/server/wifi/WifiInjector;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    move-object/from16 v63, v2

    move-object v4, v13

    move-object/from16 v62, v19

    move-object/from16 v2, v27

    move-object/from16 v6, v36

    move-object/from16 v8, v37

    move-object v13, v0

    move-object/from16 v36, v20

    move-object/from16 v0, v38

    invoke-direct/range {v0 .. v14}, Lcom/android/server/wifi/ActiveModeWarden;-><init>(Lcom/android/server/wifi/WifiInjector;Landroid/os/Looper;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/DefaultClientModeManager;Landroid/os/BatteryStatsManager;Lcom/android/server/wifi/WifiDiagnostics;Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiSettingsStore;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;Lcom/android/server/wifi/DppManager;Lcom/android/server/wifi/WifiGlobals;)V

    move-object v11, v2

    move-object v12, v8

    iput-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    .line 546
    iget-object v2, v1, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/WifiMetrics;->setActiveModeWarden(Lcom/android/server/wifi/ActiveModeWarden;)V

    .line 547
    new-instance v0, Lcom/android/server/wifi/WifiHealthMonitor;

    iget-object v2, v1, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v3, v1, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    iget-object v6, v1, Lcom/android/server/wifi/WifiInjector;->mWifiHandler:Lcom/android/server/wifi/RunnerHandler;

    iget-object v7, v1, Lcom/android/server/wifi/WifiInjector;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v9, v1, Lcom/android/server/wifi/WifiInjector;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    move-object v4, v2

    move-object v2, v1

    move-object v1, v4

    move-object/from16 v4, v21

    move-object/from16 v5, v30

    move-object/from16 v8, v35

    move-object/from16 v10, v38

    invoke-direct/range {v0 .. v10}, Lcom/android/server/wifi/WifiHealthMonitor;-><init>(Landroid/content/Context;Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/WifiScoreCard;Lcom/android/server/wifi/RunnerHandler;Lcom/android/server/wifi/WifiNative;Ljava/lang/String;Lcom/android/server/wifi/DeviceConfigFacade;Lcom/android/server/wifi/ActiveModeWarden;)V

    move-object v1, v0

    move-object v8, v4

    move-object/from16 v0, v32

    move-object v10, v2

    move-object/from16 v32, v5

    iput-object v1, v10, Lcom/android/server/wifi/WifiInjector;->mWifiHealthMonitor:Lcom/android/server/wifi/WifiHealthMonitor;

    .line 550
    new-instance v37, Lcom/android/server/wifi/WifiDataStall;

    iget-object v2, v10, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v3, v10, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v4, v10, Lcom/android/server/wifi/WifiInjector;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    iget-object v5, v10, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    iget-object v6, v10, Lcom/android/server/wifi/WifiInjector;->mWifiHandler:Lcom/android/server/wifi/RunnerHandler;

    iget-object v7, v10, Lcom/android/server/wifi/WifiInjector;->mCmiMonitor:Lcom/android/server/wifi/ClientModeImplMonitor;

    iget-object v9, v10, Lcom/android/server/wifi/WifiInjector;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    move-object/from16 v39, v3

    move-object/from16 v40, v4

    move-object/from16 v42, v5

    move-object/from16 v43, v6

    move-object/from16 v46, v7

    move-object/from16 v47, v9

    move-object/from16 v45, v38

    move-object/from16 v38, v2

    invoke-direct/range {v37 .. v47}, Lcom/android/server/wifi/WifiDataStall;-><init>(Lcom/android/server/wifi/WifiMetrics;Landroid/content/Context;Lcom/android/server/wifi/DeviceConfigFacade;Lcom/android/server/wifi/WifiChannelUtilization;Lcom/android/server/wifi/Clock;Landroid/os/Handler;Lcom/android/server/wifi/ThroughputPredictor;Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ClientModeImplMonitor;Lcom/android/server/wifi/WifiGlobals;)V

    move-object/from16 v3, v37

    move-object/from16 v2, v45

    iput-object v3, v10, Lcom/android/server/wifi/WifiInjector;->mWifiDataStall:Lcom/android/server/wifi/WifiDataStall;

    .line 553
    iget-object v4, v10, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v4, v3}, Lcom/android/server/wifi/WifiMetrics;->setWifiDataStall(Lcom/android/server/wifi/WifiDataStall;)V

    .line 554
    new-instance v4, Lcom/android/server/wifi/NetworkPreEvaluationManager;

    iget-object v5, v10, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    iget-object v6, v10, Lcom/android/server/wifi/WifiInjector;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    iget-object v7, v10, Lcom/android/server/wifi/WifiInjector;->mWifiHandler:Lcom/android/server/wifi/RunnerHandler;

    invoke-direct {v4, v5, v3, v6, v7}, Lcom/android/server/wifi/NetworkPreEvaluationManager;-><init>(Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiDataStall;Lcom/android/server/wifi/WifiGlobals;Landroid/os/Handler;)V

    iput-object v4, v10, Lcom/android/server/wifi/WifiInjector;->mNetworkPreEvaluationManager:Lcom/android/server/wifi/NetworkPreEvaluationManager;

    .line 556
    iget-object v3, v10, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v3, v1}, Lcom/android/server/wifi/WifiMetrics;->setWifiHealthMonitor(Lcom/android/server/wifi/WifiHealthMonitor;)V

    .line 557
    new-instance v1, Lcom/android/server/wifi/WifiP2pConnection;

    iget-object v3, v10, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    invoke-direct {v1, v3, v11, v2}, Lcom/android/server/wifi/WifiP2pConnection;-><init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/server/wifi/ActiveModeWarden;)V

    iput-object v1, v10, Lcom/android/server/wifi/WifiInjector;->mWifiP2pConnection:Lcom/android/server/wifi/WifiP2pConnection;

    .line 558
    new-instance v9, Lcom/android/server/wifi/ConnectHelper;

    invoke-direct {v9, v2, v8}, Lcom/android/server/wifi/ConnectHelper;-><init>(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/WifiConfigManager;)V

    iput-object v9, v10, Lcom/android/server/wifi/WifiInjector;->mConnectHelper:Lcom/android/server/wifi/ConnectHelper;

    .line 559
    new-instance v6, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;

    iget-object v1, v10, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    invoke-direct {v6, v2, v1}, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;-><init>(Lcom/android/server/wifi/ActiveModeWarden;Landroid/content/Context;)V

    iput-object v6, v10, Lcom/android/server/wifi/WifiInjector;->mBroadcastQueue:Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;

    .line 560
    new-instance v1, Lcom/android/server/wifi/MakeBeforeBreakManager;

    iget-object v3, v10, Lcom/android/server/wifi/WifiInjector;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v4, v10, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v5, v10, Lcom/android/server/wifi/WifiInjector;->mCmiMonitor:Lcom/android/server/wifi/ClientModeImplMonitor;

    iget-object v7, v10, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-direct/range {v1 .. v7}, Lcom/android/server/wifi/MakeBeforeBreakManager;-><init>(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/FrameworkFacade;Landroid/content/Context;Lcom/android/server/wifi/ClientModeImplMonitor;Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;Lcom/android/server/wifi/WifiMetrics;)V

    move-object/from16 v38, v2

    iput-object v1, v10, Lcom/android/server/wifi/WifiInjector;->mMakeBeforeBreakManager:Lcom/android/server/wifi/MakeBeforeBreakManager;

    .line 562
    new-instance v16, Lcom/android/server/wifi/OpenNetworkNotifier;

    iget-object v2, v10, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v3, v10, Lcom/android/server/wifi/WifiInjector;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v4, v10, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    iget-object v5, v10, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    new-instance v6, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;

    invoke-direct {v6, v2, v3}, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;-><init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/FrameworkFacade;)V

    iget-object v7, v10, Lcom/android/server/wifi/WifiInjector;->mWifiNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    iget-object v13, v10, Lcom/android/server/wifi/WifiInjector;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    iget-object v14, v10, Lcom/android/server/wifi/WifiInjector;->mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    move-object/from16 v26, v1

    move-object/from16 v17, v2

    move-object/from16 v19, v3

    move-object/from16 v20, v4

    move-object/from16 v21, v5

    move-object/from16 v25, v6

    move-object/from16 v27, v7

    move-object/from16 v22, v8

    move-object/from16 v24, v9

    move-object/from16 v28, v13

    move-object/from16 v30, v14

    move-object/from16 v23, v18

    move-object/from16 v18, v11

    invoke-direct/range {v16 .. v30}, Lcom/android/server/wifi/OpenNetworkNotifier;-><init>(Landroid/net/wifi/WifiContext;Landroid/os/Looper;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/WifiConfigStore;Lcom/android/server/wifi/ConnectHelper;Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;Lcom/android/server/wifi/MakeBeforeBreakManager;Lcom/android/server/wifi/WifiNotificationManager;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/WifiSettingsConfigStore;Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;)V

    move-object/from16 v1, v16

    move-object/from16 v17, v18

    move-object/from16 v4, v22

    move-object/from16 v18, v23

    move-object/from16 v16, v24

    iput-object v1, v10, Lcom/android/server/wifi/WifiInjector;->mOpenNetworkNotifier:Lcom/android/server/wifi/OpenNetworkNotifier;

    .line 568
    new-instance v19, Lcom/android/server/wifi/MultiInternetManager;

    iget-object v2, v10, Lcom/android/server/wifi/WifiInjector;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v3, v10, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v5, v10, Lcom/android/server/wifi/WifiInjector;->mCmiMonitor:Lcom/android/server/wifi/ClientModeImplMonitor;

    iget-object v6, v10, Lcom/android/server/wifi/WifiInjector;->mWifiHandler:Lcom/android/server/wifi/RunnerHandler;

    iget-object v7, v10, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    move-object/from16 v39, v2

    move-object/from16 v40, v3

    move-object/from16 v41, v5

    move-object/from16 v43, v6

    move-object/from16 v44, v7

    move-object/from16 v42, v12

    move-object/from16 v37, v19

    invoke-direct/range {v37 .. v44}, Lcom/android/server/wifi/MultiInternetManager;-><init>(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/FrameworkFacade;Landroid/content/Context;Lcom/android/server/wifi/ClientModeImplMonitor;Lcom/android/server/wifi/WifiSettingsStore;Landroid/os/Handler;Lcom/android/server/wifi/Clock;)V

    move-object/from16 v2, v37

    move-object/from16 v51, v42

    iput-object v2, v10, Lcom/android/server/wifi/WifiInjector;->mMultiInternetManager:Lcom/android/server/wifi/MultiInternetManager;

    .line 570
    new-instance v3, Lcom/android/server/wifi/ExternalPnoScanRequestManager;

    iget-object v5, v10, Lcom/android/server/wifi/WifiInjector;->mWifiHandler:Lcom/android/server/wifi/RunnerHandler;

    iget-object v6, v10, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    invoke-direct {v3, v5, v6}, Lcom/android/server/wifi/ExternalPnoScanRequestManager;-><init>(Landroid/os/Handler;Landroid/content/Context;)V

    iput-object v3, v10, Lcom/android/server/wifi/WifiInjector;->mExternalPnoScanRequestManager:Lcom/android/server/wifi/ExternalPnoScanRequestManager;

    .line 571
    new-instance v19, Lcom/android/server/wifi/WifiCountryCode;

    iget-object v5, v10, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v6, v10, Lcom/android/server/wifi/WifiInjector;->mWifiP2pMetrics:Lcom/android/server/wifi/p2p/WifiP2pMetrics;

    iget-object v7, v10, Lcom/android/server/wifi/WifiInjector;->mCmiMonitor:Lcom/android/server/wifi/ClientModeImplMonitor;

    iget-object v8, v10, Lcom/android/server/wifi/WifiInjector;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v9, v10, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    iget-object v11, v10, Lcom/android/server/wifi/WifiInjector;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-object/from16 v20, v5

    move-object/from16 v22, v6

    move-object/from16 v23, v7

    move-object/from16 v24, v8

    move-object/from16 v26, v9

    move-object/from16 v27, v11

    move-object/from16 v25, v29

    move-object/from16 v28, v34

    move-object/from16 v21, v38

    invoke-direct/range {v19 .. v28}, Lcom/android/server/wifi/WifiCountryCode;-><init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/p2p/WifiP2pMetrics;Lcom/android/server/wifi/ClientModeImplMonitor;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiSettingsConfigStore;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/WifiCarrierInfoManager;)V

    move-object/from16 v5, v19

    move-object/from16 v22, v28

    iput-object v5, v10, Lcom/android/server/wifi/WifiInjector;->mCountryCode:Lcom/android/server/wifi/WifiCountryCode;

    .line 574
    new-instance v19, Lcom/android/server/wifi/WifiConnectivityManager;

    iget-object v6, v10, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v7, v10, Lcom/android/server/wifi/WifiInjector;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    iget-object v8, v10, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v9, v10, Lcom/android/server/wifi/WifiInjector;->mWifiHandler:Lcom/android/server/wifi/RunnerHandler;

    iget-object v11, v10, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    iget-object v12, v10, Lcom/android/server/wifi/WifiInjector;->mWifiChannelUtilizationScan:Lcom/android/server/wifi/WifiChannelUtilization;

    iget-object v13, v10, Lcom/android/server/wifi/WifiInjector;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    iget-object v14, v10, Lcom/android/server/wifi/WifiInjector;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    move-object/from16 v25, v0

    iget-object v0, v10, Lcom/android/server/wifi/WifiInjector;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    move-object/from16 v40, v0

    iget-object v0, v10, Lcom/android/server/wifi/WifiInjector;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    move-object/from16 v42, v0

    iget-object v0, v10, Lcom/android/server/wifi/WifiInjector;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-object/from16 v43, v0

    iget-object v0, v10, Lcom/android/server/wifi/WifiInjector;->mWifiDialogManager:Lcom/android/server/wifi/WifiDialogManager;

    move-object/from16 v46, v0

    iget-object v0, v10, Lcom/android/server/wifi/WifiInjector;->mWifiDeviceStateChangeManager:Lcom/android/server/wifi/WifiDeviceStateChangeManager;

    move-object/from16 v47, v0

    iget-object v0, v10, Lcom/android/server/wifi/WifiInjector;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    move-object/from16 v27, v1

    move-object/from16 v41, v3

    move-object/from16 v45, v5

    move-object/from16 v20, v6

    move-object/from16 v21, v7

    move-object/from16 v28, v8

    move-object/from16 v29, v9

    move-object/from16 v30, v11

    move-object/from16 v34, v12

    move-object/from16 v37, v13

    move-object/from16 v39, v14

    move-object/from16 v44, v22

    move-object/from16 v24, v33

    move-object/from16 v35, v36

    move-object/from16 v26, v48

    move-object/from16 v23, v50

    move-object/from16 v48, v0

    move-object/from16 v36, v2

    move-object/from16 v22, v4

    move-object/from16 v33, v15

    invoke-direct/range {v19 .. v48}, Lcom/android/server/wifi/WifiConnectivityManager;-><init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/ScoringParams;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Lcom/android/server/wifi/WifiNetworkSelector;Lcom/android/server/wifi/WifiConnectivityHelper;Lcom/android/server/wifi/WifiLastResortWatchdog;Lcom/android/server/wifi/OpenNetworkNotifier;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/RunnerHandler;Lcom/android/server/wifi/Clock;Lcom/android/wifi/x/android/util/LocalLog;Lcom/android/server/wifi/WifiScoreCard;Lcom/android/server/wifi/WifiBlocklistMonitor;Lcom/android/server/wifi/WifiChannelUtilization;Lcom/android/server/wifi/hotspot2/PasspointManager;Lcom/android/server/wifi/MultiInternetManager;Lcom/android/server/wifi/DeviceConfigFacade;Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/ExternalPnoScanRequestManager;Lcom/android/server/wifi/SsidTranslator;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/WifiCarrierInfoManager;Lcom/android/server/wifi/WifiCountryCode;Lcom/android/server/wifi/WifiDialogManager;Lcom/android/server/wifi/WifiDeviceStateChangeManager;Lcom/android/server/wifi/WifiNative;)V

    move-object/from16 v5, v19

    move-object/from16 v0, v24

    move-object/from16 v21, v31

    move-object/from16 v19, v36

    move-object/from16 v13, v38

    move-object/from16 v22, v44

    iput-object v5, v10, Lcom/android/server/wifi/WifiInjector;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    .line 585
    new-instance v1, Lcom/android/server/wifi/ConnectedScorerHelper;

    iget-object v2, v10, Lcom/android/server/wifi/WifiInjector;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    iget-object v3, v10, Lcom/android/server/wifi/WifiInjector;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-direct {v1, v2, v3, v5}, Lcom/android/server/wifi/ConnectedScorerHelper;-><init>(Lcom/android/server/wifi/ScoringParams;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/WifiConnectivityManager;)V

    iput-object v1, v10, Lcom/android/server/wifi/WifiInjector;->mConnectedScorerHelper:Lcom/android/server/wifi/ConnectedScorerHelper;

    .line 587
    new-instance v1, Lcom/android/server/wifi/MboOceController;

    invoke-virtual {v10}, Lcom/android/server/wifi/WifiInjector;->makeTelephonyManager()Landroid/telephony/TelephonyManager;

    move-result-object v2

    iget-object v3, v10, Lcom/android/server/wifi/WifiInjector;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    invoke-direct {v1, v2, v13, v3}, Lcom/android/server/wifi/MboOceController;-><init>(Landroid/telephony/TelephonyManager;Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/WifiThreadRunner;)V

    iput-object v1, v10, Lcom/android/server/wifi/WifiInjector;->mMboOceController:Lcom/android/server/wifi/MboOceController;

    .line 589
    new-instance v1, Lcom/android/server/wifi/ConnectionFailureNotifier;

    iget-object v2, v10, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v3, v10, Lcom/android/server/wifi/WifiInjector;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v6, v10, Lcom/android/server/wifi/WifiInjector;->mWifiHandler:Lcom/android/server/wifi/RunnerHandler;

    iget-object v7, v10, Lcom/android/server/wifi/WifiInjector;->mWifiNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    iget-object v8, v10, Lcom/android/server/wifi/WifiInjector;->mConnectionFailureNotificationBuilder:Lcom/android/server/wifi/ConnectionFailureNotificationBuilder;

    iget-object v9, v10, Lcom/android/server/wifi/WifiInjector;->mWifiDialogManager:Lcom/android/server/wifi/WifiDialogManager;

    invoke-direct/range {v1 .. v9}, Lcom/android/server/wifi/ConnectionFailureNotifier;-><init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/WifiConnectivityManager;Landroid/os/Handler;Lcom/android/server/wifi/WifiNotificationManager;Lcom/android/server/wifi/ConnectionFailureNotificationBuilder;Lcom/android/server/wifi/WifiDialogManager;)V

    iput-object v1, v10, Lcom/android/server/wifi/WifiInjector;->mConnectionFailureNotifier:Lcom/android/server/wifi/ConnectionFailureNotifier;

    move-object/from16 v33, v0

    .line 594
    new-instance v0, Lcom/android/server/wifi/WifiNetworkFactory;

    iget-object v2, v10, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    sget-object v3, Lcom/android/server/wifi/WifiInjector;->REGULAR_NETWORK_CAPABILITIES_FILTER:Landroid/net/NetworkCapabilities;

    const-string v1, "activity"

    .line 596
    invoke-virtual {v2, v1}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager;

    iget-object v6, v10, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    const-string v7, "alarm"

    .line 597
    invoke-virtual {v6, v7}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/app/AlarmManager;

    iget-object v7, v10, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    const-string v8, "appops"

    .line 598
    invoke-virtual {v7, v8}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/app/AppOpsManager;

    move-object/from16 v24, v5

    move-object v5, v6

    move-object v6, v7

    iget-object v7, v10, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    iget-object v12, v10, Lcom/android/server/wifi/WifiInjector;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    iget-object v13, v10, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v14, v10, Lcom/android/server/wifi/WifiInjector;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v8, v10, Lcom/android/server/wifi/WifiInjector;->mCmiMonitor:Lcom/android/server/wifi/ClientModeImplMonitor;

    iget-object v9, v10, Lcom/android/server/wifi/WifiInjector;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    move-object v11, v4

    move-object v4, v1

    move-object/from16 v1, v17

    move-object/from16 v17, v8

    move-object v8, v10

    move-object v10, v11

    move-object/from16 v11, v18

    move-object/from16 v64, v22

    move-object/from16 v65, v33

    move-object/from16 v15, v38

    move-object/from16 v18, v9

    move-object/from16 v9, v24

    invoke-direct/range {v0 .. v19}, Lcom/android/server/wifi/WifiNetworkFactory;-><init>(Landroid/os/Looper;Landroid/net/wifi/WifiContext;Landroid/net/NetworkCapabilities;Landroid/app/ActivityManager;Landroid/app/AlarmManager;Landroid/app/AppOpsManager;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/WifiConfigStore;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ConnectHelper;Lcom/android/server/wifi/ClientModeImplMonitor;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/MultiInternetManager;)V

    move-object v6, v1

    move-object v2, v3

    move-object v1, v8

    move-object v5, v9

    move-object v4, v10

    move-object v3, v11

    iput-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mWifiNetworkFactory:Lcom/android/server/wifi/WifiNetworkFactory;

    .line 607
    new-instance v0, Lcom/android/server/wifi/UntrustedWifiNetworkFactory;

    iget-object v7, v1, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    invoke-direct {v0, v6, v7, v2, v5}, Lcom/android/server/wifi/UntrustedWifiNetworkFactory;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/net/NetworkCapabilities;Lcom/android/server/wifi/WifiConnectivityManager;)V

    iput-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mUntrustedWifiNetworkFactory:Lcom/android/server/wifi/UntrustedWifiNetworkFactory;

    .line 610
    new-instance v0, Lcom/android/server/wifi/OemWifiNetworkFactory;

    iget-object v7, v1, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    sget-object v8, Lcom/android/server/wifi/WifiInjector;->OEM_NETWORK_CAPABILITIES_FILTER:Landroid/net/NetworkCapabilities;

    invoke-direct {v0, v6, v7, v8, v5}, Lcom/android/server/wifi/OemWifiNetworkFactory;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/net/NetworkCapabilities;Lcom/android/server/wifi/WifiConnectivityManager;)V

    iput-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mOemWifiNetworkFactory:Lcom/android/server/wifi/OemWifiNetworkFactory;

    .line 613
    new-instance v0, Lcom/android/server/wifi/RestrictedWifiNetworkFactory;

    iget-object v7, v1, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    sget-object v8, Lcom/android/server/wifi/WifiInjector;->RESTRICTED_NETWORK_CAPABILITIES_FILTER:Landroid/net/NetworkCapabilities;

    invoke-direct {v0, v6, v7, v8, v5}, Lcom/android/server/wifi/RestrictedWifiNetworkFactory;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/net/NetworkCapabilities;Lcom/android/server/wifi/WifiConnectivityManager;)V

    iput-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mRestrictedWifiNetworkFactory:Lcom/android/server/wifi/RestrictedWifiNetworkFactory;

    .line 616
    new-instance v16, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;

    iget-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v7, v1, Lcom/android/server/wifi/WifiInjector;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v8, v1, Lcom/android/server/wifi/WifiInjector;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object v9, v1, Lcom/android/server/wifi/WifiInjector;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-object/from16 v18, v0

    move-object/from16 v24, v5

    move-object/from16 v17, v6

    move-object/from16 v20, v7

    move-object/from16 v22, v9

    move-object/from16 v23, v19

    move-object/from16 v25, v21

    move-object/from16 v19, v2

    move-object/from16 v21, v8

    invoke-direct/range {v16 .. v25}, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/net/NetworkCapabilities;Lcom/android/server/wifi/FrameworkFacade;Landroid/app/AlarmManager;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/MultiInternetManager;Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/wifi/x/android/util/LocalLog;)V

    move-object/from16 v0, v16

    iput-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mMultiInternetWifiNetworkFactory:Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;

    .line 621
    new-instance v24, Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;

    iget-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v2, v1, Lcom/android/server/wifi/WifiInjector;->mWifiHandler:Lcom/android/server/wifi/RunnerHandler;

    iget-object v5, v1, Lcom/android/server/wifi/WifiInjector;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    move-object/from16 v25, v0

    move-object/from16 v26, v2

    move-object/from16 v29, v5

    move-object/from16 v28, v38

    move-object/from16 v27, v51

    invoke-direct/range {v24 .. v29}, Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;-><init>(Landroid/content/Context;Landroid/os/Handler;Lcom/android/server/wifi/WifiSettingsStore;Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/FrameworkFacade;)V

    move-object/from16 v0, v24

    iput-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mWifiScanAlwaysAvailableSettingsCompatibility:Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;

    .line 624
    new-instance v0, Lcom/android/server/wifi/WifiApConfigStore;

    iget-object v2, v1, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    move-object v5, v3

    iget-object v3, v1, Lcom/android/server/wifi/WifiInjector;->mWifiHandler:Lcom/android/server/wifi/RunnerHandler;

    move-object/from16 v21, v4

    iget-object v4, v1, Lcom/android/server/wifi/WifiInjector;->mBackupManagerProxy:Lcom/android/server/wifi/BackupManagerProxy;

    iget-object v8, v1, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    move-object v6, v2

    move-object v2, v1

    move-object v1, v6

    move-object/from16 v6, v21

    move-object/from16 v7, v38

    invoke-direct/range {v0 .. v8}, Lcom/android/server/wifi/WifiApConfigStore;-><init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiInjector;Landroid/os/Handler;Lcom/android/server/wifi/BackupManagerProxy;Lcom/android/server/wifi/WifiConfigStore;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/WifiMetrics;)V

    move-object v8, v2

    move-object/from16 v23, v5

    move-object v4, v6

    iput-object v0, v8, Lcom/android/server/wifi/WifiInjector;->mWifiApConfigStore:Lcom/android/server/wifi/WifiApConfigStore;

    .line 627
    new-instance v6, Lcom/android/server/wifi/WakeupNotificationFactory;

    iget-object v0, v8, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v1, v8, Lcom/android/server/wifi/WifiInjector;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    invoke-direct {v6, v0, v1}, Lcom/android/server/wifi/WakeupNotificationFactory;-><init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/FrameworkFacade;)V

    .line 629
    new-instance v1, Lcom/android/server/wifi/WakeupOnboarding;

    iget-object v2, v8, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    move-object/from16 v21, v4

    iget-object v4, v8, Lcom/android/server/wifi/WifiInjector;->mWifiHandler:Lcom/android/server/wifi/RunnerHandler;

    iget-object v5, v8, Lcom/android/server/wifi/WifiInjector;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v7, v8, Lcom/android/server/wifi/WifiInjector;->mWifiNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    move-object/from16 v3, v21

    invoke-direct/range {v1 .. v7}, Lcom/android/server/wifi/WakeupOnboarding;-><init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiConfigManager;Landroid/os/Handler;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/WakeupNotificationFactory;Lcom/android/server/wifi/WifiNotificationManager;)V

    move-object v4, v3

    .line 632
    new-instance v0, Lcom/android/server/wifi/WakeupController;

    move-object v5, v1

    iget-object v1, v8, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v2, v8, Lcom/android/server/wifi/WifiInjector;->mWifiHandler:Lcom/android/server/wifi/RunnerHandler;

    new-instance v3, Lcom/android/server/wifi/WakeupLock;

    iget-object v6, v8, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 633
    invoke-virtual {v6}, Lcom/android/server/wifi/WifiMetrics;->getWakeupMetrics()Lcom/android/server/wifi/WifiWakeMetrics;

    move-result-object v6

    iget-object v7, v8, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    invoke-direct {v3, v4, v6, v7}, Lcom/android/server/wifi/WakeupLock;-><init>(Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/WifiWakeMetrics;Lcom/android/server/wifi/Clock;)V

    move-object/from16 v21, v4

    new-instance v4, Lcom/android/server/wifi/WakeupEvaluator;

    iget-object v6, v8, Lcom/android/server/wifi/WifiInjector;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    invoke-direct {v4, v6}, Lcom/android/server/wifi/WakeupEvaluator;-><init>(Lcom/android/server/wifi/ScoringParams;)V

    iget-object v6, v8, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 635
    invoke-virtual {v6}, Lcom/android/server/wifi/WifiMetrics;->getWakeupMetrics()Lcom/android/server/wifi/WifiWakeMetrics;

    move-result-object v9

    iget-object v11, v8, Lcom/android/server/wifi/WifiInjector;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v12, v8, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    iget-object v14, v8, Lcom/android/server/wifi/WifiInjector;->mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    move-object v10, v8

    move-object/from16 v6, v21

    move-object/from16 v7, v23

    move-object/from16 v13, v38

    move-object/from16 v8, v50

    invoke-direct/range {v0 .. v14}, Lcom/android/server/wifi/WakeupController;-><init>(Landroid/content/Context;Landroid/os/Handler;Lcom/android/server/wifi/WakeupLock;Lcom/android/server/wifi/WakeupEvaluator;Lcom/android/server/wifi/WakeupOnboarding;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/WifiConfigStore;Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Lcom/android/server/wifi/WifiWakeMetrics;Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;)V

    move-object v1, v0

    move-object v0, v7

    move-object v15, v10

    iput-object v1, v15, Lcom/android/server/wifi/WifiInjector;->mWakeupController:Lcom/android/server/wifi/WakeupController;

    .line 637
    new-instance v51, Lcom/android/server/wifi/WifiLockManager;

    iget-object v1, v15, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v2, v15, Lcom/android/server/wifi/WifiInjector;->mBatteryStats:Landroid/os/BatteryStatsManager;

    iget-object v3, v15, Lcom/android/server/wifi/WifiInjector;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v4, v15, Lcom/android/server/wifi/WifiInjector;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    iget-object v5, v15, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    iget-object v6, v15, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v7, v15, Lcom/android/server/wifi/WifiInjector;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    iget-object v8, v15, Lcom/android/server/wifi/WifiInjector;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    iget-object v9, v15, Lcom/android/server/wifi/WifiInjector;->mWifiDeviceStateChangeManager:Lcom/android/server/wifi/WifiDeviceStateChangeManager;

    move-object/from16 v52, v1

    move-object/from16 v53, v2

    move-object/from16 v55, v3

    move-object/from16 v56, v4

    move-object/from16 v57, v5

    move-object/from16 v58, v6

    move-object/from16 v59, v7

    move-object/from16 v60, v8

    move-object/from16 v61, v9

    move-object/from16 v54, v38

    invoke-direct/range {v51 .. v61}, Lcom/android/server/wifi/WifiLockManager;-><init>(Landroid/content/Context;Landroid/os/BatteryStatsManager;Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/WifiThreadRunner;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/DeviceConfigFacade;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/WifiDeviceStateChangeManager;)V

    move-object/from16 v1, v51

    iput-object v1, v15, Lcom/android/server/wifi/WifiInjector;->mLockManager:Lcom/android/server/wifi/WifiLockManager;

    .line 640
    new-instance v1, Lcom/android/server/wifi/SelfRecovery;

    iget-object v2, v15, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v4, v15, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    iget-object v5, v15, Lcom/android/server/wifi/WifiInjector;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v6, v15, Lcom/android/server/wifi/WifiInjector;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    move-object/from16 v3, v38

    invoke-direct/range {v1 .. v6}, Lcom/android/server/wifi/SelfRecovery;-><init>(Landroid/content/Context;Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiGlobals;)V

    iput-object v1, v15, Lcom/android/server/wifi/WifiInjector;->mSelfRecovery:Lcom/android/server/wifi/SelfRecovery;

    .line 642
    new-instance v7, Lcom/android/server/wifi/WifiMulticastLockManager;

    iget-object v9, v15, Lcom/android/server/wifi/WifiInjector;->mBatteryStats:Landroid/os/BatteryStatsManager;

    iget-object v11, v15, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v12, v15, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    iget-object v13, v15, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v14, v15, Lcom/android/server/wifi/WifiInjector;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-object/from16 v10, v17

    move-object/from16 v4, v21

    move-object/from16 v8, v38

    invoke-direct/range {v7 .. v14}, Lcom/android/server/wifi/WifiMulticastLockManager;-><init>(Lcom/android/server/wifi/ActiveModeWarden;Landroid/os/BatteryStatsManager;Landroid/os/Looper;Landroid/content/Context;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/util/WifiPermissionsUtil;)V

    move-object v2, v8

    iput-object v7, v15, Lcom/android/server/wifi/WifiInjector;->mWifiMulticastLockManager:Lcom/android/server/wifi/WifiMulticastLockManager;

    .line 644
    new-instance v1, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;

    iget-object v3, v15, Lcom/android/server/wifi/WifiInjector;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v5, v15, Lcom/android/server/wifi/WifiInjector;->mWifiHandlerThread:Landroid/os/HandlerThread;

    iget-object v6, v15, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    invoke-direct {v1, v2, v3, v5, v6}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;-><init>(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/WifiNative;Landroid/os/HandlerThread;Landroid/content/Context;)V

    iput-object v1, v15, Lcom/android/server/wifi/WifiInjector;->mApplicationQosPolicyRequestHandler:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;

    move-object/from16 v10, v62

    move-object/from16 v12, v65

    .line 648
    invoke-virtual {v12, v10}, Lcom/android/server/wifi/WifiNetworkSelector;->registerNetworkNominator(Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator;)V

    move-object/from16 v11, v63

    .line 649
    invoke-virtual {v12, v11}, Lcom/android/server/wifi/WifiNetworkSelector;->registerNetworkNominator(Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator;)V

    .line 651
    new-instance v1, Lcom/android/server/wifi/SimRequiredNotifier;

    iget-object v3, v15, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v5, v15, Lcom/android/server/wifi/WifiInjector;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v6, v15, Lcom/android/server/wifi/WifiInjector;->mWifiNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    invoke-direct {v1, v3, v5, v6}, Lcom/android/server/wifi/SimRequiredNotifier;-><init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/WifiNotificationManager;)V

    iput-object v1, v15, Lcom/android/server/wifi/WifiInjector;->mSimRequiredNotifier:Lcom/android/server/wifi/SimRequiredNotifier;

    .line 653
    new-instance v1, Lcom/android/server/wifi/WifiPulledAtomLogger;

    iget-object v3, v15, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    const-class v5, Landroid/app/StatsManager;

    .line 654
    invoke-virtual {v3, v5}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/StatsManager;

    iget-object v5, v15, Lcom/android/server/wifi/WifiInjector;->mWifiHandler:Lcom/android/server/wifi/RunnerHandler;

    iget-object v6, v15, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    invoke-direct {v1, v3, v5, v6, v15}, Lcom/android/server/wifi/WifiPulledAtomLogger;-><init>(Landroid/app/StatsManager;Landroid/os/Handler;Landroid/content/Context;Lcom/android/server/wifi/WifiInjector;)V

    iput-object v1, v15, Lcom/android/server/wifi/WifiInjector;->mWifiPulledAtomLogger:Lcom/android/server/wifi/WifiPulledAtomLogger;

    .line 656
    new-instance v1, Lcom/android/server/wifi/AfcLocationUtil;

    invoke-direct {v1}, Lcom/android/server/wifi/AfcLocationUtil;-><init>()V

    iput-object v1, v15, Lcom/android/server/wifi/WifiInjector;->mAfcLocationUtil:Lcom/android/server/wifi/AfcLocationUtil;

    .line 657
    new-instance v1, Lcom/android/server/wifi/AfcClient;

    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/BackgroundThread;->getHandler()Landroid/os/Handler;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/android/server/wifi/AfcClient;-><init>(Landroid/os/Handler;)V

    iput-object v1, v15, Lcom/android/server/wifi/WifiInjector;->mAfcClient:Lcom/android/server/wifi/AfcClient;

    .line 658
    new-instance v1, Landroid/net/wifi/WifiContext;

    iget-object v3, v15, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    const-string v5, "WifiService"

    .line 659
    invoke-virtual {v3, v5}, Landroid/net/wifi/WifiContext;->createAttributionContext(Ljava/lang/String;)Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/net/wifi/WifiContext;-><init>(Landroid/content/Context;)V

    iput-object v1, v15, Lcom/android/server/wifi/WifiInjector;->mContextWithAttributionTag:Landroid/net/wifi/WifiContext;

    .line 663
    new-instance v3, Lcom/android/server/wifi/AfcManager;

    invoke-direct {v3, v1, v15}, Lcom/android/server/wifi/AfcManager;-><init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiInjector;)V

    iput-object v3, v15, Lcom/android/server/wifi/WifiInjector;->mAfcManager:Lcom/android/server/wifi/AfcManager;

    .line 664
    new-instance v1, Lcom/android/server/wifi/b2b/WifiRoamingModeManager;

    iget-object v3, v15, Lcom/android/server/wifi/WifiInjector;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    new-instance v5, Lcom/android/server/wifi/WifiRoamingConfigStore;

    invoke-direct {v5, v4, v0}, Lcom/android/server/wifi/WifiRoamingConfigStore;-><init>(Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/WifiConfigStore;)V

    invoke-direct {v1, v3, v2, v5}, Lcom/android/server/wifi/b2b/WifiRoamingModeManager;-><init>(Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/WifiRoamingConfigStore;)V

    iput-object v1, v15, Lcom/android/server/wifi/WifiInjector;->mWifiRoamingModeManager:Lcom/android/server/wifi/b2b/WifiRoamingModeManager;

    .line 668
    new-instance v0, Lcom/android/server/wifi/TwtManager;

    iget-object v2, v15, Lcom/android/server/wifi/WifiInjector;->mCmiMonitor:Lcom/android/server/wifi/ClientModeImplMonitor;

    iget-object v3, v15, Lcom/android/server/wifi/WifiInjector;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v4, v15, Lcom/android/server/wifi/WifiInjector;->mWifiHandler:Lcom/android/server/wifi/RunnerHandler;

    iget-object v5, v15, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    const/16 v6, 0x8

    const/4 v7, 0x1

    move-object v1, v15

    invoke-direct/range {v0 .. v7}, Lcom/android/server/wifi/TwtManager;-><init>(Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/ClientModeImplMonitor;Lcom/android/server/wifi/WifiNative;Landroid/os/Handler;Lcom/android/server/wifi/Clock;II)V

    iput-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mTwtManager:Lcom/android/server/wifi/TwtManager;

    .line 670
    new-instance v0, Lcom/android/server/wifi/BackupRestoreController;

    iget-object v2, v1, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    move-object/from16 v3, v49

    invoke-direct {v0, v3, v2}, Lcom/android/server/wifi/BackupRestoreController;-><init>(Lcom/android/server/wifi/WifiSettingsBackupRestore;Lcom/android/server/wifi/Clock;)V

    iput-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mBackupRestoreController:Lcom/android/server/wifi/BackupRestoreController;

    .line 672
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_a15

    invoke-static {}, Lcom/android/wifi/x/com/android/internal/telephony/flags/Flags;->passCopiedCallStateList()Z

    move-result v0

    if-eqz v0, :cond_a15

    iget-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    .line 673
    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f020078

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_a15

    .line 674
    new-instance v0, Lcom/android/server/wifi/WifiVoipDetector;

    iget-object v2, v1, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v3, v1, Lcom/android/server/wifi/WifiInjector;->mWifiHandler:Lcom/android/server/wifi/RunnerHandler;

    move-object/from16 v8, v64

    invoke-direct {v0, v2, v3, v1, v8}, Lcom/android/server/wifi/WifiVoipDetector;-><init>(Landroid/content/Context;Landroid/os/Handler;Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/WifiCarrierInfoManager;)V

    iput-object v0, v1, Lcom/android/server/wifi/WifiInjector;->mWifiVoipDetector:Lcom/android/server/wifi/WifiVoipDetector;

    goto :goto_a18

    :cond_a15
    const/4 v9, 0x0

    .line 677
    iput-object v9, v1, Lcom/android/server/wifi/WifiInjector;->mWifiVoipDetector:Lcom/android/server/wifi/WifiVoipDetector;

    .line 679
    :goto_a18
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiInjector;->makeTelephonyManager()Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v0

    if-lez v0, :cond_a24

    const/4 v0, 0x1

    goto :goto_a25

    :cond_a24
    const/4 v0, 0x0

    :goto_a25
    iput-boolean v0, v1, Lcom/android/server/wifi/WifiInjector;->mHasActiveModem:Z

    return-void

    .line 303
    :cond_a28
    const-string v0, "WifiInjector was already created, use getInstance instead."

    invoke-static {v0}, Lcom/android/server/wifi/WifiInjector$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    .line 298
    :cond_a2f
    const-string v0, "WifiInjector should not be initialized with a null Context."

    invoke-static {v0}, Lcom/android/server/wifi/WifiInjector$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0
.end method

.method public static getInstance()Lcom/android/server/wifi/WifiInjector;
    .registers 1

    .line 697
    sget-object v0, Lcom/android/server/wifi/WifiInjector;->sWifiInjector:Lcom/android/server/wifi/WifiInjector;

    if-eqz v0, :cond_5

    return-object v0

    .line 698
    :cond_5
    const-string v0, "Attempted to retrieve a WifiInjector instance before constructor was called."

    invoke-static {v0}, Lcom/android/server/wifi/WifiInjector$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method private static makeBaseNetworkCapatibilitiesFilterBuilder()Landroid/net/NetworkCapabilities$Builder;
    .registers 2

    .line 122
    new-instance v0, Landroid/net/NetworkCapabilities$Builder;

    invoke-direct {v0}, Landroid/net/NetworkCapabilities$Builder;-><init>()V

    const/4 v1, 0x1

    .line 123
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addTransportType(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0xc

    .line 124
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0xb

    .line 125
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x12

    .line 126
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x14

    .line 127
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x15

    .line 128
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/high16 v1, 0x100000

    .line 129
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->setLinkUpstreamBandwidthKbps(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    .line 130
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->setLinkDownstreamBandwidthKbps(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    new-instance v1, Landroid/net/MatchAllNetworkSpecifier;

    invoke-direct {v1}, Landroid/net/MatchAllNetworkSpecifier;-><init>()V

    .line 131
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->setNetworkSpecifier(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    .line 132
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    if-eqz v1, :cond_46

    const/16 v1, 0x1c

    .line 133
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    :cond_46
    return-object v0
.end method

.method private static makeOemNetworkCapatibilitiesFilter()Landroid/net/NetworkCapabilities;
    .registers 2

    .line 146
    invoke-static {}, Lcom/android/server/wifi/WifiInjector;->makeBaseNetworkCapatibilitiesFilterBuilder()Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x16

    .line 147
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    .line 148
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    if-eqz v1, :cond_15

    const/16 v1, 0x1a

    .line 150
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    .line 152
    :cond_15
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public createBufferedReader(Ljava/lang/String;)Ljava/io/BufferedReader;
    .registers 3

    .line 1334
    new-instance p0, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/FileReader;

    invoke-direct {v0, p1}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    return-object p0
.end method

.method public enableVerboseLogging(ZZ)V
    .registers 5

    .line 709
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "enableVerboseLogging "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " hal "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiInjector"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 710
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiInjector;->mVerboseLoggingEnabled:Z

    .line 711
    iget-object v0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiLastResortWatchdog:Lcom/android/server/wifi/WifiLastResortWatchdog;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiLastResortWatchdog;->enableVerboseLogging(Z)V

    .line 712
    iget-object v0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiBackupRestore:Lcom/android/server/wifi/WifiBackupRestore;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiBackupRestore;->enableVerboseLogging(Z)V

    .line 713
    iget-object v0, p0, Lcom/android/server/wifi/WifiInjector;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/HalDeviceManager;->enableVerboseLogging(Z)V

    .line 714
    iget-object v0, p0, Lcom/android/server/wifi/WifiInjector;->mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/ScanRequestProxy;->enableVerboseLogging(Z)V

    .line 715
    iget-object v0, p0, Lcom/android/server/wifi/WifiInjector;->mInterfaceConflictManager:Lcom/android/server/wifi/InterfaceConflictManager;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/InterfaceConflictManager;->enableVerboseLogging(Z)V

    .line 716
    iget-object v0, p0, Lcom/android/server/wifi/WifiInjector;->mWakeupController:Lcom/android/server/wifi/WakeupController;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WakeupController;->enableVerboseLogging(Z)V

    .line 717
    iget-object v0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->enableVerboseLogging(Z)V

    .line 718
    invoke-static {p1}, Lcom/android/server/wifi/LogcatLog;->enableVerboseLogging(Z)V

    .line 719
    iget-object v0, p0, Lcom/android/server/wifi/WifiInjector;->mDppManager:Lcom/android/server/wifi/DppManager;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/DppManager;->enableVerboseLogging(Z)V

    .line 720
    iget-object v0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->enableVerboseLogging(Z)V

    .line 721
    iget-object v0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiPseudonymManager:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiPseudonymManager;->enableVerboseLogging(Z)V

    .line 722
    iget-object v0, p0, Lcom/android/server/wifi/WifiInjector;->mCountryCode:Lcom/android/server/wifi/WifiCountryCode;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiCountryCode;->enableVerboseLogging(Z)V

    .line 723
    iget-object v0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/wifi/WifiDiagnostics;->enableVerboseLogging(ZZ)V

    .line 724
    iget-object v0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiMonitor;->enableVerboseLogging(Z)V

    .line 725
    iget-object v0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/wifi/WifiNative;->enableVerboseLogging(ZZ)V

    .line 726
    iget-object p2, p0, Lcom/android/server/wifi/WifiInjector;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/WifiConfigManager;->enableVerboseLogging(Z)V

    .line 727
    iget-object p2, p0, Lcom/android/server/wifi/WifiInjector;->mPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/hotspot2/PasspointManager;->enableVerboseLogging(Z)V

    .line 728
    iget-object p2, p0, Lcom/android/server/wifi/WifiInjector;->mWifiNetworkFactory:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/WifiNetworkFactory;->enableVerboseLogging(Z)V

    .line 729
    iget-object p2, p0, Lcom/android/server/wifi/WifiInjector;->mMboOceController:Lcom/android/server/wifi/MboOceController;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/MboOceController;->enableVerboseLogging(Z)V

    .line 730
    iget-object p2, p0, Lcom/android/server/wifi/WifiInjector;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/WifiScoreCard;->enableVerboseLogging(Z)V

    .line 731
    iget-object p2, p0, Lcom/android/server/wifi/WifiInjector;->mWifiHealthMonitor:Lcom/android/server/wifi/WifiHealthMonitor;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/WifiHealthMonitor;->enableVerboseLogging(Z)V

    .line 732
    iget-object p2, p0, Lcom/android/server/wifi/WifiInjector;->mThroughputPredictor:Lcom/android/server/wifi/ThroughputPredictor;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/ThroughputPredictor;->enableVerboseLogging(Z)V

    .line 733
    iget-object p2, p0, Lcom/android/server/wifi/WifiInjector;->mWifiDataStall:Lcom/android/server/wifi/WifiDataStall;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/WifiDataStall;->enableVerboseLogging(Z)V

    .line 734
    iget-object p2, p0, Lcom/android/server/wifi/WifiInjector;->mNetworkPreEvaluationManager:Lcom/android/server/wifi/NetworkPreEvaluationManager;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/NetworkPreEvaluationManager;->enableVerboseLogging(Z)V

    .line 735
    iget-object p2, p0, Lcom/android/server/wifi/WifiInjector;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->enableVerboseLogging(Z)V

    .line 736
    iget-object p2, p0, Lcom/android/server/wifi/WifiInjector;->mThroughputScorer:Lcom/android/server/wifi/ThroughputScorer;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/ThroughputScorer;->enableVerboseLogging(Z)V

    .line 737
    iget-object p2, p0, Lcom/android/server/wifi/WifiInjector;->mWifiNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/WifiNetworkSelector;->enableVerboseLogging(Z)V

    .line 738
    iget-object p2, p0, Lcom/android/server/wifi/WifiInjector;->mMakeBeforeBreakManager:Lcom/android/server/wifi/MakeBeforeBreakManager;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/MakeBeforeBreakManager;->setVerboseLoggingEnabled(Z)V

    .line 739
    iget-object p2, p0, Lcom/android/server/wifi/WifiInjector;->mMultiInternetManager:Lcom/android/server/wifi/MultiInternetManager;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/MultiInternetManager;->setVerboseLoggingEnabled(Z)V

    .line 740
    iget-object p2, p0, Lcom/android/server/wifi/WifiInjector;->mBroadcastQueue:Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;->setVerboseLoggingEnabled(Z)V

    .line 741
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p2

    if-eqz p2, :cond_bc

    .line 742
    iget-object p2, p0, Lcom/android/server/wifi/WifiInjector;->mCoexManager:Lcom/android/server/wifi/coex/CoexManager;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/coex/CoexManager;->enableVerboseLogging(Z)V

    .line 744
    :cond_bc
    iget-object p2, p0, Lcom/android/server/wifi/WifiInjector;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->enableVerboseLogging(Z)V

    .line 745
    iget-object p2, p0, Lcom/android/server/wifi/WifiInjector;->mWifiDialogManager:Lcom/android/server/wifi/WifiDialogManager;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/WifiDialogManager;->enableVerboseLogging(Z)V

    .line 746
    iget-object p2, p0, Lcom/android/server/wifi/WifiInjector;->mExternalPnoScanRequestManager:Lcom/android/server/wifi/ExternalPnoScanRequestManager;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->enableVerboseLogging(Z)V

    .line 747
    iget-object p2, p0, Lcom/android/server/wifi/WifiInjector;->mMultiInternetWifiNetworkFactory:Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->enableVerboseLogging(Z)V

    .line 748
    iget-object p2, p0, Lcom/android/server/wifi/WifiInjector;->mWifiRoamingModeManager:Lcom/android/server/wifi/b2b/WifiRoamingModeManager;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/b2b/WifiRoamingModeManager;->enableVerboseLogging(Z)V

    .line 749
    iget-object p2, p0, Lcom/android/server/wifi/WifiInjector;->mWifiHandler:Lcom/android/server/wifi/RunnerHandler;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/RunnerHandler;->enableVerboseLogging(Z)V

    .line 750
    iget-object p2, p0, Lcom/android/server/wifi/WifiInjector;->mWifiApConfigStore:Lcom/android/server/wifi/WifiApConfigStore;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/WifiApConfigStore;->enableVerboseLogging(Z)V

    .line 751
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->enableVerboseLogging(Z)V

    return-void
.end method

.method public getActiveModeWarden()Lcom/android/server/wifi/ActiveModeWarden;
    .registers 1

    .line 811
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    return-object p0
.end method

.method public getAdaptiveConnectivityEnabledSettingObserver()Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;
    .registers 1

    .line 1255
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mAdaptiveConnectivityEnabledSettingObserver:Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;

    return-object p0
.end method

.method public getAfcClient()Lcom/android/server/wifi/AfcClient;
    .registers 1

    .line 1326
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mAfcClient:Lcom/android/server/wifi/AfcClient;

    return-object p0
.end method

.method public getAfcLocationUtil()Lcom/android/server/wifi/AfcLocationUtil;
    .registers 1

    .line 1322
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mAfcLocationUtil:Lcom/android/server/wifi/AfcLocationUtil;

    return-object p0
.end method

.method public getAfcManager()Lcom/android/server/wifi/AfcManager;
    .registers 1

    .line 1310
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mAfcManager:Lcom/android/server/wifi/AfcManager;

    return-object p0
.end method

.method public getAlarmManager()Landroid/app/AlarmManager;
    .registers 1

    .line 1364
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mAlarmManager:Landroid/app/AlarmManager;

    return-object p0
.end method

.method public getApplicationQosPolicyRequestHandler()Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;
    .registers 1

    .line 1349
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mApplicationQosPolicyRequestHandler:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;

    return-object p0
.end method

.method public getBackupRestoreController()Lcom/android/server/wifi/BackupRestoreController;
    .registers 1

    .line 1385
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mBackupRestoreController:Lcom/android/server/wifi/BackupRestoreController;

    return-object p0
.end method

.method public getBuildProperties()Lcom/android/server/wifi/BuildProperties;
    .registers 1

    .line 1298
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mBuildProperties:Lcom/android/server/wifi/BuildProperties;

    return-object p0
.end method

.method public getClock()Lcom/android/server/wifi/Clock;
    .registers 1

    .line 827
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    return-object p0
.end method

.method public getCoexManager()Lcom/android/server/wifi/coex/CoexManager;
    .registers 1

    .line 1109
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mCoexManager:Lcom/android/server/wifi/coex/CoexManager;

    return-object p0
.end method

.method public getConnectHelper()Lcom/android/server/wifi/ConnectHelper;
    .registers 1

    .line 1203
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mConnectHelper:Lcom/android/server/wifi/ConnectHelper;

    return-object p0
.end method

.method public getContext()Landroid/net/wifi/WifiContext;
    .registers 1

    .line 1314
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    return-object p0
.end method

.method public getDefaultClientModeManager()Lcom/android/server/wifi/DefaultClientModeManager;
    .registers 1

    .line 1302
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mDefaultClientModeManager:Lcom/android/server/wifi/DefaultClientModeManager;

    return-object p0
.end method

.method public getDeviceConfigFacade()Lcom/android/server/wifi/DeviceConfigFacade;
    .registers 1

    .line 1195
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    return-object p0
.end method

.method public getDppManager()Lcom/android/server/wifi/DppManager;
    .registers 1

    .line 883
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mDppManager:Lcom/android/server/wifi/DppManager;

    return-object p0
.end method

.method public getFrameworkFacade()Lcom/android/server/wifi/FrameworkFacade;
    .registers 1

    .line 775
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    return-object p0
.end method

.method public getHalDeviceManager()Lcom/android/server/wifi/HalDeviceManager;
    .registers 1

    .line 1086
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    return-object p0
.end method

.method public getInterfaceConflictManager()Lcom/android/server/wifi/InterfaceConflictManager;
    .registers 1

    .line 1280
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mInterfaceConflictManager:Lcom/android/server/wifi/InterfaceConflictManager;

    return-object p0
.end method

.method public getIpMemoryStore()Lcom/android/wifi/x/android/net/IpMemoryStore;
    .registers 2

    .line 1146
    iget-object v0, p0, Lcom/android/server/wifi/WifiInjector;->mIpMemoryStore:Lcom/android/wifi/x/android/net/IpMemoryStore;

    if-nez v0, :cond_c

    .line 1147
    iget-object v0, p0, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    invoke-static {v0}, Lcom/android/wifi/x/android/net/IpMemoryStore;->getMemoryStore(Landroid/content/Context;)Lcom/android/wifi/x/android/net/IpMemoryStore;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiInjector;->mIpMemoryStore:Lcom/android/wifi/x/android/net/IpMemoryStore;

    .line 1149
    :cond_c
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mIpMemoryStore:Lcom/android/wifi/x/android/net/IpMemoryStore;

    return-object p0
.end method

.method public getJavaRuntime()Ljava/lang/Runtime;
    .registers 1

    .line 1126
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object p0

    return-object p0
.end method

.method public getLastCallerInfoManager()Lcom/android/server/wifi/util/LastCallerInfoManager;
    .registers 1

    .line 1284
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mLastCallerInfoManager:Lcom/android/server/wifi/util/LastCallerInfoManager;

    return-object p0
.end method

.method public getMacAddressUtil()Lcom/android/server/wifi/MacAddressUtil;
    .registers 1

    .line 1079
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mMacAddressUtil:Lcom/android/server/wifi/MacAddressUtil;

    return-object p0
.end method

.method public getMainlineSupplicantAidlManager()Lcom/android/server/wifi/MainlineSupplicantAidlManager;
    .registers 1

    .line 1424
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mMainlineSupplicant:Lcom/android/server/wifi/MainlineSupplicantAidlManager;

    return-object p0
.end method

.method public getMakeBeforeBreakManager()Lcom/android/server/wifi/MakeBeforeBreakManager;
    .registers 1

    .line 1268
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mMakeBeforeBreakManager:Lcom/android/server/wifi/MakeBeforeBreakManager;

    return-object p0
.end method

.method public getMockWifiServiceUtil()Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;
    .registers 1

    .line 787
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mMockWifiModem:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    return-object p0
.end method

.method public getMultiInternetManager()Lcom/android/server/wifi/MultiInternetManager;
    .registers 1

    .line 1306
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mMultiInternetManager:Lcom/android/server/wifi/MultiInternetManager;

    return-object p0
.end method

.method public getMultiInternetWifiNetworkFactory()Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;
    .registers 1

    .line 1224
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mMultiInternetWifiNetworkFactory:Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;

    return-object p0
.end method

.method public getNl80211Native()Lcom/android/server/wifi/nl80211/Nl80211Native;
    .registers 1

    .line 1173
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    return-object p0
.end method

.method public getOemWifiNetworkFactory()Lcom/android/server/wifi/OemWifiNetworkFactory;
    .registers 1

    .line 1216
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mOemWifiNetworkFactory:Lcom/android/server/wifi/OemWifiNetworkFactory;

    return-object p0
.end method

.method public getOpenNetworkNotifier()Lcom/android/server/wifi/OpenNetworkNotifier;
    .registers 1

    .line 1272
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mOpenNetworkNotifier:Lcom/android/server/wifi/OpenNetworkNotifier;

    return-object p0
.end method

.method public getPairingConfigManager()Lcom/android/server/wifi/aware/PairingConfigManager;
    .registers 1

    .line 1419
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mPairingConfigManager:Lcom/android/server/wifi/aware/PairingConfigManager;

    return-object p0
.end method

.method public getPasspointManager()Lcom/android/server/wifi/hotspot2/PasspointManager;
    .registers 1

    .line 847
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

    return-object p0
.end method

.method public getPasspointNetworkNominateHelper()Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;
    .registers 1

    .line 1359
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mNominateHelper:Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;

    return-object p0
.end method

.method public getPasspointProvisionerHandlerThread()Landroid/os/HandlerThread;
    .registers 1

    .line 779
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mPasspointProvisionerHandlerThread:Landroid/os/HandlerThread;

    return-object p0
.end method

.method public getRestrictedWifiNetworkFactory()Lcom/android/server/wifi/RestrictedWifiNetworkFactory;
    .registers 1

    .line 1220
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mRestrictedWifiNetworkFactory:Lcom/android/server/wifi/RestrictedWifiNetworkFactory;

    return-object p0
.end method

.method public getRttServiceImpl()Lcom/android/server/wifi/rtt/RttServiceImpl;
    .registers 1

    .line 1376
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mRttServiceImpl:Lcom/android/server/wifi/rtt/RttServiceImpl;

    return-object p0
.end method

.method public getSarManager()Lcom/android/server/wifi/SarManager;
    .registers 1

    .line 807
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mSarManager:Lcom/android/server/wifi/SarManager;

    return-object p0
.end method

.method public getScanRequestProxy()Lcom/android/server/wifi/ScanRequestProxy;
    .registers 1

    .line 1122
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

    return-object p0
.end method

.method public getScoringParams()Lcom/android/server/wifi/ScoringParams;
    .registers 1

    .line 855
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    return-object p0
.end method

.method public getSelfRecovery()Lcom/android/server/wifi/SelfRecovery;
    .registers 1

    .line 1117
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mSelfRecovery:Lcom/android/server/wifi/SelfRecovery;

    return-object p0
.end method

.method public getSettingsConfigStore()Lcom/android/server/wifi/WifiSettingsConfigStore;
    .registers 1

    .line 1181
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    return-object p0
.end method

.method public getSimRequiredNotifier()Lcom/android/server/wifi/SimRequiredNotifier;
    .registers 1

    .line 1241
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mSimRequiredNotifier:Lcom/android/server/wifi/SimRequiredNotifier;

    return-object p0
.end method

.method public getSoftApBackupRestore()Lcom/android/server/wifi/SoftApBackupRestore;
    .registers 1

    .line 835
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mSoftApBackupRestore:Lcom/android/server/wifi/SoftApBackupRestore;

    return-object p0
.end method

.method public getSsidTranslator()Lcom/android/server/wifi/SsidTranslator;
    .registers 1

    .line 1294
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    return-object p0
.end method

.method public getTwtManager()Lcom/android/server/wifi/TwtManager;
    .registers 1

    .line 1372
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mTwtManager:Lcom/android/server/wifi/TwtManager;

    return-object p0
.end method

.method public getUntrustedWifiNetworkFactory()Lcom/android/server/wifi/UntrustedWifiNetworkFactory;
    .registers 1

    .line 1212
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mUntrustedWifiNetworkFactory:Lcom/android/server/wifi/UntrustedWifiNetworkFactory;

    return-object p0
.end method

.method public getUserManager()Landroid/os/UserManager;
    .registers 1

    .line 755
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mUserManager:Landroid/os/UserManager;

    return-object p0
.end method

.method public getWakeupController()Lcom/android/server/wifi/WakeupController;
    .registers 1

    .line 851
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWakeupController:Lcom/android/server/wifi/WakeupController;

    return-object p0
.end method

.method public getWepNetworkUsageController()Lcom/android/server/wifi/WepNetworkUsageController;
    .registers 1

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getWifiApConfigStore()Lcom/android/server/wifi/WifiApConfigStore;
    .registers 1

    .line 803
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiApConfigStore:Lcom/android/server/wifi/WifiApConfigStore;

    return-object p0
.end method

.method public getWifiBackupRestore()Lcom/android/server/wifi/WifiBackupRestore;
    .registers 1

    .line 831
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiBackupRestore:Lcom/android/server/wifi/WifiBackupRestore;

    return-object p0
.end method

.method public getWifiBlocklistMonitor()Lcom/android/server/wifi/WifiBlocklistMonitor;
    .registers 1

    .line 1153
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    return-object p0
.end method

.method public getWifiCarrierInfoManager()Lcom/android/server/wifi/WifiCarrierInfoManager;
    .registers 1

    .line 875
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    return-object p0
.end method

.method public getWifiConfigManager()Lcom/android/server/wifi/WifiConfigManager;
    .registers 1

    .line 843
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    return-object p0
.end method

.method public getWifiConnectivityManager()Lcom/android/server/wifi/WifiConnectivityManager;
    .registers 1

    .line 1199
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    return-object p0
.end method

.method public getWifiCountryCode()Lcom/android/server/wifi/WifiCountryCode;
    .registers 1

    .line 799
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mCountryCode:Lcom/android/server/wifi/WifiCountryCode;

    return-object p0
.end method

.method public getWifiDataStall()Lcom/android/server/wifi/WifiDataStall;
    .registers 1

    .line 1130
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiDataStall:Lcom/android/server/wifi/WifiDataStall;

    return-object p0
.end method

.method public getWifiDeviceStateChangeManager()Lcom/android/server/wifi/WifiDeviceStateChangeManager;
    .registers 1

    .line 1354
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiDeviceStateChangeManager:Lcom/android/server/wifi/WifiDeviceStateChangeManager;

    return-object p0
.end method

.method public getWifiDiagnostics()Lcom/android/server/wifi/WifiDiagnostics;
    .registers 1

    .line 1228
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

    return-object p0
.end method

.method public getWifiDialogManager()Lcom/android/server/wifi/WifiDialogManager;
    .registers 1

    .line 1289
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiDialogManager:Lcom/android/server/wifi/WifiDialogManager;

    return-object p0
.end method

.method public getWifiGlobals()Lcom/android/server/wifi/WifiGlobals;
    .registers 1

    .line 1237
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    return-object p0
.end method

.method public getWifiHandlerLocalLog()Lcom/android/wifi/x/android/util/LocalLog;
    .registers 1

    .line 1339
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiHandlerLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    return-object p0
.end method

.method public getWifiHandlerThread()Landroid/os/HandlerThread;
    .registers 1

    .line 783
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiHandlerThread:Landroid/os/HandlerThread;

    return-object p0
.end method

.method public getWifiHealthMonitor()Lcom/android/server/wifi/WifiHealthMonitor;
    .registers 1

    .line 1177
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiHealthMonitor:Lcom/android/server/wifi/WifiHealthMonitor;

    return-object p0
.end method

.method public getWifiKeyStore()Lcom/android/server/wifi/WifiKeyStore;
    .registers 1

    .line 1344
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiKeyStore:Lcom/android/server/wifi/WifiKeyStore;

    return-object p0
.end method

.method public getWifiLastResortWatchdog()Lcom/android/server/wifi/WifiLastResortWatchdog;
    .registers 1

    .line 823
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiLastResortWatchdog:Lcom/android/server/wifi/WifiLastResortWatchdog;

    return-object p0
.end method

.method public getWifiLockManager()Lcom/android/server/wifi/WifiLockManager;
    .registers 1

    .line 819
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mLockManager:Lcom/android/server/wifi/WifiLockManager;

    return-object p0
.end method

.method public getWifiMetrics()Lcom/android/server/wifi/WifiMetrics;
    .registers 1

    .line 759
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    return-object p0
.end method

.method public getWifiMonitor()Lcom/android/server/wifi/WifiMonitor;
    .registers 1

    .line 1096
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    return-object p0
.end method

.method public getWifiMulticastLockManager()Lcom/android/server/wifi/WifiMulticastLockManager;
    .registers 1

    .line 839
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiMulticastLockManager:Lcom/android/server/wifi/WifiMulticastLockManager;

    return-object p0
.end method

.method public getWifiNative()Lcom/android/server/wifi/WifiNative;
    .registers 1

    .line 1091
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    return-object p0
.end method

.method public getWifiNetworkFactory()Lcom/android/server/wifi/WifiNetworkFactory;
    .registers 1

    .line 1208
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiNetworkFactory:Lcom/android/server/wifi/WifiNetworkFactory;

    return-object p0
.end method

.method public getWifiNetworkSuggestionsManager()Lcom/android/server/wifi/WifiNetworkSuggestionsManager;
    .registers 1

    .line 1142
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    return-object p0
.end method

.method public getWifiNotificationManager()Lcom/android/server/wifi/WifiNotificationManager;
    .registers 1

    .line 1276
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    return-object p0
.end method

.method public getWifiP2pConnection()Lcom/android/server/wifi/WifiP2pConnection;
    .registers 1

    .line 1232
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiP2pConnection:Lcom/android/server/wifi/WifiP2pConnection;

    return-object p0
.end method

.method public getWifiP2pMetrics()Lcom/android/server/wifi/p2p/WifiP2pMetrics;
    .registers 1

    .line 763
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiP2pMetrics:Lcom/android/server/wifi/p2p/WifiP2pMetrics;

    return-object p0
.end method

.method public getWifiP2pMonitor()Lcom/android/server/wifi/p2p/WifiP2pMonitor;
    .registers 1

    .line 1113
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiP2pMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    return-object p0
.end method

.method public getWifiP2pNative()Lcom/android/server/wifi/p2p/WifiP2pNative;
    .registers 1

    .line 1101
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiP2pNative:Lcom/android/server/wifi/p2p/WifiP2pNative;

    return-object p0
.end method

.method public getWifiPermissionsUtil()Lcom/android/server/wifi/util/WifiPermissionsUtil;
    .registers 1

    .line 1071
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    return-object p0
.end method

.method public getWifiPermissionsWrapper()Lcom/android/server/wifi/util/WifiPermissionsWrapper;
    .registers 1

    .line 1075
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    return-object p0
.end method

.method public getWifiPseudonymManager()Lcom/android/server/wifi/WifiPseudonymManager;
    .registers 1

    .line 879
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiPseudonymManager:Lcom/android/server/wifi/WifiPseudonymManager;

    return-object p0
.end method

.method public getWifiPulledAtomLogger()Lcom/android/server/wifi/WifiPulledAtomLogger;
    .registers 1

    .line 1138
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiPulledAtomLogger:Lcom/android/server/wifi/WifiPulledAtomLogger;

    return-object p0
.end method

.method public getWifiRoamingModeManager()Lcom/android/server/wifi/b2b/WifiRoamingModeManager;
    .registers 1

    .line 1368
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiRoamingModeManager:Lcom/android/server/wifi/b2b/WifiRoamingModeManager;

    return-object p0
.end method

.method public getWifiScanAlwaysAvailableSettingsCompatibility()Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;
    .registers 1

    .line 1191
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiScanAlwaysAvailableSettingsCompatibility:Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;

    return-object p0
.end method

.method public declared-synchronized getWifiScanner()Landroid/net/wifi/WifiScanner;
    .registers 3

    monitor-enter p0

    .line 1014
    :try_start_1
    iget-object v0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiScanner:Landroid/net/wifi/WifiScanner;

    if-nez v0, :cond_14

    .line 1015
    iget-object v0, p0, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    const-class v1, Landroid/net/wifi/WifiScanner;

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiScanner;

    iput-object v0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiScanner:Landroid/net/wifi/WifiScanner;

    goto :goto_14

    :catchall_12
    move-exception v0

    goto :goto_18

    .line 1017
    :cond_14
    :goto_14
    iget-object v0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiScanner:Landroid/net/wifi/WifiScanner;
    :try_end_16
    .catchall {:try_start_1 .. :try_end_16} :catchall_12

    monitor-exit p0

    return-object v0

    :goto_18
    :try_start_18
    monitor-exit p0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_12

    throw v0
.end method

.method public getWifiScoreCard()Lcom/android/server/wifi/WifiScoreCard;
    .registers 1

    .line 859
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    return-object p0
.end method

.method public getWifiSettingsBackupRestore()Lcom/android/server/wifi/WifiSettingsBackupRestore;
    .registers 1

    .line 1186
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiSettingsBackupRestore:Lcom/android/server/wifi/WifiSettingsBackupRestore;

    return-object p0
.end method

.method public getWifiSettingsStore()Lcom/android/server/wifi/WifiSettingsStore;
    .registers 1

    .line 815
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mSettingsStore:Lcom/android/server/wifi/WifiSettingsStore;

    return-object p0
.end method

.method public getWifiThreadRunner()Lcom/android/server/wifi/WifiThreadRunner;
    .registers 1

    .line 1162
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    return-object p0
.end method

.method public getWifiTrafficPoller()Lcom/android/server/wifi/WifiTrafficPoller;
    .registers 1

    .line 795
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiTrafficPoller:Lcom/android/server/wifi/WifiTrafficPoller;

    return-object p0
.end method

.method public getWifiVoipDetector()Lcom/android/server/wifi/WifiVoipDetector;
    .registers 1

    .line 1390
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiVoipDetector:Lcom/android/server/wifi/WifiVoipDetector;

    return-object p0
.end method

.method public hasActiveModem()Z
    .registers 1

    .line 1397
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiInjector;->mHasActiveModem:Z

    return p0
.end method

.method public isVerboseLoggingEnabled()Z
    .registers 1

    .line 1404
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiInjector;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method public makeBroadcastOptions()Landroid/app/BroadcastOptions;
    .registers 1

    .line 1264
    invoke-static {}, Landroid/app/BroadcastOptions;->makeBasic()Landroid/app/BroadcastOptions;

    move-result-object p0

    return-object p0
.end method

.method public makeClientModeImpl(Ljava/lang/String;Lcom/android/server/wifi/ConcreteClientModeManager;Z)Lcom/android/server/wifi/ClientModeImpl;
    .registers 73

    move-object/from16 v0, p0

    .line 928
    new-instance v5, Lcom/android/server/wifi/ExtendedWifiInfo;

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    move-object/from16 v12, p1

    invoke-direct {v5, v1, v12}, Lcom/android/server/wifi/ExtendedWifiInfo;-><init>(Lcom/android/server/wifi/WifiGlobals;Ljava/lang/String;)V

    .line 929
    new-instance v6, Lcom/android/server/wifi/SupplicantStateTracker;

    iget-object v7, v0, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v8, v0, Lcom/android/server/wifi/WifiInjector;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object v9, v0, Lcom/android/server/wifi/WifiInjector;->mBatteryStats:Landroid/os/BatteryStatsManager;

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mWifiHandlerThread:Landroid/os/HandlerThread;

    .line 930
    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v10

    iget-object v11, v0, Lcom/android/server/wifi/WifiInjector;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v14, v0, Lcom/android/server/wifi/WifiInjector;->mBroadcastQueue:Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;

    move-object/from16 v13, p2

    invoke-direct/range {v6 .. v14}, Lcom/android/server/wifi/SupplicantStateTracker;-><init>(Landroid/content/Context;Lcom/android/server/wifi/WifiConfigManager;Landroid/os/BatteryStatsManager;Landroid/os/Looper;Lcom/android/server/wifi/WifiMonitor;Ljava/lang/String;Lcom/android/server/wifi/ClientModeManager;Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;)V

    move/from16 v1, p3

    move-object v2, v6

    .line 932
    invoke-virtual {v2, v1}, Lcom/android/server/wifi/SupplicantStateTracker;->enableVerboseLogging(Z)V

    .line 933
    new-instance v3, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;

    iget-object v4, v0, Lcom/android/server/wifi/WifiInjector;->mWifiUsabilityClassifierFactory:Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityClassifierFactory;

    new-instance v6, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorerHelper;

    invoke-direct {v6}, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorerHelper;-><init>()V

    invoke-direct {v3, v4, v6}, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;-><init>(Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityClassifierFactory;Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorerHelper;)V

    .line 935
    new-instance v23, Lcom/android/server/wifi/ClientModeImpl;

    iget-object v4, v0, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v6, v0, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v7, v0, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    iget-object v8, v0, Lcom/android/server/wifi/WifiInjector;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    iget-object v9, v0, Lcom/android/server/wifi/WifiInjector;->mWifiStateTracker:Lcom/android/server/wifi/WifiStateTracker;

    iget-object v10, v0, Lcom/android/server/wifi/WifiInjector;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    iget-object v11, v0, Lcom/android/server/wifi/WifiInjector;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object v12, v0, Lcom/android/server/wifi/WifiInjector;->mPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

    iget-object v13, v0, Lcom/android/server/wifi/WifiInjector;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v14, v0, Lcom/android/server/wifi/WifiInjector;->mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

    iget-object v15, v0, Lcom/android/server/wifi/WifiInjector;->mWifiDataStall:Lcom/android/server/wifi/WifiDataStall;

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    move-object/from16 v16, v1

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    move-object/from16 v17, v1

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    move-object/from16 v18, v1

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mWifiHealthMonitor:Lcom/android/server/wifi/WifiHealthMonitor;

    move-object/from16 v19, v1

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mThroughputPredictor:Lcom/android/server/wifi/ThroughputPredictor;

    move-object/from16 v20, v1

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    move-object/from16 v21, v1

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

    move-object/from16 v22, v1

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    move-object/from16 v24, v1

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    move-object/from16 v25, v1

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mConnectionFailureNotifier:Lcom/android/server/wifi/ConnectionFailureNotifier;

    move-object/from16 v26, v23

    sget-object v23, Lcom/android/server/wifi/WifiInjector;->REGULAR_NETWORK_CAPABILITIES_FILTER:Landroid/net/NetworkCapabilities;

    move-object/from16 v27, v1

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mWifiNetworkFactory:Lcom/android/server/wifi/WifiNetworkFactory;

    move-object/from16 v28, v1

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mUntrustedWifiNetworkFactory:Lcom/android/server/wifi/UntrustedWifiNetworkFactory;

    move-object/from16 v29, v1

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mOemWifiNetworkFactory:Lcom/android/server/wifi/OemWifiNetworkFactory;

    move-object/from16 v30, v1

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mRestrictedWifiNetworkFactory:Lcom/android/server/wifi/RestrictedWifiNetworkFactory;

    move-object/from16 v31, v1

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mMultiInternetManager:Lcom/android/server/wifi/MultiInternetManager;

    move-object/from16 v32, v1

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mWifiLastResortWatchdog:Lcom/android/server/wifi/WifiLastResortWatchdog;

    move-object/from16 v33, v1

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mWakeupController:Lcom/android/server/wifi/WakeupController;

    move-object/from16 v34, v1

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mLockManager:Lcom/android/server/wifi/WifiLockManager;

    move-object/from16 v35, v1

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    move-object/from16 v36, v1

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mWifiHandlerThread:Landroid/os/HandlerThread;

    .line 945
    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v37

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    move-object/from16 v38, v1

    new-instance v1, Lcom/android/server/wifi/WrongPasswordNotifier;

    move-object/from16 v40, v2

    iget-object v2, v0, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    move-object/from16 v39, v3

    iget-object v3, v0, Lcom/android/server/wifi/WifiInjector;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    move-object/from16 v41, v4

    iget-object v4, v0, Lcom/android/server/wifi/WifiInjector;->mWifiNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    invoke-direct {v1, v2, v3, v4}, Lcom/android/server/wifi/WrongPasswordNotifier;-><init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/WifiNotificationManager;)V

    iget-object v2, v0, Lcom/android/server/wifi/WifiInjector;->mWifiTrafficPoller:Lcom/android/server/wifi/WifiTrafficPoller;

    iget-object v3, v0, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    .line 948
    invoke-virtual {v3}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v42

    iget-object v3, v0, Lcom/android/server/wifi/WifiInjector;->mBatteryStats:Landroid/os/BatteryStatsManager;

    iget-object v4, v0, Lcom/android/server/wifi/WifiInjector;->mMboOceController:Lcom/android/server/wifi/MboOceController;

    move-object/from16 v50, v1

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    move-object/from16 v47, v1

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mWifiPseudonymManager:Lcom/android/server/wifi/WifiPseudonymManager;

    new-instance v44, Lcom/android/server/wifi/EapFailureNotifier;

    move-object/from16 v51, v1

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    move-object/from16 v45, v1

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    move-object/from16 v46, v1

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mWifiNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    move-object/from16 v48, v1

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    move-object/from16 v49, v1

    invoke-direct/range {v44 .. v49}, Lcom/android/server/wifi/EapFailureNotifier;-><init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/WifiCarrierInfoManager;Lcom/android/server/wifi/WifiNotificationManager;Lcom/android/server/wifi/WifiGlobals;)V

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mSimRequiredNotifier:Lcom/android/server/wifi/SimRequiredNotifier;

    new-instance v46, Lcom/android/server/wifi/WifiScoreReport;

    move-object/from16 v45, v2

    iget-object v2, v0, Lcom/android/server/wifi/WifiInjector;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    move-object/from16 v48, v3

    iget-object v3, v0, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    move-object/from16 v49, v4

    iget-object v4, v0, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    move-object/from16 v52, v6

    iget-object v6, v0, Lcom/android/server/wifi/WifiInjector;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    move-object/from16 v53, v7

    iget-object v7, v0, Lcom/android/server/wifi/WifiInjector;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    move-object/from16 v54, v8

    iget-object v8, v0, Lcom/android/server/wifi/WifiInjector;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    move-object/from16 v55, v9

    iget-object v9, v0, Lcom/android/server/wifi/WifiInjector;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    move-object/from16 v56, v10

    iget-object v10, v0, Lcom/android/server/wifi/WifiInjector;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    move-object/from16 v57, v11

    iget-object v11, v0, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    move-object/from16 v58, v12

    iget-object v12, v0, Lcom/android/server/wifi/WifiInjector;->mAdaptiveConnectivityEnabledSettingObserver:Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;

    move-object/from16 v59, v14

    iget-object v14, v0, Lcom/android/server/wifi/WifiInjector;->mExternalScoreUpdateObserverProxy:Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;

    move-object/from16 v60, v15

    iget-object v15, v0, Lcom/android/server/wifi/WifiInjector;->mSettingsStore:Lcom/android/server/wifi/WifiSettingsStore;

    move-object/from16 v61, v1

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    move-object/from16 v62, v1

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    move-object/from16 v63, v1

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    move-object/from16 v64, v1

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    move-object/from16 v65, v1

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mConnectedScorerHelper:Lcom/android/server/wifi/ConnectedScorerHelper;

    move-object/from16 v66, v1

    iget-object v1, v0, Lcom/android/server/wifi/WifiInjector;->mNetworkPreEvaluationManager:Lcom/android/server/wifi/NetworkPreEvaluationManager;

    move-object/from16 v68, v25

    move-object/from16 v25, v16

    move-object/from16 v16, v62

    move-object/from16 v62, v50

    move-object/from16 v50, v35

    move-object/from16 v35, v27

    move-object/from16 v27, v17

    move-object/from16 v17, v63

    move-object/from16 v63, v45

    move-object/from16 v45, v31

    move-object/from16 v31, v21

    move-object/from16 v21, v39

    move-object/from16 v39, v26

    move-object/from16 v26, v30

    move-object/from16 v30, v20

    move-object/from16 v20, v66

    move-wide/from16 v66, v42

    move-object/from16 v42, v61

    move-object/from16 v61, v38

    move-object/from16 v38, v29

    move-object/from16 v29, v19

    move-object/from16 v19, v65

    move-object/from16 v65, v49

    move-object/from16 v49, v34

    move-object/from16 v34, v68

    move-object/from16 v68, v22

    move-object/from16 v22, v1

    move-object/from16 v1, v46

    move-object/from16 v46, v32

    move-object/from16 v32, v68

    move-object/from16 v43, v51

    move-object/from16 v51, v36

    move-object/from16 v36, v28

    move-object/from16 v28, v18

    move-object/from16 v18, v64

    move-object/from16 v64, v48

    move-object/from16 v48, v33

    move-object/from16 v33, v24

    move-object/from16 v24, v13

    move-object/from16 v13, p1

    invoke-direct/range {v1 .. v22}, Lcom/android/server/wifi/WifiScoreReport;-><init>(Lcom/android/server/wifi/ScoringParams;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/ExtendedWifiInfo;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiBlocklistMonitor;Lcom/android/server/wifi/WifiThreadRunner;Lcom/android/server/wifi/WifiScoreCard;Lcom/android/server/wifi/DeviceConfigFacade;Landroid/content/Context;Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;Ljava/lang/String;Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;Lcom/android/server/wifi/WifiSettingsStore;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/ConnectedScorerHelper;Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;Lcom/android/server/wifi/NetworkPreEvaluationManager;)V

    move-object/from16 v19, v5

    iget-object v2, v0, Lcom/android/server/wifi/WifiInjector;->mWifiP2pConnection:Lcom/android/server/wifi/WifiP2pConnection;

    iget-object v3, v0, Lcom/android/server/wifi/WifiInjector;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    iget-object v4, v0, Lcom/android/server/wifi/WifiInjector;->mCmiMonitor:Lcom/android/server/wifi/ClientModeImplMonitor;

    iget-object v5, v0, Lcom/android/server/wifi/WifiInjector;->mBroadcastQueue:Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;

    iget-object v6, v0, Lcom/android/server/wifi/WifiInjector;->mWifiNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

    move-object/from16 v18, v32

    move-object/from16 v32, v51

    move-object/from16 v51, v4

    move-object/from16 v4, v54

    .line 961
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->makeTelephonyManager()Landroid/telephony/TelephonyManager;

    move-result-object v54

    iget-object v7, v0, Lcom/android/server/wifi/WifiInjector;->mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    iget-object v8, v0, Lcom/android/server/wifi/WifiInjector;->mWifiNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    iget-object v9, v0, Lcom/android/server/wifi/WifiInjector;->mWifiConnectivityHelper:Lcom/android/server/wifi/WifiConnectivityHelper;

    iget-object v10, v0, Lcom/android/server/wifi/WifiInjector;->mNetworkPreEvaluationManager:Lcom/android/server/wifi/NetworkPreEvaluationManager;

    move-object/from16 v11, v58

    move-object/from16 v58, v8

    move-object v8, v11

    move-object/from16 v12, v25

    move-object/from16 v13, v27

    move-object/from16 v14, v28

    move-object/from16 v15, v29

    move-object/from16 v16, v30

    move-object/from16 v17, v31

    move-object/from16 v20, v33

    move-object/from16 v21, v34

    move-object/from16 v22, v35

    move-object/from16 v33, v37

    move-object/from16 v25, v38

    move-object/from16 v27, v45

    move-object/from16 v28, v46

    move-object/from16 v29, v48

    move-object/from16 v30, v49

    move-object/from16 v31, v50

    move-object/from16 v11, v60

    move-object/from16 v34, v61

    move-object/from16 v35, v62

    move-wide/from16 v37, v66

    move-object/from16 v49, p1

    move-object/from16 v50, p2

    move-object/from16 v46, v1

    move-object/from16 v48, v3

    move-object/from16 v60, v10

    move-object/from16 v1, v41

    move-object/from16 v45, v42

    move-object/from16 v42, v47

    move-object/from16 v3, v53

    move-object/from16 v10, v59

    move-object/from16 v41, v65

    move-object/from16 v47, v2

    move-object/from16 v53, v6

    move-object/from16 v59, v9

    move-object/from16 v9, v24

    move-object/from16 v24, v36

    move-object/from16 v2, v52

    move-object/from16 v6, v56

    move-object/from16 v36, v63

    move-object/from16 v52, v5

    move-object/from16 v56, v7

    move-object/from16 v5, v55

    move-object/from16 v7, v57

    move/from16 v57, p3

    move-object/from16 v55, v0

    move-object/from16 v0, v39

    move-object/from16 v39, v64

    invoke-direct/range {v0 .. v60}, Lcom/android/server/wifi/ClientModeImpl;-><init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiScoreCard;Lcom/android/server/wifi/WifiStateTracker;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/hotspot2/PasspointManager;Lcom/android/server/wifi/WifiMonitor;Lcom/android/server/wifi/WifiDiagnostics;Lcom/android/server/wifi/WifiDataStall;Lcom/android/server/wifi/ScoringParams;Lcom/android/server/wifi/WifiThreadRunner;Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Lcom/android/server/wifi/WifiHealthMonitor;Lcom/android/server/wifi/ThroughputPredictor;Lcom/android/server/wifi/DeviceConfigFacade;Lcom/android/server/wifi/ScanRequestProxy;Lcom/android/server/wifi/ExtendedWifiInfo;Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/WifiBlocklistMonitor;Lcom/android/server/wifi/ConnectionFailureNotifier;Landroid/net/NetworkCapabilities;Lcom/android/server/wifi/WifiNetworkFactory;Lcom/android/server/wifi/UntrustedWifiNetworkFactory;Lcom/android/server/wifi/OemWifiNetworkFactory;Lcom/android/server/wifi/RestrictedWifiNetworkFactory;Lcom/android/server/wifi/MultiInternetManager;Lcom/android/server/wifi/WifiLastResortWatchdog;Lcom/android/server/wifi/WakeupController;Lcom/android/server/wifi/WifiLockManager;Lcom/android/server/wifi/FrameworkFacade;Landroid/os/Looper;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WrongPasswordNotifier;Lcom/android/server/wifi/WifiTrafficPoller;JLandroid/os/BatteryStatsManager;Lcom/android/server/wifi/SupplicantStateTracker;Lcom/android/server/wifi/MboOceController;Lcom/android/server/wifi/WifiCarrierInfoManager;Lcom/android/server/wifi/WifiPseudonymManager;Lcom/android/server/wifi/EapFailureNotifier;Lcom/android/server/wifi/SimRequiredNotifier;Lcom/android/server/wifi/WifiScoreReport;Lcom/android/server/wifi/WifiP2pConnection;Lcom/android/server/wifi/WifiGlobals;Ljava/lang/String;Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ClientModeImplMonitor;Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;Lcom/android/server/wifi/WifiNetworkSelector;Landroid/telephony/TelephonyManager;Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/WifiSettingsConfigStore;ZLcom/android/server/wifi/WifiNotificationManager;Lcom/android/server/wifi/WifiConnectivityHelper;Lcom/android/server/wifi/NetworkPreEvaluationManager;)V

    return-object v0
.end method

.method public makeClientModeManager(Lcom/android/server/wifi/ActiveModeManager$Listener;Landroid/os/WorkSource;Lcom/android/server/wifi/ActiveModeManager$ClientRole;Z)Lcom/android/server/wifi/ConcreteClientModeManager;
    .registers 23

    move-object/from16 v8, p0

    .line 987
    new-instance v0, Lcom/android/server/wifi/ConcreteClientModeManager;

    iget-object v1, v8, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v2, v8, Lcom/android/server/wifi/WifiInjector;->mWifiHandlerThread:Landroid/os/HandlerThread;

    .line 988
    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    iget-object v3, v8, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    iget-object v4, v8, Lcom/android/server/wifi/WifiInjector;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v6, v8, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v7, v8, Lcom/android/server/wifi/WifiInjector;->mWakeupController:Lcom/android/server/wifi/WakeupController;

    iget-object v9, v8, Lcom/android/server/wifi/WifiInjector;->mSelfRecovery:Lcom/android/server/wifi/SelfRecovery;

    iget-object v10, v8, Lcom/android/server/wifi/WifiInjector;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    iget-object v11, v8, Lcom/android/server/wifi/WifiInjector;->mDefaultClientModeManager:Lcom/android/server/wifi/DefaultClientModeManager;

    .line 991
    invoke-virtual {v3}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v12

    iget-object v5, v8, Lcom/android/server/wifi/WifiInjector;->mBroadcastQueue:Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;

    move-object/from16 v14, p2

    move-object/from16 v15, p3

    move/from16 v17, p4

    move-object/from16 v16, v5

    move-object/from16 v5, p1

    invoke-direct/range {v0 .. v17}, Lcom/android/server/wifi/ConcreteClientModeManager;-><init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/ActiveModeManager$Listener;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WakeupController;Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/SelfRecovery;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/DefaultClientModeManager;JLandroid/os/WorkSource;Lcom/android/server/wifi/ActiveModeManager$ClientRole;Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;Z)V

    return-object v0
.end method

.method public makeImsiPrivacyProtectionExemptionStoreData(Lcom/android/server/wifi/ImsiPrivacyProtectionExemptionStoreData$DataSource;)Lcom/android/server/wifi/ImsiPrivacyProtectionExemptionStoreData;
    .registers 2

    .line 1049
    new-instance p0, Lcom/android/server/wifi/ImsiPrivacyProtectionExemptionStoreData;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/ImsiPrivacyProtectionExemptionStoreData;-><init>(Lcom/android/server/wifi/ImsiPrivacyProtectionExemptionStoreData$DataSource;)V

    return-object p0
.end method

.method public makeLog(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog;
    .registers 2

    .line 1005
    new-instance p0, Lcom/android/server/wifi/LogcatLog;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/LogcatLog;-><init>(Ljava/lang/String;)V

    return-object p0
.end method

.method public makeNetdWrapper()Lcom/android/server/wifi/util/NetdWrapper;
    .registers 5

    .line 1166
    iget-object v0, p0, Lcom/android/server/wifi/WifiInjector;->mNetdWrapper:Lcom/android/server/wifi/util/NetdWrapper;

    if-nez v0, :cond_18

    .line 1167
    new-instance v0, Lcom/android/server/wifi/util/NetdWrapper;

    iget-object v1, p0, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    new-instance v2, Landroid/os/Handler;

    iget-object v3, p0, Lcom/android/server/wifi/WifiInjector;->mWifiHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v3}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/util/NetdWrapper;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/android/server/wifi/WifiInjector;->mNetdWrapper:Lcom/android/server/wifi/util/NetdWrapper;

    .line 1169
    :cond_18
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mNetdWrapper:Lcom/android/server/wifi/util/NetdWrapper;

    return-object p0
.end method

.method public makeNetworkRequestStoreData(Lcom/android/server/wifi/NetworkRequestStoreData$DataSource;)Lcom/android/server/wifi/NetworkRequestStoreData;
    .registers 2

    .line 1025
    new-instance p0, Lcom/android/server/wifi/NetworkRequestStoreData;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/NetworkRequestStoreData;-><init>(Lcom/android/server/wifi/NetworkRequestStoreData$DataSource;)V

    return-object p0
.end method

.method public makeNetworkSuggestionStoreData(Lcom/android/server/wifi/NetworkSuggestionStoreData$DataSource;)Lcom/android/server/wifi/NetworkSuggestionStoreData;
    .registers 3

    .line 1033
    new-instance v0, Lcom/android/server/wifi/NetworkSuggestionStoreData;

    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-direct {v0, p1, p0}, Lcom/android/server/wifi/NetworkSuggestionStoreData;-><init>(Lcom/android/server/wifi/NetworkSuggestionStoreData$DataSource;Lcom/android/server/wifi/util/WifiPermissionsUtil;)V

    return-object v0
.end method

.method public makeScanOnlyModeImpl(Ljava/lang/String;)Lcom/android/server/wifi/ScanOnlyModeImpl;
    .registers 5

    .line 996
    new-instance v0, Lcom/android/server/wifi/ScanOnlyModeImpl;

    iget-object v1, p0, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-direct {v0, v1, v2, p0, p1}, Lcom/android/server/wifi/ScanOnlyModeImpl;-><init>(JLcom/android/server/wifi/WifiNative;Ljava/lang/String;)V

    return-object v0
.end method

.method public makeSharedSoftApStoreData(Lcom/android/server/wifi/SoftApStoreData$DataSource;)Lcom/android/server/wifi/SoftApStoreData;
    .registers 4

    .line 1057
    new-instance v0, Lcom/android/server/wifi/SoftApStoreData$SharedStoreData;

    iget-object v1, p0, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mSettingsMigrationDataHolder:Lcom/android/server/wifi/util/SettingsMigrationDataHolder;

    invoke-direct {v0, v1, p0, p1}, Lcom/android/server/wifi/SoftApStoreData$SharedStoreData;-><init>(Landroid/content/Context;Lcom/android/server/wifi/util/SettingsMigrationDataHolder;Lcom/android/server/wifi/SoftApStoreData$DataSource;)V

    return-object v0
.end method

.method public makeSoftApManager(Lcom/android/server/wifi/ActiveModeManager$Listener;Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;Lcom/android/server/wifi/SoftApModeConfiguration;Landroid/os/WorkSource;Lcom/android/server/wifi/ActiveModeManager$SoftApRole;Z)Lcom/android/server/wifi/SoftApManager;
    .registers 30

    move-object/from16 v5, p0

    .line 910
    new-instance v0, Lcom/android/server/wifi/SoftApManager;

    iget-object v1, v5, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v2, v5, Lcom/android/server/wifi/WifiInjector;->mWifiHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    iget-object v3, v5, Lcom/android/server/wifi/WifiInjector;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v4, v5, Lcom/android/server/wifi/WifiInjector;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v6, v5, Lcom/android/server/wifi/WifiInjector;->mCoexManager:Lcom/android/server/wifi/coex/CoexManager;

    iget-object v7, v5, Lcom/android/server/wifi/WifiInjector;->mInterfaceConflictManager:Lcom/android/server/wifi/InterfaceConflictManager;

    iget-object v10, v5, Lcom/android/server/wifi/WifiInjector;->mWifiApConfigStore:Lcom/android/server/wifi/WifiApConfigStore;

    iget-object v12, v5, Lcom/android/server/wifi/WifiInjector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v13, v5, Lcom/android/server/wifi/WifiInjector;->mSarManager:Lcom/android/server/wifi/SarManager;

    iget-object v14, v5, Lcom/android/server/wifi/WifiInjector;->mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

    new-instance v15, Lcom/android/server/wifi/SoftApNotifier;

    iget-object v8, v5, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v9, v5, Lcom/android/server/wifi/WifiInjector;->mWifiNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    invoke-direct {v15, v8, v3, v9}, Lcom/android/server/wifi/SoftApNotifier;-><init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/WifiNotificationManager;)V

    iget-object v8, v5, Lcom/android/server/wifi/WifiInjector;->mCmiMonitor:Lcom/android/server/wifi/ClientModeImplMonitor;

    iget-object v9, v5, Lcom/android/server/wifi/WifiInjector;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    iget-object v11, v5, Lcom/android/server/wifi/WifiInjector;->mClock:Lcom/android/server/wifi/Clock;

    .line 915
    invoke-virtual {v11}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v18

    move-object/from16 v11, p3

    move-object/from16 v20, p4

    move-object/from16 v21, p5

    move/from16 v22, p6

    move-object/from16 v16, v8

    move-object/from16 v17, v9

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    invoke-direct/range {v0 .. v22}, Lcom/android/server/wifi/SoftApManager;-><init>(Landroid/net/wifi/WifiContext;Landroid/os/Looper;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/coex/CoexManager;Lcom/android/server/wifi/InterfaceConflictManager;Lcom/android/server/wifi/ActiveModeManager$Listener;Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;Lcom/android/server/wifi/WifiApConfigStore;Lcom/android/server/wifi/SoftApModeConfiguration;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/SarManager;Lcom/android/server/wifi/WifiDiagnostics;Lcom/android/server/wifi/SoftApNotifier;Lcom/android/server/wifi/ClientModeImplMonitor;Lcom/android/server/wifi/ActiveModeWarden;JLandroid/os/WorkSource;Lcom/android/server/wifi/ActiveModeManager$SoftApRole;Z)V

    return-object v0
.end method

.method public makeTelephonyManager()Landroid/telephony/TelephonyManager;
    .registers 2

    .line 863
    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    const-class v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/TelephonyManager;

    return-object p0
.end method

.method public makeWifiCarrierInfoStoreManagerData(Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData$DataSource;)Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData;
    .registers 2

    .line 1041
    new-instance p0, Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData;-><init>(Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData$DataSource;)V

    return-object p0
.end method

.method public makeWifiNetworkAgent(Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;Landroid/net/NetworkAgentConfig;Landroid/net/NetworkProvider;Lcom/android/server/wifi/WifiNetworkAgent$Callback;)Lcom/android/server/wifi/WifiNetworkAgent;
    .registers 14

    .line 972
    new-instance v0, Lcom/android/server/wifi/WifiNetworkAgent;

    iget-object v1, p0, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mWifiHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {p0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v0 .. v7}, Lcom/android/server/wifi/WifiNetworkAgent;-><init>(Landroid/content/Context;Landroid/os/Looper;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;Landroid/net/NetworkAgentConfig;Landroid/net/NetworkProvider;Lcom/android/server/wifi/WifiNetworkAgent$Callback;)V

    return-object v0
.end method

.method public makeWifiShellCommand(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiShellCommand;
    .registers 8

    .line 893
    new-instance v0, Lcom/android/server/wifi/WifiShellCommand;

    iget-object v3, p0, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v4, p0, Lcom/android/server/wifi/WifiInjector;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    iget-object v5, p0, Lcom/android/server/wifi/WifiInjector;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/WifiShellCommand;-><init>(Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/WifiServiceImpl;Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/WifiThreadRunner;)V

    return-object v0
.end method

.method public makeWsHelper(Landroid/os/WorkSource;)Lcom/android/server/wifi/util/WorkSourceHelper;
    .registers 8

    .line 1248
    new-instance v0, Lcom/android/server/wifi/util/WorkSourceHelper;

    iget-object v2, p0, Lcom/android/server/wifi/WifiInjector;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    iget-object v1, p0, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    const-class v3, Landroid/app/ActivityManager;

    .line 1249
    invoke-virtual {v1, v3}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Landroid/app/ActivityManager;

    iget-object v1, p0, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v1}, Landroid/net/wifi/WifiContext;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    iget-object p0, p0, Lcom/android/server/wifi/WifiInjector;->mContext:Landroid/net/wifi/WifiContext;

    .line 1250
    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/util/WorkSourceHelper;-><init>(Landroid/os/WorkSource;Lcom/android/server/wifi/util/WifiPermissionsUtil;Landroid/app/ActivityManager;Landroid/content/pm/PackageManager;Landroid/content/res/Resources;)V

    return-object v0
.end method

.method public setMockWifiServiceUtil(Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;)V
    .registers 2

    .line 791
    iput-object p1, p0, Lcom/android/server/wifi/WifiInjector;->mMockWifiModem:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    return-void
.end method

.method public setRttServiceImpl(Lcom/android/server/wifi/rtt/RttServiceImpl;)V
    .registers 2

    .line 1380
    iput-object p1, p0, Lcom/android/server/wifi/WifiInjector;->mRttServiceImpl:Lcom/android/server/wifi/rtt/RttServiceImpl;

    return-void
.end method
