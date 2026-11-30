.class public Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;
.super Ljava/lang/Object;
.source "WifiStaIfaceAidlImpl.java"

# interfaces
.implements Lcom/android/server/wifi/hal/IWifiStaIface;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mFrameworkCallback:Lcom/android/server/wifi/hal/WifiStaIface$Callback;

.field private mHalCallback:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIfaceEventCallback;

.field private mIfaceName:Ljava/lang/String;

.field private mIsGetCachedScanDataSupported:Z

.field private final mLock:Ljava/lang/Object;

.field private mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

.field private final mWifiLinkLayerAllRadiosStatsAggregationEnabled:Z

.field private mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;


# direct methods
.method static bridge synthetic -$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;)Lcom/android/server/wifi/hal/WifiStaIface$Callback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mFrameworkCallback:Lcom/android/server/wifi/hal/WifiStaIface$Callback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhalToFrameworkScanDatas(Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;I[Lcom/android/wifi/x/android/hardware/wifi/StaScanData;)[Landroid/net/wifi/WifiScanner$ScanData;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->halToFrameworkScanDatas(I[Lcom/android/wifi/x/android/hardware/wifi/StaScanData;)[Landroid/net/wifi/WifiScanner$ScanData;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhalToFrameworkScanResult(Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;Lcom/android/wifi/x/android/hardware/wifi/StaScanResult;)Landroid/net/wifi/ScanResult;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->halToFrameworkScanResult(Lcom/android/wifi/x/android/hardware/wifi/StaScanResult;)Landroid/net/wifi/ScanResult;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)V
    .registers 5

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 94
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    const/4 v0, 0x1

    .line 100
    iput-boolean v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mIsGetCachedScanDataSupported:Z

    .line 104
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    .line 105
    iput-object p2, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mContext:Landroid/content/Context;

    .line 106
    iput-object p3, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    .line 107
    new-instance p1, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl$StaIfaceEventCallback;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl$StaIfaceEventCallback;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl-IA;)V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mHalCallback:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIfaceEventCallback;

    .line 108
    iget-object p1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f020034

    .line 109
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiLinkLayerAllRadiosStatsAggregationEnabled:Z

    return-void
.end method

.method private aggregateFrameworkRadioStatsFromAidl(ILcom/android/server/wifi/WifiLinkLayerStats;Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;)V
    .registers 8

    .line 1515
    iget-boolean p0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiLinkLayerAllRadiosStatsAggregationEnabled:Z

    if-nez p0, :cond_7

    if-lez p1, :cond_7

    return-void

    .line 1519
    :cond_7
    iget p0, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time:I

    iget p1, p3, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMs:I

    add-int/2addr p0, p1

    iput p0, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time:I

    .line 1520
    iget p0, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->tx_time:I

    iget p1, p3, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->txTimeInMs:I

    add-int/2addr p0, p1

    iput p0, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->tx_time:I

    .line 1524
    iget-object p0, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->tx_time_per_level:[I

    if-nez p0, :cond_20

    .line 1525
    iget-object p0, p3, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->txTimeInMsPerLevel:[I

    array-length p0, p0

    new-array p0, p0, [I

    iput-object p0, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->tx_time_per_level:[I

    :cond_20
    const/4 p0, 0x0

    move p1, p0

    .line 1528
    :goto_22
    iget-object v0, p3, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->txTimeInMsPerLevel:[I

    array-length v1, v0

    if-ge p1, v1, :cond_36

    iget-object v1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->tx_time_per_level:[I

    array-length v2, v1

    if-ge p1, v2, :cond_36

    .line 1529
    aget v2, v1, p1

    aget v0, v0, p1

    add-int/2addr v2, v0

    aput v2, v1, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_22

    .line 1531
    :cond_36
    iget p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->rx_time:I

    iget v0, p3, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->rxTimeInMs:I

    add-int/2addr p1, v0

    iput p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->rx_time:I

    .line 1532
    iget p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_scan:I

    iget v0, p3, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMsForScan:I

    add-int/2addr p1, v0

    iput p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_scan:I

    .line 1533
    iget p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_nan_scan:I

    iget v0, p3, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMsForNanScan:I

    add-int/2addr p1, v0

    iput p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_nan_scan:I

    .line 1534
    iget p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_background_scan:I

    iget v0, p3, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMsForBgScan:I

    add-int/2addr p1, v0

    iput p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_background_scan:I

    .line 1535
    iget p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_roam_scan:I

    iget v0, p3, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMsForRoamScan:I

    add-int/2addr p1, v0

    iput p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_roam_scan:I

    .line 1536
    iget p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_pno_scan:I

    iget v0, p3, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMsForPnoScan:I

    add-int/2addr p1, v0

    iput p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_pno_scan:I

    .line 1537
    iget p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_hs20_scan:I

    iget v0, p3, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMsForHs20Scan:I

    add-int/2addr p1, v0

    iput p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_hs20_scan:I

    .line 1539
    iget-object p1, p3, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->channelStats:[Lcom/android/wifi/x/android/hardware/wifi/WifiChannelStats;

    array-length p3, p1

    :goto_6a
    if-ge p0, p3, :cond_9d

    aget-object v0, p1, p0

    .line 1540
    iget-object v1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->channelStatsMap:Landroid/util/SparseArray;

    iget-object v2, v0, Lcom/android/wifi/x/android/hardware/wifi/WifiChannelStats;->channel:Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;

    iget v2, v2, Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;->centerFreq:I

    .line 1541
    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;

    if-nez v1, :cond_8c

    .line 1543
    new-instance v1, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;-><init>()V

    .line 1544
    iget-object v2, v0, Lcom/android/wifi/x/android/hardware/wifi/WifiChannelStats;->channel:Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;

    iget v2, v2, Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;->centerFreq:I

    iput v2, v1, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->frequency:I

    .line 1545
    iget-object v3, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->channelStatsMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1547
    :cond_8c
    iget v2, v1, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->radioOnTimeMs:I

    iget v3, v0, Lcom/android/wifi/x/android/hardware/wifi/WifiChannelStats;->onTimeInMs:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->radioOnTimeMs:I

    .line 1548
    iget v2, v1, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->ccaBusyTimeMs:I

    iget v0, v0, Lcom/android/wifi/x/android/hardware/wifi/WifiChannelStats;->ccaBusyTimeInMs:I

    add-int/2addr v2, v0

    iput v2, v1, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->ccaBusyTimeMs:I

    add-int/lit8 p0, p0, 0x1

    goto :goto_6a

    .line 1550
    :cond_9d
    iget p0, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->numRadios:I

    add-int/lit8 p0, p0, 0x1

    iput p0, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->numRadios:I

    return-void
.end method

.method private aidlToFrameworkCachedScanResults([Lcom/android/wifi/x/android/hardware/wifi/CachedScanResult;)[Landroid/net/wifi/ScanResult;
    .registers 8

    const/4 v0, 0x0

    if-nez p1, :cond_6

    .line 1163
    new-array p0, v0, [Landroid/net/wifi/ScanResult;

    return-object p0

    .line 1164
    :cond_6
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1165
    array-length v2, p1

    move v3, v0

    :goto_d
    if-ge v3, v2, :cond_25

    aget-object v4, p1, v3

    .line 1166
    invoke-direct {p0, v4}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->halToFrameworkCachedScanResult(Lcom/android/wifi/x/android/hardware/wifi/CachedScanResult;)Landroid/net/wifi/ScanResult;

    move-result-object v4

    if-nez v4, :cond_1f

    .line 1168
    const-string v4, "WifiStaIfaceAidlImpl"

    const-string v5, "aidlToFrameworkCachedScanResults: unable to convert aidl to framework scan result!"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_22

    .line 1172
    :cond_1f
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_22
    add-int/lit8 v3, v3, 0x1

    goto :goto_d

    .line 1174
    :cond_25
    new-array p0, v0, [Landroid/net/wifi/ScanResult;

    invoke-interface {v1, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroid/net/wifi/ScanResult;

    return-object p0
.end method

.method private aidlToFrameworkScanResults([Lcom/android/wifi/x/android/hardware/wifi/StaScanResult;)[Landroid/net/wifi/ScanResult;
    .registers 8

    const/4 v0, 0x0

    if-eqz p1, :cond_27

    .line 1082
    array-length v1, p1

    if-nez v1, :cond_7

    goto :goto_27

    .line 1083
    :cond_7
    array-length v1, p1

    new-array v1, v1, [Landroid/net/wifi/ScanResult;

    .line 1085
    array-length v2, p1

    move v3, v0

    :goto_c
    if-ge v0, v2, :cond_26

    aget-object v4, p1, v0

    .line 1086
    invoke-direct {p0, v4}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->halToFrameworkScanResult(Lcom/android/wifi/x/android/hardware/wifi/StaScanResult;)Landroid/net/wifi/ScanResult;

    move-result-object v4

    if-nez v4, :cond_1e

    .line 1088
    const-string v4, "WifiStaIfaceAidlImpl"

    const-string v5, "halToFrameworkScanResults: unable to convert hidl to framework scan result!"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_23

    :cond_1e
    add-int/lit8 v5, v3, 0x1

    .line 1092
    aput-object v4, v1, v3

    move v3, v5

    :goto_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_26
    return-object v1

    .line 1082
    :cond_27
    :goto_27
    new-array p0, v0, [Landroid/net/wifi/ScanResult;

    return-object p0
.end method

.method private checkIfaceAndLogFailure(Ljava/lang/String;)Z
    .registers 3

    .line 1659
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    if-nez p0, :cond_1e

    .line 1660
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Unable to call "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " because iface is null."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiStaIfaceAidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_1e
    const/4 p0, 0x1

    return p0
.end method

.method private static frameworkToHalBackgroundScanParams(Lcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;)Lcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanParameters;
    .registers 6

    .line 1568
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanParameters;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanParameters;-><init>()V

    .line 1569
    iget v1, p0, Lcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;->basePeriodInMs:I

    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanParameters;->basePeriodInMs:I

    .line 1570
    iget v1, p0, Lcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;->maxApPerScan:I

    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanParameters;->maxApPerScan:I

    .line 1571
    iget v1, p0, Lcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;->reportThresholdPercent:I

    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanParameters;->reportThresholdPercent:I

    .line 1572
    iget v1, p0, Lcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;->reportThresholdNumScans:I

    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanParameters;->reportThresholdNumScans:I

    .line 1573
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;->buckets:Ljava/util/List;

    const/4 v2, 0x0

    if-eqz v1, :cond_1f

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    goto :goto_20

    :cond_1f
    move v1, v2

    .line 1574
    :goto_20
    new-array v3, v1, [Lcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanBucketParameters;

    iput-object v3, v0, Lcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanParameters;->buckets:[Lcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanBucketParameters;

    .line 1575
    iget-object v3, p0, Lcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;->buckets:Ljava/util/List;

    if-eqz v3, :cond_3d

    :goto_28
    if-ge v2, v1, :cond_3d

    .line 1577
    iget-object v3, v0, Lcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanParameters;->buckets:[Lcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanBucketParameters;

    iget-object v4, p0, Lcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;->buckets:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/WifiNative$BucketSettings;

    invoke-static {v4}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->frameworkToHalBucketParams(Lcom/android/server/wifi/WifiNative$BucketSettings;)Lcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanBucketParameters;

    move-result-object v4

    aput-object v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_28

    :cond_3d
    return-object v0
.end method

.method private static frameworkToHalBucketParams(Lcom/android/server/wifi/WifiNative$BucketSettings;)Lcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanBucketParameters;
    .registers 5

    .line 1585
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanBucketParameters;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanBucketParameters;-><init>()V

    .line 1586
    iget v1, p0, Lcom/android/server/wifi/WifiNative$BucketSettings;->bucket:I

    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanBucketParameters;->bucketIdx:I

    .line 1587
    iget v1, p0, Lcom/android/server/wifi/WifiNative$BucketSettings;->band:I

    invoke-static {v1}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->frameworkToHalWifiBand(I)I

    move-result v1

    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanBucketParameters;->band:I

    .line 1588
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative$BucketSettings;->channels:[Lcom/android/server/wifi/WifiNative$ChannelSettings;

    const/4 v2, 0x0

    if-eqz v1, :cond_18

    array-length v3, v1

    goto :goto_19

    :cond_18
    move v3, v2

    .line 1589
    :goto_19
    new-array v3, v3, [I

    iput-object v3, v0, Lcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanBucketParameters;->frequencies:[I

    if-eqz v1, :cond_2f

    .line 1591
    :goto_1f
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative$BucketSettings;->channels:[Lcom/android/server/wifi/WifiNative$ChannelSettings;

    array-length v3, v1

    if-ge v2, v3, :cond_2f

    .line 1592
    iget-object v3, v0, Lcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanBucketParameters;->frequencies:[I

    aget-object v1, v1, v2

    iget v1, v1, Lcom/android/server/wifi/WifiNative$ChannelSettings;->frequency:I

    aput v1, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1f

    .line 1595
    :cond_2f
    iget v1, p0, Lcom/android/server/wifi/WifiNative$BucketSettings;->period_ms:I

    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanBucketParameters;->periodInMs:I

    .line 1596
    iget v1, p0, Lcom/android/server/wifi/WifiNative$BucketSettings;->report_events:I

    invoke-static {v1}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->frameworkToHalReportSchemeMask(I)I

    move-result v1

    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanBucketParameters;->eventReportScheme:I

    .line 1597
    iget v1, p0, Lcom/android/server/wifi/WifiNative$BucketSettings;->max_period_ms:I

    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanBucketParameters;->exponentialMaxPeriodInMs:I

    const/4 v1, 0x2

    .line 1602
    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanBucketParameters;->exponentialBase:I

    .line 1603
    iget p0, p0, Lcom/android/server/wifi/WifiNative$BucketSettings;->step_count:I

    iput p0, v0, Lcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanBucketParameters;->exponentialStepCount:I

    return-object v0
.end method

.method private static frameworkToHalReportSchemeMask(I)I
    .registers 4

    .line 1644
    new-instance v0, Lcom/android/server/wifi/util/BitMask;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/util/BitMask;-><init>(I)V

    const/4 v1, 0x1

    .line 1645
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/util/BitMask;->testAndClear(I)Z

    move-result v1

    const/4 v2, 0x2

    .line 1648
    invoke-virtual {v0, v2}, Lcom/android/server/wifi/util/BitMask;->testAndClear(I)Z

    move-result v2

    if-eqz v2, :cond_13

    or-int/lit8 v1, v1, 0x2

    :cond_13
    const/4 v2, 0x4

    .line 1651
    invoke-virtual {v0, v2}, Lcom/android/server/wifi/util/BitMask;->testAndClear(I)Z

    move-result v2

    if-eqz v2, :cond_1c

    or-int/lit8 v1, v1, 0x4

    .line 1654
    :cond_1c
    iget v0, v0, Lcom/android/server/wifi/util/BitMask;->value:I

    if-nez v0, :cond_21

    return v1

    :cond_21
    const-string v0, "bad "

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0
.end method

.method private static frameworkToHalRoamingMode(I)B
    .registers 2

    if-eqz p0, :cond_11

    const/4 v0, 0x1

    if-eq p0, v0, :cond_10

    const/4 v0, 0x2

    if-ne p0, v0, :cond_9

    return v0

    .line 780
    :cond_9
    const-string v0, "frameworkToHalRoamingMode Invalid mode: "

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    :cond_10
    return v0

    :cond_11
    const/4 p0, 0x0

    return p0
.end method

.method private static frameworkToHalStaRoamingConfig(Ljava/util/List;Ljava/util/List;)Lcom/android/wifi/x/android/hardware/wifi/StaRoamingConfig;
    .registers 7

    .line 1191
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/StaRoamingConfig;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/StaRoamingConfig;-><init>()V

    .line 1192
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Lcom/android/wifi/x/android/hardware/wifi/MacAddress;

    iput-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/StaRoamingConfig;->bssidBlocklist:[Lcom/android/wifi/x/android/hardware/wifi/MacAddress;

    .line 1193
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Lcom/android/wifi/x/android/hardware/wifi/Ssid;

    iput-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/StaRoamingConfig;->ssidAllowlist:[Lcom/android/wifi/x/android/hardware/wifi/Ssid;

    const/4 v1, 0x0

    move v2, v1

    .line 1194
    :goto_17
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_35

    .line 1195
    new-instance v3, Lcom/android/wifi/x/android/hardware/wifi/MacAddress;

    invoke-direct {v3}, Lcom/android/wifi/x/android/hardware/wifi/MacAddress;-><init>()V

    .line 1196
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/MacAddress;

    invoke-virtual {v4}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object v4

    iput-object v4, v3, Lcom/android/wifi/x/android/hardware/wifi/MacAddress;->data:[B

    .line 1197
    iget-object v4, v0, Lcom/android/wifi/x/android/hardware/wifi/StaRoamingConfig;->bssidBlocklist:[Lcom/android/wifi/x/android/hardware/wifi/MacAddress;

    aput-object v3, v4, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    .line 1199
    :cond_35
    :goto_35
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    if-ge v1, p0, :cond_4f

    .line 1200
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/Ssid;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/Ssid;-><init>()V

    .line 1201
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/Ssid;->data:[B

    .line 1202
    iget-object v2, v0, Lcom/android/wifi/x/android/hardware/wifi/StaRoamingConfig;->ssidAllowlist:[Lcom/android/wifi/x/android/hardware/wifi/Ssid;

    aput-object p0, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_35

    :cond_4f
    return-object v0
.end method

.method private static frameworkToHalStaRoamingState(I)B
    .registers 3

    if-eqz p0, :cond_1b

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1a

    .line 1560
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid firmware roaming state enum: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiStaIfaceAidlImpl"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :cond_1a
    return v0

    :cond_1b
    const/4 p0, 0x0

    return p0
.end method

.method private static frameworkToHalWifiBand(I)I
    .registers 2

    if-eqz p0, :cond_35

    const/4 v0, 0x1

    if-eq p0, v0, :cond_34

    const/4 v0, 0x2

    if-eq p0, v0, :cond_34

    const/4 v0, 0x3

    if-eq p0, v0, :cond_34

    const/4 v0, 0x4

    if-eq p0, v0, :cond_34

    const/4 v0, 0x6

    if-eq p0, v0, :cond_34

    const/4 v0, 0x7

    if-eq p0, v0, :cond_34

    const/16 v0, 0x8

    if-eq p0, v0, :cond_34

    const/16 v0, 0xb

    if-eq p0, v0, :cond_34

    const/16 v0, 0x1b

    if-eq p0, v0, :cond_34

    const/16 v0, 0x1f

    if-eq p0, v0, :cond_34

    const/16 v0, 0xf

    if-eq p0, v0, :cond_34

    const/16 v0, 0x10

    if-ne p0, v0, :cond_2d

    return v0

    .line 1637
    :cond_2d
    const-string v0, "bad band "

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    :cond_34
    return v0

    :cond_35
    const/4 p0, 0x0

    return p0
.end method

.method private halToFrameworkCachedScanData(Lcom/android/wifi/x/android/hardware/wifi/CachedScanData;)Landroid/net/wifi/WifiScanner$ScanData;
    .registers 8

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 1179
    :cond_4
    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/CachedScanData;->cachedScanResults:[Lcom/android/wifi/x/android/hardware/wifi/CachedScanResult;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->aidlToFrameworkCachedScanResults([Lcom/android/wifi/x/android/hardware/wifi/CachedScanResult;)[Landroid/net/wifi/ScanResult;

    move-result-object v5

    .line 1183
    new-instance v0, Landroid/net/wifi/WifiScanner$ScanData;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct/range {v0 .. v5}, Landroid/net/wifi/WifiScanner$ScanData;-><init>(IIII[Landroid/net/wifi/ScanResult;)V

    return-object v0
.end method

.method private halToFrameworkCachedScanResult(Lcom/android/wifi/x/android/hardware/wifi/CachedScanResult;)Landroid/net/wifi/ScanResult;
    .registers 5

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 1140
    :cond_4
    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/CachedScanResult;->ssid:[B

    invoke-static {v1}, Landroid/net/wifi/WifiSsid;->fromBytes([B)Landroid/net/wifi/WifiSsid;

    move-result-object v1

    .line 1143
    :try_start_a
    iget-object v2, p1, Lcom/android/wifi/x/android/hardware/wifi/CachedScanResult;->bssid:[B

    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v0
    :try_end_14
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_14} :catch_46

    .line 1148
    new-instance v2, Landroid/net/wifi/ScanResult;

    invoke-direct {v2}, Landroid/net/wifi/ScanResult;-><init>()V

    .line 1149
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    invoke-virtual {p0, v1, v0}, Lcom/android/server/wifi/SsidTranslator;->getTranslatedSsidAndRecordBssidCharset(Landroid/net/wifi/WifiSsid;Landroid/net/MacAddress;)Landroid/net/wifi/WifiSsid;

    move-result-object p0

    invoke-virtual {v2, p0}, Landroid/net/wifi/ScanResult;->setWifiSsid(Landroid/net/wifi/WifiSsid;)V

    .line 1151
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v2, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    .line 1152
    iget p0, p1, Lcom/android/wifi/x/android/hardware/wifi/CachedScanResult;->rssiDbm:I

    iput p0, v2, Landroid/net/wifi/ScanResult;->level:I

    .line 1153
    iget p0, p1, Lcom/android/wifi/x/android/hardware/wifi/CachedScanResult;->frequencyMhz:I

    iput p0, v2, Landroid/net/wifi/ScanResult;->frequency:I

    .line 1154
    iget-wide v0, p1, Lcom/android/wifi/x/android/hardware/wifi/CachedScanResult;->timeStampInUs:J

    iput-wide v0, v2, Landroid/net/wifi/ScanResult;->timestamp:J

    .line 1155
    iget p0, p1, Lcom/android/wifi/x/android/hardware/wifi/CachedScanResult;->channelWidthMhz:I

    .line 1156
    invoke-static {p0}, Lcom/android/server/wifi/util/HalAidlUtil;->getChannelBandwidthFromHal(I)I

    move-result p0

    iput p0, v2, Landroid/net/wifi/ScanResult;->channelWidth:I

    .line 1157
    iget p0, p1, Lcom/android/wifi/x/android/hardware/wifi/CachedScanResult;->preambleType:I

    .line 1158
    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->wifiRatePreambleToWifiStandard(I)I

    move-result p0

    .line 1157
    invoke-virtual {v2, p0}, Landroid/net/wifi/ScanResult;->setWifiStandard(I)V

    return-object v2

    :catch_46
    move-exception p0

    .line 1145
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Failed to get BSSID of scan result: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiStaIfaceAidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method private static halToFrameworkLinkState(I)I
    .registers 2

    .line 0
    const/4 v0, 0x1

    if-eq p0, v0, :cond_8

    const/4 v0, 0x2

    if-eq p0, v0, :cond_8

    const/4 p0, 0x0

    return p0

    :cond_8
    return v0
.end method

.method private static halToFrameworkPktFateFrameType(I)B
    .registers 2

    if-eqz p0, :cond_11

    const/4 v0, 0x1

    if-eq p0, v0, :cond_10

    const/4 v0, 0x2

    if-ne p0, v0, :cond_9

    return v0

    .line 1216
    :cond_9
    const-string v0, "bad "

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    :cond_10
    return v0

    :cond_11
    const/4 p0, 0x0

    return p0
.end method

.method private static halToFrameworkRxPktFate(I)B
    .registers 2

    packed-switch p0, :pswitch_data_24

    .line 1245
    const-string v0, "bad "

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    :pswitch_a
    const/16 p0, 0xa

    return p0

    :pswitch_d
    const/16 p0, 0x9

    return p0

    :pswitch_10
    const/16 p0, 0x8

    return p0

    :pswitch_13
    const/4 p0, 0x7

    return p0

    :pswitch_15
    const/4 p0, 0x6

    return p0

    :pswitch_17
    const/4 p0, 0x5

    return p0

    :pswitch_19
    const/4 p0, 0x4

    return p0

    :pswitch_1b
    const/4 p0, 0x3

    return p0

    :pswitch_1d
    const/4 p0, 0x2

    return p0

    :pswitch_1f
    const/4 p0, 0x1

    return p0

    :pswitch_21
    const/4 p0, 0x0

    return p0

    nop

    :pswitch_data_24
    .packed-switch 0x0
        :pswitch_21
        :pswitch_1f
        :pswitch_1d
        :pswitch_1b
        :pswitch_19
        :pswitch_17
        :pswitch_15
        :pswitch_13
        :pswitch_10
        :pswitch_d
        :pswitch_a
    .end packed-switch
.end method

.method private static halToFrameworkScanDataFlags(I)I
    .registers 2

    .line 0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_4

    return v0

    :cond_4
    const/4 p0, 0x0

    return p0
.end method

.method private halToFrameworkScanDatas(I[Lcom/android/wifi/x/android/hardware/wifi/StaScanData;)[Landroid/net/wifi/WifiScanner$ScanData;
    .registers 15

    const/4 v0, 0x0

    if-eqz p2, :cond_2e

    .line 1106
    array-length v1, p2

    if-nez v1, :cond_7

    goto :goto_2e

    .line 1107
    :cond_7
    array-length v1, p2

    new-array v1, v1, [Landroid/net/wifi/WifiScanner$ScanData;

    .line 1109
    array-length v2, p2

    move v3, v0

    :goto_c
    if-ge v0, v2, :cond_2d

    aget-object v4, p2, v0

    .line 1110
    iget v5, v4, Lcom/android/wifi/x/android/hardware/wifi/StaScanData;->flags:I

    invoke-static {v5}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->halToFrameworkScanDataFlags(I)I

    move-result v8

    .line 1111
    iget-object v5, v4, Lcom/android/wifi/x/android/hardware/wifi/StaScanData;->results:[Lcom/android/wifi/x/android/hardware/wifi/StaScanResult;

    invoke-direct {p0, v5}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->aidlToFrameworkScanResults([Lcom/android/wifi/x/android/hardware/wifi/StaScanResult;)[Landroid/net/wifi/ScanResult;

    move-result-object v11

    add-int/lit8 v5, v3, 0x1

    .line 1112
    new-instance v6, Landroid/net/wifi/WifiScanner$ScanData;

    iget v9, v4, Lcom/android/wifi/x/android/hardware/wifi/StaScanData;->bucketsScanned:I

    const/4 v10, 0x0

    move v7, p1

    invoke-direct/range {v6 .. v11}, Landroid/net/wifi/WifiScanner$ScanData;-><init>(IIII[Landroid/net/wifi/ScanResult;)V

    aput-object v6, v1, v3

    add-int/lit8 v0, v0, 0x1

    move v3, v5

    goto :goto_c

    :cond_2d
    return-object v1

    .line 1106
    :cond_2e
    :goto_2e
    new-array p0, v0, [Landroid/net/wifi/WifiScanner$ScanData;

    return-object p0
.end method

.method private halToFrameworkScanResult(Lcom/android/wifi/x/android/hardware/wifi/StaScanResult;)Landroid/net/wifi/ScanResult;
    .registers 5

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 1063
    :cond_4
    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/StaScanResult;->ssid:[B

    invoke-static {v1}, Landroid/net/wifi/WifiSsid;->fromBytes([B)Landroid/net/wifi/WifiSsid;

    move-result-object v1

    .line 1066
    :try_start_a
    iget-object v2, p1, Lcom/android/wifi/x/android/hardware/wifi/StaScanResult;->bssid:[B

    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v0
    :try_end_14
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_14} :catch_35

    .line 1071
    new-instance v2, Landroid/net/wifi/ScanResult;

    invoke-direct {v2}, Landroid/net/wifi/ScanResult;-><init>()V

    .line 1072
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    invoke-virtual {p0, v1, v0}, Lcom/android/server/wifi/SsidTranslator;->getTranslatedSsidAndRecordBssidCharset(Landroid/net/wifi/WifiSsid;Landroid/net/MacAddress;)Landroid/net/wifi/WifiSsid;

    move-result-object p0

    invoke-virtual {v2, p0}, Landroid/net/wifi/ScanResult;->setWifiSsid(Landroid/net/wifi/WifiSsid;)V

    .line 1074
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v2, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    .line 1075
    iget p0, p1, Lcom/android/wifi/x/android/hardware/wifi/StaScanResult;->rssi:I

    iput p0, v2, Landroid/net/wifi/ScanResult;->level:I

    .line 1076
    iget p0, p1, Lcom/android/wifi/x/android/hardware/wifi/StaScanResult;->frequency:I

    iput p0, v2, Landroid/net/wifi/ScanResult;->frequency:I

    .line 1077
    iget-wide p0, p1, Lcom/android/wifi/x/android/hardware/wifi/StaScanResult;->timeStampInUs:J

    iput-wide p0, v2, Landroid/net/wifi/ScanResult;->timestamp:J

    return-object v2

    :catch_35
    move-exception p0

    .line 1068
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Failed to get BSSID of scan result: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiStaIfaceAidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method protected static halToFrameworkStaFeatureSet(J)Ljava/util/BitSet;
    .registers 5

    .line 1282
    new-instance v0, Ljava/util/BitSet;

    invoke-direct {v0}, Ljava/util/BitSet;-><init>()V

    const-wide/16 v1, 0x100

    .line 1283
    invoke-static {p0, p1, v1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->hasCapability(JJ)Z

    move-result v1

    if-eqz v1, :cond_11

    const/4 v1, 0x2

    .line 1285
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    :cond_11
    const-wide/16 v1, 0x2

    .line 1287
    invoke-static {p0, p1, v1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->hasCapability(JJ)Z

    move-result v1

    if-eqz v1, :cond_1d

    const/4 v1, 0x5

    .line 1289
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    :cond_1d
    const-wide/16 v1, 0x200

    .line 1291
    invoke-static {p0, p1, v1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->hasCapability(JJ)Z

    move-result v1

    if-eqz v1, :cond_2a

    const/16 v1, 0xa

    .line 1293
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    :cond_2a
    const-wide/16 v1, 0x400

    .line 1295
    invoke-static {p0, p1, v1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->hasCapability(JJ)Z

    move-result v1

    if-eqz v1, :cond_37

    const/16 v1, 0xc

    .line 1297
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    :cond_37
    const-wide/16 v1, 0x800

    .line 1299
    invoke-static {p0, p1, v1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->hasCapability(JJ)Z

    move-result v1

    if-eqz v1, :cond_44

    const/16 v1, 0xd

    .line 1301
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    :cond_44
    const-wide/16 v1, 0x4

    .line 1303
    invoke-static {p0, p1, v1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->hasCapability(JJ)Z

    move-result v1

    if-eqz v1, :cond_51

    const/16 v1, 0x10

    .line 1305
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    :cond_51
    const-wide/16 v1, 0x8

    .line 1307
    invoke-static {p0, p1, v1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->hasCapability(JJ)Z

    move-result v1

    if-eqz v1, :cond_5e

    const/16 v1, 0x13

    .line 1309
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    :cond_5e
    const-wide/16 v1, 0x2000

    .line 1311
    invoke-static {p0, p1, v1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->hasCapability(JJ)Z

    move-result v1

    if-eqz v1, :cond_6b

    const/16 v1, 0x14

    .line 1313
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    :cond_6b
    const-wide/16 v1, 0x1000

    .line 1315
    invoke-static {p0, p1, v1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->hasCapability(JJ)Z

    move-result v1

    if-eqz v1, :cond_78

    const/16 v1, 0x15

    .line 1317
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    :cond_78
    const-wide/16 v1, 0x10

    .line 1319
    invoke-static {p0, p1, v1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->hasCapability(JJ)Z

    move-result v1

    if-eqz v1, :cond_85

    const/16 v1, 0x17

    .line 1321
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    :cond_85
    const-wide/16 v1, 0x20

    .line 1323
    invoke-static {p0, p1, v1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->hasCapability(JJ)Z

    move-result v1

    if-eqz v1, :cond_92

    const/16 v1, 0x18

    .line 1325
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    :cond_92
    const-wide/16 v1, 0x40

    .line 1327
    invoke-static {p0, p1, v1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->hasCapability(JJ)Z

    move-result v1

    if-eqz v1, :cond_9f

    const/16 v1, 0x19

    .line 1329
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    :cond_9f
    const-wide/16 v1, 0x4000

    .line 1331
    invoke-static {p0, p1, v1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->hasCapability(JJ)Z

    move-result p0

    if-eqz p0, :cond_ac

    const/16 p0, 0x3d

    .line 1333
    invoke-virtual {v0, p0}, Ljava/util/BitSet;->set(I)V

    :cond_ac
    return-object v0
.end method

.method private static halToFrameworkTxPktFate(I)B
    .registers 2

    packed-switch p0, :pswitch_data_20

    .line 1272
    const-string v0, "bad "

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    :pswitch_a
    const/16 p0, 0x9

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

    :pswitch_1e
    const/4 p0, 0x0

    return p0

    :pswitch_data_20
    .packed-switch 0x0
        :pswitch_1e
        :pswitch_1c
        :pswitch_1a
        :pswitch_18
        :pswitch_16
        :pswitch_14
        :pswitch_12
        :pswitch_10
        :pswitch_d
        :pswitch_a
    .end packed-switch
.end method

.method private handleIllegalArgumentException(Ljava/lang/IllegalArgumentException;Ljava/lang/String;)V
    .registers 3

    .line 1677
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with illegal argument exception: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiStaIfaceAidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x0

    .line 1667
    iput-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    .line 1668
    iput-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mIfaceName:Ljava/lang/String;

    .line 1669
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with remote exception: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiStaIfaceAidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V
    .registers 3

    .line 1673
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with service-specific exception: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiStaIfaceAidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static hasCapability(JJ)Z
    .registers 4

    .line 0
    and-long/2addr p0, p2

    const-wide/16 p2, 0x0

    cmp-long p0, p0, p2

    if-eqz p0, :cond_9

    const/4 p0, 0x1

    return p0

    :cond_9
    const/4 p0, 0x0

    return p0
.end method

.method private static setFrameworkPerRadioStatsFromAidl(Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;)V
    .registers 9

    .line 1482
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->radioId:I

    iput v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->radio_id:I

    .line 1483
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMs:I

    iput v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->on_time:I

    .line 1484
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->txTimeInMs:I

    iput v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->tx_time:I

    .line 1485
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->rxTimeInMs:I

    iput v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->rx_time:I

    .line 1486
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMsForScan:I

    iput v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->on_time_scan:I

    .line 1487
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMsForNanScan:I

    iput v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->on_time_nan_scan:I

    .line 1488
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMsForBgScan:I

    iput v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->on_time_background_scan:I

    .line 1489
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMsForRoamScan:I

    iput v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->on_time_roam_scan:I

    .line 1490
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMsForPnoScan:I

    iput v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->on_time_pno_scan:I

    .line 1491
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMsForHs20Scan:I

    iput v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->on_time_hs20_scan:I

    .line 1492
    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->txTimeInMsPerLevel:[I

    const/4 v1, 0x0

    if-eqz v0, :cond_44

    array-length v2, v0

    if-lez v2, :cond_44

    .line 1494
    array-length v0, v0

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->tx_time_in_ms_per_level:[I

    move v0, v1

    .line 1495
    :goto_36
    iget-object v2, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->txTimeInMsPerLevel:[I

    array-length v3, v2

    if-ge v0, v3, :cond_44

    .line 1496
    iget-object v3, p0, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->tx_time_in_ms_per_level:[I

    aget v2, v2, v0

    aput v2, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_36

    .line 1500
    :cond_44
    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->channelStats:[Lcom/android/wifi/x/android/hardware/wifi/WifiChannelStats;

    array-length v0, p1

    :goto_47
    if-ge v1, v0, :cond_72

    aget-object v2, p1, v1

    .line 1501
    new-instance v3, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;

    invoke-direct {v3}, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;-><init>()V

    .line 1503
    iget-object v4, v2, Lcom/android/wifi/x/android/hardware/wifi/WifiChannelStats;->channel:Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;

    iget v5, v4, Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;->centerFreq:I

    iput v5, v3, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->frequency:I

    .line 1504
    iget v6, v4, Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;->centerFreq0:I

    iput v6, v3, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->frequencyFirstSegment:I

    .line 1505
    iget v6, v4, Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;->centerFreq1:I

    iput v6, v3, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->frequencySecondSegment:I

    .line 1506
    iget v4, v4, Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;->width:I

    iput v4, v3, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->channelWidth:I

    .line 1507
    iget v4, v2, Lcom/android/wifi/x/android/hardware/wifi/WifiChannelStats;->onTimeInMs:I

    iput v4, v3, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->radioOnTimeMs:I

    .line 1508
    iget v2, v2, Lcom/android/wifi/x/android/hardware/wifi/WifiChannelStats;->ccaBusyTimeInMs:I

    iput v2, v3, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->ccaBusyTimeMs:I

    .line 1509
    iget-object v2, p0, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->channelStatsMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v5, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_47

    :cond_72
    return-void
.end method

.method private static setIfaceStats(Lcom/android/server/wifi/WifiLinkLayerStats;Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceStats;)V
    .registers 6

    if-eqz p1, :cond_1b

    .line 1352
    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceStats;->links:[Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;

    if-nez p1, :cond_7

    goto :goto_1b

    .line 1353
    :cond_7
    array-length v0, p1

    new-array v0, v0, [Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;

    iput-object v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->links:[Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;

    .line 1354
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_f
    if-ge v1, v0, :cond_1b

    aget-object v3, p1, v1

    .line 1355
    invoke-static {p0, v3, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->setIfaceStatsPerLinkFromAidl(Lcom/android/server/wifi/WifiLinkLayerStats;Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;I)V

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :cond_1b
    :goto_1b
    return-void
.end method

.method private static setIfaceStatsPerLinkFromAidl(Lcom/android/server/wifi/WifiLinkLayerStats;Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;I)V
    .registers 13

    if-nez p1, :cond_4

    goto/16 :goto_147

    .line 1375
    :cond_4
    iget-object v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->links:[Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;

    new-instance v1, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;-><init>()V

    aput-object v1, v0, p2

    .line 1376
    iget-object v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->links:[Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;

    aget-object v0, v0, p2

    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->linkId:I

    iput v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->link_id:I

    .line 1377
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->state:I

    invoke-static {v1}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->halToFrameworkLinkState(I)I

    move-result v1

    iput v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->state:I

    .line 1378
    iget-object v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->links:[Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;

    aget-object v0, v0, p2

    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->radioId:I

    iput v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->radio_id:I

    .line 1379
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->frequencyMhz:I

    iput v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->frequencyMhz:I

    .line 1380
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->beaconRx:I

    iput v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->beacon_rx:I

    .line 1381
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->avgRssiMgmt:I

    iput v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->rssi_mgmt:I

    .line 1384
    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->wmeBePktStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;

    iget-wide v2, v1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;->rxMpdu:J

    iput-wide v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->rxmpdu_be:J

    .line 1385
    iget-wide v2, v1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;->txMpdu:J

    iput-wide v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->txmpdu_be:J

    .line 1386
    iget-wide v2, v1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;->lostMpdu:J

    iput-wide v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->lostmpdu_be:J

    .line 1387
    iget-wide v1, v1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;->retries:J

    iput-wide v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->retries_be:J

    .line 1389
    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->wmeBkPktStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;

    iget-wide v2, v1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;->rxMpdu:J

    iput-wide v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->rxmpdu_bk:J

    .line 1390
    iget-wide v2, v1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;->txMpdu:J

    iput-wide v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->txmpdu_bk:J

    .line 1391
    iget-wide v2, v1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;->lostMpdu:J

    iput-wide v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->lostmpdu_bk:J

    .line 1392
    iget-wide v1, v1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;->retries:J

    iput-wide v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->retries_bk:J

    .line 1394
    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->wmeViPktStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;

    iget-wide v2, v1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;->rxMpdu:J

    iput-wide v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->rxmpdu_vi:J

    .line 1395
    iget-wide v2, v1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;->txMpdu:J

    iput-wide v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->txmpdu_vi:J

    .line 1396
    iget-wide v2, v1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;->lostMpdu:J

    iput-wide v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->lostmpdu_vi:J

    .line 1397
    iget-wide v1, v1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;->retries:J

    iput-wide v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->retries_vi:J

    .line 1399
    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->wmeVoPktStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;

    iget-wide v2, v1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;->rxMpdu:J

    iput-wide v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->rxmpdu_vo:J

    .line 1400
    iget-wide v2, v1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;->txMpdu:J

    iput-wide v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->txmpdu_vo:J

    .line 1401
    iget-wide v2, v1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;->lostMpdu:J

    iput-wide v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->lostmpdu_vo:J

    .line 1402
    iget-wide v1, v1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;->retries:J

    iput-wide v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->retries_vo:J

    .line 1404
    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->wmeBeContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;

    iget v2, v1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMinInUsec:I

    int-to-long v2, v2

    iput-wide v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMinBeInUsec:J

    .line 1406
    iget v2, v1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMaxInUsec:I

    int-to-long v2, v2

    iput-wide v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMaxBeInUsec:J

    .line 1408
    iget v2, v1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;->contentionTimeAvgInUsec:I

    int-to-long v2, v2

    iput-wide v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeAvgBeInUsec:J

    .line 1410
    iget v1, v1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;->contentionNumSamples:I

    int-to-long v1, v1

    iput-wide v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionNumSamplesBe:J

    .line 1413
    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->wmeBkContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;

    iget v2, v1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMinInUsec:I

    int-to-long v2, v2

    iput-wide v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMinBkInUsec:J

    .line 1415
    iget v2, v1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMaxInUsec:I

    int-to-long v2, v2

    iput-wide v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMaxBkInUsec:J

    .line 1417
    iget v2, v1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;->contentionTimeAvgInUsec:I

    int-to-long v2, v2

    iput-wide v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeAvgBkInUsec:J

    .line 1419
    iget v1, v1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;->contentionNumSamples:I

    int-to-long v1, v1

    iput-wide v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionNumSamplesBk:J

    .line 1422
    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->wmeViContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;

    iget v2, v1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMinInUsec:I

    int-to-long v2, v2

    iput-wide v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMinViInUsec:J

    .line 1424
    iget v2, v1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMaxInUsec:I

    int-to-long v2, v2

    iput-wide v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMaxViInUsec:J

    .line 1426
    iget v2, v1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;->contentionTimeAvgInUsec:I

    int-to-long v2, v2

    iput-wide v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeAvgViInUsec:J

    .line 1428
    iget v1, v1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;->contentionNumSamples:I

    int-to-long v1, v1

    iput-wide v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionNumSamplesVi:J

    .line 1431
    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->wmeVoContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;

    iget v2, v1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMinInUsec:I

    int-to-long v2, v2

    iput-wide v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMinVoInUsec:J

    .line 1433
    iget v2, v1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMaxInUsec:I

    int-to-long v2, v2

    iput-wide v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMaxVoInUsec:J

    .line 1435
    iget v2, v1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;->contentionTimeAvgInUsec:I

    int-to-long v2, v2

    iput-wide v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeAvgVoInUsec:J

    .line 1437
    iget v1, v1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;->contentionNumSamples:I

    int-to-long v1, v1

    iput-wide v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionNumSamplesVo:J

    .line 1439
    iget-byte v1, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->timeSliceDutyCycleInPercent:B

    int-to-short v1, v1

    iput-short v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->timeSliceDutyCycleInPercent:S

    .line 1441
    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->peers:[Lcom/android/wifi/x/android/hardware/wifi/StaPeerInfo;

    array-length v1, v1

    new-array v1, v1, [Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;

    iput-object v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->peerInfo:[Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;

    const/4 v0, 0x0

    move v1, v0

    .line 1442
    :goto_df
    iget-object v2, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->links:[Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;

    aget-object v2, v2, p2

    iget-object v2, v2, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->peerInfo:[Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;

    array-length v2, v2

    if-ge v1, v2, :cond_147

    .line 1443
    new-instance v2, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;

    invoke-direct {v2}, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;-><init>()V

    .line 1444
    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->peers:[Lcom/android/wifi/x/android/hardware/wifi/StaPeerInfo;

    aget-object v3, v3, v1

    .line 1445
    iget-char v4, v3, Lcom/android/wifi/x/android/hardware/wifi/StaPeerInfo;->staCount:C

    int-to-short v4, v4

    iput-short v4, v2, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;->staCount:S

    .line 1446
    iget-char v4, v3, Lcom/android/wifi/x/android/hardware/wifi/StaPeerInfo;->chanUtil:C

    int-to-short v4, v4

    iput-short v4, v2, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;->chanUtil:S

    .line 1447
    iget-object v4, v3, Lcom/android/wifi/x/android/hardware/wifi/StaPeerInfo;->rateStats:[Lcom/android/wifi/x/android/hardware/wifi/StaRateStat;

    array-length v4, v4

    new-array v4, v4, [Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;

    move v5, v0

    .line 1449
    :goto_101
    iget-object v6, v3, Lcom/android/wifi/x/android/hardware/wifi/StaPeerInfo;->rateStats:[Lcom/android/wifi/x/android/hardware/wifi/StaRateStat;

    array-length v6, v6

    if-ge v5, v6, :cond_13a

    .line 1450
    new-instance v6, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;

    invoke-direct {v6}, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;-><init>()V

    aput-object v6, v4, v5

    .line 1451
    iget-object v7, v3, Lcom/android/wifi/x/android/hardware/wifi/StaPeerInfo;->rateStats:[Lcom/android/wifi/x/android/hardware/wifi/StaRateStat;

    aget-object v7, v7, v5

    .line 1452
    iget-object v8, v7, Lcom/android/wifi/x/android/hardware/wifi/StaRateStat;->rateInfo:Lcom/android/wifi/x/android/hardware/wifi/WifiRateInfo;

    iget v9, v8, Lcom/android/wifi/x/android/hardware/wifi/WifiRateInfo;->preamble:I

    iput v9, v6, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->preamble:I

    .line 1453
    iget v9, v8, Lcom/android/wifi/x/android/hardware/wifi/WifiRateInfo;->nss:I

    iput v9, v6, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->nss:I

    .line 1454
    iget v9, v8, Lcom/android/wifi/x/android/hardware/wifi/WifiRateInfo;->bw:I

    iput v9, v6, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->bw:I

    .line 1455
    iget-byte v9, v8, Lcom/android/wifi/x/android/hardware/wifi/WifiRateInfo;->rateMcsIdx:B

    iput v9, v6, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->rateMcsIdx:I

    .line 1456
    iget v8, v8, Lcom/android/wifi/x/android/hardware/wifi/WifiRateInfo;->bitRateInKbps:I

    iput v8, v6, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->bitRateInKbps:I

    .line 1457
    iget v8, v7, Lcom/android/wifi/x/android/hardware/wifi/StaRateStat;->txMpdu:I

    iput v8, v6, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->txMpdu:I

    .line 1458
    iget v8, v7, Lcom/android/wifi/x/android/hardware/wifi/StaRateStat;->rxMpdu:I

    iput v8, v6, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->rxMpdu:I

    .line 1459
    iget v8, v7, Lcom/android/wifi/x/android/hardware/wifi/StaRateStat;->mpduLost:I

    iput v8, v6, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->mpduLost:I

    .line 1460
    iget v7, v7, Lcom/android/wifi/x/android/hardware/wifi/StaRateStat;->retries:I

    iput v7, v6, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->retries:I

    add-int/lit8 v5, v5, 0x1

    goto :goto_101

    .line 1462
    :cond_13a
    iput-object v4, v2, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;->rateStats:[Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;

    .line 1463
    iget-object v3, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->links:[Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;

    aget-object v3, v3, p2

    iget-object v3, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->peerInfo:[Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;

    aput-object v2, v3, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_df

    :cond_147
    :goto_147
    return-void
.end method

.method private setRadioStats(Lcom/android/server/wifi/WifiLinkLayerStats;[Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;)V
    .registers 9

    if-nez p2, :cond_3

    goto :goto_23

    .line 1470
    :cond_3
    array-length v0, p2

    new-array v0, v0, [Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;

    iput-object v0, p1, Lcom/android/server/wifi/WifiLinkLayerStats;->radioStats:[Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;

    .line 1471
    array-length v0, p2

    const/4 v1, 0x0

    move v2, v1

    :goto_b
    if-ge v1, v0, :cond_23

    aget-object v3, p2, v1

    .line 1472
    new-instance v4, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;

    invoke-direct {v4}, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;-><init>()V

    .line 1473
    invoke-static {v4, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->setFrameworkPerRadioStatsFromAidl(Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;)V

    .line 1474
    iget-object v5, p1, Lcom/android/server/wifi/WifiLinkLayerStats;->radioStats:[Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;

    aput-object v4, v5, v2

    .line 1475
    invoke-direct {p0, v2, p1, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->aggregateFrameworkRadioStatsFromAidl(ILcom/android/server/wifi/WifiLinkLayerStats;Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;)V

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    :cond_23
    :goto_23
    return-void
.end method

.method private static wifiRatePreambleToWifiStandard(I)I
    .registers 3

    .line 0
    const/4 v0, 0x1

    if-eqz p0, :cond_1a

    if-eq p0, v0, :cond_1a

    const/4 v0, 0x2

    if-eq p0, v0, :cond_18

    const/4 v0, 0x3

    const/4 v1, 0x5

    if-eq p0, v0, :cond_17

    const/4 v0, 0x6

    if-eq p0, v1, :cond_16

    if-eq p0, v0, :cond_13

    const/4 p0, 0x0

    return p0

    :cond_13
    const/16 p0, 0x8

    return p0

    :cond_16
    return v0

    :cond_17
    return v1

    :cond_18
    const/4 p0, 0x4

    return p0

    :cond_1a
    return v0
.end method


# virtual methods
.method public configureRoaming(Ljava/util/List;Ljava/util/List;)Z
    .registers 6

    .line 171
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 173
    :try_start_4
    const-string v2, "configureRoaming"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1e
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_1c
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_2d

    .line 175
    :cond_10
    :try_start_10
    invoke-static {p1, p2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->frameworkToHalStaRoamingConfig(Ljava/util/List;Ljava/util/List;)Lcom/android/wifi/x/android/hardware/wifi/StaRoamingConfig;

    move-result-object p1

    .line 176
    iget-object p2, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    invoke-interface {p2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->configureRoaming(Lcom/android/wifi/x/android/hardware/wifi/StaRoamingConfig;)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_19} :catch_1e
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_19} :catch_1c
    .catchall {:try_start_10 .. :try_end_19} :catchall_e

    const/4 p0, 0x1

    .line 177
    :try_start_1a
    monitor-exit v0

    return p0

    :catch_1c
    move-exception p1

    goto :goto_20

    :catch_1e
    move-exception p1

    goto :goto_26

    .line 181
    :goto_20
    const-string p2, "configureRoaming"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2b

    .line 179
    :goto_26
    const-string p2, "configureRoaming"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 183
    :goto_2b
    monitor-exit v0

    return v1

    .line 184
    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_1a .. :try_end_2e} :catchall_e

    throw p0
.end method

.method public enableLinkLayerStatsCollection(Z)Z
    .registers 5

    .line 193
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 195
    :try_start_4
    const-string v2, "enableLinkLayerStatsCollection"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_18
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 196
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->enableLinkLayerStatsCollection(Z)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 197
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 201
    :goto_1c
    const-string v2, "enableLinkLayerStatsCollection"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 199
    :goto_22
    const-string v2, "enableLinkLayerStatsCollection"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 203
    :goto_27
    monitor-exit v0

    return v1

    .line 204
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public enableNdOffload(Z)Z
    .registers 5

    .line 213
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 215
    :try_start_4
    const-string v2, "enableNdOffload"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_18
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 216
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->enableNdOffload(Z)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 217
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 221
    :goto_1c
    const-string v2, "enableNdOffload"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 219
    :goto_22
    const-string v2, "enableNdOffload"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 223
    :goto_27
    monitor-exit v0

    return v1

    .line 224
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public getApfPacketFilterCapabilities()Landroid/net/apf/ApfCapabilities;
    .registers 7

    .line 233
    new-instance v0, Landroid/net/apf/ApfCapabilities;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, v1}, Landroid/net/apf/ApfCapabilities;-><init>(III)V

    .line 234
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 236
    :try_start_9
    const-string v2, "getApfPacketFilterCapabilities"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_f} :catch_2a
    .catch Landroid/os/ServiceSpecificException; {:try_start_9 .. :try_end_f} :catch_28
    .catchall {:try_start_9 .. :try_end_f} :catchall_13

    if-nez v2, :cond_15

    :try_start_11
    monitor-exit v1
    :try_end_12
    .catchall {:try_start_11 .. :try_end_12} :catchall_13

    return-object v0

    :catchall_13
    move-exception p0

    goto :goto_39

    .line 237
    :cond_15
    :try_start_15
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    .line 238
    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->getApfPacketFilterCapabilities()Lcom/android/wifi/x/android/hardware/wifi/StaApfPacketFilterCapabilities;

    move-result-object v2

    .line 239
    new-instance v3, Landroid/net/apf/ApfCapabilities;

    iget v4, v2, Lcom/android/wifi/x/android/hardware/wifi/StaApfPacketFilterCapabilities;->version:I

    iget v2, v2, Lcom/android/wifi/x/android/hardware/wifi/StaApfPacketFilterCapabilities;->maxLength:I

    sget v5, Landroid/system/OsConstants;->ARPHRD_ETHER:I

    invoke-direct {v3, v4, v2, v5}, Landroid/net/apf/ApfCapabilities;-><init>(III)V
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_26} :catch_2a
    .catch Landroid/os/ServiceSpecificException; {:try_start_15 .. :try_end_26} :catch_28
    .catchall {:try_start_15 .. :try_end_26} :catchall_13

    :try_start_26
    monitor-exit v1

    return-object v3

    :catch_28
    move-exception v2

    goto :goto_2c

    :catch_2a
    move-exception v2

    goto :goto_32

    .line 246
    :goto_2c
    const-string v3, "getApfPacketFilterCapabilities"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_37

    .line 244
    :goto_32
    const-string v3, "getApfPacketFilterCapabilities"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 248
    :goto_37
    monitor-exit v1

    return-object v0

    .line 249
    :goto_39
    monitor-exit v1
    :try_end_3a
    .catchall {:try_start_26 .. :try_end_3a} :catchall_13

    throw p0
.end method

.method public getBackgroundScanCapabilities()Lcom/android/server/wifi/WifiNative$ScanCapabilities;
    .registers 6

    .line 259
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 260
    :try_start_3
    const-string v1, "getBackgroundScanCapabilities"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 261
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return-object v2

    :catchall_e
    move-exception p0

    goto :goto_41

    .line 264
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    .line 265
    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->getBackgroundScanCapabilities()Lcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanCapabilities;

    move-result-object v1

    .line 266
    new-instance v3, Lcom/android/server/wifi/WifiNative$ScanCapabilities;

    invoke-direct {v3}, Lcom/android/server/wifi/WifiNative$ScanCapabilities;-><init>()V

    .line 267
    iget v4, v1, Lcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanCapabilities;->maxCacheSize:I

    iput v4, v3, Lcom/android/server/wifi/WifiNative$ScanCapabilities;->max_scan_cache_size:I

    .line 268
    iget v4, v1, Lcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanCapabilities;->maxApCachePerScan:I

    iput v4, v3, Lcom/android/server/wifi/WifiNative$ScanCapabilities;->max_ap_cache_per_scan:I

    .line 269
    iget v4, v1, Lcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanCapabilities;->maxBuckets:I

    iput v4, v3, Lcom/android/server/wifi/WifiNative$ScanCapabilities;->max_scan_buckets:I

    const/4 v4, 0x0

    .line 270
    iput v4, v3, Lcom/android/server/wifi/WifiNative$ScanCapabilities;->max_rssi_sample_size:I

    .line 271
    iget v1, v1, Lcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanCapabilities;->maxReportingThreshold:I

    iput v1, v3, Lcom/android/server/wifi/WifiNative$ScanCapabilities;->max_scan_reporting_threshold:I
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_2e} :catch_32
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_2e} :catch_30
    .catchall {:try_start_10 .. :try_end_2e} :catchall_e

    .line 272
    :try_start_2e
    monitor-exit v0

    return-object v3

    :catch_30
    move-exception v1

    goto :goto_34

    :catch_32
    move-exception v1

    goto :goto_3a

    .line 276
    :goto_34
    const-string v3, "getBackgroundScanCapabilities"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_3f

    .line 274
    :goto_3a
    const-string v3, "getBackgroundScanCapabilities"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 278
    :goto_3f
    monitor-exit v0

    return-object v2

    .line 279
    :goto_41
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_2e .. :try_end_42} :catchall_e

    throw p0
.end method

.method public getCachedScanData()Landroid/net/wifi/WifiScanner$ScanData;
    .registers 6

    .line 395
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    .line 397
    :try_start_5
    invoke-static {v1}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->isServiceVersionAtLeast(I)Z

    move-result v1

    if-eqz v1, :cond_2c

    const-string v1, "getCachedScanData"

    .line 398
    invoke-direct {p0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_14

    goto :goto_2c

    .line 401
    :cond_14
    iget-boolean v1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mIsGetCachedScanDataSupported:Z
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_16} :catch_2a
    .catch Landroid/os/ServiceSpecificException; {:try_start_5 .. :try_end_16} :catch_28
    .catchall {:try_start_5 .. :try_end_16} :catchall_1a

    if-nez v1, :cond_1c

    .line 402
    :try_start_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_1a

    return-object v2

    :catchall_1a
    move-exception p0

    goto :goto_4a

    .line 404
    :cond_1c
    :try_start_1c
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->getCachedScanData()Lcom/android/wifi/x/android/hardware/wifi/CachedScanData;

    move-result-object v1

    .line 405
    invoke-direct {p0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->halToFrameworkCachedScanData(Lcom/android/wifi/x/android/hardware/wifi/CachedScanData;)Landroid/net/wifi/WifiScanner$ScanData;

    move-result-object p0
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_1c .. :try_end_26} :catch_2a
    .catch Landroid/os/ServiceSpecificException; {:try_start_1c .. :try_end_26} :catch_28
    .catchall {:try_start_1c .. :try_end_26} :catchall_1a

    :try_start_26
    monitor-exit v0

    return-object p0

    :catch_28
    move-exception v1

    goto :goto_2e

    :catch_2a
    move-exception v1

    goto :goto_43

    .line 399
    :cond_2c
    :goto_2c
    monitor-exit v0

    return-object v2

    .line 409
    :goto_2e
    iget v3, v1, Landroid/os/ServiceSpecificException;->errorCode:I

    const/4 v4, 0x4

    if-ne v3, v4, :cond_3d

    .line 410
    const-string v3, "WifiStaIfaceAidlImpl"

    const-string v4, "getCachedScanData is not supported on this device. Disabling for subsequent calls."

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x0

    .line 412
    iput-boolean v3, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mIsGetCachedScanDataSupported:Z

    .line 414
    :cond_3d
    const-string v3, "getCachedScanData"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_48

    .line 407
    :goto_43
    const-string v3, "getCachedScanData"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 416
    :goto_48
    monitor-exit v0

    return-object v2

    .line 417
    :goto_4a
    monitor-exit v0
    :try_end_4b
    .catchall {:try_start_26 .. :try_end_4b} :catchall_1a

    throw p0
.end method

.method public getCapabilities()Ljava/util/BitSet;
    .registers 4

    .line 288
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 290
    :try_start_3
    const-string v1, "getCapabilities"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_18

    new-instance v1, Ljava/util/BitSet;

    invoke-direct {v1}, Ljava/util/BitSet;-><init>()V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_10} :catch_16
    .catch Landroid/os/ServiceSpecificException; {:try_start_3 .. :try_end_10} :catch_14
    .catchall {:try_start_3 .. :try_end_10} :catchall_12

    :try_start_10
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_12

    return-object v1

    :catchall_12
    move-exception p0

    goto :goto_37

    :catch_14
    move-exception v1

    goto :goto_25

    :catch_16
    move-exception v1

    goto :goto_2b

    .line 291
    :cond_18
    :try_start_18
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->getFeatureSet()I

    move-result v1

    int-to-long v1, v1

    .line 292
    invoke-static {v1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->halToFrameworkStaFeatureSet(J)Ljava/util/BitSet;

    move-result-object p0
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_23} :catch_16
    .catch Landroid/os/ServiceSpecificException; {:try_start_18 .. :try_end_23} :catch_14
    .catchall {:try_start_18 .. :try_end_23} :catchall_12

    :try_start_23
    monitor-exit v0

    return-object p0

    .line 296
    :goto_25
    const-string v2, "getCapabilities"

    invoke-direct {p0, v1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_30

    .line 294
    :goto_2b
    const-string v2, "getCapabilities"

    invoke-direct {p0, v1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 298
    :goto_30
    new-instance p0, Ljava/util/BitSet;

    invoke-direct {p0}, Ljava/util/BitSet;-><init>()V

    monitor-exit v0

    return-object p0

    .line 299
    :goto_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_23 .. :try_end_38} :catchall_12

    throw p0
.end method

.method public getDebugRxPacketFates()Ljava/util/List;
    .registers 14

    .line 308
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 309
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 311
    :try_start_8
    const-string v0, "getDebugRxPacketFates"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v0
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_e} :catch_4d
    .catch Landroid/os/ServiceSpecificException; {:try_start_8 .. :try_end_e} :catch_4b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8 .. :try_end_e} :catch_49
    .catchall {:try_start_8 .. :try_end_e} :catchall_12

    if-nez v0, :cond_15

    :try_start_10
    monitor-exit v2
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_12

    return-object v1

    :catchall_12
    move-exception v0

    move-object p0, v0

    goto :goto_68

    .line 312
    :cond_15
    :try_start_15
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    invoke-interface {v0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->getDebugRxPacketFates()[Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRxPacketFateReport;

    move-result-object v0

    .line 313
    array-length v3, v0

    const/4 v4, 0x0

    :goto_1d
    if-ge v4, v3, :cond_66

    aget-object v5, v0, v4

    .line 314
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v6

    const/16 v7, 0x20

    if-lt v6, v7, :cond_2a

    goto :goto_66

    .line 315
    :cond_2a
    iget v6, v5, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRxPacketFateReport;->fate:I

    invoke-static {v6}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->halToFrameworkRxPktFate(I)B

    move-result v8

    .line 316
    iget-object v6, v5, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRxPacketFateReport;->frameInfo:Lcom/android/wifi/x/android/hardware/wifi/WifiDebugPacketFateFrameInfo;

    iget-wide v9, v6, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugPacketFateFrameInfo;->driverTimestampUsec:J

    .line 317
    iget v6, v6, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugPacketFateFrameInfo;->frameType:I

    invoke-static {v6}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->halToFrameworkPktFateFrameType(I)B

    move-result v11

    .line 318
    iget-object v5, v5, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRxPacketFateReport;->frameInfo:Lcom/android/wifi/x/android/hardware/wifi/WifiDebugPacketFateFrameInfo;

    iget-object v12, v5, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugPacketFateFrameInfo;->frameContent:[B

    .line 319
    new-instance v7, Lcom/android/server/wifi/WifiNative$RxFateReport;

    invoke-direct/range {v7 .. v12}, Lcom/android/server/wifi/WifiNative$RxFateReport;-><init>(BJB[B)V

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_46
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_46} :catch_4d
    .catch Landroid/os/ServiceSpecificException; {:try_start_15 .. :try_end_46} :catch_4b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_15 .. :try_end_46} :catch_49
    .catchall {:try_start_15 .. :try_end_46} :catchall_12

    add-int/lit8 v4, v4, 0x1

    goto :goto_1d

    :catch_49
    move-exception v0

    goto :goto_4f

    :catch_4b
    move-exception v0

    goto :goto_5b

    :catch_4d
    move-exception v0

    goto :goto_61

    .line 326
    :goto_4f
    :try_start_4f
    const-string v1, "getDebugRxPacketFates"

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleIllegalArgumentException(Ljava/lang/IllegalArgumentException;Ljava/lang/String;)V

    .line 327
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    monitor-exit v2

    return-object p0

    .line 324
    :goto_5b
    const-string v3, "getDebugRxPacketFates"

    invoke-direct {p0, v0, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_66

    .line 322
    :goto_61
    const-string v3, "getDebugRxPacketFates"

    invoke-direct {p0, v0, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 329
    :cond_66
    :goto_66
    monitor-exit v2

    return-object v1

    .line 330
    :goto_68
    monitor-exit v2
    :try_end_69
    .catchall {:try_start_4f .. :try_end_69} :catchall_12

    throw p0
.end method

.method public getDebugTxPacketFates()Ljava/util/List;
    .registers 14

    .line 339
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 340
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 342
    :try_start_8
    const-string v0, "getDebugTxPacketFates"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v0
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_e} :catch_4d
    .catch Landroid/os/ServiceSpecificException; {:try_start_8 .. :try_end_e} :catch_4b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8 .. :try_end_e} :catch_49
    .catchall {:try_start_8 .. :try_end_e} :catchall_12

    if-nez v0, :cond_15

    :try_start_10
    monitor-exit v2
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_12

    return-object v1

    :catchall_12
    move-exception v0

    move-object p0, v0

    goto :goto_68

    .line 343
    :cond_15
    :try_start_15
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    invoke-interface {v0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->getDebugTxPacketFates()[Lcom/android/wifi/x/android/hardware/wifi/WifiDebugTxPacketFateReport;

    move-result-object v0

    .line 344
    array-length v3, v0

    const/4 v4, 0x0

    :goto_1d
    if-ge v4, v3, :cond_66

    aget-object v5, v0, v4

    .line 345
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v6

    const/16 v7, 0x20

    if-lt v6, v7, :cond_2a

    goto :goto_66

    .line 346
    :cond_2a
    iget v6, v5, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugTxPacketFateReport;->fate:I

    invoke-static {v6}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->halToFrameworkTxPktFate(I)B

    move-result v8

    .line 347
    iget-object v6, v5, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugTxPacketFateReport;->frameInfo:Lcom/android/wifi/x/android/hardware/wifi/WifiDebugPacketFateFrameInfo;

    iget-wide v9, v6, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugPacketFateFrameInfo;->driverTimestampUsec:J

    .line 348
    iget v6, v6, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugPacketFateFrameInfo;->frameType:I

    invoke-static {v6}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->halToFrameworkPktFateFrameType(I)B

    move-result v11

    .line 349
    iget-object v5, v5, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugTxPacketFateReport;->frameInfo:Lcom/android/wifi/x/android/hardware/wifi/WifiDebugPacketFateFrameInfo;

    iget-object v12, v5, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugPacketFateFrameInfo;->frameContent:[B

    .line 350
    new-instance v7, Lcom/android/server/wifi/WifiNative$TxFateReport;

    invoke-direct/range {v7 .. v12}, Lcom/android/server/wifi/WifiNative$TxFateReport;-><init>(BJB[B)V

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_46
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_46} :catch_4d
    .catch Landroid/os/ServiceSpecificException; {:try_start_15 .. :try_end_46} :catch_4b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_15 .. :try_end_46} :catch_49
    .catchall {:try_start_15 .. :try_end_46} :catchall_12

    add-int/lit8 v4, v4, 0x1

    goto :goto_1d

    :catch_49
    move-exception v0

    goto :goto_4f

    :catch_4b
    move-exception v0

    goto :goto_5b

    :catch_4d
    move-exception v0

    goto :goto_61

    .line 357
    :goto_4f
    :try_start_4f
    const-string v1, "getDebugTxPacketFates"

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleIllegalArgumentException(Ljava/lang/IllegalArgumentException;Ljava/lang/String;)V

    .line 358
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    monitor-exit v2

    return-object p0

    .line 355
    :goto_5b
    const-string v3, "getDebugTxPacketFates"

    invoke-direct {p0, v0, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_66

    .line 353
    :goto_61
    const-string v3, "getDebugTxPacketFates"

    invoke-direct {p0, v0, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 360
    :cond_66
    :goto_66
    monitor-exit v2

    return-object v1

    .line 361
    :goto_68
    monitor-exit v2
    :try_end_69
    .catchall {:try_start_4f .. :try_end_69} :catchall_12

    throw p0
.end method

.method public getFactoryMacAddress()Landroid/net/MacAddress;
    .registers 6

    .line 370
    const-string v0, "Invalid MAC address received: "

    .line 372
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    .line 374
    :try_start_6
    const-string v3, "getFactoryMacAddress"

    invoke-direct {p0, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v3
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_c} :catch_22
    .catch Landroid/os/ServiceSpecificException; {:try_start_6 .. :try_end_c} :catch_20
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6 .. :try_end_c} :catch_1e
    .catchall {:try_start_6 .. :try_end_c} :catchall_10

    if-nez v3, :cond_12

    :try_start_e
    monitor-exit v1
    :try_end_f
    .catchall {:try_start_e .. :try_end_f} :catchall_10

    return-object v2

    :catchall_10
    move-exception p0

    goto :goto_43

    .line 375
    :cond_12
    :try_start_12
    iget-object v3, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    invoke-interface {v3}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->getFactoryMacAddress()[B

    move-result-object v3

    .line 376
    invoke-static {v3}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_12 .. :try_end_1c} :catch_22
    .catch Landroid/os/ServiceSpecificException; {:try_start_12 .. :try_end_1c} :catch_20
    .catch Ljava/lang/IllegalArgumentException; {:try_start_12 .. :try_end_1c} :catch_1e
    .catchall {:try_start_12 .. :try_end_1c} :catchall_10

    :try_start_1c
    monitor-exit v1

    return-object p0

    :catch_1e
    move-exception p0

    goto :goto_24

    :catch_20
    move-exception v0

    goto :goto_36

    :catch_22
    move-exception v0

    goto :goto_3c

    .line 382
    :goto_24
    const-string v3, "WifiStaIfaceAidlImpl"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_41

    .line 380
    :goto_36
    const-string v3, "getFactoryMacAddress"

    invoke-direct {p0, v0, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_41

    .line 378
    :goto_3c
    const-string v3, "getFactoryMacAddress"

    invoke-direct {p0, v0, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 384
    :goto_41
    monitor-exit v1

    return-object v2

    .line 385
    :goto_43
    monitor-exit v1
    :try_end_44
    .catchall {:try_start_1c .. :try_end_44} :catchall_10

    throw p0
.end method

.method public getLinkLayerStats()Lcom/android/server/wifi/WifiLinkLayerStats;
    .registers 6

    .line 427
    const-string v0, "getLinkLayerStats encountered IllegalArgumentException: "

    .line 428
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    .line 430
    :try_start_6
    const-string v3, "getLinkLayerStats"

    invoke-direct {p0, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v3
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_c} :catch_22
    .catch Landroid/os/ServiceSpecificException; {:try_start_6 .. :try_end_c} :catch_20
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6 .. :try_end_c} :catch_1e
    .catchall {:try_start_6 .. :try_end_c} :catchall_10

    if-nez v3, :cond_12

    :try_start_e
    monitor-exit v1
    :try_end_f
    .catchall {:try_start_e .. :try_end_f} :catchall_10

    return-object v2

    :catchall_10
    move-exception p0

    goto :goto_43

    .line 431
    :cond_12
    :try_start_12
    iget-object v3, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    invoke-interface {v3}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->getLinkLayerStats()Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerStats;

    move-result-object v3

    .line 432
    invoke-virtual {p0, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->halToFrameworkLinkLayerStats(Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerStats;)Lcom/android/server/wifi/WifiLinkLayerStats;

    move-result-object p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_12 .. :try_end_1c} :catch_22
    .catch Landroid/os/ServiceSpecificException; {:try_start_12 .. :try_end_1c} :catch_20
    .catch Ljava/lang/IllegalArgumentException; {:try_start_12 .. :try_end_1c} :catch_1e
    .catchall {:try_start_12 .. :try_end_1c} :catchall_10

    :try_start_1c
    monitor-exit v1

    return-object p0

    :catch_1e
    move-exception p0

    goto :goto_24

    :catch_20
    move-exception v0

    goto :goto_36

    :catch_22
    move-exception v0

    goto :goto_3c

    .line 439
    :goto_24
    const-string v3, "WifiStaIfaceAidlImpl"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_41

    .line 436
    :goto_36
    const-string v3, "getLinkLayerStats"

    invoke-direct {p0, v0, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_41

    .line 434
    :goto_3c
    const-string v3, "getLinkLayerStats"

    invoke-direct {p0, v0, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 441
    :goto_41
    monitor-exit v1

    return-object v2

    .line 442
    :goto_43
    monitor-exit v1
    :try_end_44
    .catchall {:try_start_1c .. :try_end_44} :catchall_10

    throw p0
.end method

.method public getName()Ljava/lang/String;
    .registers 5

    .line 148
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 149
    :try_start_3
    const-string v1, "getName"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0

    return-object v2

    :catchall_e
    move-exception p0

    goto :goto_31

    .line 150
    :cond_10
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mIfaceName:Ljava/lang/String;

    if-eqz v1, :cond_16

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_e

    return-object v1

    .line 152
    :cond_16
    :try_start_16
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->getName()Ljava/lang/String;

    move-result-object v1

    .line 153
    iput-object v1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mIfaceName:Ljava/lang/String;
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_1e} :catch_22
    .catch Landroid/os/ServiceSpecificException; {:try_start_16 .. :try_end_1e} :catch_20
    .catchall {:try_start_16 .. :try_end_1e} :catchall_e

    .line 154
    :try_start_1e
    monitor-exit v0

    return-object v1

    :catch_20
    move-exception v1

    goto :goto_24

    :catch_22
    move-exception v1

    goto :goto_2a

    .line 158
    :goto_24
    const-string v3, "getName"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2f

    .line 156
    :goto_2a
    const-string v3, "getName"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 160
    :goto_2f
    monitor-exit v0

    return-object v2

    .line 161
    :goto_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_1e .. :try_end_32} :catchall_e

    throw p0
.end method

.method public getRoamingCapabilities()Lcom/android/server/wifi/WifiNative$RoamingCapabilities;
    .registers 6

    .line 452
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 454
    :try_start_4
    const-string v2, "getRoamingCapabilities"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_27
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_25
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return-object v1

    :catchall_e
    move-exception p0

    goto :goto_36

    .line 455
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->getRoamingCapabilities()Lcom/android/wifi/x/android/hardware/wifi/StaRoamingCapabilities;

    move-result-object v2

    .line 456
    new-instance v3, Lcom/android/server/wifi/WifiNative$RoamingCapabilities;

    invoke-direct {v3}, Lcom/android/server/wifi/WifiNative$RoamingCapabilities;-><init>()V

    .line 457
    iget v4, v2, Lcom/android/wifi/x/android/hardware/wifi/StaRoamingCapabilities;->maxBlocklistSize:I

    iput v4, v3, Lcom/android/server/wifi/WifiNative$RoamingCapabilities;->maxBlocklistSize:I

    .line 458
    iget v2, v2, Lcom/android/wifi/x/android/hardware/wifi/StaRoamingCapabilities;->maxAllowlistSize:I

    iput v2, v3, Lcom/android/server/wifi/WifiNative$RoamingCapabilities;->maxAllowlistSize:I
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_23} :catch_27
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_23} :catch_25
    .catchall {:try_start_10 .. :try_end_23} :catchall_e

    .line 459
    :try_start_23
    monitor-exit v0

    return-object v3

    :catch_25
    move-exception v2

    goto :goto_29

    :catch_27
    move-exception v2

    goto :goto_2f

    .line 463
    :goto_29
    const-string v3, "getRoamingCapabilities"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_34

    .line 461
    :goto_2f
    const-string v3, "getRoamingCapabilities"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 465
    :goto_34
    monitor-exit v0

    return-object v1

    .line 466
    :goto_36
    monitor-exit v0
    :try_end_37
    .catchall {:try_start_23 .. :try_end_37} :catchall_e

    throw p0
.end method

.method public getStatsTwtSession(II)Z
    .registers 6

    .line 894
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    .line 896
    :try_start_5
    invoke-static {v1}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->isServiceVersionAtLeast(I)Z

    move-result v1

    if-eqz v1, :cond_22

    const-string v1, "getStatsTwtSession"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_14

    goto :goto_22

    .line 899
    :cond_14
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    invoke-interface {v1, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->twtSessionGetStats(II)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_19} :catch_20
    .catch Landroid/os/ServiceSpecificException; {:try_start_5 .. :try_end_19} :catch_1e
    .catchall {:try_start_5 .. :try_end_19} :catchall_1c

    const/4 p0, 0x1

    .line 900
    :try_start_1a
    monitor-exit v0

    return p0

    :catchall_1c
    move-exception p0

    goto :goto_31

    :catch_1e
    move-exception p1

    goto :goto_24

    :catch_20
    move-exception p1

    goto :goto_2a

    .line 897
    :cond_22
    :goto_22
    monitor-exit v0

    return v2

    .line 904
    :goto_24
    const-string p2, "getStatsTwtSession"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2f

    .line 902
    :goto_2a
    const-string p2, "getStatsTwtSession"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 906
    :goto_2f
    monitor-exit v0

    return v2

    .line 907
    :goto_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_1a .. :try_end_32} :catchall_1c

    throw p0
.end method

.method public getTwtCapabilities()Landroid/os/Bundle;
    .registers 8

    .line 793
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    .line 795
    :try_start_5
    invoke-static {v1}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->isServiceVersionAtLeast(I)Z

    move-result v1

    if-eqz v1, :cond_4e

    const-string v1, "getTwtCapabilities"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_14

    goto :goto_4e

    .line 798
    :cond_14
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    .line 799
    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->twtGetCapabilities()Lcom/android/wifi/x/android/hardware/wifi/TwtCapabilities;

    move-result-object v1
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_1a} :catch_4c
    .catch Landroid/os/ServiceSpecificException; {:try_start_5 .. :try_end_1a} :catch_4a
    .catchall {:try_start_5 .. :try_end_1a} :catchall_1e

    if-nez v1, :cond_20

    .line 800
    :try_start_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_1c .. :try_end_1d} :catchall_1e

    return-object v2

    :catchall_1e
    move-exception p0

    goto :goto_5d

    .line 801
    :cond_20
    :try_start_20
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 802
    const-string v4, "key_requester"

    iget-boolean v5, v1, Lcom/android/wifi/x/android/hardware/wifi/TwtCapabilities;->isTwtRequesterSupported:Z

    invoke-virtual {v3, v4, v5}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 804
    const-string v4, "key_min_wake_duration"

    iget v5, v1, Lcom/android/wifi/x/android/hardware/wifi/TwtCapabilities;->minWakeDurationUs:I

    invoke-virtual {v3, v4, v5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 807
    const-string v4, "key_max_wake_duration"

    iget v5, v1, Lcom/android/wifi/x/android/hardware/wifi/TwtCapabilities;->maxWakeDurationUs:I

    invoke-virtual {v3, v4, v5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 810
    const-string v4, "key_min_wake_interval"

    iget-wide v5, v1, Lcom/android/wifi/x/android/hardware/wifi/TwtCapabilities;->minWakeIntervalUs:J

    invoke-virtual {v3, v4, v5, v6}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 813
    const-string v4, "key_max_wake_interval"

    iget-wide v5, v1, Lcom/android/wifi/x/android/hardware/wifi/TwtCapabilities;->maxWakeIntervalUs:J

    invoke-virtual {v3, v4, v5, v6}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V
    :try_end_48
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_48} :catch_4c
    .catch Landroid/os/ServiceSpecificException; {:try_start_20 .. :try_end_48} :catch_4a
    .catchall {:try_start_20 .. :try_end_48} :catchall_1e

    .line 816
    :try_start_48
    monitor-exit v0

    return-object v3

    :catch_4a
    move-exception v1

    goto :goto_50

    :catch_4c
    move-exception v1

    goto :goto_56

    .line 796
    :cond_4e
    :goto_4e
    monitor-exit v0

    return-object v2

    .line 820
    :goto_50
    const-string v3, "getTwtCapabilities"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_5b

    .line 818
    :goto_56
    const-string v3, "getTwtCapabilities"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 822
    :goto_5b
    monitor-exit v0

    return-object v2

    .line 823
    :goto_5d
    monitor-exit v0
    :try_end_5e
    .catchall {:try_start_48 .. :try_end_5e} :catchall_1e

    throw p0
.end method

.method halToFrameworkLinkLayerStats(Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerStats;)Lcom/android/server/wifi/WifiLinkLayerStats;
    .registers 4

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 1341
    :cond_4
    new-instance v0, Lcom/android/server/wifi/WifiLinkLayerStats;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiLinkLayerStats;-><init>()V

    .line 1342
    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerStats;->iface:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceStats;

    invoke-static {v0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->setIfaceStats(Lcom/android/server/wifi/WifiLinkLayerStats;Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceStats;)V

    .line 1343
    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerStats;->radios:[Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->setRadioStats(Lcom/android/server/wifi/WifiLinkLayerStats;[Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;)V

    .line 1344
    iget-wide p0, p1, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerStats;->timeStampInMs:J

    iput-wide p0, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->timeStampInMs:J

    .line 1345
    const-string p0, "V1_5"

    iput-object p0, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->version:Ljava/lang/String;

    return-object v0
.end method

.method public installApfPacketFilter([B)Z
    .registers 5

    .line 475
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 477
    :try_start_4
    const-string v2, "installApfPacketFilter"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_18
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 478
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->installApfPacketFilter([B)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 479
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 483
    :goto_1c
    const-string v2, "installApfPacketFilter"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 481
    :goto_22
    const-string v2, "installApfPacketFilter"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 485
    :goto_27
    monitor-exit v0

    return v1

    .line 486
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public readApfPacketFilterData()[B
    .registers 5

    .line 496
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 498
    :try_start_4
    const-string v2, "readApfPacketFilterData"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_18
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return-object v1

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 499
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->readApfPacketFilterData()[B

    move-result-object p0
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_16} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_16} :catch_18
    .catchall {:try_start_10 .. :try_end_16} :catchall_e

    :try_start_16
    monitor-exit v0

    return-object p0

    :catch_18
    move-exception v2

    goto :goto_1c

    :catch_1a
    move-exception v2

    goto :goto_22

    .line 503
    :goto_1c
    const-string v3, "readApfPacketFilterData"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 501
    :goto_22
    const-string v3, "readApfPacketFilterData"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 505
    :goto_27
    monitor-exit v0

    return-object v1

    .line 506
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public registerFrameworkCallback(Lcom/android/server/wifi/hal/WifiStaIface$Callback;)Z
    .registers 6

    .line 118
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 119
    :try_start_3
    const-string v1, "registerFrameworkCallback"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0

    return v2

    :catchall_e
    move-exception p0

    goto :goto_45

    .line 120
    :cond_10
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mFrameworkCallback:Lcom/android/server/wifi/hal/WifiStaIface$Callback;

    if-eqz v1, :cond_1d

    .line 121
    const-string p0, "WifiStaIfaceAidlImpl"

    const-string p1, "Framework callback is already registered"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 122
    monitor-exit v0

    return v2

    :cond_1d
    if-nez p1, :cond_28

    .line 124
    const-string p0, "WifiStaIfaceAidlImpl"

    const-string p1, "Cannot register a null callback"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_e

    return v2

    .line 129
    :cond_28
    :try_start_28
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    iget-object v3, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mHalCallback:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIfaceEventCallback;

    invoke-interface {v1, v3}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->registerEventCallback(Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIfaceEventCallback;)V

    .line 130
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mFrameworkCallback:Lcom/android/server/wifi/hal/WifiStaIface$Callback;
    :try_end_31
    .catch Landroid/os/RemoteException; {:try_start_28 .. :try_end_31} :catch_36
    .catch Landroid/os/ServiceSpecificException; {:try_start_28 .. :try_end_31} :catch_34
    .catchall {:try_start_28 .. :try_end_31} :catchall_e

    const/4 p0, 0x1

    .line 131
    :try_start_32
    monitor-exit v0

    return p0

    :catch_34
    move-exception p1

    goto :goto_38

    :catch_36
    move-exception p1

    goto :goto_3e

    .line 135
    :goto_38
    const-string v1, "registerFrameworkCallback"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_43

    .line 133
    :goto_3e
    const-string v1, "registerFrameworkCallback"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 137
    :goto_43
    monitor-exit v0

    return v2

    .line 138
    :goto_45
    monitor-exit v0
    :try_end_46
    .catchall {:try_start_32 .. :try_end_46} :catchall_e

    throw p0
.end method

.method public setDtimMultiplier(I)Z
    .registers 5

    .line 730
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 732
    :try_start_4
    const-string v2, "setDtimMultiplier"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_18
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 733
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->setDtimMultiplier(I)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 734
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 738
    :goto_1c
    const-string v2, "setDtimMultiplier"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 736
    :goto_22
    const-string v2, "setDtimMultiplier"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 740
    :goto_27
    monitor-exit v0

    return v1

    .line 741
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public setMacAddress(Landroid/net/MacAddress;)Z
    .registers 5

    .line 515
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 517
    :try_start_4
    const-string v2, "setMacAddress"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1e
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_1c
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_2d

    .line 518
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    invoke-virtual {p1}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object p1

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->setMacAddress([B)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_19} :catch_1e
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_19} :catch_1c
    .catchall {:try_start_10 .. :try_end_19} :catchall_e

    const/4 p0, 0x1

    .line 519
    :try_start_1a
    monitor-exit v0

    return p0

    :catch_1c
    move-exception p1

    goto :goto_20

    :catch_1e
    move-exception p1

    goto :goto_26

    .line 523
    :goto_20
    const-string v2, "setMacAddress"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2b

    .line 521
    :goto_26
    const-string v2, "setMacAddress"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 525
    :goto_2b
    monitor-exit v0

    return v1

    .line 526
    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_1a .. :try_end_2e} :catchall_e

    throw p0
.end method

.method public setRoamingMode(I)I
    .registers 4

    .line 750
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 752
    :try_start_3
    const-string v1, "setRoamingMode"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 753
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    invoke-static {p1}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->frameworkToHalRoamingMode(I)B

    move-result p1

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->setRoamingState(B)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_14} :catch_1c
    .catch Landroid/os/ServiceSpecificException; {:try_start_3 .. :try_end_14} :catch_1a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_14} :catch_18
    .catchall {:try_start_3 .. :try_end_14} :catchall_16

    const/4 p0, 0x0

    goto :goto_36

    :catchall_16
    move-exception p0

    goto :goto_38

    :catch_18
    move-exception p1

    goto :goto_21

    :catch_1a
    move-exception p1

    goto :goto_28

    :catch_1c
    move-exception p1

    goto :goto_30

    :cond_1e
    const/16 p0, 0x9

    goto :goto_36

    .line 763
    :goto_21
    :try_start_21
    const-string v1, "setRoamingMode"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleIllegalArgumentException(Ljava/lang/IllegalArgumentException;Ljava/lang/String;)V

    const/4 p0, 0x7

    goto :goto_36

    .line 760
    :goto_28
    const-string v1, "setRoamingMode"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    .line 761
    iget p0, p1, Landroid/os/ServiceSpecificException;->errorCode:I

    goto :goto_36

    .line 757
    :goto_30
    const-string v1, "setRoamingMode"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x6

    .line 766
    :goto_36
    monitor-exit v0

    return p0

    .line 767
    :goto_38
    monitor-exit v0
    :try_end_39
    .catchall {:try_start_21 .. :try_end_39} :catchall_16

    throw p0
.end method

.method public setRoamingState(I)I
    .registers 6

    .line 536
    invoke-static {p1}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->frameworkToHalStaRoamingState(I)B

    move-result p1

    const/4 v0, -0x1

    const/4 v1, 0x1

    if-ne p1, v0, :cond_9

    return v1

    .line 539
    :cond_9
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 541
    :try_start_c
    const-string v2, "setRoamingState"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_c .. :try_end_12} :catch_22
    .catch Landroid/os/ServiceSpecificException; {:try_start_c .. :try_end_12} :catch_20
    .catchall {:try_start_c .. :try_end_12} :catchall_16

    if-nez v2, :cond_18

    :try_start_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_16

    return v1

    :catchall_16
    move-exception p0

    goto :goto_3a

    .line 542
    :cond_18
    :try_start_18
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->setRoamingState(B)V
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_1d} :catch_22
    .catch Landroid/os/ServiceSpecificException; {:try_start_18 .. :try_end_1d} :catch_20
    .catchall {:try_start_18 .. :try_end_1d} :catchall_16

    const/4 p0, 0x0

    .line 543
    :try_start_1e
    monitor-exit v0

    return p0

    :catch_20
    move-exception p1

    goto :goto_24

    :catch_22
    move-exception p1

    goto :goto_33

    .line 547
    :goto_24
    iget v2, p1, Landroid/os/ServiceSpecificException;->errorCode:I

    const/16 v3, 0x8

    if-ne v2, v3, :cond_2d

    .line 548
    monitor-exit v0

    const/4 p0, 0x2

    return p0

    .line 550
    :cond_2d
    const-string v2, "setRoamingState"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_38

    .line 545
    :goto_33
    const-string v2, "setRoamingState"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 552
    :goto_38
    monitor-exit v0

    return v1

    .line 553
    :goto_3a
    monitor-exit v0
    :try_end_3b
    .catchall {:try_start_1e .. :try_end_3b} :catchall_16

    throw p0
.end method

.method public setScanMode(Z)Z
    .registers 5

    .line 562
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 564
    :try_start_4
    const-string v2, "setScanMode"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_18
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 565
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->setScanMode(Z)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 566
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 570
    :goto_1c
    const-string v2, "setScanMode"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 568
    :goto_22
    const-string v2, "setScanMode"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 572
    :goto_27
    monitor-exit v0

    return v1

    .line 573
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public setupTwtSession(ILandroid/net/wifi/twt/TwtRequest;)Z
    .registers 8

    .line 836
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    .line 838
    :try_start_5
    invoke-static {v1}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->isServiceVersionAtLeast(I)Z

    move-result v1

    if-eqz v1, :cond_3f

    const-string v1, "setupTwtSession"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_14

    goto :goto_3f

    .line 841
    :cond_14
    new-instance v1, Lcom/android/wifi/x/android/hardware/wifi/TwtRequest;

    invoke-direct {v1}, Lcom/android/wifi/x/android/hardware/wifi/TwtRequest;-><init>()V

    .line 843
    invoke-virtual {p2}, Landroid/net/wifi/twt/TwtRequest;->getMaxWakeDurationMicros()I

    move-result v3

    iput v3, v1, Lcom/android/wifi/x/android/hardware/wifi/TwtRequest;->maxWakeDurationUs:I

    .line 844
    invoke-virtual {p2}, Landroid/net/wifi/twt/TwtRequest;->getMinWakeDurationMicros()I

    move-result v3

    iput v3, v1, Lcom/android/wifi/x/android/hardware/wifi/TwtRequest;->minWakeDurationUs:I

    .line 845
    invoke-virtual {p2}, Landroid/net/wifi/twt/TwtRequest;->getMaxWakeIntervalMicros()J

    move-result-wide v3

    iput-wide v3, v1, Lcom/android/wifi/x/android/hardware/wifi/TwtRequest;->maxWakeIntervalUs:J

    .line 846
    invoke-virtual {p2}, Landroid/net/wifi/twt/TwtRequest;->getMinWakeIntervalMicros()J

    move-result-wide v3

    iput-wide v3, v1, Lcom/android/wifi/x/android/hardware/wifi/TwtRequest;->minWakeIntervalUs:J

    .line 847
    iget-object p2, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    invoke-interface {p2, p1, v1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->twtSessionSetup(ILcom/android/wifi/x/android/hardware/wifi/TwtRequest;)V
    :try_end_36
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_36} :catch_3d
    .catch Landroid/os/ServiceSpecificException; {:try_start_5 .. :try_end_36} :catch_3b
    .catchall {:try_start_5 .. :try_end_36} :catchall_39

    const/4 p0, 0x1

    .line 848
    :try_start_37
    monitor-exit v0

    return p0

    :catchall_39
    move-exception p0

    goto :goto_4e

    :catch_3b
    move-exception p1

    goto :goto_41

    :catch_3d
    move-exception p1

    goto :goto_47

    .line 839
    :cond_3f
    :goto_3f
    monitor-exit v0

    return v2

    .line 852
    :goto_41
    const-string p2, "setupTwtSession"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_4c

    .line 850
    :goto_47
    const-string p2, "setupTwtSession"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 854
    :goto_4c
    monitor-exit v0

    return v2

    .line 855
    :goto_4e
    monitor-exit v0
    :try_end_4f
    .catchall {:try_start_37 .. :try_end_4f} :catchall_39

    throw p0
.end method

.method public startBackgroundScan(ILcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;)Z
    .registers 6

    .line 583
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 585
    :try_start_4
    const-string v2, "startBackgroundScan"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_20
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_1e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_a} :catch_1c
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_35

    .line 586
    :cond_10
    :try_start_10
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->frameworkToHalBackgroundScanParams(Lcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;)Lcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanParameters;

    move-result-object p2

    .line 587
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    invoke-interface {v2, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->startBackgroundScan(ILcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanParameters;)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_19} :catch_20
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_19} :catch_1e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_10 .. :try_end_19} :catch_1c
    .catchall {:try_start_10 .. :try_end_19} :catchall_e

    const/4 p0, 0x1

    .line 588
    :try_start_1a
    monitor-exit v0

    return p0

    :catch_1c
    move-exception p1

    goto :goto_22

    :catch_1e
    move-exception p1

    goto :goto_28

    :catch_20
    move-exception p1

    goto :goto_2e

    .line 594
    :goto_22
    const-string p2, "startBackgroundScan"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleIllegalArgumentException(Ljava/lang/IllegalArgumentException;Ljava/lang/String;)V

    goto :goto_33

    .line 592
    :goto_28
    const-string p2, "startBackgroundScan"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_33

    .line 590
    :goto_2e
    const-string p2, "startBackgroundScan"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 596
    :goto_33
    monitor-exit v0

    return v1

    .line 597
    :goto_35
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_1a .. :try_end_36} :catchall_e

    throw p0
.end method

.method public startDebugPacketFateMonitoring()Z
    .registers 5

    .line 606
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 608
    :try_start_4
    const-string v2, "startDebugPacketFateMonitoring"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_18
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 609
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->startDebugPacketFateMonitoring()V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 610
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception v2

    goto :goto_1c

    :catch_1a
    move-exception v2

    goto :goto_22

    .line 614
    :goto_1c
    const-string v3, "startDebugPacketFateMonitoring"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 612
    :goto_22
    const-string v3, "startDebugPacketFateMonitoring"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 616
    :goto_27
    monitor-exit v0

    return v1

    .line 617
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public startRssiMonitoring(III)Z
    .registers 7

    .line 627
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 629
    :try_start_4
    const-string v2, "startRssiMonitoring"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_18
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 630
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    invoke-interface {v2, p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->startRssiMonitoring(III)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 631
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 635
    :goto_1c
    const-string p2, "startRssiMonitoring"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 633
    :goto_22
    const-string p2, "startRssiMonitoring"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 637
    :goto_27
    monitor-exit v0

    return v1

    .line 638
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public startSendingKeepAlivePackets(I[BILandroid/net/MacAddress;Landroid/net/MacAddress;I)Z
    .registers 17

    .line 649
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    .line 651
    :try_start_4
    const-string v0, "startSendingKeepAlivePackets"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v0
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_29
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_26
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v0, :cond_11

    :try_start_c
    monitor-exit v1
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception v0

    move-object p0, v0

    goto :goto_39

    .line 652
    :cond_11
    :try_start_11
    iget-object v3, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    int-to-char v6, p3

    .line 653
    invoke-virtual {p4}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object v7

    invoke-virtual {p5}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object v8

    move v4, p1

    move-object v5, p2

    move/from16 v9, p6

    .line 652
    invoke-interface/range {v3 .. v9}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->startSendingKeepAlivePackets(I[BC[B[BI)V
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_23} :catch_29
    .catch Landroid/os/ServiceSpecificException; {:try_start_11 .. :try_end_23} :catch_26
    .catchall {:try_start_11 .. :try_end_23} :catchall_e

    const/4 p0, 0x1

    .line 654
    :try_start_24
    monitor-exit v1

    return p0

    :catch_26
    move-exception v0

    move-object p1, v0

    goto :goto_2c

    :catch_29
    move-exception v0

    move-object p1, v0

    goto :goto_32

    .line 658
    :goto_2c
    const-string p2, "startSendingKeepAlivePackets"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_37

    .line 656
    :goto_32
    const-string p2, "startSendingKeepAlivePackets"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 660
    :goto_37
    monitor-exit v1

    return v2

    .line 661
    :goto_39
    monitor-exit v1
    :try_end_3a
    .catchall {:try_start_24 .. :try_end_3a} :catchall_e

    throw p0
.end method

.method public stopBackgroundScan(I)Z
    .registers 5

    .line 670
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 672
    :try_start_4
    const-string v2, "stopBackgroundScan"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_18
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 673
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->stopBackgroundScan(I)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 674
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 678
    :goto_1c
    const-string v2, "stopBackgroundScan"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 676
    :goto_22
    const-string v2, "stopBackgroundScan"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 680
    :goto_27
    monitor-exit v0

    return v1

    .line 681
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public stopRssiMonitoring(I)Z
    .registers 5

    .line 690
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 692
    :try_start_4
    const-string v2, "stopRssiMonitoring"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_18
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 693
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->stopRssiMonitoring(I)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 694
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 698
    :goto_1c
    const-string v2, "stopRssiMonitoring"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 696
    :goto_22
    const-string v2, "stopRssiMonitoring"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 700
    :goto_27
    monitor-exit v0

    return v1

    .line 701
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public stopSendingKeepAlivePackets(I)Z
    .registers 5

    .line 710
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 712
    :try_start_4
    const-string v2, "stopSendingKeepAlivePackets"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_18
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 713
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->stopSendingKeepAlivePackets(I)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 714
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 718
    :goto_1c
    const-string v2, "stopSendingKeepAlivePackets"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 716
    :goto_22
    const-string v2, "stopSendingKeepAlivePackets"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 720
    :goto_27
    monitor-exit v0

    return v1

    .line 721
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public tearDownTwtSession(II)Z
    .registers 6

    .line 868
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    .line 870
    :try_start_5
    invoke-static {v1}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->isServiceVersionAtLeast(I)Z

    move-result v1

    if-eqz v1, :cond_22

    const-string v1, "tearDownTwtSession"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_14

    goto :goto_22

    .line 873
    :cond_14
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;

    invoke-interface {v1, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->twtSessionTeardown(II)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_19} :catch_20
    .catch Landroid/os/ServiceSpecificException; {:try_start_5 .. :try_end_19} :catch_1e
    .catchall {:try_start_5 .. :try_end_19} :catchall_1c

    const/4 p0, 0x1

    .line 874
    :try_start_1a
    monitor-exit v0

    return p0

    :catchall_1c
    move-exception p0

    goto :goto_31

    :catch_1e
    move-exception p1

    goto :goto_24

    :catch_20
    move-exception p1

    goto :goto_2a

    .line 871
    :cond_22
    :goto_22
    monitor-exit v0

    return v2

    .line 878
    :goto_24
    const-string p2, "tearDownTwtSession"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2f

    .line 876
    :goto_2a
    const-string p2, "tearDownTwtSession"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 880
    :goto_2f
    monitor-exit v0

    return v2

    .line 881
    :goto_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_1a .. :try_end_32} :catchall_1c

    throw p0
.end method
