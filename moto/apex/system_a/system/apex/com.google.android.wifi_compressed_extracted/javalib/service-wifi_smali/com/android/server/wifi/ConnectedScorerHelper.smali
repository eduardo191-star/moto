.class public Lcom/android/server/wifi/ConnectedScorerHelper;
.super Ljava/lang/Object;
.source "ConnectedScorerHelper.java"


# static fields
.field static final MIN_TIME_TO_KEEP_BELOW_TRANSITION_SCORE_MS:J = 0x2328L

.field static final NUD_THROTTLE_MS:J = 0x1388L

.field static final TIME_INTERVAL_TO_CALCULATE_NUD_CHECK_SCORE:J = 0x7530L


# instance fields
.field private final mScoringParams:Lcom/android/server/wifi/ScoringParams;

.field private final mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

.field private final mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ScoringParams;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/WifiConnectivityManager;)V
    .registers 4

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Lcom/android/server/wifi/ConnectedScorerHelper;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    .line 45
    iput-object p2, p0, Lcom/android/server/wifi/ConnectedScorerHelper;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 46
    iput-object p3, p0, Lcom/android/server/wifi/ConnectedScorerHelper;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    return-void
.end method

.method private enoughTimePassedSinceLastScan(JJ)Z
    .registers 7

    const-wide/16 v0, -0x1

    cmp-long v0, p1, v0

    if-eqz v0, :cond_18

    sub-long/2addr p3, p1

    .line 114
    iget-object p0, p0, Lcom/android/server/wifi/ConnectedScorerHelper;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 116
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiGlobals;->getWifiLowConnectedScoreScanPeriodSeconds()I

    move-result p0

    int-to-long p0, p0

    const-wide/16 v0, 0x3e8

    mul-long/2addr p0, v0

    cmp-long p0, p3, p0

    if-lez p0, :cond_16

    goto :goto_18

    :cond_16
    const/4 p0, 0x0

    return p0

    :cond_18
    :goto_18
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public adjustScore(Landroid/net/wifi/WifiInfo;DJJII)I
    .registers 14

    .line 63
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getScore()I

    move-result v0

    if-le v0, p8, :cond_28

    if-gt p9, p8, :cond_28

    .line 65
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getSuccessfulTxPacketsPerSecond()D

    move-result-wide v0

    iget-object v2, p0, Lcom/android/server/wifi/ConnectedScorerHelper;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    .line 66
    invoke-virtual {v2}, Lcom/android/server/wifi/ScoringParams;->getYippeeSkippyPacketsPerSecond()I

    move-result v2

    int-to-double v2, v2

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_28

    .line 67
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getSuccessfulRxPacketsPerSecond()D

    move-result-wide v0

    iget-object v2, p0, Lcom/android/server/wifi/ConnectedScorerHelper;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    .line 68
    invoke-virtual {v2}, Lcom/android/server/wifi/ScoringParams;->getYippeeSkippyPacketsPerSecond()I

    move-result v2

    int-to-double v2, v2

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_28

    add-int/lit8 p9, p8, 0x1

    .line 72
    :cond_28
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getScore()I

    move-result v0

    if-le v0, p8, :cond_47

    if-gt p9, p8, :cond_47

    .line 77
    iget-object p0, p0, Lcom/android/server/wifi/ConnectedScorerHelper;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/ScoringParams;->getEntryRssi(I)I

    move-result p0

    int-to-double v0, p0

    cmpl-double p2, p2, v0

    if-gez p2, :cond_45

    .line 78
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result p2

    if-lt p2, p0, :cond_47

    :cond_45
    add-int/lit8 p9, p8, 0x1

    .line 84
    :cond_47
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getScore()I

    move-result p0

    if-ge p0, p8, :cond_5b

    if-lt p9, p8, :cond_5b

    sub-long/2addr p6, p4

    const-wide/16 p2, 0x2328

    cmp-long p0, p6, p2

    if-gez p0, :cond_5b

    .line 89
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getScore()I

    move-result p0

    return p0

    :cond_5b
    return p9
.end method

.method public checkNudIfNeeded(Lcom/android/wifi/x/android/net/ip/IpClientManager;JJ)Z
    .registers 6

    sub-long/2addr p4, p2

    const-wide/16 p2, 0x1388

    cmp-long p0, p4, p2

    const/4 p2, 0x0

    if-gez p0, :cond_9

    return p2

    :cond_9
    if-eqz p1, :cond_10

    .line 177
    invoke-virtual {p1}, Lcom/android/wifi/x/android/net/ip/IpClientManager;->confirmConfiguration()Z

    const/4 p0, 0x1

    return p0

    :cond_10
    return p2
.end method

.method public shouldCheckNud(JJIII)Z
    .registers 11

    .line 131
    iget-object p0, p0, Lcom/android/server/wifi/ConnectedScorerHelper;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    invoke-virtual {p0}, Lcom/android/server/wifi/ScoringParams;->getNudKnob()I

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_a

    return v0

    :cond_a
    const-wide/16 v1, -0x1

    cmp-long v1, p1, v1

    if-nez v1, :cond_11

    move p6, p5

    :cond_11
    sub-long/2addr p3, p1

    long-to-double p1, p3

    const-wide p3, 0x40dd4c0000000000L    # 30000.0

    div-double/2addr p1, p3

    rsub-int/lit8 p0, p0, 0xb

    int-to-double p3, p0

    const/16 p0, 0x32

    if-ge p6, p0, :cond_35

    const-wide/high16 v1, 0x4014000000000000L    # 5.0

    cmpg-double p0, p1, v1

    if-gez p0, :cond_35

    neg-double p0, p1

    .line 150
    invoke-static {p0, p1}, Ljava/lang/Math;->exp(D)D

    move-result-wide p0

    int-to-double v1, p6

    sub-double/2addr v1, p3

    mul-double/2addr v1, p0

    const-wide/high16 p2, 0x3ff0000000000000L    # 1.0

    sub-double/2addr p2, p0

    int-to-double p0, p5

    mul-double/2addr p2, p0

    add-double/2addr v1, p2

    goto :goto_36

    :cond_35
    int-to-double v1, p5

    :goto_36
    int-to-double p0, p7

    cmpl-double p0, p0, v1

    if-ltz p0, :cond_3c

    return v0

    :cond_3c
    const/4 p0, 0x1

    return p0
.end method

.method public triggerScanIfNeeded(JJZ)Z
    .registers 6

    if-eqz p5, :cond_11

    .line 105
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/ConnectedScorerHelper;->enoughTimePassedSinceLastScan(JJ)Z

    move-result p1

    if-eqz p1, :cond_11

    .line 106
    iget-object p0, p0, Lcom/android/server/wifi/ConnectedScorerHelper;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    sget-object p1, Lcom/android/server/wifi/ClientModeImpl;->WIFI_WORK_SOURCE:Landroid/os/WorkSource;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->forceConnectivityScan(Landroid/os/WorkSource;)V

    const/4 p0, 0x1

    return p0

    :cond_11
    const/4 p0, 0x0

    return p0
.end method
