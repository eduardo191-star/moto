.class public Lcom/android/server/wifi/VelocityBasedConnectedScorer;
.super Lcom/android/server/wifi/ConnectedScorer;
.source "VelocityBasedConnectedScorer.java"


# instance fields
.field private final mConnectedScorerHelper:Lcom/android/server/wifi/ConnectedScorerHelper;

.field private mEstimatedRateOfRssiChange:D

.field private final mFilter:Lcom/android/server/wifi/util/KalmanFilter;

.field private mFilteredRssi:D

.field private mFrequency:I

.field private mLastDownwardBreachTimeMs:J

.field private mLastMillis:J

.field mLastNudCheckScore:I

.field mLastNudCheckTimeMs:J

.field private mMinimumPpsForMeasuringSuccess:D

.field private final mScoringParams:Lcom/android/server/wifi/ScoringParams;

.field private mThresholdAdjustment:D

.field private final mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/ScoringParams;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/ConnectedScorerHelper;)V
    .registers 7

    .line 51
    invoke-direct {p0}, Lcom/android/server/wifi/ConnectedScorer;-><init>()V

    const/16 v0, 0x1428

    .line 38
    iput v0, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mFrequency:I

    const-wide/16 v0, -0x1

    .line 42
    iput-wide v0, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mLastDownwardBreachTimeMs:J

    .line 43
    iput-wide v0, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mLastNudCheckTimeMs:J

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    .line 157
    iput-wide v0, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mMinimumPpsForMeasuringSuccess:D

    .line 52
    iput-object p1, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    .line 53
    iput-object p2, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 54
    iput-object p3, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mConnectedScorerHelper:Lcom/android/server/wifi/ConnectedScorerHelper;

    .line 55
    new-instance p1, Lcom/android/server/wifi/util/KalmanFilter;

    invoke-direct {p1}, Lcom/android/server/wifi/util/KalmanFilter;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mFilter:Lcom/android/server/wifi/util/KalmanFilter;

    .line 56
    new-instance p0, Lcom/android/server/wifi/util/Matrix;

    const/4 p2, 0x2

    new-array p3, p2, [D

    fill-array-data p3, :array_3c

    invoke-direct {p0, p2, p3}, Lcom/android/server/wifi/util/Matrix;-><init>(I[D)V

    iput-object p0, p1, Lcom/android/server/wifi/util/KalmanFilter;->mH:Lcom/android/server/wifi/util/Matrix;

    .line 57
    new-instance p0, Lcom/android/server/wifi/util/Matrix;

    const/4 p2, 0x1

    new-array p3, p2, [D

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    const/4 v2, 0x0

    aput-wide v0, p3, v2

    invoke-direct {p0, p2, p3}, Lcom/android/server/wifi/util/Matrix;-><init>(I[D)V

    iput-object p0, p1, Lcom/android/server/wifi/util/KalmanFilter;->mR:Lcom/android/server/wifi/util/Matrix;

    return-void

    nop

    :array_3c
    .array-data 8
        0x3ff0000000000000L    # 1.0
        0x0
    .end array-data
.end method

.method private adjustThreshold(Landroid/net/wifi/WifiInfo;)V
    .registers 11

    .line 169
    iget-wide v0, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mThresholdAdjustment:D

    const-wide/high16 v2, -0x3fe4000000000000L    # -7.0

    cmpg-double v0, v0, v2

    if-gez v0, :cond_9

    goto :goto_51

    .line 170
    :cond_9
    iget-wide v0, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mFilteredRssi:D

    invoke-virtual {p0}, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->getAdjustedRssiThreshold()D

    move-result-wide v2

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    add-double/2addr v2, v4

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_17

    goto :goto_51

    .line 171
    :cond_17
    iget-wide v0, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mEstimatedRateOfRssiChange:D

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide v2, 0x3fc999999999999aL    # 0.2

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_27

    goto :goto_51

    .line 172
    :cond_27
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getSuccessfulTxPacketsPerSecond()D

    move-result-wide v0

    .line 173
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getSuccessfulRxPacketsPerSecond()D

    move-result-wide v4

    .line 174
    iget-wide v6, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mMinimumPpsForMeasuringSuccess:D

    cmpg-double v8, v0, v6

    if-gez v8, :cond_36

    goto :goto_51

    :cond_36
    cmpg-double v4, v4, v6

    if-gez v4, :cond_3b

    goto :goto_51

    .line 176
    :cond_3b
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getLostTxPacketsPerSecond()D

    move-result-wide v4

    .line 177
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getRetriedTxPacketsPerSecond()D

    move-result-wide v6

    add-double/2addr v4, v0

    add-double/2addr v4, v6

    div-double/2addr v0, v4

    cmpl-double p1, v0, v2

    if-lez p1, :cond_51

    .line 181
    iget-wide v0, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mThresholdAdjustment:D

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v0, v2

    iput-wide v0, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mThresholdAdjustment:D

    :cond_51
    :goto_51
    return-void
.end method

.method private generateScore(Landroid/net/wifi/WifiInfo;JI)I
    .registers 10

    .line 189
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->updateUsingWifiInfo(Landroid/net/wifi/WifiInfo;J)V

    .line 191
    iget-object p1, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mFilter:Lcom/android/server/wifi/util/KalmanFilter;

    iget-object p1, p1, Lcom/android/server/wifi/util/KalmanFilter;->mx:Lcom/android/server/wifi/util/Matrix;

    if-nez p1, :cond_c

    add-int/lit8 p4, p4, 0x1

    return p4

    .line 192
    :cond_c
    invoke-virtual {p0}, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->getAdjustedRssiThreshold()D

    move-result-wide p1

    .line 193
    iget-object p3, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    invoke-virtual {p3}, Lcom/android/server/wifi/ScoringParams;->getHorizonSeconds()I

    move-result p3

    int-to-double v0, p3

    .line 194
    new-instance p3, Lcom/android/server/wifi/util/Matrix;

    iget-object v2, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mFilter:Lcom/android/server/wifi/util/KalmanFilter;

    iget-object v2, v2, Lcom/android/server/wifi/util/KalmanFilter;->mx:Lcom/android/server/wifi/util/Matrix;

    invoke-direct {p3, v2}, Lcom/android/server/wifi/util/Matrix;-><init>(Lcom/android/server/wifi/util/Matrix;)V

    const/4 v2, 0x0

    .line 195
    invoke-virtual {p3, v2, v2}, Lcom/android/server/wifi/util/Matrix;->get(II)D

    move-result-wide v3

    .line 196
    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->setDeltaTimeSeconds(D)V

    .line 197
    iget-object p0, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mFilter:Lcom/android/server/wifi/util/KalmanFilter;

    iget-object p0, p0, Lcom/android/server/wifi/util/KalmanFilter;->mF:Lcom/android/server/wifi/util/Matrix;

    invoke-virtual {p0, p3}, Lcom/android/server/wifi/util/Matrix;->dot(Lcom/android/server/wifi/util/Matrix;)Lcom/android/server/wifi/util/Matrix;

    move-result-object p0

    .line 198
    invoke-virtual {p0, v2, v2}, Lcom/android/server/wifi/util/Matrix;->get(II)D

    move-result-wide v0

    cmpl-double p0, v0, v3

    if-lez p0, :cond_39

    goto :goto_3a

    :cond_39
    move-wide v3, v0

    .line 202
    :goto_3a
    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-double v0, v0

    sub-double/2addr v0, p1

    double-to-int p0, v0

    add-int/2addr p0, p4

    return p0
.end method

.method private setDeltaTimeSeconds(D)V
    .registers 14

    .line 67
    iget-object v0, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mFilter:Lcom/android/server/wifi/util/KalmanFilter;

    new-instance v1, Lcom/android/server/wifi/util/Matrix;

    const/4 v2, 0x4

    new-array v3, v2, [D

    const/4 v4, 0x0

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    aput-wide v5, v3, v4

    const/4 v7, 0x1

    aput-wide p1, v3, v7

    const-wide/16 v8, 0x0

    const/4 v10, 0x2

    aput-wide v8, v3, v10

    const/4 v8, 0x3

    aput-wide v5, v3, v8

    invoke-direct {v1, v10, v3}, Lcom/android/server/wifi/util/Matrix;-><init>(I[D)V

    iput-object v1, v0, Lcom/android/server/wifi/util/KalmanFilter;->mF:Lcom/android/server/wifi/util/Matrix;

    .line 68
    new-instance v0, Lcom/android/server/wifi/util/Matrix;

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v5, p1

    mul-double/2addr v5, p1

    new-array v1, v10, [D

    aput-wide v5, v1, v4

    aput-wide p1, v1, v7

    invoke-direct {v0, v7, v1}, Lcom/android/server/wifi/util/Matrix;-><init>(I[D)V

    .line 70
    iget-object p0, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mFilter:Lcom/android/server/wifi/util/KalmanFilter;

    invoke-virtual {v0, v0}, Lcom/android/server/wifi/util/Matrix;->dotTranspose(Lcom/android/server/wifi/util/Matrix;)Lcom/android/server/wifi/util/Matrix;

    move-result-object p1

    new-instance p2, Lcom/android/server/wifi/util/Matrix;

    new-array v0, v2, [D

    fill-array-data v0, :array_42

    invoke-direct {p2, v10, v0}, Lcom/android/server/wifi/util/Matrix;-><init>(I[D)V

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/util/Matrix;->dot(Lcom/android/server/wifi/util/Matrix;)Lcom/android/server/wifi/util/Matrix;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/util/KalmanFilter;->mQ:Lcom/android/server/wifi/util/Matrix;

    return-void

    :array_42
    .array-data 8
        0x3f3a36e2eb1c432dL    # 4.0E-4
        0x0
        0x0
        0x3f3a36e2eb1c432dL    # 4.0E-4
    .end array-data
.end method

.method private updateUsingRssi(IJD)V
    .registers 13

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-gtz v2, :cond_7

    return-void

    .line 98
    :cond_7
    :try_start_7
    iget-wide v2, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mLastMillis:J

    cmp-long v0, v2, v0

    const/4 v1, 0x1

    const/4 v4, 0x0

    if-lez v0, :cond_43

    cmp-long v0, p2, v2

    if-ltz v0, :cond_43

    iget-object v0, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mFilter:Lcom/android/server/wifi/util/KalmanFilter;

    iget-object v5, v0, Lcom/android/server/wifi/util/KalmanFilter;->mx:Lcom/android/server/wifi/util/Matrix;

    if-nez v5, :cond_1a

    goto :goto_43

    :cond_1a
    sub-long v2, p2, v2

    long-to-double v2, v2

    const-wide v5, 0x3f50624dd2f1a9fcL    # 0.001

    mul-double/2addr v2, v5

    .line 104
    iget-object v0, v0, Lcom/android/server/wifi/util/KalmanFilter;->mR:Lcom/android/server/wifi/util/Matrix;

    mul-double/2addr p4, p4

    invoke-virtual {v0, v4, v4, p4, p5}, Lcom/android/server/wifi/util/Matrix;->put(IID)V

    .line 105
    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->setDeltaTimeSeconds(D)V

    .line 106
    iget-object p4, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mFilter:Lcom/android/server/wifi/util/KalmanFilter;

    invoke-virtual {p4}, Lcom/android/server/wifi/util/KalmanFilter;->predict()V

    .line 107
    iget-object p4, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mFilter:Lcom/android/server/wifi/util/KalmanFilter;

    new-instance p5, Lcom/android/server/wifi/util/Matrix;

    int-to-double v2, p1

    new-array p1, v1, [D

    aput-wide v2, p1, v4

    invoke-direct {p5, v1, p1}, Lcom/android/server/wifi/util/Matrix;-><init>(I[D)V

    invoke-virtual {p4, p5}, Lcom/android/server/wifi/util/KalmanFilter;->update(Lcom/android/server/wifi/util/Matrix;)V

    goto :goto_6f

    :catch_41
    move-exception p1

    goto :goto_86

    :cond_43
    :goto_43
    const-wide/high16 v2, 0x4022000000000000L    # 9.0

    mul-double/2addr v2, p4

    mul-double/2addr v2, p4

    .line 100
    iget-object p4, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mFilter:Lcom/android/server/wifi/util/KalmanFilter;

    new-instance p5, Lcom/android/server/wifi/util/Matrix;

    int-to-double v5, p1

    const/4 p1, 0x2

    new-array v0, p1, [D

    aput-wide v5, v0, v4

    const-wide/16 v5, 0x0

    aput-wide v5, v0, v1

    invoke-direct {p5, v1, v0}, Lcom/android/server/wifi/util/Matrix;-><init>(I[D)V

    iput-object p5, p4, Lcom/android/server/wifi/util/KalmanFilter;->mx:Lcom/android/server/wifi/util/Matrix;

    .line 101
    iget-object p4, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mFilter:Lcom/android/server/wifi/util/KalmanFilter;

    new-instance p5, Lcom/android/server/wifi/util/Matrix;

    const/4 v0, 0x4

    new-array v0, v0, [D

    aput-wide v2, v0, v4

    aput-wide v5, v0, v1

    aput-wide v5, v0, p1

    const/4 v2, 0x3

    aput-wide v5, v0, v2

    invoke-direct {p5, p1, v0}, Lcom/android/server/wifi/util/Matrix;-><init>(I[D)V

    iput-object p5, p4, Lcom/android/server/wifi/util/KalmanFilter;->mP:Lcom/android/server/wifi/util/Matrix;

    .line 109
    :goto_6f
    iput-wide p2, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mLastMillis:J

    .line 110
    iget-object p1, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mFilter:Lcom/android/server/wifi/util/KalmanFilter;

    iget-object p1, p1, Lcom/android/server/wifi/util/KalmanFilter;->mx:Lcom/android/server/wifi/util/Matrix;

    invoke-virtual {p1, v4, v4}, Lcom/android/server/wifi/util/Matrix;->get(II)D

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mFilteredRssi:D

    .line 111
    iget-object p1, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mFilter:Lcom/android/server/wifi/util/KalmanFilter;

    iget-object p1, p1, Lcom/android/server/wifi/util/KalmanFilter;->mx:Lcom/android/server/wifi/util/Matrix;

    invoke-virtual {p1, v1, v4}, Lcom/android/server/wifi/util/Matrix;->get(II)D

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mEstimatedRateOfRssiChange:D
    :try_end_85
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_85} :catch_41

    return-void

    .line 113
    :goto_86
    const-string p2, "VelocityBasedConnectedScorer"

    invoke-static {p2, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 114
    invoke-virtual {p0}, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->reset()V

    return-void
.end method

.method private updateUsingWifiInfo(Landroid/net/wifi/WifiInfo;J)V
    .registers 13

    .line 122
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result v0

    .line 123
    iget v1, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mFrequency:I

    if-eq v0, v1, :cond_e

    const-wide/16 v1, 0x0

    .line 124
    iput-wide v1, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mLastMillis:J

    .line 127
    iput v0, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mFrequency:I

    .line 129
    :cond_e
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v4

    iget-wide v7, p0, Lcom/android/server/wifi/ConnectedScorer;->mDefaultRssiStandardDeviation:D

    move-object v3, p0

    move-wide v5, p2

    invoke-direct/range {v3 .. v8}, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->updateUsingRssi(IJD)V

    .line 130
    invoke-direct {v3, p1}, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->adjustThreshold(Landroid/net/wifi/WifiInfo;)V

    return-void
.end method


# virtual methods
.method public generateScoreResult(Landroid/net/wifi/WifiInfo;Landroid/net/wifi/WifiUsabilityStatsEntry;JZ)Lcom/android/server/wifi/ConnectedScoreResult;
    .registers 16

    if-eqz p5, :cond_6

    const/16 p2, 0x32

    :goto_4
    move v5, p2

    goto :goto_9

    :cond_6
    const/16 p2, 0x2a

    goto :goto_4

    .line 216
    :goto_9
    invoke-direct {p0, p1, p3, p4, v5}, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->generateScore(Landroid/net/wifi/WifiInfo;JI)I

    move-result v9

    .line 218
    iget-object v0, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mConnectedScorerHelper:Lcom/android/server/wifi/ConnectedScorerHelper;

    invoke-virtual {p0}, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->getFilteredRssi()D

    move-result-wide v2

    move v8, v5

    iget-wide v4, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mLastDownwardBreachTimeMs:J

    move-object v1, p1

    move-wide v6, p3

    invoke-virtual/range {v0 .. v9}, Lcom/android/server/wifi/ConnectedScorerHelper;->adjustScore(Landroid/net/wifi/WifiInfo;DJJII)I

    move-result p1

    move-wide v3, v6

    .line 220
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getScore()I

    move-result p2

    if-lt p2, v8, :cond_27

    if-ge p1, v8, :cond_27

    .line 221
    iput-wide v3, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mLastDownwardBreachTimeMs:J

    .line 224
    :cond_27
    iget-object v0, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mConnectedScorerHelper:Lcom/android/server/wifi/ConnectedScorerHelper;

    iget-wide v1, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mLastNudCheckTimeMs:J

    iget v6, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mLastNudCheckScore:I

    move v7, p1

    move v5, v8

    invoke-virtual/range {v0 .. v7}, Lcom/android/server/wifi/ConnectedScorerHelper;->shouldCheckNud(JJIII)Z

    move-result p1

    if-eqz p1, :cond_39

    .line 227
    iput-wide v3, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mLastNudCheckTimeMs:J

    .line 228
    iput v7, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mLastNudCheckScore:I

    .line 231
    :cond_39
    invoke-static {}, Lcom/android/server/wifi/ConnectedScoreResult;->builder()Lcom/android/server/wifi/ConnectedScoreResult$Builder;

    move-result-object p2

    .line 232
    invoke-virtual {p2, v9}, Lcom/android/server/wifi/ConnectedScoreResult$Builder;->setScore(I)Lcom/android/server/wifi/ConnectedScoreResult$Builder;

    move-result-object p2

    .line 233
    invoke-virtual {p2, v7}, Lcom/android/server/wifi/ConnectedScoreResult$Builder;->setAdjustedScore(I)Lcom/android/server/wifi/ConnectedScoreResult$Builder;

    move-result-object p2

    const/4 p3, 0x0

    const/4 p4, 0x1

    if-lt v7, v8, :cond_4b

    move p5, p4

    goto :goto_4c

    :cond_4b
    move p5, p3

    .line 234
    :goto_4c
    invoke-virtual {p2, p5}, Lcom/android/server/wifi/ConnectedScoreResult$Builder;->setIsWifiUsable(Z)Lcom/android/server/wifi/ConnectedScoreResult$Builder;

    move-result-object p2

    iget-object p0, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 236
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiGlobals;->getWifiLowConnectedScoreThresholdToTriggerScanForMbb()I

    move-result p0

    if-ge v7, p0, :cond_59

    move p3, p4

    .line 235
    :cond_59
    invoke-virtual {p2, p3}, Lcom/android/server/wifi/ConnectedScoreResult$Builder;->setShouldTriggerScan(Z)Lcom/android/server/wifi/ConnectedScoreResult$Builder;

    move-result-object p0

    .line 237
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ConnectedScoreResult$Builder;->setShouldCheckNud(Z)Lcom/android/server/wifi/ConnectedScoreResult$Builder;

    move-result-object p0

    .line 238
    invoke-virtual {p0}, Lcom/android/server/wifi/ConnectedScoreResult$Builder;->build()Lcom/android/server/wifi/ConnectedScoreResult;

    move-result-object p0

    return-object p0
.end method

.method public getAdjustedRssiThreshold()D
    .registers 5

    .line 154
    iget-object v0, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    iget v1, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mFrequency:I

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ScoringParams;->getExitRssi(I)I

    move-result v0

    int-to-double v0, v0

    iget-wide v2, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mThresholdAdjustment:D

    add-double/2addr v0, v2

    return-wide v0
.end method

.method public getFilteredRssi()D
    .registers 3

    .line 140
    iget-wide v0, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mFilteredRssi:D

    return-wide v0
.end method

.method public reset()V
    .registers 3

    const-wide/16 v0, 0x0

    .line 79
    iput-wide v0, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mLastMillis:J

    const-wide/16 v0, 0x0

    .line 80
    iput-wide v0, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mThresholdAdjustment:D

    .line 81
    iget-object v0, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mFilter:Lcom/android/server/wifi/util/KalmanFilter;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/android/server/wifi/util/KalmanFilter;->mx:Lcom/android/server/wifi/util/Matrix;

    const-wide/16 v0, -0x1

    .line 82
    iput-wide v0, p0, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->mLastDownwardBreachTimeMs:J

    return-void
.end method
