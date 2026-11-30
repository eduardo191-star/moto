.class public Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorerHelper;
.super Ljava/lang/Object;
.source "MlConnectedScorerHelper.java"


# instance fields
.field private mVerboseLoggingEnabled:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 35
    iput-boolean v0, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorerHelper;->mVerboseLoggingEnabled:Z

    return-void
.end method


# virtual methods
.method public isLinkQualityBad(DDI)Z
    .registers 9

    .line 0
    const/16 p0, -0x56

    const/4 v0, 0x1

    if-gt p5, p0, :cond_6

    return v0

    :cond_6
    const-wide/high16 v1, 0x4018000000000000L    # 6.0

    mul-double/2addr v1, p1

    cmpl-double p0, v1, p3

    if-ltz p0, :cond_1b

    const/16 p0, -0x43

    if-gt p5, p0, :cond_1b

    const-wide p3, 0x408f400000000000L    # 1000.0

    cmpl-double p0, p1, p3

    if-ltz p0, :cond_1b

    return v0

    :cond_1b
    const/4 p0, 0x0

    return p0
.end method

.method public isRssiLowAndLinkSpeedVeryLow(Landroid/net/wifi/WifiUsabilityStatsEntry;)Z
    .registers 6

    .line 87
    invoke-virtual {p1}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getLinkSpeedMbps()I

    move-result p0

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x6

    if-gt p0, v2, :cond_11

    .line 88
    invoke-virtual {p1}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getLinkSpeedMbps()I

    move-result p0

    if-lez p0, :cond_11

    move p0, v1

    goto :goto_12

    :cond_11
    move p0, v0

    .line 89
    :goto_12
    invoke-virtual {p1}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getRxLinkSpeedMbps()I

    move-result v3

    if-gt v3, v2, :cond_20

    .line 90
    invoke-virtual {p1}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getRxLinkSpeedMbps()I

    move-result v2

    if-lez v2, :cond_20

    move v2, v1

    goto :goto_21

    :cond_20
    move v2, v0

    .line 91
    :goto_21
    invoke-virtual {p1}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getRssi()I

    move-result p1

    const/16 v3, -0x43

    if-ge p1, v3, :cond_2e

    if-nez p0, :cond_2d

    if-eqz v2, :cond_2e

    :cond_2d
    return v1

    :cond_2e
    return v0
.end method

.method public isRssiVeryLowAndLinkSpeedLow(Landroid/net/wifi/WifiUsabilityStatsEntry;)Z
    .registers 6

    .line 77
    invoke-virtual {p1}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getLinkSpeedMbps()I

    move-result p0

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/16 v2, 0x12

    if-gt p0, v2, :cond_12

    invoke-virtual {p1}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getLinkSpeedMbps()I

    move-result p0

    if-lez p0, :cond_12

    move p0, v1

    goto :goto_13

    :cond_12
    move p0, v0

    .line 79
    :goto_13
    invoke-virtual {p1}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getRxLinkSpeedMbps()I

    move-result v3

    if-gt v3, v2, :cond_21

    invoke-virtual {p1}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getRxLinkSpeedMbps()I

    move-result v2

    if-lez v2, :cond_21

    move v2, v1

    goto :goto_22

    :cond_21
    move v2, v0

    .line 80
    :goto_22
    invoke-virtual {p1}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getRssi()I

    move-result p1

    const/16 v3, -0x51

    if-gt p1, v3, :cond_2f

    if-nez p0, :cond_2e

    if-eqz v2, :cond_2f

    :cond_2e
    return v1

    :cond_2f
    return v0
.end method

.method public isSameBssidAndFreq(Ljava/lang/String;ILandroid/net/wifi/WifiInfo;)Z
    .registers 7

    const/4 v0, 0x1

    if-eqz p1, :cond_49

    const/4 v1, -0x1

    if-ne p2, v1, :cond_7

    goto :goto_49

    .line 43
    :cond_7
    invoke-virtual {p3}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v1

    .line 44
    invoke-virtual {p3}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result p3

    .line 45
    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_18

    if-ne p2, p3, :cond_18

    return v0

    .line 48
    :cond_18
    iget-boolean p0, p0, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorerHelper;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_47

    .line 49
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "previousBssid="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " currentBssid="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " previousFrequency="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " currentFrequency="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "MlConnectedScorer"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_47
    const/4 p0, 0x0

    return p0

    :cond_49
    :goto_49
    return v0
.end method

.method public isTimeStampGapTooLarge(Landroid/net/wifi/WifiUsabilityStatsEntry;Landroid/net/wifi/WifiUsabilityStatsEntry;)Z
    .registers 5

    .line 59
    invoke-virtual {p2}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getTimeStampMillis()J

    move-result-wide v0

    .line 60
    invoke-virtual {p1}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getTimeStampMillis()J

    move-result-wide p0

    sub-long/2addr v0, p0

    const-wide/16 p0, 0x1770

    cmp-long p0, v0, p0

    if-lez p0, :cond_11

    const/4 p0, 0x1

    return p0

    :cond_11
    const/4 p0, 0x0

    return p0
.end method
