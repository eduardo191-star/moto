.class final Lcom/android/server/wifi/ThroughputScorer;
.super Ljava/lang/Object;
.source "ThroughputScorer.java"

# interfaces
.implements Lcom/android/server/wifi/WifiCandidates$CandidateScorer;


# instance fields
.field private final mScoringParams:Lcom/android/server/wifi/ScoringParams;

.field private mVerboseLoggingEnabled:Z

.field private final mWifiContext:Landroid/net/wifi/WifiContext;


# direct methods
.method constructor <init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/ScoringParams;)V
    .registers 4

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 38
    iput-boolean v0, p0, Lcom/android/server/wifi/ThroughputScorer;->mVerboseLoggingEnabled:Z

    .line 80
    iput-object p1, p0, Lcom/android/server/wifi/ThroughputScorer;->mWifiContext:Landroid/net/wifi/WifiContext;

    .line 81
    iput-object p2, p0, Lcom/android/server/wifi/ThroughputScorer;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    return-void
.end method

.method private calculateRssiScore(Lcom/android/server/wifi/WifiCandidates$Candidate;)I
    .registers 4

    .line 226
    iget-object v0, p0, Lcom/android/server/wifi/ThroughputScorer;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getFrequency()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ScoringParams;->getSufficientRssi(I)I

    move-result v0

    .line 227
    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getScanRssi()I

    move-result v1

    .line 228
    iget-object p0, p0, Lcom/android/server/wifi/ThroughputScorer;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    invoke-virtual {p0}, Lcom/android/server/wifi/ScoringParams;->is6GhzBeaconRssiBoostEnabled()Z

    move-result p0

    if-eqz p0, :cond_3c

    .line 229
    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getFrequency()I

    move-result p0

    invoke-static {p0}, Landroid/net/wifi/ScanResult;->is6GHz(I)Z

    move-result p0

    if-eqz p0, :cond_3c

    .line 230
    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getChannelWidth()I

    move-result p0

    const/4 p1, 0x1

    if-eq p0, p1, :cond_3a

    const/4 p1, 0x2

    if-eq p0, p1, :cond_37

    const/4 p1, 0x3

    if-eq p0, p1, :cond_34

    const/4 p1, 0x5

    if-eq p0, p1, :cond_31

    goto :goto_3c

    :cond_31
    add-int/lit8 v1, v1, 0xc

    goto :goto_3c

    :cond_34
    add-int/lit8 v1, v1, 0x9

    goto :goto_3c

    :cond_37
    add-int/lit8 v1, v1, 0x6

    goto :goto_3c

    :cond_3a
    add-int/lit8 v1, v1, 0x3

    .line 248
    :cond_3c
    :goto_3c
    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    add-int/lit8 p0, p0, 0x55

    mul-int/lit8 p0, p0, 0x4

    return p0
.end method

.method private calculateThroughputBonusScore(Lcom/android/server/wifi/WifiCandidates$Candidate;)I
    .registers 5

    .line 254
    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->isMultiLinkCapable()Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getPredictedMultiLinkThroughputMbps()I

    move-result v0

    .line 255
    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getPredictedThroughputMbps()I

    move-result v1

    if-le v0, v1, :cond_15

    .line 256
    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getPredictedMultiLinkThroughputMbps()I

    move-result p1

    goto :goto_19

    .line 257
    :cond_15
    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getPredictedThroughputMbps()I

    move-result p1

    :goto_19
    const/16 v0, 0x320

    .line 258
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    sub-int/2addr p1, v0

    .line 259
    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 261
    iget-object v0, p0, Lcom/android/server/wifi/ThroughputScorer;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    .line 262
    invoke-virtual {v0}, Lcom/android/server/wifi/ScoringParams;->getThroughputBonusNumerator()I

    move-result v0

    mul-int/2addr v1, v0

    iget-object v0, p0, Lcom/android/server/wifi/ThroughputScorer;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    .line 263
    invoke-virtual {v0}, Lcom/android/server/wifi/ScoringParams;->getThroughputBonusDenominator()I

    move-result v0

    div-int/2addr v1, v0

    iget-object v0, p0, Lcom/android/server/wifi/ThroughputScorer;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    .line 265
    invoke-virtual {v0}, Lcom/android/server/wifi/ScoringParams;->getThroughputBonusNumeratorAfter800Mbps()I

    move-result v0

    mul-int/2addr p1, v0

    iget-object v0, p0, Lcom/android/server/wifi/ThroughputScorer;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    .line 266
    invoke-virtual {v0}, Lcom/android/server/wifi/ScoringParams;->getThroughputBonusDenominatorAfter800Mbps()I

    move-result v0

    div-int/2addr p1, v0

    add-int/2addr v1, p1

    .line 267
    iget-object p0, p0, Lcom/android/server/wifi/ThroughputScorer;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    invoke-virtual {p0}, Lcom/android/server/wifi/ScoringParams;->getThroughputBonusLimit()I

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method

.method private doesAnyCurrentNetworksHaveInternet(Ljava/util/Collection;)Z
    .registers 3

    .line 271
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/WifiCandidates$Candidate;

    .line 272
    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->isCurrentNetwork()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->hasNoInternetAccess()Z

    move-result p1

    if-nez p1, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_1e
    const/4 p0, 0x0

    return p0
.end method

.method private scoreCandidate(Lcom/android/server/wifi/WifiCandidates$Candidate;Z)Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;
    .registers 25

    move-object/from16 v0, p0

    .line 100
    invoke-direct/range {p0 .. p1}, Lcom/android/server/wifi/ThroughputScorer;->calculateRssiScore(Lcom/android/server/wifi/WifiCandidates$Candidate;)I

    move-result v1

    .line 101
    invoke-direct/range {p0 .. p1}, Lcom/android/server/wifi/ThroughputScorer;->calculateThroughputBonusScore(Lcom/android/server/wifi/WifiCandidates$Candidate;)I

    move-result v2

    add-int v3, v1, v2

    .line 103
    iget-object v4, v0, Lcom/android/server/wifi/ThroughputScorer;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    invoke-interface/range {p1 .. p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getFrequency()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/android/server/wifi/ScoringParams;->getFrequencyScore(I)I

    move-result v4

    .line 105
    invoke-interface/range {p1 .. p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->hasNoInternetAccess()Z

    move-result v5

    if-eqz v5, :cond_24

    .line 106
    invoke-interface/range {p1 .. p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->isNoInternetAccessExpected()Z

    move-result v5

    if-nez v5, :cond_24

    const/4 v5, 0x1

    goto :goto_25

    :cond_24
    const/4 v5, 0x0

    .line 107
    :goto_25
    iget-object v7, v0, Lcom/android/server/wifi/ThroughputScorer;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    invoke-virtual {v7}, Lcom/android/server/wifi/ScoringParams;->getCurrentNetworkBonusMin()I

    move-result v7

    .line 108
    iget-object v8, v0, Lcom/android/server/wifi/ThroughputScorer;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    .line 109
    invoke-virtual {v8}, Lcom/android/server/wifi/ScoringParams;->getCurrentNetworkBonusPercent()I

    move-result v8

    mul-int/2addr v3, v8

    div-int/lit8 v3, v3, 0x64

    .line 108
    invoke-static {v7, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 110
    invoke-interface/range {p1 .. p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getFrequency()I

    move-result v7

    invoke-static {v7}, Landroid/net/wifi/ScanResult;->is6GHz(I)Z

    move-result v7

    if-eqz v7, :cond_49

    .line 111
    iget-object v7, v0, Lcom/android/server/wifi/ThroughputScorer;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    invoke-virtual {v7}, Lcom/android/server/wifi/ScoringParams;->getBand6GhzBonus()I

    move-result v7

    goto :goto_4a

    :cond_49
    const/4 v7, 0x0

    .line 112
    :goto_4a
    invoke-interface/range {p1 .. p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->isCurrentNetwork()Z

    move-result v8

    if-eqz v8, :cond_53

    if-nez v5, :cond_53

    goto :goto_54

    :cond_53
    const/4 v3, 0x0

    :goto_54
    if-eqz v5, :cond_5e

    .line 114
    invoke-interface/range {p1 .. p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getNumRebootsSinceLastUse()I

    move-result v8

    if-nez v8, :cond_5e

    const/4 v8, 0x0

    goto :goto_5f

    :cond_5e
    move v8, v1

    :goto_5f
    if-eqz v5, :cond_69

    .line 116
    invoke-interface/range {p1 .. p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getNumRebootsSinceLastUse()I

    move-result v9

    if-nez v9, :cond_69

    const/4 v9, 0x0

    goto :goto_6a

    :cond_69
    move v9, v2

    .line 119
    :goto_6a
    invoke-interface/range {p1 .. p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->isOpenNetwork()Z

    move-result v10

    if-eqz v10, :cond_72

    const/4 v10, 0x0

    goto :goto_78

    .line 121
    :cond_72
    iget-object v10, v0, Lcom/android/server/wifi/ThroughputScorer;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    invoke-virtual {v10}, Lcom/android/server/wifi/ScoringParams;->getSecureNetworkBonus()I

    move-result v10

    .line 123
    :goto_78
    invoke-interface/range {p1 .. p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->isMetered()Z

    move-result v11

    if-eqz v11, :cond_80

    const/4 v11, 0x0

    goto :goto_86

    .line 125
    :cond_80
    iget-object v11, v0, Lcom/android/server/wifi/ThroughputScorer;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    invoke-virtual {v11}, Lcom/android/server/wifi/ScoringParams;->getUnmeteredNetworkBonus()I

    move-result v11

    .line 127
    :goto_86
    invoke-interface/range {p1 .. p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->isEphemeral()Z

    move-result v12

    if-eqz v12, :cond_8e

    const/4 v12, 0x0

    goto :goto_94

    :cond_8e
    iget-object v12, v0, Lcom/android/server/wifi/ThroughputScorer;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    invoke-virtual {v12}, Lcom/android/server/wifi/ScoringParams;->getSavedNetworkBonus()I

    move-result v12

    .line 129
    :goto_94
    invoke-interface/range {p1 .. p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->isPrivateConfig()Z

    .line 132
    invoke-interface/range {p1 .. p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->isTrusted()Z

    move-result v13

    const-string v14, "ThroughputScorer"

    const/16 v15, 0x1f4

    if-eqz v13, :cond_ab

    invoke-interface/range {p1 .. p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->isRestricted()Z

    move-result v13

    if-eqz v13, :cond_a8

    goto :goto_ab

    :cond_a8
    const/16 v13, 0x3e8

    goto :goto_c4

    .line 136
    :cond_ab
    :goto_ab
    invoke-interface/range {p1 .. p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->isCarrierOrPrivileged()Z

    move-result v11

    if-eqz v11, :cond_b5

    move v13, v15

    const/4 v11, 0x0

    const/4 v12, 0x0

    goto :goto_c4

    .line 138
    :cond_b5
    invoke-interface/range {p1 .. p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getNominatorId()I

    move-result v11

    const/4 v12, 0x4

    if-ne v11, v12, :cond_c1

    .line 139
    const-string v11, "ScoredNetworkNominator is not carrier or privileged!"

    invoke-static {v14, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_c1
    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    .line 147
    :goto_c4
    invoke-interface/range {p1 .. p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->isOemPaid()Z

    move-result v16

    if-eqz v16, :cond_d0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v16, 0x0

    goto :goto_d2

    :cond_d0
    move/from16 v16, v15

    .line 155
    :goto_d2
    invoke-interface/range {p1 .. p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->isOemPrivate()Z

    move-result v17

    if-eqz v17, :cond_de

    const/4 v6, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    goto :goto_e0

    :cond_de
    move/from16 v6, v16

    .line 163
    :goto_e0
    invoke-interface/range {p1 .. p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->isIpProvisioningTimedOut()Z

    move-result v17

    if-eqz v17, :cond_e9

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    :cond_e9
    add-int v17, v11, v12

    add-int v17, v17, v13

    add-int v17, v17, v6

    add-int v17, v17, v15

    add-int v17, v17, v10

    add-int v18, v8, v9

    add-int v18, v18, v3

    add-int v18, v18, v7

    move/from16 v19, v1

    add-int v1, v18, v4

    move/from16 v18, v2

    .line 180
    iget-object v2, v0, Lcom/android/server/wifi/ThroughputScorer;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    .line 181
    invoke-virtual {v2}, Lcom/android/server/wifi/ScoringParams;->getScoringBucketStepSize()I

    move-result v2

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    add-int v17, v17, v1

    if-eqz p2, :cond_118

    .line 184
    invoke-interface/range {p1 .. p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->isCurrentNetwork()Z

    move-result v1

    if-nez v1, :cond_118

    if-eqz v5, :cond_118

    const/16 v16, 0x0

    goto :goto_11a

    :cond_118
    move/from16 v16, v17

    .line 189
    :goto_11a
    invoke-interface/range {p1 .. p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->isCurrentNetwork()Z

    move-result v1

    if-nez v1, :cond_127

    invoke-interface/range {p1 .. p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->isCarrierOrPrivileged()Z

    move-result v1

    if-eqz v1, :cond_127

    goto :goto_14d

    .line 191
    :cond_127
    invoke-interface/range {p1 .. p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getLastSelectionWeight()D

    move-result-wide v1

    const-wide/16 v20, 0x0

    cmpl-double v1, v1, v20

    if-lez v1, :cond_14d

    iget-object v1, v0, Lcom/android/server/wifi/ThroughputScorer;->mWifiContext:Landroid/net/wifi/WifiContext;

    .line 192
    invoke-virtual {v1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f020071

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    if-nez v1, :cond_146

    .line 194
    invoke-interface/range {p1 .. p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->isUserSelected()Z

    move-result v1

    if-nez v1, :cond_14d

    :cond_146
    const v1, 0xf4240

    add-int v1, v19, v1

    add-int v16, v1, v18

    :cond_14d
    :goto_14d
    move/from16 v1, v16

    .line 200
    iget-boolean v0, v0, Lcom/android/server/wifi/ThroughputScorer;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_1da

    .line 201
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Score for candidate: SSID: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface/range {p1 .. p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getKey()Lcom/android/server/wifi/WifiCandidates$Key;

    move-result-object v2

    iget-object v2, v2, Lcom/android/server/wifi/WifiCandidates$Key;->matchInfo:Lcom/android/server/wifi/ScanResultMatchInfo;

    iget-object v2, v2, Lcom/android/server/wifi/ScanResultMatchInfo;->networkSsid:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " BSSID: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 202
    invoke-interface/range {p1 .. p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getKey()Lcom/android/server/wifi/WifiCandidates$Key;

    move-result-object v2

    iget-object v2, v2, Lcom/android/server/wifi/WifiCandidates$Key;->bssid:Landroid/net/MacAddress;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " rssiBoost: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " throughputBoost: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " currentNetworkBoost: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " bandSpecificBonus: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " frequencyScore: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " securityAward: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " unmeteredAward: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " savedNetworkAward: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " trustedAward: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " notOemPaidAward: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " notOemPrivateAward: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " privateConfigAward: 0 final score: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 201
    invoke-static {v14, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    :cond_1da
    invoke-interface/range {p1 .. p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getScanRssi()I

    move-result v0

    int-to-double v2, v0

    const-wide v4, 0x408f400000000000L    # 1000.0

    div-double/2addr v2, v4

    .line 221
    new-instance v4, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;

    int-to-double v0, v1

    add-double v5, v0, v2

    const-wide/high16 v7, 0x4024000000000000L    # 10.0

    const/4 v9, 0x1

    move-object/from16 v10, p1

    invoke-direct/range {v4 .. v10}, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;-><init>(DDZLcom/android/server/wifi/WifiCandidates$Candidate;)V

    return-object v4
.end method


# virtual methods
.method public enableVerboseLogging(Z)V
    .registers 2

    .line 93
    iput-boolean p1, p0, Lcom/android/server/wifi/ThroughputScorer;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public getIdentifier()Ljava/lang/String;
    .registers 1

    .line 86
    const-string p0, "ThroughputScorer"

    return-object p0
.end method

.method public scoreCandidates(Ljava/util/Collection;)Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;
    .registers 9

    .line 281
    sget-object v0, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;->NONE:Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;

    .line 282
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ThroughputScorer;->doesAnyCurrentNetworksHaveInternet(Ljava/util/Collection;)Z

    move-result v1

    .line 283
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_a
    :goto_a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_24

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/WifiCandidates$Candidate;

    .line 284
    invoke-direct {p0, v2, v1}, Lcom/android/server/wifi/ThroughputScorer;->scoreCandidate(Lcom/android/server/wifi/WifiCandidates$Candidate;Z)Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;

    move-result-object v2

    .line 285
    iget-wide v3, v2, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;->value:D

    iget-wide v5, v0, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;->value:D

    cmpl-double v3, v3, v5

    if-lez v3, :cond_a

    move-object v0, v2

    goto :goto_a

    :cond_24
    return-object v0
.end method
