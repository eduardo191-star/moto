.class public final Landroid/net/NetworkIdentity$Builder;
.super Ljava/lang/Object;
.source "NetworkIdentity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/NetworkIdentity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mDefaultNetwork:Z

.field private blacklist mMetered:Z

.field private blacklist mOemManaged:I

.field private blacklist mRatType:I

.field private blacklist mRoaming:Z

.field private blacklist mSubId:I

.field private blacklist mSubscriberId:Ljava/lang/String;

.field private blacklist mTransportTypes:J

.field private blacklist mType:I

.field private blacklist mWifiNetworkKey:Ljava/lang/String;


# direct methods
.method public constructor blacklist <init>()V
    .registers 3

    .line 387
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 389
    const/4 v0, -0x1

    iput v0, p0, Landroid/net/NetworkIdentity$Builder;->mType:I

    .line 390
    iput v0, p0, Landroid/net/NetworkIdentity$Builder;->mRatType:I

    .line 391
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/net/NetworkIdentity$Builder;->mSubscriberId:Ljava/lang/String;

    .line 392
    iput-object v1, p0, Landroid/net/NetworkIdentity$Builder;->mWifiNetworkKey:Ljava/lang/String;

    .line 393
    const/4 v1, 0x0

    iput-boolean v1, p0, Landroid/net/NetworkIdentity$Builder;->mRoaming:Z

    .line 394
    iput-boolean v1, p0, Landroid/net/NetworkIdentity$Builder;->mMetered:Z

    .line 395
    iput-boolean v1, p0, Landroid/net/NetworkIdentity$Builder;->mDefaultNetwork:Z

    .line 396
    iput v1, p0, Landroid/net/NetworkIdentity$Builder;->mOemManaged:I

    .line 397
    iput v0, p0, Landroid/net/NetworkIdentity$Builder;->mSubId:I

    .line 398
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Landroid/net/NetworkIdentity$Builder;->mTransportTypes:J

    .line 399
    return-void
.end method

.method private blacklist ensureValidParameters()V
    .registers 4

    .line 618
    iget v0, p0, Landroid/net/NetworkIdentity$Builder;->mType:I

    if-eqz v0, :cond_31

    iget v0, p0, Landroid/net/NetworkIdentity$Builder;->mRatType:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_a

    goto :goto_31

    .line 619
    :cond_a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid ratType "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/net/NetworkIdentity$Builder;->mRatType:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " for type "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/net/NetworkIdentity$Builder;->mType:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 624
    :cond_31
    :goto_31
    iget v0, p0, Landroid/net/NetworkIdentity$Builder;->mType:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_5c

    iget v0, p0, Landroid/net/NetworkIdentity$Builder;->mType:I

    const/16 v1, 0x12

    if-eq v0, v1, :cond_5c

    iget-object v0, p0, Landroid/net/NetworkIdentity$Builder;->mWifiNetworkKey:Ljava/lang/String;

    if-nez v0, :cond_41

    goto :goto_5c

    .line 625
    :cond_41
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid wifi network key for type "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/net/NetworkIdentity$Builder;->mType:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 627
    :cond_5c
    :goto_5c
    return-void
.end method


# virtual methods
.method public blacklist build()Landroid/net/NetworkIdentity;
    .registers 13

    .line 636
    invoke-direct {p0}, Landroid/net/NetworkIdentity$Builder;->ensureValidParameters()V

    .line 637
    new-instance v0, Landroid/net/NetworkIdentity;

    iget v1, p0, Landroid/net/NetworkIdentity$Builder;->mType:I

    iget v2, p0, Landroid/net/NetworkIdentity$Builder;->mRatType:I

    iget-object v3, p0, Landroid/net/NetworkIdentity$Builder;->mSubscriberId:Ljava/lang/String;

    iget-object v4, p0, Landroid/net/NetworkIdentity$Builder;->mWifiNetworkKey:Ljava/lang/String;

    iget-boolean v5, p0, Landroid/net/NetworkIdentity$Builder;->mRoaming:Z

    iget-boolean v6, p0, Landroid/net/NetworkIdentity$Builder;->mMetered:Z

    iget-boolean v7, p0, Landroid/net/NetworkIdentity$Builder;->mDefaultNetwork:Z

    iget v8, p0, Landroid/net/NetworkIdentity$Builder;->mOemManaged:I

    iget v9, p0, Landroid/net/NetworkIdentity$Builder;->mSubId:I

    iget-wide v10, p0, Landroid/net/NetworkIdentity$Builder;->mTransportTypes:J

    invoke-direct/range {v0 .. v11}, Landroid/net/NetworkIdentity;-><init>(IILjava/lang/String;Ljava/lang/String;ZZZIIJ)V

    return-object v0
.end method

.method public blacklist clearRatType()Landroid/net/NetworkIdentity$Builder;
    .registers 2

    .line 503
    const/4 v0, -0x1

    iput v0, p0, Landroid/net/NetworkIdentity$Builder;->mRatType:I

    .line 504
    return-object p0
.end method

.method public blacklist setDefaultNetwork(Z)Landroid/net/NetworkIdentity$Builder;
    .registers 2
    .param p1, "defaultNetwork"    # Z

    .line 571
    iput-boolean p1, p0, Landroid/net/NetworkIdentity$Builder;->mDefaultNetwork:Z

    .line 572
    return-object p0
.end method

.method public blacklist setMetered(Z)Landroid/net/NetworkIdentity$Builder;
    .registers 2
    .param p1, "metered"    # Z

    .line 557
    iput-boolean p1, p0, Landroid/net/NetworkIdentity$Builder;->mMetered:Z

    .line 558
    return-object p0
.end method

.method public blacklist setNetworkStateSnapshot(Landroid/net/NetworkStateSnapshot;)Landroid/net/NetworkIdentity$Builder;
    .registers 7
    .param p1, "snapshot"    # Landroid/net/NetworkStateSnapshot;

    .line 419
    invoke-virtual {p1}, Landroid/net/NetworkStateSnapshot;->getLegacyType()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/NetworkIdentity$Builder;->setType(I)Landroid/net/NetworkIdentity$Builder;

    .line 420
    invoke-virtual {p1}, Landroid/net/NetworkStateSnapshot;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/NetworkCapabilities;->getTransportTypes()[I

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->intArrayToSet([I)Ljava/util/Set;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/net/NetworkIdentity$Builder;->setTransportTypes(Ljava/util/Set;)Landroid/net/NetworkIdentity$Builder;

    .line 422
    invoke-virtual {p1}, Landroid/net/NetworkStateSnapshot;->getSubscriberId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/net/NetworkIdentity$Builder;->setSubscriberId(Ljava/lang/String;)Landroid/net/NetworkIdentity$Builder;

    .line 423
    invoke-virtual {p1}, Landroid/net/NetworkStateSnapshot;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object v0

    const/16 v1, 0x12

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v0

    const/4 v2, 0x1

    xor-int/2addr v0, v2

    invoke-virtual {p0, v0}, Landroid/net/NetworkIdentity$Builder;->setRoaming(Z)Landroid/net/NetworkIdentity$Builder;

    .line 425
    invoke-virtual {p1}, Landroid/net/NetworkStateSnapshot;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object v0

    const/16 v3, 0xb

    invoke-virtual {v0, v3}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v0

    xor-int/2addr v0, v2

    invoke-virtual {p0, v0}, Landroid/net/NetworkIdentity$Builder;->setMetered(Z)Landroid/net/NetworkIdentity$Builder;

    .line 428
    invoke-virtual {p1}, Landroid/net/NetworkStateSnapshot;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object v0

    invoke-static {v0}, Landroid/net/NetworkIdentity;->getOemBitfield(Landroid/net/NetworkCapabilities;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/NetworkIdentity$Builder;->setOemManaged(I)Landroid/net/NetworkIdentity$Builder;

    .line 431
    iget v0, p0, Landroid/net/NetworkIdentity$Builder;->mType:I

    if-ne v0, v2, :cond_8c

    .line 432
    invoke-virtual {p1}, Landroid/net/NetworkStateSnapshot;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object v0

    .line 433
    .local v0, "nc":Landroid/net/NetworkCapabilities;
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities;->getTransportInfo()Landroid/net/TransportInfo;

    move-result-object v1

    .line 434
    .local v1, "transportInfo":Landroid/net/TransportInfo;
    instance-of v2, v1, Landroid/net/wifi/WifiInfo;

    if-eqz v2, :cond_a7

    .line 435
    move-object v2, v1

    check-cast v2, Landroid/net/wifi/WifiInfo;

    .line 439
    .local v2, "info":Landroid/net/wifi/WifiInfo;
    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getNetworkKey()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_84

    .line 440
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "WifiInfo contains a null wifiNetworkKey and it will be set into NetworkIdentity, netId="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 441
    invoke-virtual {p1}, Landroid/net/NetworkStateSnapshot;->getNetwork()Landroid/net/Network;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "NetworkCapabilities="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 440
    const-string v4, "NetworkIdentity"

    invoke-static {v4, v3}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 444
    :cond_84
    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getNetworkKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Landroid/net/NetworkIdentity$Builder;->setWifiNetworkKey(Ljava/lang/String;)Landroid/net/NetworkIdentity$Builder;

    goto :goto_a7

    .line 446
    .end local v0    # "nc":Landroid/net/NetworkCapabilities;
    .end local v1    # "transportInfo":Landroid/net/TransportInfo;
    .end local v2    # "info":Landroid/net/wifi/WifiInfo;
    :cond_8c
    iget v0, p0, Landroid/net/NetworkIdentity$Builder;->mType:I

    if-ne v0, v1, :cond_a7

    .line 447
    invoke-virtual {p1}, Landroid/net/NetworkStateSnapshot;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/NetworkCapabilities;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object v0

    .line 448
    .local v0, "ns":Landroid/net/NetworkSpecifier;
    instance-of v1, v0, Landroid/net/TestNetworkSpecifier;

    if-eqz v1, :cond_a8

    .line 450
    move-object v1, v0

    check-cast v1, Landroid/net/TestNetworkSpecifier;

    invoke-virtual {v1}, Landroid/net/TestNetworkSpecifier;->getInterfaceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/net/NetworkIdentity$Builder;->setWifiNetworkKey(Ljava/lang/String;)Landroid/net/NetworkIdentity$Builder;

    goto :goto_a8

    .line 446
    .end local v0    # "ns":Landroid/net/NetworkSpecifier;
    :cond_a7
    :goto_a7
    nop

    .line 453
    :cond_a8
    :goto_a8
    return-object p0
.end method

.method public blacklist setOemManaged(I)Landroid/net/NetworkIdentity$Builder;
    .registers 6
    .param p1, "oemManaged"    # I

    .line 585
    const-wide/16 v0, -0x4

    int-to-long v2, p1

    and-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_d

    .line 588
    iput p1, p0, Landroid/net/NetworkIdentity$Builder;->mOemManaged:I

    .line 589
    return-object p0

    .line 586
    :cond_d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid value for OemManaged : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist setRatType(I)Landroid/net/NetworkIdentity$Builder;
    .registers 5
    .param p1, "ratType"    # I

    .line 487
    invoke-static {}, Landroid/telephony/TelephonyManager;->getAllNetworkTypes()[I

    move-result-object v0

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->contains([II)Z

    move-result v0

    if-nez v0, :cond_29

    if-eqz p1, :cond_29

    const/4 v0, -0x2

    if-ne p1, v0, :cond_10

    goto :goto_29

    .line 490
    :cond_10
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid ratType "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 492
    :cond_29
    :goto_29
    iput p1, p0, Landroid/net/NetworkIdentity$Builder;->mRatType:I

    .line 493
    return-object p0
.end method

.method public blacklist setRoaming(Z)Landroid/net/NetworkIdentity$Builder;
    .registers 2
    .param p1, "roaming"    # Z

    .line 543
    iput-boolean p1, p0, Landroid/net/NetworkIdentity$Builder;->mRoaming:Z

    .line 544
    return-object p0
.end method

.method public blacklist setSubId(I)Landroid/net/NetworkIdentity$Builder;
    .registers 2
    .param p1, "subId"    # I

    .line 601
    iput p1, p0, Landroid/net/NetworkIdentity$Builder;->mSubId:I

    .line 602
    return-object p0
.end method

.method public blacklist setSubscriberId(Ljava/lang/String;)Landroid/net/NetworkIdentity$Builder;
    .registers 2
    .param p1, "subscriberId"    # Ljava/lang/String;

    .line 515
    iput-object p1, p0, Landroid/net/NetworkIdentity$Builder;->mSubscriberId:Ljava/lang/String;

    .line 516
    return-object p0
.end method

.method public blacklist setTransportTypes(Ljava/util/Set;)Landroid/net/NetworkIdentity$Builder;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)",
            "Landroid/net/NetworkIdentity$Builder;"
        }
    .end annotation

    .line 612
    .local p1, "transportTypes":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->toIntArray(Ljava/util/Collection;)[I

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/BitUtils;->packBits([I)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/NetworkIdentity$Builder;->mTransportTypes:J

    .line 613
    return-object p0
.end method

.method public blacklist setType(I)Landroid/net/NetworkIdentity$Builder;
    .registers 5
    .param p1, "type"    # I

    .line 467
    if-ltz p1, :cond_6

    const/16 v0, 0x12

    if-ge v0, p1, :cond_9

    :cond_6
    const/4 v0, -0x1

    if-ne p1, v0, :cond_c

    .line 471
    :cond_9
    iput p1, p0, Landroid/net/NetworkIdentity$Builder;->mType:I

    .line 472
    return-object p0

    .line 469
    :cond_c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid network type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist setWifiNetworkKey(Ljava/lang/String;)Landroid/net/NetworkIdentity$Builder;
    .registers 2
    .param p1, "wifiNetworkKey"    # Ljava/lang/String;

    .line 529
    iput-object p1, p0, Landroid/net/NetworkIdentity$Builder;->mWifiNetworkKey:Ljava/lang/String;

    .line 530
    return-object p0
.end method
