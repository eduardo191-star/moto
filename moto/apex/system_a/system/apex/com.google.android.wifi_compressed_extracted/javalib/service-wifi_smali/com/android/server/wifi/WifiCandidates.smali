.class public Lcom/android/server/wifi/WifiCandidates;
.super Ljava/lang/Object;
.source "WifiCandidates.java"


# instance fields
.field private final mCandidates:Ljava/util/Map;

.field private final mContext:Landroid/content/Context;

.field private mCurrentBssid:Landroid/net/MacAddress;

.field private mCurrentNetworkId:I

.field private mFaultCount:I

.field private mLastFault:Ljava/lang/RuntimeException;

.field private final mMultiLinkCandidates:Ljava/util/Map;

.field private mPicky:Z

.field private final mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;


# direct methods
.method public static synthetic $r8$lambda$8pIz_-Lt5X1ESI4cfYAk3hWRq8c(Ljava/util/Map$Entry;)Lcom/android/server/wifi/WifiCandidates$Candidate;
    .registers 1

    .line 818
    invoke-interface {p0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiCandidates$Candidate;

    return-object p0
.end method

.method public static synthetic $r8$lambda$ctwTkX2nMx7KpHA9j5eGyNTJGm8(Landroid/net/MacAddress;)Ljava/util/List;
    .registers 1

    .line 747
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method public constructor <init>(Lcom/android/server/wifi/WifiScoreCard;Landroid/content/Context;)V
    .registers 4

    .line 49
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/wifi/WifiCandidates;-><init>(Lcom/android/server/wifi/WifiScoreCard;Landroid/content/Context;Ljava/util/List;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/WifiScoreCard;Landroid/content/Context;Ljava/util/List;)V
    .registers 6

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 595
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiCandidates;->mCandidates:Ljava/util/Map;

    .line 608
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiCandidates;->mMultiLinkCandidates:Ljava/util/Map;

    const/4 v0, -0x1

    .line 630
    iput v0, p0, Lcom/android/server/wifi/WifiCandidates;->mCurrentNetworkId:I

    const/4 v0, 0x0

    .line 631
    iput-object v0, p0, Lcom/android/server/wifi/WifiCandidates;->mCurrentBssid:Landroid/net/MacAddress;

    const/4 v1, 0x0

    .line 893
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiCandidates;->mPicky:Z

    .line 894
    iput-object v0, p0, Lcom/android/server/wifi/WifiCandidates;->mLastFault:Ljava/lang/RuntimeException;

    .line 895
    iput v1, p0, Lcom/android/server/wifi/WifiCandidates;->mFaultCount:I

    .line 54
    invoke-static {p1}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/WifiScoreCard;

    iput-object p1, p0, Lcom/android/server/wifi/WifiCandidates;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    .line 55
    iput-object p2, p0, Lcom/android/server/wifi/WifiCandidates;->mContext:Landroid/content/Context;

    .line 56
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_42

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/wifi/WifiCandidates$Candidate;

    .line 57
    iget-object p3, p0, Lcom/android/server/wifi/WifiCandidates;->mCandidates:Ljava/util/Map;

    invoke-interface {p2}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getKey()Lcom/android/server/wifi/WifiCandidates$Key;

    move-result-object v0

    invoke-interface {p3, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2c

    :cond_42
    return-void
.end method

.method private failWithException(Ljava/lang/RuntimeException;)Z
    .registers 3

    .line 885
    iput-object p1, p0, Lcom/android/server/wifi/WifiCandidates;->mLastFault:Ljava/lang/RuntimeException;

    .line 886
    iget v0, p0, Lcom/android/server/wifi/WifiCandidates;->mFaultCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/wifi/WifiCandidates;->mFaultCount:I

    .line 887
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiCandidates;->mPicky:Z

    if-nez p0, :cond_e

    const/4 p0, 0x0

    return p0

    .line 888
    :cond_e
    throw p1
.end method

.method private varargs failure([Ljava/lang/Object;)Z
    .registers 8

    .line 874
    new-instance v0, Ljava/util/StringJoiner;

    const-string v1, ","

    invoke-direct {v0, v1}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;)V

    .line 875
    array-length v1, p1

    const/4 v2, 0x0

    :goto_9
    if-ge v2, v1, :cond_21

    aget-object v3, p1, v2

    .line 876
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, ""

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 878
    :cond_21
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCandidates;->failWithException(Ljava/lang/RuntimeException;)Z

    move-result p0

    return p0
.end method

.method private validConfigAndScanDetail(Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/ScanDetail;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p1, :cond_a

    .line 762
    new-array p1, v0, [Ljava/lang/Object;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCandidates;->failure([Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_a
    if-nez p2, :cond_13

    .line 763
    new-array p1, v0, [Ljava/lang/Object;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCandidates;->failure([Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 764
    :cond_13
    invoke-virtual {p2}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object p2

    if-nez p2, :cond_20

    .line 765
    new-array p1, v0, [Ljava/lang/Object;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCandidates;->failure([Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 768
    :cond_20
    :try_start_20
    iget-object v0, p2, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;
    :try_end_25
    .catch Ljava/lang/RuntimeException; {:try_start_20 .. :try_end_25} :catch_44

    .line 772
    invoke-static {p2}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromScanResult(Landroid/net/wifi/ScanResult;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object p2

    .line 773
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v0

    if-nez v0, :cond_42

    .line 774
    invoke-static {p1}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object p1

    .line 775
    invoke-virtual {p2, p1}, Lcom/android/server/wifi/ScanResultMatchInfo;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_42

    .line 776
    filled-new-array {p2, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCandidates;->failure([Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_42
    const/4 p0, 0x1

    return p0

    :catch_44
    move-exception p1

    .line 770
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCandidates;->failWithException(Ljava/lang/RuntimeException;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public add(Lcom/android/server/wifi/WifiCandidates$Key;Landroid/net/wifi/WifiConfiguration;IIIIDZZILandroid/net/MacAddress;)Z
    .registers 32

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    .line 719
    iget-object v1, v0, Lcom/android/server/wifi/WifiCandidates;->mCandidates:Ljava/util/Map;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiCandidates$Candidate;

    const/4 v4, 0x0

    if-eqz v1, :cond_1e

    .line 722
    invoke-interface {v1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getNominatorId()I

    move-result v5

    move/from16 v6, p3

    if-le v6, v5, :cond_1a

    return v4

    .line 723
    :cond_1a
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiCandidates;->remove(Lcom/android/server/wifi/WifiCandidates$Candidate;)Z

    goto :goto_20

    :cond_1e
    move/from16 v6, p3

    .line 725
    :goto_20
    iget-object v1, v0, Lcom/android/server/wifi/WifiCandidates;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    iget-object v5, v2, Lcom/android/server/wifi/WifiCandidates$Key;->matchInfo:Lcom/android/server/wifi/ScanResultMatchInfo;

    iget-object v5, v5, Lcom/android/server/wifi/ScanResultMatchInfo;->networkSsid:Ljava/lang/String;

    iget-object v7, v2, Lcom/android/server/wifi/WifiCandidates$Key;->bssid:Landroid/net/MacAddress;

    .line 727
    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    .line 725
    invoke-virtual {v1, v5, v7}, Lcom/android/server/wifi/WifiScoreCard;->lookupBssid(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    move-result-object v1

    .line 728
    iget-object v5, v2, Lcom/android/server/wifi/WifiCandidates$Key;->matchInfo:Lcom/android/server/wifi/ScanResultMatchInfo;

    .line 730
    invoke-virtual {v5}, Lcom/android/server/wifi/ScanResultMatchInfo;->getDefaultSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v5

    invoke-virtual {v5}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result v5

    .line 729
    invoke-static {v5}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->forNumber(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    move-result-object v5

    .line 728
    invoke-virtual {v1, v5}, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->setSecurityType(Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;)V

    .line 731
    iget v5, v3, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v1, v5}, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->setNetworkConfigId(I)V

    move v5, v4

    move-object v4, v1

    .line 732
    new-instance v1, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;

    const-wide/16 v7, 0x0

    move-wide/from16 v9, p7

    .line 736
    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->max(DD)D

    move-result-wide v7

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->min(DD)D

    move-result-wide v9

    .line 737
    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration;->isUserSelected()Z

    move-result v11

    iget v7, v3, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget v8, v0, Lcom/android/server/wifi/WifiCandidates;->mCurrentNetworkId:I

    const/16 v18, 0x1

    if-ne v7, v8, :cond_67

    move/from16 v12, v18

    goto :goto_68

    :cond_67
    move v12, v5

    :goto_68
    iget-object v5, v2, Lcom/android/server/wifi/WifiCandidates$Key;->bssid:Landroid/net/MacAddress;

    iget-object v7, v0, Lcom/android/server/wifi/WifiCandidates;->mCurrentBssid:Landroid/net/MacAddress;

    .line 739
    invoke-virtual {v5, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v13

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v14, p9

    move/from16 v15, p10

    move/from16 v16, p11

    move-object/from16 v17, p12

    move v5, v6

    move/from16 v6, p4

    invoke-direct/range {v1 .. v17}, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;-><init>(Lcom/android/server/wifi/WifiCandidates$Key;Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/WifiScoreCard$PerBssid;IIIIDZZZZZILandroid/net/MacAddress;)V

    move-object v3, v1

    move-object/from16 v1, v17

    .line 744
    iget-object v4, v0, Lcom/android/server/wifi/WifiCandidates;->mCandidates:Ljava/util/Map;

    invoke-interface {v4, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v1, :cond_9c

    .line 746
    iget-object v0, v0, Lcom/android/server/wifi/WifiCandidates;->mMultiLinkCandidates:Ljava/util/Map;

    new-instance v2, Lcom/android/server/wifi/WifiCandidates$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lcom/android/server/wifi/WifiCandidates$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 748
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_9c
    return v18
.end method

.method public choose(Lcom/android/server/wifi/WifiCandidates$CandidateScorer;)Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;
    .registers 3

    .line 828
    invoke-static {p1}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 829
    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/android/server/wifi/WifiCandidates;->mCandidates:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 830
    invoke-interface {p1, v0}, Lcom/android/server/wifi/WifiCandidates$CandidateScorer;->scoreCandidates(Ljava/util/Collection;)Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;

    move-result-object p0

    if-nez p0, :cond_16

    .line 831
    sget-object p0, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;->NONE:Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;

    :cond_16
    return-object p0
.end method

.method public getCandidates()Ljava/util/List;
    .registers 2

    .line 818
    iget-object p0, p0, Lcom/android/server/wifi/WifiCandidates;->mCandidates:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/WifiCandidates$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiCandidates$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 819
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public getGroupedCandidates()Ljava/util/Collection;
    .registers 5

    .line 802
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 803
    iget-object p0, p0, Lcom/android/server/wifi/WifiCandidates;->mCandidates:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_40

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiCandidates$Candidate;

    .line 804
    invoke-interface {v1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getNetworkConfigId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    if-nez v2, :cond_3c

    .line 806
    new-instance v2, Ljava/util/ArrayList;

    const/4 v3, 0x2

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 807
    invoke-interface {v1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getNetworkConfigId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 809
    :cond_3c
    invoke-interface {v2, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_f

    .line 811
    :cond_40
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public getMultiLinkCandidates()Ljava/util/Collection;
    .registers 1

    .line 616
    iget-object p0, p0, Lcom/android/server/wifi/WifiCandidates;->mMultiLinkCandidates:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public keyFromScanDetailAndConfig(Lcom/android/server/wifi/ScanDetail;Landroid/net/wifi/WifiConfiguration;)Lcom/android/server/wifi/WifiCandidates$Key;
    .registers 7

    .line 676
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/WifiCandidates;->validConfigAndScanDetail(Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/ScanDetail;)Z

    move-result p0

    const/4 v0, 0x0

    const-string v1, " WifiConfig: "

    const-string v2, "WifiCandidates"

    if-nez p0, :cond_23

    .line 677
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v3, "validConfigAndScanDetail failed! ScanDetail: "

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 686
    :cond_23
    invoke-virtual {p1}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object p0

    .line 687
    invoke-static {p0}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromScanResult(Landroid/net/wifi/ScanResult;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object p1

    .line 688
    invoke-static {p2}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/android/server/wifi/ScanResultMatchInfo;->matchForNetworkSelection(Lcom/android/server/wifi/ScanResultMatchInfo;)Landroid/net/wifi/SecurityParams;

    move-result-object p1

    if-nez p1, :cond_55

    .line 690
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v3, "matchForNetworkSelection failed! ScanResult: "

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 693
    invoke-static {p0}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromScanResult(Landroid/net/wifi/ScanResult;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 695
    invoke-static {p2}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 690
    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 698
    :cond_55
    iget-object v0, p0, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v0

    .line 699
    new-instance v1, Lcom/android/server/wifi/WifiCandidates$Key;

    invoke-static {p0}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromScanResult(Landroid/net/wifi/ScanResult;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object p0

    iget p2, p2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 700
    invoke-virtual {p1}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result p1

    invoke-direct {v1, p0, v0, p2, p1}, Lcom/android/server/wifi/WifiCandidates$Key;-><init>(Lcom/android/server/wifi/ScanResultMatchInfo;Landroid/net/MacAddress;II)V

    return-object v1
.end method

.method public remove(Lcom/android/server/wifi/WifiCandidates$Candidate;)Z
    .registers 3

    .line 787
    instance-of v0, p1, Lcom/android/server/wifi/WifiCandidates$CandidateImpl;

    if-nez v0, :cond_c

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCandidates;->failure([Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 788
    :cond_c
    iget-object p0, p0, Lcom/android/server/wifi/WifiCandidates;->mCandidates:Ljava/util/Map;

    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getKey()Lcom/android/server/wifi/WifiCandidates$Key;

    move-result-object v0

    invoke-interface {p0, v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public setCurrent(ILjava/lang/String;)V
    .registers 3

    .line 637
    iput p1, p0, Lcom/android/server/wifi/WifiCandidates;->mCurrentNetworkId:I

    const/4 p1, 0x0

    .line 638
    iput-object p1, p0, Lcom/android/server/wifi/WifiCandidates;->mCurrentBssid:Landroid/net/MacAddress;

    if-nez p2, :cond_8

    return-void

    .line 641
    :cond_8
    :try_start_8
    invoke-static {p2}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiCandidates;->mCurrentBssid:Landroid/net/MacAddress;
    :try_end_e
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_e} :catch_f

    return-void

    :catch_f
    move-exception p1

    .line 643
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCandidates;->failWithException(Ljava/lang/RuntimeException;)Z

    return-void
.end method

.method public size()I
    .registers 1

    .line 795
    iget-object p0, p0, Lcom/android/server/wifi/WifiCandidates;->mCandidates:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    return p0
.end method
