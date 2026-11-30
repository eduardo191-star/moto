.class final Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;
.super Ljava/lang/Object;
.source "WifiUsabilityStatsEntryWrapper.java"


# instance fields
.field public estRxTput:D

.field public estTxTput:D

.field public linkSpeedMbps:D

.field private final mStats:Landroid/net/wifi/WifiUsabilityStatsEntry;

.field public rssi:D

.field public rxLinkSpeedMbps:D

.field public totalBeaconRx:D

.field public totalCcaBusyFreqTimeMsDiff:D

.field public totalCcaBusyFreqTimeRatio:D

.field public totalRadioOnFreqTimeMsDiff:D

.field public totalRadioOnTimeDiff:D

.field public totalRadioOnTimeDiffPerAttempt:D

.field public totalRadioRxTimeMsDiff:D

.field public totalRadioRxTimeMsDiffPerRxSuccess:D

.field public totalRadioTxTimeMsDiff:D

.field public totalRadioTxTimeMsDiffPerTxAttempt:D

.field public totalRoamScanTimeMsDiff:D

.field public totalRxSuccessDiff:D

.field public totalScanTimeMsDiff:D

.field public totalTxAttempts:D

.field public totalTxBad:D

.field public totalTxRetriesDiff:D

.field public totalTxRetriesDiffPerTxAttempt:D

.field public totalTxSuccessDiff:D

.field public totalTxSuccessDiffPerTxAttempt:D


# direct methods
.method constructor <init>(Landroid/net/wifi/WifiUsabilityStatsEntry;)V
    .registers 4

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 32
    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioOnTimeDiff:D

    .line 33
    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxSuccessDiff:D

    .line 34
    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRxSuccessDiff:D

    .line 35
    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxRetriesDiff:D

    .line 36
    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioRxTimeMsDiff:D

    .line 37
    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioTxTimeMsDiff:D

    .line 38
    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalScanTimeMsDiff:D

    .line 39
    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRoamScanTimeMsDiff:D

    .line 40
    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioOnFreqTimeMsDiff:D

    .line 41
    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalCcaBusyFreqTimeMsDiff:D

    .line 42
    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxBad:D

    .line 43
    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalBeaconRx:D

    .line 46
    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->linkSpeedMbps:D

    .line 47
    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->rxLinkSpeedMbps:D

    .line 48
    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->rssi:D

    .line 51
    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioOnTimeDiffPerAttempt:D

    .line 52
    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxSuccessDiffPerTxAttempt:D

    .line 53
    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxRetriesDiffPerTxAttempt:D

    .line 54
    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioTxTimeMsDiffPerTxAttempt:D

    .line 55
    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioRxTimeMsDiffPerRxSuccess:D

    .line 56
    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalCcaBusyFreqTimeRatio:D

    .line 57
    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxAttempts:D

    .line 58
    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->estTxTput:D

    .line 59
    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->estRxTput:D

    .line 64
    iput-object p1, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->mStats:Landroid/net/wifi/WifiUsabilityStatsEntry;

    return-void
.end method


# virtual methods
.method public getFeaturesAsArray()[D
    .registers 5

    .line 289
    invoke-static {}, Lcom/android/server/wifi/ml_connected_scorer/FeatureUtils;->getNumFeaturesPerArray()I

    move-result v0

    new-array v0, v0, [D

    const/4 v1, 0x0

    .line 295
    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->estTxTput:D

    aput-wide v2, v0, v1

    const/4 v1, 0x1

    .line 296
    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->linkSpeedMbps:D

    aput-wide v2, v0, v1

    const/4 v1, 0x2

    .line 297
    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->rssi:D

    aput-wide v2, v0, v1

    const/4 v1, 0x3

    .line 298
    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalCcaBusyFreqTimeRatio:D

    aput-wide v2, v0, v1

    const/4 v1, 0x4

    .line 299
    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioOnFreqTimeMsDiff:D

    aput-wide v2, v0, v1

    const/4 v1, 0x5

    .line 300
    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioOnTimeDiffPerAttempt:D

    aput-wide v2, v0, v1

    const/4 v1, 0x6

    .line 301
    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioRxTimeMsDiffPerRxSuccess:D

    aput-wide v2, v0, v1

    const/4 v1, 0x7

    .line 302
    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioTxTimeMsDiffPerTxAttempt:D

    aput-wide v2, v0, v1

    const/16 v1, 0x8

    .line 303
    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRoamScanTimeMsDiff:D

    aput-wide v2, v0, v1

    const/16 v1, 0x9

    .line 304
    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRxSuccessDiff:D

    aput-wide v2, v0, v1

    const/16 v1, 0xa

    .line 305
    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalScanTimeMsDiff:D

    aput-wide v2, v0, v1

    const/16 v1, 0xb

    .line 306
    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxAttempts:D

    aput-wide v2, v0, v1

    const/16 v1, 0xc

    .line 307
    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxBad:D

    aput-wide v2, v0, v1

    const/16 v1, 0xd

    .line 308
    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxRetriesDiffPerTxAttempt:D

    aput-wide v2, v0, v1

    const/16 v1, 0xe

    .line 309
    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxSuccessDiffPerTxAttempt:D

    aput-wide v2, v0, v1

    return-object v0
.end method

.method public getStats()Landroid/net/wifi/WifiUsabilityStatsEntry;
    .registers 1

    .line 68
    iget-object p0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->mStats:Landroid/net/wifi/WifiUsabilityStatsEntry;

    return-object p0
.end method

.method public setDefaultValues()V
    .registers 4

    .line 244
    invoke-static {}, Lcom/android/server/wifi/ml_connected_scorer/FeatureUtils;->getNormMeans()[D

    move-result-object v0

    const/4 v1, 0x0

    .line 250
    aget-wide v1, v0, v1

    iput-wide v1, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->estTxTput:D

    const/4 v1, 0x1

    .line 251
    aget-wide v1, v0, v1

    iput-wide v1, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->linkSpeedMbps:D

    const/4 v1, 0x2

    .line 252
    aget-wide v1, v0, v1

    iput-wide v1, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->rssi:D

    const/4 v1, 0x3

    .line 253
    aget-wide v1, v0, v1

    iput-wide v1, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalCcaBusyFreqTimeRatio:D

    const/4 v1, 0x4

    .line 254
    aget-wide v1, v0, v1

    iput-wide v1, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioOnFreqTimeMsDiff:D

    const/4 v1, 0x5

    .line 255
    aget-wide v1, v0, v1

    iput-wide v1, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioOnTimeDiffPerAttempt:D

    const/4 v1, 0x6

    .line 256
    aget-wide v1, v0, v1

    iput-wide v1, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioRxTimeMsDiffPerRxSuccess:D

    const/4 v1, 0x7

    .line 257
    aget-wide v1, v0, v1

    iput-wide v1, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioTxTimeMsDiffPerTxAttempt:D

    const/16 v1, 0x8

    .line 258
    aget-wide v1, v0, v1

    iput-wide v1, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRoamScanTimeMsDiff:D

    const/16 v1, 0x9

    .line 259
    aget-wide v1, v0, v1

    iput-wide v1, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRxSuccessDiff:D

    const/16 v1, 0xa

    .line 260
    aget-wide v1, v0, v1

    iput-wide v1, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalScanTimeMsDiff:D

    const/16 v1, 0xb

    .line 261
    aget-wide v1, v0, v1

    iput-wide v1, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxAttempts:D

    const/16 v1, 0xc

    .line 262
    aget-wide v1, v0, v1

    iput-wide v1, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxBad:D

    const/16 v1, 0xd

    .line 263
    aget-wide v1, v0, v1

    iput-wide v1, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxRetriesDiffPerTxAttempt:D

    const/16 v1, 0xe

    .line 264
    aget-wide v0, v0, v1

    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxSuccessDiffPerTxAttempt:D

    return-void
.end method

.method public setDiffs(Landroid/net/wifi/WifiUsabilityStatsEntry;)V
    .registers 16

    .line 72
    iget-object v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->mStats:Landroid/net/wifi/WifiUsabilityStatsEntry;

    .line 73
    invoke-virtual {v0}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getTotalRadioOnTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getTotalRadioOnTimeMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    long-to-double v0, v0

    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioOnTimeDiff:D

    .line 74
    iget-object v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->mStats:Landroid/net/wifi/WifiUsabilityStatsEntry;

    invoke-virtual {v0}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getTotalTxSuccess()J

    move-result-wide v0

    invoke-virtual {p1}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getTotalTxSuccess()J

    move-result-wide v2

    sub-long/2addr v0, v2

    long-to-double v0, v0

    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxSuccessDiff:D

    .line 75
    iget-object v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->mStats:Landroid/net/wifi/WifiUsabilityStatsEntry;

    invoke-virtual {v0}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getTotalRxSuccess()J

    move-result-wide v0

    invoke-virtual {p1}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getTotalRxSuccess()J

    move-result-wide v2

    sub-long/2addr v0, v2

    long-to-double v0, v0

    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRxSuccessDiff:D

    .line 76
    iget-object v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->mStats:Landroid/net/wifi/WifiUsabilityStatsEntry;

    invoke-virtual {v0}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getTotalTxRetries()J

    move-result-wide v0

    invoke-virtual {p1}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getTotalTxRetries()J

    move-result-wide v2

    sub-long/2addr v0, v2

    long-to-double v0, v0

    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxRetriesDiff:D

    .line 77
    iget-object v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->mStats:Landroid/net/wifi/WifiUsabilityStatsEntry;

    .line 78
    invoke-virtual {v0}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getTotalRadioRxTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getTotalRadioRxTimeMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    long-to-double v0, v0

    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioRxTimeMsDiff:D

    .line 79
    iget-object v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->mStats:Landroid/net/wifi/WifiUsabilityStatsEntry;

    .line 80
    invoke-virtual {v0}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getTotalRadioTxTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getTotalRadioTxTimeMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    long-to-double v0, v0

    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioTxTimeMsDiff:D

    .line 81
    iget-object v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->mStats:Landroid/net/wifi/WifiUsabilityStatsEntry;

    invoke-virtual {v0}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getTotalScanTimeMillis()J

    move-result-wide v0

    .line 82
    invoke-virtual {p1}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getTotalScanTimeMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    long-to-double v0, v0

    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalScanTimeMsDiff:D

    .line 83
    iget-object v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->mStats:Landroid/net/wifi/WifiUsabilityStatsEntry;

    .line 84
    invoke-virtual {v0}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getTotalRoamScanTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getTotalRoamScanTimeMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    long-to-double v0, v0

    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRoamScanTimeMsDiff:D

    .line 85
    iget-object v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->mStats:Landroid/net/wifi/WifiUsabilityStatsEntry;

    .line 86
    invoke-virtual {v0}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getTotalRadioOnFreqTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getTotalRadioOnFreqTimeMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    long-to-double v0, v0

    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioOnFreqTimeMsDiff:D

    .line 87
    iget-object v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->mStats:Landroid/net/wifi/WifiUsabilityStatsEntry;

    .line 88
    invoke-virtual {v0}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getTotalCcaBusyFreqTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getTotalCcaBusyFreqTimeMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    long-to-double v0, v0

    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalCcaBusyFreqTimeMsDiff:D

    .line 89
    iget-object v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->mStats:Landroid/net/wifi/WifiUsabilityStatsEntry;

    invoke-virtual {v0}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getTotalTxBad()J

    move-result-wide v0

    invoke-virtual {p1}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getTotalTxBad()J

    move-result-wide v2

    sub-long/2addr v0, v2

    long-to-double v0, v0

    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxBad:D

    .line 90
    iget-object v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->mStats:Landroid/net/wifi/WifiUsabilityStatsEntry;

    invoke-virtual {v0}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getTotalBeaconRx()J

    move-result-wide v0

    invoke-virtual {p1}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getTotalBeaconRx()J

    move-result-wide v2

    sub-long/2addr v0, v2

    long-to-double v0, v0

    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalBeaconRx:D

    .line 92
    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxSuccessDiff:D

    const-wide v4, 0x4046800000000000L    # 45.0

    cmpl-double p1, v2, v4

    if-gez p1, :cond_bc

    iget-wide v6, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRxSuccessDiff:D

    cmpl-double p1, v6, v4

    if-ltz p1, :cond_ba

    goto :goto_bc

    :cond_ba
    const/4 p1, 0x0

    goto :goto_bd

    :cond_bc
    :goto_bc
    const/4 p1, 0x1

    .line 97
    :goto_bd
    iget-wide v4, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioOnTimeDiff:D

    const-wide/16 v6, 0x0

    cmpg-double v4, v4, v6

    const-wide/high16 v8, 0x7ff8000000000000L    # Double.NaN

    if-gez v4, :cond_c9

    .line 98
    iput-wide v8, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioOnTimeDiff:D

    :cond_c9
    cmpg-double v2, v2, v6

    if-gez v2, :cond_cf

    .line 101
    iput-wide v8, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxSuccessDiff:D

    .line 103
    :cond_cf
    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRxSuccessDiff:D

    cmpg-double v2, v2, v6

    if-gez v2, :cond_d7

    .line 104
    iput-wide v8, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRxSuccessDiff:D

    .line 106
    :cond_d7
    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxRetriesDiff:D

    cmpg-double v2, v2, v6

    if-gez v2, :cond_df

    .line 107
    iput-wide v8, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxRetriesDiff:D

    .line 109
    :cond_df
    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioRxTimeMsDiff:D

    cmpg-double v2, v2, v6

    if-gez v2, :cond_e7

    .line 110
    iput-wide v8, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioRxTimeMsDiff:D

    .line 112
    :cond_e7
    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioTxTimeMsDiff:D

    cmpg-double v2, v2, v6

    if-gez v2, :cond_ef

    .line 113
    iput-wide v8, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioTxTimeMsDiff:D

    .line 115
    :cond_ef
    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalScanTimeMsDiff:D

    cmpg-double v2, v2, v6

    if-gez v2, :cond_f7

    .line 116
    iput-wide v8, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalScanTimeMsDiff:D

    .line 118
    :cond_f7
    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRoamScanTimeMsDiff:D

    cmpg-double v2, v2, v6

    if-gez v2, :cond_ff

    .line 119
    iput-wide v8, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRoamScanTimeMsDiff:D

    .line 121
    :cond_ff
    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioOnFreqTimeMsDiff:D

    cmpg-double v2, v2, v6

    if-gez v2, :cond_107

    .line 122
    iput-wide v8, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioOnFreqTimeMsDiff:D

    .line 124
    :cond_107
    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalCcaBusyFreqTimeMsDiff:D

    cmpg-double v2, v2, v6

    if-gez v2, :cond_10f

    .line 125
    iput-wide v8, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalCcaBusyFreqTimeMsDiff:D

    .line 127
    :cond_10f
    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxBad:D

    cmpg-double v2, v2, v6

    if-gez v2, :cond_117

    .line 128
    iput-wide v8, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxBad:D

    :cond_117
    cmpg-double v0, v0, v6

    if-gez v0, :cond_11d

    .line 131
    iput-wide v8, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalBeaconRx:D

    .line 137
    :cond_11d
    iget-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxSuccessDiff:D

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    const-wide/high16 v1, 0x4008000000000000L    # 3.0

    if-nez v0, :cond_162

    iget-wide v3, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxRetriesDiff:D

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_130

    goto :goto_162

    .line 142
    :cond_130
    iget-wide v3, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxSuccessDiff:D

    iget-wide v10, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxRetriesDiff:D

    add-double v12, v3, v10

    iput-wide v12, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxAttempts:D

    cmpl-double v0, v12, v6

    if-eqz v0, :cond_15d

    cmpg-double v0, v12, v1

    if-gtz v0, :cond_144

    cmpl-double v0, v3, v6

    if-eqz v0, :cond_15d

    :cond_144
    if-eqz p1, :cond_147

    goto :goto_15d

    :cond_147
    div-double/2addr v3, v12

    .line 150
    iput-wide v3, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxSuccessDiffPerTxAttempt:D

    div-double/2addr v10, v12

    .line 151
    iput-wide v10, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxRetriesDiffPerTxAttempt:D

    .line 152
    iget-wide v3, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioTxTimeMsDiffPerTxAttempt:D

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_168

    .line 153
    iget-wide v3, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioTxTimeMsDiff:D

    iget-wide v10, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxAttempts:D

    div-double/2addr v3, v10

    iput-wide v3, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioTxTimeMsDiffPerTxAttempt:D

    goto :goto_168

    .line 147
    :cond_15d
    :goto_15d
    iput-wide v8, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxSuccessDiffPerTxAttempt:D

    .line 148
    iput-wide v8, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxRetriesDiffPerTxAttempt:D

    goto :goto_168

    .line 138
    :cond_162
    :goto_162
    iput-wide v8, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxSuccessDiffPerTxAttempt:D

    .line 139
    iput-wide v8, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxRetriesDiffPerTxAttempt:D

    .line 140
    iput-wide v8, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxAttempts:D

    .line 161
    :cond_168
    :goto_168
    iget-object v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->mStats:Landroid/net/wifi/WifiUsabilityStatsEntry;

    invoke-virtual {v0}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getLinkSpeedMbps()I

    move-result v0

    if-ltz v0, :cond_181

    iget-wide v3, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxAttempts:D

    cmpg-double v0, v3, v1

    if-lez v0, :cond_181

    if-eqz p1, :cond_179

    goto :goto_181

    .line 165
    :cond_179
    iget-object v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->mStats:Landroid/net/wifi/WifiUsabilityStatsEntry;

    invoke-virtual {v0}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getLinkSpeedMbps()I

    move-result v0

    int-to-double v3, v0

    goto :goto_182

    :cond_181
    :goto_181
    move-wide v3, v8

    :goto_182
    iput-wide v3, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->linkSpeedMbps:D

    .line 167
    iget-object v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->mStats:Landroid/net/wifi/WifiUsabilityStatsEntry;

    invoke-virtual {v0}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getRxLinkSpeedMbps()I

    move-result v0

    if-ltz v0, :cond_19d

    iget-wide v3, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRxSuccessDiff:D

    cmpg-double v0, v3, v1

    if-lez v0, :cond_19d

    if-eqz p1, :cond_195

    goto :goto_19d

    .line 171
    :cond_195
    iget-object p1, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->mStats:Landroid/net/wifi/WifiUsabilityStatsEntry;

    invoke-virtual {p1}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getRxLinkSpeedMbps()I

    move-result p1

    int-to-double v0, p1

    goto :goto_19e

    :cond_19d
    :goto_19d
    move-wide v0, v8

    :goto_19e
    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->rxLinkSpeedMbps:D

    .line 172
    iget-object p1, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->mStats:Landroid/net/wifi/WifiUsabilityStatsEntry;

    invoke-virtual {p1}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getRssi()I

    move-result p1

    int-to-double v0, p1

    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->rssi:D

    .line 175
    iget-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRxSuccessDiff:D

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result p1

    if-nez p1, :cond_1ce

    iget-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioRxTimeMsDiff:D

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result p1

    if-eqz p1, :cond_1ba

    goto :goto_1ce

    .line 178
    :cond_1ba
    iget-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRxSuccessDiff:D

    cmpl-double p1, v0, v6

    if-eqz p1, :cond_1cb

    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioRxTimeMsDiff:D

    cmpl-double p1, v2, v6

    if-nez p1, :cond_1c7

    goto :goto_1cb

    :cond_1c7
    div-double/2addr v2, v0

    .line 181
    iput-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioRxTimeMsDiffPerRxSuccess:D

    goto :goto_1d0

    .line 179
    :cond_1cb
    :goto_1cb
    iput-wide v8, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioRxTimeMsDiffPerRxSuccess:D

    goto :goto_1d0

    .line 176
    :cond_1ce
    :goto_1ce
    iput-wide v8, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioRxTimeMsDiffPerRxSuccess:D

    .line 187
    :goto_1d0
    iget-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxSuccessDiff:D

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result p1

    if-nez p1, :cond_214

    iget-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRxSuccessDiff:D

    .line 188
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result p1

    if-nez p1, :cond_214

    iget-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxRetriesDiff:D

    .line 189
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result p1

    if-eqz p1, :cond_1e9

    goto :goto_214

    .line 192
    :cond_1e9
    iget-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxSuccessDiff:D

    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRxSuccessDiff:D

    add-double/2addr v0, v2

    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxRetriesDiff:D

    add-double/2addr v0, v2

    .line 193
    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioOnTimeDiff:D

    iget-wide v4, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalScanTimeMsDiff:D

    sub-double v4, v2, v4

    cmpl-double p1, v0, v6

    if-nez p1, :cond_1fe

    .line 195
    iput-wide v8, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioOnTimeDiffPerAttempt:D

    goto :goto_216

    .line 197
    :cond_1fe
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result p1

    if-nez p1, :cond_211

    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalScanTimeMsDiff:D

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result p1

    if-eqz p1, :cond_20d

    goto :goto_211

    :cond_20d
    div-double/2addr v4, v0

    .line 200
    iput-wide v4, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioOnTimeDiffPerAttempt:D

    goto :goto_216

    .line 198
    :cond_211
    :goto_211
    iput-wide v8, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioOnTimeDiffPerAttempt:D

    goto :goto_216

    .line 190
    :cond_214
    :goto_214
    iput-wide v8, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalRadioOnTimeDiffPerAttempt:D

    .line 207
    :goto_216
    invoke-static {}, Lcom/android/server/wifi/ml_connected_scorer/FeatureUtils;->getMeanCcaBusyRatio()D

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalCcaBusyFreqTimeRatio:D

    .line 225
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result p1

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    if-nez p1, :cond_243

    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxRetriesDiffPerTxAttempt:D

    .line 226
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result p1

    if-nez p1, :cond_243

    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->linkSpeedMbps:D

    .line 227
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result p1

    if-nez p1, :cond_243

    .line 228
    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->linkSpeedMbps:D

    iget-wide v4, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxRetriesDiffPerTxAttempt:D

    sub-double v4, v0, v4

    mul-double/2addr v2, v4

    iget-wide v4, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalCcaBusyFreqTimeRatio:D

    sub-double v4, v0, v4

    mul-double/2addr v2, v4

    iput-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->estTxTput:D

    goto :goto_245

    .line 232
    :cond_243
    iput-wide v8, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->estTxTput:D

    .line 236
    :goto_245
    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalCcaBusyFreqTimeRatio:D

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result p1

    if-nez p1, :cond_25e

    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->rxLinkSpeedMbps:D

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result p1

    if-nez p1, :cond_25e

    .line 237
    iget-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->rxLinkSpeedMbps:D

    iget-wide v4, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalCcaBusyFreqTimeRatio:D

    sub-double/2addr v0, v4

    mul-double/2addr v2, v0

    iput-wide v2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->estRxTput:D

    return-void

    .line 239
    :cond_25e
    iput-wide v8, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->estRxTput:D

    return-void
.end method
