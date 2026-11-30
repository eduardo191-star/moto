.class public Lcom/android/server/wifi/WifiLastResortWatchdog;
.super Ljava/lang/Object;
.source "WifiLastResortWatchdog.java"


# static fields
.field public static final LAST_TRIGGER_TIMEOUT_MILLIS:J = 0x6ddd00L

.field private static final WIFI_MONITOR_EVENTS:[I


# instance fields
.field private final mBssidFailureList:Ljava/util/Set;

.field private mBugReportProbability:D

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mContext:Landroid/content/Context;

.field private final mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

.field private final mHandler:Landroid/os/Handler;

.field private final mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

.field private final mNetworkIdToLastStartConnectTimeMillisSinceBoot:Landroid/util/LruCache;

.field private mRecentAvailableNetworks:Ljava/util/Map;

.field private mSsidFailureCount:Ljava/util/Map;

.field private mSsidLastTrigger:Ljava/lang/String;

.field private mTimeLastTrigger:J

.field private mVerboseLoggingEnabled:Z

.field private mWatchdogAllowedToTrigger:Z

.field private mWatchdogFeatureEnabled:Ljava/lang/Boolean;

.field private mWatchdogFixedWifi:Z

.field private final mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

.field private final mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

.field private final mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;


# direct methods
.method public static synthetic $r8$lambda$6tT2COm4czjz4NxpFdp2-LYm6zs(Lcom/android/server/wifi/WifiLastResortWatchdog;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiLastResortWatchdog;->lambda$takeBugReportWithCurrentProbability$2(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$u6LmQxTEUir_a4mvwl4Rw9HHUak(Lcom/android/server/wifi/WifiLastResortWatchdog;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiLastResortWatchdog;->lambda$noteStartConnectTime$0(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$wsQJo5QufJA_WeLkEI39OAffvQM(Lcom/android/server/wifi/WifiLastResortWatchdog;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiLastResortWatchdog;->lambda$processMessage$1(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mprocessMessage(Lcom/android/server/wifi/WifiLastResortWatchdog;Landroid/os/Message;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiLastResortWatchdog;->processMessage(Landroid/os/Message;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    const v0, 0x24003

    .line 163
    filled-new-array {v0}, [I

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/WifiLastResortWatchdog;->WIFI_MONITOR_EVENTS:[I

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/WifiInjector;Landroid/content/Context;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WifiDiagnostics;Landroid/os/Looper;Lcom/android/server/wifi/DeviceConfigFacade;Lcom/android/server/wifi/WifiThreadRunner;Lcom/android/server/wifi/WifiMonitor;)V
    .registers 14

    .line 147
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 55
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mVerboseLoggingEnabled:Z

    .line 93
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mRecentAvailableNetworks:Ljava/util/Map;

    .line 99
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mSsidFailureCount:Ljava/util/Map;

    .line 103
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mBssidFailureList:Ljava/util/Set;

    const/4 v0, 0x1

    .line 107
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWatchdogAllowedToTrigger:Z

    const-wide/16 v1, 0x0

    .line 108
    iput-wide v1, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mTimeLastTrigger:J

    const/4 v1, 0x0

    .line 109
    iput-object v1, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mSsidLastTrigger:Ljava/lang/String;

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    .line 110
    iput-wide v2, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mBugReportProbability:D

    .line 113
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWatchdogFixedWifi:Z

    .line 120
    new-instance v0, Landroid/util/LruCache;

    const/16 v2, 0xa

    invoke-direct {v0, v2}, Landroid/util/LruCache;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mNetworkIdToLastStartConnectTimeMillisSinceBoot:Landroid/util/LruCache;

    .line 122
    iput-object v1, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWatchdogFeatureEnabled:Ljava/lang/Boolean;

    .line 137
    new-instance v0, Lcom/android/wifi/x/android/util/LocalLog;

    const/16 v1, 0x64

    invoke-direct {v0, v1}, Lcom/android/wifi/x/android/util/LocalLog;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    .line 148
    iput-object p1, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 149
    iput-object p3, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mClock:Lcom/android/server/wifi/Clock;

    .line 150
    iput-object p4, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 151
    iput-object p5, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

    .line 152
    iput-object p2, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mContext:Landroid/content/Context;

    .line 153
    iput-object p7, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 154
    iput-object p8, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    .line 155
    iput-object p9, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    .line 156
    new-instance p1, Lcom/android/server/wifi/WifiLastResortWatchdog$1;

    invoke-direct {p1, p0, p6}, Lcom/android/server/wifi/WifiLastResortWatchdog$1;-><init>(Lcom/android/server/wifi/WifiLastResortWatchdog;Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method private checkIfAtleastOneNetworkHasEverConnected()Z
    .registers 3

    .line 588
    iget-object p0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mRecentAvailableNetworks:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_34

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 589
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;

    iget-object v1, v1, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;->config:Landroid/net/wifi/WifiConfiguration;

    if-eqz v1, :cond_a

    .line 590
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;

    iget-object v0, v0, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;->config:Landroid/net/wifi/WifiConfiguration;

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->hasEverConnected()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_34
    const/4 p0, 0x0

    return p0
.end method

.method private checkIfConnectedBackToSameSsid(Landroid/net/wifi/WifiInfo;)Z
    .registers 3

    .line 421
    iget-object v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mSsidLastTrigger:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_e

    const/4 p0, 0x1

    return p0

    .line 424
    :cond_e
    const-string p1, "checkIfConnectedBackToSameSsid: different SSID be connected"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiLastResortWatchdog;->localLog(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private checkIfConnectedBssidHasEverFailed(Landroid/net/wifi/WifiInfo;)Z
    .registers 2

    .line 413
    iget-object p0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mBssidFailureList:Ljava/util/Set;

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private checkTriggerCondition(Z)Z
    .registers 4

    .line 564
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_b

    const-string v0, "WifiLastResortWatchdog"

    const-string v1, "checkTriggerCondition."

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b
    const/4 v0, 0x0

    if-eqz p1, :cond_f

    return v0

    .line 569
    :cond_f
    iget-boolean p1, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWatchdogAllowedToTrigger:Z

    if-nez p1, :cond_14

    return v0

    .line 572
    :cond_14
    iget-object p1, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mRecentAvailableNetworks:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_37

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 573
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/WifiLastResortWatchdog;->isOverFailureThreshold(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1e

    return v0

    .line 581
    :cond_37
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLastResortWatchdog;->checkIfAtleastOneNetworkHasEverConnected()Z

    move-result p1

    .line 582
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "checkTriggerCondition: return = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiLastResortWatchdog;->logv(Ljava/lang/String;)V

    .line 583
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLastResortWatchdog;->checkIfAtleastOneNetworkHasEverConnected()Z

    move-result p0

    return p0
.end method

.method private getPrimaryWifiInfo()Landroid/net/wifi/WifiInfo;
    .registers 1

    .line 183
    iget-object p0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getActiveModeWarden()Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object p0

    if-nez p0, :cond_e

    .line 184
    new-instance p0, Landroid/net/wifi/WifiInfo;

    invoke-direct {p0}, Landroid/net/wifi/WifiInfo;-><init>()V

    return-object p0

    .line 186
    :cond_e
    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object p0

    .line 187
    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object p0

    return-object p0
.end method

.method private incrementBssidFailureCount(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 10

    .line 482
    iget-object v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mRecentAvailableNetworks:Ljava/util/Map;

    .line 483
    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;

    .line 484
    const-string v1, "]"

    const-string v2, "WifiLastResortWatchdog"

    const-string v3, ", "

    if-nez v0, :cond_2b

    .line 485
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "updateFailureCountForNetwork: Unable to find Network ["

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 489
    :cond_2b
    iget-object v4, v0, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;->ssid:Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5e

    .line 490
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "updateFailureCountForNetwork: Failed connection attempt has wrong ssid. Failed ["

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "], buffered ["

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, v0, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;->ssid:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 495
    :cond_5e
    iget-object v4, v0, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;->config:Landroid/net/wifi/WifiConfiguration;

    if-nez v4, :cond_80

    .line 496
    iget-boolean v4, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mVerboseLoggingEnabled:Z

    if-eqz v4, :cond_80

    .line 497
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "updateFailureCountForNetwork: network has no config ["

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 501
    :cond_80
    invoke-virtual {v0, p3}, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;->incrementFailureCount(I)V

    .line 502
    invoke-direct {p0, p1, p3}, Lcom/android/server/wifi/WifiLastResortWatchdog;->incrementSsidFailureCount(Ljava/lang/String;I)V

    return-void
.end method

.method private incrementSsidFailureCount(Ljava/lang/String;I)V
    .registers 3

    .line 467
    iget-object p0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mSsidFailureCount:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/Pair;

    if-nez p0, :cond_1e

    .line 469
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "updateFailureCountForNetwork: No networks for ssid = "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiLastResortWatchdog"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 472
    :cond_1e
    iget-object p0, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;

    .line 473
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;->incrementFailureCount(I)V

    return-void
.end method

.method private incrementWifiMetricsTriggerCounts()V
    .registers 10

    .line 601
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_b

    const-string v0, "WifiLastResortWatchdog"

    const-string v1, "incrementWifiMetricsTriggerCounts."

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 602
    :cond_b
    iget-object v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumLastResortWatchdogTriggers()V

    .line 603
    iget-object v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v1, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mSsidFailureCount:Ljava/util/Map;

    .line 604
    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    .line 603
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiMetrics;->addCountToNumLastResortWatchdogAvailableNetworksTotal(I)V

    .line 611
    iget-object v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mSsidFailureCount:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    move v4, v3

    :cond_29
    :goto_29
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_97

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 612
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/util/Pair;

    iget-object v6, v6, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v6, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;

    iget v6, v6, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;->associationRejection:I

    .line 613
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/util/Pair;

    iget-object v7, v7, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v7, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;

    iget v7, v7, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;->authenticationFailure:I

    add-int/2addr v6, v7

    .line 614
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/util/Pair;

    iget-object v7, v7, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v7, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;

    iget v7, v7, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;->dhcpFailure:I

    add-int/2addr v6, v7

    const/4 v7, 0x7

    if-lt v6, v7, :cond_29

    .line 617
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/util/Pair;

    iget-object v7, v7, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v7, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;

    iget v7, v7, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;->associationRejection:I

    div-int/lit8 v6, v6, 0x2

    const/4 v8, 0x1

    if-lt v7, v6, :cond_71

    move v7, v8

    goto :goto_72

    :cond_71
    move v7, v1

    :goto_72
    add-int/2addr v3, v7

    .line 618
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/util/Pair;

    iget-object v7, v7, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v7, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;

    iget v7, v7, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;->authenticationFailure:I

    if-lt v7, v6, :cond_83

    move v7, v8

    goto :goto_84

    :cond_83
    move v7, v1

    :goto_84
    add-int/2addr v2, v7

    .line 619
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/util/Pair;

    iget-object v5, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;

    iget v5, v5, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;->dhcpFailure:I

    if-lt v5, v6, :cond_94

    goto :goto_95

    :cond_94
    move v8, v1

    :goto_95
    add-int/2addr v4, v8

    goto :goto_29

    :cond_97
    if-lez v2, :cond_a3

    .line 623
    iget-object v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/WifiMetrics;->addCountToNumLastResortWatchdogBadAuthenticationNetworksTotal(I)V

    .line 624
    iget-object v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumLastResortWatchdogTriggersWithBadAuthentication()V

    :cond_a3
    if-lez v3, :cond_af

    .line 627
    iget-object v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0, v3}, Lcom/android/server/wifi/WifiMetrics;->addCountToNumLastResortWatchdogBadAssociationNetworksTotal(I)V

    .line 628
    iget-object v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumLastResortWatchdogTriggersWithBadAssociation()V

    :cond_af
    if-lez v4, :cond_bb

    .line 631
    iget-object v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0, v4}, Lcom/android/server/wifi/WifiMetrics;->addCountToNumLastResortWatchdogBadDhcpNetworksTotal(I)V

    .line 632
    iget-object p0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumLastResortWatchdogTriggersWithBadDhcp()V

    :cond_bb
    return-void
.end method

.method private isSingleSsidRecorded()Z
    .registers 2

    .line 555
    iget-object p0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mSsidFailureCount:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_a

    return v0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$noteStartConnectTime$0(I)V
    .registers 5

    .line 195
    iget-object v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mNetworkIdToLastStartConnectTimeMillisSinceBoot:Landroid/util/LruCache;

    .line 196
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    .line 195
    invoke-virtual {v0, p1, p0}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private synthetic lambda$processMessage$1(Ljava/lang/String;)V
    .registers 3

    .line 220
    iget-object p0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

    const-string v0, "Wi-Fi Bugreport: Abnormal connection time"

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/WifiDiagnostics;->takeBugReport(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$takeBugReportWithCurrentProbability$2(Ljava/lang/String;)V
    .registers 3

    .line 436
    iget-object p0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

    const-string v0, "Wifi watchdog triggered"

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/WifiDiagnostics;->takeBugReport(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private localLog(Ljava/lang/String;)V
    .registers 2

    .line 848
    iget-object p0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method private loge(Ljava/lang/String;)V
    .registers 3

    .line 859
    iget-object p0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    .line 860
    const-string p0, "WifiLastResortWatchdog"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private logv(Ljava/lang/String;)V
    .registers 3

    .line 852
    iget-object v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    invoke-virtual {v0, p1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    .line 853
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_f

    .line 854
    const-string p0, "WifiLastResortWatchdog"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_f
    return-void
.end method

.method private processMessage(Landroid/os/Message;)V
    .registers 9

    .line 200
    iget v0, p1, Landroid/os/Message;->what:I

    const v1, 0x24003

    if-eq v0, v1, :cond_8

    return-void

    .line 202
    :cond_8
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/wifi/NetworkConnectionEventInfo;

    .line 203
    iget v0, v0, Lcom/android/server/wifi/NetworkConnectionEventInfo;->networkId:I

    .line 205
    iget-object v1, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mNetworkIdToLastStartConnectTimeMillisSinceBoot:Landroid/util/LruCache;

    .line 206
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    .line 207
    iget-object v2, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    invoke-virtual {v2}, Lcom/android/server/wifi/DeviceConfigFacade;->isAbnormalConnectionBugreportEnabled()Z

    move-result v2

    if-eqz v2, :cond_74

    if-eqz v1, :cond_74

    .line 209
    iget-object v2, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mClock:Lcom/android/server/wifi/Clock;

    .line 210
    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    sub-long/2addr v2, v4

    .line 211
    iget-object v1, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 212
    invoke-virtual {v1}, Lcom/android/server/wifi/DeviceConfigFacade;->getAbnormalConnectionDurationMs()I

    move-result v1

    int-to-long v4, v1

    cmp-long v1, v2, v4

    if-lez v1, :cond_74

    .line 215
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v6, "Expected connection to take less than "

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " milliseconds. Actually took "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " milliseconds."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 218
    const-string v2, "Triggering bug report for abnormal connection time."

    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiLastResortWatchdog;->logv(Ljava/lang/String;)V

    .line 219
    iget-object v2, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v3, Lcom/android/server/wifi/WifiLastResortWatchdog$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v1}, Lcom/android/server/wifi/WifiLastResortWatchdog$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiLastResortWatchdog;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "WifiLastResortWatchdog#"

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, v3, p1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    .line 226
    :cond_74
    iget-object p0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mNetworkIdToLastStartConnectTimeMillisSinceBoot:Landroid/util/LruCache;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private setWatchdogTriggerEnabled(Z)V
    .registers 4

    .line 666
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_17

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setWatchdogTriggerEnabled: enable = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiLastResortWatchdog"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_17
    if-eqz p1, :cond_1c

    .line 669
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiLastResortWatchdog;->clearAllFailureCounts()V

    .line 671
    :cond_1c
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWatchdogAllowedToTrigger:Z

    return-void
.end method

.method private takeBugReportWithCurrentProbability(Ljava/lang/String;)V
    .registers 6

    .line 433
    iget-wide v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mBugReportProbability:D

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    cmpg-double v0, v0, v2

    if-gtz v0, :cond_b

    return-void

    .line 436
    :cond_b
    iget-object v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/WifiLastResortWatchdog$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/WifiLastResortWatchdog$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/WifiLastResortWatchdog;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private updateFailureCountForNetwork(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 6

    .line 449
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "updateFailureCountForNetwork: ["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiLastResortWatchdog;->logv(Ljava/lang/String;)V

    .line 451
    const-string v0, "any"

    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 452
    invoke-direct {p0, p1, p3}, Lcom/android/server/wifi/WifiLastResortWatchdog;->incrementSsidFailureCount(Ljava/lang/String;I)V

    return-void

    .line 456
    :cond_30
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiLastResortWatchdog;->incrementBssidFailureCount(Ljava/lang/String;Ljava/lang/String;I)V

    .line 457
    iget-object p0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mBssidFailureList:Ljava/util/Set;

    invoke-interface {p0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public clearAllFailureCounts()V
    .registers 3

    .line 640
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_b

    const-string v0, "WifiLastResortWatchdog"

    const-string v1, "clearAllFailureCounts."

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 642
    :cond_b
    iget-object v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mRecentAvailableNetworks:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 643
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;

    .line 644
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;->resetCounts()V

    goto :goto_15

    .line 647
    :cond_2b
    iget-object v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mSsidFailureCount:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_35
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 648
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Pair;

    iget-object v1, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;

    .line 649
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;->resetCounts()V

    goto :goto_35

    .line 651
    :cond_4f
    iget-object p0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mBssidFailureList:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    return-void
.end method

.method public connectedStateTransition(Z)V
    .registers 6

    .line 384
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "connectedStateTransition: isEntering = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiLastResortWatchdog;->logv(Ljava/lang/String;)V

    if-nez p1, :cond_14

    return-void

    .line 389
    :cond_14
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLastResortWatchdog;->getPrimaryWifiInfo()Landroid/net/wifi/WifiInfo;

    move-result-object p1

    .line 390
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWatchdogAllowedToTrigger:Z

    if-nez v0, :cond_50

    iget-boolean v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWatchdogFixedWifi:Z

    if-eqz v0, :cond_50

    .line 391
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiLastResortWatchdog;->getWifiWatchdogFeature()Z

    move-result v0

    if-eqz v0, :cond_50

    .line 392
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLastResortWatchdog;->checkIfAtleastOneNetworkHasEverConnected()Z

    move-result v0

    if-eqz v0, :cond_50

    .line 393
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiLastResortWatchdog;->checkIfConnectedBackToSameSsid(Landroid/net/wifi/WifiInfo;)Z

    move-result v0

    if-eqz v0, :cond_50

    .line 394
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiLastResortWatchdog;->checkIfConnectedBssidHasEverFailed(Landroid/net/wifi/WifiInfo;)Z

    move-result p1

    if-eqz p1, :cond_50

    .line 395
    const-string p1, "Wifi fixed after restart"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiLastResortWatchdog;->takeBugReportWithCurrentProbability(Ljava/lang/String;)V

    .line 398
    iget-object p1, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiMetrics;->incrementNumLastResortWatchdogSuccesses()V

    .line 399
    iget-object p1, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mTimeLastTrigger:J

    sub-long/2addr v0, v2

    .line 400
    iget-object p1, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p1, v0, v1}, Lcom/android/server/wifi/WifiMetrics;->setWatchdogSuccessTimeDurationMs(J)V

    .line 404
    :cond_50
    const-string p1, "connectedStateTransition: setWatchdogTriggerEnabled to true"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiLastResortWatchdog;->localLog(Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 405
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiLastResortWatchdog;->setWatchdogTriggerEnabled(Z)V

    return-void
.end method

.method public deregisterForWifiMonitorEvents(Ljava/lang/String;)V
    .registers 8

    .line 174
    sget-object v0, Lcom/android/server/wifi/WifiLastResortWatchdog;->WIFI_MONITOR_EVENTS:[I

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_12

    aget v3, v0, v2

    .line 175
    iget-object v4, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v5, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mHandler:Landroid/os/Handler;

    invoke-virtual {v4, p1, v3, v5}, Lcom/android/server/wifi/WifiMonitor;->deregisterHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_12
    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 5

    .line 867
    const-string v0, "Dump of WifiLastResortWatchdog"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 868
    const-string v0, "WifiLastResortWatchdog - Log Begin ----"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 869
    iget-object p0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/wifi/x/android/util/LocalLog;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 870
    const-string p0, "WifiLastResortWatchdog - Log End ----"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 764
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method getFailureCount(Ljava/lang/String;I)I
    .registers 4

    .line 717
    iget-object v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mRecentAvailableNetworks:Ljava/util/Map;

    .line 718
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;

    const/4 v0, 0x0

    if-nez p1, :cond_c

    return v0

    .line 722
    :cond_c
    iget-object p1, p1, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;->ssid:Ljava/lang/String;

    .line 723
    iget-object p0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mSsidFailureCount:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/Pair;

    if-nez p0, :cond_2c

    .line 725
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "getFailureCount: Could not find SSID count for "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiLastResortWatchdog"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 728
    :cond_2c
    iget-object p0, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;

    const/4 p1, 0x1

    if-eq p2, p1, :cond_40

    const/4 p1, 0x2

    if-eq p2, p1, :cond_3d

    const/4 p1, 0x3

    if-eq p2, p1, :cond_3a

    return v0

    .line 735
    :cond_3a
    iget p0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;->dhcpFailure:I

    return p0

    .line 733
    :cond_3d
    iget p0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;->authenticationFailure:I

    return p0

    .line 731
    :cond_40
    iget p0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;->associationRejection:I

    return p0
.end method

.method getRecentAvailableNetworks()Ljava/util/Map;
    .registers 1

    .line 658
    iget-object p0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mRecentAvailableNetworks:Ljava/util/Map;

    return-object p0
.end method

.method public getWifiWatchdogFeature()Z
    .registers 3

    .line 755
    iget-object v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWatchdogFeatureEnabled:Ljava/lang/Boolean;

    if-nez v0, :cond_17

    .line 756
    iget-object v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f020090

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWatchdogFeatureEnabled:Ljava/lang/Boolean;

    .line 759
    :cond_17
    iget-object p0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWatchdogFeatureEnabled:Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public isBssidOnlyApOfSsid(Ljava/lang/String;)Z
    .registers 4

    .line 533
    iget-object v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mRecentAvailableNetworks:Ljava/util/Map;

    .line 534
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;

    const/4 v0, 0x0

    if-nez p1, :cond_c

    return v0

    .line 538
    :cond_c
    iget-object p1, p1, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;->ssid:Ljava/lang/String;

    .line 539
    iget-object p0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mSsidFailureCount:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/Pair;

    if-nez p0, :cond_2c

    .line 541
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "isOnlyBssidAvailable: Could not find SSID count for "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiLastResortWatchdog"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 544
    :cond_2c
    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 p1, 0x1

    if-eq p0, p1, :cond_38

    return v0

    :cond_38
    return p1
.end method

.method isOverFailureThreshold(Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x1

    .line 705
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/WifiLastResortWatchdog;->getFailureCount(Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x2

    .line 706
    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/WifiLastResortWatchdog;->getFailureCount(Ljava/lang/String;I)I

    move-result v2

    add-int/2addr v1, v2

    const/4 v2, 0x3

    .line 707
    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/WifiLastResortWatchdog;->getFailureCount(Ljava/lang/String;I)I

    move-result p0

    add-int/2addr v1, p0

    const/4 p0, 0x7

    if-lt v1, p0, :cond_15

    return v0

    :cond_15
    const/4 p0, 0x0

    return p0
.end method

.method public noteConnectionFailureAndTriggerIfNeeded(Ljava/lang/String;Ljava/lang/String;IZ)Z
    .registers 8

    .line 338
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiLastResortWatchdog"

    if-eqz v0, :cond_2a

    .line 339
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "noteConnectionFailureAndTriggerIfNeeded: ["

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 344
    :cond_2a
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiLastResortWatchdog;->updateFailureCountForNetwork(Ljava/lang/String;Ljava/lang/String;I)V

    .line 347
    iget-boolean p2, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWatchdogAllowedToTrigger:Z

    const/4 p3, 0x0

    if-nez p2, :cond_39

    .line 348
    iget-object p2, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p2}, Lcom/android/server/wifi/WifiMetrics;->incrementWatchdogTotalConnectionFailureCountAfterTrigger()V

    .line 349
    iput-boolean p3, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWatchdogFixedWifi:Z

    .line 352
    :cond_39
    invoke-direct {p0, p4}, Lcom/android/server/wifi/WifiLastResortWatchdog;->checkTriggerCondition(Z)Z

    move-result p2

    .line 353
    iget-boolean p4, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mVerboseLoggingEnabled:Z

    if-eqz p4, :cond_52

    .line 354
    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "isRestartNeeded = "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {v1, p4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_52
    if-eqz p2, :cond_95

    .line 357
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiLastResortWatchdog;->getWifiWatchdogFeature()Z

    move-result p4

    if-eqz p4, :cond_88

    .line 359
    const-string p4, "Trigger recovery: setWatchdogTriggerEnabled to false"

    invoke-direct {p0, p4}, Lcom/android/server/wifi/WifiLastResortWatchdog;->localLog(Ljava/lang/String;)V

    .line 360
    invoke-direct {p0, p3}, Lcom/android/server/wifi/WifiLastResortWatchdog;->setWatchdogTriggerEnabled(Z)V

    const/4 p4, 0x1

    .line 361
    iput-boolean p4, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWatchdogFixedWifi:Z

    .line 362
    const-string p4, "Watchdog triggering recovery"

    invoke-direct {p0, p4}, Lcom/android/server/wifi/WifiLastResortWatchdog;->loge(Ljava/lang/String;)V

    .line 363
    iput-object p1, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mSsidLastTrigger:Ljava/lang/String;

    .line 364
    iget-object p1, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mTimeLastTrigger:J

    .line 365
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiLastResortWatchdog;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiLastResortWatchdog;->localLog(Ljava/lang/String;)V

    .line 366
    iget-object p1, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getSelfRecovery()Lcom/android/server/wifi/SelfRecovery;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/android/server/wifi/SelfRecovery;->trigger(I)V

    .line 367
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLastResortWatchdog;->incrementWifiMetricsTriggerCounts()V

    return p2

    .line 370
    :cond_88
    const-string p1, "bugreport notification"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiLastResortWatchdog;->loge(Ljava/lang/String;)V

    .line 371
    invoke-direct {p0, p3}, Lcom/android/server/wifi/WifiLastResortWatchdog;->setWatchdogTriggerEnabled(Z)V

    .line 372
    const-string p1, "Wifi Watchdog bite"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiLastResortWatchdog;->takeBugReportWithCurrentProbability(Ljava/lang/String;)V

    :cond_95
    return p2
.end method

.method public noteStartConnectTime(I)V
    .registers 4

    .line 194
    iget-object v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/WifiLastResortWatchdog$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/WifiLastResortWatchdog$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/WifiLastResortWatchdog;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public registerForWifiMonitorEvents(Ljava/lang/String;)V
    .registers 8

    .line 168
    sget-object v0, Lcom/android/server/wifi/WifiLastResortWatchdog;->WIFI_MONITOR_EVENTS:[I

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_12

    aget v3, v0, v2

    .line 169
    iget-object v4, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v5, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mHandler:Landroid/os/Handler;

    invoke-virtual {v4, p1, v3, v5}, Lcom/android/server/wifi/WifiMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_12
    return-void
.end method

.method setBugReportProbability(D)V
    .registers 3

    .line 769
    iput-wide p1, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mBugReportProbability:D

    return-void
.end method

.method public setWifiWatchdogFeature(Z)V
    .registers 4

    .line 745
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setWifiWatchdogFeature: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiLastResortWatchdog;->logv(Ljava/lang/String;)V

    .line 746
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWatchdogFeatureEnabled:Ljava/lang/Boolean;

    const/4 p1, 0x1

    .line 748
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiLastResortWatchdog;->setWatchdogTriggerEnabled(Z)V

    return-void
.end method

.method public shouldIgnoreBssidUpdate(Ljava/lang/String;)Z
    .registers 3

    .line 511
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWatchdogAllowedToTrigger:Z

    if-eqz v0, :cond_18

    .line 512
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiLastResortWatchdog;->isBssidOnlyApOfSsid(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_18

    .line 513
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLastResortWatchdog;->isSingleSsidRecorded()Z

    move-result p1

    if-eqz p1, :cond_18

    .line 514
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLastResortWatchdog;->checkIfAtleastOneNetworkHasEverConnected()Z

    move-result p0

    if-eqz p0, :cond_18

    const/4 p0, 0x1

    return p0

    :cond_18
    const/4 p0, 0x0

    return p0
.end method

.method public shouldIgnoreSsidUpdate()Z
    .registers 2

    .line 522
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWatchdogAllowedToTrigger:Z

    if-eqz v0, :cond_12

    .line 523
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLastResortWatchdog;->isSingleSsidRecorded()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 524
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLastResortWatchdog;->checkIfAtleastOneNetworkHasEverConnected()Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 7

    .line 679
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mWatchdogFeatureEnabled: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 680
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiLastResortWatchdog;->getWifiWatchdogFeature()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 681
    const-string v1, "\nmWatchdogAllowedToTrigger: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWatchdogAllowedToTrigger:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 682
    const-string v1, "\nmRecentAvailableNetworks: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mRecentAvailableNetworks:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 684
    iget-object v1, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mRecentAvailableNetworks:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_30
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v3, ": "

    if-eqz v2, :cond_67

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 685
    const-string v4, "\n "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", Age: "

    .line 686
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;

    iget v2, v2, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;->age:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_30

    .line 688
    :cond_67
    const-string v1, "\nmSsidFailureCount:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 690
    iget-object p0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mSsidFailureCount:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_76
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 691
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Pair;

    iget-object v2, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;

    .line 692
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/util/Pair;

    iget-object v4, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    .line 693
    const-string v5, "\n"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 694
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_76

    .line 696
    :cond_b7
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public updateAvailableNetworks(Ljava/util/List;)V
    .registers 13

    .line 244
    const-string v0, "WifiLastResortWatchdog"

    const/4 v1, 0x1

    if-eqz p1, :cond_ea

    .line 245
    iget-boolean v2, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_1e

    .line 246
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "updateAvailableNetworks: size = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 248
    :cond_1e
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_22
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_ea

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Pair;

    .line 249
    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Lcom/android/server/wifi/ScanDetail;

    .line 250
    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Landroid/net/wifi/WifiConfiguration;

    .line 251
    invoke-virtual {v3}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v4

    if-nez v4, :cond_3d

    goto :goto_22

    .line 253
    :cond_3d
    iget-object v4, v4, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    .line 254
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\""

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Lcom/android/server/wifi/ScanDetail;->getSSID()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 255
    iget-boolean v6, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mVerboseLoggingEnabled:Z

    if-eqz v6, :cond_75

    .line 256
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, " "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ": "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/android/server/wifi/ScanDetail;->getSSID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    :cond_75
    iget-object v3, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mRecentAvailableNetworks:Ljava/util/Map;

    .line 260
    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;

    if-nez v3, :cond_dc

    .line 263
    new-instance v3, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;

    invoke-direct {v3, v2}, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    .line 264
    iput-object v5, v3, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;->ssid:Ljava/lang/String;

    .line 267
    iget-object v6, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mSsidFailureCount:Ljava/util/Map;

    .line 268
    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/util/Pair;

    if-nez v6, :cond_c2

    .line 271
    new-instance v6, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;

    invoke-direct {v6, v2}, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    .line 272
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 271
    invoke-static {v6, v7}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v6

    .line 275
    iget-boolean v7, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mWatchdogAllowedToTrigger:Z

    if-nez v7, :cond_d7

    iget-wide v7, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mTimeLastTrigger:J

    const-wide/16 v9, 0x0

    cmp-long v7, v7, v9

    if-eqz v7, :cond_b9

    iget-object v7, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mClock:Lcom/android/server/wifi/Clock;

    .line 276
    invoke-virtual {v7}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v7

    iget-wide v9, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mTimeLastTrigger:J

    sub-long/2addr v7, v9

    const-wide/32 v9, 0x6ddd00

    cmp-long v7, v7, v9

    if-ltz v7, :cond_d7

    .line 278
    :cond_b9
    const-string v7, "updateAvailableNetworks: setWatchdogTriggerEnabled to true"

    invoke-direct {p0, v7}, Lcom/android/server/wifi/WifiLastResortWatchdog;->localLog(Ljava/lang/String;)V

    .line 279
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiLastResortWatchdog;->setWatchdogTriggerEnabled(Z)V

    goto :goto_d7

    .line 282
    :cond_c2
    iget-object v7, v6, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Integer;

    .line 284
    iget-object v6, v6, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v6, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;

    .line 285
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    add-int/2addr v7, v1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 284
    invoke-static {v6, v7}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v6

    .line 287
    :cond_d7
    :goto_d7
    iget-object v7, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mSsidFailureCount:Ljava/util/Map;

    invoke-interface {v7, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_dc
    if-eqz v2, :cond_e0

    .line 291
    iput-object v2, v3, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;->config:Landroid/net/wifi/WifiConfiguration;

    :cond_e0
    const/4 v2, -0x1

    .line 294
    iput v2, v3, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;->age:I

    .line 295
    iget-object v2, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mRecentAvailableNetworks:Ljava/util/Map;

    invoke-interface {v2, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_22

    .line 300
    :cond_ea
    iget-object p1, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mRecentAvailableNetworks:Ljava/util/Map;

    .line 301
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 302
    :goto_f4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_162

    .line 303
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 304
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;

    iget v3, v3, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;->age:I

    const/16 v4, 0x9

    if-ge v3, v4, :cond_118

    .line 305
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;

    iget v3, v2, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;->age:I

    add-int/2addr v3, v1

    iput v3, v2, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;->age:I

    goto :goto_f4

    .line 308
    :cond_118
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;

    iget-object v2, v2, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;->ssid:Ljava/lang/String;

    .line 309
    iget-object v3, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mSsidFailureCount:Ljava/util/Map;

    .line 310
    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/Pair;

    if-eqz v3, :cond_14d

    .line 312
    iget-object v4, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    sub-int/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    if-lez v4, :cond_147

    .line 314
    iget-object v3, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Lcom/android/server/wifi/WifiLastResortWatchdog$AvailableNetworkFailureCount;

    invoke-static {v3, v5}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v3

    .line 315
    iget-object v4, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mSsidFailureCount:Ljava/util/Map;

    invoke-interface {v4, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_15e

    .line 317
    :cond_147
    iget-object v3, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mSsidFailureCount:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_15e

    .line 320
    :cond_14d
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "updateAvailableNetworks: SSID to AP count mismatch for "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 322
    :goto_15e
    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    goto :goto_f4

    .line 325
    :cond_162
    iget-boolean p1, p0, Lcom/android/server/wifi/WifiLastResortWatchdog;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_16d

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiLastResortWatchdog;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_16d
    return-void
.end method
