.class public Lcom/android/server/wifi/WifiLinkLayerStats;
.super Ljava/lang/Object;
.source "WifiLinkLayerStats.java"


# instance fields
.field public beacon_rx:I

.field public final channelStatsMap:Landroid/util/SparseArray;

.field public contentionNumSamplesBe:J

.field public contentionNumSamplesBk:J

.field public contentionNumSamplesVi:J

.field public contentionNumSamplesVo:J

.field public contentionTimeAvgBeInUsec:J

.field public contentionTimeAvgBkInUsec:J

.field public contentionTimeAvgViInUsec:J

.field public contentionTimeAvgVoInUsec:J

.field public contentionTimeMaxBeInUsec:J

.field public contentionTimeMaxBkInUsec:J

.field public contentionTimeMaxViInUsec:J

.field public contentionTimeMaxVoInUsec:J

.field public contentionTimeMinBeInUsec:J

.field public contentionTimeMinBkInUsec:J

.field public contentionTimeMinViInUsec:J

.field public contentionTimeMinVoInUsec:J

.field public links:[Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;

.field public lostmpdu_be:J

.field public lostmpdu_bk:J

.field public lostmpdu_vi:J

.field public lostmpdu_vo:J

.field public numRadios:I

.field public on_time:I

.field public on_time_background_scan:I

.field public on_time_hs20_scan:I

.field public on_time_nan_scan:I

.field public on_time_pno_scan:I

.field public on_time_roam_scan:I

.field public on_time_scan:I

.field public peerInfo:[Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;

.field public radioStats:[Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;

.field public retries_be:J

.field public retries_bk:J

.field public retries_vi:J

.field public retries_vo:J

.field public rssi_mgmt:I

.field public rx_time:I

.field public rxmpdu_be:J

.field public rxmpdu_bk:J

.field public rxmpdu_vi:J

.field public rxmpdu_vo:J

.field public timeSliceDutyCycleInPercent:S

.field public timeStampInMs:J

.field public tx_time:I

.field public tx_time_per_level:[I

.field public txmpdu_be:J

.field public txmpdu_bk:J

.field public txmpdu_vi:J

.field public txmpdu_vo:J

.field public version:Ljava/lang/String;

.field public wifiMloMode:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 353
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->channelStatsMap:Landroid/util/SparseArray;

    const/4 v0, -0x1

    .line 371
    iput-short v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->timeSliceDutyCycleInPercent:S

    return-void
.end method

.method private aggregatePacketStats()V
    .registers 9

    .line 762
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLinkLayerStats;->clearAggregatedPacketStats()V

    .line 763
    iget-object v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->links:[Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_7e

    aget-object v3, v0, v2

    .line 764
    iget-wide v4, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->rxmpdu_be:J

    iget-wide v6, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->rxmpdu_be:J

    add-long/2addr v4, v6

    iput-wide v4, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->rxmpdu_be:J

    .line 765
    iget-wide v4, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->txmpdu_be:J

    iget-wide v6, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->txmpdu_be:J

    add-long/2addr v4, v6

    iput-wide v4, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->txmpdu_be:J

    .line 766
    iget-wide v4, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->lostmpdu_be:J

    iget-wide v6, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->lostmpdu_be:J

    add-long/2addr v4, v6

    iput-wide v4, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->lostmpdu_be:J

    .line 767
    iget-wide v4, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->retries_be:J

    iget-wide v6, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->retries_be:J

    add-long/2addr v4, v6

    iput-wide v4, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->retries_be:J

    .line 769
    iget-wide v4, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->rxmpdu_bk:J

    iget-wide v6, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->rxmpdu_bk:J

    add-long/2addr v4, v6

    iput-wide v4, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->rxmpdu_bk:J

    .line 770
    iget-wide v4, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->txmpdu_bk:J

    iget-wide v6, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->txmpdu_bk:J

    add-long/2addr v4, v6

    iput-wide v4, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->txmpdu_bk:J

    .line 771
    iget-wide v4, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->lostmpdu_bk:J

    iget-wide v6, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->lostmpdu_bk:J

    add-long/2addr v4, v6

    iput-wide v4, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->lostmpdu_bk:J

    .line 772
    iget-wide v4, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->retries_bk:J

    iget-wide v6, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->retries_bk:J

    add-long/2addr v4, v6

    iput-wide v4, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->retries_bk:J

    .line 774
    iget-wide v4, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->rxmpdu_vi:J

    iget-wide v6, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->rxmpdu_vi:J

    add-long/2addr v4, v6

    iput-wide v4, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->rxmpdu_vi:J

    .line 775
    iget-wide v4, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->txmpdu_vi:J

    iget-wide v6, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->txmpdu_vi:J

    add-long/2addr v4, v6

    iput-wide v4, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->txmpdu_vi:J

    .line 776
    iget-wide v4, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->lostmpdu_vi:J

    iget-wide v6, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->lostmpdu_vi:J

    add-long/2addr v4, v6

    iput-wide v4, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->lostmpdu_vi:J

    .line 777
    iget-wide v4, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->retries_vi:J

    iget-wide v6, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->retries_vi:J

    add-long/2addr v4, v6

    iput-wide v4, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->retries_vi:J

    .line 779
    iget-wide v4, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->rxmpdu_vo:J

    iget-wide v6, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->rxmpdu_vo:J

    add-long/2addr v4, v6

    iput-wide v4, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->rxmpdu_vo:J

    .line 780
    iget-wide v4, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->txmpdu_vo:J

    iget-wide v6, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->txmpdu_vo:J

    add-long/2addr v4, v6

    iput-wide v4, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->txmpdu_vo:J

    .line 781
    iget-wide v4, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->lostmpdu_vo:J

    iget-wide v6, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->lostmpdu_vo:J

    add-long/2addr v4, v6

    iput-wide v4, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->lostmpdu_vo:J

    .line 782
    iget-wide v4, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->retries_vo:J

    iget-wide v6, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->retries_vo:J

    add-long/2addr v4, v6

    iput-wide v4, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->retries_vo:J

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_7e
    return-void
.end method

.method private aggregatePeerStats()V
    .registers 16

    .line 790
    iget-object v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->links:[Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;

    if-nez v0, :cond_6

    goto/16 :goto_a2

    .line 794
    :cond_6
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_a
    if-ge v3, v1, :cond_17

    aget-object v5, v0, v3

    .line 795
    iget-object v5, v5, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->peerInfo:[Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;

    if-eqz v5, :cond_14

    .line 796
    array-length v5, v5

    add-int/2addr v4, v5

    :cond_14
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    :cond_17
    if-nez v4, :cond_1b

    goto/16 :goto_a2

    .line 802
    :cond_1b
    new-array v0, v4, [Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;

    iput-object v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->peerInfo:[Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;

    .line 803
    iget-object v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->links:[Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;

    array-length v1, v0

    move v3, v2

    :goto_23
    if-ge v3, v1, :cond_a2

    aget-object v4, v0, v3

    .line 804
    iget-object v4, v4, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->peerInfo:[Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;

    if-nez v4, :cond_2d

    goto/16 :goto_9f

    .line 806
    :cond_2d
    array-length v5, v4

    move v6, v2

    move v7, v6

    :goto_30
    if-ge v6, v5, :cond_9f

    aget-object v8, v4, v6

    .line 807
    iget-object v9, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->peerInfo:[Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;

    new-instance v10, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;

    invoke-direct {v10}, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;-><init>()V

    aput-object v10, v9, v7

    .line 808
    iget-object v9, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->peerInfo:[Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;

    aget-object v9, v9, v7

    iget-short v10, v8, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;->staCount:S

    iput-short v10, v9, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;->staCount:S

    .line 809
    iget-short v10, v8, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;->chanUtil:S

    iput-short v10, v9, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;->chanUtil:S

    .line 810
    iget-object v10, v8, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;->rateStats:[Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;

    if-nez v10, :cond_4e

    goto :goto_9c

    .line 811
    :cond_4e
    array-length v10, v10

    new-array v10, v10, [Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;

    iput-object v10, v9, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;->rateStats:[Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;

    .line 813
    iget-object v8, v8, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;->rateStats:[Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;

    array-length v9, v8

    move v10, v2

    move v11, v10

    :goto_58
    if-ge v10, v9, :cond_9a

    aget-object v12, v8, v10

    .line 814
    iget-object v13, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->peerInfo:[Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;

    aget-object v13, v13, v7

    iget-object v13, v13, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;->rateStats:[Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;

    new-instance v14, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;

    invoke-direct {v14}, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;-><init>()V

    aput-object v14, v13, v11

    .line 815
    iget-object v13, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->peerInfo:[Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;

    aget-object v13, v13, v7

    iget-object v13, v13, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;->rateStats:[Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;

    aget-object v13, v13, v11

    iget v14, v12, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->preamble:I

    iput v14, v13, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->preamble:I

    .line 816
    iget v14, v12, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->nss:I

    iput v14, v13, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->nss:I

    .line 817
    iget v14, v12, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->bw:I

    iput v14, v13, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->bw:I

    .line 818
    iget v14, v12, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->rateMcsIdx:I

    iput v14, v13, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->rateMcsIdx:I

    .line 819
    iget v14, v12, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->bitRateInKbps:I

    iput v14, v13, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->bitRateInKbps:I

    .line 820
    iget v14, v12, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->txMpdu:I

    iput v14, v13, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->txMpdu:I

    .line 821
    iget v14, v12, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->rxMpdu:I

    iput v14, v13, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->rxMpdu:I

    .line 822
    iget v14, v12, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->mpduLost:I

    iput v14, v13, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->mpduLost:I

    .line 823
    iget v12, v12, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->retries:I

    iput v12, v13, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->retries:I

    add-int/lit8 v11, v11, 0x1

    add-int/lit8 v10, v10, 0x1

    goto :goto_58

    :cond_9a
    add-int/lit8 v7, v7, 0x1

    :goto_9c
    add-int/lit8 v6, v6, 0x1

    goto :goto_30

    :cond_9f
    :goto_9f
    add-int/lit8 v3, v3, 0x1

    goto :goto_23

    :cond_a2
    :goto_a2
    return-void
.end method

.method private clearAggregatedPacketStats()V
    .registers 3

    const-wide/16 v0, 0x0

    .line 737
    iput-wide v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->rxmpdu_be:J

    .line 738
    iput-wide v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->txmpdu_be:J

    .line 739
    iput-wide v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->lostmpdu_be:J

    .line 740
    iput-wide v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->retries_be:J

    .line 742
    iput-wide v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->rxmpdu_bk:J

    .line 743
    iput-wide v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->txmpdu_bk:J

    .line 744
    iput-wide v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->lostmpdu_bk:J

    .line 745
    iput-wide v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->retries_bk:J

    .line 747
    iput-wide v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->rxmpdu_vi:J

    .line 748
    iput-wide v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->txmpdu_vi:J

    .line 749
    iput-wide v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->lostmpdu_vi:J

    .line 750
    iput-wide v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->retries_vi:J

    .line 752
    iput-wide v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->rxmpdu_vo:J

    .line 753
    iput-wide v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->txmpdu_vo:J

    .line 754
    iput-wide v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->lostmpdu_vo:J

    .line 755
    iput-wide v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->retries_vo:J

    return-void
.end method

.method private getBestLinkIndex()I
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 728
    :goto_2
    iget-object v2, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->links:[Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;

    array-length v3, v2

    if-ge v1, v3, :cond_15

    .line 729
    aget-object v3, v2, v1

    iget v3, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->rssi_mgmt:I

    aget-object v2, v2, v0

    iget v2, v2, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->rssi_mgmt:I

    if-le v3, v2, :cond_12

    move v0, v1

    :cond_12
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_15
    return v0
.end method


# virtual methods
.method public aggregateLinkLayerStats()V
    .registers 4

    .line 840
    iget-object v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->links:[Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;

    invoke-static {v0}, Lcom/android/server/wifi/util/ArrayUtils;->isEmpty([Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 841
    :cond_9
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLinkLayerStats;->getBestLinkIndex()I

    move-result v0

    .line 842
    iget-object v1, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->links:[Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;

    aget-object v0, v1, v0

    iget v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->rssi_mgmt:I

    iput v1, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->rssi_mgmt:I

    .line 843
    iget v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->beacon_rx:I

    iput v1, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->beacon_rx:I

    .line 844
    iget-short v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->timeSliceDutyCycleInPercent:S

    iput-short v1, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->timeSliceDutyCycleInPercent:S

    .line 845
    iget-wide v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMinBeInUsec:J

    iput-wide v1, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->contentionTimeMinBeInUsec:J

    .line 846
    iget-wide v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMaxBeInUsec:J

    iput-wide v1, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->contentionTimeMaxBeInUsec:J

    .line 847
    iget-wide v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeAvgBeInUsec:J

    iput-wide v1, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->contentionTimeAvgBeInUsec:J

    .line 848
    iget-wide v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionNumSamplesBe:J

    iput-wide v1, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->contentionNumSamplesBe:J

    .line 849
    iget-wide v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMinBkInUsec:J

    iput-wide v1, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->contentionTimeMinBkInUsec:J

    .line 850
    iget-wide v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMaxBkInUsec:J

    iput-wide v1, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->contentionTimeMaxBkInUsec:J

    .line 851
    iget-wide v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeAvgBkInUsec:J

    iput-wide v1, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->contentionTimeAvgBkInUsec:J

    .line 852
    iget-wide v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionNumSamplesBk:J

    iput-wide v1, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->contentionNumSamplesBk:J

    .line 853
    iget-wide v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMinViInUsec:J

    iput-wide v1, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->contentionTimeMinViInUsec:J

    .line 854
    iget-wide v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMaxViInUsec:J

    iput-wide v1, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->contentionTimeMaxViInUsec:J

    .line 855
    iget-wide v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeAvgViInUsec:J

    iput-wide v1, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->contentionTimeAvgViInUsec:J

    .line 856
    iget-wide v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionNumSamplesVi:J

    iput-wide v1, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->contentionNumSamplesVi:J

    .line 857
    iget-wide v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMinVoInUsec:J

    iput-wide v1, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->contentionTimeMinVoInUsec:J

    .line 858
    iget-wide v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMaxVoInUsec:J

    iput-wide v1, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->contentionTimeMaxVoInUsec:J

    .line 859
    iget-wide v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeAvgVoInUsec:J

    iput-wide v1, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->contentionTimeAvgVoInUsec:J

    .line 860
    iget-wide v0, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionNumSamplesVo:J

    iput-wide v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->contentionNumSamplesVo:J

    .line 861
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLinkLayerStats;->aggregatePacketStats()V

    .line 862
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLinkLayerStats;->aggregatePeerStats()V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 34

    move-object/from16 v0, p0

    .line 507
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " WifiLinkLayerStats: \n version of StaLinkLayerStats: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 510
    iget-object v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->version:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n my bss beacon rx: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 511
    iget v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->beacon_rx:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n RSSI mgmt: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 512
    iget v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->rssi_mgmt:I

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\n BE :  rx="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 513
    iget-wide v4, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->rxmpdu_be:J

    invoke-static {v4, v5}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 514
    const-string v4, " tx="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->txmpdu_be:J

    invoke-static {v5, v6}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 515
    const-string v5, " lost="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v6, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->lostmpdu_be:J

    invoke-static {v6, v7}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 516
    const-string v6, " retries="

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v7, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->retries_be:J

    invoke-static {v7, v8}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\n contention_time_min"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 517
    iget-wide v8, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->contentionTimeMinBeInUsec:J

    .line 518
    invoke-static {v8, v9}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 519
    const-string v8, " contention_time_max"

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v9, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->contentionTimeMaxBeInUsec:J

    .line 520
    invoke-static {v9, v10}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "\n contention_time_avg"

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 521
    iget-wide v10, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->contentionTimeAvgBeInUsec:J

    .line 522
    invoke-static {v10, v11}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 523
    const-string v10, " contention_num_samples"

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v11, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->contentionNumSamplesBe:J

    .line 524
    invoke-static {v11, v12}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "\n BK :  rx="

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 525
    iget-wide v12, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->rxmpdu_bk:J

    invoke-static {v12, v13}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 526
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v12, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->txmpdu_bk:J

    invoke-static {v12, v13}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 527
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v12, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->lostmpdu_bk:J

    invoke-static {v12, v13}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 528
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v12, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->retries_bk:J

    invoke-static {v12, v13}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 529
    iget-wide v12, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->contentionTimeMinBkInUsec:J

    .line 530
    invoke-static {v12, v13}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 531
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v12, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->contentionTimeMaxBkInUsec:J

    .line 532
    invoke-static {v12, v13}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 533
    iget-wide v12, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->contentionTimeAvgBkInUsec:J

    .line 534
    invoke-static {v12, v13}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 535
    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v12, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->contentionNumSamplesBk:J

    .line 536
    invoke-static {v12, v13}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "\n VI :  rx="

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 537
    iget-wide v13, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->rxmpdu_vi:J

    invoke-static {v13, v14}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 538
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v13, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->txmpdu_vi:J

    invoke-static {v13, v14}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 539
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v13, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->lostmpdu_vi:J

    invoke-static {v13, v14}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 540
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v13, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->retries_vi:J

    invoke-static {v13, v14}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 541
    iget-wide v13, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->contentionTimeMinViInUsec:J

    .line 542
    invoke-static {v13, v14}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 543
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v13, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->contentionTimeMaxViInUsec:J

    .line 544
    invoke-static {v13, v14}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 545
    iget-wide v13, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->contentionTimeAvgViInUsec:J

    .line 546
    invoke-static {v13, v14}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 547
    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v13, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->contentionNumSamplesVi:J

    .line 548
    invoke-static {v13, v14}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "\n VO :  rx="

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 549
    iget-wide v14, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->rxmpdu_vo:J

    invoke-static {v14, v15}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 550
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v14, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->txmpdu_vo:J

    invoke-static {v14, v15}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 551
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v14, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->lostmpdu_vo:J

    invoke-static {v14, v15}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 552
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v14, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->retries_vo:J

    invoke-static {v14, v15}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 553
    iget-wide v14, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->contentionTimeMinVoInUsec:J

    .line 554
    invoke-static {v14, v15}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 555
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v14, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->contentionTimeMaxVoInUsec:J

    .line 556
    invoke-static {v14, v15}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 557
    iget-wide v14, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->contentionTimeAvgVoInUsec:J

    .line 558
    invoke-static {v14, v15}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 559
    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v14, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->contentionNumSamplesVo:J

    .line 560
    invoke-static {v14, v15}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v14, 0xa

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 561
    iget-object v15, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->links:[Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;

    const-string v14, " bw="

    move-object/from16 v16, v15

    const-string v15, " nss="

    move-object/from16 v17, v14

    const-string v14, " preamble="

    move-object/from16 v18, v15

    const-string v15, " chanUtil="

    move-object/from16 v19, v14

    const-string v14, " staCount="

    move-object/from16 v20, v15

    const-string v15, " Number of peers="

    const/16 v21, 0x0

    if-eqz v16, :cond_4f9

    move-object/from16 v16, v14

    .line 562
    const-string v14, "Per link stats: Number of links = "

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v14, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->links:[Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;

    array-length v14, v14

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, "\n"

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v22, v15

    .line 564
    iget-object v15, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->links:[Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;

    move-object/from16 v23, v14

    array-length v14, v15

    move-object/from16 v24, v15

    move/from16 v15, v21

    :goto_1fe
    if-ge v15, v14, :cond_4ec

    move/from16 v25, v14

    aget-object v14, v24, v15

    move/from16 v26, v15

    .line 565
    const-string v15, " link id: "

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v15, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->link_id:I

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v15, "\n bss beacon rx: "

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 566
    iget v15, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->beacon_rx:I

    invoke-static {v15}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 568
    iget v15, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->rssi_mgmt:I

    invoke-static {v15}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object v15, v2

    move-object/from16 v27, v3

    .line 569
    iget-wide v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->rxmpdu_be:J

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 570
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->txmpdu_be:J

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 571
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->lostmpdu_be:J

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 572
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->retries_be:J

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 573
    iget-wide v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMinBeInUsec:J

    .line 574
    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 575
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMaxBeInUsec:J

    .line 576
    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 577
    iget-wide v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeAvgBeInUsec:J

    .line 578
    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 579
    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionNumSamplesBe:J

    .line 580
    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 581
    iget-wide v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->rxmpdu_bk:J

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 582
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->txmpdu_bk:J

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 583
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->lostmpdu_bk:J

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 584
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->retries_bk:J

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 585
    iget-wide v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMinBkInUsec:J

    .line 586
    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 587
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMaxBkInUsec:J

    .line 588
    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 589
    iget-wide v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeAvgBkInUsec:J

    .line 590
    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 591
    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionNumSamplesBk:J

    .line 592
    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 593
    iget-wide v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->rxmpdu_vi:J

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 594
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->txmpdu_vi:J

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 595
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->lostmpdu_vi:J

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 596
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->retries_vi:J

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 597
    iget-wide v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMinViInUsec:J

    .line 598
    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 599
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMaxViInUsec:J

    .line 600
    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 601
    iget-wide v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeAvgViInUsec:J

    .line 602
    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 603
    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionNumSamplesVi:J

    .line 604
    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 605
    iget-wide v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->rxmpdu_vo:J

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 606
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->txmpdu_vo:J

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 607
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->lostmpdu_vo:J

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 608
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->retries_vo:J

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 609
    iget-wide v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMinVoInUsec:J

    .line 610
    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 611
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMaxVoInUsec:J

    .line 612
    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 613
    iget-wide v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeAvgVoInUsec:J

    .line 614
    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 615
    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionNumSamplesVo:J

    .line 616
    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n Duty cycle of the link="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 617
    iget-short v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->timeSliceDutyCycleInPercent:S

    .line 618
    invoke-static {v2}, Ljava/lang/Short;->toString(S)Ljava/lang/String;

    move-result-object v2

    .line 617
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v2, v23

    .line 618
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 619
    iget-object v3, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->peerInfo:[Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;

    if-eqz v3, :cond_4c4

    move-object/from16 v3, v22

    .line 620
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v23, v2

    iget-object v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->peerInfo:[Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;

    array-length v2, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 621
    iget-object v2, v14, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->peerInfo:[Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;

    array-length v14, v2

    move-object/from16 v22, v2

    move/from16 v2, v21

    :goto_3dd
    if-ge v2, v14, :cond_4ad

    move/from16 v28, v2

    aget-object v2, v22, v28

    move-object/from16 v29, v4

    move-object/from16 v4, v16

    .line 622
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v16, v5

    iget-short v5, v2, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;->staCount:S

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v5, v20

    .line 623
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v20, v7

    iget-short v7, v2, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;->chanUtil:S

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v7, 0xa

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 624
    iget-object v2, v2, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;->rateStats:[Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;

    if-eqz v2, :cond_487

    .line 625
    array-length v7, v2

    move-object/from16 v30, v2

    move/from16 v2, v21

    :goto_40b
    if-ge v2, v7, :cond_487

    move/from16 v31, v2

    aget-object v2, v30, v31

    move/from16 v32, v7

    move-object/from16 v7, v19

    .line 626
    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v19, v8

    iget v8, v2, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->preamble:I

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v8, v18

    .line 627
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v18, v9

    iget v9, v2, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->nss:I

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v9, v17

    .line 628
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v17, v10

    iget v10, v2, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->bw:I

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " rateMcsIdx="

    .line 629
    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v10, v2, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->rateMcsIdx:I

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " bitRateInKbps="

    .line 630
    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v10, v2, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->bitRateInKbps:I

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, "\n txMpdu="

    .line 631
    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 633
    iget v10, v2, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->txMpdu:I

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " rxMpdu="

    .line 634
    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v10, v2, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->rxMpdu:I

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " mpduLost="

    .line 635
    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v10, v2, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->mpduLost:I

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 636
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v2, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->retries:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v31, 0x1

    move-object/from16 v10, v17

    move-object/from16 v17, v9

    move-object/from16 v9, v18

    move-object/from16 v18, v8

    move-object/from16 v8, v19

    move-object/from16 v19, v7

    move/from16 v7, v32

    goto :goto_40b

    :cond_487
    move-object/from16 v7, v19

    move-object/from16 v19, v8

    move-object/from16 v8, v18

    move-object/from16 v18, v9

    move-object/from16 v9, v17

    move-object/from16 v17, v10

    add-int/lit8 v2, v28, 0x1

    move-object/from16 v10, v17

    move-object/from16 v17, v9

    move-object/from16 v9, v18

    move-object/from16 v18, v8

    move-object/from16 v8, v19

    move-object/from16 v19, v7

    move-object/from16 v7, v20

    move-object/from16 v20, v5

    move-object/from16 v5, v16

    move-object/from16 v16, v4

    move-object/from16 v4, v29

    goto/16 :goto_3dd

    :cond_4ad
    :goto_4ad
    move-object/from16 v29, v4

    move-object/from16 v4, v16

    move-object/from16 v16, v5

    move-object/from16 v5, v20

    move-object/from16 v20, v7

    move-object/from16 v7, v19

    move-object/from16 v19, v8

    move-object/from16 v8, v18

    move-object/from16 v18, v9

    move-object/from16 v9, v17

    move-object/from16 v17, v10

    goto :goto_4c9

    :cond_4c4
    move-object/from16 v23, v2

    move-object/from16 v3, v22

    goto :goto_4ad

    :goto_4c9
    add-int/lit8 v2, v26, 0x1

    move-object v10, v15

    move v15, v2

    move-object v2, v10

    move-object/from16 v22, v3

    move-object/from16 v10, v17

    move/from16 v14, v25

    move-object/from16 v3, v27

    move-object/from16 v17, v9

    move-object/from16 v9, v18

    move-object/from16 v18, v8

    move-object/from16 v8, v19

    move-object/from16 v19, v7

    move-object/from16 v7, v20

    move-object/from16 v20, v5

    move-object/from16 v5, v16

    move-object/from16 v16, v4

    move-object/from16 v4, v29

    goto/16 :goto_1fe

    :cond_4ec
    move-object/from16 v4, v16

    move-object/from16 v3, v22

    :goto_4f0
    move-object/from16 v9, v17

    move-object/from16 v8, v18

    move-object/from16 v7, v19

    move-object/from16 v5, v20

    goto :goto_4fc

    :cond_4f9
    move-object v4, v14

    move-object v3, v15

    goto :goto_4f0

    .line 644
    :goto_4fc
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v10, " numRadios="

    invoke-direct {v2, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v10, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->numRadios:I

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " on_time= "

    .line 645
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " tx_time="

    .line 646
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->tx_time:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " rx_time="

    .line 647
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->rx_time:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " scan_time="

    .line 648
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_scan:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n nan_scan_time="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 649
    iget v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_nan_scan:I

    .line 650
    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n g_scan_time="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 651
    iget v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_background_scan:I

    .line 652
    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n roam_scan_time="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 653
    iget v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_roam_scan:I

    .line 654
    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n pno_scan_time="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 655
    iget v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_pno_scan:I

    .line 656
    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n hs2.0_scan_time="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 657
    iget v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_hs20_scan:I

    .line 658
    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v10, " tx_time_per_level="

    invoke-direct {v2, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v10, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->tx_time_per_level:[I

    .line 659
    invoke-static {v10}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n Number of channel stats="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 660
    iget-object v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->channelStatsMap:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    .line 661
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v10, 0xa

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move/from16 v10, v21

    :goto_5be
    if-ge v10, v2, :cond_5ee

    .line 663
    iget-object v11, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->channelStatsMap:Landroid/util/SparseArray;

    invoke-virtual {v11, v10}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;

    .line 664
    const-string v12, " Frequency="

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v12, v11, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->frequency:I

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, " radioOnTimeMs="

    .line 665
    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v12, v11, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->radioOnTimeMs:I

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, " ccaBusyTimeMs="

    .line 666
    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v11, v11, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->ccaBusyTimeMs:I

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v11, 0xa

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v10, v10, 0x1

    goto :goto_5be

    .line 668
    :cond_5ee
    iget-object v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->radioStats:[Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;

    if-nez v2, :cond_5f5

    move/from16 v2, v21

    goto :goto_5f6

    :cond_5f5
    array-length v2, v2

    .line 669
    :goto_5f6
    const-string v10, " Individual radio stats: numRadios="

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v10, 0xa

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move/from16 v10, v21

    :goto_605
    if-ge v10, v2, :cond_6e5

    .line 671
    iget-object v11, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->radioStats:[Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;

    aget-object v11, v11, v10

    .line 672
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, " radio_id="

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v13, v11, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->radio_id:I

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " on_time="

    .line 673
    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v12, v11, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->on_time:I

    invoke-static {v12}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " tx_time="

    .line 674
    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v12, v11, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->tx_time:I

    invoke-static {v12}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " rx_time="

    .line 675
    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v12, v11, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->rx_time:I

    invoke-static {v12}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " scan_time="

    .line 676
    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v12, v11, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->on_time_scan:I

    invoke-static {v12}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "\n nan_scan_time="

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 677
    iget v12, v11, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->on_time_nan_scan:I

    .line 678
    invoke-static {v12}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "\n g_scan_time="

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 679
    iget v12, v11, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->on_time_background_scan:I

    .line 680
    invoke-static {v12}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "\n roam_scan_time="

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 681
    iget v12, v11, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->on_time_roam_scan:I

    .line 682
    invoke-static {v12}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "\n pno_scan_time="

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 683
    iget v12, v11, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->on_time_pno_scan:I

    .line 684
    invoke-static {v12}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "\n hs2.0_scan_time="

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 685
    iget v12, v11, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->on_time_hs20_scan:I

    .line 686
    invoke-static {v12}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "\n Number of channel stats="

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 687
    iget-object v12, v11, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->channelStatsMap:Landroid/util/SparseArray;

    invoke-virtual {v12}, Landroid/util/SparseArray;->size()I

    move-result v12

    .line 688
    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v13, 0xa

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move/from16 v13, v21

    :goto_6b1
    if-ge v13, v12, :cond_6e1

    .line 690
    iget-object v14, v11, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->channelStatsMap:Landroid/util/SparseArray;

    invoke-virtual {v14, v13}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;

    .line 691
    const-string v15, " Frequency="

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v15, v14, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->frequency:I

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v15, " radioOnTimeMs="

    .line 692
    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v15, v14, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->radioOnTimeMs:I

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v15, " ccaBusyTimeMs="

    .line 693
    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v14, v14, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->ccaBusyTimeMs:I

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v14, 0xa

    .line 694
    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v13, v13, 0x1

    goto :goto_6b1

    :cond_6e1
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_605

    .line 697
    :cond_6e5
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v10, " ts="

    invoke-direct {v2, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v10, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->timeStampInMs:J

    invoke-virtual {v2, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 698
    iget-object v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->peerInfo:[Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;

    if-nez v2, :cond_6ff

    move/from16 v2, v21

    goto :goto_700

    :cond_6ff
    array-length v2, v2

    .line 699
    :goto_700
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v10, 0xa

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move/from16 v3, v21

    :goto_70d
    if-ge v3, v2, :cond_797

    .line 701
    iget-object v11, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->peerInfo:[Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;

    aget-object v11, v11, v3

    .line 702
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-short v12, v11, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;->staCount:S

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 703
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-short v12, v11, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;->chanUtil:S

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 704
    iget-object v10, v11, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;->rateStats:[Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;

    if-nez v10, :cond_72d

    move/from16 v10, v21

    goto :goto_72e

    :cond_72d
    array-length v10, v10

    :goto_72e
    move/from16 v12, v21

    :goto_730
    if-ge v12, v10, :cond_790

    .line 706
    iget-object v13, v11, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;->rateStats:[Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;

    aget-object v13, v13, v12

    .line 707
    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v14, v13, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->preamble:I

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 708
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v14, v13, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->nss:I

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 709
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v14, v13, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->bw:I

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, " rateMcsIdx="

    .line 710
    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v14, v13, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->rateMcsIdx:I

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, " bitRateInKbps="

    .line 711
    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v14, v13, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->bitRateInKbps:I

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, "\n txMpdu="

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 712
    iget v14, v13, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->txMpdu:I

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, " rxMpdu="

    .line 713
    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v14, v13, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->rxMpdu:I

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, " mpduLost="

    .line 714
    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v14, v13, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->mpduLost:I

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 715
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v13, v13, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->retries:I

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v13, 0xa

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v12, v12, 0x1

    goto :goto_730

    :cond_790
    const/16 v13, 0xa

    add-int/lit8 v3, v3, 0x1

    move v10, v13

    goto/16 :goto_70d

    .line 718
    :cond_797
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
