.class Lcom/android/server/wifi/WifiCandidates$CandidateImpl;
.super Ljava/lang/Object;
.source "WifiCandidates.java"

# interfaces
.implements Lcom/android/server/wifi/WifiCandidates$Candidate;


# instance fields
.field private final mApMldMacAddress:Landroid/net/MacAddress;

.field private final mCarrierOrPrivileged:Z

.field private final mChannelWidth:I

.field private final mEphemeral:Z

.field private final mEstimatedPercentInternetAvailability:I

.field private final mFrequency:I

.field private final mHasNoInternetAccess:Z

.field private final mIpProvisioningTimedOut:Z

.field private final mIsCurrentBssid:Z

.field private final mIsCurrentNetwork:Z

.field private final mIsMetered:Z

.field private final mIsNoInternetAccessExpected:Z

.field private final mIsOpenNetwork:Z

.field private final mIsPrivateConfig:Z

.field private final mIsUserSelected:Z

.field private final mKey:Lcom/android/server/wifi/WifiCandidates$Key;

.field private final mLastSelectionWeight:D

.field private final mNominatorId:I

.field private final mNumRebootsSinceLastUse:I

.field private final mOemPaid:Z

.field private final mOemPrivate:Z

.field private final mPasspoint:Z

.field private final mPerBssid:Lcom/android/server/wifi/WifiScoreCard$PerBssid;

.field private mPredictedMultiLinkThroughputMbps:I

.field private final mPredictedThroughputMbps:I

.field private final mRestricted:Z

.field private final mScanRssi:I

.field private final mTrusted:Z


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiCandidates$Key;Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/WifiScoreCard$PerBssid;IIIIDZZZZZILandroid/net/MacAddress;)V
    .registers 17

    .line 271
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 272
    iput-object p1, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mKey:Lcom/android/server/wifi/WifiCandidates$Key;

    .line 273
    iput p4, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mNominatorId:I

    .line 274
    iput p5, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mScanRssi:I

    .line 275
    iput p6, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mFrequency:I

    .line 276
    iput p7, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mChannelWidth:I

    .line 277
    iput-object p3, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mPerBssid:Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    .line 278
    iput-wide p8, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mLastSelectionWeight:D

    .line 279
    iput-boolean p10, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mIsUserSelected:Z

    .line 280
    iput-boolean p11, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mIsCurrentNetwork:Z

    .line 281
    iput-boolean p12, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mIsCurrentBssid:Z

    .line 282
    iput-boolean p13, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mIsMetered:Z

    .line 283
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->hasNoInternetAccess()Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mHasNoInternetAccess:Z

    .line 284
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->isNoInternetAccessExpected()Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mIsNoInternetAccessExpected:Z

    .line 285
    invoke-static {p2}, Lcom/android/server/wifi/WifiConfigurationUtil;->isConfigForOpenNetwork(Landroid/net/wifi/WifiConfiguration;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mIsOpenNetwork:Z

    .line 286
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mPasspoint:Z

    .line 287
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->isEphemeral()Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mEphemeral:Z

    .line 288
    iget-boolean p1, p2, Landroid/net/wifi/WifiConfiguration;->trusted:Z

    iput-boolean p1, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mTrusted:Z

    .line 289
    iget-boolean p1, p2, Landroid/net/wifi/WifiConfiguration;->oemPaid:Z

    iput-boolean p1, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mOemPaid:Z

    .line 290
    iget-boolean p1, p2, Landroid/net/wifi/WifiConfiguration;->oemPrivate:Z

    iput-boolean p1, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mOemPrivate:Z

    .line 291
    iput-boolean p14, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mCarrierOrPrivileged:Z

    .line 292
    iput p15, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mPredictedThroughputMbps:I

    .line 293
    iget p1, p2, Landroid/net/wifi/WifiConfiguration;->numRebootsSinceLastUse:I

    iput p1, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mNumRebootsSinceLastUse:I

    if-nez p3, :cond_50

    const/16 p1, 0x32

    goto :goto_54

    .line 295
    :cond_50
    invoke-virtual {p3}, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->estimatePercentInternetAvailability()I

    move-result p1

    :goto_54
    iput p1, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mEstimatedPercentInternetAvailability:I

    .line 296
    iget-boolean p1, p2, Landroid/net/wifi/WifiConfiguration;->restricted:Z

    iput-boolean p1, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mRestricted:Z

    const/4 p1, 0x0

    .line 297
    iput p1, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mPredictedMultiLinkThroughputMbps:I

    move-object/from16 p1, p16

    .line 298
    iput-object p1, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mApMldMacAddress:Landroid/net/MacAddress;

    .line 299
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->isIpProvisioningTimedOut()Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mIpProvisioningTimedOut:Z

    .line 300
    iget-boolean p1, p2, Landroid/net/wifi/WifiConfiguration;->shared:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mIsPrivateConfig:Z

    return-void
.end method


# virtual methods
.method public getChannelWidth()I
    .registers 1

    .line 410
    iget p0, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mChannelWidth:I

    return p0
.end method

.method public getEstimatedPercentInternetAvailability()I
    .registers 1

    .line 435
    iget p0, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mEstimatedPercentInternetAvailability:I

    return p0
.end method

.method public getEventStatistics(Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;)Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;
    .registers 4

    .line 458
    iget-object v0, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mPerBssid:Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    .line 459
    :cond_6
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->getFrequency()I

    move-result p0

    invoke-virtual {v0, p1, p0}, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->lookupSignal(Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;I)Lcom/android/server/wifi/WifiScoreCard$PerSignal;

    move-result-object p0

    if-nez p0, :cond_11

    return-object v1

    .line 461
    :cond_11
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->toSignal()Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;

    move-result-object p0

    return-object p0
.end method

.method public getFrequency()I
    .registers 1

    .line 405
    iget p0, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mFrequency:I

    return p0
.end method

.method public getKey()Lcom/android/server/wifi/WifiCandidates$Key;
    .registers 1

    .line 305
    iget-object p0, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mKey:Lcom/android/server/wifi/WifiCandidates$Key;

    return-object p0
.end method

.method public getLastSelectionWeight()D
    .registers 3

    .line 380
    iget-wide v0, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mLastSelectionWeight:D

    return-wide v0
.end method

.method public getNetworkConfigId()I
    .registers 1

    .line 310
    iget-object p0, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mKey:Lcom/android/server/wifi/WifiCandidates$Key;

    iget p0, p0, Lcom/android/server/wifi/WifiCandidates$Key;->networkId:I

    return p0
.end method

.method public getNominatorId()I
    .registers 1

    .line 375
    iget p0, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mNominatorId:I

    return p0
.end method

.method public getNumRebootsSinceLastUse()I
    .registers 1

    .line 430
    iget p0, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mNumRebootsSinceLastUse:I

    return p0
.end method

.method public getPredictedMultiLinkThroughputMbps()I
    .registers 1

    .line 420
    iget p0, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mPredictedMultiLinkThroughputMbps:I

    return p0
.end method

.method public getPredictedThroughputMbps()I
    .registers 1

    .line 415
    iget p0, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mPredictedThroughputMbps:I

    return p0
.end method

.method public getScanRssi()I
    .registers 1

    .line 400
    iget p0, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mScanRssi:I

    return p0
.end method

.method public hasNoInternetAccess()Z
    .registers 1

    .line 365
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mHasNoInternetAccess:Z

    return p0
.end method

.method public isCarrierOrPrivileged()Z
    .registers 1

    .line 355
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mCarrierOrPrivileged:Z

    return p0
.end method

.method public isCurrentBssid()Z
    .registers 1

    .line 395
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mIsCurrentBssid:Z

    return p0
.end method

.method public isCurrentNetwork()Z
    .registers 1

    .line 390
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mIsCurrentNetwork:Z

    return p0
.end method

.method public isEphemeral()Z
    .registers 1

    .line 325
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mEphemeral:Z

    return p0
.end method

.method public isIpProvisioningTimedOut()Z
    .registers 1

    .line 445
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mIpProvisioningTimedOut:Z

    return p0
.end method

.method public isMetered()Z
    .registers 1

    .line 360
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mIsMetered:Z

    return p0
.end method

.method public isMultiLinkCapable()Z
    .registers 1

    .line 340
    iget-object p0, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mApMldMacAddress:Landroid/net/MacAddress;

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public isNoInternetAccessExpected()Z
    .registers 1

    .line 370
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mIsNoInternetAccessExpected:Z

    return p0
.end method

.method public isOemPaid()Z
    .registers 1

    .line 345
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mOemPaid:Z

    return p0
.end method

.method public isOemPrivate()Z
    .registers 1

    .line 350
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mOemPrivate:Z

    return p0
.end method

.method public isOpenNetwork()Z
    .registers 1

    .line 315
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mIsOpenNetwork:Z

    return p0
.end method

.method public isPasspoint()Z
    .registers 1

    .line 320
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mPasspoint:Z

    return p0
.end method

.method public isPrivateConfig()Z
    .registers 1

    .line 450
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mIsPrivateConfig:Z

    return p0
.end method

.method public isRestricted()Z
    .registers 1

    .line 335
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mRestricted:Z

    return p0
.end method

.method public isTrusted()Z
    .registers 1

    .line 330
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mTrusted:Z

    return p0
.end method

.method public isUserSelected()Z
    .registers 1

    .line 385
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mIsUserSelected:Z

    return p0
.end method

.method public setPredictedMultiLinkThroughputMbps(I)V
    .registers 2

    .line 425
    iput p1, p0, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->mPredictedMultiLinkThroughputMbps:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 9

    .line 466
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->getKey()Lcom/android/server/wifi/WifiCandidates$Key;

    move-result-object v0

    .line 468
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->getLastSelectionWeight()D

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmpl-double v1, v1, v3

    const-string v2, ", "

    const-string v3, ""

    if-eqz v1, :cond_34

    .line 470
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "lastSelectionWeight = "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 471
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->getLastSelectionWeight()D

    move-result-wide v4

    const-wide v6, 0x408f400000000000L    # 1000.0

    mul-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    long-to-double v4, v4

    div-double/2addr v4, v6

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_35

    :cond_34
    move-object v1, v3

    .line 474
    :goto_35
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Candidate { config = "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 475
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->getNetworkConfigId()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", bssid = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lcom/android/server/wifi/WifiCandidates$Key;->bssid:Landroid/net/MacAddress;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", freq = "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 477
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->getFrequency()I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", channelWidth = "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 478
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->getChannelWidth()I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", rssi = "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 479
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->getScanRssi()I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", Mbps = "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 480
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->getPredictedThroughputMbps()I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", nominator = "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 481
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->getNominatorId()I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", pInternet = "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 482
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->getEstimatedPercentInternetAvailability()I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", numRebootsSinceLastUse = "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 483
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->getNumRebootsSinceLastUse()I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 485
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->isCurrentBssid()Z

    move-result v0

    if-eqz v0, :cond_b0

    const-string v0, "connected, "

    goto :goto_b1

    :cond_b0
    move-object v0, v3

    :goto_b1
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 486
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->isCurrentNetwork()Z

    move-result v0

    if-eqz v0, :cond_bd

    const-string v0, "current, "

    goto :goto_be

    :cond_bd
    move-object v0, v3

    :goto_be
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 487
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->isEphemeral()Z

    move-result v0

    if-eqz v0, :cond_ca

    const-string v0, "ephemeral"

    goto :goto_cc

    :cond_ca
    const-string v0, "saved"

    :goto_cc
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 488
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->isTrusted()Z

    move-result v0

    if-eqz v0, :cond_db

    const-string v0, "trusted, "

    goto :goto_dc

    :cond_db
    move-object v0, v3

    :goto_dc
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 489
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->isRestricted()Z

    move-result v0

    if-eqz v0, :cond_e8

    const-string v0, "restricted, "

    goto :goto_e9

    :cond_e8
    move-object v0, v3

    :goto_e9
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 490
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->isOemPaid()Z

    move-result v0

    if-eqz v0, :cond_f5

    const-string v0, "oemPaid, "

    goto :goto_f6

    :cond_f5
    move-object v0, v3

    :goto_f6
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 491
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->isOemPrivate()Z

    move-result v0

    if-eqz v0, :cond_102

    const-string v0, "oemPrivate, "

    goto :goto_103

    :cond_102
    move-object v0, v3

    :goto_103
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 492
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->isCarrierOrPrivileged()Z

    move-result v0

    if-eqz v0, :cond_10f

    const-string v0, "priv, "

    goto :goto_110

    :cond_10f
    move-object v0, v3

    :goto_110
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 493
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->isMetered()Z

    move-result v0

    if-eqz v0, :cond_11c

    const-string v0, "metered, "

    goto :goto_11d

    :cond_11c
    move-object v0, v3

    :goto_11d
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 494
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->hasNoInternetAccess()Z

    move-result v0

    if-eqz v0, :cond_129

    const-string v0, "noInternet, "

    goto :goto_12a

    :cond_129
    move-object v0, v3

    :goto_12a
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 495
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->isNoInternetAccessExpected()Z

    move-result v0

    if-eqz v0, :cond_136

    const-string v0, "noInternetExpected, "

    goto :goto_137

    :cond_136
    move-object v0, v3

    :goto_137
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 496
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->isPasspoint()Z

    move-result v0

    if-eqz v0, :cond_142

    const-string v3, "passpoint, "

    :cond_142
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 497
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;->isOpenNetwork()Z

    move-result p0

    if-eqz p0, :cond_14e

    const-string p0, "open"

    goto :goto_150

    :cond_14e
    const-string p0, "secure"

    :goto_150
    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " }"

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
