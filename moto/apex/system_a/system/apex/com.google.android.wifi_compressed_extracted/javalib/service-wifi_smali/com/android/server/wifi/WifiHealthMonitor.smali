.class public Lcom/android/server/wifi/WifiHealthMonitor;
.super Ljava/lang/Object;
.source "WifiHealthMonitor.java"


# static fields
.field public static final FAILURE_REASON_NAME:[Ljava/lang/String;


# instance fields
.field private final mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

.field private final mAlarmManager:Landroid/app/AlarmManager;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mContext:Landroid/content/Context;

.field private final mDailyDetectionListener:Landroid/app/AlarmManager$OnAlarmListener;

.field private final mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

.field private mDeviceMobilityState:I

.field private mFailureStatsDecrease:Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;

.field private mFailureStatsHigh:Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;

.field private mFailureStatsIncrease:Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;

.field private mFirstScanStats:Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;

.field private final mHandler:Lcom/android/server/wifi/RunnerHandler;

.field private mHasNewDataForWifiMetrics:Z

.field private mMemoryStore:Lcom/android/server/wifi/WifiScoreCard$MemoryStore;

.field private mNumNetworkSufficientRecentPrevStats:I

.field private mNumNetworkSufficientRecentStatsOnly:I

.field private final mPostBootDetectionListener:Landroid/app/AlarmManager$OnAlarmListener;

.field private mScanner:Lcom/android/server/wifi/scanner/WifiScannerInternal;

.field private mVerboseLoggingEnabled:Z

.field private final mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

.field private mWifiEnabled:Z

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;

.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;

.field private final mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

.field private mWifiSystemInfoStats:Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;

.field private final mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;


# direct methods
.method public static synthetic $r8$lambda$fL2T-kkRJbNx69DiaidrDQPqrPU(Lcom/android/server/wifi/WifiHealthMonitor;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiHealthMonitor;->lambda$new$0()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/WifiHealthMonitor;)Lcom/android/server/wifi/ActiveModeWarden;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMemoryStore(Lcom/android/server/wifi/WifiHealthMonitor;)Lcom/android/server/wifi/WifiScoreCard$MemoryStore;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mMemoryStore:Lcom/android/server/wifi/WifiScoreCard$MemoryStore;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiEnabled(Lcom/android/server/wifi/WifiHealthMonitor;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiScoreCard(Lcom/android/server/wifi/WifiHealthMonitor;)Lcom/android/server/wifi/WifiScoreCard;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mdailyDetectionHandler(Lcom/android/server/wifi/WifiHealthMonitor;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiHealthMonitor;->dailyDetectionHandler()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleScanResults(Lcom/android/server/wifi/WifiHealthMonitor;Ljava/util/List;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiHealthMonitor;->handleScanResults(Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlogd(Lcom/android/server/wifi/WifiHealthMonitor;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiHealthMonitor;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpostBootDetectionHandler(Lcom/android/server/wifi/WifiHealthMonitor;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiHealthMonitor;->postBootDetectionHandler()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetWifiEnabled(Lcom/android/server/wifi/WifiHealthMonitor;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiHealthMonitor;->setWifiEnabled(Z)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 7

    .line 622
    const-string v5, "short connection"

    const-string v6, "connection failure disconnection"

    const-string v0, "association rejection failure"

    const-string v1, "association timeout failure"

    const-string v2, "authentication failure"

    const-string v3, "connection failure"

    const-string v4, "disconnection"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/WifiHealthMonitor;->FAILURE_REASON_NAME:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/WifiScoreCard;Lcom/android/server/wifi/RunnerHandler;Lcom/android/server/wifi/WifiNative;Ljava/lang/String;Lcom/android/server/wifi/DeviceConfigFacade;Lcom/android/server/wifi/ActiveModeWarden;)V
    .registers 13

    .line 155
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 72
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mVerboseLoggingEnabled:Z

    .line 119
    new-instance v1, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;-><init>(Lcom/android/server/wifi/WifiHealthMonitor;)V

    iput-object v1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mFirstScanStats:Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;

    .line 121
    new-instance v1, Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mFailureStatsIncrease:Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;

    .line 123
    new-instance v1, Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mFailureStatsDecrease:Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;

    .line 125
    new-instance v1, Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mFailureStatsHigh:Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;

    .line 126
    iput v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mNumNetworkSufficientRecentStatsOnly:I

    .line 127
    iput v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mNumNetworkSufficientRecentPrevStats:I

    .line 128
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mHasNewDataForWifiMetrics:Z

    .line 129
    iput v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mDeviceMobilityState:I

    .line 182
    new-instance v0, Lcom/android/server/wifi/WifiHealthMonitor$1;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/WifiHealthMonitor$1;-><init>(Lcom/android/server/wifi/WifiHealthMonitor;)V

    iput-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mDailyDetectionListener:Landroid/app/AlarmManager$OnAlarmListener;

    .line 189
    new-instance v0, Lcom/android/server/wifi/WifiHealthMonitor$2;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/WifiHealthMonitor$2;-><init>(Lcom/android/server/wifi/WifiHealthMonitor;)V

    iput-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mPostBootDetectionListener:Landroid/app/AlarmManager$OnAlarmListener;

    .line 156
    iput-object p1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mContext:Landroid/content/Context;

    .line 157
    iput-object p2, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 158
    iput-object p3, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mClock:Lcom/android/server/wifi/Clock;

    .line 159
    iput-object p4, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 160
    iput-object p5, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    .line 161
    const-string p2, "alarm"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/AlarmManager;

    iput-object p1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mAlarmManager:Landroid/app/AlarmManager;

    .line 162
    iput-object p6, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mHandler:Lcom/android/server/wifi/RunnerHandler;

    .line 163
    new-instance p1, Lcom/android/server/wifi/WifiThreadRunner;

    invoke-direct {p1, p6}, Lcom/android/server/wifi/WifiThreadRunner;-><init>(Landroid/os/Handler;)V

    iput-object p1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    .line 164
    iput-object p7, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 165
    iput-object p9, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 166
    iput-object p10, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    .line 167
    new-instance p1, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;

    invoke-direct {p1, p0, p8}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;-><init>(Lcom/android/server/wifi/WifiHealthMonitor;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiSystemInfoStats:Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;

    .line 168
    new-instance p1, Lcom/android/server/wifi/WifiHealthMonitor$ModeChangeCallback;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/android/server/wifi/WifiHealthMonitor$ModeChangeCallback;-><init>(Lcom/android/server/wifi/WifiHealthMonitor;Lcom/android/server/wifi/WifiHealthMonitor-IA;)V

    invoke-virtual {p10, p1}, Lcom/android/server/wifi/ActiveModeWarden;->registerModeChangeCallback(Lcom/android/server/wifi/ActiveModeWarden$ModeChangeCallback;)V

    .line 169
    new-instance p1, Lcom/android/server/wifi/WifiHealthMonitor$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/WifiHealthMonitor$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiHealthMonitor;)V

    invoke-virtual {p6, p1}, Lcom/android/server/wifi/RunnerHandler;->postToFront(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private declared-synchronized dailyDetectionHandler()V
    .registers 8

    monitor-enter p0

    .line 383
    :try_start_1
    const-string v0, "Run daily detection"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiHealthMonitor;->logd(Ljava/lang/String;)V

    .line 385
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mFailureStatsDecrease:Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;->clear()V

    .line 386
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mFailureStatsIncrease:Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;->clear()V

    .line 387
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mFailureStatsHigh:Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;->clear()V

    const/4 v0, 0x0

    .line 388
    iput v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mNumNetworkSufficientRecentStatsOnly:I

    .line 389
    iput v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mNumNetworkSufficientRecentPrevStats:I

    const/4 v1, 0x1

    .line 390
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mHasNewDataForWifiMetrics:Z

    const-wide/32 v2, 0x5265c00

    .line 393
    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/WifiHealthMonitor;->scheduleDailyDetectionAlarm(J)V

    .line 394
    iget-object v2, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v2}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetworks()Ljava/util/List;

    move-result-object v2

    .line 395
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_9a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/WifiConfiguration;

    .line 396
    invoke-direct {p0, v3}, Lcom/android/server/wifi/WifiHealthMonitor;->isInvalidConfiguredNetwork(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v4

    if-eqz v4, :cond_40

    goto :goto_2d

    .line 399
    :cond_40
    iget-object v4, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    iget-object v3, v3, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v4, v3}, Lcom/android/server/wifi/WifiScoreCard;->lookupNetwork(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$PerNetwork;

    move-result-object v3

    .line 401
    iget-object v4, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mFailureStatsDecrease:Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;

    iget-object v5, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mFailureStatsIncrease:Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;

    iget-object v6, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mFailureStatsHigh:Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;

    invoke-virtual {v3, v4, v5, v6}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->dailyDetection(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;)I

    move-result v4

    if-ne v4, v1, :cond_5d

    .line 404
    iget v5, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mNumNetworkSufficientRecentStatsOnly:I

    add-int/2addr v5, v1

    iput v5, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mNumNetworkSufficientRecentStatsOnly:I

    goto :goto_5d

    :catchall_5a
    move-exception v0

    goto/16 :goto_e7

    :cond_5d
    :goto_5d
    const/4 v5, 0x2

    if-ne v4, v5, :cond_65

    .line 407
    iget v4, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mNumNetworkSufficientRecentPrevStats:I

    add-int/2addr v4, v1

    iput v4, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mNumNetworkSufficientRecentPrevStats:I

    .line 410
    :cond_65
    invoke-virtual {v3}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->getRecentStats()Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    move-result-object v4

    invoke-virtual {v4, v5}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getCount(I)I

    move-result v4

    add-int/2addr v0, v4

    .line 413
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "before daily update: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/android/server/wifi/WifiHealthMonitor;->logd(Ljava/lang/String;)V

    .line 415
    invoke-virtual {v3}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->updateAfterDailyDetection()V

    .line 416
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "after daily update: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/server/wifi/WifiHealthMonitor;->logd(Ljava/lang/String;)V

    goto :goto_2d

    .line 418
    :cond_9a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "total connection duration: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiHealthMonitor;->logd(Ljava/lang/String;)V

    .line 419
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "#networks w/ sufficient recent stats: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mNumNetworkSufficientRecentStatsOnly:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiHealthMonitor;->logd(Ljava/lang/String;)V

    .line 420
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "#networks w/ sufficient recent and prev stats: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mNumNetworkSufficientRecentPrevStats:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiHealthMonitor;->logd(Ljava/lang/String;)V

    .line 423
    invoke-direct {p0}, Lcom/android/server/wifi/WifiHealthMonitor;->writeToWifiStatsLog()V

    .line 424
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiHealthMonitor;->doWrites()V

    .line 425
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiScoreCard;->doWrites()I
    :try_end_e5
    .catchall {:try_start_1 .. :try_end_e5} :catchall_5a

    .line 426
    monitor-exit p0

    return-void

    :goto_e7
    :try_start_e7
    monitor-exit p0
    :try_end_e8
    .catchall {:try_start_e7 .. :try_end_e8} :catchall_5a

    throw v0
.end method

.method private extractCurrentSoftwareBuildInfo()Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;
    .registers 10

    .line 587
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiEnabled:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    .line 590
    :cond_6
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiHealthMonitor;->getWifiStackVersion()J

    move-result-wide v5

    .line 591
    sget-object v0, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiHealthMonitor;->replaceNullByEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 592
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    if-nez v0, :cond_15

    return-object v1

    .line 595
    :cond_15
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNative;->getDriverVersion()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiHealthMonitor;->replaceNullByEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 596
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNative;->getFirmwareVersion()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiHealthMonitor;->replaceNullByEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 597
    new-instance v2, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;

    move-object v3, p0

    invoke-direct/range {v2 .. v8}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;-><init>(Lcom/android/server/wifi/WifiHealthMonitor;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;)V

    return-object v2
.end method

.method private failureStatsToProto(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;
    .registers 3

    .line 495
    new-instance p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;

    invoke-direct {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;-><init>()V

    const/4 v0, 0x0

    .line 496
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;->getCount(I)I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;->cntAssocRejection:I

    const/4 v0, 0x1

    .line 497
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;->getCount(I)I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;->cntAssocTimeout:I

    const/4 v0, 0x2

    .line 498
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;->getCount(I)I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;->cntAuthFailure:I

    const/4 v0, 0x3

    .line 499
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;->getCount(I)I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;->cntConnectionFailure:I

    const/4 v0, 0x6

    .line 501
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;->getCount(I)I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;->cntDisconnectionNonlocalConnecting:I

    const/4 v0, 0x4

    .line 503
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;->getCount(I)I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;->cntDisconnectionNonlocal:I

    const/4 v0, 0x5

    .line 505
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;->getCount(I)I

    move-result p1

    iput p1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;->cntShortConnectionNonlocal:I

    return-object p0
.end method

.method private handleScanResults(Ljava/util/List;)V
    .registers 7

    .line 283
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiSystemInfoStats:Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->getCurrScanStats()Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;

    move-result-object v0

    .line 284
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->clear()V

    .line 285
    iget-object v1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->setLastScanTimeMs(J)V

    .line 286
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_16
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_34

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/ScanDetail;

    .line 287
    invoke-virtual {v1}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v1

    .line 288
    invoke-virtual {v1}, Landroid/net/wifi/ScanResult;->is24GHz()Z

    move-result v1

    if-eqz v1, :cond_30

    .line 289
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->incrementNumBssidLastScan2g()V

    goto :goto_16

    .line 291
    :cond_30
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->incrementNumBssidLastScanAbove2g()V

    goto :goto_16

    .line 294
    :cond_34
    iget-object p1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mFirstScanStats:Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->getLastScanTimeMs()J

    move-result-wide v1

    const-wide/16 v3, -0x1

    cmp-long p1, v1, v3

    if-nez p1, :cond_45

    .line 295
    iget-object p1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mFirstScanStats:Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->copy(Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;)V

    .line 297
    :cond_45
    iget-object p1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiSystemInfoStats:Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->setChanged(Z)V

    .line 298
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, " 2G scanResult count: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->getNumBssidLastScan2g()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", Above2g scanResult count: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 299
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->getNumBssidLastScanAbove2g()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 298
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiHealthMonitor;->logd(Ljava/lang/String;)V

    return-void
.end method

.method private isInvalidConfiguredNetwork(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 3

    if-eqz p1, :cond_13

    .line 510
    const-string p0, "<unknown ssid>"

    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_13

    iget-object p0, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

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

.method private synthetic lambda$new$0()V
    .registers 4

    .line 169
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    new-instance v1, Lcom/android/server/wifi/WifiHealthMonitor$OnNetworkUpdateListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/android/server/wifi/WifiHealthMonitor$OnNetworkUpdateListener;-><init>(Lcom/android/server/wifi/WifiHealthMonitor;Lcom/android/server/wifi/WifiHealthMonitor-IA;)V

    .line 170
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiConfigManager;->addOnNetworkUpdateListener(Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;)V

    return-void
.end method

.method private logd(Ljava/lang/String;)V
    .registers 3

    .line 1030
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_a

    .line 1031
    const-string p0, "WifiHealthMonitor"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_a
    return-void
.end method

.method private postBootDetectionHandler()V
    .registers 3

    .line 515
    const-string v0, "Run post-boot detection"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiHealthMonitor;->logd(Ljava/lang/String;)V

    .line 516
    invoke-direct {p0}, Lcom/android/server/wifi/WifiHealthMonitor;->postBootSwBuildCheck()V

    .line 517
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiSystemInfoStats:Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;

    iget-object v1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mFirstScanStats:Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->postBootAbnormalScanDetection(Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;)V

    .line 518
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " postBootAbnormalScanDetection: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiSystemInfoStats:Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->getScanFailure()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiHealthMonitor;->logd(Ljava/lang/String;)V

    .line 521
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiHealthMonitor;->doWrites()V

    return-void
.end method

.method private postBootSwBuildCheck()V
    .registers 3

    .line 525
    invoke-direct {p0}, Lcom/android/server/wifi/WifiHealthMonitor;->extractCurrentSoftwareBuildInfo()Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 527
    :cond_7
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiHealthMonitor;->logd(Ljava/lang/String;)V

    .line 529
    iget-object v1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiSystemInfoStats:Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;

    invoke-static {v1}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->-$$Nest$mfinishPendingRead(Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;)V

    .line 530
    iget-object v1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiSystemInfoStats:Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->getCurrSoftwareBuildInfo()Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;

    move-result-object v1

    if-nez v1, :cond_26

    .line 531
    const-string v1, "Miss current software build info from memory"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiHealthMonitor;->logd(Ljava/lang/String;)V

    .line 532
    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiSystemInfoStats:Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->setCurrSoftwareBuildInfo(Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;)V

    return-void

    .line 535
    :cond_26
    iget-object v1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiSystemInfoStats:Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->detectSwBuildChange(Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;)Z

    move-result v1

    if-eqz v1, :cond_3c

    .line 536
    const-string v1, "Detect SW build change"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiHealthMonitor;->logd(Ljava/lang/String;)V

    .line 537
    invoke-direct {p0}, Lcom/android/server/wifi/WifiHealthMonitor;->updateAllNetworkAfterSwBuildChange()V

    .line 538
    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiSystemInfoStats:Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->updateBuildInfoAfterSwBuildChange(Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;)V

    return-void

    .line 540
    :cond_3c
    const-string v0, "Detect no SW build change"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiHealthMonitor;->logd(Ljava/lang/String;)V

    return-void
.end method

.method private replaceNullByEmptyString(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    if-nez p1, :cond_5

    .line 602
    const-string p0, ""

    return-object p0

    :cond_5
    return-object p1
.end method

.method private requestReadAllNetworks()V
    .registers 5

    .line 548
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetworks()Ljava/util/List;

    move-result-object v0

    .line 549
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiConfiguration;

    .line 550
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiHealthMonitor;->isInvalidConfiguredNetwork(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v2

    if-eqz v2, :cond_1d

    goto :goto_a

    .line 553
    :cond_1d
    iget-object v2, v1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiHealthMonitor;->logd(Ljava/lang/String;)V

    .line 554
    iget-object v2, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    iget-object v3, v1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/WifiScoreCard;->fetchByNetwork(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$PerNetwork;

    move-result-object v2

    .line 560
    iget-object v3, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    if-nez v2, :cond_34

    .line 557
    iget-object v1, v1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v3, v1}, Lcom/android/server/wifi/WifiScoreCard;->lookupNetwork(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$PerNetwork;

    goto :goto_a

    .line 560
    :cond_34
    invoke-virtual {v3, v2}, Lcom/android/server/wifi/WifiScoreCard;->requestReadNetwork(Lcom/android/server/wifi/WifiScoreCard$PerNetwork;)V

    goto :goto_a

    :cond_38
    return-void
.end method

.method private requestReadForPostBootDetection()V
    .registers 2

    .line 260
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiSystemInfoStats:Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->readFromMemory()V

    .line 263
    invoke-direct {p0}, Lcom/android/server/wifi/WifiHealthMonitor;->requestReadAllNetworks()V

    return-void
.end method

.method private retrieveWifiScanner()V
    .registers 5

    .line 271
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mScanner:Lcom/android/server/wifi/scanner/WifiScannerInternal;

    if-eqz v0, :cond_5

    goto :goto_11

    .line 272
    :cond_5
    const-class v0, Lcom/android/server/wifi/scanner/WifiScannerInternal;

    invoke-static {v0}, Lcom/android/server/wifi/WifiLocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/scanner/WifiScannerInternal;

    iput-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mScanner:Lcom/android/server/wifi/scanner/WifiScannerInternal;

    if-nez v0, :cond_12

    :goto_11
    return-void

    .line 275
    :cond_12
    new-instance v1, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;

    new-instance v2, Lcom/android/server/wifi/WifiHealthMonitor$ScanListener;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/android/server/wifi/WifiHealthMonitor$ScanListener;-><init>(Lcom/android/server/wifi/WifiHealthMonitor;Lcom/android/server/wifi/WifiHealthMonitor-IA;)V

    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    invoke-direct {v1, v2, p0}, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;-><init>(Landroid/net/wifi/WifiScanner$ScanListener;Lcom/android/server/wifi/WifiThreadRunner;)V

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/scanner/WifiScannerInternal;->registerScanListener(Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;)V

    return-void
.end method

.method private scheduleDailyDetectionAlarm(J)V
    .registers 10

    .line 317
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object v1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mClock:Lcom/android/server/wifi/Clock;

    .line 318
    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    add-long v2, v1, p1

    iget-object v5, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mDailyDetectionListener:Landroid/app/AlarmManager$OnAlarmListener;

    iget-object v6, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mHandler:Lcom/android/server/wifi/RunnerHandler;

    const/4 v1, 0x3

    .line 317
    const-string v4, "WifiHealthMonitor Schedule Daily Detection Timer"

    invoke-virtual/range {v0 .. v6}, Landroid/app/AlarmManager;->set(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V

    return-void
.end method

.method private setFirstHealthDetectionAlarm()V
    .registers 6

    .line 303
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v0

    .line 304
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    .line 305
    invoke-virtual {v2, v0, v1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/16 v3, 0xb

    const/16 v4, 0x17

    .line 306
    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->set(II)V

    const/16 v3, 0xc

    const/4 v4, 0x0

    .line 307
    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->set(II)V

    .line 308
    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    const-wide/32 v0, 0x186a0

    cmp-long v0, v2, v0

    if-gez v0, :cond_2a

    const-wide/32 v0, 0x5265c00

    add-long/2addr v2, v0

    .line 313
    :cond_2a
    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/WifiHealthMonitor;->scheduleDailyDetectionAlarm(J)V

    return-void
.end method

.method private setPostBootDetectionAlarm()V
    .registers 8

    .line 324
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object v1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mClock:Lcom/android/server/wifi/Clock;

    .line 325
    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x61a8

    add-long v2, v1, v3

    iget-object v5, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mPostBootDetectionListener:Landroid/app/AlarmManager$OnAlarmListener;

    iget-object v6, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mHandler:Lcom/android/server/wifi/RunnerHandler;

    const/4 v1, 0x3

    .line 324
    const-string v4, "WifiHealthMonitor Schedule Post-Boot Detection Timer"

    invoke-virtual/range {v0 .. v6}, Landroid/app/AlarmManager;->set(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V

    return-void
.end method

.method private setWifiEnabled(Z)V
    .registers 4

    .line 218
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiEnabled:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 219
    :cond_5
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiEnabled:Z

    if-eqz p1, :cond_c

    .line 220
    const-string v0, "enabled"

    goto :goto_e

    :cond_c
    const-string v0, "disabled"

    :goto_e
    const-string v1, "Set WiFi "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiHealthMonitor;->logd(Ljava/lang/String;)V

    if-eqz p1, :cond_1d

    .line 222
    invoke-direct {p0}, Lcom/android/server/wifi/WifiHealthMonitor;->retrieveWifiScanner()V

    return-void

    .line 224
    :cond_1d
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiHealthMonitor;->doWrites()V

    return-void
.end method

.method private updateAllNetworkAfterSwBuildChange()V
    .registers 5

    .line 569
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetworks()Ljava/util/List;

    move-result-object v0

    .line 570
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_50

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiConfiguration;

    .line 571
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiHealthMonitor;->isInvalidConfiguredNetwork(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v2

    if-eqz v2, :cond_1d

    goto :goto_a

    .line 574
    :cond_1d
    iget-object v2, v1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiHealthMonitor;->logd(Ljava/lang/String;)V

    .line 575
    iget-object v2, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    iget-object v1, v1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v2, v1}, Lcom/android/server/wifi/WifiScoreCard;->lookupNetwork(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$PerNetwork;

    move-result-object v1

    .line 577
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "before SW build update: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiHealthMonitor;->logd(Ljava/lang/String;)V

    .line 578
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->updateAfterSwBuildChange()V

    .line 579
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "after SW build update: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiHealthMonitor;->logd(Ljava/lang/String;)V

    goto :goto_a

    :cond_50
    return-void
.end method

.method private writeToWifiStatsLog()V
    .registers 3

    .line 429
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mFailureStatsIncrease:Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/WifiHealthMonitor;->writeToWifiStatsLogPerStats(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;I)V

    .line 431
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mFailureStatsDecrease:Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;

    const/4 v1, 0x2

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/WifiHealthMonitor;->writeToWifiStatsLogPerStats(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;I)V

    .line 433
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mFailureStatsHigh:Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;

    const/4 v1, 0x3

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/WifiHealthMonitor;->writeToWifiStatsLogPerStats(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;I)V

    return-void
.end method

.method private writeToWifiStatsLogPerStats(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;I)V
    .registers 7

    const/4 p0, 0x0

    .line 438
    invoke-virtual {p1, p0}, Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;->getCount(I)I

    move-result p0

    const/4 v0, 0x2

    const/16 v1, 0xfc

    if-lez p0, :cond_d

    .line 440
    invoke-static {v1, p2, v0, p0}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(IIII)V

    :cond_d
    const/4 p0, 0x1

    .line 444
    invoke-virtual {p1, p0}, Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;->getCount(I)I

    move-result v2

    const/4 v3, 0x3

    if-lez v2, :cond_18

    .line 446
    invoke-static {v1, p2, v3, v2}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(IIII)V

    .line 450
    :cond_18
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;->getCount(I)I

    move-result v0

    const/4 v2, 0x4

    if-lez v0, :cond_22

    .line 452
    invoke-static {v1, p2, v2, v0}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(IIII)V

    .line 456
    :cond_22
    invoke-virtual {p1, v3}, Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;->getCount(I)I

    move-result v0

    if-lez v0, :cond_2b

    .line 458
    invoke-static {v1, p2, p0, v0}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(IIII)V

    .line 462
    :cond_2b
    invoke-virtual {p1, v2}, Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;->getCount(I)I

    move-result p0

    const/4 v0, 0x5

    if-lez p0, :cond_35

    .line 464
    invoke-static {v1, p2, v0, p0}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(IIII)V

    .line 468
    :cond_35
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;->getCount(I)I

    move-result p0

    if-lez p0, :cond_3f

    const/4 p1, 0x6

    .line 470
    invoke-static {v1, p2, p1, p0}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(IIII)V

    :cond_3f
    return-void
.end method


# virtual methods
.method public declared-synchronized buildProto()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorMetrics;
    .registers 3

    monitor-enter p0

    .line 482
    :try_start_1
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mHasNewDataForWifiMetrics:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_32

    if-nez v0, :cond_8

    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    .line 483
    :cond_8
    :try_start_8
    new-instance v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorMetrics;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorMetrics;-><init>()V

    .line 484
    iget-object v1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mFailureStatsIncrease:Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;

    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiHealthMonitor;->failureStatsToProto(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorMetrics;->failureStatsIncrease:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;

    .line 485
    iget-object v1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mFailureStatsDecrease:Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;

    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiHealthMonitor;->failureStatsToProto(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorMetrics;->failureStatsDecrease:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;

    .line 486
    iget-object v1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mFailureStatsHigh:Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;

    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiHealthMonitor;->failureStatsToProto(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorMetrics;->failureStatsHigh:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;

    .line 488
    iget v1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mNumNetworkSufficientRecentStatsOnly:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorMetrics;->numNetworkSufficientRecentStatsOnly:I

    .line 489
    iget v1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mNumNetworkSufficientRecentPrevStats:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorMetrics;->numNetworkSufficientRecentPrevStats:I

    const/4 v1, 0x0

    .line 490
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mHasNewDataForWifiMetrics:Z
    :try_end_30
    .catchall {:try_start_8 .. :try_end_30} :catchall_32

    .line 491
    monitor-exit p0

    return-object v0

    :catchall_32
    move-exception v0

    :try_start_33
    monitor-exit p0
    :try_end_34
    .catchall {:try_start_33 .. :try_end_34} :catchall_32

    throw v0
.end method

.method public clear()V
    .registers 1

    .line 610
    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiSystemInfoStats:Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->clearAll()V

    return-void
.end method

.method public doWrites()V
    .registers 1

    .line 233
    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiSystemInfoStats:Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->writeToMemory()V

    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 8

    .line 334
    const-string p1, "Dump of WifiHealthMonitor"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 335
    const-string p1, "WifiHealthMonitor - Log Begin ----"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 336
    const-string p1, "System Info Stats"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 337
    iget-object p1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiSystemInfoStats:Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 338
    const-string p1, "configured network connection stats"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 339
    iget-object p1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetworks()Ljava/util/List;

    move-result-object p1

    .line 340
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_23
    :goto_23
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_74

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/net/wifi/WifiConfiguration;

    .line 341
    invoke-direct {p0, p3}, Lcom/android/server/wifi/WifiHealthMonitor;->isInvalidConfiguredNetwork(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v0

    if-eqz v0, :cond_36

    goto :goto_23

    .line 342
    :cond_36
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v0

    iget-wide v2, p3, Landroid/net/wifi/WifiConfiguration;->lastConnected:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0xa4cb800

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-gez v0, :cond_49

    const/4 v0, 0x1

    goto :goto_4a

    :cond_49
    move v0, v1

    .line 344
    :goto_4a
    iget-object v2, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    iget-object v3, p3, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/WifiScoreCard;->lookupNetwork(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$PerNetwork;

    move-result-object v2

    .line 346
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->getStatsCurrBuild()Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getCount(I)I

    move-result v3

    if-gtz v3, :cond_68

    .line 347
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->getRecentStats()Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getCount(I)I

    move-result v1

    if-gtz v1, :cond_68

    if-eqz v0, :cond_23

    .line 349
    :cond_68
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    iget-object p3, p3, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v0, p3}, Lcom/android/server/wifi/WifiScoreCard;->lookupNetwork(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$PerNetwork;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    goto :goto_23

    .line 352
    :cond_74
    const-string p1, "networks with failure increase: "

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 353
    iget-object p1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mFailureStatsIncrease:Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 354
    const-string p1, "networks with failure drop: "

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 355
    iget-object p1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mFailureStatsDecrease:Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 356
    const-string p1, "networks with high failure without previous stats: "

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 357
    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mFailureStatsHigh:Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 358
    const-string p0, "WifiHealthMonitor - Log End ----"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 179
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public getScanRssiValidTimeMs()I
    .registers 3

    .line 251
    iget v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mDeviceMobilityState:I

    .line 253
    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    const/4 v1, 0x3

    if-ne v0, v1, :cond_c

    .line 252
    invoke-virtual {p0}, Lcom/android/server/wifi/DeviceConfigFacade;->getStationaryScanRssiValidTimeMs()I

    move-result p0

    return p0

    .line 253
    :cond_c
    invoke-virtual {p0}, Lcom/android/server/wifi/DeviceConfigFacade;->getNonstationaryScanRssiValidTimeMs()I

    move-result p0

    return p0
.end method

.method public getWifiStackVersion()J
    .registers 5

    .line 366
    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-wide/16 v0, 0x0

    .line 369
    :try_start_8
    const-string v2, "com.android.wifi"

    const/4 v3, 0x1

    invoke-virtual {p0, v2, v3}, Landroid/content/pm/PackageManager;->getModuleInfo(Ljava/lang/String;I)Landroid/content/pm/ModuleInfo;

    move-result-object v2

    .line 371
    invoke-virtual {v2}, Landroid/content/pm/ModuleInfo;->getPackageName()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_22

    const/high16 v3, 0x40000000    # 2.0f

    .line 373
    invoke-virtual {p0, v2, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 374
    invoke-virtual {p0}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v0
    :try_end_1f
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_8 .. :try_end_1f} :catch_20

    return-wide v0

    :catch_20
    move-exception p0

    goto :goto_23

    :cond_22
    return-wide v0

    .line 377
    :goto_23
    const-string v2, "WifiHealthMonitor"

    const-string v3, " Hit PackageManager exception"

    invoke-static {v2, v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-wide v0
.end method

.method getWifiSystemInfoStats()Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;
    .registers 1

    .line 1026
    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiSystemInfoStats:Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;

    return-object p0
.end method

.method public installMemoryStoreSetUpDetectionAlarm(Lcom/android/server/wifi/WifiScoreCard$MemoryStore;)V
    .registers 4

    .line 200
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mMemoryStore:Lcom/android/server/wifi/WifiScoreCard$MemoryStore;

    const-string v1, "WifiHealthMonitor"

    if-nez v0, :cond_e

    .line 201
    iput-object p1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mMemoryStore:Lcom/android/server/wifi/WifiScoreCard$MemoryStore;

    .line 202
    const-string p1, "Installing MemoryStore"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_15

    .line 204
    :cond_e
    iput-object p1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mMemoryStore:Lcom/android/server/wifi/WifiScoreCard$MemoryStore;

    .line 205
    const-string p1, "Reinstalling MemoryStore"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    :goto_15
    invoke-direct {p0}, Lcom/android/server/wifi/WifiHealthMonitor;->requestReadForPostBootDetection()V

    .line 208
    invoke-direct {p0}, Lcom/android/server/wifi/WifiHealthMonitor;->setFirstHealthDetectionAlarm()V

    .line 209
    invoke-direct {p0}, Lcom/android/server/wifi/WifiHealthMonitor;->setPostBootDetectionAlarm()V

    return-void
.end method

.method public setDeviceMobilityState(I)V
    .registers 4

    .line 240
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Device mobility state: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiHealthMonitor;->logd(Ljava/lang/String;)V

    .line 241
    iput p1, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mDeviceMobilityState:I

    .line 242
    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor;->mWifiSystemInfoStats:Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSystemInfoStats;->setMobilityState(I)V

    return-void
.end method
