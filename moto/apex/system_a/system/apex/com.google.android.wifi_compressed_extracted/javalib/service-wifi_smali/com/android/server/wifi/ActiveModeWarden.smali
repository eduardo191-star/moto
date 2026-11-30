.class public Lcom/android/server/wifi/ActiveModeWarden;
.super Ljava/lang/Object;
.source "ActiveModeWarden.java"


# static fields
.field public static final INTERNAL_REQUESTOR_WS:Landroid/os/WorkSource;


# instance fields
.field private mAllowRootToGetLocalOnlyCmm:Z

.field private mBandsSupported:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final mBatteryStatsManager:Landroid/os/BatteryStatsManager;

.field private final mCallbacks:Ljava/util/Set;

.field private mClientModeManagerScorer:Landroid/util/Pair;

.field private final mClientModeManagers:Ljava/util/Set;

.field private final mContext:Landroid/net/wifi/WifiContext;

.field private mCurrentConnectionInfo:Landroid/net/wifi/WifiInfo;

.field private mCurrentNetwork:Landroid/net/Network;

.field private mCurrentSoftApModesRestartingForCcChange:Ljava/util/Set;

.field private mCurrentUserId:I

.field private final mDefaultClientModeManager:Lcom/android/server/wifi/DefaultClientModeManager;

.field private mDeviceMobilityState:I

.field private final mDppManager:Lcom/android/server/wifi/DppManager;

.field private final mExternalScoreUpdateObserverProxy:Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;

.field private final mFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private final mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

.field private final mGraveyard:Lcom/android/server/wifi/ActiveModeWarden$Graveyard;

.field private final mHandler:Landroid/os/Handler;

.field private mIsHandlingUserSwitchOrStop:Z

.field private mIsMultiplePrimaryBugreportTaken:Z

.field private mIsPendingUserUnlock:Z

.field private mIsShuttingdown:Z

.field private final mLastCallerInfoManager:Lcom/android/server/wifi/util/LastCallerInfoManager;

.field private mLastPrimaryClientModeManager:Lcom/android/server/wifi/ConcreteClientModeManager;

.field private mLastPrimaryClientModeManagerRequestorWs:Landroid/os/WorkSource;

.field private mLastScanOnlyClientModeManagerRequestorWs:Landroid/os/WorkSource;

.field private mLohsCallback:Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;

.field private final mLooper:Landroid/os/Looper;

.field private final mPrimaryChangedCallbacks:Ljava/util/Set;

.field private final mRequestWs:Landroid/util/ArraySet;

.field private final mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

.field private final mRestartCallbacks:Landroid/os/RemoteCallbackList;

.field private mSatelliteModeContentObserver:Landroid/database/ContentObserver;

.field private final mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

.field private mScorerUid:I

.field private final mServiceApiLock:Ljava/lang/Object;

.field private final mSettingsStore:Lcom/android/server/wifi/WifiSettingsStore;

.field private mSoftApCallback:Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;

.field private final mSoftApManagers:Ljava/util/Set;

.field private mSupportedFeatureSet:Ljava/util/BitSet;

.field private final mUserManager:Landroid/os/UserManager;

.field private mVerboseLoggingEnabled:Z

.field private final mWifiController:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

.field private final mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

.field private final mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;

.field private final mWifiNetworkStateChangedListeners:Landroid/os/RemoteCallbackList;

.field private final mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

.field private final mWifiState:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final mWifiStateChangedListeners:Landroid/os/RemoteCallbackList;


# direct methods
.method public static synthetic $r8$lambda$QCCXJEHOlFyTV-goYw1a7nc_MTQ(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/WifiDiagnostics;Z)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ActiveModeWarden;->lambda$new$0(Lcom/android/server/wifi/WifiDiagnostics;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$vJbRYDt75TBp2A7qSvshC9n8oaw(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ActiveModeWarden;->lambda$new$1(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmAllowRootToGetLocalOnlyCmm(Lcom/android/server/wifi/ActiveModeWarden;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mAllowRootToGetLocalOnlyCmm:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmClientModeManagers(Lcom/android/server/wifi/ActiveModeWarden;)Ljava/util/Set;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mClientModeManagers:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/net/wifi/WifiContext;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mContext:Landroid/net/wifi/WifiContext;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDppManager(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/DppManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mDppManager:Lcom/android/server/wifi/DppManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFacade(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/FrameworkFacade;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mFacade:Lcom/android/server/wifi/FrameworkFacade;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFeatureFlags(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmGraveyard(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/ActiveModeWarden$Graveyard;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mGraveyard:Lcom/android/server/wifi/ActiveModeWarden$Graveyard;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsHandlingUserSwitchOrStop(Lcom/android/server/wifi/ActiveModeWarden;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mIsHandlingUserSwitchOrStop:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastCallerInfoManager(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/util/LastCallerInfoManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mLastCallerInfoManager:Lcom/android/server/wifi/util/LastCallerInfoManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastPrimaryClientModeManager(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/ConcreteClientModeManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mLastPrimaryClientModeManager:Lcom/android/server/wifi/ConcreteClientModeManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastPrimaryClientModeManagerRequestorWs(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/os/WorkSource;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mLastPrimaryClientModeManagerRequestorWs:Landroid/os/WorkSource;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastScanOnlyClientModeManagerRequestorWs(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/os/WorkSource;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mLastScanOnlyClientModeManagerRequestorWs:Landroid/os/WorkSource;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLohsCallback(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mLohsCallback:Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLooper(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/os/Looper;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mLooper:Landroid/os/Looper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRequestWs(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/util/ArraySet;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mRequestWs:Landroid/util/ArraySet;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmResourceCache(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/net/wifi/util/WifiResourceCache;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRestartCallbacks(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/os/RemoteCallbackList;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mRestartCallbacks:Landroid/os/RemoteCallbackList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmServiceApiLock(Lcom/android/server/wifi/ActiveModeWarden;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mServiceApiLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSettingsStore(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiSettingsStore;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mSettingsStore:Lcom/android/server/wifi/WifiSettingsStore;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSoftApCallback(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mSoftApCallback:Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSoftApManagers(Lcom/android/server/wifi/ActiveModeWarden;)Ljava/util/Set;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mSoftApManagers:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUserManager(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/os/UserManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mUserManager:Landroid/os/UserManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ActiveModeWarden;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiController(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/ActiveModeWarden$WifiController;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiController:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiDiagnostics(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiDiagnostics;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiInjector;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiMetrics;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiNative;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiPermissionsUtil(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/util/WifiPermissionsUtil;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiState(Lcom/android/server/wifi/ActiveModeWarden;)Ljava/util/concurrent/atomic/AtomicInteger;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiState:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmIsHandlingUserSwitchOrStop(Lcom/android/server/wifi/ActiveModeWarden;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mIsHandlingUserSwitchOrStop:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLastPrimaryClientModeManager(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mLastPrimaryClientModeManager:Lcom/android/server/wifi/ConcreteClientModeManager;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLastPrimaryClientModeManagerRequestorWs(Lcom/android/server/wifi/ActiveModeWarden;Landroid/os/WorkSource;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mLastPrimaryClientModeManagerRequestorWs:Landroid/os/WorkSource;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLastScanOnlyClientModeManagerRequestorWs(Lcom/android/server/wifi/ActiveModeWarden;Landroid/os/WorkSource;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mLastScanOnlyClientModeManagerRequestorWs:Landroid/os/WorkSource;

    return-void
.end method

.method static bridge synthetic -$$Nest$mareAllClientModeManagersInScanOnlyRole(Lcom/android/server/wifi/ActiveModeWarden;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden;->areAllClientModeManagersInScanOnlyRole()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mclearSoftApRestartingForCcChangeFlag(Lcom/android/server/wifi/ActiveModeWarden;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->clearSoftApRestartingForCcChangeFlag(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetRoleForPrimaryOrScanOnlyClientModeManager(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/ActiveModeManager$ClientRole;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getRoleForPrimaryOrScanOnlyClientModeManager()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetStaBandsFromConfigStore(Lcom/android/server/wifi/ActiveModeWarden;)I
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getStaBandsFromConfigStore()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhasAnyClientModeManagerInConnectivityRole(Lcom/android/server/wifi/ActiveModeWarden;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden;->hasAnyClientModeManagerInConnectivityRole()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhasAnyModeManager(Lcom/android/server/wifi/ActiveModeWarden;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden;->hasAnyModeManager()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhasPrimaryOrScanOnlyModeManager(Lcom/android/server/wifi/ActiveModeWarden;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden;->hasPrimaryOrScanOnlyModeManager()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$minvokeOnAddedCallbacks(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->invokeOnAddedCallbacks(Lcom/android/server/wifi/ActiveModeManager;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$minvokeOnPrimaryClientModeManagerChangedCallbacks(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ActiveModeWarden;->invokeOnPrimaryClientModeManagerChangedCallbacks(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$minvokeOnRemovedCallbacks(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->invokeOnRemovedCallbacks(Lcom/android/server/wifi/ActiveModeManager;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$minvokeOnRoleChangedCallbacks(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->invokeOnRoleChangedCallbacks(Lcom/android/server/wifi/ActiveModeManager;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetBandSupported(Lcom/android/server/wifi/ActiveModeWarden;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->setBandSupported(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetSupportedFeatureSet(Lcom/android/server/wifi/ActiveModeWarden;Ljava/util/BitSet;ZZ)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/ActiveModeWarden;->setSupportedFeatureSet(Ljava/util/BitSet;ZZ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshutdownWifi(Lcom/android/server/wifi/ActiveModeWarden;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden;->shutdownWifi()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartAdditionalClientModeManager(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;Landroid/os/WorkSource;)Z
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/ActiveModeWarden;->startAdditionalClientModeManager(Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;Landroid/os/WorkSource;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mstartPrimaryClientModeManager(Lcom/android/server/wifi/ActiveModeWarden;Landroid/os/WorkSource;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->startPrimaryClientModeManager(Landroid/os/WorkSource;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mstartPrimaryOrScanOnlyClientModeManager(Lcom/android/server/wifi/ActiveModeWarden;Landroid/os/WorkSource;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->startPrimaryOrScanOnlyClientModeManager(Landroid/os/WorkSource;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mstartScanOnlyClientModeManager(Lcom/android/server/wifi/ActiveModeWarden;Landroid/os/WorkSource;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->startScanOnlyClientModeManager(Landroid/os/WorkSource;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mstartSoftApModeManager(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/SoftApModeConfiguration;Landroid/os/WorkSource;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ActiveModeWarden;->startSoftApModeManager(Lcom/android/server/wifi/SoftApModeConfiguration;Landroid/os/WorkSource;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopAdditionalClientModeManager(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ClientModeManager;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->stopAdditionalClientModeManager(Lcom/android/server/wifi/ClientModeManager;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopAllClientModeManagers(Lcom/android/server/wifi/ActiveModeWarden;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden;->stopAllClientModeManagers()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopSecondaryClientModeManagers(Lcom/android/server/wifi/ActiveModeWarden;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden;->stopSecondaryClientModeManagers()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopSoftApModeManagers(Lcom/android/server/wifi/ActiveModeWarden;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->stopSoftApModeManagers(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mswitchAllPrimaryClientModeManagersToScanOnlyMode(Lcom/android/server/wifi/ActiveModeWarden;Landroid/os/WorkSource;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->switchAllPrimaryClientModeManagersToScanOnlyMode(Landroid/os/WorkSource;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mswitchAllPrimaryOrScanOnlyClientModeManagers(Lcom/android/server/wifi/ActiveModeWarden;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden;->switchAllPrimaryOrScanOnlyClientModeManagers()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mswitchRoleForAdditionalClientModeManager(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;Landroid/os/WorkSource;)Z
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/ActiveModeWarden;->switchRoleForAdditionalClientModeManager(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;Landroid/os/WorkSource;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mupdateBatteryStats(Lcom/android/server/wifi/ActiveModeWarden;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden;->updateBatteryStats()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateCapabilityToSoftApModeManager(Lcom/android/server/wifi/ActiveModeWarden;Landroid/net/wifi/SoftApCapability;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ActiveModeWarden;->updateCapabilityToSoftApModeManager(Landroid/net/wifi/SoftApCapability;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateClientScanMode(Lcom/android/server/wifi/ActiveModeWarden;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden;->updateClientScanMode()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateConfigurationToSoftApModeManager(Lcom/android/server/wifi/ActiveModeWarden;Landroid/net/wifi/SoftApConfiguration;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->updateConfigurationToSoftApModeManager(Landroid/net/wifi/SoftApConfiguration;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 123
    new-instance v0, Landroid/os/WorkSource;

    const/16 v1, 0x3f2

    invoke-direct {v0, v1}, Landroid/os/WorkSource;-><init>(I)V

    sput-object v0, Lcom/android/server/wifi/ActiveModeWarden;->INTERNAL_REQUESTOR_WS:Landroid/os/WorkSource;

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/WifiInjector;Landroid/os/Looper;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/DefaultClientModeManager;Landroid/os/BatteryStatsManager;Lcom/android/server/wifi/WifiDiagnostics;Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiSettingsStore;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;Lcom/android/server/wifi/DppManager;Lcom/android/server/wifi/WifiGlobals;)V
    .registers 19

    .line 447
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 126
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mClientModeManagers:Ljava/util/Set;

    .line 127
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mSoftApManagers:Ljava/util/Set;

    .line 129
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mCallbacks:Ljava/util/Set;

    .line 130
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mPrimaryChangedCallbacks:Ljava/util/Set;

    .line 158
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mRestartCallbacks:Landroid/os/RemoteCallbackList;

    .line 160
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiNetworkStateChangedListeners:Landroid/os/RemoteCallbackList;

    .line 162
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiStateChangedListeners:Landroid/os/RemoteCallbackList;

    .line 168
    sget-object v0, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    invoke-virtual {v0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mCurrentUserId:I

    const/4 v0, 0x0

    .line 169
    iput-boolean v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mIsHandlingUserSwitchOrStop:Z

    .line 170
    iput-boolean v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mIsPendingUserUnlock:Z

    .line 171
    iput-boolean v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mIsMultiplePrimaryBugreportTaken:Z

    .line 172
    iput-boolean v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mIsShuttingdown:Z

    .line 173
    iput-boolean v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mVerboseLoggingEnabled:Z

    const/4 v1, 0x1

    .line 174
    iput-boolean v1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mAllowRootToGetLocalOnlyCmm:Z

    .line 175
    iput v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mDeviceMobilityState:I

    const/4 v2, 0x0

    .line 181
    iput-object v2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mLastPrimaryClientModeManager:Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 184
    iput-object v2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mLastPrimaryClientModeManagerRequestorWs:Landroid/os/WorkSource;

    .line 186
    iput-object v2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mLastScanOnlyClientModeManagerRequestorWs:Landroid/os/WorkSource;

    .line 188
    new-instance v3, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v3, v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v3, p0, Lcom/android/server/wifi/ActiveModeWarden;->mBandsSupported:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 190
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mServiceApiLock:Ljava/lang/Object;

    .line 193
    new-instance v0, Landroid/net/wifi/WifiInfo;

    invoke-direct {v0}, Landroid/net/wifi/WifiInfo;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mCurrentConnectionInfo:Landroid/net/wifi/WifiInfo;

    .line 195
    new-instance v0, Ljava/util/BitSet;

    invoke-direct {v0}, Ljava/util/BitSet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mSupportedFeatureSet:Ljava/util/BitSet;

    .line 197
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mCurrentSoftApModesRestartingForCcChange:Ljava/util/Set;

    .line 199
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mRequestWs:Landroid/util/ArraySet;

    .line 209
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiState:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 448
    iput-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 449
    iput-object p2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mLooper:Landroid/os/Looper;

    .line 450
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mHandler:Landroid/os/Handler;

    .line 451
    iput-object p7, p0, Lcom/android/server/wifi/ActiveModeWarden;->mContext:Landroid/net/wifi/WifiContext;

    .line 452
    invoke-virtual {p7}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    .line 453
    iput-object p6, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

    .line 454
    iput-object p8, p0, Lcom/android/server/wifi/ActiveModeWarden;->mSettingsStore:Lcom/android/server/wifi/WifiSettingsStore;

    .line 455
    iput-object p9, p0, Lcom/android/server/wifi/ActiveModeWarden;->mFacade:Lcom/android/server/wifi/FrameworkFacade;

    .line 456
    iput-object p10, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 457
    iput-object p4, p0, Lcom/android/server/wifi/ActiveModeWarden;->mDefaultClientModeManager:Lcom/android/server/wifi/DefaultClientModeManager;

    .line 458
    iput-object p5, p0, Lcom/android/server/wifi/ActiveModeWarden;->mBatteryStatsManager:Landroid/os/BatteryStatsManager;

    .line 459
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getScanRequestProxy()Lcom/android/server/wifi/ScanRequestProxy;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

    .line 460
    iput-object p3, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 461
    iput-object p11, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 462
    new-instance p2, Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-direct {p2, p0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;-><init>(Lcom/android/server/wifi/ActiveModeWarden;)V

    iput-object p2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiController:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    move-object/from16 p2, p12

    .line 463
    iput-object p2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mExternalScoreUpdateObserverProxy:Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;

    move-object/from16 p2, p13

    .line 464
    iput-object p2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mDppManager:Lcom/android/server/wifi/DppManager;

    .line 465
    new-instance p2, Lcom/android/server/wifi/ActiveModeWarden$Graveyard;

    invoke-direct {p2, v2}, Lcom/android/server/wifi/ActiveModeWarden$Graveyard;-><init>(Lcom/android/server/wifi/ActiveModeWarden-IA;)V

    iput-object p2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mGraveyard:Lcom/android/server/wifi/ActiveModeWarden$Graveyard;

    .line 466
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getUserManager()Landroid/os/UserManager;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mUserManager:Landroid/os/UserManager;

    .line 467
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getLastCallerInfoManager()Lcom/android/server/wifi/util/LastCallerInfoManager;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mLastCallerInfoManager:Lcom/android/server/wifi/util/LastCallerInfoManager;

    move-object/from16 p2, p14

    .line 468
    iput-object p2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 469
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getDeviceConfigFacade()Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/DeviceConfigFacade;->getFeatureFlags()Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    .line 471
    new-instance p1, Lcom/android/server/wifi/ActiveModeWarden$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0, p6}, Lcom/android/server/wifi/ActiveModeWarden$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/WifiDiagnostics;)V

    invoke-virtual {p3, p1}, Lcom/android/server/wifi/WifiNative;->registerStatusListener(Lcom/android/server/wifi/WifiNative$StatusListener;)V

    .line 487
    new-instance p1, Lcom/android/server/wifi/ActiveModeWarden$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/ActiveModeWarden$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/ActiveModeWarden;)V

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->registerPrimaryClientModeManagerChangedCallback(Lcom/android/server/wifi/ActiveModeWarden$PrimaryClientModeManagerChangedCallback;)V

    return-void
.end method

.method private areAllClientModeManagersInScanOnlyRole()Z
    .registers 4

    .line 1306
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mClientModeManagers:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    return v1

    .line 1307
    :cond_a
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mClientModeManagers:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_10
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_25

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 1308
    invoke-virtual {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    sget-object v2, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SCAN_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    if-eq v0, v2, :cond_10

    return v1

    :cond_25
    const/4 p0, 0x1

    return p0
.end method

.method private clearSoftApRestartingForCcChangeFlag(I)V
    .registers 3

    .line 985
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mServiceApiLock:Ljava/lang/Object;

    monitor-enter v0

    .line 986
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mCurrentSoftApModesRestartingForCcChange:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 987
    monitor-exit v0

    return-void

    :catchall_e
    move-exception p0

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw p0
.end method

.method private static coalesce(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    if-eqz p0, :cond_3

    return-object p0

    :cond_3
    return-object p1
.end method

.method private getActiveModeManagerCount()I
    .registers 2

    .line 1698
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mSoftApManagers:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mClientModeManagers:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method private getClientModeManagersPrimaryLast()Ljava/util/List;
    .registers 7

    .line 1477
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1478
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1479
    iget-object v2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mClientModeManagers:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_10
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 1480
    invoke-virtual {v3}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v4

    sget-object v5, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v4, v5, :cond_28

    .line 1481
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_10

    .line 1483
    :cond_28
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_10

    .line 1486
    :cond_2c
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-le v2, v3, :cond_43

    .line 1487
    const-string v2, "WifiActiveModeWarden"

    const-string v3, "More than 1 primary CMM detected when turning off Wi-Fi"

    invoke-static {v2, v3}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 1488
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

    const-string v2, "Wi-Fi ActiveModeWarden bugreport"

    const-string v3, "Multiple primary CMMs detected when turning off Wi-Fi."

    invoke-virtual {p0, v2, v3}, Lcom/android/server/wifi/WifiDiagnostics;->takeBugReport(Ljava/lang/String;Ljava/lang/String;)V

    .line 1491
    :cond_43
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 1492
    invoke-interface {p0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1493
    invoke-interface {p0, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method private getRoleForPrimaryOrScanOnlyClientModeManager()Lcom/android/server/wifi/ActiveModeManager$ClientRole;
    .registers 2

    .line 1550
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mSettingsStore:Lcom/android/server/wifi/WifiSettingsStore;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiSettingsStore;->isWifiToggleEnabled()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1551
    sget-object p0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    return-object p0

    .line 1552
    :cond_b
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiController:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->-$$Nest$mshouldEnableScanOnlyMode(Lcom/android/server/wifi/ActiveModeWarden$WifiController;)Z

    move-result p0

    if-eqz p0, :cond_16

    .line 1553
    sget-object p0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SCAN_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    return-object p0

    .line 1555
    :cond_16
    const-string p0, "WifiActiveModeWarden"

    const-string v0, "Something is wrong, no client mode toggles enabled"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private getRoleForSoftApIpMode(I)Lcom/android/server/wifi/ActiveModeManager$SoftApRole;
    .registers 2

    const/4 p0, 0x1

    if-ne p1, p0, :cond_6

    .line 1356
    sget-object p0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_SOFTAP_TETHERED:Lcom/android/server/wifi/ActiveModeManager$SoftApRole;

    return-object p0

    .line 1357
    :cond_6
    sget-object p0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_SOFTAP_LOCAL_ONLY:Lcom/android/server/wifi/ActiveModeManager$SoftApRole;

    return-object p0
.end method

.method private getStaBandsFromConfigStore()I
    .registers 2

    .line 3175
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getSettingsConfigStore()Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object p0

    sget-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_NATIVE_SUPPORTED_STA_BANDS:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private getWifiStateName()Ljava/lang/String;
    .registers 2

    .line 257
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiState:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p0

    if-eqz p0, :cond_23

    const/4 v0, 0x1

    if-eq p0, v0, :cond_20

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1d

    const/4 v0, 0x3

    if-eq p0, v0, :cond_1a

    const/4 v0, 0x4

    if-eq p0, v0, :cond_17

    .line 269
    const-string p0, "[invalid state]"

    return-object p0

    .line 267
    :cond_17
    const-string p0, "unknown state"

    return-object p0

    .line 265
    :cond_1a
    const-string p0, "enabled"

    return-object p0

    .line 263
    :cond_1d
    const-string p0, "enabling"

    return-object p0

    .line 261
    :cond_20
    const-string p0, "disabled"

    return-object p0

    .line 259
    :cond_23
    const-string p0, "disabling"

    return-object p0
.end method

.method private hasAnyClientModeManager()Z
    .registers 1

    .line 1286
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mClientModeManagers:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private hasAnyClientModeManagerInConnectivityRole()Z
    .registers 2

    .line 1290
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mClientModeManagers:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 1291
    invoke-virtual {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    instance-of v0, v0, Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    if-eqz v0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_1c
    const/4 p0, 0x0

    return p0
.end method

.method private hasAnyModeManager()Z
    .registers 2

    .line 1282
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mClientModeManagers:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mSoftApManagers:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    return p0

    :cond_13
    :goto_13
    const/4 p0, 0x1

    return p0
.end method

.method private hasPrimaryOrScanOnlyModeManager()Z
    .registers 4

    .line 1187
    sget-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagerInRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v1

    if-nez v1, :cond_1f

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SCAN_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    .line 1188
    invoke-virtual {p0, v1}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagerInRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v2

    if-nez v2, :cond_1f

    .line 1189
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagerTransitioningIntoRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v0

    if-nez v0, :cond_1f

    .line 1190
    invoke-virtual {p0, v1}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagerTransitioningIntoRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object p0

    if-eqz p0, :cond_1d

    goto :goto_1f

    :cond_1d
    const/4 p0, 0x0

    return p0

    :cond_1f
    :goto_1f
    const/4 p0, 0x1

    return p0
.end method

.method private invokeOnAddedCallbacks(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 4

    .line 505
    iget-boolean v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_17

    .line 506
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ModeManager added "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiActiveModeWarden"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 508
    :cond_17
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mCallbacks:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ActiveModeWarden$ModeChangeCallback;

    .line 509
    invoke-interface {v0, p1}, Lcom/android/server/wifi/ActiveModeWarden$ModeChangeCallback;->onActiveModeManagerAdded(Lcom/android/server/wifi/ActiveModeManager;)V

    goto :goto_1d

    :cond_2d
    return-void
.end method

.method private invokeOnPrimaryClientModeManagerChangedCallbacks(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 5

    .line 534
    iget-boolean v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_1f

    .line 535
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Primary ClientModeManager changed from "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiActiveModeWarden"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 539
    :cond_1f
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mPrimaryChangedCallbacks:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_25
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_35

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ActiveModeWarden$PrimaryClientModeManagerChangedCallback;

    .line 540
    invoke-interface {v0, p1, p2}, Lcom/android/server/wifi/ActiveModeWarden$PrimaryClientModeManagerChangedCallback;->onChange(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V

    goto :goto_25

    :cond_35
    return-void
.end method

.method private invokeOnRemovedCallbacks(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 4

    .line 514
    iget-boolean v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_17

    .line 515
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ModeManager removed "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiActiveModeWarden"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 517
    :cond_17
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mCallbacks:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ActiveModeWarden$ModeChangeCallback;

    .line 518
    invoke-interface {v0, p1}, Lcom/android/server/wifi/ActiveModeWarden$ModeChangeCallback;->onActiveModeManagerRemoved(Lcom/android/server/wifi/ActiveModeManager;)V

    goto :goto_1d

    :cond_2d
    return-void
.end method

.method private invokeOnRoleChangedCallbacks(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 4

    .line 523
    iget-boolean v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_17

    .line 524
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ModeManager role changed "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiActiveModeWarden"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 526
    :cond_17
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mCallbacks:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ActiveModeWarden$ModeChangeCallback;

    .line 527
    invoke-interface {v0, p1}, Lcom/android/server/wifi/ActiveModeWarden$ModeChangeCallback;->onActiveModeManagerRoleChanged(Lcom/android/server/wifi/ActiveModeManager;)V

    goto :goto_1d

    :cond_2d
    return-void
.end method

.method public static isClientModeManagerConnectedOrConnectingToBssid(Lcom/android/server/wifi/ClientModeManager;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    .line 2995
    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->getConnectingWifiConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    .line 2996
    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->getConnectedWifiConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    .line 2994
    invoke-static {v0, v1}, Lcom/android/server/wifi/ActiveModeWarden;->coalesce(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiConfiguration;

    .line 2998
    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->getConnectingBssid()Ljava/lang/String;

    move-result-object v1

    .line 2999
    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->getConnectedBssid()Ljava/lang/String;

    move-result-object v2

    .line 2997
    invoke-static {v1, v2}, Lcom/android/server/wifi/ActiveModeWarden;->coalesce(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v0, :cond_20

    const/4 v0, 0x0

    goto :goto_22

    .line 3002
    :cond_20
    iget-object v0, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 3003
    :goto_22
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "   "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiActiveModeWarden"

    invoke-static {v3, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3004
    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_53

    .line 3005
    invoke-static {p2, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_51

    .line 3006
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->getMacAddressOrNull(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/android/server/wifi/ClientMode;->isAffiliatedLinkBssid(Landroid/net/MacAddress;)Z

    move-result p0

    if-eqz p0, :cond_53

    :cond_51
    const/4 p0, 0x1

    return p0

    :cond_53
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$new$0(Lcom/android/server/wifi/WifiDiagnostics;Z)V
    .registers 4

    if-nez p2, :cond_25

    .line 472
    iget-boolean p2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mIsShuttingdown:Z

    if-nez p2, :cond_25

    .line 473
    const-string p2, "WifiActiveModeWarden"

    const-string v0, "One of the native daemons died. Triggering recovery"

    invoke-static {p2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 474
    iget-object p2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getWifiConfigManager()Lcom/android/server/wifi/WifiConfigManager;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/server/wifi/WifiConfigManager;->writeDataToStorage()V

    const/16 p2, 0x8

    .line 475
    invoke-virtual {p1, p2}, Lcom/android/server/wifi/WifiDiagnostics;->triggerBugReportDataCapture(I)V

    .line 483
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getSelfRecovery()Lcom/android/server/wifi/SelfRecovery;

    move-result-object p0

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SelfRecovery;->trigger(I)V

    :cond_25
    return-void
.end method

.method private synthetic lambda$new$1(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 4

    if-eqz p1, :cond_5

    .line 494
    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->clearWifiConnectedNetworkScorer()V

    :cond_5
    if-eqz p2, :cond_18

    .line 496
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mClientModeManagerScorer:Landroid/util/Pair;

    if-eqz p1, :cond_18

    .line 497
    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Landroid/os/IBinder;

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Landroid/net/wifi/IWifiConnectedNetworkScorer;

    iget p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mScorerUid:I

    invoke-virtual {p2, v0, p1, p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->setWifiConnectedNetworkScorer(Landroid/os/IBinder;Landroid/net/wifi/IWifiConnectedNetworkScorer;I)Z

    :cond_18
    return-void
.end method

.method private notifyRemoteWifiStateChangedListeners()V
    .registers 6

    .line 313
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiStateChangedListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    .line 321
    :goto_7
    iget-object v2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiStateChangedListeners:Landroid/os/RemoteCallbackList;

    if-ge v1, v0, :cond_2c

    .line 316
    :try_start_b
    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/IWifiStateChangedListener;

    invoke-interface {v2}, Landroid/net/wifi/IWifiStateChangedListener;->onWifiStateChanged()V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_14} :catch_15

    goto :goto_29

    :catch_15
    move-exception v2

    .line 318
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onWifiStateChanged: remote exception -- "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiActiveModeWarden"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_29
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 321
    :cond_2c
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method private saveStaBandsToConfigStoreIfNecessary(I)V
    .registers 4

    .line 3164
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getStaBandsFromConfigStore()I

    move-result v0

    if-eq p1, v0, :cond_28

    .line 3165
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getSettingsConfigStore()Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object p0

    sget-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_NATIVE_SUPPORTED_STA_BANDS:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->put(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Object;)V

    .line 3166
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Supported STA bands is updated in config store: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiActiveModeWarden"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_28
    return-void
.end method

.method private setBandSupported(I)V
    .registers 4

    .line 3113
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mBandsSupported:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 3114
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->saveStaBandsToConfigStoreIfNecessary(I)V

    .line 3115
    iget-boolean p1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_2a

    .line 3116
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "setBandSupported 0x"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mBandsSupported:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p0

    int-to-long v0, p0

    invoke-static {v0, v1}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiActiveModeWarden"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2a
    return-void
.end method

.method private setSupportedFeatureSet(Ljava/util/BitSet;ZZ)V
    .registers 5

    .line 3018
    const-string v0, "setSupportedFeatureSet to "

    invoke-virtual {p1}, Ljava/util/BitSet;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/BitSet;

    if-eqz p2, :cond_f

    const/16 p2, 0xf

    .line 3022
    invoke-virtual {p1, p2}, Ljava/util/BitSet;->set(I)V

    :cond_f
    if-eqz p3, :cond_51

    .line 3025
    iget-object p2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const p3, 0x7f02003a

    invoke-virtual {p2, p3}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p2

    if-eqz p2, :cond_21

    const/16 p2, 0x2c

    .line 3027
    invoke-virtual {p1, p2}, Ljava/util/BitSet;->set(I)V

    .line 3029
    :cond_21
    iget-object p2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const p3, 0x7f02003c

    invoke-virtual {p2, p3}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p2

    if-eqz p2, :cond_31

    const/16 p2, 0x2d

    .line 3031
    invoke-virtual {p1, p2}, Ljava/util/BitSet;->set(I)V

    .line 3033
    :cond_31
    iget-object p2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const p3, 0x7f02003d

    invoke-virtual {p2, p3}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p2

    if-eqz p2, :cond_41

    const/16 p2, 0x2e

    .line 3035
    invoke-virtual {p1, p2}, Ljava/util/BitSet;->set(I)V

    .line 3037
    :cond_41
    iget-object p2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const p3, 0x7f02003b

    invoke-virtual {p2, p3}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p2

    if-eqz p2, :cond_51

    const/16 p2, 0x35

    .line 3039
    invoke-virtual {p1, p2}, Ljava/util/BitSet;->set(I)V

    .line 3044
    :cond_51
    iget-object p2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const p3, 0x7f02007f

    invoke-virtual {p2, p3}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p2

    if-eqz p2, :cond_61

    const/16 p2, 0x21

    .line 3047
    invoke-virtual {p1, p2}, Ljava/util/BitSet;->set(I)V

    .line 3049
    :cond_61
    iget-object p2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mContext:Landroid/net/wifi/WifiContext;

    invoke-static {p2}, Lcom/android/server/wifi/util/ApConfigUtil;->isApMacRandomizationSupported(Landroid/net/wifi/WifiContext;)Z

    move-result p2

    if-eqz p2, :cond_6e

    const/16 p2, 0x22

    .line 3051
    invoke-virtual {p1, p2}, Ljava/util/BitSet;->set(I)V

    .line 3053
    :cond_6e
    iget-object p2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mContext:Landroid/net/wifi/WifiContext;

    iget-object p3, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-static {p2, p3}, Lcom/android/server/wifi/util/ApConfigUtil;->isBridgedModeSupported(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiNative;)Z

    move-result p2

    if-eqz p2, :cond_7d

    const/16 p2, 0x2a

    .line 3056
    invoke-virtual {p1, p2}, Ljava/util/BitSet;->set(I)V

    .line 3058
    :cond_7d
    iget-object p2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mContext:Landroid/net/wifi/WifiContext;

    iget-object p3, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-static {p2, p3}, Lcom/android/server/wifi/util/ApConfigUtil;->isStaWithBridgedModeSupported(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiNative;)Z

    move-result p2

    if-eqz p2, :cond_8c

    const/16 p2, 0x29

    .line 3061
    invoke-virtual {p1, p2}, Ljava/util/BitSet;->set(I)V

    .line 3063
    :cond_8c
    iget-object p2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {p2}, Lcom/android/server/wifi/WifiGlobals;->isWepSupported()Z

    move-result p2

    if-eqz p2, :cond_99

    const/16 p2, 0x3b

    .line 3064
    invoke-virtual {p1, p2}, Ljava/util/BitSet;->set(I)V

    .line 3067
    :cond_99
    iget-object p2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {p2}, Lcom/android/server/wifi/WifiGlobals;->isWpaPersonalDeprecated()Z

    move-result p2

    if-nez p2, :cond_a6

    const/16 p2, 0x3c

    .line 3069
    invoke-virtual {p1, p2}, Ljava/util/BitSet;->set(I)V

    .line 3071
    :cond_a6
    iget-object p2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {p2}, Lcom/android/server/wifi/WifiGlobals;->isD2dSupportedWhenInfraStaDisabled()Z

    move-result p2

    if-eqz p2, :cond_b3

    const/16 p2, 0x3e

    .line 3072
    invoke-virtual {p1, p2}, Ljava/util/BitSet;->set(I)V

    .line 3076
    :cond_b3
    iget-object p2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p2}, Landroid/net/wifi/WifiContext;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    const-string p3, "android.hardware.wifi.rtt"

    invoke-virtual {p2, p3}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_ca

    const/4 p2, 0x7

    .line 3077
    invoke-virtual {p1, p2}, Ljava/util/BitSet;->clear(I)V

    const/16 p2, 0x8

    .line 3078
    invoke-virtual {p1, p2}, Ljava/util/BitSet;->clear(I)V

    .line 3080
    :cond_ca
    iget-object p2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const p3, 0x7f020089

    invoke-virtual {p2, p3}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p2

    if-nez p2, :cond_da

    const/16 p2, 0x20

    .line 3082
    invoke-virtual {p1, p2}, Ljava/util/BitSet;->clear(I)V

    .line 3085
    :cond_da
    iget-object p2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mServiceApiLock:Ljava/lang/Object;

    monitor-enter p2

    .line 3086
    :try_start_dd
    iput-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mSupportedFeatureSet:Ljava/util/BitSet;

    .line 3087
    iget-boolean p1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_f9

    .line 3088
    const-string p1, "WifiActiveModeWarden"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mSupportedFeatureSet:Ljava/util/BitSet;

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_f9

    :catchall_f7
    move-exception p0

    goto :goto_fb

    .line 3090
    :cond_f9
    :goto_f9
    monitor-exit p2

    return-void

    :goto_fb
    monitor-exit p2
    :try_end_fc
    .catchall {:try_start_dd .. :try_end_fc} :catchall_f7

    throw p0
.end method

.method private shutdownWifi()V
    .registers 5

    .line 1636
    const-string v0, "WifiActiveModeWarden"

    const-string v1, "Shutting down all mode managers"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1637
    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getActiveModeManagers()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/ActiveModeManager;

    .line 1638
    invoke-interface {v1}, Lcom/android/server/wifi/ActiveModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$Role;

    move-result-object v2

    sget-object v3, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v2, v3, :cond_27

    const/4 v2, 0x0

    .line 1639
    invoke-virtual {p0, v2}, Lcom/android/server/wifi/ActiveModeWarden;->setWifiStateForApiCalls(I)V

    .line 1641
    :cond_27
    invoke-interface {v1}, Lcom/android/server/wifi/ActiveModeManager;->stop()V

    goto :goto_f

    :cond_2b
    return-void
.end method

.method private startAdditionalClientModeManager(Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;Landroid/os/WorkSource;)Z
    .registers 7

    .line 1586
    const-string v0, "WifiActiveModeWarden"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Starting additional ClientModeManager in role: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1587
    new-instance v0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;

    invoke-direct {v0, p0, p2}, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;-><init>(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;)V

    .line 1588
    iget-object p2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    iget-boolean v1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mVerboseLoggingEnabled:Z

    invoke-virtual {p2, v0, p3, p1, v1}, Lcom/android/server/wifi/WifiInjector;->makeClientModeManager(Lcom/android/server/wifi/ActiveModeManager$Listener;Landroid/os/WorkSource;Lcom/android/server/wifi/ActiveModeManager$ClientRole;Z)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object p2

    .line 1590
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mClientModeManagers:Ljava/util/Set;

    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1591
    sget-object p2, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    invoke-virtual {p2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_35

    sget-object p2, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_LOCAL_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    invoke-virtual {p2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_43

    .line 1592
    :cond_35
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mServiceApiLock:Ljava/lang/Object;

    monitor-enter p1

    .line 1593
    :try_start_38
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mRequestWs:Landroid/util/ArraySet;

    new-instance p2, Landroid/os/WorkSource;

    invoke-direct {p2, p3}, Landroid/os/WorkSource;-><init>(Landroid/os/WorkSource;)V

    invoke-virtual {p0, p2}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 1594
    monitor-exit p1

    :cond_43
    const/4 p0, 0x1

    return p0

    :catchall_45
    move-exception p0

    monitor-exit p1
    :try_end_47
    .catchall {:try_start_38 .. :try_end_47} :catchall_45

    throw p0
.end method

.method private startPrimaryClientModeManager(Landroid/os/WorkSource;)Z
    .registers 7

    .line 1444
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden;->hasPrimaryOrScanOnlyModeManager()Z

    move-result v0

    const/4 v1, 0x1

    const-string v2, "WifiActiveModeWarden"

    if-eqz v0, :cond_1f

    .line 1445
    const-string p1, "Unexpected state - primary CMM should not be started when a primary or scan only CMM is already present."

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1447
    iget-boolean p1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mIsMultiplePrimaryBugreportTaken:Z

    if-nez p1, :cond_1d

    .line 1448
    iput-boolean v1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mIsMultiplePrimaryBugreportTaken:Z

    .line 1449
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

    const-string p1, "Wi-Fi ActiveModeWarden bugreport"

    const-string v0, "Trying to start primary mode manager when one already exists."

    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/WifiDiagnostics;->takeBugReport(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1d
    const/4 p0, 0x0

    return p0

    .line 1454
    :cond_1f
    const-string v0, "Starting primary ClientModeManager in connect mode"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1455
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    new-instance v2, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;-><init>(Lcom/android/server/wifi/ActiveModeWarden;)V

    sget-object v3, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    iget-boolean v4, p0, Lcom/android/server/wifi/ActiveModeWarden;->mVerboseLoggingEnabled:Z

    invoke-virtual {v0, v2, p1, v3, v4}, Lcom/android/server/wifi/WifiInjector;->makeClientModeManager(Lcom/android/server/wifi/ActiveModeManager$Listener;Landroid/os/WorkSource;Lcom/android/server/wifi/ActiveModeManager$ClientRole;Z)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v0

    .line 1457
    iget-object v2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mClientModeManagers:Ljava/util/Set;

    invoke-interface {v2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1458
    iput-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mLastPrimaryClientModeManagerRequestorWs:Landroid/os/WorkSource;

    return v1
.end method

.method private startPrimaryOrScanOnlyClientModeManager(Landroid/os/WorkSource;)Z
    .registers 4

    .line 1466
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getRoleForPrimaryOrScanOnlyClientModeManager()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    .line 1467
    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v0, v1, :cond_d

    .line 1468
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->startPrimaryClientModeManager(Landroid/os/WorkSource;)Z

    move-result p0

    return p0

    .line 1469
    :cond_d
    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SCAN_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    if-ne v0, v1, :cond_16

    .line 1470
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->startScanOnlyClientModeManager(Landroid/os/WorkSource;)Z

    move-result p0

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method private startScanOnlyClientModeManager(Landroid/os/WorkSource;)Z
    .registers 7

    .line 1422
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden;->hasPrimaryOrScanOnlyModeManager()Z

    move-result v0

    const/4 v1, 0x1

    const-string v2, "WifiActiveModeWarden"

    if-eqz v0, :cond_1f

    .line 1423
    const-string p1, "Unexpected state - scan only CMM should not be started when a primary or scan only CMM is already present."

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1425
    iget-boolean p1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mIsMultiplePrimaryBugreportTaken:Z

    if-nez p1, :cond_1d

    .line 1426
    iput-boolean v1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mIsMultiplePrimaryBugreportTaken:Z

    .line 1427
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

    const-string p1, "Wi-Fi ActiveModeWarden bugreport"

    const-string v0, "Trying to start scan only mode manager when one already exists."

    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/WifiDiagnostics;->takeBugReport(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1d
    const/4 p0, 0x0

    return p0

    .line 1432
    :cond_1f
    const-string v0, "Starting primary ClientModeManager in scan only mode"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1433
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    new-instance v2, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;-><init>(Lcom/android/server/wifi/ActiveModeWarden;)V

    sget-object v3, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SCAN_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    iget-boolean v4, p0, Lcom/android/server/wifi/ActiveModeWarden;->mVerboseLoggingEnabled:Z

    invoke-virtual {v0, v2, p1, v3, v4}, Lcom/android/server/wifi/WifiInjector;->makeClientModeManager(Lcom/android/server/wifi/ActiveModeManager$Listener;Landroid/os/WorkSource;Lcom/android/server/wifi/ActiveModeManager$ClientRole;Z)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v0

    .line 1435
    iget-object v2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mClientModeManagers:Ljava/util/Set;

    invoke-interface {v2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1436
    iput-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mLastScanOnlyClientModeManagerRequestorWs:Landroid/os/WorkSource;

    return v1
.end method

.method private startSoftApModeManager(Lcom/android/server/wifi/SoftApModeConfiguration;Landroid/os/WorkSource;)V
    .registers 11

    .line 1371
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Starting SoftApModeManager config = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/server/wifi/SoftApModeConfiguration;->getSoftApConfiguration()Landroid/net/wifi/SoftApConfiguration;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiActiveModeWarden"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1372
    invoke-virtual {p1}, Lcom/android/server/wifi/SoftApModeConfiguration;->getTargetMode()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-eq v0, v2, :cond_27

    .line 1373
    invoke-virtual {p1}, Lcom/android/server/wifi/SoftApModeConfiguration;->getTargetMode()I

    move-result v0

    if-ne v0, v1, :cond_26

    goto :goto_27

    :cond_26
    const/4 v1, 0x0

    .line 1372
    :cond_27
    :goto_27
    invoke-static {v1}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkState(Z)V

    .line 1376
    invoke-virtual {p1}, Lcom/android/server/wifi/SoftApModeConfiguration;->getTargetMode()I

    move-result v0

    if-ne v0, v2, :cond_34

    .line 1377
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mLohsCallback:Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;

    :goto_32
    move-object v3, v0

    goto :goto_37

    :cond_34
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mSoftApCallback:Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;

    goto :goto_32

    .line 1378
    :goto_37
    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    new-instance v2, Lcom/android/server/wifi/ActiveModeWarden$SoftApListener;

    const/4 v0, 0x0

    invoke-direct {v2, p0, v0}, Lcom/android/server/wifi/ActiveModeWarden$SoftApListener;-><init>(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ActiveModeWarden-IA;)V

    .line 1380
    invoke-virtual {p1}, Lcom/android/server/wifi/SoftApModeConfiguration;->getTargetMode()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/ActiveModeWarden;->getRoleForSoftApIpMode(I)Lcom/android/server/wifi/ActiveModeManager$SoftApRole;

    move-result-object v6

    iget-boolean v7, p0, Lcom/android/server/wifi/ActiveModeWarden;->mVerboseLoggingEnabled:Z

    move-object v4, p1

    move-object v5, p2

    .line 1378
    invoke-virtual/range {v1 .. v7}, Lcom/android/server/wifi/WifiInjector;->makeSoftApManager(Lcom/android/server/wifi/ActiveModeManager$Listener;Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;Lcom/android/server/wifi/SoftApModeConfiguration;Landroid/os/WorkSource;Lcom/android/server/wifi/ActiveModeManager$SoftApRole;Z)Lcom/android/server/wifi/SoftApManager;

    move-result-object p1

    .line 1381
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mSoftApManagers:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private stopAdditionalClientModeManager(Lcom/android/server/wifi/ClientModeManager;)V
    .registers 3

    .line 1625
    instance-of p0, p1, Lcom/android/server/wifi/DefaultClientModeManager;

    if-nez p0, :cond_2b

    .line 1626
    invoke-interface {p1}, Lcom/android/server/wifi/ClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object p0

    sget-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-eq p0, v0, :cond_2b

    .line 1627
    invoke-interface {p1}, Lcom/android/server/wifi/ClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object p0

    sget-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SCAN_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    if-ne p0, v0, :cond_15

    goto :goto_2b

    .line 1628
    :cond_15
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Shutting down additional client mode manager: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiActiveModeWarden"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1629
    invoke-interface {p1}, Lcom/android/server/wifi/ActiveModeManager;->stop()V

    :cond_2b
    :goto_2b
    return-void
.end method

.method private stopAllClientModeManagers()V
    .registers 5

    .line 1501
    const-string v0, "WifiActiveModeWarden"

    const-string v1, "Shutting down all client mode managers"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1502
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagersPrimaryLast()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 1503
    invoke-virtual {v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v2

    sget-object v3, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v2, v3, :cond_27

    const/4 v2, 0x0

    .line 1504
    invoke-virtual {p0, v2}, Lcom/android/server/wifi/ActiveModeWarden;->setWifiStateForApiCalls(I)V

    .line 1506
    :cond_27
    invoke-virtual {v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->stop()V

    goto :goto_f

    :cond_2b
    return-void
.end method

.method private stopSecondaryClientModeManagers()V
    .registers 2

    .line 1524
    sget-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_LOCAL_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/ActiveModeWarden;->stopAllClientModeManagersInRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;)V

    .line 1525
    sget-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_TRANSIENT:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/ActiveModeWarden;->stopAllClientModeManagersInRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;)V

    .line 1526
    sget-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/ActiveModeWarden;->stopAllClientModeManagersInRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;)V

    return-void
.end method

.method private stopSoftApModeManagers(I)V
    .registers 6

    .line 1395
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Shutting down all softap mode managers in mode "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiActiveModeWarden"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1396
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mSoftApManagers:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_19
    :goto_19
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/SoftApManager;

    const/4 v2, -0x1

    if-eq p1, v2, :cond_32

    .line 1398
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->getRoleForSoftApIpMode(I)Lcom/android/server/wifi/ActiveModeManager$SoftApRole;

    move-result-object v2

    invoke-virtual {v1}, Lcom/android/server/wifi/SoftApManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$SoftApRole;

    move-result-object v3

    if-ne v2, v3, :cond_19

    .line 1399
    :cond_32
    invoke-virtual {v1}, Lcom/android/server/wifi/SoftApManager;->stop()V

    goto :goto_19

    :cond_36
    return-void
.end method

.method private switchAllPrimaryClientModeManagersToScanOnlyMode(Landroid/os/WorkSource;)V
    .registers 5

    .line 1514
    const-string v0, "WifiActiveModeWarden"

    const-string v1, "Switching all primary client mode managers to scan only mode"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1515
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mClientModeManagers:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 1516
    invoke-virtual {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v1

    sget-object v2, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-eq v1, v2, :cond_22

    goto :goto_d

    .line 1519
    :cond_22
    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SCAN_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    invoke-virtual {v0, v1, p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->setRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;Landroid/os/WorkSource;)V

    goto :goto_d

    :cond_28
    return-void
.end method

.method private switchAllPrimaryOrScanOnlyClientModeManagers()Z
    .registers 6

    .line 1534
    const-string v0, "WifiActiveModeWarden"

    const-string v1, "Switching all client mode managers"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1535
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mClientModeManagers:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_d
    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 1536
    invoke-virtual {v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v2

    sget-object v3, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-eq v2, v3, :cond_36

    .line 1537
    invoke-virtual {v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v2

    sget-object v4, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SCAN_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    if-eq v2, v4, :cond_36

    .line 1538
    invoke-virtual {v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getTargetRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v2

    if-eq v2, v3, :cond_36

    .line 1539
    invoke-virtual {v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getTargetRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v2

    if-eq v2, v4, :cond_36

    goto :goto_d

    .line 1542
    :cond_36
    invoke-direct {p0, v1}, Lcom/android/server/wifi/ActiveModeWarden;->switchPrimaryOrScanOnlyClientModeManagerRole(Lcom/android/server/wifi/ConcreteClientModeManager;)Z

    move-result v1

    if-nez v1, :cond_d

    const/4 p0, 0x0

    return p0

    :cond_3e
    const/4 p0, 0x1

    return p0
.end method

.method private switchPrimaryOrScanOnlyClientModeManagerRole(Lcom/android/server/wifi/ConcreteClientModeManager;)Z
    .registers 4

    .line 1566
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getRoleForPrimaryOrScanOnlyClientModeManager()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    .line 1568
    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v0, v1, :cond_b

    .line 1569
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mLastPrimaryClientModeManagerRequestorWs:Landroid/os/WorkSource;

    goto :goto_11

    .line 1570
    :cond_b
    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SCAN_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    if-ne v0, v1, :cond_16

    .line 1571
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mLastScanOnlyClientModeManagerRequestorWs:Landroid/os/WorkSource;

    .line 1575
    :goto_11
    invoke-virtual {p1, v0, p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->setRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;Landroid/os/WorkSource;)V

    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method private switchRoleForAdditionalClientModeManager(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;Landroid/os/WorkSource;)Z
    .registers 8

    .line 1607
    const-string v0, "WifiActiveModeWarden"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Switching role for additional ClientModeManager to role: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1608
    new-instance v0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;

    invoke-direct {v0, p0, p3}, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;-><init>(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;)V

    .line 1609
    iget-object p3, p0, Lcom/android/server/wifi/ActiveModeWarden;->mServiceApiLock:Ljava/lang/Object;

    monitor-enter p3

    .line 1610
    :try_start_1b
    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mRequestWs:Landroid/util/ArraySet;

    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRequestorWs()Landroid/os/WorkSource;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 1611
    monitor-exit p3
    :try_end_25
    .catchall {:try_start_1b .. :try_end_25} :catchall_4b

    .line 1612
    sget-object p3, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    invoke-virtual {p3, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_35

    sget-object p3, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_LOCAL_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    invoke-virtual {p3, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_43

    .line 1613
    :cond_35
    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mServiceApiLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1614
    :try_start_38
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mRequestWs:Landroid/util/ArraySet;

    new-instance p3, Landroid/os/WorkSource;

    invoke-direct {p3, p4}, Landroid/os/WorkSource;-><init>(Landroid/os/WorkSource;)V

    invoke-virtual {p0, p3}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 1615
    monitor-exit v1
    :try_end_43
    .catchall {:try_start_38 .. :try_end_43} :catchall_48

    .line 1617
    :cond_43
    invoke-virtual {p1, p2, p4, v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->setRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;Landroid/os/WorkSource;Lcom/android/server/wifi/ActiveModeManager$Listener;)V

    const/4 p0, 0x1

    return p0

    :catchall_48
    move-exception p0

    .line 1615
    :try_start_49
    monitor-exit v1
    :try_end_4a
    .catchall {:try_start_49 .. :try_end_4a} :catchall_48

    throw p0

    :catchall_4b
    move-exception p0

    .line 1611
    :try_start_4c
    monitor-exit p3
    :try_end_4d
    .catchall {:try_start_4c .. :try_end_4d} :catchall_4b

    throw p0
.end method

.method private updateBatteryStats()V
    .registers 2

    .line 1708
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden;->hasAnyModeManager()Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/ActiveModeWarden;->updateBatteryStatsWifiState(Z)V

    .line 1709
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden;->areAllClientModeManagersInScanOnlyRole()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 1710
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden;->updateBatteryStatsScanModeActive()V

    :cond_10
    return-void
.end method

.method private updateBatteryStatsScanModeActive()V
    .registers 3

    .line 1951
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mBatteryStatsManager:Landroid/os/BatteryStatsManager;

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/os/BatteryStatsManager;->reportWifiState(ILjava/lang/String;)V

    return-void
.end method

.method private updateBatteryStatsWifiState(Z)V
    .registers 3

    if-eqz p1, :cond_f

    .line 1938
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getActiveModeManagerCount()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1a

    .line 1940
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mBatteryStatsManager:Landroid/os/BatteryStatsManager;

    invoke-virtual {p0}, Landroid/os/BatteryStatsManager;->reportWifiOn()V

    return-void

    .line 1943
    :cond_f
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getActiveModeManagerCount()I

    move-result p1

    if-nez p1, :cond_1a

    .line 1945
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mBatteryStatsManager:Landroid/os/BatteryStatsManager;

    invoke-virtual {p0}, Landroid/os/BatteryStatsManager;->reportWifiOff()V

    :cond_1a
    return-void
.end method

.method private updateCapabilityToSoftApModeManager(Landroid/net/wifi/SoftApCapability;I)V
    .registers 5

    .line 1405
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mSoftApManagers:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_6
    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/SoftApManager;

    .line 1406
    invoke-virtual {v0}, Lcom/android/server/wifi/SoftApManager;->getSoftApModeConfiguration()Lcom/android/server/wifi/SoftApModeConfiguration;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/SoftApModeConfiguration;->getTargetMode()I

    move-result v1

    if-ne p2, v1, :cond_6

    .line 1407
    invoke-virtual {v0, p1}, Lcom/android/server/wifi/SoftApManager;->updateCapability(Landroid/net/wifi/SoftApCapability;)V

    goto :goto_6

    :cond_20
    return-void
.end method

.method private updateClientScanMode()V
    .registers 4

    .line 1919
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden;->hasAnyClientModeManager()Z

    move-result v0

    .line 1922
    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v2, 0x7f02004e

    .line 1923
    invoke-virtual {v1, v2}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result v1

    if-eqz v1, :cond_14

    .line 1924
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden;->hasAnyClientModeManager()Z

    move-result v1

    goto :goto_18

    .line 1926
    :cond_14
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden;->hasAnyClientModeManagerInConnectivityRole()Z

    move-result v1

    .line 1928
    :goto_18
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

    invoke-virtual {p0, v0, v1}, Lcom/android/server/wifi/ScanRequestProxy;->enableScanning(ZZ)V

    return-void
.end method

.method private updateConfigurationToSoftApModeManager(Landroid/net/wifi/SoftApConfiguration;)V
    .registers 3

    .line 1413
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mSoftApManagers:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/SoftApManager;

    .line 1414
    invoke-virtual {v0, p1}, Lcom/android/server/wifi/SoftApManager;->updateConfiguration(Landroid/net/wifi/SoftApConfiguration;)V

    goto :goto_6

    :cond_16
    return-void
.end method


# virtual methods
.method public addWifiNetworkStateChangedListener(Landroid/net/wifi/IWifiNetworkStateChangedListener;)Z
    .registers 2

    .line 868
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiNetworkStateChangedListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    move-result p0

    return p0
.end method

.method public addWifiStateChangedListener(Landroid/net/wifi/IWifiStateChangedListener;)V
    .registers 3

    .line 297
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiStateChangedListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 299
    :try_start_5
    invoke-interface {p1}, Landroid/net/wifi/IWifiStateChangedListener;->onWifiStateChanged()V
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_8} :catch_9

    return-void

    :catch_9
    move-exception p0

    .line 301
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "onWifiStateChanged: remote exception -- "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiActiveModeWarden"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public airplaneModeToggled()V
    .registers 2

    .line 907
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiController:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const v0, 0x26009

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    return-void
.end method

.method public allowRootToGetLocalOnlyCmm(Z)V
    .registers 2

    .line 550
    iput-boolean p1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mAllowRootToGetLocalOnlyCmm:Z

    return-void
.end method

.method public canRequestMoreClientModeManagersInRole(Landroid/os/WorkSource;Lcom/android/server/wifi/ActiveModeManager$ClientRole;Z)Z
    .registers 6

    .line 654
    new-instance v0, Landroid/os/WorkSource;

    invoke-direct {v0, p1}, Landroid/os/WorkSource;-><init>(Landroid/os/WorkSource;)V

    if-eqz p3, :cond_12

    .line 657
    iget-object p3, p0, Lcom/android/server/wifi/ActiveModeWarden;->mFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p3, v1}, Lcom/android/server/wifi/FrameworkFacade;->getSettingsWorkSource(Landroid/content/Context;)Landroid/os/WorkSource;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/os/WorkSource;->add(Landroid/os/WorkSource;)Z

    .line 659
    :cond_12
    iget-object p3, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {p3, v0}, Lcom/android/server/wifi/WifiNative;->isItPossibleToCreateStaIface(Landroid/os/WorkSource;)Z

    move-result p3

    const/4 v0, 0x0

    if-nez p3, :cond_1c

    return v0

    .line 662
    :cond_1c
    sget-object p3, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_LOCAL_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    const/4 v1, 0x1

    if-ne p2, p3, :cond_4a

    .line 663
    iget-object p2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const p3, 0x7f02003a

    invoke-virtual {p2, p3}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p2

    if-nez p2, :cond_2d

    return v0

    .line 667
    :cond_2d
    invoke-virtual {p1, v0}, Landroid/os/WorkSource;->getUid(I)I

    move-result p2

    .line 668
    invoke-virtual {p1, v0}, Landroid/os/WorkSource;->getPackageName(I)Ljava/lang/String;

    move-result-object p1

    .line 671
    iget-object p3, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {p3, p1, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isSystem(Ljava/lang/String;I)Z

    move-result p3

    if-nez p3, :cond_49

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    const/16 p3, 0x1f

    .line 672
    invoke-virtual {p0, p1, p3, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isTargetSdkLessThan(Ljava/lang/String;II)Z

    move-result p0

    if-nez p0, :cond_48

    goto :goto_49

    :cond_48
    return v0

    :cond_49
    :goto_49
    return v1

    .line 675
    :cond_4a
    sget-object p1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_TRANSIENT:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    if-ne p2, p1, :cond_58

    .line 676
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const p1, 0x7f02003c

    invoke-virtual {p0, p1}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    return p0

    .line 679
    :cond_58
    sget-object p1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne p2, p1, :cond_75

    .line 680
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const p2, 0x7f02003d

    invoke-virtual {p1, p2}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p1

    if-nez p1, :cond_74

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const p1, 0x7f02003b

    .line 682
    invoke-virtual {p0, p1}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    if-eqz p0, :cond_73

    goto :goto_74

    :cond_73
    return v0

    :cond_74
    :goto_74
    return v1

    .line 685
    :cond_75
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Unrecognized role="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiActiveModeWarden"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method public canRequestMoreSoftApManagers(Landroid/os/WorkSource;)Z
    .registers 2

    .line 693
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative;->isItPossibleToCreateApIface(Landroid/os/WorkSource;)Z

    move-result p0

    return p0
.end method

.method public canRequestSecondaryTransientClientModeManager()Z
    .registers 4

    .line 1163
    sget-object v0, Lcom/android/server/wifi/ActiveModeWarden;->INTERNAL_REQUESTOR_WS:Landroid/os/WorkSource;

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_TRANSIENT:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lcom/android/server/wifi/ActiveModeWarden;->canRequestMoreClientModeManagersInRole(Landroid/os/WorkSource;Lcom/android/server/wifi/ActiveModeManager$ClientRole;Z)Z

    move-result p0

    return p0
.end method

.method public clearWifiConnectedNetworkScorer()V
    .registers 2

    const/4 v0, 0x0

    .line 585
    iput-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mClientModeManagerScorer:Landroid/util/Pair;

    const/16 v0, 0x3f2

    .line 586
    iput v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mScorerUid:I

    .line 587
    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->clearWifiConnectedNetworkScorer()V

    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 7

    .line 1651
    const-string v0, "Dump of WifiActiveModeWarden"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1652
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Current wifi mode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getCurrentMode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1653
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Wi-Fi is "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getWifiStateName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1654
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NumActiveModeManagers: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getActiveModeManagerCount()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1655
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mIsMultiplePrimaryBugreportTaken: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mIsMultiplePrimaryBugreportTaken:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1656
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiController:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 1657
    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getActiveModeManagers()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_64
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_74

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/ActiveModeManager;

    .line 1658
    invoke-interface {v1, p1, p2, p3}, Lcom/android/server/wifi/ActiveModeManager;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    goto :goto_64

    .line 1660
    :cond_74
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mGraveyard:Lcom/android/server/wifi/ActiveModeWarden$Graveyard;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/wifi/ActiveModeWarden$Graveyard;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 1661
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNative;->isStaStaConcurrencySupported()Z

    move-result v0

    .line 1662
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "STA + STA Concurrency Supported: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    if-eqz v0, :cond_fa

    .line 1664
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "   MBB use-case enabled: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v2, 0x7f02003c

    .line 1665
    invoke-virtual {v1, v2}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1664
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1667
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "   Local only use-case enabled: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v2, 0x7f02003a

    .line 1668
    invoke-virtual {v1, v2}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1667
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1670
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "   Restricted use-case enabled: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v2, 0x7f02003d

    .line 1671
    invoke-virtual {v1, v2}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1670
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1673
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "   Multi internet use-case enabled: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v2, 0x7f02003b

    .line 1674
    invoke-virtual {v1, v2}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1673
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1677
    :cond_fa
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "STA + AP Concurrency Supported: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiNative;->isStaApConcurrencySupported()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1678
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getHalDeviceManager()Lcom/android/server/wifi/HalDeviceManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/wifi/HalDeviceManager;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 1679
    const-string v0, "Wifi handler thread overruns"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1680
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getWifiHandlerLocalLog()Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/wifi/x/android/util/LocalLog;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public emergencyCallStateChanged(Z)V
    .registers 3

    .line 1008
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiController:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const v0, 0x2600e

    invoke-virtual {p0, v0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(II)V

    return-void
.end method

.method public emergencyCallbackModeChanged(Z)V
    .registers 3

    .line 1002
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiController:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const v0, 0x26001

    invoke-virtual {p0, v0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(II)V

    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 3

    .line 557
    iput-boolean p1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mVerboseLoggingEnabled:Z

    .line 558
    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getActiveModeManagers()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ActiveModeManager;

    .line 559
    invoke-interface {v0, p1}, Lcom/android/server/wifi/ActiveModeManager;->enableVerboseLogging(Z)V

    goto :goto_a

    :cond_1a
    return-void
.end method

.method getActiveModeManagers()Ljava/util/Collection;
    .registers 3

    .line 1691
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1692
    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mSoftApManagers:Ljava/util/Set;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 1693
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagersPrimaryLast()Ljava/util/List;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method public getClientModeManagerInRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;)Lcom/android/server/wifi/ConcreteClientModeManager;
    .registers 4

    .line 1317
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mClientModeManagers:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 1318
    invoke-virtual {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v1

    if-ne v1, p1, :cond_6

    return-object v0

    :cond_19
    const/4 p0, 0x0

    return-object p0
.end method

.method public getClientModeManagerTransitioningIntoRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;)Lcom/android/server/wifi/ConcreteClientModeManager;
    .registers 4

    .line 1326
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mClientModeManagers:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 1327
    invoke-virtual {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getTargetRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v1

    if-ne v1, p1, :cond_6

    return-object v0

    :cond_19
    const/4 p0, 0x0

    return-object p0
.end method

.method public getClientModeManagers()Ljava/util/List;
    .registers 2

    .line 1250
    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mClientModeManagers:Ljava/util/Set;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public varargs getClientModeManagersInRoles([Lcom/android/server/wifi/ActiveModeManager$ClientRole;)Ljava/util/List;
    .registers 5

    .line 1335
    invoke-static {p1}, Ljava/util/Set;->of([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p1

    .line 1336
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1337
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mClientModeManagers:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_f
    :goto_f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 1338
    invoke-virtual {v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v2

    if-eqz v2, :cond_f

    .line 1339
    invoke-interface {p1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    .line 1340
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_f

    :cond_2b
    return-object v0
.end method

.method public getConnectionInfo()Landroid/net/wifi/WifiInfo;
    .registers 3

    .line 3145
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mServiceApiLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3146
    :try_start_3
    new-instance v1, Landroid/net/wifi/WifiInfo;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mCurrentConnectionInfo:Landroid/net/wifi/WifiInfo;

    invoke-direct {v1, p0}, Landroid/net/wifi/WifiInfo;-><init>(Landroid/net/wifi/WifiInfo;)V

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception p0

    .line 3147
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw p0
.end method

.method public getCurrentMLDAp()I
    .registers 4

    .line 3208
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 3212
    :cond_8
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mSoftApManagers:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_e
    :goto_e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_40

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/SoftApManager;

    .line 3213
    invoke-virtual {v0}, Lcom/android/server/wifi/SoftApManager;->isStarted()Z

    move-result v2

    if-eqz v2, :cond_e

    invoke-virtual {v0}, Lcom/android/server/wifi/SoftApManager;->getSoftApModeConfiguration()Lcom/android/server/wifi/SoftApModeConfiguration;

    move-result-object v2

    .line 3214
    invoke-virtual {v2}, Lcom/android/server/wifi/SoftApModeConfiguration;->getSoftApConfiguration()Landroid/net/wifi/SoftApConfiguration;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/wifi/SoftApConfiguration;->isIeee80211beEnabled()Z

    move-result v2

    if-eqz v2, :cond_e

    .line 3215
    invoke-virtual {v0}, Lcom/android/server/wifi/SoftApManager;->isBridgedMode()Z

    move-result v2

    if-eqz v2, :cond_3d

    invoke-virtual {v0}, Lcom/android/server/wifi/SoftApManager;->isUsingMlo()Z

    move-result v0

    if-nez v0, :cond_3d

    add-int/lit8 v1, v1, 0x2

    goto :goto_e

    :cond_3d
    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    :cond_40
    return v1
.end method

.method getCurrentMode()Ljava/lang/String;
    .registers 1

    .line 1685
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiController:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getCurrentState()Lcom/android/wifi/x/com/android/internal/util/IState;

    move-result-object p0

    if-nez p0, :cond_b

    .line 1686
    const-string p0, "STATE_MACHINE_EXITED"

    return-object p0

    :cond_b
    invoke-interface {p0}, Lcom/android/wifi/x/com/android/internal/util/IState;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getCurrentNetwork()Landroid/net/Network;
    .registers 2

    .line 3125
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mServiceApiLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3126
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mCurrentNetwork:Landroid/net/Network;

    monitor-exit v0

    return-object p0

    :catchall_7
    move-exception p0

    .line 3127
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public getDeviceMobilityState()I
    .registers 1

    .line 3195
    iget p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mDeviceMobilityState:I

    return p0
.end method

.method public getInternetConnectivityClientModeManagers()Ljava/util/List;
    .registers 4

    .line 1228
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1229
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mClientModeManagers:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_b
    :goto_b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 1230
    invoke-virtual {v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v2

    instance-of v2, v2, Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-eqz v2, :cond_b

    .line 1231
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    :cond_23
    return-object v0
.end method

.method public getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;
    .registers 2

    .line 1215
    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManagerNullable()Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v0

    if-eqz v0, :cond_7

    return-object v0

    .line 1218
    :cond_7
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mDefaultClientModeManager:Lcom/android/server/wifi/DefaultClientModeManager;

    return-object p0
.end method

.method public getPrimaryClientModeManagerNullable()Lcom/android/server/wifi/ConcreteClientModeManager;
    .registers 2

    .line 1202
    sget-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagerInRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object p0

    return-object p0
.end method

.method public getSecondaryRequestWs()Ljava/util/Set;
    .registers 3

    .line 251
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mServiceApiLock:Ljava/lang/Object;

    monitor-enter v0

    .line 252
    :try_start_3
    new-instance v1, Landroid/util/ArraySet;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mRequestWs:Landroid/util/ArraySet;

    invoke-direct {v1, p0}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception p0

    .line 253
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw p0
.end method

.method public getSupportedFeatureSet()Ljava/util/BitSet;
    .registers 2

    .line 3098
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mServiceApiLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3099
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mSupportedFeatureSet:Ljava/util/BitSet;

    monitor-exit v0

    return-object p0

    :catchall_7
    move-exception p0

    .line 3100
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public getWifiState()I
    .registers 1

    .line 279
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiState:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p0

    return p0
.end method

.method public handleSatelliteModeChange()V
    .registers 2

    .line 3200
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mSettingsStore:Lcom/android/server/wifi/WifiSettingsStore;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiSettingsStore;->updateSatelliteModeTracker()V

    .line 3201
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiController:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const v0, 0x2601c

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    return-void
.end method

.method public hasPrimaryClientModeManager()Z
    .registers 2

    .line 1179
    sget-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagerInRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object p0

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public isBandSupportedForSta(I)Z
    .registers 2

    .line 3109
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mBandsSupported:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p0

    and-int/2addr p0, p1

    if-eqz p0, :cond_b

    const/4 p0, 0x1

    return p0

    :cond_b
    const/4 p0, 0x0

    return p0
.end method

.method isInEmergencyMode()Z
    .registers 1

    .line 1703
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiController:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getCurrentState()Lcom/android/wifi/x/com/android/internal/util/IState;

    move-result-object p0

    .line 1704
    check-cast p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;

    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->isInEmergencyMode()Z

    move-result p0

    return p0
.end method

.method public isShuttingDown()Z
    .registers 1

    .line 646
    iget-boolean p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mIsShuttingdown:Z

    return p0
.end method

.method public isSoftApRestartingForCcChange(I)Z
    .registers 3

    .line 979
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mServiceApiLock:Ljava/lang/Object;

    monitor-enter v0

    .line 980
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mCurrentSoftApModesRestartingForCcChange:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    .line 981
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p0
.end method

.method public isStaStaConcurrencySupportedForLocalOnlyConnections()Z
    .registers 2

    .line 701
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNative;->isStaStaConcurrencySupported()Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f02003a

    .line 702
    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    if-eqz p0, :cond_15

    const/4 p0, 0x1

    return p0

    :cond_15
    const/4 p0, 0x0

    return p0
.end method

.method public isStaStaConcurrencySupportedForMbb()Z
    .registers 2

    .line 711
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNative;->isStaStaConcurrencySupported()Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f02003c

    .line 712
    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    if-eqz p0, :cond_15

    const/4 p0, 0x1

    return p0

    :cond_15
    const/4 p0, 0x0

    return p0
.end method

.method public isStaStaConcurrencySupportedForMultiInternet()Z
    .registers 2

    .line 731
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNative;->isStaStaConcurrencySupported()Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f02003b

    .line 732
    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    if-eqz p0, :cond_15

    const/4 p0, 0x1

    return p0

    :cond_15
    const/4 p0, 0x0

    return p0
.end method

.method public isStaStaConcurrencySupportedForRestrictedConnections()Z
    .registers 2

    .line 721
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNative;->isStaStaConcurrencySupported()Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f02003d

    .line 722
    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    if-eqz p0, :cond_15

    const/4 p0, 0x1

    return p0

    :cond_15
    const/4 p0, 0x0

    return p0
.end method

.method public notifyShuttingDown()V
    .registers 2

    const/4 v0, 0x1

    .line 641
    iput-boolean v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mIsShuttingdown:Z

    return-void
.end method

.method public onIdleModeChanged(Z)V
    .registers 3

    .line 288
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mClientModeManagers:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ClientModeManager;

    .line 289
    invoke-interface {v0, p1}, Lcom/android/server/wifi/ClientMode;->onIdleModeChanged(Z)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method public onNetworkStateChanged(II)V
    .registers 9

    .line 883
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiNetworkStateChangedListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 884
    iget-boolean v1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mVerboseLoggingEnabled:Z

    const-string v2, "WifiActiveModeWarden"

    if-eqz v1, :cond_25

    .line 885
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Sending onWifiNetworkStateChanged cmmRole="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " state="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_25
    const/4 v1, 0x0

    .line 896
    :goto_26
    iget-object v3, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiNetworkStateChangedListeners:Landroid/os/RemoteCallbackList;

    if-ge v1, v0, :cond_49

    .line 890
    :try_start_2a
    invoke-virtual {v3, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/IWifiNetworkStateChangedListener;

    .line 891
    invoke-interface {v3, p1, p2}, Landroid/net/wifi/IWifiNetworkStateChangedListener;->onWifiNetworkStateChanged(II)V
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2a .. :try_end_33} :catch_34

    goto :goto_46

    :catch_34
    move-exception v3

    .line 893
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Failure calling onWifiNetworkStateChanged"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_46
    add-int/lit8 v1, v1, 0x1

    goto :goto_26

    .line 896
    :cond_49
    invoke-virtual {v3}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method public recoveryDisableWifi()V
    .registers 2

    .line 834
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiController:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const v0, 0x26013

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    return-void
.end method

.method public recoveryRestartWifi(IZ)V
    .registers 5

    .line 843
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiController:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const v0, 0x26011

    .line 844
    invoke-static {p1}, Lcom/android/server/wifi/SelfRecovery;->getRecoveryReasonAsString(I)Ljava/lang/String;

    move-result-object v1

    .line 843
    invoke-virtual {p0, v0, p1, p2, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method public registerLohsCallback(Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;)V
    .registers 2

    .line 336
    iput-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mLohsCallback:Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;

    return-void
.end method

.method public registerModeChangeCallback(Lcom/android/server/wifi/ActiveModeWarden$ModeChangeCallback;)V
    .registers 2

    if-nez p1, :cond_a

    .line 595
    const-string p0, "WifiActiveModeWarden"

    const-string p1, "Cannot register a null ModeChangeCallback"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 598
    :cond_a
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mCallbacks:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public registerPrimaryClientModeManagerChangedCallback(Lcom/android/server/wifi/ActiveModeWarden$PrimaryClientModeManagerChangedCallback;)V
    .registers 3

    if-nez p1, :cond_a

    .line 616
    const-string p0, "WifiActiveModeWarden"

    const-string p1, "Cannot register a null PrimaryClientModeManagerChangedCallback"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 619
    :cond_a
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mPrimaryChangedCallbacks:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 621
    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManagerNullable()Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object p0

    if-eqz p0, :cond_19

    const/4 v0, 0x0

    .line 622
    invoke-interface {p1, v0, p0}, Lcom/android/server/wifi/ActiveModeWarden$PrimaryClientModeManagerChangedCallback;->onChange(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V

    :cond_19
    return-void
.end method

.method public registerSoftApCallback(Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;)V
    .registers 2

    .line 328
    iput-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mSoftApCallback:Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;

    return-void
.end method

.method public registerSubsystemRestartCallback(Landroid/net/wifi/ISubsystemRestartCallback;)Z
    .registers 2

    .line 852
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mRestartCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    move-result p0

    return p0
.end method

.method public removeClientModeManager(Lcom/android/server/wifi/ClientModeManager;)V
    .registers 3

    .line 1171
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiController:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const v0, 0x2601b

    invoke-virtual {p0, v0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(ILjava/lang/Object;)V

    return-void
.end method

.method public removeWifiNetworkStateChangedListener(Landroid/net/wifi/IWifiNetworkStateChangedListener;)Z
    .registers 2

    .line 876
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiNetworkStateChangedListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    move-result p0

    return p0
.end method

.method public removeWifiStateChangedListener(Landroid/net/wifi/IWifiStateChangedListener;)V
    .registers 2

    .line 309
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiStateChangedListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    return-void
.end method

.method public requestLocalOnlyClientModeManager(Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;Landroid/os/WorkSource;Ljava/lang/String;Ljava/lang/String;ZZ)V
    .registers 15

    .line 1084
    const-string v0, "WifiActiveModeWarden"

    if-nez p1, :cond_a

    .line 1085
    const-string p0, "Cannot provide a null ExternalClientModeManagerRequestListener"

    invoke-static {v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_a
    if-nez p2, :cond_12

    .line 1089
    const-string p0, "Cannot provide a null WorkSource"

    invoke-static {v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1093
    :cond_12
    new-instance v1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;

    sget-object v4, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_LOCAL_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    move-object v2, p1

    move-object v3, p2

    move-object v5, p3

    move-object v6, p4

    move v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;-><init>(Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;Landroid/os/WorkSource;Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 1096
    iput-boolean p6, v1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->preferSecondarySta:Z

    .line 1098
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiController:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const p1, 0x2601a

    invoke-virtual {p0, p1, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(ILjava/lang/Object;)V

    return-void
.end method

.method public requestSecondaryLongLivedClientModeManager(Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;Landroid/os/WorkSource;Ljava/lang/String;Ljava/lang/String;)V
    .registers 12

    .line 1116
    const-string v0, "WifiActiveModeWarden"

    if-nez p1, :cond_a

    .line 1117
    const-string p0, "Cannot provide a null ExternalClientModeManagerRequestListener"

    invoke-static {v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_a
    if-nez p2, :cond_12

    .line 1121
    const-string p0, "Cannot provide a null WorkSource"

    invoke-static {v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1124
    :cond_12
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiController:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    new-instance v0, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;

    sget-object v3, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    const/4 v6, 0x0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;-><init>(Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;Landroid/os/WorkSource;Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;Ljava/lang/String;Ljava/lang/String;Z)V

    const p1, 0x2601a

    invoke-virtual {p0, p1, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(ILjava/lang/Object;)V

    return-void
.end method

.method public requestSecondaryTransientClientModeManager(Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;Landroid/os/WorkSource;Ljava/lang/String;Ljava/lang/String;)V
    .registers 12

    .line 1145
    const-string v0, "WifiActiveModeWarden"

    if-nez p1, :cond_a

    .line 1146
    const-string p0, "Cannot provide a null ExternalClientModeManagerRequestListener"

    invoke-static {v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_a
    if-nez p2, :cond_12

    .line 1150
    const-string p0, "Cannot provide a null WorkSource"

    invoke-static {v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1153
    :cond_12
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiController:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    new-instance v0, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;

    sget-object v3, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_TRANSIENT:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    const/4 v6, 0x0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;-><init>(Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;Landroid/os/WorkSource;Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;Ljava/lang/String;Ljava/lang/String;Z)V

    const p1, 0x2601a

    invoke-virtual {p0, p1, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(ILjava/lang/Object;)V

    return-void
.end method

.method public restartSoftApForCcChange(Lcom/android/server/wifi/SoftApModeConfiguration;Landroid/os/WorkSource;)V
    .registers 8

    .line 966
    invoke-virtual {p1}, Lcom/android/server/wifi/SoftApModeConfiguration;->getTargetMode()I

    move-result v0

    .line 967
    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mServiceApiLock:Ljava/lang/Object;

    monitor-enter v1

    .line 968
    :try_start_7
    iget-object v2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mCurrentSoftApModesRestartingForCcChange:Ljava/util/Set;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 969
    iget-object v2, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiController:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const/4 v3, 0x0

    const v4, 0x2600a

    invoke-virtual {v2, v4, v3, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(III)V

    .line 970
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiController:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    .line 971
    invoke-static {p1, p2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p1

    const/4 p2, 0x1

    .line 970
    invoke-virtual {p0, v4, p2, v3, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 972
    monitor-exit v1

    return-void

    :catchall_25
    move-exception p0

    monitor-exit v1
    :try_end_27
    .catchall {:try_start_7 .. :try_end_27} :catchall_25

    throw p0
.end method

.method public scanAlwaysModeChanged()V
    .registers 3

    .line 1014
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiController:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const v0, 0x26007

    sget-object v1, Lcom/android/server/wifi/ActiveModeWarden;->INTERNAL_REQUESTOR_WS:Landroid/os/WorkSource;

    invoke-virtual {p0, v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(ILjava/lang/Object;)V

    return-void
.end method

.method protected setCurrentNetwork(Landroid/net/Network;)V
    .registers 3

    .line 3135
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mServiceApiLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3136
    :try_start_3
    iput-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mCurrentNetwork:Landroid/net/Network;

    .line 3137
    monitor-exit v0

    return-void

    :catchall_7
    move-exception p0

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public setDeviceMobilityState(I)V
    .registers 2

    .line 3184
    iput p1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mDeviceMobilityState:I

    .line 3185
    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManagerNullable()Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object p0

    if-eqz p0, :cond_b

    .line 3187
    invoke-interface {p0, p1}, Lcom/android/server/wifi/ClientMode;->onDeviceMobilityStateUpdated(I)V

    :cond_b
    return-void
.end method

.method public setEmergencyScanRequestInProgress(Z)V
    .registers 5

    .line 1025
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiController:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    .line 1027
    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mContext:Landroid/net/wifi/WifiContext;

    .line 1029
    invoke-virtual {v1, p0}, Lcom/android/server/wifi/FrameworkFacade;->getSettingsWorkSource(Landroid/content/Context;)Landroid/os/WorkSource;

    move-result-object p0

    const v1, 0x26002

    const/4 v2, 0x0

    .line 1025
    invoke-virtual {v0, v1, p1, v2, p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method public setWifiConnectedNetworkScorer(Landroid/os/IBinder;Landroid/net/wifi/IWifiConnectedNetworkScorer;I)Z
    .registers 5

    .line 570
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mExternalScoreUpdateObserverProxy:Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;

    invoke-interface {p2, v0}, Landroid/net/wifi/IWifiConnectedNetworkScorer;->onSetScoreUpdateObserver(Landroid/net/wifi/IScoreUpdateObserver;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_16

    .line 575
    invoke-static {p1, p2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mClientModeManagerScorer:Landroid/util/Pair;

    .line 576
    iput p3, p0, Lcom/android/server/wifi/ActiveModeWarden;->mScorerUid:I

    .line 577
    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/wifi/ClientMode;->setWifiConnectedNetworkScorer(Landroid/os/IBinder;Landroid/net/wifi/IWifiConnectedNetworkScorer;I)Z

    move-result p0

    return p0

    :catch_16
    move-exception p0

    .line 572
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Unable to set score update observer "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "WifiActiveModeWarden"

    invoke-static {p2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return p0
.end method

.method public setWifiStateForApiCalls(I)V
    .registers 5

    .line 221
    const-string v0, "WifiActiveModeWarden"

    if-eqz p1, :cond_22

    const/4 v1, 0x1

    if-eq p1, v1, :cond_22

    const/4 v1, 0x2

    if-eq p1, v1, :cond_22

    const/4 v1, 0x3

    if-eq p1, v1, :cond_22

    const/4 v1, 0x4

    if-eq p1, v1, :cond_22

    .line 240
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "attempted to set an invalid state: "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 227
    :cond_22
    iget-boolean v1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_37

    .line 228
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setting wifi state to: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    :cond_37
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiState:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-eq v0, p1, :cond_52

    .line 231
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiState:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 232
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden;->notifyRemoteWifiStateChangedListeners()V

    .line 233
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getRttServiceImpl()Lcom/android/server/wifi/rtt/RttServiceImpl;

    move-result-object p0

    if-eqz p0, :cond_52

    .line 235
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/rtt/RttServiceImpl;->setWifiState(I)V

    :cond_52
    return-void
.end method

.method public start()V
    .registers 9

    .line 738
    new-instance v0, Lcom/android/server/wifi/ActiveModeWarden$1;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/ActiveModeWarden$1;-><init>(Lcom/android/server/wifi/ActiveModeWarden;)V

    .line 747
    new-instance v1, Lcom/android/server/wifi/ActiveModeWarden$2;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/ActiveModeWarden$2;-><init>(Lcom/android/server/wifi/ActiveModeWarden;)V

    .line 762
    new-instance v2, Lcom/android/server/wifi/ActiveModeWarden$3;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/ActiveModeWarden$3;-><init>(Lcom/android/server/wifi/ActiveModeWarden;)V

    .line 771
    new-instance v3, Lcom/android/server/wifi/ActiveModeWarden$4;

    invoke-direct {v3, p0}, Lcom/android/server/wifi/ActiveModeWarden$4;-><init>(Lcom/android/server/wifi/ActiveModeWarden;)V

    .line 781
    iget-object v4, p0, Lcom/android/server/wifi/ActiveModeWarden;->mContext:Landroid/net/wifi/WifiContext;

    new-instance v5, Landroid/content/IntentFilter;

    const-string v6, "android.location.MODE_CHANGED"

    invoke-direct {v5, v6}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lcom/android/server/wifi/ActiveModeWarden;->mHandler:Landroid/os/Handler;

    const/4 v7, 0x0

    invoke-virtual {v4, v0, v5, v7, v6}, Landroid/net/wifi/WifiContext;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 783
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v4, 0x7f02008f

    invoke-virtual {v0, v4}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result v0

    .line 797
    iget-object v4, p0, Lcom/android/server/wifi/ActiveModeWarden;->mContext:Landroid/net/wifi/WifiContext;

    new-instance v5, Landroid/content/IntentFilter;

    const-string v6, "android.intent.action.AIRPLANE_MODE"

    invoke-direct {v5, v6}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1, v5}, Landroid/net/wifi/WifiContext;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 799
    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mContext:Landroid/net/wifi/WifiContext;

    new-instance v4, Landroid/content/IntentFilter;

    const-string v5, "android.intent.action.EMERGENCY_CALLBACK_MODE_CHANGED"

    invoke-direct {v4, v5}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2, v4}, Landroid/net/wifi/WifiContext;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    if-eqz v0, :cond_52

    .line 802
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mContext:Landroid/net/wifi/WifiContext;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.EMERGENCY_CALL_STATE_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3, v1}, Landroid/net/wifi/WifiContext;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 806
    :cond_52
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 807
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiNative;->isP2pStaConcurrencySupported()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_68

    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 808
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiNative;->isNanStaConcurrencySupported()Z

    move-result v1

    if-eqz v1, :cond_66

    goto :goto_68

    :cond_66
    move v1, v2

    goto :goto_69

    :cond_68
    :goto_68
    const/4 v1, 0x1

    .line 806
    :goto_69
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiGlobals;->setD2dStaConcurrencySupported(Z)V

    .line 810
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v0, v7}, Lcom/android/server/wifi/WifiNative;->getSupportedFeatureSet(Ljava/lang/String;)Ljava/util/BitSet;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 811
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiNative;->isStaApConcurrencySupported()Z

    move-result v1

    iget-object v3, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 812
    invoke-virtual {v3}, Lcom/android/server/wifi/WifiNative;->isStaStaConcurrencySupported()Z

    move-result v3

    .line 810
    invoke-direct {p0, v0, v1, v3}, Lcom/android/server/wifi/ActiveModeWarden;->setSupportedFeatureSet(Ljava/util/BitSet;ZZ)V

    .line 814
    new-instance v0, Lcom/android/server/wifi/ActiveModeWarden$5;

    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mHandler:Landroid/os/Handler;

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/ActiveModeWarden$5;-><init>(Lcom/android/server/wifi/ActiveModeWarden;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mSatelliteModeContentObserver:Landroid/database/ContentObserver;

    .line 820
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mContext:Landroid/net/wifi/WifiContext;

    const-string v3, "satellite_mode_radios"

    .line 822
    invoke-static {v3}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/wifi/ActiveModeWarden;->mSatelliteModeContentObserver:Landroid/database/ContentObserver;

    .line 820
    invoke-virtual {v0, v1, v3, v2, v4}, Lcom/android/server/wifi/FrameworkFacade;->registerContentObserver(Landroid/content/Context;Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 824
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mContext:Landroid/net/wifi/WifiContext;

    const-string v3, "satellite_mode_enabled"

    .line 826
    invoke-static {v3}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/wifi/ActiveModeWarden;->mSatelliteModeContentObserver:Landroid/database/ContentObserver;

    .line 824
    invoke-virtual {v0, v1, v3, v2, v4}, Lcom/android/server/wifi/FrameworkFacade;->registerContentObserver(Landroid/content/Context;Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 829
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiController:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->start()V

    return-void
.end method

.method public startSoftAp(Lcom/android/server/wifi/SoftApModeConfiguration;Landroid/os/WorkSource;)V
    .registers 5

    .line 912
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiController:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const/4 v0, 0x0

    .line 913
    invoke-static {p1, p2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p1

    const p2, 0x2600a

    const/4 v1, 0x1

    .line 912
    invoke-virtual {p0, p2, v1, v0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method public stopAllClientModeManagersInRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;)V
    .registers 5

    .line 1240
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mClientModeManagers:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 1241
    invoke-virtual {v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v2

    if-ne v2, p1, :cond_6

    .line 1242
    invoke-direct {p0, v1}, Lcom/android/server/wifi/ActiveModeWarden;->stopAdditionalClientModeManager(Lcom/android/server/wifi/ClientModeManager;)V

    goto :goto_6

    :cond_1c
    return-void
.end method

.method public stopSoftAp(I)V
    .registers 4

    .line 918
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiController:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const v0, 0x2600a

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(III)V

    return-void
.end method

.method public unregisterSubsystemRestartCallback(Landroid/net/wifi/ISubsystemRestartCallback;)Z
    .registers 2

    .line 861
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mRestartCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    move-result p0

    return p0
.end method

.method public updateClientScanModeAfterCountryCodeUpdate(Ljava/lang/String;)V
    .registers 2

    if-eqz p1, :cond_5

    .line 1975
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden;->updateClientScanMode()V

    :cond_5
    return-void
.end method

.method public updateCurrentConnectionInfo()V
    .registers 3

    .line 3154
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mServiceApiLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3155
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/server/wifi/ClientMode;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden;->mCurrentConnectionInfo:Landroid/net/wifi/WifiInfo;

    .line 3156
    monitor-exit v0

    return-void

    :catchall_f
    move-exception p0

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p0
.end method

.method public updateMetrics()V
    .registers 2

    .line 1960
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->isStaStaConcurrencySupportedForMbb()Z

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/WifiMetrics;->setIsMakeBeforeBreakSupported(Z)V

    return-void
.end method

.method public updateSoftApCapability(Landroid/net/wifi/SoftApCapability;I)V
    .registers 5

    .line 992
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiController:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const v0, 0x26018

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p2, v1, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method public updateSoftApConfiguration(Landroid/net/wifi/SoftApConfiguration;)V
    .registers 3

    .line 997
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiController:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const v0, 0x26019

    invoke-virtual {p0, v0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(ILjava/lang/Object;)V

    return-void
.end method

.method public wifiToggled(Landroid/os/WorkSource;)V
    .registers 3

    .line 902
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden;->mWifiController:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const v0, 0x26008

    invoke-virtual {p0, v0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(ILjava/lang/Object;)V

    return-void
.end method
