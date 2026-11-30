.class public Lcom/android/server/wifi/WakeupController;
.super Ljava/lang/Object;
.source "WakeupController.java"


# static fields
.field static final LAST_DISCONNECT_TIMEOUT_MILLIS:J = 0x1388L


# instance fields
.field private final mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mContentObserver:Landroid/database/ContentObserver;

.field private final mContext:Landroid/content/Context;

.field private final mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

.field private final mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private final mHandler:Landroid/os/Handler;

.field private mIsActive:Z

.field private final mLastCallerInfoManager:Lcom/android/server/wifi/util/LastCallerInfoManager;

.field private mLastDisconnectInfo:Lcom/android/server/wifi/ScanResultMatchInfo;

.field private mLastDisconnectTimestampMillis:J

.field private final mLock:Ljava/lang/Object;

.field private mNumScansHandled:I

.field private final mScanListener:Landroid/net/wifi/WifiScanner$ScanListener;

.field private final mSettingsStore:Lcom/android/server/wifi/WifiSettingsStore;

.field private mVerboseLoggingEnabled:Z

.field private final mWakeupConfigStoreData:Lcom/android/server/wifi/WakeupConfigStoreData;

.field private final mWakeupEvaluator:Lcom/android/server/wifi/WakeupEvaluator;

.field private final mWakeupLock:Lcom/android/server/wifi/WakeupLock;

.field private final mWakeupOnboarding:Lcom/android/server/wifi/WakeupOnboarding;

.field private final mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

.field private final mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

.field private final mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

.field private final mWifiSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

.field private final mWifiWakeMetrics:Lcom/android/server/wifi/WifiWakeMetrics;

.field private mWifiWakeupEnabled:Z


# direct methods
.method public static synthetic $r8$lambda$7Sa8YC9dsjGh_dz4vOqVBzva30A(Ljava/util/Set;Landroid/net/wifi/ScanResult;)Z
    .registers 2

    .line 453
    iget p1, p1, Landroid/net/wifi/ScanResult;->frequency:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static synthetic $r8$lambda$K92DjcVClgDhQSdJ-O5A92mKgx8(Lcom/android/server/wifi/WakeupController;Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WakeupController;->lambda$new$1(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmFeatureFlags(Lcom/android/server/wifi/WakeupController;)Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WakeupController;->mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsActive(Lcom/android/server/wifi/WakeupController;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WakeupController;->mIsActive:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWakeupOnboarding(Lcom/android/server/wifi/WakeupController;)Lcom/android/server/wifi/WakeupOnboarding;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WakeupController;->mWakeupOnboarding:Lcom/android/server/wifi/WakeupOnboarding;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmIsActive(Lcom/android/server/wifi/WakeupController;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WakeupController;->mIsActive:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mfilterDfsScanResults(Lcom/android/server/wifi/WakeupController;Ljava/util/Collection;)Ljava/util/List;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WakeupController;->filterDfsScanResults(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhandleScanResults(Lcom/android/server/wifi/WakeupController;Ljava/util/Collection;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WakeupController;->handleScanResults(Ljava/util/Collection;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreadWifiWakeupEnabledFromSettings(Lcom/android/server/wifi/WakeupController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WakeupController;->readWifiWakeupEnabledFromSettings()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Lcom/android/server/wifi/WakeupLock;Lcom/android/server/wifi/WakeupEvaluator;Lcom/android/server/wifi/WakeupOnboarding;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/WifiConfigStore;Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Lcom/android/server/wifi/WifiWakeMetrics;Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;)V
    .registers 16

    .line 158
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WakeupController;->mLock:Ljava/lang/Object;

    .line 83
    new-instance v0, Lcom/android/server/wifi/WakeupController$1;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/WakeupController$1;-><init>(Lcom/android/server/wifi/WakeupController;)V

    iput-object v0, p0, Lcom/android/server/wifi/WakeupController;->mScanListener:Landroid/net/wifi/WifiScanner$ScanListener;

    const/4 v0, 0x0

    .line 119
    iput-boolean v0, p0, Lcom/android/server/wifi/WakeupController;->mIsActive:Z

    .line 125
    iput v0, p0, Lcom/android/server/wifi/WakeupController;->mNumScansHandled:I

    .line 159
    iput-object p1, p0, Lcom/android/server/wifi/WakeupController;->mContext:Landroid/content/Context;

    .line 160
    iput-object p2, p0, Lcom/android/server/wifi/WakeupController;->mHandler:Landroid/os/Handler;

    .line 161
    iput-object p3, p0, Lcom/android/server/wifi/WakeupController;->mWakeupLock:Lcom/android/server/wifi/WakeupLock;

    .line 162
    iput-object p4, p0, Lcom/android/server/wifi/WakeupController;->mWakeupEvaluator:Lcom/android/server/wifi/WakeupEvaluator;

    .line 163
    iput-object p5, p0, Lcom/android/server/wifi/WakeupController;->mWakeupOnboarding:Lcom/android/server/wifi/WakeupOnboarding;

    .line 164
    iput-object p6, p0, Lcom/android/server/wifi/WakeupController;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 165
    iput-object p8, p0, Lcom/android/server/wifi/WakeupController;->mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    .line 166
    iput-object p9, p0, Lcom/android/server/wifi/WakeupController;->mWifiWakeMetrics:Lcom/android/server/wifi/WifiWakeMetrics;

    .line 167
    iput-object p11, p0, Lcom/android/server/wifi/WakeupController;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    .line 168
    iput-object p10, p0, Lcom/android/server/wifi/WakeupController;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 169
    iput-object p13, p0, Lcom/android/server/wifi/WakeupController;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    .line 170
    invoke-virtual {p10}, Lcom/android/server/wifi/WifiInjector;->getLastCallerInfoManager()Lcom/android/server/wifi/util/LastCallerInfoManager;

    move-result-object p4

    iput-object p4, p0, Lcom/android/server/wifi/WakeupController;->mLastCallerInfoManager:Lcom/android/server/wifi/util/LastCallerInfoManager;

    .line 171
    invoke-virtual {p10}, Lcom/android/server/wifi/WifiInjector;->getWifiMetrics()Lcom/android/server/wifi/WifiMetrics;

    move-result-object p4

    iput-object p4, p0, Lcom/android/server/wifi/WakeupController;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 172
    invoke-virtual {p10}, Lcom/android/server/wifi/WifiInjector;->getWifiPermissionsUtil()Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object p4

    iput-object p4, p0, Lcom/android/server/wifi/WakeupController;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 173
    invoke-virtual {p10}, Lcom/android/server/wifi/WifiInjector;->getWifiSettingsStore()Lcom/android/server/wifi/WifiSettingsStore;

    move-result-object p4

    iput-object p4, p0, Lcom/android/server/wifi/WakeupController;->mSettingsStore:Lcom/android/server/wifi/WifiSettingsStore;

    .line 174
    invoke-virtual {p10}, Lcom/android/server/wifi/WifiInjector;->getSettingsConfigStore()Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object p4

    iput-object p4, p0, Lcom/android/server/wifi/WakeupController;->mWifiSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    .line 175
    iput-object p14, p0, Lcom/android/server/wifi/WakeupController;->mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    .line 176
    new-instance p4, Lcom/android/server/wifi/WakeupController$2;

    invoke-direct {p4, p0, p2}, Lcom/android/server/wifi/WakeupController$2;-><init>(Lcom/android/server/wifi/WakeupController;Landroid/os/Handler;)V

    iput-object p4, p0, Lcom/android/server/wifi/WakeupController;->mContentObserver:Landroid/database/ContentObserver;

    .line 198
    const-string p2, "wifi_wakeup_enabled"

    invoke-static {p2}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    const/4 p6, 0x1

    invoke-virtual {p11, p1, p2, p6, p4}, Lcom/android/server/wifi/FrameworkFacade;->registerContentObserver(Landroid/content/Context;Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 200
    invoke-direct {p0}, Lcom/android/server/wifi/WakeupController;->readWifiWakeupEnabledFromSettings()V

    .line 212
    new-instance p1, Lcom/android/server/wifi/WakeupConfigStoreData;

    new-instance p2, Lcom/android/server/wifi/WakeupController$IsActiveDataSource;

    const/4 p4, 0x0

    invoke-direct {p2, p0, p4}, Lcom/android/server/wifi/WakeupController$IsActiveDataSource;-><init>(Lcom/android/server/wifi/WakeupController;Lcom/android/server/wifi/WakeupController-IA;)V

    .line 214
    invoke-virtual {p5}, Lcom/android/server/wifi/WakeupOnboarding;->getIsOnboadedDataSource()Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;

    move-result-object p6

    .line 215
    invoke-virtual {p5}, Lcom/android/server/wifi/WakeupOnboarding;->getNotificationsDataSource()Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;

    move-result-object p5

    .line 216
    invoke-virtual {p3}, Lcom/android/server/wifi/WakeupLock;->getDataSource()Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;

    move-result-object p3

    invoke-direct {p1, p2, p6, p5, p3}, Lcom/android/server/wifi/WakeupConfigStoreData;-><init>(Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;)V

    iput-object p1, p0, Lcom/android/server/wifi/WakeupController;->mWakeupConfigStoreData:Lcom/android/server/wifi/WakeupConfigStoreData;

    .line 217
    invoke-virtual {p7, p1}, Lcom/android/server/wifi/WifiConfigStore;->registerStoreData(Lcom/android/server/wifi/WifiConfigStore$StoreData;)Z

    .line 218
    iput-object p12, p0, Lcom/android/server/wifi/WakeupController;->mClock:Lcom/android/server/wifi/Clock;

    const-wide/16 p1, 0x0

    .line 219
    iput-wide p1, p0, Lcom/android/server/wifi/WakeupController;->mLastDisconnectTimestampMillis:J

    .line 220
    iput-object p4, p0, Lcom/android/server/wifi/WakeupController;->mLastDisconnectInfo:Lcom/android/server/wifi/ScanResultMatchInfo;

    .line 222
    new-instance p1, Lcom/android/server/wifi/WakeupController$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/WakeupController$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WakeupController;)V

    invoke-virtual {p13, p1}, Lcom/android/server/wifi/ActiveModeWarden;->registerPrimaryClientModeManagerChangedCallback(Lcom/android/server/wifi/ActiveModeWarden$PrimaryClientModeManagerChangedCallback;)V

    return-void
.end method

.method private enableWifi()V
    .registers 12

    .line 552
    iget-object v0, p0, Lcom/android/server/wifi/WakeupController;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiSettingsStore()Lcom/android/server/wifi/WifiSettingsStore;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiSettingsStore;->handleWifiToggled(Z)Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 553
    iget-object v0, p0, Lcom/android/server/wifi/WakeupController;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    iget-object v2, p0, Lcom/android/server/wifi/WakeupController;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v3, p0, Lcom/android/server/wifi/WakeupController;->mContext:Landroid/content/Context;

    .line 555
    invoke-virtual {v2, v3}, Lcom/android/server/wifi/FrameworkFacade;->getSettingsWorkSource(Landroid/content/Context;)Landroid/os/WorkSource;

    move-result-object v2

    .line 553
    invoke-virtual {v0, v2}, Lcom/android/server/wifi/ActiveModeWarden;->wifiToggled(Landroid/os/WorkSource;)V

    .line 556
    iget-object v0, p0, Lcom/android/server/wifi/WakeupController;->mWifiWakeMetrics:Lcom/android/server/wifi/WifiWakeMetrics;

    iget v2, p0, Lcom/android/server/wifi/WakeupController;->mNumScansHandled:I

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/WifiWakeMetrics;->recordWakeupEvent(I)V

    .line 557
    iget-object v0, p0, Lcom/android/server/wifi/WakeupController;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/WakeupController;->isUsable()Z

    move-result v2

    const/16 v3, 0x3f2

    invoke-virtual {v0, v1, v2, v1, v3}, Lcom/android/server/wifi/WifiMetrics;->reportWifiStateChanged(ZZZI)V

    .line 559
    iget-object v4, p0, Lcom/android/server/wifi/WakeupController;->mLastCallerInfoManager:Lcom/android/server/wifi/util/LastCallerInfoManager;

    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v6

    const-string v9, "android_wifi_wake"

    const/4 v10, 0x1

    const/4 v5, 0x2

    const/16 v7, 0x3f2

    const/4 v8, -0x1

    invoke-virtual/range {v4 .. v10}, Lcom/android/server/wifi/util/LastCallerInfoManager;->put(IIIILjava/lang/String;Z)V

    :cond_3c
    return-void
.end method

.method private filterDfsScanResults(Ljava/util/Collection;)Ljava/util/List;
    .registers 3

    .line 443
    iget-object p0, p0, Lcom/android/server/wifi/WakeupController;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getWifiNative()Lcom/android/server/wifi/WifiNative;

    move-result-object p0

    const/4 v0, 0x4

    .line 444
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiNative;->getChannelsForBand(I)[I

    move-result-object p0

    if-nez p0, :cond_10

    const/4 p0, 0x0

    .line 446
    new-array p0, p0, [I

    .line 449
    :cond_10
    invoke-static {p0}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/stream/IntStream;->boxed()Ljava/util/stream/Stream;

    move-result-object p0

    .line 450
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    .line 452
    invoke-interface {p1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/server/wifi/WakeupController$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/WakeupController$$ExternalSyntheticLambda1;-><init>(Ljava/util/Set;)V

    .line 453
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 454
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method private getGoodSavedNetworksAndSuggestions()Ljava/util/Set;
    .registers 5

    .line 460
    iget-object v0, p0, Lcom/android/server/wifi/WakeupController;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    const/16 v1, 0x3f2

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiConfigManager;->getSavedNetworks(I)Ljava/util/List;

    move-result-object v0

    .line 463
    new-instance v1, Ljava/util/HashSet;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(I)V

    .line 464
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_15
    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiConfiguration;

    .line 465
    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->hasNoInternetAccess()Z

    move-result v3

    if-nez v3, :cond_15

    iget-boolean v3, v2, Landroid/net/wifi/WifiConfiguration;->noInternetAccessExpected:Z

    if-nez v3, :cond_15

    .line 467
    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->hasEverConnected()Z

    move-result v3

    if-eqz v3, :cond_15

    iget-boolean v3, v2, Landroid/net/wifi/WifiConfiguration;->allowAutojoin:Z

    if-eqz v3, :cond_15

    .line 469
    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->isNetworkPermanentlyDisabled()Z

    move-result v3

    if-nez v3, :cond_15

    .line 470
    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->hasNeverDetectedCaptivePortal()Z

    move-result v3

    if-nez v3, :cond_52

    iget-boolean v3, v2, Landroid/net/wifi/WifiConfiguration;->validatedInternetAccess:Z

    if-nez v3, :cond_52

    goto :goto_15

    .line 474
    :cond_52
    invoke-static {v2}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_15

    .line 477
    :cond_5a
    iget-object p0, p0, Lcom/android/server/wifi/WakeupController;->mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    .line 478
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getAllApprovedNetworkSuggestions()Ljava/util/Set;

    move-result-object p0

    .line 479
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_64
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiNetworkSuggestion;

    .line 481
    iget-object v0, v0, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    .line 482
    invoke-static {v0}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object v0

    .line 481
    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_64

    :cond_7a
    return-object v1
.end method

.method private handleScanResults(Ljava/util/Collection;)V
    .registers 6

    .line 502
    invoke-virtual {p0}, Lcom/android/server/wifi/WakeupController;->isEnabledAndReady()Z

    move-result v0

    const-string v1, "WakeupController"

    if-eqz v0, :cond_67

    iget-boolean v0, p0, Lcom/android/server/wifi/WakeupController;->mIsActive:Z

    if-nez v0, :cond_d

    goto :goto_67

    .line 508
    :cond_d
    iget v0, p0, Lcom/android/server/wifi/WakeupController;->mNumScansHandled:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/wifi/WakeupController;->mNumScansHandled:I

    .line 509
    iget-boolean v0, p0, Lcom/android/server/wifi/WakeupController;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2a

    .line 510
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Incoming scan #"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/wifi/WakeupController;->mNumScansHandled:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 514
    :cond_2a
    iget-object v0, p0, Lcom/android/server/wifi/WakeupController;->mWakeupOnboarding:Lcom/android/server/wifi/WakeupOnboarding;

    invoke-virtual {v0}, Lcom/android/server/wifi/WakeupOnboarding;->maybeShowNotification()V

    .line 517
    invoke-direct {p0}, Lcom/android/server/wifi/WakeupController;->getGoodSavedNetworksAndSuggestions()Ljava/util/Set;

    move-result-object v0

    .line 518
    invoke-static {p1}, Lcom/android/server/wifi/WakeupController;->toMatchInfos(Ljava/util/Collection;)Ljava/util/Set;

    move-result-object v2

    .line 519
    invoke-interface {v2, v0}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 521
    iget-object v3, p0, Lcom/android/server/wifi/WakeupController;->mWakeupLock:Lcom/android/server/wifi/WakeupLock;

    invoke-virtual {v3, v2}, Lcom/android/server/wifi/WakeupLock;->update(Ljava/util/Collection;)V

    .line 522
    iget-object v2, p0, Lcom/android/server/wifi/WakeupController;->mWakeupLock:Lcom/android/server/wifi/WakeupLock;

    invoke-virtual {v2}, Lcom/android/server/wifi/WakeupLock;->isUnlocked()Z

    move-result v2

    if-nez v2, :cond_48

    goto :goto_66

    .line 526
    :cond_48
    iget-object v2, p0, Lcom/android/server/wifi/WakeupController;->mWakeupEvaluator:Lcom/android/server/wifi/WakeupEvaluator;

    invoke-virtual {v2, p1, v0}, Lcom/android/server/wifi/WakeupEvaluator;->findViableNetwork(Ljava/util/Collection;Ljava/util/Collection;)Landroid/net/wifi/ScanResult;

    move-result-object p1

    if-eqz p1, :cond_66

    .line 529
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Enabling wifi for network: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 530
    invoke-direct {p0}, Lcom/android/server/wifi/WakeupController;->enableWifi()V

    :cond_66
    :goto_66
    return-void

    .line 503
    :cond_67
    :goto_67
    const-string p0, "Attempted to handleScanResults while not enabled"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private synthetic lambda$new$1(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 3

    if-eqz p2, :cond_5

    .line 226
    invoke-direct {p0}, Lcom/android/server/wifi/WakeupController;->onWifiEnabled()V

    :cond_5
    return-void
.end method

.method private onWifiEnabled()V
    .registers 3

    .line 429
    const-string v0, "WakeupController"

    const-string v1, "onWifiEnabled()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 430
    iget-object v0, p0, Lcom/android/server/wifi/WakeupController;->mWifiWakeMetrics:Lcom/android/server/wifi/WifiWakeMetrics;

    iget v1, p0, Lcom/android/server/wifi/WakeupController;->mNumScansHandled:I

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiWakeMetrics;->recordResetEvent(I)V

    const/4 v0, 0x0

    .line 431
    iput v0, p0, Lcom/android/server/wifi/WakeupController;->mNumScansHandled:I

    .line 432
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WakeupController;->setActive(Z)V

    return-void
.end method

.method private readWifiWakeupEnabledFromSettings()V
    .registers 7

    .line 232
    const-string v0, "Settings.Global: WifiWake "

    iget-object v1, p0, Lcom/android/server/wifi/WakeupController;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 233
    :try_start_5
    iget-object v2, p0, Lcom/android/server/wifi/WakeupController;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v3, p0, Lcom/android/server/wifi/WakeupController;->mContext:Landroid/content/Context;

    const-string v4, "wifi_wakeup_enabled"

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v4, v5}, Lcom/android/server/wifi/FrameworkFacade;->getIntegerSetting(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_14

    move v5, v3

    :cond_14
    iput-boolean v5, p0, Lcom/android/server/wifi/WakeupController;->mWifiWakeupEnabled:Z

    .line 235
    const-string p0, "WakeupController"

    if-eqz v5, :cond_1f

    const-string v2, "enabled"

    goto :goto_21

    :catchall_1d
    move-exception p0

    goto :goto_2a

    .line 236
    :cond_1f
    const-string v2, "disabled"

    :goto_21
    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 235
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    monitor-exit v1

    return-void

    :goto_2a
    monitor-exit v1
    :try_end_2b
    .catchall {:try_start_5 .. :try_end_2b} :catchall_1d

    throw p0
.end method

.method private setActive(Z)V
    .registers 4

    .line 268
    iget-boolean v0, p0, Lcom/android/server/wifi/WakeupController;->mIsActive:Z

    if-eq v0, p1, :cond_1e

    .line 269
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Setting active to "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WakeupController"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 270
    iput-boolean p1, p0, Lcom/android/server/wifi/WakeupController;->mIsActive:Z

    .line 271
    iget-object p0, p0, Lcom/android/server/wifi/WakeupController;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    :cond_1e
    return-void
.end method

.method private static toMatchInfos(Ljava/util/Collection;)Ljava/util/Set;
    .registers 2

    .line 538
    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/WakeupController$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/android/server/wifi/WakeupController$$ExternalSyntheticLambda2;-><init>()V

    .line 539
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 540
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    return-object p0
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 578
    const-string v0, "Dump of WakeupController"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 579
    const-string v0, "USE_PLATFORM_WIFI_WAKE: true"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 580
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mWifiWakeupEnabled: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/wifi/WakeupController;->mWifiWakeupEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 581
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "isOnboarded: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/WakeupController;->mWakeupOnboarding:Lcom/android/server/wifi/WakeupOnboarding;

    invoke-virtual {v1}, Lcom/android/server/wifi/WakeupOnboarding;->isOnboarded()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 582
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "configStore hasBeenRead: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/WakeupController;->mWakeupConfigStoreData:Lcom/android/server/wifi/WakeupConfigStoreData;

    invoke-virtual {v1}, Lcom/android/server/wifi/WakeupConfigStoreData;->hasBeenRead()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 583
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mIsActive: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/wifi/WakeupController;->mIsActive:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 584
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mNumScansHandled: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/WakeupController;->mNumScansHandled:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 586
    iget-object p0, p0, Lcom/android/server/wifi/WakeupController;->mWakeupLock:Lcom/android/server/wifi/WakeupLock;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/WakeupLock;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 437
    iput-boolean p1, p0, Lcom/android/server/wifi/WakeupController;->mVerboseLoggingEnabled:Z

    .line 438
    iget-object p0, p0, Lcom/android/server/wifi/WakeupController;->mWakeupLock:Lcom/android/server/wifi/WakeupLock;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WakeupLock;->enableVerboseLogging(Z)V

    return-void
.end method

.method public isEnabled()Z
    .registers 2

    .line 308
    iget-object v0, p0, Lcom/android/server/wifi/WakeupController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 309
    :try_start_3
    iget-boolean p0, p0, Lcom/android/server/wifi/WakeupController;->mWifiWakeupEnabled:Z

    monitor-exit v0

    return p0

    :catchall_7
    move-exception p0

    .line 310
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method isEnabledAndReady()Z
    .registers 2

    .line 573
    invoke-virtual {p0}, Lcom/android/server/wifi/WakeupController;->isUsable()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object p0, p0, Lcom/android/server/wifi/WakeupController;->mWakeupConfigStoreData:Lcom/android/server/wifi/WakeupConfigStoreData;

    invoke-virtual {p0}, Lcom/android/server/wifi/WakeupConfigStoreData;->hasBeenRead()Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method public isUsable()Z
    .registers 2

    .line 317
    invoke-virtual {p0}, Lcom/android/server/wifi/WakeupController;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/android/server/wifi/WakeupController;->mSettingsStore:Lcom/android/server/wifi/WifiSettingsStore;

    .line 318
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiSettingsStore;->isScanAlwaysAvailableToggleEnabled()Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object p0, p0, Lcom/android/server/wifi/WakeupController;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 319
    invoke-virtual {p0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isLocationModeEnabled()Z

    move-result p0

    if-eqz p0, :cond_18

    const/4 p0, 0x1

    return p0

    :cond_18
    const/4 p0, 0x0

    return p0
.end method

.method public resetNotification()V
    .registers 1

    .line 603
    iget-object p0, p0, Lcom/android/server/wifi/WakeupController;->mWakeupOnboarding:Lcom/android/server/wifi/WakeupOnboarding;

    invoke-virtual {p0}, Lcom/android/server/wifi/WakeupOnboarding;->onStop()V

    return-void
.end method

.method public setEnabled(Z)V
    .registers 5

    .line 279
    iget-object v0, p0, Lcom/android/server/wifi/WakeupController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 299
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WakeupController;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object p0, p0, Lcom/android/server/wifi/WakeupController;->mContext:Landroid/content/Context;

    const-string v2, "wifi_wakeup_enabled"

    invoke-virtual {v1, p0, v2, p1}, Lcom/android/server/wifi/FrameworkFacade;->setIntegerSetting(Landroid/content/Context;Ljava/lang/String;I)Z

    .line 301
    monitor-exit v0

    return-void

    :catchall_e
    move-exception p0

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw p0
.end method

.method public setLastDisconnectInfo(Lcom/android/server/wifi/ScanResultMatchInfo;)V
    .registers 6

    .line 327
    iget-boolean v0, p0, Lcom/android/server/wifi/WakeupController;->mIsActive:Z

    const-string v1, "WakeupController"

    if-eqz v0, :cond_c

    .line 328
    const-string p0, "Unexpected setLastDisconnectInfo when WakeupController is active!"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_c
    if-nez p1, :cond_14

    .line 332
    const-string p0, "Unexpected setLastDisconnectInfo(null)"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 335
    :cond_14
    iget-object v0, p0, Lcom/android/server/wifi/WakeupController;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/android/server/wifi/WakeupController;->mLastDisconnectTimestampMillis:J

    .line 336
    iput-object p1, p0, Lcom/android/server/wifi/WakeupController;->mLastDisconnectInfo:Lcom/android/server/wifi/ScanResultMatchInfo;

    .line 337
    iget-boolean p0, p0, Lcom/android/server/wifi/WakeupController;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_33

    .line 338
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "mLastDisconnectInfo set to "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_33
    return-void
.end method

.method public start()V
    .registers 8

    .line 363
    const-string v0, "start()"

    const-string v1, "WakeupController"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 365
    iget-boolean v0, p0, Lcom/android/server/wifi/WakeupController;->mIsActive:Z

    if-eqz v0, :cond_11

    .line 366
    iget-object p0, p0, Lcom/android/server/wifi/WakeupController;->mWifiWakeMetrics:Lcom/android/server/wifi/WifiWakeMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiWakeMetrics;->recordIgnoredStart()V

    return-void

    .line 369
    :cond_11
    invoke-direct {p0}, Lcom/android/server/wifi/WakeupController;->getGoodSavedNetworksAndSuggestions()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 370
    const-string p0, "Ignore wakeup start since there are no good networks."

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 373
    :cond_21
    iget-object v0, p0, Lcom/android/server/wifi/WakeupController;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiScanner()Landroid/net/wifi/WifiScanner;

    move-result-object v0

    new-instance v2, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;

    iget-object v3, p0, Lcom/android/server/wifi/WakeupController;->mHandler:Landroid/os/Handler;

    invoke-direct {v2, v3}, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    iget-object v3, p0, Lcom/android/server/wifi/WakeupController;->mScanListener:Landroid/net/wifi/WifiScanner$ScanListener;

    invoke-virtual {v0, v2, v3}, Landroid/net/wifi/WifiScanner;->registerScanListener(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiScanner$ScanListener;)V

    const/4 v0, 0x1

    .line 376
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WakeupController;->setActive(Z)V

    .line 379
    invoke-virtual {p0}, Lcom/android/server/wifi/WakeupController;->isEnabledAndReady()Z

    move-result v0

    if-eqz v0, :cond_aa

    .line 380
    iget-object v0, p0, Lcom/android/server/wifi/WakeupController;->mWakeupOnboarding:Lcom/android/server/wifi/WakeupOnboarding;

    invoke-virtual {v0}, Lcom/android/server/wifi/WakeupOnboarding;->maybeShowNotification()V

    .line 382
    iget-object v0, p0, Lcom/android/server/wifi/WakeupController;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    const v2, 0x927c0

    .line 383
    invoke-virtual {v0, v2}, Lcom/android/server/wifi/WifiConfigManager;->getMostRecentScanResultsForConfiguredNetworks(I)Ljava/util/List;

    move-result-object v0

    .line 382
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WakeupController;->filterDfsScanResults(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v0

    .line 385
    invoke-static {v0}, Lcom/android/server/wifi/WakeupController;->toMatchInfos(Ljava/util/Collection;)Ljava/util/Set;

    move-result-object v0

    .line 386
    invoke-direct {p0}, Lcom/android/server/wifi/WakeupController;->getGoodSavedNetworksAndSuggestions()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 391
    iget-object v2, p0, Lcom/android/server/wifi/WakeupController;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    .line 392
    iget-object v4, p0, Lcom/android/server/wifi/WakeupController;->mLastDisconnectInfo:Lcom/android/server/wifi/ScanResultMatchInfo;

    if-eqz v4, :cond_87

    iget-wide v5, p0, Lcom/android/server/wifi/WakeupController;->mLastDisconnectTimestampMillis:J

    sub-long/2addr v2, v5

    const-wide/16 v5, 0x1388

    cmp-long v2, v2, v5

    if-gtz v2, :cond_87

    .line 394
    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 395
    iget-boolean v2, p0, Lcom/android/server/wifi/WakeupController;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_87

    .line 396
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Added last connected network to lock: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/android/server/wifi/WakeupController;->mLastDisconnectInfo:Lcom/android/server/wifi/ScanResultMatchInfo;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 400
    :cond_87
    iget-boolean v2, p0, Lcom/android/server/wifi/WakeupController;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_9c

    .line 401
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Saved networks in most recent scan:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 404
    :cond_9c
    iget-object v1, p0, Lcom/android/server/wifi/WakeupController;->mWifiWakeMetrics:Lcom/android/server/wifi/WifiWakeMetrics;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiWakeMetrics;->recordStartEvent(I)V

    .line 405
    iget-object p0, p0, Lcom/android/server/wifi/WakeupController;->mWakeupLock:Lcom/android/server/wifi/WakeupLock;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WakeupLock;->setLock(Ljava/util/Collection;)V

    :cond_aa
    return-void
.end method

.method public stop()V
    .registers 3

    .line 417
    const-string v0, "WakeupController"

    const-string v1, "stop()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v0, 0x0

    .line 418
    iput-wide v0, p0, Lcom/android/server/wifi/WakeupController;->mLastDisconnectTimestampMillis:J

    const/4 v0, 0x0

    .line 419
    iput-object v0, p0, Lcom/android/server/wifi/WakeupController;->mLastDisconnectInfo:Lcom/android/server/wifi/ScanResultMatchInfo;

    .line 420
    iget-object v0, p0, Lcom/android/server/wifi/WakeupController;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiScanner()Landroid/net/wifi/WifiScanner;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/WakeupController;->mScanListener:Landroid/net/wifi/WifiScanner$ScanListener;

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiScanner;->unregisterScanListener(Landroid/net/wifi/WifiScanner$ScanListener;)V

    .line 421
    iget-object p0, p0, Lcom/android/server/wifi/WakeupController;->mWakeupOnboarding:Lcom/android/server/wifi/WakeupOnboarding;

    invoke-virtual {p0}, Lcom/android/server/wifi/WakeupOnboarding;->onStop()V

    return-void
.end method
