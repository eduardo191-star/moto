.class public Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;
.super Lcom/android/server/wifi/ConnectedScorer;
.source "MlConnectedScorer.java"


# instance fields
.field mBlockCurrentBssid:Z

.field final mBuffer:Ljava/util/Deque;

.field private mFactory:Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityClassifierFactory;

.field private mHasDataStall:Z

.field private mHelper:Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorerHelper;

.field private mIsScoreScanThresholdBreach:Z

.field private mIsScoreTrendingDownwards:Z

.field private mLastBssid:Ljava/lang/String;

.field private mLastFrequency:I

.field private mLastScoreBreachTimeMillis:D

.field private mPrevRawScore:D

.field private mPrevScore:D

.field mRecommendDefaultNetwork:Z

.field private mVerboseLoggingEnabled:Z


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityClassifierFactory;Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorerHelper;)V
    .registers 6

    .line 67
    invoke-direct {p0}, Lcom/android/server/wifi/ConnectedScorer;-><init>()V

    const/4 v0, 0x0

    .line 48
    iput-boolean v0, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mVerboseLoggingEnabled:Z

    .line 49
    new-instance v1, Ljava/util/ArrayDeque;

    invoke-direct {v1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mBuffer:Ljava/util/Deque;

    const-wide/high16 v1, 0x4059000000000000L    # 100.0

    .line 51
    iput-wide v1, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mPrevScore:D

    .line 52
    iput-wide v1, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mPrevRawScore:D

    .line 53
    iput-boolean v0, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mIsScoreScanThresholdBreach:Z

    const/4 v1, 0x1

    .line 54
    iput-boolean v1, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mRecommendDefaultNetwork:Z

    const-wide/high16 v1, -0x4010000000000000L    # -1.0

    .line 56
    iput-wide v1, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mLastScoreBreachTimeMillis:D

    .line 57
    iput-boolean v0, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mBlockCurrentBssid:Z

    .line 59
    iput-boolean v0, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mIsScoreTrendingDownwards:Z

    const/4 v1, 0x0

    .line 62
    iput-object v1, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mLastBssid:Ljava/lang/String;

    const/4 v1, -0x1

    .line 63
    iput v1, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mLastFrequency:I

    .line 64
    iput-boolean v0, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mHasDataStall:Z

    .line 68
    iput-object p1, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mFactory:Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityClassifierFactory;

    .line 69
    iput-object p2, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mHelper:Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorerHelper;

    return-void
.end method

.method private overrideScoreIfLinkAlreadyBad(DDDIZ)D
    .registers 9

    if-eqz p8, :cond_3

    goto :goto_12

    .line 171
    :cond_3
    iget-object p0, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mHelper:Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorerHelper;

    move p8, p7

    move-wide p6, p5

    move-wide p4, p3

    move-object p3, p0

    invoke-virtual/range {p3 .. p8}, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorerHelper;->isLinkQualityBad(DDI)Z

    move-result p0

    if-eqz p0, :cond_12

    const-wide/high16 p0, 0x4022000000000000L    # 9.0

    return-wide p0

    :cond_12
    :goto_12
    return-wide p1
.end method

.method private scaleScoreForThreshold(DD)D
    .registers 7

    const-wide/high16 v0, 0x4049000000000000L    # 50.0

    div-double/2addr v0, p3

    mul-double/2addr v0, p1

    const-wide/high16 p0, 0x4059000000000000L    # 100.0

    .line 178
    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->min(DD)D

    move-result-wide p0

    return-wide p0
.end method


# virtual methods
.method adjustScore(DZIFFJ)D
    .registers 31

    move-object/from16 v0, p0

    move/from16 v1, p4

    move-wide/from16 v2, p7

    if-nez p3, :cond_10

    .line 187
    invoke-virtual {v0}, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->reset()V

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    :goto_d
    move/from16 v6, p5

    goto :goto_13

    :cond_10
    move-wide/from16 v4, p1

    goto :goto_d

    :goto_13
    float-to-double v6, v6

    .line 192
    iget-wide v8, v0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mPrevScore:D

    const-wide/high16 v10, -0x4010000000000000L    # -1.0

    cmpl-double v12, v8, v10

    const-wide/high16 v13, 0x4049000000000000L    # 50.0

    if-eqz v12, :cond_26

    cmpg-double v8, v8, v13

    if-gez v8, :cond_26

    move/from16 v8, p6

    float-to-double v8, v8

    add-double/2addr v6, v8

    .line 196
    :cond_26
    invoke-direct {v0, v4, v5, v6, v7}, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->scaleScoreForThreshold(DD)D

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmpg-double v12, v8, v4

    const/4 v15, 0x0

    move-wide/from16 p1, v8

    const/4 v8, 0x1

    if-gtz v12, :cond_44

    const-wide/high16 v16, 0x4024000000000000L    # 10.0

    cmpg-double v9, v4, v16

    if-gez v9, :cond_44

    move-wide/from16 v18, v10

    .line 197
    iget-wide v10, v0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mPrevRawScore:D

    cmpl-double v9, v10, v16

    if-ltz v9, :cond_46

    move v9, v8

    goto :goto_47

    :cond_44
    move-wide/from16 v18, v10

    :cond_46
    move v9, v15

    :goto_47
    iput-boolean v9, v0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mIsScoreScanThresholdBreach:Z

    double-to-int v9, v6

    const/16 v10, 0x32

    if-ne v9, v10, :cond_59

    .line 201
    iget-wide v9, v0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mPrevScore:D

    cmpl-double v9, v9, v13

    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    if-lez v9, :cond_58

    add-double/2addr v6, v10

    goto :goto_59

    :cond_58
    sub-double/2addr v6, v10

    :cond_59
    :goto_59
    const/16 v9, -0x43

    if-ge v1, v9, :cond_6d

    cmpg-double v10, p1, v6

    if-gtz v10, :cond_6d

    cmpg-double v10, v6, v13

    if-gez v10, :cond_6d

    .line 204
    iget-wide v10, v0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mPrevScore:D

    cmpl-double v10, v10, v13

    if-ltz v10, :cond_6d

    move v10, v8

    goto :goto_6e

    :cond_6d
    move v10, v15

    :goto_6e
    if-eqz v10, :cond_7d

    .line 213
    iget-wide v11, v0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mPrevScore:D

    const-wide/high16 v16, 0x404e000000000000L    # 60.0

    cmpg-double v11, v11, v16

    if-gez v11, :cond_7a

    move v11, v8

    goto :goto_7b

    :cond_7a
    move v11, v15

    :goto_7b
    iput-boolean v11, v0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mIsScoreTrendingDownwards:Z

    .line 215
    :cond_7d
    iget-wide v11, v0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mPrevScore:D

    cmpg-double v16, p1, v11

    if-gtz v16, :cond_8d

    cmpg-double v11, v11, v13

    if-gez v11, :cond_8d

    cmpl-double v11, v6, v13

    if-ltz v11, :cond_8d

    move v11, v8

    goto :goto_8e

    :cond_8d
    move v11, v15

    :goto_8e
    if-nez v10, :cond_92

    if-eqz v11, :cond_95

    :cond_92
    long-to-double v10, v2

    .line 220
    iput-wide v10, v0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mLastScoreBreachTimeMillis:D

    .line 223
    :cond_95
    iget-wide v10, v0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mLastScoreBreachTimeMillis:D

    cmpl-double v12, v10, v18

    move-wide/from16 p1, v13

    if-eqz v12, :cond_c4

    long-to-double v13, v2

    sub-double v16, v13, v10

    const-wide v20, 0x40b3880000000000L    # 5000.0

    cmpl-double v12, v16, v20

    if-gtz v12, :cond_b1

    .line 224
    iget-boolean v12, v0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mIsScoreTrendingDownwards:Z

    if-nez v12, :cond_b1

    const/16 v12, -0x51

    if-gt v1, v12, :cond_b9

    :cond_b1
    if-ge v1, v9, :cond_b9

    cmpg-double v12, v6, p1

    if-gez v12, :cond_b9

    .line 230
    iput-boolean v15, v0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mRecommendDefaultNetwork:Z

    :cond_b9
    sub-double/2addr v13, v10

    cmpl-double v12, v13, v20

    if-lez v12, :cond_c4

    cmpl-double v12, v6, p1

    if-lez v12, :cond_c4

    .line 234
    iput-boolean v8, v0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mRecommendDefaultNetwork:Z

    :cond_c4
    cmpg-double v12, v6, p1

    if-gez v12, :cond_da

    if-ge v1, v9, :cond_da

    cmpl-double v1, v10, v18

    if-eqz v1, :cond_da

    long-to-double v1, v2

    sub-double/2addr v1, v10

    const-wide v9, 0x40dc520000000000L    # 29000.0

    cmpl-double v1, v1, v9

    if-lez v1, :cond_da

    move v15, v8

    .line 238
    :cond_da
    iput-boolean v15, v0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mBlockCurrentBssid:Z

    .line 244
    iput-wide v6, v0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mPrevScore:D

    .line 245
    iput-wide v4, v0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mPrevRawScore:D

    return-wide v6
.end method

.method public generateScoreResult(Landroid/net/wifi/WifiInfo;Landroid/net/wifi/WifiUsabilityStatsEntry;JZ)Lcom/android/server/wifi/ConnectedScoreResult;
    .registers 20

    move-object/from16 v0, p2

    .line 78
    iget-object v1, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mHelper:Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorerHelper;

    iget-object v2, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mLastBssid:Ljava/lang/String;

    iget v3, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mLastFrequency:I

    .line 79
    invoke-virtual {v1, v2, v3, p1}, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorerHelper;->isSameBssidAndFreq(Ljava/lang/String;ILandroid/net/wifi/WifiInfo;)Z

    move-result v7

    .line 80
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mLastBssid:Ljava/lang/String;

    .line 81
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result p1

    iput p1, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mLastFrequency:I

    const-wide/high16 v1, -0x4010000000000000L    # -1.0

    if-eqz p5, :cond_22

    .line 85
    invoke-virtual {p0, v7, v0}, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->getUpdatedScore(ZLandroid/net/wifi/WifiUsabilityStatsEntry;)D

    move-result-wide v3

    move-wide v5, v3

    goto :goto_23

    :cond_22
    move-wide v5, v1

    :goto_23
    cmpl-double p1, v5, v1

    const/4 v3, 0x1

    const/4 v13, 0x0

    if-eqz p1, :cond_50

    .line 89
    invoke-virtual {v0}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getRssi()I

    move-result v8

    const/high16 v9, 0x41200000    # 10.0f

    const/high16 v10, 0x428c0000    # 70.0f

    move-object v4, p0

    move-wide/from16 v11, p3

    invoke-virtual/range {v4 .. v12}, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->adjustScore(DZIFFJ)D

    move-result-wide v1

    const-wide/high16 v7, 0x4049000000000000L    # 50.0

    cmpg-double p1, v5, v7

    if-ltz p1, :cond_4e

    .line 91
    iget-object p1, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mHelper:Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorerHelper;

    .line 92
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorerHelper;->isRssiVeryLowAndLinkSpeedLow(Landroid/net/wifi/WifiUsabilityStatsEntry;)Z

    move-result p1

    if-nez p1, :cond_4e

    iget-object p1, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mHelper:Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorerHelper;

    .line 93
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorerHelper;->isRssiLowAndLinkSpeedVeryLow(Landroid/net/wifi/WifiUsabilityStatsEntry;)Z

    move-result p1

    if-eqz p1, :cond_50

    :cond_4e
    move p1, v3

    goto :goto_51

    :cond_50
    move p1, v13

    .line 96
    :goto_51
    iget-boolean v7, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mHasDataStall:Z

    if-nez v7, :cond_5f

    .line 97
    invoke-virtual {v0}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getStatusDataStall()I

    move-result v0

    if-eqz v0, :cond_5c

    goto :goto_5d

    :cond_5c
    move v3, v13

    :goto_5d
    iput-boolean v3, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mHasDataStall:Z

    .line 99
    :cond_5f
    invoke-static {}, Lcom/android/server/wifi/ConnectedScoreResult;->builder()Lcom/android/server/wifi/ConnectedScoreResult$Builder;

    move-result-object v0

    double-to-int v3, v5

    .line 100
    invoke-virtual {v0, v3}, Lcom/android/server/wifi/ConnectedScoreResult$Builder;->setScore(I)Lcom/android/server/wifi/ConnectedScoreResult$Builder;

    move-result-object v0

    .line 101
    iget-boolean v3, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mHasDataStall:Z

    if-eqz v3, :cond_6e

    move v1, v13

    goto :goto_6f

    :cond_6e
    double-to-int v1, v1

    :goto_6f
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ConnectedScoreResult$Builder;->setAdjustedScore(I)Lcom/android/server/wifi/ConnectedScoreResult$Builder;

    move-result-object v0

    .line 102
    iget-boolean v1, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mHasDataStall:Z

    if-eqz v1, :cond_78

    goto :goto_7a

    :cond_78
    iget-boolean v13, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mRecommendDefaultNetwork:Z

    :goto_7a
    invoke-virtual {v0, v13}, Lcom/android/server/wifi/ConnectedScoreResult$Builder;->setIsWifiUsable(Z)Lcom/android/server/wifi/ConnectedScoreResult$Builder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mIsScoreScanThresholdBreach:Z

    .line 103
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ConnectedScoreResult$Builder;->setShouldTriggerScan(Z)Lcom/android/server/wifi/ConnectedScoreResult$Builder;

    move-result-object v0

    .line 104
    invoke-virtual {v0, p1}, Lcom/android/server/wifi/ConnectedScoreResult$Builder;->setShouldCheckNud(Z)Lcom/android/server/wifi/ConnectedScoreResult$Builder;

    move-result-object p1

    iget-boolean p0, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mBlockCurrentBssid:Z

    .line 105
    invoke-virtual {p1, p0}, Lcom/android/server/wifi/ConnectedScoreResult$Builder;->setShouldBlockBssid(Z)Lcom/android/server/wifi/ConnectedScoreResult$Builder;

    move-result-object p0

    .line 106
    invoke-virtual {p0}, Lcom/android/server/wifi/ConnectedScoreResult$Builder;->build()Lcom/android/server/wifi/ConnectedScoreResult;

    move-result-object p0

    return-object p0
.end method

.method getUpdatedScore(ZLandroid/net/wifi/WifiUsabilityStatsEntry;)D
    .registers 15

    .line 127
    new-instance v0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;

    invoke-direct {v0, p2}, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;-><init>(Landroid/net/wifi/WifiUsabilityStatsEntry;)V

    .line 129
    iget-object v1, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mBuffer:Ljava/util/Deque;

    invoke-interface {v1}, Ljava/util/Deque;->isEmpty()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_24

    iget-object v1, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mHelper:Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorerHelper;

    iget-object v3, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mBuffer:Ljava/util/Deque;

    .line 130
    invoke-interface {v3}, Ljava/util/Deque;->peekLast()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;

    invoke-virtual {v3}, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->getStats()Landroid/net/wifi/WifiUsabilityStatsEntry;

    move-result-object v3

    invoke-virtual {v1, v3, p2}, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorerHelper;->isTimeStampGapTooLarge(Landroid/net/wifi/WifiUsabilityStatsEntry;Landroid/net/wifi/WifiUsabilityStatsEntry;)Z

    move-result v1

    if-eqz v1, :cond_24

    move v11, v2

    goto :goto_26

    :cond_24
    const/4 v1, 0x0

    move v11, v1

    :goto_26
    if-eqz p1, :cond_2a

    if-eqz v11, :cond_2f

    .line 132
    :cond_2a
    iget-object p1, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mBuffer:Ljava/util/Deque;

    invoke-interface {p1}, Ljava/util/Deque;->clear()V

    .line 134
    :cond_2f
    iget-object p1, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mBuffer:Ljava/util/Deque;

    invoke-interface {p1}, Ljava/util/Deque;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_47

    .line 135
    iget-object p1, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mBuffer:Ljava/util/Deque;

    invoke-interface {p1}, Ljava/util/Deque;->peekLast()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;

    invoke-virtual {p1}, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->getStats()Landroid/net/wifi/WifiUsabilityStatsEntry;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->setDiffs(Landroid/net/wifi/WifiUsabilityStatsEntry;)V

    goto :goto_4a

    .line 137
    :cond_47
    invoke-virtual {v0}, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->setDefaultValues()V

    .line 139
    :goto_4a
    iget-object p1, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mBuffer:Ljava/util/Deque;

    invoke-interface {p1, v0}, Ljava/util/Deque;->add(Ljava/lang/Object;)Z

    .line 140
    iget-object p1, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mBuffer:Ljava/util/Deque;

    invoke-interface {p1}, Ljava/util/Deque;->size()I

    move-result p1

    const/4 v1, 0x5

    if-le p1, v1, :cond_5d

    .line 141
    iget-object p1, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mBuffer:Ljava/util/Deque;

    invoke-interface {p1}, Ljava/util/Deque;->remove()Ljava/lang/Object;

    .line 143
    :cond_5d
    iget-object p1, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mBuffer:Ljava/util/Deque;

    invoke-interface {p1}, Ljava/util/Deque;->size()I

    move-result p1

    const-wide/high16 v3, -0x4010000000000000L    # -1.0

    if-lt p1, v2, :cond_8c

    .line 144
    iget-object p1, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mFactory:Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityClassifierFactory;

    const/4 v1, 0x7

    .line 145
    invoke-virtual {p1, v1}, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityClassifierFactory;->getClassifier(I)Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityClassifier;

    move-result-object p1

    if-nez p1, :cond_78

    .line 147
    const-string p0, "MlConnectedScorer"

    const-string p1, "Can\'t load the ML model!"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-wide v3

    .line 150
    :cond_78
    iget-object v1, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mBuffer:Ljava/util/Deque;

    invoke-interface {p1, v1}, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityClassifier;->calculateScore(Ljava/util/Deque;)D

    move-result-wide v4

    .line 151
    iget-wide v6, v0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxBad:D

    iget-wide v8, v0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->totalTxSuccessDiff:D

    .line 155
    invoke-virtual {p2}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getRssi()I

    move-result v10

    move-object v3, p0

    .line 151
    invoke-direct/range {v3 .. v11}, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->overrideScoreIfLinkAlreadyBad(DDDIZ)D

    move-result-wide p0

    return-wide p0

    :cond_8c
    return-wide v3
.end method

.method public reset()V
    .registers 4

    const-wide/high16 v0, 0x4059000000000000L    # 100.0

    .line 252
    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mPrevScore:D

    .line 253
    iput-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mPrevRawScore:D

    const/4 v0, 0x1

    .line 254
    iput-boolean v0, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mRecommendDefaultNetwork:Z

    const/4 v0, 0x0

    .line 255
    iput-boolean v0, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mBlockCurrentBssid:Z

    const-wide/high16 v1, -0x4010000000000000L    # -1.0

    .line 256
    iput-wide v1, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mLastScoreBreachTimeMillis:D

    .line 257
    iput-boolean v0, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mIsScoreTrendingDownwards:Z

    .line 258
    iput-boolean v0, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->mHasDataStall:Z

    return-void
.end method
