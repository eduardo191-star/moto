.class final Lcom/android/server/wifi/WifiScoreCard$PerNetwork;
.super Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;
.source "WifiScoreCard.java"


# instance fields
.field public changed:Z

.field public id:I

.field private mAvgUsedKbps:[I

.field private mBandIdx:I

.field private mBandwidthSampleKbps:[I

.field private mBandwidthSampleValid:[Z

.field private mBandwidthSampleValidTimeMs:[J

.field mBandwidthStatsCount:[[[I

.field mBandwidthStatsValue:[[[J

.field private mBandwidthUpdateBandIdx:I

.field private mBandwidthUpdateRssiDbm:I

.field private mBssid:Ljava/lang/String;

.field private mByteDeltaAccThr:[I

.field private mConnectionSessionStartTimeMs:J

.field private mFilterKbps:[I

.field private mFreqTimestamp:Landroid/util/SparseLongArray;

.field private mFrequencyList:Lcom/android/server/wifi/util/LruList;

.field private mLastRssiPoll:I

.field private mLastRssiPollTimeMs:J

.field private mLastRxBytes:J

.field private mLastTrafficValid:Z

.field private mLastTxBytes:J

.field private mLastTxSpeedPoll:I

.field private mRecentStats:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

.field private mSignalLevel:I

.field private mStatsCurrBuild:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

.field private mStatsPrevBuild:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

.field public final ssid:Ljava/lang/String;

.field final synthetic this$0:Lcom/android/server/wifi/WifiScoreCard;


# direct methods
.method static bridge synthetic -$$Nest$minitBandwidthFilter(Lcom/android/server/wifi/WifiScoreCard$PerNetwork;Lcom/android/server/wifi/ExtendedWifiInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->initBandwidthFilter(Lcom/android/server/wifi/ExtendedWifiInfo;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/WifiScoreCard;Ljava/lang/String;)V
    .registers 9

    .line 1083
    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    .line 1084
    const-string v0, "02:00:00:00:00:00"

    invoke-static {v0}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v0

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmL2KeySeed(Lcom/android/server/wifi/WifiScoreCard;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, v0, p1}, Lcom/android/server/wifi/WifiScoreCard;->computeHashLong(Ljava/lang/String;Landroid/net/MacAddress;Ljava/lang/String;)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;-><init>(J)V

    const/16 p1, -0x7f

    .line 1053
    iput p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mLastRssiPoll:I

    const/4 p1, -0x1

    .line 1054
    iput p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mLastTxSpeedPoll:I

    const-wide/16 v0, -0x1

    .line 1055
    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mLastRssiPollTimeMs:J

    .line 1056
    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mConnectionSessionStartTimeMs:J

    const/4 v0, 0x1

    .line 1065
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mLastTrafficValid:Z

    .line 1066
    const-string v1, ""

    iput-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBssid:Ljava/lang/String;

    const/4 v1, 0x2

    .line 1069
    new-array v2, v1, [I

    iput-object v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mByteDeltaAccThr:[I

    .line 1070
    new-array v2, v1, [I

    iput-object v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mFilterKbps:[I

    .line 1071
    new-array v2, v1, [I

    iput-object v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthSampleKbps:[I

    .line 1072
    new-array v2, v1, [I

    iput-object v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mAvgUsedKbps:[I

    .line 1073
    iput p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthUpdateRssiDbm:I

    .line 1074
    iput p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthUpdateBandIdx:I

    .line 1075
    new-array p1, v1, [Z

    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthSampleValid:[Z

    .line 1076
    new-array p1, v1, [J

    fill-array-data p1, :array_9e

    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthSampleValidTimeMs:[J

    const/4 p1, 0x3

    .line 1078
    new-array v2, p1, [I

    const/4 v3, 0x5

    aput v3, v2, v1

    aput v1, v2, v0

    const/4 v4, 0x0

    aput v1, v2, v4

    sget-object v5, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[[J

    iput-object v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthStatsValue:[[[J

    .line 1080
    new-array p1, p1, [I

    aput v3, p1, v1

    aput v1, p1, v0

    aput v1, p1, v4

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v0, p1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[[I

    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthStatsCount:[[[I

    .line 1085
    iput-object p2, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->ssid:Ljava/lang/String;

    .line 1086
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;->idFromLong()I

    move-result p1

    iput p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->id:I

    .line 1087
    iput-boolean v4, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->changed:Z

    .line 1088
    new-instance p1, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    invoke-direct {p1}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mRecentStats:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    .line 1089
    new-instance p1, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    invoke-direct {p1}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mStatsCurrBuild:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    .line 1090
    new-instance p1, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    invoke-direct {p1}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mStatsPrevBuild:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    .line 1091
    new-instance p1, Lcom/android/server/wifi/util/LruList;

    const/16 p2, 0x1e

    invoke-direct {p1, p2}, Lcom/android/server/wifi/util/LruList;-><init>(I)V

    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mFrequencyList:Lcom/android/server/wifi/util/LruList;

    .line 1092
    new-instance p1, Landroid/util/SparseLongArray;

    invoke-direct {p1}, Landroid/util/SparseLongArray;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mFreqTimestamp:Landroid/util/SparseLongArray;

    return-void

    :array_9e
    .array-data 8
        -0xea60
        -0xea60
    .end array-data
.end method

.method private calculateByteCountThreshold(II)I
    .registers 7

    int-to-long p0, p1

    const-wide/16 v0, 0x8

    .line 1537
    div-long/2addr p0, v0

    int-to-long v2, p2

    mul-long/2addr p0, v2

    const-wide/16 v2, 0x6

    mul-long/2addr p0, v2

    .line 1538
    div-long/2addr p0, v0

    const-wide/32 v0, 0x7fffffff

    .line 1539
    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    long-to-int p0, p0

    return p0
.end method

.method private calculateError(III)V
    .registers 14

    .line 1568
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthStatsCount:[[[I

    iget v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandIdx:I

    aget-object v0, v0, v1

    aget-object v0, v0, p1

    iget v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mSignalLevel:I

    aget v0, v0, v1

    const/4 v1, 0x7

    if-lt v0, v1, :cond_e2

    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthSampleValid:[Z

    aget-boolean v0, v0, p1

    if-eqz v0, :cond_e2

    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mAvgUsedKbps:[I

    aget v0, v0, p1

    if-gtz v0, :cond_1d

    goto/16 :goto_e2

    .line 1573
    :cond_1d
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthSampleKbps:[I

    aget v0, v0, p1

    .line 1574
    invoke-direct {p0, p2, v0}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->calculateErrorPercent(II)I

    move-result v1

    .line 1575
    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mFilterKbps:[I

    aget v2, v2, p1

    invoke-direct {p0, v2, v0}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->calculateErrorPercent(II)I

    move-result v2

    .line 1576
    invoke-direct {p0, p3, v0}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->calculateErrorPercent(II)I

    move-result v3

    .line 1577
    iget-object v4, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v4}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmBwEstErrorAccPercent(Lcom/android/server/wifi/WifiScoreCard;)[[[J

    move-result-object v4

    iget v5, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandIdx:I

    aget-object v4, v4, v5

    aget-object v4, v4, p1

    iget v5, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mSignalLevel:I

    aget-wide v6, v4, v5

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v8

    int-to-long v8, v8

    add-long/2addr v6, v8

    aput-wide v6, v4, v5

    .line 1578
    iget-object v4, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v4}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmL2ErrorAccPercent(Lcom/android/server/wifi/WifiScoreCard;)[[[J

    move-result-object v4

    iget v5, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandIdx:I

    aget-object v4, v4, v5

    aget-object v4, v4, p1

    iget v5, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mSignalLevel:I

    aget-wide v6, v4, v5

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v8

    int-to-long v8, v8

    add-long/2addr v6, v8

    aput-wide v6, v4, v5

    .line 1579
    iget-object v4, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v4}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmBwEstValue(Lcom/android/server/wifi/WifiScoreCard;)[[[J

    move-result-object v4

    iget v5, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandIdx:I

    aget-object v4, v4, v5

    aget-object v4, v4, p1

    iget v5, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mSignalLevel:I

    aget-wide v6, v4, v5

    int-to-long v8, v0

    add-long/2addr v6, v8

    aput-wide v6, v4, v5

    .line 1580
    iget-object v4, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v4}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmBwEstCount(Lcom/android/server/wifi/WifiScoreCard;)[[[I

    move-result-object v4

    iget v5, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandIdx:I

    aget-object v4, v4, v5

    aget-object v4, v4, p1

    iget v5, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mSignalLevel:I

    aget v6, v4, v5

    add-int/lit8 v6, v6, 0x1

    aput v6, v4, v5

    .line 1581
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 1582
    iget-object v5, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " sampKbps "

    .line 1583
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " filtKbps "

    .line 1584
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mFilterKbps:[I

    aget v0, v0, p1

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " reportedKbps "

    .line 1585
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " avgUsedKbps "

    .line 1586
    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mAvgUsedKbps:[I

    aget p0, p0, p1

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " l2Kbps "

    .line 1587
    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " intErrPercent "

    .line 1588
    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " extErrPercent "

    .line 1589
    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " l2ErrPercent "

    .line 1590
    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1591
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1582
    invoke-static {v5, p0}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$mlogv(Lcom/android/server/wifi/WifiScoreCard;Ljava/lang/String;)V

    :cond_e2
    :goto_e2
    return-void
.end method

.method private calculateErrorPercent(II)I
    .registers 5

    sub-int/2addr p1, p2

    int-to-long p0, p1

    const-wide/16 v0, 0x64

    mul-long/2addr p0, v0

    int-to-long v0, p2

    .line 1595
    div-long/2addr p0, v0

    const-wide/16 v0, 0x2710

    .line 1596
    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    const-wide/16 v0, -0x2710

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    long-to-int p0, p0

    return p0
.end method

.method private dailyDetectionConnectionEvent(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;)I
    .registers 6

    .line 1615
    invoke-direct {p0}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->isRecentConnectionStatsSufficient()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 1616
    :cond_8
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mStatsPrevBuild:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getCount(I)I

    move-result v0

    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v1}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v1

    .line 1617
    invoke-virtual {v1}, Lcom/android/server/wifi/DeviceConfigFacade;->getHealthMonitorMinNumConnectionAttempt()I

    move-result v1

    if-ge v0, v1, :cond_1f

    .line 1620
    invoke-direct {p0, p3}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->recentStatsHighDetectionConnection(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;)V

    const/4 p0, 0x1

    return p0

    .line 1625
    :cond_1f
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->statsDeltaDetectionConnection(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;)V

    const/4 p0, 0x2

    return p0
.end method

.method private dailyDetectionDisconnectionEvent(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;)V
    .registers 7

    .line 1633
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/DeviceConfigFacade;->getHealthMonitorMinNumConnectionAttempt()I

    move-result v0

    .line 1634
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mRecentStats:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getCount(I)I

    move-result v1

    if-ge v1, v0, :cond_14

    return-void

    .line 1637
    :cond_14
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mStatsPrevBuild:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getCount(I)I

    move-result v1

    if-ge v1, v0, :cond_20

    .line 1638
    invoke-direct {p0, p3}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->recentStatsHighDetectionDisconnection(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;)V

    return-void

    .line 1640
    :cond_20
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->statsDeltaDetectionDisconnection(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;)V

    return-void
.end method

.method private getAvgLinkBandwidthKbps(I)I
    .registers 4

    .line 1484
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mAvgUsedKbps:[I

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->getAvgUsedLinkBandwidthKbps(I)I

    move-result v1

    aput v1, v0, p1

    .line 1485
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mAvgUsedKbps:[I

    aget v0, v0, p1

    if-lez v0, :cond_f

    return v0

    .line 1489
    :cond_f
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->getAvgUsedBandwidthAdjacentThreeLevelKbps(I)I

    move-result v0

    if-lez v0, :cond_16

    return v0

    .line 1495
    :cond_16
    sget-object v0, Lcom/android/server/wifi/WifiScoreCard;->LINK_BANDWIDTH_INIT_KBPS:[[[I

    iget v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandIdx:I

    aget-object v0, v0, v1

    aget-object p1, v0, p1

    iget p0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mSignalLevel:I

    aget p0, p1, p0

    return p0
.end method

.method private getAvgUsedBandwidthAdjacentThreeLevelKbps(I)I
    .registers 10

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    const/4 v3, -0x1

    move v4, v3

    :goto_5
    const/4 v5, 0x5

    const/4 v6, 0x1

    if-gt v4, v6, :cond_28

    .line 1521
    iget v6, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mSignalLevel:I

    add-int/2addr v6, v4

    if-ltz v6, :cond_25

    if-lt v6, v5, :cond_11

    goto :goto_25

    .line 1525
    :cond_11
    iget-object v5, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthStatsCount:[[[I

    iget v7, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandIdx:I

    aget-object v5, v5, v7

    aget-object v5, v5, p1

    aget v5, v5, v6

    add-int/2addr v0, v5

    .line 1526
    iget-object v5, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthStatsValue:[[[J

    aget-object v5, v5, v7

    aget-object v5, v5, p1

    aget-wide v5, v5, v6

    add-long/2addr v1, v5

    :cond_25
    :goto_25
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    :cond_28
    if-lt v0, v5, :cond_2e

    int-to-long p0, v0

    .line 1529
    div-long/2addr v1, p0

    long-to-int p0, v1

    return p0

    :cond_2e
    return v3
.end method

.method private getAvgUsedLinkBandwidthKbps(I)I
    .registers 8

    .line 1500
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->ssid:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBssid:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiScoreCard;->lookupBssid(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    move-result-object v0

    .line 1501
    iget-object v1, v0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->bandwidthStatsCount:[[[I

    iget v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandIdx:I

    aget-object v1, v1, v2

    aget-object v1, v1, p1

    iget v3, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mSignalLevel:I

    aget v1, v1, v3

    .line 1502
    iget-object v0, v0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->bandwidthStatsValue:[[[J

    aget-object v0, v0, v2

    aget-object v0, v0, p1

    aget-wide v4, v0, v3

    const/4 v0, 0x5

    if-lt v1, v0, :cond_25

    int-to-long p0, v1

    .line 1504
    div-long/2addr v4, p0

    long-to-int p0, v4

    return p0

    .line 1508
    :cond_25
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthStatsCount:[[[I

    aget-object v1, v1, v2

    aget-object v1, v1, p1

    aget v1, v1, v3

    .line 1509
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthStatsValue:[[[J

    aget-object p0, p0, v2

    aget-object p0, p0, p1

    aget-wide p0, p0, v3

    if-lt v1, v0, :cond_3b

    int-to-long v0, v1

    .line 1511
    div-long/2addr p0, v0

    long-to-int p0, p0

    return p0

    :cond_3b
    const/4 p0, -0x1

    return p0
.end method

.method private getBandIdx(Lcom/android/server/wifi/ExtendedWifiInfo;)I
    .registers 2

    .line 1385
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result p0

    invoke-static {p0}, Landroid/net/wifi/ScanResult;->is24GHz(I)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private getByteDeltaAccThr(I)I
    .registers 4

    .line 1414
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmWifiGlobals(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/WifiGlobals;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->getPollRssiIntervalMillis()I

    move-result v0

    .line 1415
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->getAvgUsedLinkBandwidthKbps(I)I

    move-result v1

    invoke-direct {p0, v1, v0}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->calculateByteCountThreshold(II)I

    move-result v0

    .line 1418
    sget-object v1, Lcom/android/server/wifi/WifiScoreCard;->LINK_BANDWIDTH_BYTE_DELTA_THR_KBYTE:[[I

    aget-object p1, v1, p1

    iget v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mSignalLevel:I

    aget p1, p1, v1

    mul-int/lit16 p1, p1, 0x400

    if-lez v0, :cond_33

    .line 1421
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 1422
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {p0}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object p0

    .line 1423
    invoke-virtual {p0}, Lcom/android/server/wifi/DeviceConfigFacade;->getTrafficStatsThresholdMaxKbyte()I

    move-result p0

    mul-int/lit16 p0, p0, 0x400

    .line 1422
    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0

    :cond_33
    return p1
.end method

.method private getTotalRadioOnTimeMs(Lcom/android/server/wifi/WifiLinkLayerStats;)I
    .registers 5

    .line 1374
    iget-object p0, p1, Lcom/android/server/wifi/WifiLinkLayerStats;->radioStats:[Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;

    if-eqz p0, :cond_15

    array-length v0, p0

    if-lez v0, :cond_15

    .line 1376
    array-length p1, p0

    const/4 v0, 0x0

    move v1, v0

    :goto_a
    if-ge v0, p1, :cond_14

    aget-object v2, p0, v0

    .line 1377
    iget v2, v2, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->on_time:I

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    :cond_14
    return v1

    .line 1381
    :cond_15
    iget p0, p1, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time:I

    return p0
.end method

.method private handleDisconnectionAfterConnection(Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;)V
    .registers 14

    .line 1206
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmClock(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/Clock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    .line 1207
    iget-wide v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mConnectionSessionStartTimeMs:J

    sub-long v2, v0, v2

    long-to-int v2, v2

    .line 1208
    div-int/lit16 v3, v2, 0x3e8

    .line 1209
    iget-object v4, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mRecentStats:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    const/4 v5, 0x2

    invoke-virtual {v4, v5, v3}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->accumulate(II)V

    .line 1210
    iget-wide v3, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mLastRssiPollTimeMs:J

    sub-long v5, v0, v3

    const-wide/16 v7, -0x1

    cmp-long v3, v3, v7

    const/4 v4, 0x0

    const/4 v9, 0x1

    if-lez v3, :cond_34

    .line 1211
    iget-object v3, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v3}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v3

    .line 1213
    invoke-virtual {v3}, Lcom/android/server/wifi/DeviceConfigFacade;->getHealthMonitorRssiPollValidTimeMs()I

    move-result v3

    int-to-long v10, v3

    cmp-long v3, v5, v10

    if-gtz v3, :cond_34

    move v3, v9

    goto :goto_35

    :cond_34
    move v3, v4

    :goto_35
    if-eqz v3, :cond_3e

    .line 1215
    iget-object v5, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mRecentStats:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    const/16 v6, 0x8

    invoke-virtual {v5, v6}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->incrementCount(I)V

    .line 1217
    :cond_3e
    iget-object v5, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v5}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/server/wifi/DeviceConfigFacade;->getHealthMonitorFwAlertValidTimeMs()I

    move-result v5

    .line 1218
    iget-wide v10, p1, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->firmwareAlertTimeMs:J

    sub-long/2addr v0, v10

    cmp-long v6, v10, v7

    if-nez v6, :cond_51

    move v6, v9

    goto :goto_52

    :cond_51
    move v6, v4

    :goto_52
    const/4 v7, -0x1

    if-ne v5, v7, :cond_57

    :goto_55
    move v0, v9

    goto :goto_61

    :cond_57
    if-eqz v6, :cond_5b

    :cond_59
    move v0, v4

    goto :goto_61

    :cond_5b
    int-to-long v5, v5

    cmp-long v0, v0, v5

    if-gez v0, :cond_59

    goto :goto_55

    .line 1223
    :goto_61
    iget v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mLastRssiPoll:I

    iget-object v5, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v5}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v5

    .line 1224
    invoke-virtual {v5}, Lcom/android/server/wifi/DeviceConfigFacade;->getHealthMonitorMinRssiThrDbm()I

    move-result v5

    if-ge v1, v5, :cond_75

    iget v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mLastTxSpeedPoll:I

    const/16 v5, 0x36

    if-lt v1, v5, :cond_76

    :cond_75
    move v4, v9

    .line 1226
    :cond_76
    iget-boolean v1, p1, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->nonlocalDisconnection:Z

    if-eqz v1, :cond_a0

    if-eqz v3, :cond_a0

    iget p1, p1, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->disconnectionReason:I

    .line 1227
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->isAbnormalDisconnectionReason(I)Z

    move-result p1

    if-eqz p1, :cond_a0

    if-eqz v0, :cond_a0

    if-eqz v4, :cond_a0

    .line 1230
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mRecentStats:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    const/4 v0, 0x7

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->incrementCount(I)V

    .line 1231
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object p1

    .line 1232
    invoke-virtual {p1}, Lcom/android/server/wifi/DeviceConfigFacade;->getHealthMonitorShortConnectionDurationThrMs()I

    move-result p1

    if-gt v2, p1, :cond_a0

    .line 1233
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mRecentStats:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    const/4 p1, 0x6

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->incrementCount(I)V

    :cond_a0
    return-void
.end method

.method private initBandwidthFilter(Lcom/android/server/wifi/ExtendedWifiInfo;)V
    .registers 4

    .line 1429
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->updateWifiInfo(Lcom/android/server/wifi/ExtendedWifiInfo;)V

    const/4 p1, 0x0

    :goto_4
    const/4 v0, 0x2

    if-ge p1, v0, :cond_12

    .line 1431
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mFilterKbps:[I

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->getAvgLinkBandwidthKbps(I)I

    move-result v1

    aput v1, v0, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_4

    :cond_12
    return-void
.end method

.method private isAbnormalDisconnectionReason(I)Z
    .registers 4

    .line 1240
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {p0}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/DeviceConfigFacade;->getAbnormalDisconnectionReasonCodeMask()J

    move-result-wide v0

    if-ltz p1, :cond_1b

    const/16 p0, 0x3f

    if-gt p1, p0, :cond_1b

    shr-long p0, v0, p1

    const-wide/16 v0, 0x1

    and-long/2addr p0, v0

    cmp-long p0, p0, v0

    if-nez p0, :cond_1b

    const/4 p0, 0x1

    return p0

    :cond_1b
    const/4 p0, 0x0

    return p0
.end method

.method private isRatioAboveThreshold(Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;II)Z
    .registers 8

    .line 1755
    invoke-virtual {p1, p3}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getCount(I)I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    invoke-virtual {p2, p4}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getCount(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x2

    mul-int/2addr v0, v2

    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v2}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    mul-int/lit8 v0, v0, 0x2

    .line 1757
    invoke-virtual {p1, p4}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getCount(I)I

    move-result p1

    add-int/lit8 p1, p1, 0x2

    invoke-virtual {p2, p3}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getCount(I)I

    move-result p2

    add-int/2addr p2, v1

    mul-int/2addr p1, p2

    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {p0}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object p0

    .line 1758
    invoke-virtual {p0}, Lcom/android/server/wifi/DeviceConfigFacade;->getHealthMonitorRatioThrNumerator()I

    move-result p0

    mul-int/2addr p1, p0

    if-lt v0, p1, :cond_2e

    return v1

    :cond_2e
    const/4 p0, 0x0

    return p0
.end method

.method private isRecentConnectionStatsSufficient()Z
    .registers 3

    .line 1762
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mRecentStats:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getCount(I)I

    move-result v0

    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {p0}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object p0

    .line 1763
    invoke-virtual {p0}, Lcom/android/server/wifi/DeviceConfigFacade;->getHealthMonitorMinNumConnectionAttempt()I

    move-result p0

    if-lt v0, p0, :cond_15

    const/4 p0, 0x1

    return p0

    :cond_15
    return v1
.end method

.method private mergeConnectionStats(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;)V
    .registers 4

    .line 1865
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->hasNumConnectionAttempt()Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x0

    .line 1866
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->getNumConnectionAttempt()I

    move-result v0

    invoke-virtual {p2, p0, v0}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->accumulate(II)V

    .line 1868
    :cond_e
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->hasNumConnectionFailure()Z

    move-result p0

    if-eqz p0, :cond_1c

    const/4 p0, 0x1

    .line 1869
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->getNumConnectionFailure()I

    move-result v0

    invoke-virtual {p2, p0, v0}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->accumulate(II)V

    .line 1871
    :cond_1c
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->hasConnectionDurationSec()Z

    move-result p0

    if-eqz p0, :cond_2a

    const/4 p0, 0x2

    .line 1872
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->getConnectionDurationSec()I

    move-result v0

    invoke-virtual {p2, p0, v0}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->accumulate(II)V

    .line 1874
    :cond_2a
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->hasNumDisconnectionNonlocal()Z

    move-result p0

    if-eqz p0, :cond_38

    const/4 p0, 0x7

    .line 1875
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->getNumDisconnectionNonlocal()I

    move-result v0

    invoke-virtual {p2, p0, v0}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->accumulate(II)V

    .line 1877
    :cond_38
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->hasNumDisconnection()Z

    move-result p0

    if-eqz p0, :cond_47

    const/16 p0, 0x8

    .line 1878
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->getNumDisconnection()I

    move-result v0

    invoke-virtual {p2, p0, v0}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->accumulate(II)V

    .line 1880
    :cond_47
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->hasNumShortConnectionNonlocal()Z

    move-result p0

    if-eqz p0, :cond_55

    const/4 p0, 0x6

    .line 1882
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->getNumShortConnectionNonlocal()I

    move-result v0

    .line 1881
    invoke-virtual {p2, p0, v0}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->accumulate(II)V

    .line 1884
    :cond_55
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->hasNumAssociationRejection()Z

    move-result p0

    if-eqz p0, :cond_63

    const/4 p0, 0x3

    .line 1885
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->getNumAssociationRejection()I

    move-result v0

    invoke-virtual {p2, p0, v0}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->accumulate(II)V

    .line 1887
    :cond_63
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->hasNumAssociationTimeout()Z

    move-result p0

    if-eqz p0, :cond_71

    const/4 p0, 0x4

    .line 1888
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->getNumAssociationTimeout()I

    move-result v0

    invoke-virtual {p2, p0, v0}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->accumulate(II)V

    .line 1890
    :cond_71
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->hasNumAuthenticationFailure()Z

    move-result p0

    if-eqz p0, :cond_7f

    const/4 p0, 0x5

    .line 1891
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->getNumAuthenticationFailure()I

    move-result v0

    invoke-virtual {p2, p0, v0}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->accumulate(II)V

    .line 1893
    :cond_7f
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->hasNumDisconnectionNonlocalConnecting()Z

    move-result p0

    if-eqz p0, :cond_8e

    const/16 p0, 0xa

    .line 1895
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->getNumDisconnectionNonlocalConnecting()I

    move-result p1

    .line 1894
    invoke-virtual {p2, p0, p1}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->accumulate(II)V

    :cond_8e
    return-void
.end method

.method private recentStatsHighDetection(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;IIIII)Z
    .registers 14

    .line 1740
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mRecentStats:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-static/range {v0 .. v6}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$misHighPercentageAndEnoughCount(Lcom/android/server/wifi/WifiScoreCard;Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;IIIII)Z

    move-result p0

    if-eqz p0, :cond_14

    .line 1742
    invoke-virtual {p1, v3}, Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;->incrementCount(I)V

    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method private recentStatsHighDetectionConnection(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;)V
    .registers 9

    .line 1669
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v1}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v1

    .line 1671
    invoke-virtual {v1}, Lcom/android/server/wifi/DeviceConfigFacade;->getConnectionFailureHighThrPercent()I

    move-result v4

    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v1}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v1

    .line 1672
    invoke-virtual {v1}, Lcom/android/server/wifi/DeviceConfigFacade;->getConnectionFailureCountMin()I

    move-result v5

    const/4 v6, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x3

    move-object v0, p0

    move-object v1, p1

    .line 1669
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->recentStatsHighDetection(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;IIIII)Z

    .line 1674
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v1}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v1

    .line 1676
    invoke-virtual {v1}, Lcom/android/server/wifi/DeviceConfigFacade;->getConnectionFailureDisconnectionHighThrPercent()I

    move-result v4

    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v1}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v1

    .line 1677
    invoke-virtual {v1}, Lcom/android/server/wifi/DeviceConfigFacade;->getConnectionFailureDisconnectionCountMin()I

    move-result v5

    const/16 v2, 0xa

    const/4 v3, 0x6

    move-object v1, p1

    .line 1674
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->recentStatsHighDetection(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;IIIII)Z

    .line 1679
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v1}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v1

    .line 1681
    invoke-virtual {v1}, Lcom/android/server/wifi/DeviceConfigFacade;->getAuthFailureHighThrPercent()I

    move-result v4

    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v1}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v1

    .line 1682
    invoke-virtual {v1}, Lcom/android/server/wifi/DeviceConfigFacade;->getAuthFailureCountMin()I

    move-result v5

    const/4 v2, 0x5

    const/4 v3, 0x2

    move-object v1, p1

    .line 1679
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->recentStatsHighDetection(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;IIIII)Z

    .line 1684
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v1}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v1

    .line 1686
    invoke-virtual {v1}, Lcom/android/server/wifi/DeviceConfigFacade;->getAssocRejectionHighThrPercent()I

    move-result v4

    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v1}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v1

    .line 1687
    invoke-virtual {v1}, Lcom/android/server/wifi/DeviceConfigFacade;->getAssocRejectionCountMin()I

    move-result v5

    const/4 v2, 0x3

    const/4 v3, 0x0

    move-object v1, p1

    .line 1684
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->recentStatsHighDetection(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;IIIII)Z

    .line 1689
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v1}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v1

    .line 1691
    invoke-virtual {v1}, Lcom/android/server/wifi/DeviceConfigFacade;->getAssocTimeoutHighThrPercent()I

    move-result v4

    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v1}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v1

    .line 1692
    invoke-virtual {v1}, Lcom/android/server/wifi/DeviceConfigFacade;->getAssocTimeoutCountMin()I

    move-result v5

    const/4 v2, 0x4

    const/4 v3, 0x1

    move-object v1, p1

    .line 1689
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->recentStatsHighDetection(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;IIIII)Z

    return-void
.end method

.method private recentStatsHighDetectionDisconnection(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;)V
    .registers 9

    .line 1709
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v1}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v1

    .line 1711
    invoke-virtual {v1}, Lcom/android/server/wifi/DeviceConfigFacade;->getShortConnectionNonlocalHighThrPercent()I

    move-result v4

    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v1}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v1

    .line 1712
    invoke-virtual {v1}, Lcom/android/server/wifi/DeviceConfigFacade;->getShortConnectionNonlocalCountMin()I

    move-result v5

    const/16 v6, 0x8

    const/4 v2, 0x6

    const/4 v3, 0x5

    move-object v0, p0

    move-object v1, p1

    .line 1709
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->recentStatsHighDetection(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;IIIII)Z

    .line 1714
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v1}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v1

    .line 1716
    invoke-virtual {v1}, Lcom/android/server/wifi/DeviceConfigFacade;->getDisconnectionNonlocalHighThrPercent()I

    move-result v4

    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v1}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v1

    .line 1717
    invoke-virtual {v1}, Lcom/android/server/wifi/DeviceConfigFacade;->getDisconnectionNonlocalCountMin()I

    move-result v5

    const/4 v2, 0x7

    const/4 v3, 0x4

    move-object v1, p1

    .line 1714
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->recentStatsHighDetection(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;IIIII)Z

    return-void
.end method

.method private statsDeltaDetection(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;IIII)Z
    .registers 9

    .line 1724
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mRecentStats:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mStatsPrevBuild:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    invoke-direct {p0, v0, v1, p3, p6}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->isRatioAboveThreshold(Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;II)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mRecentStats:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    .line 1725
    invoke-virtual {v0, p3}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getCount(I)I

    move-result v0

    if-lt v0, p5, :cond_17

    .line 1726
    invoke-virtual {p2, p4}, Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;->incrementCount(I)V

    return v1

    .line 1730
    :cond_17
    iget-object p2, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mStatsPrevBuild:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mRecentStats:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    invoke-direct {p0, p2, v0, p3, p6}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->isRatioAboveThreshold(Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;II)Z

    move-result p2

    if-eqz p2, :cond_2d

    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mStatsPrevBuild:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    .line 1731
    invoke-virtual {p0, p3}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getCount(I)I

    move-result p0

    if-lt p0, p5, :cond_2d

    .line 1732
    invoke-virtual {p1, p4}, Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;->incrementCount(I)V

    return v1

    :cond_2d
    const/4 p0, 0x0

    return p0
.end method

.method private statsDeltaDetectionConnection(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;)V
    .registers 10

    .line 1646
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v1}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v1

    .line 1648
    invoke-virtual {v1}, Lcom/android/server/wifi/DeviceConfigFacade;->getConnectionFailureCountMin()I

    move-result v5

    const/4 v6, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x3

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    .line 1646
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->statsDeltaDetection(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;IIII)Z

    .line 1650
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v1}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v1

    .line 1652
    invoke-virtual {v1}, Lcom/android/server/wifi/DeviceConfigFacade;->getConnectionFailureDisconnectionCountMin()I

    move-result v5

    const/16 v3, 0xa

    const/4 v4, 0x6

    move-object v1, p1

    .line 1650
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->statsDeltaDetection(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;IIII)Z

    .line 1654
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v1}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v1

    .line 1656
    invoke-virtual {v1}, Lcom/android/server/wifi/DeviceConfigFacade;->getAuthFailureCountMin()I

    move-result v5

    const/4 v3, 0x5

    const/4 v4, 0x2

    move-object v1, p1

    .line 1654
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->statsDeltaDetection(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;IIII)Z

    .line 1658
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v1}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v1

    .line 1660
    invoke-virtual {v1}, Lcom/android/server/wifi/DeviceConfigFacade;->getAssocRejectionCountMin()I

    move-result v5

    const/4 v3, 0x3

    const/4 v4, 0x0

    move-object v1, p1

    .line 1658
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->statsDeltaDetection(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;IIII)Z

    .line 1662
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v1}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v1

    .line 1664
    invoke-virtual {v1}, Lcom/android/server/wifi/DeviceConfigFacade;->getAssocTimeoutCountMin()I

    move-result v5

    const/4 v3, 0x4

    const/4 v4, 0x1

    move-object v1, p1

    .line 1662
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->statsDeltaDetection(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;IIII)Z

    return-void
.end method

.method private statsDeltaDetectionDisconnection(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;)V
    .registers 10

    .line 1698
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v1}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v1

    .line 1700
    invoke-virtual {v1}, Lcom/android/server/wifi/DeviceConfigFacade;->getShortConnectionNonlocalCountMin()I

    move-result v5

    const/4 v6, 0x0

    const/4 v3, 0x6

    const/4 v4, 0x5

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    .line 1698
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->statsDeltaDetection(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;IIII)Z

    .line 1702
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v1}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v1

    .line 1704
    invoke-virtual {v1}, Lcom/android/server/wifi/DeviceConfigFacade;->getDisconnectionNonlocalCountMin()I

    move-result v5

    const/4 v3, 0x7

    const/4 v4, 0x4

    move-object v1, p1

    .line 1702
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->statsDeltaDetection(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;IIII)Z

    return-void
.end method

.method private toConnectionStats(Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;)Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;
    .registers 3

    .line 1800
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->newBuilder()Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;

    move-result-object p0

    const/4 v0, 0x0

    .line 1801
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getCount(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;->setNumConnectionAttempt(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;

    const/4 v0, 0x1

    .line 1802
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getCount(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;->setNumConnectionFailure(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;

    const/4 v0, 0x2

    .line 1803
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getCount(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;->setConnectionDurationSec(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;

    const/4 v0, 0x7

    .line 1804
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getCount(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;->setNumDisconnectionNonlocal(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;

    const/16 v0, 0x8

    .line 1805
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getCount(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;->setNumDisconnection(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;

    const/4 v0, 0x6

    .line 1806
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getCount(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;->setNumShortConnectionNonlocal(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;

    const/4 v0, 0x3

    .line 1807
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getCount(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;->setNumAssociationRejection(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;

    const/4 v0, 0x4

    .line 1808
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getCount(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;->setNumAssociationTimeout(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;

    const/4 v0, 0x5

    .line 1809
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getCount(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;->setNumAuthenticationFailure(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;

    const/16 v0, 0xa

    .line 1811
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getCount(I)I

    move-result p1

    .line 1810
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;->setNumDisconnectionNonlocalConnecting(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;

    .line 1812
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    return-object p0
.end method

.method private updateBandwidthSample(JIII)V
    .registers 11

    .line 1390
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mByteDeltaAccThr:[I

    aget v0, v0, p3

    int-to-long v0, v0

    cmp-long v0, p1, v0

    if-gez v0, :cond_a

    goto :goto_6c

    :cond_a
    int-to-long v0, p4

    .line 1393
    div-long/2addr p1, v0

    const-wide/16 v0, 0x8

    mul-long/2addr p1, v0

    mul-int/lit16 p5, p5, 0x3e8

    int-to-long p4, p5

    cmp-long p4, p1, p4

    if-lez p4, :cond_17

    goto :goto_6c

    :cond_17
    long-to-int p1, p1

    const/4 p2, 0x1

    .line 1398
    iput-boolean p2, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->changed:Z

    .line 1399
    iget-object p4, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthSampleValid:[Z

    aput-boolean p2, p4, p3

    .line 1400
    iget-object p4, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthSampleKbps:[I

    aput p1, p4, p3

    .line 1402
    iget-object p4, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthStatsValue:[[[J

    iget p5, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandIdx:I

    aget-object p4, p4, p5

    aget-object p4, p4, p3

    iget v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mSignalLevel:I

    aget-wide v1, p4, v0

    int-to-long v3, p1

    add-long/2addr v1, v3

    aput-wide v1, p4, v0

    .line 1403
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthStatsCount:[[[I

    aget-object p1, p1, p5

    aget-object p1, p1, p3

    aget p4, p1, v0

    add-int/2addr p4, p2

    aput p4, p1, v0

    .line 1405
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    iget-object p4, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->ssid:Ljava/lang/String;

    iget-object p5, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBssid:Ljava/lang/String;

    invoke-virtual {p1, p4, p5}, Lcom/android/server/wifi/WifiScoreCard;->lookupBssid(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    move-result-object p1

    .line 1406
    iget-object p4, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {p4}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmPlaceholderPerBssid(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    move-result-object p4

    if-eq p1, p4, :cond_6c

    .line 1407
    iput-boolean p2, p1, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->changed:Z

    .line 1408
    iget-object p4, p1, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->bandwidthStatsValue:[[[J

    iget p5, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandIdx:I

    aget-object p4, p4, p5

    aget-object p4, p4, p3

    iget p0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mSignalLevel:I

    aget-wide v0, p4, p0

    add-long/2addr v0, v3

    aput-wide v0, p4, p0

    .line 1409
    iget-object p1, p1, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->bandwidthStatsCount:[[[I

    aget-object p1, p1, p5

    aget-object p1, p1, p3

    aget p3, p1, p0

    add-int/2addr p3, p2

    aput p3, p1, p0

    :cond_6c
    :goto_6c
    return-void
.end method

.method private updateBandwidthWithFilterApplied(ILcom/android/server/wifi/ExtendedWifiInfo;)V
    .registers 11

    .line 1436
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->getAvgLinkBandwidthKbps(I)I

    move-result v0

    .line 1439
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthSampleValid:[Z

    aget-boolean v1, v1, p1

    if-eqz v1, :cond_f

    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthSampleKbps:[I

    aget v1, v1, p1

    goto :goto_10

    :cond_f
    move v1, v0

    .line 1441
    :goto_10
    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v2}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmClock(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/Clock;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    .line 1442
    iget-object v4, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthSampleValidTimeMs:[J

    aget-wide v4, v4, p1

    sub-long v4, v2, v4

    const-wide/16 v6, 0x3e8

    div-long/2addr v4, v6

    long-to-int v4, v4

    .line 1447
    iget v5, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthUpdateRssiDbm:I

    invoke-virtual {p2}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result p2

    sub-int/2addr v5, p2

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result p2

    const/16 v5, 0x8

    if-gt p2, v5, :cond_51

    iget-object p2, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthSampleValid:[Z

    aget-boolean p2, p2, p1

    if-eqz p2, :cond_3f

    iget-object p2, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthSampleKbps:[I

    aget p2, p2, p1

    if-gt p2, v0, :cond_51

    :cond_3f
    iget p2, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthUpdateBandIdx:I

    iget v5, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandIdx:I

    if-eq p2, v5, :cond_46

    goto :goto_51

    .line 1452
    :cond_46
    iget-object p2, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {p2}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/server/wifi/DeviceConfigFacade;->getBandwidthEstimatorLargeTimeConstantSec()I

    move-result p2

    goto :goto_52

    :cond_51
    :goto_51
    const/4 p2, 0x6

    .line 1455
    :goto_52
    iget-object v5, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthSampleValid:[Z

    aget-boolean v5, v5, p1

    if-eqz v5, :cond_5c

    .line 1456
    iget-object v5, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthSampleValidTimeMs:[J

    aput-wide v2, v5, p1

    .line 1459
    :cond_5c
    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mFilterKbps:[I

    aget v2, v2, p1

    if-ne v1, v2, :cond_63

    return-void

    :cond_63
    mul-int/lit8 v2, p2, 0x4

    if-le v4, v2, :cond_69

    const/4 p2, 0x0

    goto :goto_77

    :cond_69
    const-wide/high16 v2, -0x4010000000000000L    # -1.0

    int-to-double v4, v4

    mul-double/2addr v4, v2

    int-to-double v2, p2

    div-double/2addr v4, v2

    .line 1463
    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v2

    const-wide/high16 v4, 0x4060000000000000L    # 128.0

    mul-double/2addr v2, v4

    double-to-int p2, v2

    .line 1469
    :goto_77
    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mFilterKbps:[I

    if-nez p2, :cond_7e

    .line 1466
    aput v1, v2, p1

    return-void

    .line 1469
    :cond_7e
    aget v3, v2, p1

    int-to-long v3, v3

    int-to-long v5, p2

    mul-long/2addr v3, v5

    mul-int/lit16 v5, v1, 0x80

    int-to-long v5, v5

    add-long/2addr v3, v5

    mul-int v5, v1, p2

    int-to-long v5, v5

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x80

    .line 1471
    div-long/2addr v3, v5

    const-wide/32 v5, 0x7fffffff

    .line 1472
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    long-to-int v3, v3

    aput v3, v2, p1

    .line 1473
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 1474
    iget-object v3, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " lastSampleWeight="

    .line 1475
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "/128 filterInKbps="

    .line 1476
    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1477
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " avgKbps="

    .line 1478
    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " filterOutKbps="

    .line 1479
    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mFilterKbps:[I

    aget p0, p0, p1

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1480
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1474
    invoke-static {v3, p0}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$mlogd(Lcom/android/server/wifi/WifiScoreCard;Ljava/lang/String;)V

    return-void
.end method

.method private updateLinkBandwidthTxRxSample(Lcom/android/server/wifi/WifiLinkLayerStats;Lcom/android/server/wifi/WifiLinkLayerStats;Lcom/android/server/wifi/ExtendedWifiInfo;JJ)V
    .registers 15

    if-eqz p1, :cond_d9

    if-nez p2, :cond_6

    goto/16 :goto_d9

    .line 1329
    :cond_6
    iget-wide v0, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->timeStampInMs:J

    iget-wide v2, p1, Lcom/android/server/wifi/WifiLinkLayerStats;->timeStampInMs:J

    sub-long/2addr v0, v2

    long-to-int v0, v0

    const/16 v1, 0x1770

    if-le v0, v1, :cond_12

    goto/16 :goto_d9

    .line 1334
    :cond_12
    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->getTotalRadioOnTimeMs(Lcom/android/server/wifi/WifiLinkLayerStats;)I

    move-result p2

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->getTotalRadioOnTimeMs(Lcom/android/server/wifi/WifiLinkLayerStats;)I

    move-result p1

    sub-int/2addr p2, p1

    const/16 p1, 0xc8

    if-le p2, p1, :cond_d9

    add-int/lit16 p1, v0, 0xc8

    if-le p2, p1, :cond_25

    goto/16 :goto_d9

    .line 1339
    :cond_25
    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 1341
    iget-wide p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mLastTxBytes:J

    sub-long v2, p4, p1

    .line 1342
    iget-wide p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mLastRxBytes:J

    sub-long/2addr p6, p1

    .line 1343
    invoke-virtual {p3}, Landroid/net/wifi/WifiInfo;->getTxLinkSpeedMbps()I

    move-result p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_3b

    .line 1345
    invoke-virtual {p3}, Landroid/net/wifi/WifiInfo;->getMaxSupportedTxLinkSpeedMbps()I

    move-result p1

    :cond_3b
    move v6, p1

    const-wide/16 p4, 0x5

    mul-long/2addr p4, v2

    cmp-long p1, p4, p6

    if-ltz p1, :cond_4a

    const/4 v4, 0x0

    move-object v1, p0

    .line 1347
    invoke-direct/range {v1 .. v6}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->updateBandwidthSample(JIII)V

    :goto_48
    move-wide p4, v2

    goto :goto_4c

    :cond_4a
    move-object v1, p0

    goto :goto_48

    .line 1350
    :goto_4c
    invoke-virtual {p3}, Landroid/net/wifi/WifiInfo;->getRxLinkSpeedMbps()I

    move-result p0

    if-ne p0, p2, :cond_53

    goto :goto_54

    :cond_53
    move v6, p0

    :goto_54
    const/4 v4, 0x1

    move-wide v2, p6

    .line 1355
    invoke-direct/range {v1 .. v6}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->updateBandwidthSample(JIII)V

    .line 1357
    iget-object p0, v1, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthSampleValid:[Z

    const/4 p1, 0x1

    aget-boolean p2, p0, p1

    const/4 p6, 0x0

    if-nez p2, :cond_66

    aget-boolean p0, p0, p6

    if-nez p0, :cond_66

    goto :goto_d9

    .line 1360
    :cond_66
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, " rssi "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1361
    iget-object p2, v1, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-virtual {p3}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result p7

    invoke-virtual {p0, p7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p7, " level "

    .line 1362
    invoke-virtual {p0, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p7, v1, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mSignalLevel:I

    invoke-virtual {p0, p7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p7, " bssid "

    .line 1363
    invoke-virtual {p0, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object p7

    invoke-virtual {p0, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p7, " freq "

    .line 1364
    invoke-virtual {p0, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result p3

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " onTimeMs "

    .line 1365
    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " txKB "

    .line 1366
    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v4, 0x400

    div-long p3, p4, v4

    invoke-virtual {p0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p3, " rxKB "

    .line 1367
    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    div-long p3, v2, v4

    invoke-virtual {p0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p3, " txKBThr "

    .line 1368
    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, v1, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mByteDeltaAccThr:[I

    aget p3, p3, p6

    div-int/lit16 p3, p3, 0x400

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " rxKBThr "

    .line 1369
    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, v1, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mByteDeltaAccThr:[I

    aget p1, p3, p1

    div-int/lit16 p1, p1, 0x400

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1370
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1361
    invoke-static {p2, p0}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$mlogv(Lcom/android/server/wifi/WifiScoreCard;Ljava/lang/String;)V

    :cond_d9
    :goto_d9
    return-void
.end method


# virtual methods
.method addFrequency(I)V
    .registers 5

    .line 1277
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mFrequencyList:Lcom/android/server/wifi/util/LruList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/util/LruList;->add(Ljava/lang/Object;)V

    .line 1278
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mFreqTimestamp:Landroid/util/SparseLongArray;

    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {p0}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmClock(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/Clock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Landroid/util/SparseLongArray;->put(IJ)V

    return-void
.end method

.method dailyDetection(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;)I
    .registers 4

    .line 1607
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->finishPendingRead()V

    .line 1608
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->dailyDetectionDisconnectionEvent(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;)V

    .line 1609
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->dailyDetectionConnectionEvent(Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;)I

    move-result p0

    return p0
.end method

.method finishPendingRead()V
    .registers 3

    .line 1816
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;->finishPendingReadBytes()[B

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 1820
    :cond_7
    :try_start_7
    invoke-static {v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->parseFrom([B)Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;

    move-result-object v0
    :try_end_b
    .catch Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException; {:try_start_7 .. :try_end_b} :catch_12

    .line 1825
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mergeNetworkStatsFromMemory(Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;)Lcom/android/server/wifi/WifiScoreCard$PerNetwork;

    const/4 v0, 0x1

    .line 1826
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->changed:Z

    return-void

    :catch_12
    move-exception p0

    .line 1822
    const-string v0, "WifiScoreCard"

    const-string v1, "Failed to deserialize"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method getFrequencies(Ljava/lang/Long;)Ljava/util/List;
    .registers 11

    .line 1261
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1262
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v1}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmClock(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/Clock;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    .line 1263
    iget-object v3, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mFrequencyList:Lcom/android/server/wifi/util/LruList;

    invoke-virtual {v3}, Lcom/android/server/wifi/util/LruList;->getEntries()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_19
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_40

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    .line 1264
    iget-object v5, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mFreqTimestamp:Landroid/util/SparseLongArray;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v6

    const-wide/16 v7, 0x0

    invoke-virtual {v5, v6, v7, v8}, Landroid/util/SparseLongArray;->get(IJ)J

    move-result-wide v5

    sub-long v5, v1, v5

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    cmp-long v5, v5, v7

    if-lez v5, :cond_3c

    goto :goto_19

    .line 1267
    :cond_3c
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_19

    :cond_40
    return-object v0
.end method

.method getRecentStats()Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;
    .registers 1

    .line 1246
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mRecentStats:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    return-object p0
.end method

.method public getRxLinkBandwidthKbps()I
    .registers 3

    .line 1554
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mFilterKbps:[I

    const/4 v1, 0x1

    aget v0, v0, v1

    if-lez v0, :cond_8

    return v0

    .line 1555
    :cond_8
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->getAvgLinkBandwidthKbps(I)I

    move-result p0

    return p0
.end method

.method getStatsCurrBuild()Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;
    .registers 1

    .line 1249
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mStatsCurrBuild:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    return-object p0
.end method

.method public getTxLinkBandwidthKbps()I
    .registers 3

    .line 1546
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mFilterKbps:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    if-lez v0, :cond_8

    return v0

    .line 1547
    :cond_8
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->getAvgLinkBandwidthKbps(I)I

    move-result p0

    return p0
.end method

.method mergeNetworkStatsFromMemory(Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;)Lcom/android/server/wifi/WifiScoreCard$PerNetwork;
    .registers 6

    .line 1830
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->hasId()Z

    move-result v0

    if-eqz v0, :cond_10

    iget v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->id:I

    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->getId()I

    move-result v1

    if-eq v0, v1, :cond_10

    goto/16 :goto_90

    .line 1833
    :cond_10
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->hasRecentStats()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 1834
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->getRecentStats()Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    move-result-object v0

    .line 1835
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mRecentStats:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mergeConnectionStats(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;)V

    .line 1837
    :cond_1f
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->hasStatsCurrBuild()Z

    move-result v0

    if-eqz v0, :cond_33

    .line 1838
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->getStatsCurrBuild()Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    move-result-object v0

    .line 1839
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mStatsCurrBuild:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->clear()V

    .line 1840
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mStatsCurrBuild:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mergeConnectionStats(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;)V

    .line 1842
    :cond_33
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->hasStatsPrevBuild()Z

    move-result v0

    if-eqz v0, :cond_47

    .line 1843
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->getStatsPrevBuild()Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    move-result-object v0

    .line 1844
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mStatsPrevBuild:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->clear()V

    .line 1845
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mStatsPrevBuild:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mergeConnectionStats(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;)V

    .line 1847
    :cond_47
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->getFrequenciesList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_7d

    .line 1850
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mFrequencyList:Lcom/android/server/wifi/util/LruList;

    invoke-virtual {v0}, Lcom/android/server/wifi/util/LruList;->getEntries()Ljava/util/List;

    move-result-object v0

    .line 1851
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->getFrequenciesList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1852
    new-instance v1, Lcom/android/server/wifi/util/LruList;

    const/16 v2, 0x1e

    invoke-direct {v1, v2}, Lcom/android/server/wifi/util/LruList;-><init>(I)V

    iput-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mFrequencyList:Lcom/android/server/wifi/util/LruList;

    .line 1853
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_6d
    if-ltz v1, :cond_7d

    .line 1854
    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mFrequencyList:Lcom/android/server/wifi/util/LruList;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/util/LruList;->add(Ljava/lang/Object;)V

    add-int/lit8 v1, v1, -0x1

    goto :goto_6d

    .line 1857
    :cond_7d
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->hasBandwidthStatsAll()Z

    move-result v0

    if-eqz v0, :cond_90

    .line 1858
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->getBandwidthStatsAll()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;

    move-result-object p1

    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthStatsValue:[[[J

    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthStatsCount:[[[I

    invoke-static {v0, p1, v1, v2}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$mmergeBandwidthStatsAll(Lcom/android/server/wifi/WifiScoreCard;Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;[[[J[[[I)V

    :cond_90
    :goto_90
    return-object p0
.end method

.method toNetworkStats()Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;
    .registers 4

    .line 1785
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->finishPendingRead()V

    .line 1786
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->newBuilder()Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats$Builder;

    move-result-object v0

    .line 1787
    iget v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->id:I

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats$Builder;->setId(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats$Builder;

    .line 1788
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mRecentStats:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->toConnectionStats(Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;)Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats$Builder;->setRecentStats(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;)Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats$Builder;

    .line 1789
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mStatsCurrBuild:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->toConnectionStats(Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;)Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats$Builder;->setStatsCurrBuild(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;)Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats$Builder;

    .line 1790
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mStatsPrevBuild:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->toConnectionStats(Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;)Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats$Builder;->setStatsPrevBuild(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;)Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats$Builder;

    .line 1791
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mFrequencyList:Lcom/android/server/wifi/util/LruList;

    invoke-virtual {v1}, Lcom/android/server/wifi/util/LruList;->size()I

    move-result v1

    if-lez v1, :cond_38

    .line 1792
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mFrequencyList:Lcom/android/server/wifi/util/LruList;

    invoke-virtual {v1}, Lcom/android/server/wifi/util/LruList;->getEntries()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats$Builder;->addAllFrequencies(Ljava/lang/Iterable;)Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats$Builder;

    .line 1794
    :cond_38
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthStatsValue:[[[J

    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthStatsCount:[[[I

    invoke-static {v1, v2, p0}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$mtoBandwidthStatsAll(Lcom/android/server/wifi/WifiScoreCard;[[[J[[[I)Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats$Builder;->setBandwidthStatsAll(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;)Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats$Builder;

    .line 1796
    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 14

    .line 1173
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SSID: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1174
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->ssid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1175
    iget-wide v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mLastRssiPollTimeMs:J

    const-wide/16 v4, -0x1

    cmp-long v2, v2, v4

    if-eqz v2, :cond_23

    .line 1176
    const-string v2, " LastRssiPollTime: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1177
    iget-wide v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mLastRssiPollTimeMs:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 1179
    :cond_23
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, " LastRssiPoll: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mLastRssiPoll:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1180
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, " LastTxSpeedPoll: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mLastTxSpeedPoll:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1181
    const-string v2, "\n StatsRecent: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1182
    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mRecentStats:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "\n StatsCurr: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1183
    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mStatsCurrBuild:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "\n StatsPrev: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1184
    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mStatsPrevBuild:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1185
    const-string v2, " BandwidthStats:\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    move v3, v2

    :goto_6e
    const/4 v4, 0x2

    if-ge v3, v4, :cond_d6

    move v5, v2

    :goto_72
    if-ge v5, v4, :cond_d0

    .line 1188
    const-string v6, " avgKbps: "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v6, v2

    .line 1189
    :goto_7a
    const-string v7, " "

    const/4 v8, 0x5

    if-ge v6, v8, :cond_a8

    .line 1190
    iget-object v8, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthStatsCount:[[[I

    aget-object v8, v8, v3

    aget-object v8, v8, v5

    aget v8, v8, v6

    if-nez v8, :cond_8b

    move v8, v2

    goto :goto_96

    :cond_8b
    iget-object v9, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthStatsValue:[[[J

    aget-object v9, v9, v3

    aget-object v9, v9, v5

    aget-wide v9, v9, v6

    int-to-long v11, v8

    div-long/2addr v9, v11

    long-to-int v8, v9

    .line 1192
    :goto_96
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v6, 0x1

    goto :goto_7a

    .line 1194
    :cond_a8
    const-string v6, "\n count: "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v6, v2

    :goto_ae
    if-ge v6, v8, :cond_ca

    .line 1196
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v10, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthStatsCount:[[[I

    aget-object v10, v10, v3

    aget-object v10, v10, v5

    aget v10, v10, v6

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v6, 0x1

    goto :goto_ae

    .line 1198
    :cond_ca
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_72

    .line 1200
    :cond_d0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_6e

    .line 1202
    :cond_d6
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method updateAfterDailyDetection()V
    .registers 3

    .line 1769
    invoke-direct {p0}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->isRecentConnectionStatsSufficient()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 1770
    :cond_7
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mStatsCurrBuild:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mRecentStats:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->accumulateAll(Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;)V

    .line 1771
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mRecentStats:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->clear()V

    const/4 v0, 0x1

    .line 1772
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->changed:Z

    return-void
.end method

.method updateAfterSwBuildChange()V
    .registers 3

    .line 1777
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->finishPendingRead()V

    .line 1778
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mStatsPrevBuild:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mStatsCurrBuild:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->copy(Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;)V

    .line 1779
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mRecentStats:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->clear()V

    .line 1780
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mStatsCurrBuild:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->clear()V

    const/4 v0, 0x1

    .line 1781
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->changed:Z

    return-void
.end method

.method public updateBwMetrics([I[I)V
    .registers 6

    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x2

    if-ge v0, v1, :cond_e

    .line 1563
    aget v1, p1, v0

    aget v2, p2, v0

    invoke-direct {p0, v0, v1, v2}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->calculateError(III)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_e
    return-void
.end method

.method updateEventStats(Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;IIILcom/android/server/wifi/WifiScoreCard$IfaceInfo;)V
    .registers 15

    .line 1097
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->finishPendingRead()V

    .line 1098
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmClock(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/Clock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    .line 1099
    sget-object v2, Lcom/android/server/wifi/WifiScoreCard$1;->$SwitchMap$com$android$server$wifi$proto$WifiScoreCardProto$Event:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, v2, p1

    const/16 v2, 0xb

    const/16 v3, 0x9

    const/4 v4, 0x1

    if-eq p1, v4, :cond_c9

    const/4 v5, 0x3

    if-eq p1, v5, :cond_c0

    const/4 p3, 0x4

    const/4 v6, 0x0

    if-eq p1, p3, :cond_97

    const/4 v0, 0x6

    const/4 v1, 0x5

    const-wide/16 v7, -0x1

    if-eq p1, v1, :cond_4b

    if-eq p1, v0, :cond_2f

    const/4 p2, 0x7

    if-eq p1, p2, :cond_2f

    goto :goto_35

    .line 1155
    :cond_2f
    iget-wide p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mConnectionSessionStartTimeMs:J

    cmp-long p1, p1, v7

    if-gtz p1, :cond_36

    :goto_35
    return-void

    .line 1158
    :cond_36
    invoke-direct {p0, p5}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->handleDisconnectionAfterConnection(Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;)V

    .line 1159
    iput-wide v7, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mConnectionSessionStartTimeMs:J

    .line 1160
    iput-wide v7, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mLastRssiPollTimeMs:J

    .line 1161
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mFilterKbps:[I

    aput v6, p1, v6

    .line 1162
    aput v6, p1, v4

    const/4 p1, -0x1

    .line 1163
    iput p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthUpdateRssiDbm:I

    .line 1164
    iput p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthUpdateBandIdx:I

    .line 1165
    iput-boolean v4, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->changed:Z

    return-void

    .line 1115
    :cond_4b
    iput-wide v7, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mConnectionSessionStartTimeMs:J

    .line 1116
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/DeviceConfigFacade;->getHealthMonitorMinRssiThrDbm()I

    move-result p1

    if-lt p2, p1, :cond_94

    const/4 p1, 0x2

    if-eq p4, p1, :cond_66

    .line 1118
    iget-object p2, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mRecentStats:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    invoke-virtual {p2, v4}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->incrementCount(I)V

    .line 1119
    iget-object p2, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mRecentStats:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    invoke-virtual {p2, v3}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->incrementCount(I)V

    :cond_66
    if-eq p4, p1, :cond_8f

    if-eq p4, v5, :cond_89

    if-eq p4, p3, :cond_83

    if-eq p4, v1, :cond_7d

    if-eq p4, v0, :cond_89

    const/16 p1, 0xc

    if-eq p4, p1, :cond_75

    goto :goto_94

    .line 1133
    :cond_75
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mRecentStats:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    const/16 p2, 0xa

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->incrementCount(I)V

    goto :goto_94

    .line 1126
    :cond_7d
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mRecentStats:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    invoke-virtual {p1, p3}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->incrementCount(I)V

    goto :goto_94

    .line 1123
    :cond_83
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mRecentStats:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    invoke-virtual {p1, v5}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->incrementCount(I)V

    goto :goto_94

    .line 1130
    :cond_89
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mRecentStats:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    invoke-virtual {p1, v1}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->incrementCount(I)V

    goto :goto_94

    .line 1136
    :cond_8f
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mRecentStats:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    invoke-virtual {p1, v2}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->incrementCount(I)V

    .line 1144
    :cond_94
    :goto_94
    iput-boolean v4, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->changed:Z

    return-void

    .line 1107
    :cond_97
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, " scan rssi: "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$mlogd(Lcom/android/server/wifi/WifiScoreCard;Ljava/lang/String;)V

    .line 1108
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/DeviceConfigFacade;->getHealthMonitorMinRssiThrDbm()I

    move-result p1

    if-lt p2, p1, :cond_bb

    .line 1109
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mRecentStats:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    invoke-virtual {p1, v6}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->incrementCount(I)V

    .line 1111
    :cond_bb
    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mConnectionSessionStartTimeMs:J

    .line 1112
    iput-boolean v4, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->changed:Z

    return-void

    .line 1101
    :cond_c0
    iput p2, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mLastRssiPoll:I

    .line 1102
    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mLastRssiPollTimeMs:J

    .line 1103
    iput p3, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mLastTxSpeedPoll:I

    .line 1104
    iput-boolean v4, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->changed:Z

    return-void

    .line 1148
    :cond_c9
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mRecentStats:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    invoke-virtual {p1, v3}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->clearCount(I)V

    .line 1149
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mRecentStats:Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    invoke-virtual {p1, v2}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->clearCount(I)V

    .line 1150
    iput-boolean v4, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->changed:Z

    .line 1151
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$mlogd(Lcom/android/server/wifi/WifiScoreCard;Ljava/lang/String;)V

    return-void
.end method

.method updateLinkBandwidth(Lcom/android/server/wifi/WifiLinkLayerStats;Lcom/android/server/wifi/WifiLinkLayerStats;Lcom/android/server/wifi/ExtendedWifiInfo;JJ)V
    .registers 13

    .line 1286
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthSampleValid:[Z

    const/4 v1, 0x0

    aput-boolean v1, v0, v1

    const/4 v2, 0x1

    .line 1287
    aput-boolean v1, v0, v2

    .line 1290
    iget-wide v3, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mLastTxBytes:J

    cmp-long v0, p4, v3

    if-ltz v0, :cond_16

    iget-wide v3, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mLastRxBytes:J

    cmp-long v0, p6, v3

    if-ltz v0, :cond_16

    move v0, v2

    goto :goto_17

    :cond_16
    move v0, v1

    .line 1291
    :goto_17
    iget-boolean v3, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mLastTrafficValid:Z

    if-eqz v3, :cond_39

    if-nez v0, :cond_1e

    goto :goto_39

    .line 1300
    :cond_1e
    invoke-virtual {p0, p3}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->updateWifiInfo(Lcom/android/server/wifi/ExtendedWifiInfo;)V

    .line 1301
    invoke-direct/range {p0 .. p7}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->updateLinkBandwidthTxRxSample(Lcom/android/server/wifi/WifiLinkLayerStats;Lcom/android/server/wifi/WifiLinkLayerStats;Lcom/android/server/wifi/ExtendedWifiInfo;JJ)V

    .line 1302
    iput-wide p4, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mLastTxBytes:J

    .line 1303
    iput-wide p6, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mLastRxBytes:J

    .line 1305
    invoke-direct {p0, v1, p3}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->updateBandwidthWithFilterApplied(ILcom/android/server/wifi/ExtendedWifiInfo;)V

    .line 1306
    invoke-direct {p0, v2, p3}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->updateBandwidthWithFilterApplied(ILcom/android/server/wifi/ExtendedWifiInfo;)V

    .line 1307
    invoke-virtual {p3}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result p1

    iput p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthUpdateRssiDbm:I

    .line 1308
    iget p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandIdx:I

    iput p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandwidthUpdateBandIdx:I

    return-void

    .line 1292
    :cond_39
    :goto_39
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mLastTrafficValid:Z

    .line 1293
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "invalid traffic count tx "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p3, " last "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mLastTxBytes:J

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " rx "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p6, p7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mLastRxBytes:J

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$mlogv(Lcom/android/server/wifi/WifiScoreCard;Ljava/lang/String;)V

    .line 1295
    iput-wide p4, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mLastTxBytes:J

    .line 1296
    iput-wide p6, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mLastRxBytes:J

    return-void
.end method

.method updateWifiInfo(Lcom/android/server/wifi/ExtendedWifiInfo;)V
    .registers 4

    .line 1312
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v0

    .line 1313
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-static {v1}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$fgetmContext(Lcom/android/server/wifi/WifiScoreCard;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/android/server/wifi/util/RssiUtil;->calculateSignalLevel(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mSignalLevel:I

    const/4 v1, 0x4

    .line 1314
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mSignalLevel:I

    .line 1315
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->getBandIdx(Lcom/android/server/wifi/ExtendedWifiInfo;)I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBandIdx:I

    .line 1316
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mBssid:Ljava/lang/String;

    .line 1317
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mByteDeltaAccThr:[I

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->getByteDeltaAccThr(I)I

    move-result v1

    aput v1, p1, v0

    .line 1318
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mByteDeltaAccThr:[I

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->getByteDeltaAccThr(I)I

    move-result p0

    aput p0, p1, v0

    return-void
.end method
