.class public Lcom/android/server/wifi/WifiPowerMetrics;
.super Ljava/lang/Object;
.source "WifiPowerMetrics.java"


# instance fields
.field private final mBatteryStats:Landroid/os/BatteryStatsManager;


# direct methods
.method public constructor <init>(Landroid/os/BatteryStatsManager;)V
    .registers 2

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/android/server/wifi/WifiPowerMetrics;->mBatteryStats:Landroid/os/BatteryStatsManager;

    return-void
.end method

.method private getStats()Landroid/os/connectivity/WifiBatteryStats;
    .registers 1

    .line 129
    iget-object p0, p0, Lcom/android/server/wifi/WifiPowerMetrics;->mBatteryStats:Landroid/os/BatteryStatsManager;

    invoke-virtual {p0}, Landroid/os/BatteryStatsManager;->getWifiBatteryStats()Landroid/os/connectivity/WifiBatteryStats;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public buildProto()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;
    .registers 6

    .line 51
    new-instance v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;-><init>()V

    .line 52
    invoke-direct {p0}, Lcom/android/server/wifi/WifiPowerMetrics;->getStats()Landroid/os/connectivity/WifiBatteryStats;

    move-result-object p0

    if-eqz p0, :cond_62

    .line 54
    invoke-virtual {p0}, Landroid/os/connectivity/WifiBatteryStats;->getLoggingDurationMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->loggingDurationMs:J

    .line 55
    invoke-virtual {p0}, Landroid/os/connectivity/WifiBatteryStats;->getEnergyConsumedMaMillis()J

    move-result-wide v1

    long-to-double v1, v1

    const-wide v3, 0x414b774000000000L    # 3600000.0

    div-double/2addr v1, v3

    iput-wide v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->energyConsumedMah:D

    .line 57
    invoke-virtual {p0}, Landroid/os/connectivity/WifiBatteryStats;->getIdleTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->idleTimeMs:J

    .line 58
    invoke-virtual {p0}, Landroid/os/connectivity/WifiBatteryStats;->getRxTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->rxTimeMs:J

    .line 59
    invoke-virtual {p0}, Landroid/os/connectivity/WifiBatteryStats;->getTxTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->txTimeMs:J

    .line 60
    invoke-virtual {p0}, Landroid/os/connectivity/WifiBatteryStats;->getKernelActiveTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->wifiKernelActiveTimeMs:J

    .line 61
    invoke-virtual {p0}, Landroid/os/connectivity/WifiBatteryStats;->getNumPacketsTx()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->numPacketsTx:J

    .line 62
    invoke-virtual {p0}, Landroid/os/connectivity/WifiBatteryStats;->getNumBytesTx()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->numBytesTx:J

    .line 63
    invoke-virtual {p0}, Landroid/os/connectivity/WifiBatteryStats;->getNumPacketsRx()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->numPacketsRx:J

    .line 64
    invoke-virtual {p0}, Landroid/os/connectivity/WifiBatteryStats;->getNumBytesRx()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->numBytesRx:J

    .line 65
    invoke-virtual {p0}, Landroid/os/connectivity/WifiBatteryStats;->getSleepTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->sleepTimeMs:J

    .line 66
    invoke-virtual {p0}, Landroid/os/connectivity/WifiBatteryStats;->getScanTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->scanTimeMs:J

    .line 67
    invoke-virtual {p0}, Landroid/os/connectivity/WifiBatteryStats;->getMonitoredRailChargeConsumedMaMillis()J

    move-result-wide v1

    long-to-double v1, v1

    div-double/2addr v1, v3

    iput-wide v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->monitoredRailEnergyConsumedMah:D

    :cond_62
    return-object v0
.end method

.method public buildWifiRadioUsageProto()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRadioUsage;
    .registers 4

    .line 84
    new-instance v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRadioUsage;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRadioUsage;-><init>()V

    .line 85
    invoke-direct {p0}, Lcom/android/server/wifi/WifiPowerMetrics;->getStats()Landroid/os/connectivity/WifiBatteryStats;

    move-result-object p0

    if-eqz p0, :cond_17

    .line 87
    invoke-virtual {p0}, Landroid/os/connectivity/WifiBatteryStats;->getLoggingDurationMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRadioUsage;->loggingDurationMs:J

    .line 88
    invoke-virtual {p0}, Landroid/os/connectivity/WifiBatteryStats;->getScanTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRadioUsage;->scanTimeMs:J

    :cond_17
    return-object v0
.end method
