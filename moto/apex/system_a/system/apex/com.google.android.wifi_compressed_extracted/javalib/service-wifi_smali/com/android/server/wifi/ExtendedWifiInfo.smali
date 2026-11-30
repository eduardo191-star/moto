.class public Lcom/android/server/wifi/ExtendedWifiInfo;
.super Landroid/net/wifi/WifiInfo;
.source "ExtendedWifiInfo.java"


# instance fields
.field private final mIfaceName:Ljava/lang/String;

.field private mLastPacketCountUpdateTimeStamp:J

.field private mLastSource:I

.field private final mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiGlobals;Ljava/lang/String;)V
    .registers 5

    .line 39
    invoke-direct {p0}, Landroid/net/wifi/WifiInfo;-><init>()V

    const/4 v0, 0x0

    .line 36
    iput v0, p0, Lcom/android/server/wifi/ExtendedWifiInfo;->mLastSource:I

    const-wide/high16 v0, -0x8000000000000000L

    .line 37
    iput-wide v0, p0, Lcom/android/server/wifi/ExtendedWifiInfo;->mLastPacketCountUpdateTimeStamp:J

    .line 40
    iput-object p1, p0, Lcom/android/server/wifi/ExtendedWifiInfo;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 41
    iput-object p2, p0, Lcom/android/server/wifi/ExtendedWifiInfo;->mIfaceName:Ljava/lang/String;

    return-void
.end method

.method private updateMloRates(IIJJJJJ)V
    .registers 34

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-wide/from16 v2, p3

    move-wide/from16 v4, p5

    move-wide/from16 v6, p7

    move-wide/from16 v8, p9

    move-wide/from16 v10, p11

    .line 96
    invoke-virtual/range {p0 .. p1}, Lcom/android/server/wifi/ExtendedWifiInfo;->getAffiliatedMloLink(I)Landroid/net/wifi/MloLink;

    move-result-object v12

    if-nez v12, :cond_15

    return-void

    .line 98
    :cond_15
    iget v13, v0, Lcom/android/server/wifi/ExtendedWifiInfo;->mLastSource:I

    if-ne v1, v13, :cond_b0

    iget-wide v13, v12, Landroid/net/wifi/MloLink;->lastPacketCountUpdateTimeStamp:J

    const-wide/high16 v15, -0x8000000000000000L

    cmp-long v13, v13, v15

    if-eqz v13, :cond_b0

    iget-wide v13, v12, Landroid/net/wifi/MloLink;->lastPacketCountUpdateTimeStamp:J

    cmp-long v13, v13, v10

    if-gez v13, :cond_b0

    iget-wide v13, v12, Landroid/net/wifi/MloLink;->txBad:J

    cmp-long v13, v13, v6

    if-gtz v13, :cond_b0

    iget-wide v13, v12, Landroid/net/wifi/MloLink;->txSuccess:J

    cmp-long v13, v13, v2

    if-gtz v13, :cond_b0

    iget-wide v13, v12, Landroid/net/wifi/MloLink;->rxSuccess:J

    cmp-long v13, v13, v8

    if-gtz v13, :cond_b0

    iget-wide v13, v12, Landroid/net/wifi/MloLink;->txRetries:J

    cmp-long v13, v13, v4

    if-gtz v13, :cond_b0

    .line 105
    iget-wide v0, v12, Landroid/net/wifi/MloLink;->lastPacketCountUpdateTimeStamp:J

    sub-long v0, v10, v0

    long-to-double v0, v0

    const-wide/high16 v13, -0x4010000000000000L    # -1.0

    mul-double/2addr v13, v0

    const-wide v15, 0x40a7700000000000L    # 3000.0

    div-double/2addr v13, v15

    .line 106
    invoke-static {v13, v14}, Ljava/lang/Math;->exp(D)D

    move-result-wide v13

    const-wide/high16 v15, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v15, v13

    .line 110
    invoke-virtual {v12}, Landroid/net/wifi/MloLink;->getLostTxPacketsPerSecond()D

    move-result-wide v17

    mul-double v17, v17, v13

    move-wide/from16 p0, v0

    iget-wide v0, v12, Landroid/net/wifi/MloLink;->txBad:J

    sub-long v0, v6, v0

    long-to-double v0, v0

    const-wide v19, 0x408f400000000000L    # 1000.0

    mul-double v0, v0, v19

    div-double v0, v0, p0

    mul-double/2addr v0, v15

    add-double v0, v17, v0

    .line 109
    invoke-virtual {v12, v0, v1}, Landroid/net/wifi/MloLink;->setLostTxPacketsPerSecond(D)V

    .line 113
    invoke-virtual {v12}, Landroid/net/wifi/MloLink;->getSuccessfulTxPacketsPerSecond()D

    move-result-wide v0

    mul-double/2addr v0, v13

    move-wide/from16 v17, v0

    iget-wide v0, v12, Landroid/net/wifi/MloLink;->txSuccess:J

    sub-long v0, v2, v0

    long-to-double v0, v0

    mul-double v0, v0, v19

    div-double v0, v0, p0

    mul-double/2addr v0, v15

    add-double v0, v17, v0

    .line 112
    invoke-virtual {v12, v0, v1}, Landroid/net/wifi/MloLink;->setSuccessfulTxPacketsPerSecond(D)V

    .line 116
    invoke-virtual {v12}, Landroid/net/wifi/MloLink;->getSuccessfulRxPacketsPerSecond()D

    move-result-wide v0

    mul-double/2addr v0, v13

    move-wide/from16 v17, v0

    iget-wide v0, v12, Landroid/net/wifi/MloLink;->rxSuccess:J

    sub-long v0, v8, v0

    long-to-double v0, v0

    mul-double v0, v0, v19

    div-double v0, v0, p0

    mul-double/2addr v0, v15

    add-double v0, v17, v0

    .line 115
    invoke-virtual {v12, v0, v1}, Landroid/net/wifi/MloLink;->setSuccessfulRxPacketsPerSecond(D)V

    .line 119
    invoke-virtual {v12}, Landroid/net/wifi/MloLink;->getRetriedTxPacketsPerSecond()D

    move-result-wide v0

    mul-double/2addr v0, v13

    iget-wide v13, v12, Landroid/net/wifi/MloLink;->txRetries:J

    sub-long v13, v4, v13

    long-to-double v13, v13

    mul-double v13, v13, v19

    div-double v13, v13, p0

    mul-double/2addr v13, v15

    add-double/2addr v0, v13

    .line 118
    invoke-virtual {v12, v0, v1}, Landroid/net/wifi/MloLink;->setRetriedTxPacketsRate(D)V

    goto :goto_c0

    :cond_b0
    const-wide/16 v13, 0x0

    .line 125
    invoke-virtual {v12, v13, v14}, Landroid/net/wifi/MloLink;->setLostTxPacketsPerSecond(D)V

    .line 126
    invoke-virtual {v12, v13, v14}, Landroid/net/wifi/MloLink;->setSuccessfulTxPacketsPerSecond(D)V

    .line 127
    invoke-virtual {v12, v13, v14}, Landroid/net/wifi/MloLink;->setSuccessfulRxPacketsPerSecond(D)V

    .line 128
    invoke-virtual {v12, v13, v14}, Landroid/net/wifi/MloLink;->setRetriedTxPacketsRate(D)V

    .line 129
    iput v1, v0, Lcom/android/server/wifi/ExtendedWifiInfo;->mLastSource:I

    .line 131
    :goto_c0
    iput-wide v6, v12, Landroid/net/wifi/MloLink;->txBad:J

    .line 132
    iput-wide v2, v12, Landroid/net/wifi/MloLink;->txSuccess:J

    .line 133
    iput-wide v8, v12, Landroid/net/wifi/MloLink;->rxSuccess:J

    .line 134
    iput-wide v4, v12, Landroid/net/wifi/MloLink;->txRetries:J

    .line 135
    iput-wide v10, v12, Landroid/net/wifi/MloLink;->lastPacketCountUpdateTimeStamp:J

    return-void
.end method

.method private updateWifiInfoRates(IJJJJJ)V
    .registers 36

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-wide/from16 v2, p2

    move-wide/from16 v4, p4

    move-wide/from16 v6, p6

    move-wide/from16 v8, p8

    move-wide/from16 v10, p10

    .line 140
    iget v12, v0, Lcom/android/server/wifi/ExtendedWifiInfo;->mLastSource:I

    if-ne v1, v12, :cond_ad

    iget-wide v12, v0, Lcom/android/server/wifi/ExtendedWifiInfo;->mLastPacketCountUpdateTimeStamp:J

    const-wide/high16 v14, -0x8000000000000000L

    cmp-long v14, v12, v14

    if-eqz v14, :cond_ad

    cmp-long v12, v12, v10

    if-gez v12, :cond_ad

    iget-wide v12, v0, Lcom/android/server/wifi/ExtendedWifiInfo;->txBad:J

    cmp-long v12, v12, v6

    if-gtz v12, :cond_ad

    iget-wide v12, v0, Lcom/android/server/wifi/ExtendedWifiInfo;->txSuccess:J

    cmp-long v12, v12, v2

    if-gtz v12, :cond_ad

    iget-wide v12, v0, Lcom/android/server/wifi/ExtendedWifiInfo;->rxSuccess:J

    cmp-long v12, v12, v8

    if-gtz v12, :cond_ad

    iget-wide v12, v0, Lcom/android/server/wifi/ExtendedWifiInfo;->txRetries:J

    cmp-long v12, v12, v4

    if-gtz v12, :cond_ad

    .line 147
    iget-wide v12, v0, Lcom/android/server/wifi/ExtendedWifiInfo;->mLastPacketCountUpdateTimeStamp:J

    sub-long v12, v10, v12

    long-to-double v12, v12

    const-wide/high16 v14, -0x4010000000000000L    # -1.0

    mul-double/2addr v14, v12

    const-wide v16, 0x40a7700000000000L    # 3000.0

    div-double v14, v14, v16

    .line 148
    invoke-static {v14, v15}, Ljava/lang/Math;->exp(D)D

    move-result-wide v14

    const-wide/high16 v16, 0x3ff0000000000000L    # 1.0

    sub-double v16, v16, v14

    .line 151
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getLostTxPacketsPerSecond()D

    move-result-wide v18

    mul-double v18, v18, v14

    move-wide/from16 v20, v12

    iget-wide v12, v0, Lcom/android/server/wifi/ExtendedWifiInfo;->txBad:J

    sub-long v12, v6, v12

    long-to-double v12, v12

    const-wide v22, 0x408f400000000000L    # 1000.0

    mul-double v12, v12, v22

    div-double v12, v12, v20

    mul-double v12, v12, v16

    add-double v12, v18, v12

    invoke-virtual {v0, v12, v13}, Lcom/android/server/wifi/ExtendedWifiInfo;->setLostTxPacketsPerSecond(D)V

    .line 154
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getSuccessfulTxPacketsPerSecond()D

    move-result-wide v12

    mul-double/2addr v12, v14

    move-wide/from16 v18, v12

    iget-wide v12, v0, Lcom/android/server/wifi/ExtendedWifiInfo;->txSuccess:J

    sub-long v12, v2, v12

    long-to-double v12, v12

    mul-double v12, v12, v22

    div-double v12, v12, v20

    mul-double v12, v12, v16

    add-double v12, v18, v12

    invoke-virtual {v0, v12, v13}, Lcom/android/server/wifi/ExtendedWifiInfo;->setSuccessfulTxPacketsPerSecond(D)V

    .line 157
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getSuccessfulRxPacketsPerSecond()D

    move-result-wide v12

    mul-double/2addr v12, v14

    move-wide/from16 v18, v12

    iget-wide v12, v0, Lcom/android/server/wifi/ExtendedWifiInfo;->rxSuccess:J

    sub-long v12, v8, v12

    long-to-double v12, v12

    mul-double v12, v12, v22

    div-double v12, v12, v20

    mul-double v12, v12, v16

    add-double v12, v18, v12

    invoke-virtual {v0, v12, v13}, Lcom/android/server/wifi/ExtendedWifiInfo;->setSuccessfulRxPacketsPerSecond(D)V

    .line 160
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getRetriedTxPacketsPerSecond()D

    move-result-wide v12

    mul-double/2addr v12, v14

    iget-wide v14, v0, Lcom/android/server/wifi/ExtendedWifiInfo;->txRetries:J

    sub-long v14, v4, v14

    long-to-double v14, v14

    mul-double v14, v14, v22

    div-double v14, v14, v20

    mul-double v14, v14, v16

    add-double/2addr v12, v14

    invoke-virtual {v0, v12, v13}, Lcom/android/server/wifi/ExtendedWifiInfo;->setRetriedTxPacketsRate(D)V

    goto :goto_bd

    :cond_ad
    const-wide/16 v12, 0x0

    .line 164
    invoke-virtual {v0, v12, v13}, Lcom/android/server/wifi/ExtendedWifiInfo;->setLostTxPacketsPerSecond(D)V

    .line 165
    invoke-virtual {v0, v12, v13}, Lcom/android/server/wifi/ExtendedWifiInfo;->setSuccessfulTxPacketsPerSecond(D)V

    .line 166
    invoke-virtual {v0, v12, v13}, Lcom/android/server/wifi/ExtendedWifiInfo;->setSuccessfulRxPacketsPerSecond(D)V

    .line 167
    invoke-virtual {v0, v12, v13}, Lcom/android/server/wifi/ExtendedWifiInfo;->setRetriedTxPacketsRate(D)V

    .line 168
    iput v1, v0, Lcom/android/server/wifi/ExtendedWifiInfo;->mLastSource:I

    .line 170
    :goto_bd
    iput-wide v6, v0, Lcom/android/server/wifi/ExtendedWifiInfo;->txBad:J

    .line 171
    iput-wide v2, v0, Lcom/android/server/wifi/ExtendedWifiInfo;->txSuccess:J

    .line 172
    iput-wide v8, v0, Lcom/android/server/wifi/ExtendedWifiInfo;->rxSuccess:J

    .line 173
    iput-wide v4, v0, Lcom/android/server/wifi/ExtendedWifiInfo;->txRetries:J

    .line 174
    iput-wide v10, v0, Lcom/android/server/wifi/ExtendedWifiInfo;->mLastPacketCountUpdateTimeStamp:J

    return-void
.end method


# virtual methods
.method public getIfaceName()Ljava/lang/String;
    .registers 1

    .line 178
    iget-object p0, p0, Lcom/android/server/wifi/ExtendedWifiInfo;->mIfaceName:Ljava/lang/String;

    return-object p0
.end method

.method public reset()V
    .registers 3

    .line 46
    invoke-super {p0}, Landroid/net/wifi/WifiInfo;->reset()V

    const/4 v0, 0x0

    .line 47
    iput v0, p0, Lcom/android/server/wifi/ExtendedWifiInfo;->mLastSource:I

    const-wide/high16 v0, -0x8000000000000000L

    .line 48
    iput-wide v0, p0, Lcom/android/server/wifi/ExtendedWifiInfo;->mLastPacketCountUpdateTimeStamp:J

    .line 49
    iget-object v0, p0, Lcom/android/server/wifi/ExtendedWifiInfo;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->isConnectedMacRandomizationEnabled()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 50
    const-string v0, "02:00:00:00:00:00"

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/ExtendedWifiInfo;->setMacAddress(Ljava/lang/String;)V

    :cond_17
    return-void
.end method

.method public updatePacketRates(JJJ)V
    .registers 19

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v1, 0x1

    move-object v0, p0

    move-wide v2, p1

    move-wide v8, p3

    move-wide/from16 v10, p5

    .line 85
    invoke-direct/range {v0 .. v11}, Lcom/android/server/wifi/ExtendedWifiInfo;->updateWifiInfoRates(IJJJJJ)V

    return-void
.end method

.method public updatePacketRates(Lcom/android/server/wifi/WifiLinkLayerStats;J)V
    .registers 32

    move-object/from16 v0, p1

    .line 61
    iget-wide v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->txmpdu_be:J

    iget-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->txmpdu_bk:J

    add-long/2addr v1, v3

    iget-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->txmpdu_vi:J

    add-long/2addr v1, v3

    iget-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->txmpdu_vo:J

    add-long v7, v1, v3

    .line 62
    iget-wide v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->retries_be:J

    iget-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->retries_bk:J

    add-long/2addr v1, v3

    iget-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->retries_vi:J

    add-long/2addr v1, v3

    iget-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->retries_vo:J

    add-long v9, v1, v3

    .line 63
    iget-wide v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->lostmpdu_be:J

    iget-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->lostmpdu_bk:J

    add-long/2addr v1, v3

    iget-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->lostmpdu_vi:J

    add-long/2addr v1, v3

    iget-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->lostmpdu_vo:J

    add-long v11, v1, v3

    .line 64
    iget-wide v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->rxmpdu_be:J

    iget-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->rxmpdu_bk:J

    add-long/2addr v1, v3

    iget-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->rxmpdu_vi:J

    add-long/2addr v1, v3

    iget-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->rxmpdu_vo:J

    add-long v13, v1, v3

    const/4 v6, 0x2

    move-object/from16 v5, p0

    move-wide/from16 v15, p2

    .line 65
    invoke-direct/range {v5 .. v16}, Lcom/android/server/wifi/ExtendedWifiInfo;->updateWifiInfoRates(IJJJJJ)V

    .line 67
    iget-object v0, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->links:[Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;

    if-nez v0, :cond_3f

    goto :goto_85

    .line 68
    :cond_3f
    array-length v1, v0

    const/4 v2, 0x0

    :goto_41
    if-ge v2, v1, :cond_85

    aget-object v3, v0, v2

    .line 69
    iget v4, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->link_id:I

    iget-wide v5, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->txmpdu_be:J

    iget-wide v7, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->txmpdu_bk:J

    add-long/2addr v5, v7

    iget-wide v7, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->txmpdu_vi:J

    add-long/2addr v5, v7

    iget-wide v7, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->txmpdu_vo:J

    add-long v18, v5, v7

    iget-wide v5, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->retries_be:J

    iget-wide v7, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->retries_bk:J

    add-long/2addr v5, v7

    iget-wide v7, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->retries_vi:J

    add-long/2addr v5, v7

    iget-wide v7, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->retries_vo:J

    add-long v20, v5, v7

    iget-wide v5, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->lostmpdu_be:J

    iget-wide v7, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->lostmpdu_bk:J

    add-long/2addr v5, v7

    iget-wide v7, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->lostmpdu_vi:J

    add-long/2addr v5, v7

    iget-wide v7, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->lostmpdu_vo:J

    add-long v22, v5, v7

    iget-wide v5, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->rxmpdu_be:J

    iget-wide v7, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->rxmpdu_bk:J

    add-long/2addr v5, v7

    iget-wide v7, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->rxmpdu_vi:J

    add-long/2addr v5, v7

    iget-wide v7, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->rxmpdu_vo:J

    add-long v24, v5, v7

    const/16 v17, 0x2

    move-object/from16 v15, p0

    move-wide/from16 v26, p2

    move/from16 v16, v4

    invoke-direct/range {v15 .. v27}, Lcom/android/server/wifi/ExtendedWifiInfo;->updateMloRates(IIJJJJJ)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_41

    :cond_85
    :goto_85
    return-void
.end method
