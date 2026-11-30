.class public Lcom/android/server/wifi/SoftApManager;
.super Ljava/lang/Object;
.source "SoftApManager.java"

# interfaces
.implements Lcom/android/server/wifi/ActiveModeManager;


# static fields
.field private static final FORMATTER:Ljava/text/SimpleDateFormat;

.field static final SOFT_AP_PENDING_DISCONNECTION_CHECK_DELAY_MS:J = 0x3e8L

.field public static final SOFT_AP_SEND_MESSAGE_TIMEOUT_TAG:Ljava/lang/String; = "SoftApManager Soft AP Send Message Timeout on "


# instance fields
.field private final mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

.field private mAllowedClientList:Ljava/util/Set;

.field private mApInterfaceName:Ljava/lang/String;

.field private mBlockedClientList:Ljava/util/Set;

.field private mBridgedModeOpportunisticsShutdownTimeoutEnabled:Z

.field private final mCmiListener:Lcom/android/server/wifi/ClientModeImplListener;

.field private final mCmiMonitor:Lcom/android/server/wifi/ClientModeImplMonitor;

.field private final mCoexListener:Lcom/android/server/wifi/coex/CoexManager$CoexListener;

.field private final mCoexManager:Lcom/android/server/wifi/coex/CoexManager;

.field private mConnectedClientWithApInfoMap:Ljava/util/Map;

.field private final mContext:Landroid/net/wifi/WifiContext;

.field private mCountryCode:Ljava/lang/String;

.field private mCurrentApState:I

.field private mCurrentExistingMLD:I

.field private mCurrentSoftApCapability:Landroid/net/wifi/SoftApCapability;

.field private mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

.field private mCurrentSoftApInfoMap:Ljava/util/Map;

.field private mDefaultShutdownIdleInstanceInBridgedModeTimeoutMillis:J

.field private mDefaultShutdownTimeoutMillis:J

.field private mEverReportMetricsForMaxClient:Z

.field private final mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private final mId:J

.field private mIfaceIsDestroyed:Z

.field private mIfaceIsUp:Z

.field private final mInterfaceConflictManager:Lcom/android/server/wifi/InterfaceConflictManager;

.field private final mIsDisableShutDownBridgedModeIdleInstanceTimerWhenPlugged:Z

.field private mIsMLDApSupportMLO:Z

.field private mIsPlugged:Z

.field private mIsSoftApStartedEventWritten:Z

.field private mIsUnsetBssid:Z

.field private mIsUsingMlo:Z

.field private mIsUsingPersistentSoftApConfiguration:Z

.field private mMaxConnectedClients:I

.field private mMaximumNumberOfMLDSupported:I

.field private final mModeListener:Lcom/android/server/wifi/ActiveModeManager$Listener;

.field mPendingDisconnectClients:Ljava/util/Map;

.field private mRequestorWs:Landroid/os/WorkSource;

.field private final mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

.field private mRole:Lcom/android/server/wifi/ActiveModeManager$SoftApRole;

.field private mSafeChannelFrequencyList:Ljava/util/Set;

.field private final mSarManager:Lcom/android/server/wifi/SarManager;

.field private final mSoftApCallback:Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;

.field private final mSoftApHalCallback:Lcom/android/server/wifi/WifiNative$SoftApHalCallback;

.field private final mSoftApNotifier:Lcom/android/server/wifi/SoftApNotifier;

.field public mSoftApTimeoutMessageMap:Ljava/util/Map;

.field private mSpecifiedModeConfiguration:Lcom/android/server/wifi/SoftApModeConfiguration;

.field private mStartTimestampMs:J

.field private final mStateMachine:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

.field private mTimeoutEnabled:Z

.field private mVerboseLoggingEnabled:Z

.field private final mWifiApConfigStore:Lcom/android/server/wifi/WifiApConfigStore;

.field private mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;


# direct methods
.method static bridge synthetic -$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/ActiveModeWarden;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAllowedClientList(Lcom/android/server/wifi/SoftApManager;)Ljava/util/Set;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mAllowedClientList:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmApInterfaceName(Lcom/android/server/wifi/SoftApManager;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mApInterfaceName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBlockedClientList(Lcom/android/server/wifi/SoftApManager;)Ljava/util/Set;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mBlockedClientList:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBridgedModeOpportunisticsShutdownTimeoutEnabled(Lcom/android/server/wifi/SoftApManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/SoftApManager;->mBridgedModeOpportunisticsShutdownTimeoutEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmCmiListener(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/ClientModeImplListener;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mCmiListener:Lcom/android/server/wifi/ClientModeImplListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCmiMonitor(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/ClientModeImplMonitor;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mCmiMonitor:Lcom/android/server/wifi/ClientModeImplMonitor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCoexListener(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/coex/CoexManager$CoexListener;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mCoexListener:Lcom/android/server/wifi/coex/CoexManager$CoexListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCoexManager(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/coex/CoexManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mCoexManager:Lcom/android/server/wifi/coex/CoexManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmConnectedClientWithApInfoMap(Lcom/android/server/wifi/SoftApManager;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mConnectedClientWithApInfoMap:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/wifi/SoftApManager;)Landroid/net/wifi/WifiContext;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mContext:Landroid/net/wifi/WifiContext;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCountryCode(Lcom/android/server/wifi/SoftApManager;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mCountryCode:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCurrentExistingMLD(Lcom/android/server/wifi/SoftApManager;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentExistingMLD:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmCurrentSoftApCapability(Lcom/android/server/wifi/SoftApManager;)Landroid/net/wifi/SoftApCapability;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApCapability:Landroid/net/wifi/SoftApCapability;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCurrentSoftApConfiguration(Lcom/android/server/wifi/SoftApManager;)Landroid/net/wifi/SoftApConfiguration;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCurrentSoftApInfoMap(Lcom/android/server/wifi/SoftApManager;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApInfoMap:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDefaultShutdownTimeoutMillis(Lcom/android/server/wifi/SoftApManager;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Lcom/android/server/wifi/SoftApManager;->mDefaultShutdownTimeoutMillis:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmIfaceIsDestroyed(Lcom/android/server/wifi/SoftApManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/SoftApManager;->mIfaceIsDestroyed:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIfaceIsUp(Lcom/android/server/wifi/SoftApManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/SoftApManager;->mIfaceIsUp:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmInterfaceConflictManager(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/InterfaceConflictManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mInterfaceConflictManager:Lcom/android/server/wifi/InterfaceConflictManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsDisableShutDownBridgedModeIdleInstanceTimerWhenPlugged(Lcom/android/server/wifi/SoftApManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/SoftApManager;->mIsDisableShutDownBridgedModeIdleInstanceTimerWhenPlugged:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsMLDApSupportMLO(Lcom/android/server/wifi/SoftApManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/SoftApManager;->mIsMLDApSupportMLO:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsPlugged(Lcom/android/server/wifi/SoftApManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/SoftApManager;->mIsPlugged:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsUsingMlo(Lcom/android/server/wifi/SoftApManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/SoftApManager;->mIsUsingMlo:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsUsingPersistentSoftApConfiguration(Lcom/android/server/wifi/SoftApManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/SoftApManager;->mIsUsingPersistentSoftApConfiguration:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmMaxConnectedClients(Lcom/android/server/wifi/SoftApManager;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/SoftApManager;->mMaxConnectedClients:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmMaximumNumberOfMLDSupported(Lcom/android/server/wifi/SoftApManager;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/SoftApManager;->mMaximumNumberOfMLDSupported:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmModeListener(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/ActiveModeManager$Listener;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mModeListener:Lcom/android/server/wifi/ActiveModeManager$Listener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRequestorWs(Lcom/android/server/wifi/SoftApManager;)Landroid/os/WorkSource;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mRequestorWs:Landroid/os/WorkSource;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmResourceCache(Lcom/android/server/wifi/SoftApManager;)Landroid/net/wifi/util/WifiResourceCache;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSafeChannelFrequencyList(Lcom/android/server/wifi/SoftApManager;)Ljava/util/Set;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mSafeChannelFrequencyList:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSarManager(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/SarManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mSarManager:Lcom/android/server/wifi/SarManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSoftApCallback(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mSoftApCallback:Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSoftApNotifier(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/SoftApNotifier;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mSoftApNotifier:Lcom/android/server/wifi/SoftApNotifier;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSpecifiedModeConfiguration(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/SoftApModeConfiguration;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mSpecifiedModeConfiguration:Lcom/android/server/wifi/SoftApModeConfiguration;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStateMachine(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mStateMachine:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTimeoutEnabled(Lcom/android/server/wifi/SoftApManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/SoftApManager;->mTimeoutEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/WifiInjector;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/WifiMetrics;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiNative(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/WifiNative;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmApInterfaceName(Lcom/android/server/wifi/SoftApManager;Ljava/lang/String;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/SoftApManager;->mApInterfaceName:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmCountryCode(Lcom/android/server/wifi/SoftApManager;Ljava/lang/String;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/SoftApManager;->mCountryCode:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmCurrentSoftApCapability(Lcom/android/server/wifi/SoftApManager;Landroid/net/wifi/SoftApCapability;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApCapability:Landroid/net/wifi/SoftApCapability;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmCurrentSoftApConfiguration(Lcom/android/server/wifi/SoftApManager;Landroid/net/wifi/SoftApConfiguration;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmEverReportMetricsForMaxClient(Lcom/android/server/wifi/SoftApManager;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/SoftApManager;->mEverReportMetricsForMaxClient:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIfaceIsDestroyed(Lcom/android/server/wifi/SoftApManager;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/SoftApManager;->mIfaceIsDestroyed:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIfaceIsUp(Lcom/android/server/wifi/SoftApManager;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/SoftApManager;->mIfaceIsUp:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsPlugged(Lcom/android/server/wifi/SoftApManager;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/SoftApManager;->mIsPlugged:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsUsingMlo(Lcom/android/server/wifi/SoftApManager;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/SoftApManager;->mIsUsingMlo:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmMaxConnectedClients(Lcom/android/server/wifi/SoftApManager;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/SoftApManager;->mMaxConnectedClients:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRequestorWs(Lcom/android/server/wifi/SoftApManager;Landroid/os/WorkSource;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/SoftApManager;->mRequestorWs:Landroid/os/WorkSource;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRole(Lcom/android/server/wifi/SoftApManager;Lcom/android/server/wifi/ActiveModeManager$SoftApRole;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/SoftApManager;->mRole:Lcom/android/server/wifi/ActiveModeManager$SoftApRole;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSpecifiedModeConfiguration(Lcom/android/server/wifi/SoftApManager;Lcom/android/server/wifi/SoftApModeConfiguration;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/SoftApManager;->mSpecifiedModeConfiguration:Lcom/android/server/wifi/SoftApModeConfiguration;

    return-void
.end method

.method static bridge synthetic -$$Nest$maddClientToPendingDisconnectionList(Lcom/android/server/wifi/SoftApManager;Landroid/net/wifi/WifiClient;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SoftApManager;->addClientToPendingDisconnectionList(Landroid/net/wifi/WifiClient;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcheckSoftApClient(Lcom/android/server/wifi/SoftApManager;Landroid/net/wifi/SoftApConfiguration;Landroid/net/wifi/WifiClient;)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SoftApManager;->checkSoftApClient(Landroid/net/wifi/SoftApConfiguration;Landroid/net/wifi/WifiClient;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mconfigureInternalConfiguration(Lcom/android/server/wifi/SoftApManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->configureInternalConfiguration()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetConnectedClientList(Lcom/android/server/wifi/SoftApManager;)Ljava/util/List;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->getConnectedClientList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetHighestFrequencyInstance(Lcom/android/server/wifi/SoftApManager;Ljava/util/Set;)Ljava/lang/String;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SoftApManager;->getHighestFrequencyInstance(Ljava/util/Set;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetShutdownIdleInstanceInBridgedModeTimeoutMillis(Lcom/android/server/wifi/SoftApManager;)J
    .registers 3

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->getShutdownIdleInstanceInBridgedModeTimeoutMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$mgetShutdownTimeoutMillis(Lcom/android/server/wifi/SoftApManager;)J
    .registers 3

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->getShutdownTimeoutMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$mgetTag(Lcom/android/server/wifi/SoftApManager;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->getTag()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetVendorData(Lcom/android/server/wifi/SoftApManager;)Ljava/util/List;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->getVendorData()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhandleStartSoftApFailure(Lcom/android/server/wifi/SoftApManager;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SoftApManager;->handleStartSoftApFailure(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$misBridgeRequired(Lcom/android/server/wifi/SoftApManager;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->isBridgeRequired()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$monL2Connected(Lcom/android/server/wifi/SoftApManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SoftApManager;->onL2Connected(Lcom/android/server/wifi/ConcreteClientModeManager;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetCountryCode(Lcom/android/server/wifi/SoftApManager;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->setCountryCode()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mstartSoftAp(Lcom/android/server/wifi/SoftApManager;)I
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->startSoftAp()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mstopSoftAp(Lcom/android/server/wifi/SoftApManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->stopSoftAp()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateApState(Lcom/android/server/wifi/SoftApManager;III)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SoftApManager;->updateApState(III)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateChangeableConfiguration(Lcom/android/server/wifi/SoftApManager;Landroid/net/wifi/SoftApConfiguration;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SoftApManager;->updateChangeableConfiguration(Landroid/net/wifi/SoftApConfiguration;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateSafeChannelFrequencyList(Lcom/android/server/wifi/SoftApManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->updateSafeChannelFrequencyList()V

    return-void
.end method

.method static bridge synthetic -$$Nest$museMultilinkMloSoftAp(Lcom/android/server/wifi/SoftApManager;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->useMultilinkMloSoftAp()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mwriteSoftApStoppedEvent(Lcom/android/server/wifi/SoftApManager;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SoftApManager;->writeSoftApStoppedEvent(I)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 276
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "MM-dd HH:mm:ss.SSS"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/android/server/wifi/SoftApManager;->FORMATTER:Ljava/text/SimpleDateFormat;

    return-void
.end method

.method public constructor <init>(Landroid/net/wifi/WifiContext;Landroid/os/Looper;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/coex/CoexManager;Lcom/android/server/wifi/InterfaceConflictManager;Lcom/android/server/wifi/ActiveModeManager$Listener;Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;Lcom/android/server/wifi/WifiApConfigStore;Lcom/android/server/wifi/SoftApModeConfiguration;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/SarManager;Lcom/android/server/wifi/WifiDiagnostics;Lcom/android/server/wifi/SoftApNotifier;Lcom/android/server/wifi/ClientModeImplMonitor;Lcom/android/server/wifi/ActiveModeWarden;JLandroid/os/WorkSource;Lcom/android/server/wifi/ActiveModeManager$SoftApRole;Z)V
    .registers 39

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p10

    move-object/from16 v3, p16

    .line 467
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 208
    new-instance v4, Lcom/android/server/wifi/SoftApManager$1;

    invoke-direct {v4, v0}, Lcom/android/server/wifi/SoftApManager$1;-><init>(Lcom/android/server/wifi/SoftApManager;)V

    iput-object v4, v0, Lcom/android/server/wifi/SoftApManager;->mCmiListener:Lcom/android/server/wifi/ClientModeImplListener;

    const/4 v5, 0x0

    .line 220
    iput-boolean v5, v0, Lcom/android/server/wifi/SoftApManager;->mVerboseLoggingEnabled:Z

    .line 223
    iput-boolean v5, v0, Lcom/android/server/wifi/SoftApManager;->mIsMLDApSupportMLO:Z

    .line 226
    iput-boolean v5, v0, Lcom/android/server/wifi/SoftApManager;->mIsUsingMlo:Z

    .line 251
    iput-boolean v5, v0, Lcom/android/server/wifi/SoftApManager;->mIsUsingPersistentSoftApConfiguration:Z

    .line 253
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    iput-object v6, v0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApInfoMap:Ljava/util/Map;

    .line 259
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    iput-object v6, v0, Lcom/android/server/wifi/SoftApManager;->mConnectedClientWithApInfoMap:Ljava/util/Map;

    .line 260
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    iput-object v6, v0, Lcom/android/server/wifi/SoftApManager;->mPendingDisconnectClients:Ljava/util/Map;

    .line 263
    iput-boolean v5, v0, Lcom/android/server/wifi/SoftApManager;->mTimeoutEnabled:Z

    .line 264
    iput-boolean v5, v0, Lcom/android/server/wifi/SoftApManager;->mBridgedModeOpportunisticsShutdownTimeoutEnabled:Z

    const/4 v6, 0x0

    .line 280
    iput-object v6, v0, Lcom/android/server/wifi/SoftApManager;->mRole:Lcom/android/server/wifi/ActiveModeManager$SoftApRole;

    .line 282
    iput-object v6, v0, Lcom/android/server/wifi/SoftApManager;->mRequestorWs:Landroid/os/WorkSource;

    .line 285
    iput-boolean v5, v0, Lcom/android/server/wifi/SoftApManager;->mEverReportMetricsForMaxClient:Z

    .line 287
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    iput-object v7, v0, Lcom/android/server/wifi/SoftApManager;->mBlockedClientList:Ljava/util/Set;

    .line 290
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    iput-object v7, v0, Lcom/android/server/wifi/SoftApManager;->mAllowedClientList:Ljava/util/Set;

    .line 293
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    iput-object v7, v0, Lcom/android/server/wifi/SoftApManager;->mSafeChannelFrequencyList:Ljava/util/Set;

    .line 296
    iput-boolean v5, v0, Lcom/android/server/wifi/SoftApManager;->mIsPlugged:Z

    const/16 v7, 0xb

    .line 298
    iput v7, v0, Lcom/android/server/wifi/SoftApManager;->mCurrentApState:I

    .line 300
    iput-boolean v5, v0, Lcom/android/server/wifi/SoftApManager;->mIsSoftApStartedEventWritten:Z

    .line 302
    iput v5, v0, Lcom/android/server/wifi/SoftApManager;->mMaxConnectedClients:I

    .line 318
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    iput-object v7, v0, Lcom/android/server/wifi/SoftApManager;->mSoftApTimeoutMessageMap:Ljava/util/Map;

    .line 324
    new-instance v7, Lcom/android/server/wifi/SoftApManager$2;

    invoke-direct {v7, v0}, Lcom/android/server/wifi/SoftApManager$2;-><init>(Lcom/android/server/wifi/SoftApManager;)V

    iput-object v7, v0, Lcom/android/server/wifi/SoftApManager;->mSoftApHalCallback:Lcom/android/server/wifi/WifiNative$SoftApHalCallback;

    .line 468
    iput-object v1, v0, Lcom/android/server/wifi/SoftApManager;->mContext:Landroid/net/wifi/WifiContext;

    move-object/from16 v7, p3

    .line 469
    iput-object v7, v0, Lcom/android/server/wifi/SoftApManager;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    move-object/from16 v7, p15

    .line 470
    iput-object v7, v0, Lcom/android/server/wifi/SoftApManager;->mSoftApNotifier:Lcom/android/server/wifi/SoftApNotifier;

    move-object/from16 v7, p4

    .line 471
    iput-object v7, v0, Lcom/android/server/wifi/SoftApManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    move-object/from16 v8, p5

    .line 472
    iput-object v8, v0, Lcom/android/server/wifi/SoftApManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    move-object/from16 v8, p6

    .line 473
    iput-object v8, v0, Lcom/android/server/wifi/SoftApManager;->mCoexManager:Lcom/android/server/wifi/coex/CoexManager;

    move-object/from16 v8, p7

    .line 474
    iput-object v8, v0, Lcom/android/server/wifi/SoftApManager;->mInterfaceConflictManager:Lcom/android/server/wifi/InterfaceConflictManager;

    .line 475
    invoke-virtual {v1}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object v8

    iput-object v8, v0, Lcom/android/server/wifi/SoftApManager;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    .line 476
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v9

    if-eqz v9, :cond_96

    .line 477
    new-instance v6, Lcom/android/server/wifi/SoftApManager$3;

    invoke-direct {v6, v0}, Lcom/android/server/wifi/SoftApManager$3;-><init>(Lcom/android/server/wifi/SoftApManager;)V

    iput-object v6, v0, Lcom/android/server/wifi/SoftApManager;->mCoexListener:Lcom/android/server/wifi/coex/CoexManager$CoexListener;

    goto :goto_98

    .line 488
    :cond_96
    iput-object v6, v0, Lcom/android/server/wifi/SoftApManager;->mCoexListener:Lcom/android/server/wifi/coex/CoexManager$CoexListener;

    .line 490
    :goto_98
    invoke-virtual/range {p11 .. p11}, Lcom/android/server/wifi/SoftApModeConfiguration;->getCountryCode()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v0, Lcom/android/server/wifi/SoftApManager;->mCountryCode:Ljava/lang/String;

    move-object/from16 v6, p8

    .line 491
    iput-object v6, v0, Lcom/android/server/wifi/SoftApManager;->mModeListener:Lcom/android/server/wifi/ActiveModeManager$Listener;

    move-object/from16 v6, p9

    .line 492
    iput-object v6, v0, Lcom/android/server/wifi/SoftApManager;->mSoftApCallback:Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;

    .line 493
    iput-object v2, v0, Lcom/android/server/wifi/SoftApManager;->mWifiApConfigStore:Lcom/android/server/wifi/WifiApConfigStore;

    .line 494
    invoke-virtual/range {p11 .. p11}, Lcom/android/server/wifi/SoftApModeConfiguration;->getSoftApConfiguration()Landroid/net/wifi/SoftApConfiguration;

    move-result-object v6

    iput-object v6, v0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    .line 495
    invoke-virtual/range {p11 .. p11}, Lcom/android/server/wifi/SoftApModeConfiguration;->getCapability()Landroid/net/wifi/SoftApCapability;

    move-result-object v6

    iput-object v6, v0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApCapability:Landroid/net/wifi/SoftApCapability;

    .line 498
    iget-object v6, v0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    const/4 v9, 0x1

    if-nez v6, :cond_c1

    .line 499
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiApConfigStore;->getApConfiguration()Landroid/net/wifi/SoftApConfiguration;

    move-result-object v6

    iput-object v6, v0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    .line 500
    iput-boolean v9, v0, Lcom/android/server/wifi/SoftApManager;->mIsUsingPersistentSoftApConfiguration:Z

    .line 504
    :cond_c1
    new-instance v10, Lcom/android/server/wifi/SoftApModeConfiguration;

    .line 506
    invoke-virtual/range {p11 .. p11}, Lcom/android/server/wifi/SoftApModeConfiguration;->getTargetMode()I

    move-result v11

    iget-object v12, v0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    iget-object v13, v0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApCapability:Landroid/net/wifi/SoftApCapability;

    iget-object v14, v0, Lcom/android/server/wifi/SoftApManager;->mCountryCode:Ljava/lang/String;

    .line 510
    invoke-virtual/range {p11 .. p11}, Lcom/android/server/wifi/SoftApModeConfiguration;->getTetheringRequest()Landroid/net/TetheringManager$TetheringRequest;

    move-result-object v15

    invoke-direct/range {v10 .. v15}, Lcom/android/server/wifi/SoftApModeConfiguration;-><init>(ILandroid/net/wifi/SoftApConfiguration;Landroid/net/wifi/SoftApCapability;Ljava/lang/String;Landroid/net/TetheringManager$TetheringRequest;)V

    iput-object v10, v0, Lcom/android/server/wifi/SoftApManager;->mSpecifiedModeConfiguration:Lcom/android/server/wifi/SoftApModeConfiguration;

    .line 511
    iget-object v6, v0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    if-eqz v6, :cond_f6

    .line 512
    invoke-virtual {v6}, Landroid/net/wifi/SoftApConfiguration;->getBssid()Landroid/net/MacAddress;

    move-result-object v6

    if-nez v6, :cond_e1

    goto :goto_e2

    :cond_e1
    move v9, v5

    :goto_e2
    iput-boolean v9, v0, Lcom/android/server/wifi/SoftApManager;->mIsUnsetBssid:Z

    .line 513
    iget-object v6, v0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApCapability:Landroid/net/wifi/SoftApCapability;

    const-wide/16 v9, 0x8

    invoke-virtual {v6, v9, v10}, Landroid/net/wifi/SoftApCapability;->areFeaturesSupported(J)Z

    move-result v6

    if-eqz v6, :cond_f6

    .line 515
    iget-object v6, v0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    invoke-virtual {v2, v1, v6}, Lcom/android/server/wifi/WifiApConfigStore;->randomizeBssidIfUnset(Landroid/content/Context;Landroid/net/wifi/SoftApConfiguration;)Landroid/net/wifi/SoftApConfiguration;

    move-result-object v2

    iput-object v2, v0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    :cond_f6
    move-object/from16 v2, p12

    .line 519
    iput-object v2, v0, Lcom/android/server/wifi/SoftApManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    move-object/from16 v2, p13

    .line 520
    iput-object v2, v0, Lcom/android/server/wifi/SoftApManager;->mSarManager:Lcom/android/server/wifi/SarManager;

    move-object/from16 v2, p14

    .line 521
    iput-object v2, v0, Lcom/android/server/wifi/SoftApManager;->mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

    .line 522
    new-instance v2, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    move-object/from16 v6, p2

    invoke-direct {v2, v0, v6}, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;-><init>(Lcom/android/server/wifi/SoftApManager;Landroid/os/Looper;)V

    iput-object v2, v0, Lcom/android/server/wifi/SoftApManager;->mStateMachine:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    .line 523
    invoke-direct {v0}, Lcom/android/server/wifi/SoftApManager;->configureInternalConfiguration()V

    const v6, 0x7f050056

    .line 524
    invoke-virtual {v8, v6}, Landroid/net/wifi/util/WifiResourceCache;->getInteger(I)I

    move-result v6

    int-to-long v9, v6

    iput-wide v9, v0, Lcom/android/server/wifi/SoftApManager;->mDefaultShutdownTimeoutMillis:J

    const v6, 0x7f050055

    .line 527
    invoke-virtual {v8, v6}, Landroid/net/wifi/util/WifiResourceCache;->getInteger(I)I

    move-result v6

    int-to-long v9, v6

    iput-wide v9, v0, Lcom/android/server/wifi/SoftApManager;->mDefaultShutdownIdleInstanceInBridgedModeTimeoutMillis:J

    const v6, 0x7f020030

    .line 530
    invoke-virtual {v8, v6}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result v6

    iput-boolean v6, v0, Lcom/android/server/wifi/SoftApManager;->mIsDisableShutDownBridgedModeIdleInstanceTimerWhenPlugged:Z

    .line 532
    iput-object v3, v0, Lcom/android/server/wifi/SoftApManager;->mCmiMonitor:Lcom/android/server/wifi/ClientModeImplMonitor;

    move-object/from16 v6, p17

    .line 533
    iput-object v6, v0, Lcom/android/server/wifi/SoftApManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    .line 534
    invoke-virtual {v3, v4}, Lcom/android/server/wifi/ClientModeImplMonitor;->registerListener(Lcom/android/server/wifi/ClientModeImplListener;)V

    .line 535
    invoke-direct {v0}, Lcom/android/server/wifi/SoftApManager;->updateSafeChannelFrequencyList()V

    move-wide/from16 v3, p18

    .line 536
    iput-wide v3, v0, Lcom/android/server/wifi/SoftApManager;->mId:J

    move-object/from16 v3, p21

    .line 537
    iput-object v3, v0, Lcom/android/server/wifi/SoftApManager;->mRole:Lcom/android/server/wifi/ActiveModeManager$SoftApRole;

    .line 539
    invoke-virtual {v7}, Lcom/android/server/wifi/WifiNative;->isMLDApSupportMLO()Z

    move-result v3

    iput-boolean v3, v0, Lcom/android/server/wifi/SoftApManager;->mIsMLDApSupportMLO:Z

    .line 541
    invoke-virtual {v7}, Lcom/android/server/wifi/WifiNative;->isMultipleMLDSupportedOnSap()Z

    move-result v3

    .line 540
    invoke-static {v1, v3}, Lcom/android/server/wifi/util/ApConfigUtil;->getMaximumSupportedMLD(Landroid/net/wifi/WifiContext;Z)I

    move-result v1

    iput v1, v0, Lcom/android/server/wifi/SoftApManager;->mMaximumNumberOfMLDSupported:I

    .line 542
    invoke-virtual {v6}, Lcom/android/server/wifi/ActiveModeWarden;->getCurrentMLDAp()I

    move-result v1

    iput v1, v0, Lcom/android/server/wifi/SoftApManager;->mCurrentExistingMLD:I

    move/from16 v1, p22

    .line 543
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/SoftApManager;->enableVerboseLogging(Z)V

    move-object/from16 v0, p20

    .line 544
    invoke-virtual {v2, v5, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(ILjava/lang/Object;)V

    return-void
.end method

.method private addClientToPendingDisconnectionList(Landroid/net/wifi/WifiClient;I)V
    .registers 6

    .line 1004
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->getTag()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Fail to disconnect client: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/wifi/WifiClient;->getMacAddress()Landroid/net/MacAddress;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", add it into pending list"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1006
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mPendingDisconnectClients:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1007
    iget-object p1, p0, Lcom/android/server/wifi/SoftApManager;->mStateMachine:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object p1

    const/16 p2, 0xc

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeMessages(I)V

    .line 1009
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mStateMachine:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    const-wide/16 v0, 0x3e8

    invoke-virtual {p0, p2, v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageDelayed(IJ)V

    return-void
.end method

.method private checkSoftApClient(Landroid/net/wifi/SoftApConfiguration;Landroid/net/wifi/WifiClient;)Z
    .registers 8

    .line 1023
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApCapability:Landroid/net/wifi/SoftApCapability;

    const-wide/16 v1, 0x2

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/SoftApCapability;->areFeaturesSupported(J)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_c

    return v1

    .line 1028
    :cond_c
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mBlockedClientList:Ljava/util/Set;

    invoke-virtual {p2}, Landroid/net/wifi/WifiClient;->getMacAddress()Landroid/net/MacAddress;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_45

    .line 1029
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->getTag()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Force disconnect for client: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "in blocked list"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1030
    iget-object p1, p0, Lcom/android/server/wifi/SoftApManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mApInterfaceName:Ljava/lang/String;

    .line 1031
    invoke-virtual {p2}, Landroid/net/wifi/WifiClient;->getMacAddress()Landroid/net/MacAddress;

    move-result-object v1

    .line 1030
    invoke-virtual {p1, v0, v1, v2}, Lcom/android/server/wifi/WifiNative;->forceClientDisconnect(Ljava/lang/String;Landroid/net/MacAddress;I)Z

    move-result p1

    if-nez p1, :cond_44

    .line 1033
    invoke-direct {p0, p2, v2}, Lcom/android/server/wifi/SoftApManager;->addClientToPendingDisconnectionList(Landroid/net/wifi/WifiClient;I)V

    :cond_44
    return v2

    .line 1038
    :cond_45
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->isClientControlByUserEnabled()Z

    move-result v0

    if-eqz v0, :cond_83

    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mAllowedClientList:Ljava/util/Set;

    .line 1039
    invoke-virtual {p2}, Landroid/net/wifi/WifiClient;->getMacAddress()Landroid/net/MacAddress;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_83

    .line 1040
    iget-object p1, p0, Lcom/android/server/wifi/SoftApManager;->mSoftApCallback:Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;

    invoke-virtual {p1, p2, v2}, Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;->onBlockedClientConnecting(Landroid/net/wifi/WifiClient;I)V

    .line 1042
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->getTag()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Force disconnect for unauthorized client: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1043
    iget-object p1, p0, Lcom/android/server/wifi/SoftApManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mApInterfaceName:Ljava/lang/String;

    .line 1044
    invoke-virtual {p2}, Landroid/net/wifi/WifiClient;->getMacAddress()Landroid/net/MacAddress;

    move-result-object v1

    .line 1043
    invoke-virtual {p1, v0, v1, v2}, Lcom/android/server/wifi/WifiNative;->forceClientDisconnect(Ljava/lang/String;Landroid/net/MacAddress;I)Z

    move-result p1

    if-nez p1, :cond_82

    .line 1046
    invoke-direct {p0, p2, v2}, Lcom/android/server/wifi/SoftApManager;->addClientToPendingDisconnectionList(Landroid/net/wifi/WifiClient;I)V

    :cond_82
    return v2

    .line 1051
    :cond_83
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApCapability:Landroid/net/wifi/SoftApCapability;

    invoke-virtual {v0}, Landroid/net/wifi/SoftApCapability;->getMaxSupportedClients()I

    move-result v0

    .line 1052
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getMaxNumberOfClients()I

    move-result v3

    if-lez v3, :cond_97

    .line 1053
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getMaxNumberOfClients()I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 1056
    :cond_97
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->getConnectedClientList()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lt p1, v0, :cond_d8

    .line 1057
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->getTag()Ljava/lang/String;

    move-result-object p1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "No more room for new client:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1058
    iget-object p1, p0, Lcom/android/server/wifi/SoftApManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v3, p0, Lcom/android/server/wifi/SoftApManager;->mApInterfaceName:Ljava/lang/String;

    .line 1059
    invoke-virtual {p2}, Landroid/net/wifi/WifiClient;->getMacAddress()Landroid/net/MacAddress;

    move-result-object v4

    .line 1058
    invoke-virtual {p1, v3, v4, v1}, Lcom/android/server/wifi/WifiNative;->forceClientDisconnect(Ljava/lang/String;Landroid/net/MacAddress;I)Z

    move-result p1

    if-nez p1, :cond_c7

    .line 1061
    invoke-direct {p0, p2, v1}, Lcom/android/server/wifi/SoftApManager;->addClientToPendingDisconnectionList(Landroid/net/wifi/WifiClient;I)V

    .line 1064
    :cond_c7
    iget-object p1, p0, Lcom/android/server/wifi/SoftApManager;->mSoftApCallback:Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;

    invoke-virtual {p1, p2, v1}, Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;->onBlockedClientConnecting(Landroid/net/wifi/WifiClient;I)V

    .line 1067
    iget-boolean p1, p0, Lcom/android/server/wifi/SoftApManager;->mEverReportMetricsForMaxClient:Z

    if-nez p1, :cond_d7

    .line 1068
    iget-object p1, p0, Lcom/android/server/wifi/SoftApManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiMetrics;->noteSoftApClientBlocked(I)V

    .line 1069
    iput-boolean v1, p0, Lcom/android/server/wifi/SoftApManager;->mEverReportMetricsForMaxClient:Z

    :cond_d7
    return v2

    :cond_d8
    return v1
.end method

.method private configureInternalConfiguration()V
    .registers 3

    .line 405
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    if-nez v0, :cond_5

    return-void

    .line 408
    :cond_5
    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    invoke-virtual {v1}, Landroid/net/wifi/SoftApConfiguration;->getBlockedClientList()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mBlockedClientList:Ljava/util/Set;

    .line 409
    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    invoke-virtual {v1}, Landroid/net/wifi/SoftApConfiguration;->getAllowedClientList()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mAllowedClientList:Ljava/util/Set;

    .line 410
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    invoke-virtual {v0}, Landroid/net/wifi/SoftApConfiguration;->isAutoShutdownEnabled()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wifi/SoftApManager;->mTimeoutEnabled:Z

    .line 411
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    .line 412
    invoke-virtual {v0}, Landroid/net/wifi/SoftApConfiguration;->isBridgedModeOpportunisticShutdownEnabledInternal()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wifi/SoftApManager;->mBridgedModeOpportunisticsShutdownTimeoutEnabled:Z

    return-void
.end method

.method private disconnectAllClients()V
    .registers 6

    .line 987
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->getConnectedClientList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiClient;

    .line 988
    iget-object v2, p0, Lcom/android/server/wifi/SoftApManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v3, p0, Lcom/android/server/wifi/SoftApManager;->mApInterfaceName:Ljava/lang/String;

    invoke-virtual {v1}, Landroid/net/wifi/WifiClient;->getMacAddress()Landroid/net/MacAddress;

    move-result-object v1

    const/4 v4, 0x2

    invoke-virtual {v2, v3, v1, v4}, Lcom/android/server/wifi/WifiNative;->forceClientDisconnect(Ljava/lang/String;Landroid/net/MacAddress;I)Z

    goto :goto_8

    :cond_21
    return-void
.end method

.method private getConnectedClientList()Ljava/util/List;
    .registers 3

    .line 1015
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1016
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mConnectedClientWithApInfoMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 1017
    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_f

    :cond_1f
    return-object v0
.end method

.method private getCurrentStaFreqMhz()I
    .registers 2

    .line 2382
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagers()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ClientModeManager;

    .line 2383
    invoke-interface {v0}, Lcom/android/server/wifi/ClientMode;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 2385
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result p0

    return p0

    :cond_21
    const/4 p0, -0x1

    return p0
.end method

.method private getCurrentStateName()Ljava/lang/String;
    .registers 1

    .line 779
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mStateMachine:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getCurrentState()Lcom/android/wifi/x/com/android/internal/util/IState;

    move-result-object p0

    if-eqz p0, :cond_d

    .line 782
    invoke-interface {p0}, Lcom/android/wifi/x/com/android/internal/util/IState;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 785
    :cond_d
    const-string p0, "StateMachine not active"

    return-object p0
.end method

.method private getHighestFrequencyInstance(Ljava/util/Set;)Ljava/lang/String;
    .registers 6

    .line 623
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    :cond_6
    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_31

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 624
    iget-object v3, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApInfoMap:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/SoftApInfo;

    if-nez v3, :cond_28

    .line 626
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->getTag()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Invalid instance name, no way to get the frequency"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 627
    const-string p0, ""

    return-object p0

    .line 629
    :cond_28
    invoke-virtual {v3}, Landroid/net/wifi/SoftApInfo;->getFrequency()I

    move-result v3

    if-le v3, v0, :cond_6

    move-object v1, v2

    move v0, v3

    goto :goto_6

    :cond_31
    return-object v1
.end method

.method private getShutdownIdleInstanceInBridgedModeTimeoutMillis()J
    .registers 5

    .line 609
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    .line 610
    invoke-virtual {v0}, Landroid/net/wifi/SoftApConfiguration;->getBridgedModeOpportunisticShutdownTimeoutMillisInternal()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_d

    return-wide v0

    .line 611
    :cond_d
    iget-wide v0, p0, Lcom/android/server/wifi/SoftApManager;->mDefaultShutdownIdleInstanceInBridgedModeTimeoutMillis:J

    return-wide v0
.end method

.method private getShutdownTimeoutMillis()J
    .registers 5

    .line 604
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    invoke-virtual {v0}, Landroid/net/wifi/SoftApConfiguration;->getShutdownTimeoutMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_d

    return-wide v0

    .line 605
    :cond_d
    iget-wide v0, p0, Lcom/android/server/wifi/SoftApManager;->mDefaultShutdownTimeoutMillis:J

    return-wide v0
.end method

.method private getTag()Ljava/lang/String;
    .registers 3

    .line 553
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SoftApManager["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mApInterfaceName:Ljava/lang/String;

    if-nez p0, :cond_d

    const-string p0, "unknown"

    :cond_d
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getVendorData()Ljava/util/List;
    .registers 2

    .line 615
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    if-eqz p0, :cond_f

    .line 616
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getVendorData()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 617
    :cond_f
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method private handleStartSoftApFailure(I)V
    .registers 6

    const/4 v0, 0x1

    if-ne p1, v0, :cond_b

    .line 961
    const-string p0, "SoftApManager"

    const-string p1, "handleStartSoftApFailure called with START_RESULT_SUCCESS"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_b
    const/4 v1, 0x3

    const/4 v2, 0x0

    if-ne p1, v1, :cond_10

    goto :goto_1b

    :cond_10
    const/4 v0, 0x4

    if-ne p1, v0, :cond_15

    const/4 v0, 0x2

    goto :goto_1b

    :cond_15
    const/4 v0, 0x7

    if-ne p1, v0, :cond_1a

    move v0, v1

    goto :goto_1b

    :cond_1a
    move v0, v2

    :goto_1b
    const/16 v1, 0xe

    .line 973
    iget v3, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentApState:I

    invoke-direct {p0, v1, v3, v0}, Lcom/android/server/wifi/SoftApManager;->updateApState(III)V

    .line 976
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->stopSoftAp()V

    .line 977
    iget-object v1, p0, Lcom/android/server/wifi/SoftApManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v1, v2, v0}, Lcom/android/server/wifi/WifiMetrics;->incrementSoftApStartResult(ZI)V

    .line 978
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mModeListener:Lcom/android/server/wifi/ActiveModeManager$Listener;

    invoke-interface {v0, p0}, Lcom/android/server/wifi/ActiveModeManager$Listener;->onStartFailure(Lcom/android/server/wifi/ActiveModeManager;)V

    .line 979
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SoftApManager;->writeSoftApStartedEvent(I)V

    return-void
.end method

.method private isBridgeRequired()Z
    .registers 2

    .line 600
    invoke-virtual {p0}, Lcom/android/server/wifi/SoftApManager;->isBridgedMode()Z

    move-result v0

    if-nez v0, :cond_f

    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->isOweTransition()Z

    move-result p0

    if-eqz p0, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x0

    return p0

    :cond_f
    :goto_f
    const/4 p0, 0x1

    return p0
.end method

.method private isOweTransition()Z
    .registers 2

    .line 589
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    if-eqz p0, :cond_13

    .line 590
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getSecurityType()I

    move-result p0

    const/4 v0, 0x4

    if-ne p0, v0, :cond_13

    const/4 p0, 0x1

    return p0

    :cond_13
    const/4 p0, 0x0

    return p0
.end method

.method private onL2Connected(Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 4

    .line 772
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->getTag()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onL2Connected called"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 773
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mStateMachine:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    const/16 v0, 0xf

    invoke-virtual {p0, v0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(ILjava/lang/Object;)V

    return-void
.end method

.method private setCountryCode()Z
    .registers 10

    .line 868
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    invoke-virtual {v0}, Landroid/net/wifi/SoftApConfiguration;->getBand()I

    move-result v0

    .line 869
    iget-object v1, p0, Lcom/android/server/wifi/SoftApManager;->mCountryCode:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x4

    const/4 v5, 0x2

    if-eqz v1, :cond_2e

    if-eq v0, v5, :cond_18

    if-ne v0, v4, :cond_17

    goto :goto_18

    :cond_17
    return v3

    .line 872
    :cond_18
    :goto_18
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->getTag()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Invalid country code, required for setting up soft ap in band:"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 879
    :cond_2e
    iget-object v1, p0, Lcom/android/server/wifi/SoftApManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v6, p0, Lcom/android/server/wifi/SoftApManager;->mApInterfaceName:Ljava/lang/String;

    iget-object v7, p0, Lcom/android/server/wifi/SoftApManager;->mCountryCode:Ljava/lang/String;

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 880
    invoke-virtual {v7, v8}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    .line 879
    invoke-virtual {v1, v6, v7}, Lcom/android/server/wifi/WifiNative;->setApCountryCode(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5a

    if-eq v0, v5, :cond_44

    if-ne v0, v4, :cond_5a

    .line 884
    :cond_44
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->getTag()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Failed to set country code, required for setting up soft ap in band: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_5a
    return v3
.end method

.method private setMacAddress()I
    .registers 4

    .line 826
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    invoke-virtual {v0}, Landroid/net/wifi/SoftApConfiguration;->getBssid()Landroid/net/MacAddress;

    move-result-object v0

    .line 836
    iget-object v1, p0, Lcom/android/server/wifi/SoftApManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    if-nez v0, :cond_1c

    .line 831
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mApInterfaceName:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiNative;->resetApMacToFactoryMacAddress(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_40

    .line 832
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->getTag()Ljava/lang/String;

    move-result-object p0

    const-string v0, "failed to reset to factory MAC address; continuing with current MAC"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_40

    .line 836
    :cond_1c
    iget-object v2, p0, Lcom/android/server/wifi/SoftApManager;->mApInterfaceName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiNative;->isApSetMacAddressSupported(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3a

    .line 837
    iget-object v1, p0, Lcom/android/server/wifi/SoftApManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v2, p0, Lcom/android/server/wifi/SoftApManager;->mApInterfaceName:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Lcom/android/server/wifi/WifiNative;->setApMacAddress(Ljava/lang/String;Landroid/net/MacAddress;)Z

    move-result v0

    if-nez v0, :cond_40

    .line 838
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->getTag()Ljava/lang/String;

    move-result-object p0

    const-string v0, "failed to set explicitly requested MAC address"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p0, 0xb

    return p0

    .line 841
    :cond_3a
    iget-boolean p0, p0, Lcom/android/server/wifi/SoftApManager;->mIsUnsetBssid:Z

    if-nez p0, :cond_40

    const/4 p0, 0x4

    return p0

    :cond_40
    :goto_40
    const/4 p0, 0x1

    return p0
.end method

.method private startSoftAp()I
    .registers 11

    .line 899
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_36

    .line 900
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->getTag()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "startSoftAp: channels "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    invoke-virtual {v2}, Landroid/net/wifi/SoftApConfiguration;->getChannels()Landroid/util/SparseIntArray;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " iface "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/SoftApManager;->mApInterfaceName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " country "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/SoftApManager;->mCountryCode:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_51

    .line 903
    :cond_36
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->getTag()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "startSoftAp: band "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    invoke-virtual {v2}, Landroid/net/wifi/SoftApConfiguration;->getBand()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_51
    const/16 v0, 0xc

    const/16 v1, 0xb

    const/4 v2, 0x0

    .line 905
    invoke-direct {p0, v0, v1, v2}, Lcom/android/server/wifi/SoftApManager;->updateApState(III)V

    .line 908
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->setMacAddress()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_61

    return v0

    .line 914
    :cond_61
    new-instance v7, Landroid/net/wifi/SoftApConfiguration$Builder;

    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    invoke-direct {v7, v0}, Landroid/net/wifi/SoftApConfiguration$Builder;-><init>(Landroid/net/wifi/SoftApConfiguration;)V

    .line 917
    iget-object v3, p0, Lcom/android/server/wifi/SoftApManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v4, p0, Lcom/android/server/wifi/SoftApManager;->mCoexManager:Lcom/android/server/wifi/coex/CoexManager;

    iget-object v5, p0, Lcom/android/server/wifi/SoftApManager;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    iget-object v6, p0, Lcom/android/server/wifi/SoftApManager;->mCountryCode:Ljava/lang/String;

    iget-object v8, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    iget-object v9, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApCapability:Landroid/net/wifi/SoftApCapability;

    invoke-static/range {v3 .. v9}, Lcom/android/server/wifi/util/ApConfigUtil;->updateApChannelConfig(Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/coex/CoexManager;Landroid/net/wifi/util/WifiResourceCache;Ljava/lang/String;Landroid/net/wifi/SoftApConfiguration$Builder;Landroid/net/wifi/SoftApConfiguration;Landroid/net/wifi/SoftApCapability;)I

    move-result v0

    if-eq v0, v1, :cond_84

    .line 921
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->getTag()Ljava/lang/String;

    move-result-object p0

    const-string v1, "Failed to update AP band and channel"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 925
    :cond_84
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    invoke-virtual {v0}, Landroid/net/wifi/SoftApConfiguration;->isHiddenSsid()Z

    move-result v0

    if-eqz v0, :cond_95

    .line 926
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->getTag()Ljava/lang/String;

    move-result-object v0

    const-string v3, "SoftAP is a hidden network"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 929
    :cond_95
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    iget-object v3, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApCapability:Landroid/net/wifi/SoftApCapability;

    invoke-static {v0, v3}, Lcom/android/server/wifi/util/ApConfigUtil;->checkSupportAllConfiguration(Landroid/net/wifi/SoftApConfiguration;Landroid/net/wifi/SoftApCapability;)Z

    move-result v0

    if-nez v0, :cond_b8

    .line 931
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->getTag()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unsupported Configuration detect! config = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x4

    return p0

    :cond_b8
    move v0, v2

    .line 936
    iget-object v2, p0, Lcom/android/server/wifi/SoftApManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v3, p0, Lcom/android/server/wifi/SoftApManager;->mApInterfaceName:Ljava/lang/String;

    .line 939
    invoke-virtual {v7}, Landroid/net/wifi/SoftApConfiguration$Builder;->build()Landroid/net/wifi/SoftApConfiguration;

    move-result-object v4

    iget-object v5, p0, Lcom/android/server/wifi/SoftApManager;->mSpecifiedModeConfiguration:Lcom/android/server/wifi/SoftApModeConfiguration;

    .line 940
    invoke-virtual {v5}, Lcom/android/server/wifi/SoftApModeConfiguration;->getTargetMode()I

    move-result v5

    if-ne v5, v1, :cond_cb

    move v5, v1

    goto :goto_cc

    :cond_cb
    move v5, v0

    :goto_cc
    iget-object v6, p0, Lcom/android/server/wifi/SoftApManager;->mSoftApHalCallback:Lcom/android/server/wifi/WifiNative$SoftApHalCallback;

    iget-boolean v7, p0, Lcom/android/server/wifi/SoftApManager;->mIsUsingMlo:Z

    .line 937
    invoke-virtual/range {v2 .. v7}, Lcom/android/server/wifi/WifiNative;->startSoftAp(Ljava/lang/String;Landroid/net/wifi/SoftApConfiguration;ZLcom/android/server/wifi/WifiNative$SoftApHalCallback;Z)I

    move-result v0

    if-eq v0, v1, :cond_e0

    .line 944
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->getTag()Ljava/lang/String;

    move-result-object p0

    const-string v1, "Soft AP start failed"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 948
    :cond_e0
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

    iget-object v2, p0, Lcom/android/server/wifi/SoftApManager;->mApInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/WifiDiagnostics;->startLogging(Ljava/lang/String;)V

    .line 949
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getClock()Lcom/android/server/wifi/Clock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/android/server/wifi/SoftApManager;->mStartTimestampMs:J

    .line 950
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->getTag()Ljava/lang/String;

    move-result-object p0

    const-string v0, "Soft AP is started "

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method private stopSoftAp()V
    .registers 3

    .line 997
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->disconnectAllClients()V

    .line 998
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

    iget-object v1, p0, Lcom/android/server/wifi/SoftApManager;->mApInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiDiagnostics;->stopLogging(Ljava/lang/String;)V

    .line 999
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v1, p0, Lcom/android/server/wifi/SoftApManager;->mApInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNative;->teardownInterface(Ljava/lang/String;)V

    .line 1000
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->getTag()Ljava/lang/String;

    move-result-object p0

    const-string v0, "Soft AP is stopped"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private updateApState(III)V
    .registers 8

    .line 796
    iput p1, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentApState:I

    .line 797
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mSoftApCallback:Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;

    new-instance v1, Landroid/net/wifi/SoftApState;

    iget-object v2, p0, Lcom/android/server/wifi/SoftApManager;->mSpecifiedModeConfiguration:Lcom/android/server/wifi/SoftApModeConfiguration;

    .line 800
    invoke-virtual {v2}, Lcom/android/server/wifi/SoftApModeConfiguration;->getTetheringRequest()Landroid/net/TetheringManager$TetheringRequest;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/SoftApManager;->mApInterfaceName:Ljava/lang/String;

    invoke-direct {v1, p1, p3, v2, v3}, Landroid/net/wifi/SoftApState;-><init>(IILandroid/net/TetheringManager$TetheringRequest;Ljava/lang/String;)V

    .line 797
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;->onStateChanged(Landroid/net/wifi/SoftApState;)V

    .line 804
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.net.wifi.WIFI_AP_STATE_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x4000000

    .line 805
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 806
    const-string v1, "wifi_state"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 807
    const-string v1, "previous_wifi_state"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/16 p2, 0xe

    if-ne p1, p2, :cond_33

    .line 810
    const-string p1, "android.net.wifi.extra.WIFI_AP_FAILURE_REASON"

    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 813
    :cond_33
    const-string p1, "android.net.wifi.extra.WIFI_AP_INTERFACE_NAME"

    iget-object p2, p0, Lcom/android/server/wifi/SoftApManager;->mApInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 814
    iget-object p1, p0, Lcom/android/server/wifi/SoftApManager;->mSpecifiedModeConfiguration:Lcom/android/server/wifi/SoftApModeConfiguration;

    .line 815
    invoke-virtual {p1}, Lcom/android/server/wifi/SoftApModeConfiguration;->getTargetMode()I

    move-result p1

    .line 814
    const-string p2, "android.net.wifi.extra.WIFI_AP_MODE"

    invoke-virtual {v0, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 817
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastSv2()Z

    move-result p1

    .line 821
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mContext:Landroid/net/wifi/WifiContext;

    if-eqz p1, :cond_55

    .line 818
    sget-object p1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    const-string p2, "android.permission.ACCESS_WIFI_STATE"

    invoke-virtual {p0, v0, p1, p2}, Landroid/net/wifi/WifiContext;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;)V

    return-void

    .line 821
    :cond_55
    sget-object p1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {p0, v0, p1}, Landroid/net/wifi/WifiContext;->sendStickyBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    return-void
.end method

.method private updateChangeableConfiguration(Landroid/net/wifi/SoftApConfiguration;)V
    .registers 6

    .line 416
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    if-eqz v0, :cond_65

    if-nez p1, :cond_7

    goto :goto_65

    .line 422
    :cond_7
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getShutdownTimeoutMillis()J

    move-result-wide v0

    const-wide/32 v2, 0xcb68ac8

    .line 426
    invoke-static {v2, v3}, Landroid/app/compat/CompatChanges;->isChangeEnabled(J)Z

    move-result v2

    if-eqz v2, :cond_1c

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_1c

    const-wide/16 v0, -0x1

    .line 430
    :cond_1c
    new-instance v2, Landroid/net/wifi/SoftApConfiguration$Builder;

    iget-object v3, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    invoke-direct {v2, v3}, Landroid/net/wifi/SoftApConfiguration$Builder;-><init>(Landroid/net/wifi/SoftApConfiguration;)V

    .line 432
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getAllowedClientList()Ljava/util/List;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/net/wifi/SoftApConfiguration$Builder;->setAllowedClientList(Ljava/util/List;)Landroid/net/wifi/SoftApConfiguration$Builder;

    move-result-object v2

    .line 433
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getBlockedClientList()Ljava/util/List;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBlockedClientList(Ljava/util/List;)Landroid/net/wifi/SoftApConfiguration$Builder;

    move-result-object v2

    .line 434
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->isClientControlByUserEnabled()Z

    move-result v3

    invoke-virtual {v2, v3}, Landroid/net/wifi/SoftApConfiguration$Builder;->setClientControlByUserEnabled(Z)Landroid/net/wifi/SoftApConfiguration$Builder;

    move-result-object v2

    .line 435
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getMaxNumberOfClients()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/net/wifi/SoftApConfiguration$Builder;->setMaxNumberOfClients(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    move-result-object v2

    .line 436
    invoke-virtual {v2, v0, v1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setShutdownTimeoutMillis(J)Landroid/net/wifi/SoftApConfiguration$Builder;

    move-result-object v0

    .line 437
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->isAutoShutdownEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setAutoShutdownEnabled(Z)Landroid/net/wifi/SoftApConfiguration$Builder;

    move-result-object v0

    .line 438
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    if-eqz v1, :cond_5c

    .line 440
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->isBridgedModeOpportunisticShutdownEnabledInternal()Z

    move-result p1

    .line 439
    invoke-virtual {v0, p1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBridgedModeOpportunisticShutdownEnabled(Z)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 442
    :cond_5c
    invoke-virtual {v0}, Landroid/net/wifi/SoftApConfiguration$Builder;->build()Landroid/net/wifi/SoftApConfiguration;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    .line 443
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->configureInternalConfiguration()V

    :cond_65
    :goto_65
    return-void
.end method

.method private updateSafeChannelFrequencyList()V
    .registers 15

    .line 379
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_87

    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    if-nez v0, :cond_c

    goto/16 :goto_87

    .line 382
    :cond_c
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mSafeChannelFrequencyList:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 383
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    invoke-virtual {v0}, Landroid/net/wifi/SoftApConfiguration;->getBands()[I

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_1a
    if-ge v3, v1, :cond_4d

    aget v4, v0, v3

    .line 384
    sget-object v5, Landroid/net/wifi/SoftApConfiguration;->BAND_TYPES:[I

    array-length v6, v5

    move v7, v2

    :goto_22
    if-ge v7, v6, :cond_4a

    aget v8, v5, v7

    and-int v9, v8, v4

    if-nez v9, :cond_2b

    goto :goto_47

    .line 388
    :cond_2b
    iget-object v9, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApCapability:Landroid/net/wifi/SoftApCapability;

    invoke-virtual {v9, v8}, Landroid/net/wifi/SoftApCapability;->getSupportedChannelList(I)[I

    move-result-object v9

    array-length v10, v9

    move v11, v2

    :goto_33
    if-ge v11, v10, :cond_47

    aget v12, v9, v11

    .line 389
    iget-object v13, p0, Lcom/android/server/wifi/SoftApManager;->mSafeChannelFrequencyList:Ljava/util/Set;

    .line 390
    invoke-static {v12, v8}, Lcom/android/server/wifi/util/ApConfigUtil;->convertChannelToFrequency(II)I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    .line 389
    invoke-interface {v13, v12}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v11, v11, 0x1

    goto :goto_33

    :cond_47
    :goto_47
    add-int/lit8 v7, v7, 0x1

    goto :goto_22

    :cond_4a
    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    .line 394
    :cond_4d
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mCoexManager:Lcom/android/server/wifi/coex/CoexManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/coex/CoexManager;->getCoexRestrictions()I

    move-result v0

    const/4 v1, 0x2

    and-int/2addr v0, v1

    if-eqz v0, :cond_62

    .line 395
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mSafeChannelFrequencyList:Ljava/util/Set;

    iget-object v2, p0, Lcom/android/server/wifi/SoftApManager;->mCoexManager:Lcom/android/server/wifi/coex/CoexManager;

    .line 396
    invoke-static {v2}, Lcom/android/server/wifi/util/ApConfigUtil;->getUnsafeChannelFreqsFromCoex(Lcom/android/server/wifi/coex/CoexManager;)Ljava/util/Set;

    move-result-object v2

    .line 395
    invoke-interface {v0, v2}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 398
    :cond_62
    invoke-virtual {p0}, Lcom/android/server/wifi/SoftApManager;->isBridgedMode()Z

    move-result v0

    if-eqz v0, :cond_87

    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApInfoMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-ne v0, v1, :cond_87

    .line 400
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->getTag()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SafeChannelFrequencyList = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mSafeChannelFrequencyList:Ljava/util/Set;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_87
    :goto_87
    return-void
.end method

.method private useMultilinkMloSoftAp()Z
    .registers 9

    .line 573
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    if-eqz v0, :cond_2d

    .line 574
    invoke-virtual {v0}, Landroid/net/wifi/SoftApConfiguration;->isIeee80211beEnabled()Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 575
    invoke-virtual {p0}, Lcom/android/server/wifi/SoftApManager;->isBridgedMode()Z

    move-result v0

    if-eqz v0, :cond_2d

    iget-boolean v0, p0, Lcom/android/server/wifi/SoftApManager;->mIsMLDApSupportMLO:Z

    if-eqz v0, :cond_2d

    .line 577
    iget-object v2, p0, Lcom/android/server/wifi/SoftApManager;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v3, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    iget v5, p0, Lcom/android/server/wifi/SoftApManager;->mMaximumNumberOfMLDSupported:I

    iget v6, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentExistingMLD:I

    const/4 v7, 0x1

    const/4 v1, 0x0

    const/4 v4, 0x1

    invoke-static/range {v1 .. v7}, Lcom/android/server/wifi/util/ApConfigUtil;->is11beAllowedForThisConfiguration(Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;Landroid/net/wifi/WifiContext;Landroid/net/wifi/SoftApConfiguration;ZIIZ)Z

    move-result p0

    if-eqz p0, :cond_2d

    const/4 p0, 0x1

    return p0

    :cond_2d
    const/4 p0, 0x0

    return p0
.end method

.method private writeSoftApStoppedEvent(I)V
    .registers 22

    move-object/from16 v0, p0

    .line 2429
    iget-object v1, v0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApInfoMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v6, 0x0

    const/4 v14, 0x0

    :cond_e
    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/SoftApInfo;

    .line 2430
    invoke-virtual {v3}, Landroid/net/wifi/SoftApInfo;->getFrequency()I

    move-result v4

    invoke-static {v4}, Landroid/net/wifi/ScanResult;->toBand(I)I

    move-result v4

    or-int/2addr v6, v4

    .line 2431
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v4

    if-eqz v4, :cond_e

    .line 2432
    invoke-virtual {v3}, Landroid/net/wifi/SoftApInfo;->getWifiStandard()I

    move-result v14

    goto :goto_e

    .line 2436
    :cond_2e
    iget-object v1, v0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    if-eqz v1, :cond_38

    .line 2437
    invoke-virtual {v1}, Landroid/net/wifi/SoftApConfiguration;->getSecurityType()I

    move-result v1

    move v13, v1

    goto :goto_39

    :cond_38
    const/4 v13, 0x0

    .line 2439
    :goto_39
    iget-object v1, v0, Lcom/android/server/wifi/SoftApManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 2440
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiInjector;->getClock()Lcom/android/server/wifi/Clock;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v3

    iget-wide v7, v0, Lcom/android/server/wifi/SoftApManager;->mStartTimestampMs:J

    sub-long/2addr v3, v7

    const-wide/16 v7, 0x3e8

    div-long/2addr v3, v7

    long-to-int v12, v3

    .line 2442
    iget-object v3, v0, Lcom/android/server/wifi/SoftApManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 2444
    invoke-virtual {v0}, Lcom/android/server/wifi/SoftApManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$SoftApRole;

    move-result-object v5

    .line 2446
    invoke-virtual {v0}, Lcom/android/server/wifi/SoftApManager;->isBridgedMode()Z

    move-result v7

    iget-object v1, v0, Lcom/android/server/wifi/SoftApManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 2447
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiNative;->isStaApConcurrencySupported()Z

    move-result v8

    iget-object v1, v0, Lcom/android/server/wifi/SoftApManager;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v4, v0, Lcom/android/server/wifi/SoftApManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 2448
    invoke-static {v1, v4}, Lcom/android/server/wifi/util/ApConfigUtil;->isStaWithBridgedModeSupported(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiNative;)Z

    move-result v9

    .line 2449
    invoke-direct {v0}, Lcom/android/server/wifi/SoftApManager;->getCurrentStaFreqMhz()I

    move-result v10

    move-object v4, v3

    iget-wide v2, v0, Lcom/android/server/wifi/SoftApManager;->mDefaultShutdownTimeoutMillis:J

    const-wide/16 v15, 0x0

    cmp-long v2, v2, v15

    const/4 v3, 0x1

    if-lez v2, :cond_74

    move v11, v3

    :goto_71
    move-wide/from16 v16, v15

    goto :goto_76

    :cond_74
    const/4 v11, 0x0

    goto :goto_71

    :goto_76
    iget v15, v0, Lcom/android/server/wifi/SoftApManager;->mMaxConnectedClients:I

    iget-wide v1, v0, Lcom/android/server/wifi/SoftApManager;->mDefaultShutdownIdleInstanceInBridgedModeTimeoutMillis:J

    cmp-long v0, v1, v16

    if-lez v0, :cond_81

    move/from16 v16, v3

    goto :goto_83

    :cond_81
    const/16 v16, 0x0

    :goto_83
    const/16 v18, -0x1

    const/16 v19, 0x0

    const/16 v17, -0x1

    move-object v3, v4

    move/from16 v4, p1

    .line 2442
    invoke-virtual/range {v3 .. v19}, Lcom/android/server/wifi/WifiMetrics;->writeSoftApStoppedEvent(ILcom/android/server/wifi/ActiveModeManager$SoftApRole;IZZZIZIIIIZIILandroid/net/NetworkCapabilities;)V

    return-void
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 9

    .line 728
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Dump of SoftApManager id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/android/server/wifi/SoftApManager;->mId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 730
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "current StateMachine mode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->getCurrentStateName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 731
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mRole: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/SoftApManager;->mRole:Lcom/android/server/wifi/ActiveModeManager$SoftApRole;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 732
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mApInterfaceName: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/SoftApManager;->mApInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 733
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mIfaceIsUp: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/wifi/SoftApManager;->mIfaceIsUp:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 734
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mSoftApCountryCode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/SoftApManager;->mCountryCode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 735
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mSpecifiedModeConfiguration.targetMode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/SoftApManager;->mSpecifiedModeConfiguration:Lcom/android/server/wifi/SoftApModeConfiguration;

    .line 737
    invoke-virtual {v1}, Lcom/android/server/wifi/SoftApModeConfiguration;->getTargetMode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 735
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 738
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mCurrentSoftApConfiguration: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 739
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mCurrentSoftApCapability: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApCapability:Landroid/net/wifi/SoftApCapability;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 740
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getConnectedClientList().size(): "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->getConnectedClientList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 741
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mTimeoutEnabled: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/wifi/SoftApManager;->mTimeoutEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 742
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mBridgedModeOpportunisticsShutdownTimeoutEnabled: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/wifi/SoftApManager;->mBridgedModeOpportunisticsShutdownTimeoutEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 744
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mCurrentSoftApInfoMap "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApInfoMap:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 745
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mStartTimestamp: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/android/server/wifi/SoftApManager;->FORMATTER:Ljava/text/SimpleDateFormat;

    new-instance v2, Ljava/util/Date;

    iget-wide v3, p0, Lcom/android/server/wifi/SoftApManager;->mStartTimestampMs:J

    invoke-direct {v2, v3, v4}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 746
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mSafeChannelFrequencyList: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/SoftApManager;->mSafeChannelFrequencyList:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/android/server/wifi/SoftApManager$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/android/server/wifi/SoftApManager$$ExternalSyntheticLambda0;-><init>()V

    .line 747
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    const-string v2, ","

    .line 748
    invoke-static {v2}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 746
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 749
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mStateMachine:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 754
    iput-boolean p1, p0, Lcom/android/server/wifi/SoftApManager;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public getBridgedApDowngradeIfaceInstanceForRemoval()Ljava/lang/String;
    .registers 4

    .line 706
    invoke-virtual {p0}, Lcom/android/server/wifi/SoftApManager;->isBridgedMode()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApInfoMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-nez v0, :cond_10

    goto :goto_2d

    .line 709
    :cond_10
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v2, p0, Lcom/android/server/wifi/SoftApManager;->mApInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/WifiNative;->getBridgedApInstances(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_2d

    .line 710
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_22

    goto :goto_2d

    .line 713
    :cond_22
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApInfoMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/SoftApManager;->getHighestFrequencyInstance(Ljava/util/Set;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2d
    :goto_2d
    return-object v1
.end method

.method public getId()J
    .registers 3

    .line 549
    iget-wide v0, p0, Lcom/android/server/wifi/SoftApManager;->mId:J

    return-wide v0
.end method

.method public getInterfaceName()Ljava/lang/String;
    .registers 1

    .line 662
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mApInterfaceName:Ljava/lang/String;

    return-object p0
.end method

.method public getPreviousRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;
    .registers 1

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public bridge synthetic getPreviousRole()Lcom/android/server/wifi/ActiveModeManager$Role;
    .registers 1

    .line 94
    invoke-virtual {p0}, Lcom/android/server/wifi/SoftApManager;->getPreviousRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object p0

    return-object p0
.end method

.method public getRequestorWs()Landroid/os/WorkSource;
    .registers 1

    .line 667
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mRequestorWs:Landroid/os/WorkSource;

    return-object p0
.end method

.method public bridge synthetic getRole()Lcom/android/server/wifi/ActiveModeManager$Role;
    .registers 1

    .line 94
    invoke-virtual {p0}, Lcom/android/server/wifi/SoftApManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$SoftApRole;

    move-result-object p0

    return-object p0
.end method

.method public getRole()Lcom/android/server/wifi/ActiveModeManager$SoftApRole;
    .registers 1

    .line 640
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mRole:Lcom/android/server/wifi/ActiveModeManager$SoftApRole;

    return-object p0
.end method

.method public getSoftApModeConfiguration()Lcom/android/server/wifi/SoftApModeConfiguration;
    .registers 7

    .line 693
    new-instance v0, Lcom/android/server/wifi/SoftApModeConfiguration;

    iget-object v1, p0, Lcom/android/server/wifi/SoftApManager;->mSpecifiedModeConfiguration:Lcom/android/server/wifi/SoftApModeConfiguration;

    .line 694
    invoke-virtual {v1}, Lcom/android/server/wifi/SoftApModeConfiguration;->getTargetMode()I

    move-result v1

    iget-object v2, p0, Lcom/android/server/wifi/SoftApManager;->mSpecifiedModeConfiguration:Lcom/android/server/wifi/SoftApModeConfiguration;

    .line 695
    invoke-virtual {v2}, Lcom/android/server/wifi/SoftApModeConfiguration;->getSoftApConfiguration()Landroid/net/wifi/SoftApConfiguration;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApCapability:Landroid/net/wifi/SoftApCapability;

    iget-object v4, p0, Lcom/android/server/wifi/SoftApManager;->mCountryCode:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mSpecifiedModeConfiguration:Lcom/android/server/wifi/SoftApModeConfiguration;

    .line 698
    invoke-virtual {p0}, Lcom/android/server/wifi/SoftApModeConfiguration;->getTetheringRequest()Landroid/net/TetheringManager$TetheringRequest;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/SoftApModeConfiguration;-><init>(ILandroid/net/wifi/SoftApConfiguration;Landroid/net/wifi/SoftApCapability;Ljava/lang/String;Landroid/net/TetheringManager$TetheringRequest;)V

    return-object v0
.end method

.method public isBridgedMode()Z
    .registers 2

    .line 595
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    if-eqz p0, :cond_13

    .line 596
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getBands()[I

    move-result-object p0

    array-length p0, p0

    const/4 v0, 0x1

    if-le p0, v0, :cond_13

    return v0

    :cond_13
    const/4 p0, 0x0

    return p0
.end method

.method public isStarted()Z
    .registers 2

    .line 720
    iget p0, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentApState:I

    const/16 v0, 0xd

    if-ne p0, v0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public isUsingMlo()Z
    .registers 1

    .line 566
    iget-boolean p0, p0, Lcom/android/server/wifi/SoftApManager;->mIsUsingMlo:Z

    return p0
.end method

.method public stop()V
    .registers 4

    .line 561
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->getTag()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " currentstate: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager;->getCurrentStateName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 562
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mStateMachine:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 759
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SoftApManager{id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/android/server/wifi/SoftApManager;->getId()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " iface="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 760
    invoke-virtual {p0}, Lcom/android/server/wifi/SoftApManager;->getInterfaceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " role="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 761
    invoke-virtual {p0}, Lcom/android/server/wifi/SoftApManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$SoftApRole;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public updateCapability(Landroid/net/wifi/SoftApCapability;)V
    .registers 3

    .line 676
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mStateMachine:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    const/16 v0, 0xa

    invoke-virtual {p0, v0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(ILjava/lang/Object;)V

    return-void
.end method

.method public updateConfiguration(Landroid/net/wifi/SoftApConfiguration;)V
    .registers 3

    .line 686
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mStateMachine:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    const/16 v0, 0xb

    invoke-virtual {p0, v0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(ILjava/lang/Object;)V

    return-void
.end method

.method public updateCountryCode(Ljava/lang/String;)Z
    .registers 5

    .line 858
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mContext:Landroid/net/wifi/WifiContext;

    invoke-static {v0}, Lcom/android/server/wifi/util/ApConfigUtil;->isSoftApDynamicCountryCodeSupported(Landroid/net/wifi/WifiContext;)Z

    move-result v0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApCapability:Landroid/net/wifi/SoftApCapability;

    const-wide/16 v1, 0x1

    .line 859
    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/SoftApCapability;->areFeaturesSupported(J)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 861
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager;->mStateMachine:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    const/16 v0, 0x10

    invoke-virtual {p0, v0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(ILjava/lang/Object;)V

    const/4 p0, 0x1

    return p0

    :cond_1b
    const/4 p0, 0x0

    return p0
.end method

.method public writeSoftApStartedEvent(I)V
    .registers 18

    move-object/from16 v0, p0

    .line 2397
    iget-boolean v1, v0, Lcom/android/server/wifi/SoftApManager;->mIsSoftApStartedEventWritten:Z

    if-eqz v1, :cond_7

    return-void

    :cond_7
    const/4 v1, 0x1

    .line 2400
    iput-boolean v1, v0, Lcom/android/server/wifi/SoftApManager;->mIsSoftApStartedEventWritten:Z

    .line 2404
    iget-object v2, v0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    const/4 v3, 0x0

    if-eqz v2, :cond_2a

    .line 2405
    invoke-virtual {v2}, Landroid/net/wifi/SoftApConfiguration;->getBands()[I

    move-result-object v2

    .line 2406
    array-length v4, v2

    if-lt v4, v1, :cond_19

    .line 2407
    aget v4, v2, v3

    goto :goto_1a

    :cond_19
    move v4, v3

    .line 2409
    :goto_1a
    array-length v5, v2

    const/4 v6, 0x2

    if-lt v5, v6, :cond_20

    .line 2410
    aget v3, v2, v1

    .line 2412
    :cond_20
    iget-object v1, v0, Lcom/android/server/wifi/SoftApManager;->mCurrentSoftApConfiguration:Landroid/net/wifi/SoftApConfiguration;

    invoke-virtual {v1}, Landroid/net/wifi/SoftApConfiguration;->getSecurityType()I

    move-result v1

    move v14, v1

    move v9, v3

    move v8, v4

    goto :goto_2d

    :cond_2a
    move v8, v3

    move v9, v8

    move v14, v9

    .line 2414
    :goto_2d
    iget-object v5, v0, Lcom/android/server/wifi/SoftApManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 2415
    invoke-virtual {v0}, Lcom/android/server/wifi/SoftApManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$SoftApRole;

    move-result-object v7

    iget-object v1, v0, Lcom/android/server/wifi/SoftApManager;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v2, v0, Lcom/android/server/wifi/SoftApManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 2418
    invoke-static {v1, v2}, Lcom/android/server/wifi/util/ApConfigUtil;->isBridgedModeSupported(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiNative;)Z

    move-result v10

    iget-object v1, v0, Lcom/android/server/wifi/SoftApManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 2419
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiNative;->isStaApConcurrencySupported()Z

    move-result v11

    iget-object v1, v0, Lcom/android/server/wifi/SoftApManager;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v2, v0, Lcom/android/server/wifi/SoftApManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 2420
    invoke-static {v1, v2}, Lcom/android/server/wifi/util/ApConfigUtil;->isStaWithBridgedModeSupported(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiNative;)Z

    move-result v12

    .line 2421
    invoke-direct {v0}, Lcom/android/server/wifi/SoftApManager;->getCurrentStaFreqMhz()I

    move-result v13

    iget-object v15, v0, Lcom/android/server/wifi/SoftApManager;->mRequestorWs:Landroid/os/WorkSource;

    move/from16 v6, p1

    .line 2414
    invoke-virtual/range {v5 .. v15}, Lcom/android/server/wifi/WifiMetrics;->writeSoftApStartedEvent(ILcom/android/server/wifi/ActiveModeManager$SoftApRole;IIZZZIILandroid/os/WorkSource;)V

    return-void
.end method
