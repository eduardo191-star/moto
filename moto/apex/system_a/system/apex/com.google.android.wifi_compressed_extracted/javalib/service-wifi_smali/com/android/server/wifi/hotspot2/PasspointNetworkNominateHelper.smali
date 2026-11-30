.class public Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;
.super Ljava/lang/Object;
.source "PasspointNetworkNominateHelper.java"


# static fields
.field static final SCAN_DETAIL_EXPIRATION_MS:J = 0xea60L


# instance fields
.field private final mCachedScanDetails:Ljava/util/Map;

.field private final mCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

.field private final mPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

.field private final mResources:Landroid/content/res/Resources;

.field private final mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;


# direct methods
.method public static synthetic $r8$lambda$8fUH_ZVaVITITfTlqpHT7SWK_cA(Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;Ljava/util/Set;Lcom/android/server/wifi/ScanDetail;Landroid/util/Pair;)Z
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->lambda$getMatchedCandidateGroupByProvider$3(Ljava/util/Set;Lcom/android/server/wifi/ScanDetail;Landroid/util/Pair;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$RefnzOUQ8HXsMbFnVTv7KTmbUyE(Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;Lcom/android/server/wifi/ScanDetail;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->lambda$findBestMatchScanDetailForProviders$2(Lcom/android/server/wifi/ScanDetail;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Wc7Q-AqFfTpyPXJ6mJQzEixnA_4(Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$PasspointNetworkCandidate;)Z
    .registers 2

    .line 361
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$PasspointNetworkCandidate;->mMatchStatus:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    sget-object v0, Lcom/android/server/wifi/hotspot2/PasspointMatch;->HomeProvider:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    if-ne p0, v0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$YsqaXbBN4M7z8neq2b11dBFUZIY(Landroid/util/Pair;)Z
    .registers 2

    .line 284
    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    sget-object v0, Lcom/android/server/wifi/hotspot2/PasspointMatch;->HomeProvider:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    if-ne p0, v0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$jCBSghEQjp4NneAkcb6gmRQWOSs(JLcom/android/server/wifi/ScanDetail;)Z
    .registers 7

    .line 152
    invoke-virtual {p2}, Lcom/android/server/wifi/ScanDetail;->getSeen()J

    move-result-wide v0

    const-wide/32 v2, 0xea60

    add-long/2addr v0, v2

    cmp-long p0, p0, v0

    if-ltz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$olzun73l0lqnLKaRf74EXD3iexk(Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$PasspointNetworkCandidate;)I
    .registers 1

    .line 197
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$PasspointNetworkCandidate;->mScanDetail:Lcom/android/server/wifi/ScanDetail;

    invoke-virtual {p0}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object p0

    iget p0, p0, Landroid/net/wifi/ScanResult;->level:I

    return p0
.end method

.method public static synthetic $r8$lambda$udDopeAZGLEqIQ9BdCyKQRslO94(Lcom/android/server/wifi/hotspot2/PasspointProvider;)Ljava/util/List;
    .registers 1

    .line 292
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method public constructor <init>(Lcom/android/server/wifi/hotspot2/PasspointManager;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/wifi/x/android/util/LocalLog;Lcom/android/server/wifi/WifiCarrierInfoManager;Landroid/content/res/Resources;Lcom/android/server/wifi/Clock;)V
    .registers 8

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mCachedScanDetails:Ljava/util/Map;

    .line 88
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

    .line 89
    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 90
    iput-object p3, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    .line 91
    iput-object p4, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 92
    iput-object p5, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mResources:Landroid/content/res/Resources;

    .line 93
    iput-object p6, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mClock:Lcom/android/server/wifi/Clock;

    return-void
.end method

.method private addCachedScanDetails(Ljava/util/List;)V
    .registers 5

    .line 138
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ScanDetail;

    .line 139
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mCachedScanDetails:Ljava/util/Map;

    invoke-virtual {v0}, Lcom/android/server/wifi/ScanDetail;->toKeyString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    .line 141
    :cond_1a
    invoke-direct {p0}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->removeExpiredScanDetails()V

    return-void
.end method

.method private createWifiConfigForProvider(Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$PasspointNetworkCandidate;)Landroid/net/wifi/WifiConfiguration;
    .registers 9

    .line 308
    iget-object v0, p1, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$PasspointNetworkCandidate;->mProvider:Lcom/android/server/wifi/hotspot2/PasspointProvider;

    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getWifiConfig()Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    .line 309
    iget-object v1, p1, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$PasspointNetworkCandidate;->mScanDetail:Lcom/android/server/wifi/ScanDetail;

    invoke-virtual {v1}, Lcom/android/server/wifi/ScanDetail;->getSSID()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/util/ScanResultUtil;->createQuotedSsid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 310
    iget-object v1, p1, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$PasspointNetworkCandidate;->mMatchStatus:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    sget-object v2, Lcom/android/server/wifi/hotspot2/PasspointMatch;->HomeProvider:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne v1, v2, :cond_1c

    move v1, v3

    goto :goto_1d

    :cond_1c
    move v1, v4

    :goto_1d
    iput-boolean v1, v0, Landroid/net/wifi/WifiConfiguration;->isHomeProviderNetwork:Z

    .line 311
    iget-object v1, p1, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$PasspointNetworkCandidate;->mScanDetail:Lcom/android/server/wifi/ScanDetail;

    invoke-virtual {v1}, Lcom/android/server/wifi/ScanDetail;->getNetworkDetail()Lcom/android/server/wifi/hotspot2/NetworkDetail;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->getAnt()Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    move-result-object v1

    sget-object v2, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->ChargeablePublic:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    if-ne v1, v2, :cond_2f

    .line 313
    iput-boolean v3, v0, Landroid/net/wifi/WifiConfiguration;->meteredHint:Z

    .line 315
    :cond_2f
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    iget-object v2, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    iget v3, v0, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    iget v5, v0, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    invoke-virtual {v1, v2, v3, v5}, Lcom/android/server/wifi/WifiCarrierInfoManager;->shouldDisableMacRandomization(Ljava/lang/String;II)Z

    move-result v1

    if-eqz v1, :cond_59

    .line 317
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Disabling MAC randomization on "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " due to CarrierConfig override"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    .line 319
    iput v4, v0, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    .line 321
    :cond_59
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 322
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v2

    .line 321
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_95

    .line 325
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v3

    .line 326
    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->isNetworkEnabled()Z

    move-result v3

    if-nez v3, :cond_95

    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v5, v1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 327
    invoke-virtual {v3, v5}, Lcom/android/server/wifi/WifiConfigManager;->tryEnableNetwork(I)Z

    move-result v3

    if-nez v3, :cond_95

    .line 328
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Current configuration for the Passpoint AP "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " is disabled, skip this candidate"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    return-object v2

    .line 337
    :cond_95
    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v5, v0, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    iget-object v6, v0, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    invoke-virtual {v3, v0, v5, v6, v4}, Lcom/android/server/wifi/WifiConfigManager;->addOrUpdateNetwork(Landroid/net/wifi/WifiConfiguration;ILjava/lang/String;Z)Lcom/android/server/wifi/NetworkUpdateResult;

    move-result-object v3

    .line 340
    invoke-virtual {v3}, Lcom/android/server/wifi/NetworkUpdateResult;->isSuccess()Z

    move-result v5

    if-nez v5, :cond_ad

    .line 341
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    const-string p1, "Failed to add passpoint network"

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    return-object v1

    .line 344
    :cond_ad
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v3}, Lcom/android/server/wifi/NetworkUpdateResult;->getNetworkId()I

    move-result v5

    iget v0, v0, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    invoke-virtual {v1, v5, v4, v0, v2}, Lcom/android/server/wifi/WifiConfigManager;->enableNetwork(IZILjava/lang/String;)Z

    .line 345
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 346
    invoke-virtual {v3}, Lcom/android/server/wifi/NetworkUpdateResult;->getNetworkId()I

    move-result v1

    iget-object p1, p1, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$PasspointNetworkCandidate;->mScanDetail:Lcom/android/server/wifi/ScanDetail;

    .line 345
    invoke-virtual {v0, v1, p1}, Lcom/android/server/wifi/WifiConfigManager;->updateScanDetailForNetwork(ILcom/android/server/wifi/ScanDetail;)V

    .line 347
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v3}, Lcom/android/server/wifi/NetworkUpdateResult;->getNetworkId()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    return-object p0
.end method

.method private filterAndUpdateScanDetails(Ljava/util/List;)Ljava/util/List;
    .registers 5

    .line 121
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/PasspointManager;->sweepCache()V

    .line 122
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 124
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_e
    :goto_e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_39

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/ScanDetail;

    .line 125
    invoke-virtual {v1}, Lcom/android/server/wifi/ScanDetail;->getNetworkDetail()Lcom/android/server/wifi/hotspot2/NetworkDetail;

    move-result-object v2

    if-eqz v2, :cond_e

    .line 126
    invoke-virtual {v1}, Lcom/android/server/wifi/ScanDetail;->getNetworkDetail()Lcom/android/server/wifi/hotspot2/NetworkDetail;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->isInterworking()Z

    move-result v2

    if-eqz v2, :cond_e

    .line 127
    invoke-virtual {v1}, Lcom/android/server/wifi/ScanDetail;->getNetworkDetail()Lcom/android/server/wifi/hotspot2/NetworkDetail;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->getHSRelease()Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    move-result-object v2

    if-nez v2, :cond_35

    goto :goto_e

    .line 131
    :cond_35
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_e

    .line 133
    :cond_39
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->addCachedScanDetails(Ljava/util/List;)V

    return-object v0
.end method

.method private findBestMatchScanDetailForProviders(Ljava/util/List;)Ljava/util/List;
    .registers 8

    .line 220
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mResources:Landroid/content/res/Resources;

    const v1, 0x7f020044

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 222
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;)V

    .line 223
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 224
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 226
    :cond_22
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/PasspointManager;->isProvidersListEmpty()Z

    move-result v0

    if-nez v0, :cond_c2

    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

    .line 227
    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/PasspointManager;->isWifiPasspointEnabled()Z

    move-result v0

    if-eqz v0, :cond_c2

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3a

    goto/16 :goto_c2

    .line 230
    :cond_3a
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x1

    .line 232
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->getMatchedCandidateGroupByProvider(Ljava/util/List;Z)Ljava/util/Map;

    move-result-object p1

    .line 236
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_c1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 238
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-direct {p0, v1}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->findHomeNetworksIfPossible(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 239
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_66
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$PasspointNetworkCandidate;

    .line 240
    invoke-direct {p0, v2}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->createWifiConfigForProvider(Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$PasspointNetworkCandidate;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v3

    if-nez v3, :cond_79

    goto :goto_66

    .line 245
    :cond_79
    iget-object v4, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v4, v3}, Lcom/android/server/wifi/WifiConfigManager;->isNonCarrierMergedNetworkTemporarilyDisabled(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v4

    if-eqz v4, :cond_97

    .line 246
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Ignoring non-carrier-merged SSID: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v3, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    goto :goto_66

    .line 249
    :cond_97
    iget-object v4, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object v5, v3, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    invoke-virtual {v4, v5}, Lcom/android/server/wifi/WifiConfigManager;->isNetworkTemporarilyDisabledByUser(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_b7

    .line 250
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Ignoring user disabled FQDN: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v3, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    goto :goto_66

    .line 253
    :cond_b7
    iget-object v2, v2, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$PasspointNetworkCandidate;->mScanDetail:Lcom/android/server/wifi/ScanDetail;

    invoke-static {v2, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_66

    :cond_c1
    return-object v0

    .line 228
    :cond_c2
    :goto_c2
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0
.end method

.method private findHomeNetworksIfPossible(Ljava/util/List;)Ljava/util/List;
    .registers 3

    .line 360
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$$ExternalSyntheticLambda5;-><init>()V

    .line 361
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 362
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 363
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1e

    return-object p1

    :cond_1e
    return-object p0
.end method

.method private getMatchedCandidateGroupByProvider(Ljava/util/List;Z)Ljava/util/Map;
    .registers 11

    .line 262
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 264
    new-instance v1, Ljava/util/HashSet;

    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mResources:Landroid/content/res/Resources;

    const v3, 0x7f010016

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 267
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1b
    :goto_1b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_ac

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/ScanDetail;

    .line 268
    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

    .line 269
    invoke-virtual {v2}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/server/wifi/hotspot2/PasspointManager;->matchProvider(Landroid/net/wifi/ScanResult;)Ljava/util/List;

    move-result-object v3

    if-nez v3, :cond_34

    goto :goto_1b

    .line 274
    :cond_34
    iget-object v4, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mResources:Landroid/content/res/Resources;

    const v5, 0x7f020044

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v4

    if-nez v4, :cond_5c

    .line 275
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_5c

    .line 276
    invoke-interface {v3}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    new-instance v4, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$$ExternalSyntheticLambda2;

    invoke-direct {v4, p0, v1, v2}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;Ljava/util/Set;Lcom/android/server/wifi/ScanDetail;)V

    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v3

    .line 279
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    :cond_5c
    if-eqz p2, :cond_7c

    .line 283
    invoke-interface {v3}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v4

    new-instance v5, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$$ExternalSyntheticLambda3;

    invoke-direct {v5}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$$ExternalSyntheticLambda3;-><init>()V

    .line 284
    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v4

    .line 285
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 286
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_7c

    move-object v3, v4

    .line 290
    :cond_7c
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_80
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/util/Pair;

    .line 291
    iget-object v5, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    new-instance v6, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$$ExternalSyntheticLambda4;

    invoke-direct {v6}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$$ExternalSyntheticLambda4;-><init>()V

    .line 292
    invoke-interface {v0, v5, v6}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 293
    new-instance v6, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$PasspointNetworkCandidate;

    iget-object v7, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v7, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    iget-object v4, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Lcom/android/server/wifi/hotspot2/PasspointMatch;

    invoke-direct {v6, p0, v7, v4, v2}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$PasspointNetworkCandidate;-><init>(Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;Lcom/android/server/wifi/hotspot2/PasspointProvider;Lcom/android/server/wifi/hotspot2/PasspointMatch;Lcom/android/server/wifi/ScanDetail;)V

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_80

    :cond_ac
    return-object v0
.end method

.method private isApWanLinkStatusDown(Lcom/android/server/wifi/ScanDetail;)Z
    .registers 3

    .line 162
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

    .line 163
    invoke-virtual {p1}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointManager;->getANQPElements(Landroid/net/wifi/ScanResult;)Ljava/util/Map;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_e

    return p1

    .line 167
    :cond_e
    sget-object v0, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->HSWANMetrics:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;

    if-nez p0, :cond_19

    return p1

    .line 174
    :cond_19
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->isElementInitialized()Z

    move-result v0

    if-nez v0, :cond_20

    return p1

    .line 178
    :cond_20
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->getStatus()I

    move-result p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_28

    return v0

    :cond_28
    return p1
.end method

.method private synthetic lambda$findBestMatchScanDetailForProviders$2(Lcom/android/server/wifi/ScanDetail;)Z
    .registers 2

    .line 223
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->isApWanLinkStatusDown(Lcom/android/server/wifi/ScanDetail;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private synthetic lambda$getMatchedCandidateGroupByProvider$3(Ljava/util/Set;Lcom/android/server/wifi/ScanDetail;Landroid/util/Pair;)Z
    .registers 4

    .line 277
    iget-object p3, p3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p3, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    invoke-virtual {p3}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getConfig()Landroid/net/wifi/hotspot2/PasspointConfiguration;

    move-result-object p3

    invoke-virtual {p3}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getHomeSp()Landroid/net/wifi/hotspot2/pps/HomeSp;

    move-result-object p3

    invoke-virtual {p3}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getFqdn()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1f

    .line 278
    invoke-direct {p0, p2}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->isApWanLinkStatusDown(Lcom/android/server/wifi/ScanDetail;)Z

    move-result p0

    if-nez p0, :cond_1d

    goto :goto_1f

    :cond_1d
    const/4 p0, 0x0

    return p0

    :cond_1f
    :goto_1f
    const/4 p0, 0x1

    return p0
.end method

.method private removeExpiredScanDetails()V
    .registers 4

    .line 150
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v0

    .line 151
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mCachedScanDetails:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    new-instance v2, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0, v1}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$$ExternalSyntheticLambda1;-><init>(J)V

    invoke-interface {p0, v2}, Ljava/util/Collection;->removeIf(Ljava/util/function/Predicate;)Z

    return-void
.end method

.method private updateAndGetCachedScanDetails()Ljava/util/List;
    .registers 2

    .line 145
    invoke-direct {p0}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->removeExpiredScanDetails()V

    .line 146
    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mCachedScanDetails:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method


# virtual methods
.method public dump(Ljava/io/PrintWriter;)V
    .registers 4

    .line 373
    const-string v0, "Dump of PasspointNetworkNominateHelper"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 374
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mCachedScanDetails:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_38

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 375
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 377
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ScanDetail;

    invoke-virtual {v0}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v0

    iget-object v0, v0, Landroid/net/wifi/ScanResult;->informationElements:[Landroid/net/wifi/ScanResult$InformationElement;

    .line 376
    invoke-static {v0}, Lcom/android/server/wifi/util/InformationElementUtil;->getRoamingConsortiumIE([Landroid/net/wifi/ScanResult$InformationElement;)Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    goto :goto_f

    .line 379
    :cond_38
    const-string p0, "PasspointNetworkNominateHelper --- end ---"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public getPasspointNetworkCandidates(Ljava/util/List;)Ljava/util/List;
    .registers 2

    .line 113
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->filterAndUpdateScanDetails(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 112
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->findBestMatchScanDetailForProviders(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public refreshWifiConfigsForProviders()V
    .registers 2

    .line 208
    invoke-direct {p0}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->updateAndGetCachedScanDetails()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->updateBestMatchScanDetailForProviders(Ljava/util/List;)V

    return-void
.end method

.method public updateBestMatchScanDetailForProviders(Ljava/util/List;)V
    .registers 4

    .line 186
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/PasspointManager;->isProvidersListEmpty()Z

    move-result v0

    if-nez v0, :cond_55

    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->mPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/PasspointManager;->isWifiPasspointEnabled()Z

    move-result v0

    if-eqz v0, :cond_55

    .line 187
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_17

    goto :goto_55

    :cond_17
    const/4 v0, 0x0

    .line 191
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->getMatchedCandidateGroupByProvider(Ljava/util/List;Z)Ljava/util/Map;

    move-result-object p1

    .line 194
    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_24
    :goto_24
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_55

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 195
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->findHomeNetworksIfPossible(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 196
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$$ExternalSyntheticLambda0;-><init>()V

    .line 197
    invoke-static {v1}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object v1

    .line 196
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->max(Ljava/util/Comparator;)Ljava/util/Optional;

    move-result-object v0

    .line 198
    invoke-static {v0}, Lcom/android/server/wifi/NetworkSuggestionNominator$$ExternalSyntheticBackport0;->m(Ljava/util/Optional;)Z

    move-result v1

    if-nez v1, :cond_24

    .line 199
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$PasspointNetworkCandidate;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->createWifiConfigForProvider(Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$PasspointNetworkCandidate;)Landroid/net/wifi/WifiConfiguration;

    goto :goto_24

    :cond_55
    :goto_55
    return-void
.end method

.method public updatePasspointConfig(Ljava/util/List;)V
    .registers 2

    .line 101
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->filterAndUpdateScanDetails(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->updateBestMatchScanDetailForProviders(Ljava/util/List;)V

    return-void
.end method
