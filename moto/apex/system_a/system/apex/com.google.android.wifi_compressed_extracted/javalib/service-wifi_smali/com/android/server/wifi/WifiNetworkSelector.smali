.class public Lcom/android/server/wifi/WifiNetworkSelector;
.super Ljava/lang/Object;
.source "WifiNetworkSelector.java"


# static fields
.field public static final MINIMUM_NETWORK_SELECTION_INTERVAL_MS:I = 0x2710

.field public static final WIFI_POOR_SCORE:I = 0x28


# instance fields
.field private mAssociatedNetworkSelectionOverride:I

.field private final mCandidateScorers:Ljava/util/Map;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mConnectableNetworks:Ljava/util/List;

.field private final mContext:Landroid/content/Context;

.field private final mDevicePolicyManager:Landroid/app/admin/DevicePolicyManager;

.field private mFilteredNetworks:Ljava/util/List;

.field private mIsEnhancedOpenSupported:Z

.field private mIsEnhancedOpenSupportedInitialized:Z

.field private final mKnownMeteredNetworkIds:Landroid/util/ArraySet;

.field private mLastNetworkSelectionTimeStamp:J

.field private mLastSelectionWeightEnabled:Z

.field private final mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

.field private final mNominators:Ljava/util/List;

.field private final mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

.field private final mScoringParams:Lcom/android/server/wifi/ScoringParams;

.field private mScreenOn:Z

.field private mSufficiencyCheckEnabledWhenScreenOff:Z

.field private mSufficiencyCheckEnabledWhenScreenOn:Z

.field private final mThroughputPredictor:Lcom/android/server/wifi/ThroughputPredictor;

.field private mUserConnectChoiceOverrideEnabled:Z

.field private mVerboseLoggingEnabled:Z

.field private final mWifiChannelUtilization:Lcom/android/server/wifi/WifiChannelUtilization;

.field private final mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

.field private final mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;

.field private final mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;


# direct methods
.method public static synthetic $r8$lambda$3a94KR-Vow8Pkvrz0t9sUYD-en4(ILcom/android/server/wifi/WifiCandidates$Candidate;)V
    .registers 2

    .line 1353
    invoke-interface {p1, p0}, Lcom/android/server/wifi/WifiCandidates$Candidate;->setPredictedMultiLinkThroughputMbps(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$7yBALwO9qdG8eQgEeCVSWtFFuFU(Lcom/android/server/wifi/WifiCandidates$Candidate;)I
    .registers 1

    .line 1348
    invoke-interface {p0}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getPredictedThroughputMbps()I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$GAJir-GhnZ6MxbYDrVyslr6FTU4(ILandroid/net/wifi/SecurityParams;)Z
    .registers 2

    .line 1432
    invoke-virtual {p1, p0}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Hd7mls0VEL9m3c_LLd1nQBQZJ0M(Lcom/android/server/wifi/WifiNetworkSelector;Lcom/android/server/wifi/WifiCandidates;Ljava/lang/String;Ljava/util/List;Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator;Lcom/android/server/wifi/ScanDetail;Landroid/net/wifi/WifiConfiguration;)V
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/server/wifi/WifiNetworkSelector;->lambda$getCandidatesFromScan$1(Lcom/android/server/wifi/WifiCandidates;Ljava/lang/String;Ljava/util/List;Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator;Lcom/android/server/wifi/ScanDetail;Landroid/net/wifi/WifiConfiguration;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Makbu6lWJe_CgvlEb-WX3BsxBsM(Landroid/net/wifi/SecurityParams;)Z
    .registers 2

    const/4 v0, 0x4

    .line 1478
    invoke-virtual {p0, v0}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$WjRgJTHpdi_4yjYdnw9inxuQ5eo(Lcom/android/server/wifi/WifiCandidates$Candidate;Lcom/android/server/wifi/WifiCandidates$Candidate;)I
    .registers 2

    .line 1569
    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getScanRssi()I

    move-result p1

    invoke-interface {p0}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getScanRssi()I

    move-result p0

    sub-int/2addr p1, p0

    return p1
.end method

.method public static synthetic $r8$lambda$ciFBGBDvogmU_MYiBMxydQAAbdg(ILcom/android/server/wifi/WifiCandidates$Candidate;)Z
    .registers 2

    .line 1352
    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getPredictedMultiLinkThroughputMbps()I

    move-result p1

    if-ge p1, p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$dUaO167F2PlcgBxoQL_ow5qxKbw(Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;)Ljava/lang/String;
    .registers 1

    .line 483
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->wifiInfo:Landroid/net/wifi/WifiInfo;

    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$uP48fmpPIj9MlXHlwGIrwBPpTLs(Ljava/util/List;Lcom/android/server/wifi/WifiCandidates$Candidate;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiNetworkSelector;->lambda$intersectMlCandidatesWithStrBands$2(Ljava/util/List;Lcom/android/server/wifi/WifiCandidates$Candidate;)Z

    move-result p0

    return p0
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/server/wifi/WifiScoreCard;Lcom/android/server/wifi/ScoringParams;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/Clock;Lcom/android/wifi/x/android/util/LocalLog;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/ThroughputPredictor;Lcom/android/server/wifi/WifiChannelUtilization;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/ScanRequestProxy;Lcom/android/server/wifi/WifiNative;)V
    .registers 17

    .line 1826
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 113
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mVerboseLoggingEnabled:Z

    const-wide/high16 v1, -0x8000000000000000L

    .line 115
    iput-wide v1, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mLastNetworkSelectionTimeStamp:J

    .line 118
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mConnectableNetworks:Ljava/util/List;

    .line 120
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mFilteredNetworks:Ljava/util/List;

    .line 129
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mCandidateScorers:Ljava/util/Map;

    .line 130
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mIsEnhancedOpenSupportedInitialized:Z

    const/4 v1, 0x1

    .line 132
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mSufficiencyCheckEnabledWhenScreenOff:Z

    .line 133
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mSufficiencyCheckEnabledWhenScreenOn:Z

    .line 134
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mUserConnectChoiceOverrideEnabled:Z

    .line 135
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mLastSelectionWeightEnabled:Z

    .line 136
    iput v0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mAssociatedNetworkSelectionOverride:I

    .line 138
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mScreenOn:Z

    .line 218
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mNominators:Ljava/util/List;

    .line 928
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mKnownMeteredNetworkIds:Landroid/util/ArraySet;

    .line 1827
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mContext:Landroid/content/Context;

    .line 1828
    iput-object p2, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    .line 1829
    iput-object p3, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    .line 1830
    iput-object p4, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 1831
    iput-object p5, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mClock:Lcom/android/server/wifi/Clock;

    .line 1832
    iput-object p6, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    .line 1833
    iput-object p7, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 1834
    iput-object p8, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 1835
    iput-object p9, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mThroughputPredictor:Lcom/android/server/wifi/ThroughputPredictor;

    .line 1836
    iput-object p10, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiChannelUtilization:Lcom/android/server/wifi/WifiChannelUtilization;

    .line 1837
    iput-object p11, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 1838
    iput-object p12, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

    move-object/from16 p2, p13

    .line 1839
    iput-object p2, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 1840
    invoke-static {p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->retrieveDevicePolicyManagerFromContext(Landroid/content/Context;)Landroid/app/admin/DevicePolicyManager;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mDevicePolicyManager:Landroid/app/admin/DevicePolicyManager;

    return-void
.end method

.method private aggregateStrMultiLinkThroughput(Ljava/util/List;)V
    .registers 3

    .line 1347
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/WifiNetworkSelector$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiNetworkSelector$$ExternalSyntheticLambda5;-><init>()V

    .line 1348
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object p0

    .line 1349
    invoke-interface {p0}, Ljava/util/stream/IntStream;->sum()I

    move-result p0

    .line 1351
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/server/wifi/WifiNetworkSelector$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/WifiNetworkSelector$$ExternalSyntheticLambda6;-><init>(I)V

    .line 1352
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/server/wifi/WifiNetworkSelector$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/WifiNetworkSelector$$ExternalSyntheticLambda7;-><init>(I)V

    .line 1353
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method private calculateLastSelectionWeight(IZ)D
    .registers 10

    .line 1687
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mLastSelectionWeightEnabled:Z

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_46

    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 1688
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiConfigManager;->getLastSelectedNetwork()I

    move-result v0

    if-eq p1, v0, :cond_f

    goto :goto_46

    .line 1691
    :cond_f
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v3

    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 1692
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiConfigManager;->getLastSelectedTimeStamp()J

    move-result-wide v5

    sub-long/2addr v3, v5

    long-to-double v3, v3

    .line 1695
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    if-eqz p2, :cond_27

    .line 1694
    invoke-virtual {p0}, Lcom/android/server/wifi/ScoringParams;->getLastMeteredSelectionMinutes()I

    move-result p0

    :goto_25
    int-to-long p0, p0

    goto :goto_2c

    .line 1695
    :cond_27
    invoke-virtual {p0}, Lcom/android/server/wifi/ScoringParams;->getLastUnmeteredSelectionMinutes()I

    move-result p0

    goto :goto_25

    .line 1693
    :goto_2c
    sget-object p2, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p2, p0, p1}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide p0

    long-to-double p0, p0

    cmpl-double p2, v3, p0

    if-ltz p2, :cond_38

    return-wide v1

    :cond_38
    div-double/2addr v3, p0

    const-wide/high16 p0, 0x3ff0000000000000L    # 1.0

    sub-double v3, p0, v3

    .line 1698
    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->min(DD)D

    move-result-wide p0

    return-wide p0

    :cond_46
    :goto_46
    return-wide v1
.end method

.method public static experimentIdFromIdentifier(Ljava/lang/String;)I
    .registers 5

    .line 1805
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    int-to-long v0, p0

    const-wide/32 v2, 0x7fffffff

    and-long/2addr v0, v2

    long-to-int p0, v0

    const v0, 0xf4240

    rem-int/2addr p0, v0

    const v0, 0x280de80

    add-int/2addr p0, v0

    return p0
.end method

.method private filterScanResults(Ljava/util/List;Ljava/util/Set;Ljava/util/List;I)Ljava/util/List;
    .registers 33

    move-object/from16 v0, p0

    .line 474
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 475
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    .line 476
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    .line 477
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    .line 478
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    .line 479
    new-instance v6, Ljava/lang/StringBuffer;

    invoke-direct {v6}, Ljava/lang/StringBuffer;-><init>()V

    .line 480
    new-instance v7, Ljava/util/StringJoiner;

    const-string v8, " / "

    invoke-direct {v7, v8}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;)V

    .line 481
    new-instance v9, Ljava/util/StringJoiner;

    invoke-direct {v9, v8}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;)V

    .line 482
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v10

    new-instance v11, Lcom/android/server/wifi/WifiNetworkSelector$$ExternalSyntheticLambda8;

    invoke-direct {v11}, Lcom/android/server/wifi/WifiNetworkSelector$$ExternalSyntheticLambda8;-><init>()V

    .line 483
    invoke-interface {v10, v11}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v10

    .line 484
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/List;

    .line 485
    new-instance v11, Landroid/util/ArraySet;

    invoke-direct {v11}, Landroid/util/ArraySet;-><init>()V

    .line 489
    new-instance v12, Landroid/util/ArraySet;

    invoke-direct {v12}, Landroid/util/ArraySet;-><init>()V

    .line 490
    new-instance v13, Landroid/util/ArraySet;

    invoke-direct {v13}, Landroid/util/ArraySet;-><init>()V

    .line 494
    iget-object v14, v0, Lcom/android/server/wifi/WifiNetworkSelector;->mDevicePolicyManager:Landroid/app/admin/DevicePolicyManager;

    const/16 v16, 0x0

    if-eqz v14, :cond_80

    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v14

    if-eqz v14, :cond_80

    .line 495
    iget-object v14, v0, Lcom/android/server/wifi/WifiNetworkSelector;->mDevicePolicyManager:Landroid/app/admin/DevicePolicyManager;

    .line 496
    invoke-virtual {v14}, Landroid/app/admin/DevicePolicyManager;->getMinimumRequiredWifiSecurityLevel()I

    move-result v14

    .line 497
    iget-object v15, v0, Lcom/android/server/wifi/WifiNetworkSelector;->mDevicePolicyManager:Landroid/app/admin/DevicePolicyManager;

    invoke-virtual {v15}, Landroid/app/admin/DevicePolicyManager;->getWifiSsidPolicy()Landroid/app/admin/WifiSsidPolicy;

    move-result-object v15

    if-eqz v15, :cond_7d

    .line 500
    invoke-virtual {v15}, Landroid/app/admin/WifiSsidPolicy;->getPolicyType()I

    move-result v18

    if-nez v18, :cond_78

    .line 501
    invoke-virtual {v15}, Landroid/app/admin/WifiSsidPolicy;->getSsids()Ljava/util/Set;

    move-result-object v12

    :goto_76
    const/4 v15, 0x1

    goto :goto_83

    .line 503
    :cond_78
    invoke-virtual {v15}, Landroid/app/admin/WifiSsidPolicy;->getSsids()Ljava/util/Set;

    move-result-object v13

    goto :goto_76

    :cond_7d
    move/from16 v15, v16

    goto :goto_83

    :cond_80
    move/from16 v14, v16

    move v15, v14

    .line 508
    :goto_83
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v18

    move/from16 v19, v15

    move/from16 v15, v16

    :goto_8b
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v20

    if-eqz v20, :cond_235

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v20

    move/from16 p1, v15

    move-object/from16 v15, v20

    check-cast v15, Lcom/android/server/wifi/ScanDetail;

    move-object/from16 v20, v9

    .line 509
    invoke-virtual {v15}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v9

    move-object/from16 v21, v7

    .line 511
    iget-object v7, v9, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    move/from16 v22, v7

    .line 517
    iget-object v7, v9, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    if-eqz v22, :cond_c3

    .line 512
    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_b5
    move-object/from16 v23, v2

    move-object/from16 v26, v8

    move-object/from16 v22, v10

    :goto_bb
    move-object/from16 v10, v20

    move-object/from16 v2, v21

    :goto_bf
    const/16 v17, 0x1

    goto/16 :goto_229

    .line 517
    :cond_c3
    invoke-interface {v10, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_d2

    .line 518
    iget-object v7, v9, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-interface {v11, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 519
    invoke-interface {v1, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b5

    .line 523
    :cond_d2
    invoke-static {v9}, Lcom/android/server/wifi/WifiNetworkSelector;->toScanId(Landroid/net/wifi/ScanResult;)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v22, v10

    .line 525
    iget-object v10, v9, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    move-object/from16 v23, v2

    move-object/from16 v2, p2

    invoke-interface {v2, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_f5

    .line 526
    invoke-virtual {v3, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v15, p1, 0x1

    move-object/from16 v9, v20

    move-object/from16 v7, v21

    move-object/from16 v10, v22

    move-object/from16 v2, v23

    goto :goto_8b

    .line 532
    :cond_f5
    invoke-virtual {v0, v9}, Lcom/android/server/wifi/WifiNetworkSelector;->isSignalTooWeak(Landroid/net/wifi/ScanResult;)Z

    move-result v10

    if-eqz v10, :cond_12c

    .line 533
    invoke-virtual {v4, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 534
    invoke-virtual {v9}, Landroid/net/wifi/ScanResult;->is24GHz()Z

    move-result v7

    if-eqz v7, :cond_10a

    .line 535
    const-string v7, "(2.4GHz)"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_121

    .line 536
    :cond_10a
    invoke-virtual {v9}, Landroid/net/wifi/ScanResult;->is5GHz()Z

    move-result v7

    if-eqz v7, :cond_116

    .line 537
    const-string v7, "(5GHz)"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_121

    .line 538
    :cond_116
    invoke-virtual {v9}, Landroid/net/wifi/ScanResult;->is6GHz()Z

    move-result v7

    if-eqz v7, :cond_121

    .line 539
    const-string v7, "(6GHz)"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 541
    :cond_121
    :goto_121
    iget v7, v9, Landroid/net/wifi/ScanResult;->level:I

    invoke-virtual {v4, v7}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_129
    move-object/from16 v26, v8

    goto :goto_bb

    .line 546
    :cond_12c
    invoke-virtual {v15}, Lcom/android/server/wifi/ScanDetail;->getNetworkDetail()Lcom/android/server/wifi/hotspot2/NetworkDetail;

    move-result-object v10

    const/4 v2, -0x1

    move-object/from16 v24, v9

    if-eqz v10, :cond_155

    .line 548
    invoke-virtual {v10}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->getMboAssociationDisallowedReasonCode()I

    move-result v9

    if-eq v9, v2, :cond_155

    .line 550
    iget-object v2, v0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 551
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiMetrics;->incrementNetworkSelectionFilteredBssidCountDueToMboAssocDisallowInd()V

    .line 552
    invoke-virtual {v5, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "("

    invoke-virtual {v5, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 553
    invoke-virtual {v10}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->getMboAssociationDisallowedReasonCode()I

    move-result v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string v2, ") / "

    .line 554
    invoke-virtual {v5, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_129

    :cond_155
    if-eqz v19, :cond_181

    .line 561
    invoke-virtual/range {v24 .. v24}, Landroid/net/wifi/ScanResult;->getWifiSsid()Landroid/net/wifi/WifiSsid;

    move-result-object v9

    .line 563
    invoke-interface {v12}, Ljava/util/Set;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_16e

    invoke-interface {v12, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_16e

    .line 564
    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_129

    .line 568
    :cond_16e
    invoke-interface {v13}, Ljava/util/Set;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_181

    invoke-interface {v13, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_181

    .line 569
    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_129

    :cond_181
    if-eqz v14, :cond_1a9

    .line 577
    invoke-virtual/range {v24 .. v24}, Landroid/net/wifi/ScanResult;->getSecurityTypes()[I

    move-result-object v9

    .line 578
    array-length v10, v9

    move/from16 v2, v16

    :goto_18a
    if-ge v2, v10, :cond_1a2

    aget v26, v9, v2

    move/from16 v27, v2

    .line 579
    invoke-static/range {v26 .. v26}, Landroid/net/wifi/WifiInfo;->convertSecurityTypeToDpmWifiSecurity(I)I

    move-result v2

    move-object/from16 v26, v9

    const/4 v9, -0x1

    if-ne v2, v9, :cond_19a

    goto :goto_19d

    :cond_19a
    if-gt v14, v2, :cond_19d

    goto :goto_1a9

    :cond_19d
    :goto_19d
    add-int/lit8 v2, v27, 0x1

    move-object/from16 v9, v26

    goto :goto_18a

    .line 592
    :cond_1a2
    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_129

    .line 598
    :cond_1a9
    :goto_1a9
    iget-object v2, v0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v2}, Lcom/android/server/wifi/WifiGlobals;->isWpaPersonalDeprecated()Z

    move-result v2

    if-nez v2, :cond_1bf

    iget-object v2, v0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v2}, Lcom/android/server/wifi/WifiGlobals;->isWepDeprecated()Z

    move-result v2

    if-eqz v2, :cond_1ba

    goto :goto_1bf

    :cond_1ba
    move-object/from16 v26, v8

    move-object/from16 v2, v21

    goto :goto_200

    .line 600
    :cond_1bf
    :goto_1bf
    invoke-virtual/range {v24 .. v24}, Landroid/net/wifi/ScanResult;->getSecurityTypes()[I

    move-result-object v2

    .line 601
    array-length v9, v2

    move/from16 v10, v16

    :goto_1c6
    if-ge v10, v9, :cond_1ba

    move-object/from16 v25, v2

    aget v2, v25, v10

    move-object/from16 v26, v8

    .line 602
    iget-object v8, v0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v8}, Lcom/android/server/wifi/WifiGlobals;->isWepDeprecated()Z

    move-result v8

    if-eqz v8, :cond_1dc

    const/4 v8, 0x1

    if-ne v2, v8, :cond_1dc

    :goto_1d9
    move-object/from16 v2, v21

    goto :goto_1ee

    .line 606
    :cond_1dc
    iget-object v8, v0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v8}, Lcom/android/server/wifi/WifiGlobals;->isWpaPersonalDeprecated()Z

    move-result v8

    if-eqz v8, :cond_1f5

    const/4 v8, 0x2

    if-ne v2, v8, :cond_1f5

    .line 607
    invoke-static/range {v24 .. v24}, Landroid/net/wifi/util/ScanResultUtil;->isScanResultForWpaPersonalOnlyNetwork(Landroid/net/wifi/ScanResult;)Z

    move-result v2

    if-eqz v2, :cond_1f5

    goto :goto_1d9

    .line 613
    :goto_1ee
    invoke-virtual {v2, v7}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    move-object/from16 v10, v20

    goto/16 :goto_bf

    :cond_1f5
    move-object/from16 v2, v21

    add-int/lit8 v10, v10, 0x1

    move-object/from16 v21, v2

    move-object/from16 v2, v25

    move-object/from16 v8, v26

    goto :goto_1c6

    :goto_200
    if-eqz p4, :cond_223

    .line 620
    invoke-virtual/range {v24 .. v24}, Landroid/net/wifi/ScanResult;->getSecurityTypes()[I

    move-result-object v8

    .line 622
    array-length v9, v8

    move/from16 v10, v16

    :goto_209
    if-ge v10, v9, :cond_21b

    aget v21, v8, v10

    const/16 v17, 0x1

    shl-int v21, v17, v21

    and-int v21, v21, p4

    if-nez v21, :cond_218

    :goto_215
    move-object/from16 v10, v20

    goto :goto_226

    :cond_218
    add-int/lit8 v10, v10, 0x1

    goto :goto_209

    :cond_21b
    move-object/from16 v10, v20

    const/16 v17, 0x1

    .line 629
    invoke-virtual {v10, v7}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    goto :goto_229

    :cond_223
    const/16 v17, 0x1

    goto :goto_215

    .line 634
    :goto_226
    invoke-interface {v1, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_229
    move/from16 v15, p1

    move-object v7, v2

    move-object v9, v10

    move-object/from16 v10, v22

    move-object/from16 v2, v23

    move-object/from16 v8, v26

    goto/16 :goto_8b

    :cond_235
    move-object/from16 v23, v2

    move-object v2, v7

    move-object v10, v9

    move/from16 p1, v15

    .line 636
    iget-object v7, v0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v7, v15}, Lcom/android/server/wifi/WifiMetrics;->incrementNetworkSelectionFilteredBssidCount(I)V

    .line 643
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_244
    :goto_244
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2a9

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;

    .line 645
    iget-boolean v9, v8, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->connected:Z

    if-eqz v9, :cond_244

    iget-object v9, v8, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->wifiInfo:Landroid/net/wifi/WifiInfo;

    invoke-virtual {v9}, Landroid/net/wifi/WifiInfo;->getScore()I

    move-result v9

    const/16 v12, 0x28

    if-lt v9, v12, :cond_244

    iget-object v9, v8, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->wifiInfo:Landroid/net/wifi/WifiInfo;

    .line 646
    invoke-virtual {v9}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v11, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_244

    .line 647
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNetworkSelector;->isSufficiencyCheckEnabled()Z

    move-result v9

    .line 653
    iget-object v8, v8, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->wifiInfo:Landroid/net/wifi/WifiInfo;

    .line 647
    const-string v12, "Current connected BSSID "

    if-eqz v9, :cond_290

    .line 648
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " is not in the scan results. Skip network selection."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    .line 650
    invoke-interface {v1}, Ljava/util/List;->clear()V

    return-object v1

    .line 653
    :cond_290
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " is not in the scan results. But continue network selection because sufficiency check is disabled."

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v0, v8}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    goto :goto_244

    .line 660
    :cond_2a9
    invoke-virtual/range {v23 .. v23}, Ljava/lang/StringBuffer;->length()I

    move-result v7

    if-eqz v7, :cond_2c2

    .line 661
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Networks filtered out due to invalid SSID: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v8, v23

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v7}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    .line 664
    :cond_2c2
    invoke-virtual {v3}, Ljava/lang/StringBuffer;->length()I

    move-result v7

    if-eqz v7, :cond_2d9

    .line 665
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Networks filtered out due to blocklist: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    .line 668
    :cond_2d9
    invoke-virtual {v4}, Ljava/lang/StringBuffer;->length()I

    move-result v3

    if-eqz v3, :cond_2f0

    .line 669
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v7, "Networks filtered out due to low signal strength: "

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    .line 672
    :cond_2f0
    invoke-virtual {v5}, Ljava/lang/StringBuffer;->length()I

    move-result v3

    if-eqz v3, :cond_307

    .line 673
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Networks filtered out due to mbo association disallowed indication: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    .line 677
    :cond_307
    invoke-virtual {v6}, Ljava/lang/StringBuffer;->length()I

    move-result v3

    if-eqz v3, :cond_31e

    .line 678
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Networks filtered out due to admin restrictions: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    .line 681
    :cond_31e
    invoke-virtual {v2}, Ljava/util/StringJoiner;->length()I

    move-result v3

    if-eqz v3, :cond_335

    .line 682
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Networks filtered out due to deprecated security type: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    .line 686
    :cond_335
    invoke-virtual {v10}, Ljava/util/StringJoiner;->length()I

    move-result v2

    if-eqz v2, :cond_34c

    .line 687
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Networks filtered out due to auto join restriction on the security type: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    :cond_34c
    return-object v1
.end method

.method private findScanDetailForBssid(Ljava/util/List;Ljava/lang/String;)Lcom/android/server/wifi/ScanDetail;
    .registers 4

    .line 696
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/ScanDetail;

    .line 697
    invoke-virtual {p1}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v0

    .line 698
    iget-object v0, v0, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    return-object p1

    :cond_1d
    const/4 p0, 0x0

    return-object p0
.end method

.method private getActiveCandidateScorer()Lcom/android/server/wifi/WifiCandidates$CandidateScorer;
    .registers 6

    .line 1702
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mCandidateScorers:Ljava/util/Map;

    const-string v1, "ThroughputScorer"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiCandidates$CandidateScorer;

    .line 1703
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    invoke-virtual {v1}, Lcom/android/server/wifi/ScoringParams;->getExperimentIdentifier()I

    move-result v1

    const v2, 0x280de80

    if-lt v1, v2, :cond_36

    .line 1705
    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mCandidateScorers:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_36

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/WifiCandidates$CandidateScorer;

    .line 1706
    invoke-interface {v3}, Lcom/android/server/wifi/WifiCandidates$CandidateScorer;->getIdentifier()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/android/server/wifi/WifiNetworkSelector;->experimentIdFromIdentifier(Ljava/lang/String;)I

    move-result v4

    if-ne v4, v1, :cond_1f

    move-object v0, v3

    :cond_36
    if-nez v0, :cond_3f

    .line 1714
    const-string v1, "WifiNetworkSelector"

    const-string v2, "ThroughputScorer is not registered!"

    invoke-static {v1, v2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 1716
    :cond_3f
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    if-nez v0, :cond_45

    const/4 v1, 0x0

    goto :goto_4d

    .line 1718
    :cond_45
    invoke-interface {v0}, Lcom/android/server/wifi/WifiCandidates$CandidateScorer;->getIdentifier()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/wifi/WifiNetworkSelector;->experimentIdFromIdentifier(Ljava/lang/String;)I

    move-result v1

    .line 1716
    :goto_4d
    invoke-virtual {p0, v1}, Lcom/android/server/wifi/WifiMetrics;->setNetworkSelectorExperimentId(I)V

    return-object v0
.end method

.method private getConnectChoiceKey(Ljava/util/List;)Ljava/lang/String;
    .registers 5

    .line 1073
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;

    .line 1074
    iget-object v1, v0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->role:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    sget-object v2, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-eq v1, v2, :cond_17

    goto :goto_4

    .line 1077
    :cond_17
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object v0, v0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->wifiInfo:Landroid/net/wifi/WifiInfo;

    .line 1078
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 1080
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getConnectChoice()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2e
    const/4 p0, 0x0

    return-object p0
.end method

.method private getScanDetailForCandidateKey(Lcom/android/server/wifi/WifiCandidates$Key;)Lcom/android/server/wifi/ScanDetail;
    .registers 7

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 1637
    :cond_4
    iget-object v1, p1, Lcom/android/server/wifi/WifiCandidates$Key;->bssid:Landroid/net/MacAddress;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1638
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mConnectableNetworks:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_10
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_39

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Pair;

    .line 1639
    iget v3, p1, Lcom/android/server/wifi/WifiCandidates$Key;->networkId:I

    iget-object v4, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Landroid/net/wifi/WifiConfiguration;

    iget v4, v4, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-ne v3, v4, :cond_10

    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Lcom/android/server/wifi/ScanDetail;

    .line 1640
    invoke-virtual {v3}, Lcom/android/server/wifi/ScanDetail;->getBSSIDString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10

    .line 1641
    iget-object p0, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/wifi/ScanDetail;

    return-object p0

    :cond_39
    return-object v0
.end method

.method private intersectMlCandidatesWithStrBands(Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .registers 3

    .line 1324
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/wifi/WifiNetworkSelector$$ExternalSyntheticLambda2;

    invoke-direct {p1}, Lcom/android/server/wifi/WifiNetworkSelector$$ExternalSyntheticLambda2;-><init>()V

    .line 1325
    invoke-static {p1}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object p1

    .line 1326
    invoke-interface {p1}, Ljava/util/Comparator;->reversed()Ljava/util/Comparator;

    move-result-object p1

    .line 1325
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->sorted(Ljava/util/Comparator;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/wifi/WifiNetworkSelector$$ExternalSyntheticLambda3;

    invoke-direct {p1, p2}, Lcom/android/server/wifi/WifiNetworkSelector$$ExternalSyntheticLambda3;-><init>(Ljava/util/List;)V

    .line 1327
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 1336
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 1338
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2f

    return-object p0

    :cond_2f
    const/4 p0, 0x0

    return-object p0
.end method

.method private isEnhancedOpenSupported()Z
    .registers 3

    .line 706
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mIsEnhancedOpenSupportedInitialized:Z

    if-eqz v0, :cond_7

    .line 707
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mIsEnhancedOpenSupported:Z

    return p0

    :cond_7
    const/4 v0, 0x1

    .line 710
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mIsEnhancedOpenSupportedInitialized:Z

    .line 711
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 712
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getActiveModeWarden()Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object v0

    .line 714
    invoke-interface {v0}, Lcom/android/server/wifi/ClientMode;->getSupportedFeaturesBitSet()Ljava/util/BitSet;

    move-result-object v0

    const/16 v1, 0x1d

    invoke-virtual {v0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mIsEnhancedOpenSupported:Z

    return v0
.end method

.method private isEverMetered(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiInfo;Lcom/android/server/wifi/ScanDetail;)Z
    .registers 7

    if-eqz p2, :cond_b

    .line 895
    invoke-virtual {p2}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v0

    iget v1, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-eq v0, v1, :cond_b

    const/4 p2, 0x0

    .line 896
    :cond_b
    invoke-static {p1, p2}, Landroid/net/wifi/WifiConfiguration;->isMetered(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiInfo;)Z

    move-result p2

    .line 897
    invoke-virtual {p3}, Lcom/android/server/wifi/ScanDetail;->getNetworkDetail()Lcom/android/server/wifi/hotspot2/NetworkDetail;

    move-result-object p3

    const/4 v0, 0x1

    if-eqz p3, :cond_1f

    .line 899
    invoke-virtual {p3}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->getAnt()Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    move-result-object p3

    sget-object v1, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->ChargeablePublic:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    if-ne p3, v1, :cond_1f

    move p2, v0

    .line 903
    :cond_1f
    iget-object p3, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p3, p1, p2}, Lcom/android/server/wifi/WifiMetrics;->addMeteredStat(Landroid/net/wifi/WifiConfiguration;Z)V

    .line 904
    iget p3, p1, Landroid/net/wifi/WifiConfiguration;->meteredOverride:I

    .line 910
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mKnownMeteredNetworkIds:Landroid/util/ArraySet;

    .line 904
    const-string v2, "KnownMeteredNetworkIds = "

    if-eqz p3, :cond_50

    .line 906
    iget p2, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_49

    .line 907
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mKnownMeteredNetworkIds:Landroid/util/ArraySet;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    .line 909
    :cond_49
    iget p0, p1, Landroid/net/wifi/WifiConfiguration;->meteredOverride:I

    if-ne p0, v0, :cond_4e

    return v0

    :cond_4e
    const/4 p0, 0x0

    return p0

    .line 910
    :cond_50
    iget p3, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {v1, p3}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_5d

    return v0

    :cond_5d
    if-eqz p2, :cond_7b

    .line 915
    iget-object p3, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mKnownMeteredNetworkIds:Landroid/util/ArraySet;

    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 916
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mKnownMeteredNetworkIds:Landroid/util/ArraySet;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    :cond_7b
    return p2
.end method

.method public static isFromCarrierOrPrivilegedApp(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 4

    .line 1785
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_b

    iget v0, p0, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    const/4 v2, -0x1

    if-eq v0, v2, :cond_b

    return v1

    .line 1790
    :cond_b
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->isEphemeral()Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSpecifier:Z

    if-nez v0, :cond_1a

    iget-boolean p0, p0, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    if-nez p0, :cond_1a

    return v1

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method

.method private isNetworkSelectionNeeded(Ljava/util/List;)Z
    .registers 3

    .line 434
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;

    .line 436
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiNetworkSelector;->isNetworkSelectionNeededForCmm(Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_18
    const/4 p0, 0x0

    return p0
.end method

.method private isUserChoiceRssiCloseToOrGreaterThanExpectedValue(II)Z
    .registers 4

    const/4 v0, 0x1

    if-nez p2, :cond_4

    return v0

    .line 882
    :cond_4
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    invoke-virtual {p0}, Lcom/android/server/wifi/ScoringParams;->getEstimateRssiErrorMargin()I

    move-result p0

    sub-int/2addr p2, p0

    if-lt p1, p2, :cond_e

    return v0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method private isWifi7Enabled(Ljava/util/List;)Z
    .registers 4

    .line 1257
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiCandidates$Candidate;

    .line 1258
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-interface {v0}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getNetworkConfigId()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiConfigManager;->isWifi7Enabled(I)Z

    move-result v0

    if-nez v0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_1e
    const/4 p0, 0x1

    return p0
.end method

.method private synthetic lambda$getCandidatesFromScan$1(Lcom/android/server/wifi/WifiCandidates;Ljava/lang/String;Ljava/util/List;Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator;Lcom/android/server/wifi/ScanDetail;Landroid/net/wifi/WifiConfiguration;)V
    .registers 23

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p5

    move-object/from16 v3, p1

    move-object/from16 v5, p6

    .line 1207
    invoke-virtual {v3, v2, v5}, Lcom/android/server/wifi/WifiCandidates;->keyFromScanDetailAndConfig(Lcom/android/server/wifi/ScanDetail;Landroid/net/wifi/WifiConfiguration;)Lcom/android/server/wifi/WifiCandidates$Key;

    move-result-object v4

    if-eqz v4, :cond_8b

    if-eqz v1, :cond_1d

    .line 1211
    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d

    goto :goto_8b

    .line 1215
    :cond_1d
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_21
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_38

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;

    .line 1216
    iget-object v6, v6, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->wifiInfo:Landroid/net/wifi/WifiInfo;

    invoke-direct {v0, v5, v6, v2}, Lcom/android/server/wifi/WifiNetworkSelector;->isEverMetered(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiInfo;Lcom/android/server/wifi/ScanDetail;)Z

    move-result v6

    if-eqz v6, :cond_21

    const/4 v1, 0x1

    :goto_36
    move v12, v1

    goto :goto_3a

    :cond_38
    const/4 v1, 0x0

    goto :goto_36

    .line 1223
    :goto_3a
    invoke-interface/range {p4 .. p4}, Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator;->getId()I

    move-result v6

    .line 1224
    invoke-virtual {v2}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v1

    iget v7, v1, Landroid/net/wifi/ScanResult;->level:I

    .line 1225
    invoke-virtual {v2}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v1

    iget v8, v1, Landroid/net/wifi/ScanResult;->frequency:I

    .line 1226
    invoke-virtual {v2}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v1

    iget v9, v1, Landroid/net/wifi/ScanResult;->channelWidth:I

    iget v1, v5, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 1227
    invoke-direct {v0, v1, v12}, Lcom/android/server/wifi/WifiNetworkSelector;->calculateLastSelectionWeight(IZ)D

    move-result-wide v10

    .line 1229
    invoke-static {v5}, Lcom/android/server/wifi/WifiNetworkSelector;->isFromCarrierOrPrivilegedApp(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v13

    .line 1230
    invoke-direct {v0, v2}, Lcom/android/server/wifi/WifiNetworkSelector;->predictThroughput(Lcom/android/server/wifi/ScanDetail;)I

    move-result v14

    .line 1231
    invoke-virtual {v2}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/ScanResult;->getApMldMacAddress()Landroid/net/MacAddress;

    move-result-object v15

    .line 1222
    invoke-virtual/range {v3 .. v15}, Lcom/android/server/wifi/WifiCandidates;->add(Lcom/android/server/wifi/WifiCandidates$Key;Landroid/net/wifi/WifiConfiguration;IIIIDZZILandroid/net/MacAddress;)Z

    move-result v1

    if-eqz v1, :cond_8b

    .line 1233
    iget-object v1, v0, Lcom/android/server/wifi/WifiNetworkSelector;->mConnectableNetworks:Ljava/util/List;

    invoke-static/range {p5 .. p6}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1234
    iget-object v1, v0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v3, v5, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v1, v3, v2}, Lcom/android/server/wifi/WifiConfigManager;->updateScanDetailForNetwork(ILcom/android/server/wifi/ScanDetail;)V

    .line 1236
    iget-object v0, v0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget v1, v5, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 1237
    invoke-interface/range {p4 .. p4}, Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator;->getId()I

    move-result v2

    invoke-static {v2}, Lcom/android/server/wifi/WifiNetworkSelector;->toProtoNominatorId(I)I

    move-result v2

    .line 1236
    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiMetrics;->setNominatorForNetwork(II)V

    :cond_8b
    :goto_8b
    return-void
.end method

.method private static synthetic lambda$intersectMlCandidatesWithStrBands$2(Ljava/util/List;Lcom/android/server/wifi/WifiCandidates$Candidate;)Z
    .registers 3

    .line 1328
    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getFrequency()I

    move-result p1

    invoke-static {p1}, Landroid/net/wifi/ScanResult;->toBand(I)I

    move-result p1

    .line 1329
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 1331
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    invoke-interface {p0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    const/4 p0, 0x1

    return p0

    :cond_1f
    const/4 p0, 0x0

    return p0
.end method

.method private localLog(Ljava/lang/String;)V
    .registers 3

    .line 223
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    invoke-virtual {v0, p1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    .line 224
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_f

    const-string p0, "WifiNetworkSelector"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_f
    return-void
.end method

.method private overrideCandidateWithUserConnectChoice(Landroid/net/wifi/WifiConfiguration;)Landroid/net/wifi/WifiConfiguration;
    .registers 10

    .line 824
    invoke-static {p1}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiConfiguration;

    .line 826
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidate()Landroid/net/wifi/ScanResult;

    move-result-object v1

    .line 828
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 829
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-object v3, p1

    .line 831
    :goto_1b
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getConnectChoice()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_cd

    .line 832
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getConnectChoice()Ljava/lang/String;

    move-result-object v4

    .line 834
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getConnectChoiceRssi()I

    move-result v0

    const/16 v5, -0x46

    .line 833
    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 835
    iget-object v5, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v5, v4}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v5

    if-eqz v5, :cond_b7

    .line 838
    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7a

    .line 839
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "user connected network is a loop, use candidate:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "WifiNetworkSelector"

    invoke-static {v2, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 841
    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidate()Landroid/net/wifi/ScanResult;

    move-result-object v0

    if-eqz v0, :cond_cd

    .line 842
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 843
    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidate()Landroid/net/wifi/ScanResult;

    move-result-object v2

    iget v2, v2, Landroid/net/wifi/ScanResult;->level:I

    .line 842
    invoke-virtual {v0, v3, v2}, Lcom/android/server/wifi/WifiConfigManager;->setLegacyUserConnectChoice(Landroid/net/wifi/WifiConfiguration;I)Z

    goto :goto_cd

    .line 847
    :cond_7a
    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 849
    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v4

    .line 850
    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration;->isNoInternetAccessExpected()Z

    move-result v6

    if-nez v6, :cond_93

    .line 851
    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration;->hasNoInternetAccess()Z

    move-result v6

    if-eqz v6, :cond_93

    const/4 v6, 0x1

    goto :goto_94

    :cond_93
    const/4 v6, 0x0

    .line 852
    :goto_94
    invoke-virtual {v4}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidate()Landroid/net/wifi/ScanResult;

    move-result-object v7

    if-eqz v7, :cond_b4

    invoke-virtual {v4}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->isNetworkEnabled()Z

    move-result v7

    if-eqz v7, :cond_b4

    if-nez v6, :cond_b4

    .line 855
    invoke-virtual {v4}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidate()Landroid/net/wifi/ScanResult;

    move-result-object v6

    iget v6, v6, Landroid/net/wifi/ScanResult;->level:I

    .line 854
    invoke-direct {p0, v6, v0}, Lcom/android/server/wifi/WifiNetworkSelector;->isUserChoiceRssiCloseToOrGreaterThanExpectedValue(II)Z

    move-result v0

    if-eqz v0, :cond_b4

    .line 856
    invoke-virtual {v4}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidate()Landroid/net/wifi/ScanResult;

    move-result-object v0

    move-object v1, v0

    move-object v3, v5

    :cond_b4
    move-object v0, v5

    goto/16 :goto_1b

    .line 860
    :cond_b7
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Connect choice: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " has no corresponding saved config."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    :cond_cd
    :goto_cd
    if-eq v3, p1, :cond_f7

    .line 866
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "After user selection adjustment, the final candidate is:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 867
    invoke-static {v3}, Lcom/android/server/wifi/WifiNetworkSelector;->toNetworkString(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " : "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v1, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 866
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    .line 869
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget p1, v3, Landroid/net/wifi/WifiConfiguration;->networkId:I

    const/16 v0, 0x8

    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/WifiMetrics;->setNominatorForNetwork(II)V

    :cond_f7
    return-object v3
.end method

.method private predictThroughput(Lcom/android/server/wifi/ScanDetail;)I
    .registers 14

    .line 1723
    invoke-virtual {p1}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v0

    if-eqz v0, :cond_6c

    invoke-virtual {p1}, Lcom/android/server/wifi/ScanDetail;->getNetworkDetail()Lcom/android/server/wifi/hotspot2/NetworkDetail;

    move-result-object v0

    if-nez v0, :cond_d

    goto :goto_6c

    .line 1727
    :cond_d
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiChannelUtilization:Lcom/android/server/wifi/WifiChannelUtilization;

    if-eqz v0, :cond_1d

    .line 1730
    invoke-virtual {p1}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v1

    iget v1, v1, Landroid/net/wifi/ScanResult;->frequency:I

    .line 1729
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiChannelUtilization;->getUtilizationRatio(I)I

    move-result v0

    :goto_1b
    move v9, v0

    goto :goto_1f

    :cond_1d
    const/4 v0, -0x1

    goto :goto_1b

    .line 1732
    :goto_1f
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 1733
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getActiveModeWarden()Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object v0

    .line 1734
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mThroughputPredictor:Lcom/android/server/wifi/ThroughputPredictor;

    .line 1735
    invoke-interface {v0}, Lcom/android/server/wifi/ClientMode;->getDeviceWiphyCapabilities()Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;

    move-result-object v2

    .line 1736
    invoke-virtual {p1}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/ScanResult;->getWifiStandard()I

    move-result v3

    .line 1737
    invoke-virtual {p1}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v0

    iget v4, v0, Landroid/net/wifi/ScanResult;->channelWidth:I

    .line 1738
    invoke-virtual {p1}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v0

    iget v5, v0, Landroid/net/wifi/ScanResult;->level:I

    .line 1739
    invoke-virtual {p1}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v0

    iget v6, v0, Landroid/net/wifi/ScanResult;->frequency:I

    .line 1740
    invoke-virtual {p1}, Lcom/android/server/wifi/ScanDetail;->getNetworkDetail()Lcom/android/server/wifi/hotspot2/NetworkDetail;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->getMaxNumberSpatialStreams()I

    move-result v7

    .line 1741
    invoke-virtual {p1}, Lcom/android/server/wifi/ScanDetail;->getNetworkDetail()Lcom/android/server/wifi/hotspot2/NetworkDetail;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->getChannelUtilization()I

    move-result v8

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 1743
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiGlobals;->isBluetoothConnected()Z

    move-result v10

    .line 1744
    invoke-virtual {p1}, Lcom/android/server/wifi/ScanDetail;->getNetworkDetail()Lcom/android/server/wifi/hotspot2/NetworkDetail;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->getDisabledSubchannelBitmap()[B

    move-result-object v11

    .line 1734
    invoke-virtual/range {v1 .. v11}, Lcom/android/server/wifi/ThroughputPredictor;->predictThroughput(Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;IIIIIIIZ[B)I

    move-result p0

    return p0

    :cond_6c
    :goto_6c
    const/4 p0, 0x0

    return p0
.end method

.method private removeAutoUpgradeSecurityParamsIfNecessary(Landroid/net/wifi/WifiConfiguration;Ljava/util/List;IIZZZ)V
    .registers 10

    .line 1410
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "removeAutoUpgradeSecurityParamsIfNecessary: SSID: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " baseSecurityType: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " upgradableSecurityType: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " isLegacyNetworkInRange: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " isUpgradableTypeOnlyInRange: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " isAutoUpgradeEnabled: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    if-eqz p7, :cond_50

    if-nez p5, :cond_40

    goto :goto_5d

    .line 1421
    :cond_40
    invoke-virtual {p1, p3}, Landroid/net/wifi/WifiConfiguration;->getSecurityParams(I)Landroid/net/wifi/SecurityParams;

    move-result-object p3

    if-eqz p3, :cond_5d

    .line 1422
    invoke-virtual {p3}, Landroid/net/wifi/SecurityParams;->isEnabled()Z

    move-result p3

    if-nez p3, :cond_4d

    goto :goto_5d

    :cond_4d
    if-eqz p6, :cond_50

    goto :goto_5d

    .line 1428
    :cond_50
    invoke-virtual {p1, p4}, Landroid/net/wifi/WifiConfiguration;->getSecurityParams(I)Landroid/net/wifi/SecurityParams;

    move-result-object p1

    if-nez p1, :cond_57

    goto :goto_5d

    .line 1430
    :cond_57
    invoke-virtual {p1}, Landroid/net/wifi/SecurityParams;->isAddedByAutoUpgrade()Z

    move-result p1

    if-nez p1, :cond_5e

    :cond_5d
    :goto_5d
    return-void

    .line 1431
    :cond_5e
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Remove upgradable security type "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " for the network."

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    .line 1432
    new-instance p0, Lcom/android/server/wifi/WifiNetworkSelector$$ExternalSyntheticLambda9;

    invoke-direct {p0, p4}, Lcom/android/server/wifi/WifiNetworkSelector$$ExternalSyntheticLambda9;-><init>(I)V

    invoke-interface {p2, p0}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    return-void
.end method

.method private removeSecurityParamsIfNecessary(Landroid/net/wifi/WifiConfiguration;Ljava/util/List;)V
    .registers 11

    .line 1440
    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v2}, Lcom/android/server/wifi/WifiGlobals;->isWpa3SaeUpgradeOffloadEnabled()Z

    move-result v2

    if-nez v2, :cond_26

    .line 1441
    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

    iget-object v3, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 1445
    invoke-virtual {v2, v3}, Lcom/android/server/wifi/ScanRequestProxy;->isWpa2PersonalOnlyNetworkInRange(Ljava/lang/String;)Z

    move-result v5

    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

    iget-object v3, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 1446
    invoke-virtual {v2, v3}, Lcom/android/server/wifi/ScanRequestProxy;->isWpa3PersonalOnlyNetworkInRange(Ljava/lang/String;)Z

    move-result v6

    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 1447
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiGlobals;->isWpa3SaeUpgradeEnabled()Z

    move-result v7

    const/4 v3, 0x2

    const/4 v4, 0x4

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    .line 1441
    invoke-direct/range {v0 .. v7}, Lcom/android/server/wifi/WifiNetworkSelector;->removeAutoUpgradeSecurityParamsIfNecessary(Landroid/net/wifi/WifiConfiguration;Ljava/util/List;IIZZZ)V

    .line 1449
    :cond_26
    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

    iget-object v3, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 1453
    invoke-virtual {v2, v3}, Lcom/android/server/wifi/ScanRequestProxy;->isOpenOnlyNetworkInRange(Ljava/lang/String;)Z

    move-result v5

    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

    iget-object v3, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 1454
    invoke-virtual {v2, v3}, Lcom/android/server/wifi/ScanRequestProxy;->isOweOnlyNetworkInRange(Ljava/lang/String;)Z

    move-result v6

    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 1455
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiGlobals;->isOweUpgradeEnabled()Z

    move-result v7

    const/4 v3, 0x0

    const/4 v4, 0x6

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    .line 1449
    invoke-direct/range {v0 .. v7}, Lcom/android/server/wifi/WifiNetworkSelector;->removeAutoUpgradeSecurityParamsIfNecessary(Landroid/net/wifi/WifiConfiguration;Ljava/util/List;IIZZZ)V

    .line 1456
    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

    iget-object v3, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 1460
    invoke-virtual {v2, v3}, Lcom/android/server/wifi/ScanRequestProxy;->isWpa2EnterpriseOnlyNetworkInRange(Ljava/lang/String;)Z

    move-result v5

    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

    iget-object v3, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 1461
    invoke-virtual {v2, v3}, Lcom/android/server/wifi/ScanRequestProxy;->isWpa3EnterpriseOnlyNetworkInRange(Ljava/lang/String;)Z

    move-result v6

    const/4 v7, 0x1

    const/4 v3, 0x3

    const/16 v4, 0x9

    move-object v2, p2

    .line 1456
    invoke-direct/range {v0 .. v7}, Lcom/android/server/wifi/WifiNetworkSelector;->removeAutoUpgradeSecurityParamsIfNecessary(Landroid/net/wifi/WifiConfiguration;Ljava/util/List;IIZZZ)V

    .line 1468
    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v1, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 1469
    invoke-virtual {v2, v1}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetworkWithPassword(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    const/4 v2, 0x2

    .line 1470
    invoke-virtual {v1, v2}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v2

    if-eqz v2, :cond_b2

    const/4 v2, 0x4

    .line 1471
    invoke-virtual {v1, v2}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v2

    if-eqz v2, :cond_b2

    iget-object v2, v1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    if-eqz v2, :cond_b2

    const-string v3, "\""

    .line 1473
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_b2

    iget-object v2, v1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    .line 1474
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x40

    if-ne v2, v3, :cond_b2

    iget-object v2, v1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    const-string v3, "[0-9A-Fa-f]{64}"

    .line 1475
    invoke-virtual {v2, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_b2

    .line 1476
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Remove SAE type for "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " with 64-octet Hex PSK."

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    .line 1477
    new-instance v0, Lcom/android/server/wifi/WifiNetworkSelector$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiNetworkSelector$$ExternalSyntheticLambda4;-><init>()V

    .line 1478
    invoke-interface {p2, v0}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    :cond_b2
    return-void
.end method

.method public static toNetworkString(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 460
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static toProtoNominatorId(I)I
    .registers 5

    if-eqz p0, :cond_2f

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2d

    const/4 v0, 0x4

    if-eq p0, v0, :cond_2b

    const/4 v0, 0x5

    const/4 v1, 0x0

    .line 1670
    const-string v2, "WifiNetworkSelector"

    if-eq p0, v0, :cond_20

    .line 1681
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "UnrecognizedNominatorId"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1678
    :cond_20
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    const-string v0, "Unexpected NOMINATOR_ID_CURRENT"

    invoke-static {v2, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1

    :cond_2b
    const/4 p0, 0x6

    return p0

    :cond_2d
    const/4 p0, 0x3

    return p0

    :cond_2f
    const/4 p0, 0x2

    return p0
.end method

.method public static toScanId(Landroid/net/wifi/ScanResult;)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_5

    .line 448
    const-string p0, "NULL"

    return-object p0

    .line 449
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private updateChosenPasspointNetwork(Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;)V
    .registers 5

    .line 1648
    iget-object v0, p1, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;->candidateKey:Lcom/android/server/wifi/WifiCandidates$Key;

    if-nez v0, :cond_5

    goto :goto_28

    .line 1651
    :cond_5
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v0, v0, Lcom/android/server/wifi/WifiCandidates$Key;->networkId:I

    .line 1652
    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-nez v0, :cond_10

    goto :goto_28

    .line 1656
    :cond_10
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v1

    if-eqz v1, :cond_28

    .line 1657
    iget-object p1, p1, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;->candidateKey:Lcom/android/server/wifi/WifiCandidates$Key;

    iget-object p1, p1, Lcom/android/server/wifi/WifiCandidates$Key;->matchInfo:Lcom/android/server/wifi/ScanResultMatchInfo;

    iget-object p1, p1, Lcom/android/server/wifi/ScanResultMatchInfo;->networkSsid:Ljava/lang/String;

    iput-object p1, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 1658
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget p1, v0, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    iget-object v1, v0, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {p0, v0, p1, v1, v2}, Lcom/android/server/wifi/WifiConfigManager;->addOrUpdateNetwork(Landroid/net/wifi/WifiConfiguration;ILjava/lang/String;Z)Lcom/android/server/wifi/NetworkUpdateResult;

    :cond_28
    :goto_28
    return-void
.end method

.method private updateConfiguredNetworks()V
    .registers 7

    .line 772
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetworks()Ljava/util/List;

    move-result-object v0

    .line 773
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_12

    .line 774
    const-string v0, "No configured networks."

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    return-void

    .line 778
    :cond_12
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    .line 779
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1b
    :goto_1b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiConfiguration;

    .line 782
    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v4, v2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v3, v4}, Lcom/android/server/wifi/WifiConfigManager;->tryEnableNetwork(I)Z

    .line 784
    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v4, v2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v3, v4}, Lcom/android/server/wifi/WifiConfigManager;->clearNetworkCandidateScanResult(I)Z

    .line 787
    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v3

    .line 788
    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->isNetworkEnabled()Z

    move-result v4

    if-nez v4, :cond_1b

    .line 789
    const-string v4, "  "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-static {v2}, Lcom/android/server/wifi/WifiNetworkSelector;->toNetworkString(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 v2, 0x1

    :goto_51
    const/16 v4, 0x10

    if-ge v2, v4, :cond_77

    .line 795
    invoke-virtual {v3, v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getDisableReasonCounter(I)I

    move-result v4

    if-lez v4, :cond_74

    .line 800
    const-string v5, "reason="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 802
    invoke-static {v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkSelectionDisableReasonString(I)Ljava/lang/String;

    move-result-object v5

    .line 801
    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v5, ", count="

    .line 803
    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string v4, "; "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_74
    add-int/lit8 v2, v2, 0x1

    goto :goto_51

    .line 806
    :cond_77
    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1b

    .line 810
    :cond_7d
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    if-lez v0, :cond_8f

    .line 811
    const-string v0, "Disabled configured networks:"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    .line 812
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    :cond_8f
    return-void
.end method

.method private updateMultiLinkCandidatesThroughput(Lcom/android/server/wifi/WifiCandidates;)V
    .registers 8

    .line 1288
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 1289
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getActiveModeWarden()Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object v0

    if-nez v0, :cond_d

    goto :goto_68

    .line 1291
    :cond_d
    invoke-interface {v0}, Lcom/android/server/wifi/ActiveModeManager;->getInterfaceName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_14

    goto :goto_68

    .line 1295
    :cond_14
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiNative;->getMaxMloStrLinkCount(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    if-gt v1, v2, :cond_1e

    goto :goto_68

    .line 1298
    :cond_1e
    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/WifiNative;->getSupportedBandCombinations(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    if-nez v0, :cond_27

    goto :goto_68

    .line 1303
    :cond_27
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiCandidates;->getMultiLinkCandidates()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2f
    :goto_2f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_68

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 1304
    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiNetworkSelector;->isWifi7Enabled(Ljava/util/List;)Z

    move-result v3

    if-nez v3, :cond_42

    goto :goto_2f

    .line 1305
    :cond_42
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_46
    :goto_46
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 1307
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    if-le v5, v1, :cond_59

    goto :goto_2f

    .line 1308
    :cond_59
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1309
    invoke-direct {p0, v2, v5}, Lcom/android/server/wifi/WifiNetworkSelector;->intersectMlCandidatesWithStrBands(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_46

    .line 1312
    invoke-direct {p0, v4}, Lcom/android/server/wifi/WifiNetworkSelector;->aggregateStrMultiLinkThroughput(Ljava/util/List;)V

    goto :goto_46

    :cond_68
    :goto_68
    return-void
.end method

.method private updateNetworkCandidateSecurityParams(Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/ScanDetail;)V
    .registers 5

    if-nez p1, :cond_3

    goto :goto_1a

    :cond_3
    if-nez p2, :cond_6

    goto :goto_1a

    .line 1510
    :cond_6
    invoke-virtual {p2}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object p2

    .line 1512
    invoke-static {p2}, Landroid/net/wifi/util/ScanResultUtil;->generateSecurityParamsListFromScanResult(Landroid/net/wifi/ScanResult;)Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_11

    goto :goto_1a

    .line 1516
    :cond_11
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiNetworkSelector;->removeSecurityParamsIfNecessary(Landroid/net/wifi/WifiConfiguration;Ljava/util/List;)V

    .line 1517
    invoke-static {p1, v0}, Lcom/android/server/wifi/ScanResultMatchInfo;->getBestMatchingSecurityParams(Landroid/net/wifi/WifiConfiguration;Ljava/util/List;)Landroid/net/wifi/SecurityParams;

    move-result-object v0

    if-nez v0, :cond_1b

    :goto_1a
    return-void

    .line 1521
    :cond_1b
    invoke-direct {p0, p2, v0}, Lcom/android/server/wifi/WifiNetworkSelector;->updateSecurityParamsForTransitionModeIfNecessary(Landroid/net/wifi/ScanResult;Landroid/net/wifi/SecurityParams;)V

    .line 1522
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    const/4 v1, 0x0

    invoke-virtual {p0, p1, p2, v1, v0}, Lcom/android/server/wifi/WifiConfigManager;->setNetworkCandidateScanResult(ILandroid/net/wifi/ScanResult;ILandroid/net/wifi/SecurityParams;)Z

    return-void
.end method

.method private updateScanDetailCache(Ljava/util/List;)V
    .registers 4

    .line 1664
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ScanDetail;

    .line 1665
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiConfigManager;->updateScanDetailCacheFromScanDetailForSavedNetwork(Lcom/android/server/wifi/ScanDetail;)V

    goto :goto_4

    :cond_16
    return-void
.end method

.method private updateSecurityParamsForTransitionModeIfNecessary(Landroid/net/wifi/ScanResult;Landroid/net/wifi/SecurityParams;)V
    .registers 4

    const/4 p0, 0x4

    .line 1488
    invoke-virtual {p2, p0}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result p0

    const/4 v0, 0x0

    if-eqz p0, :cond_18

    .line 1489
    invoke-virtual {p2}, Landroid/net/wifi/SecurityParams;->isAddedByAutoUpgrade()Z

    move-result p0

    if-eqz p0, :cond_18

    .line 1490
    invoke-static {p1}, Landroid/net/wifi/util/ScanResultUtil;->isScanResultForPskSaeTransitionNetwork(Landroid/net/wifi/ScanResult;)Z

    move-result p0

    if-eqz p0, :cond_18

    .line 1491
    invoke-virtual {p2, v0}, Landroid/net/wifi/SecurityParams;->setRequirePmf(Z)V

    return-void

    :cond_18
    const/16 p0, 0x9

    .line 1492
    invoke-virtual {p2, p0}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result p0

    if-eqz p0, :cond_2f

    .line 1493
    invoke-virtual {p2}, Landroid/net/wifi/SecurityParams;->isAddedByAutoUpgrade()Z

    move-result p0

    if-eqz p0, :cond_2f

    .line 1494
    invoke-static {p1}, Landroid/net/wifi/util/ScanResultUtil;->isScanResultForWpa3EnterpriseTransitionNetwork(Landroid/net/wifi/ScanResult;)Z

    move-result p0

    if-eqz p0, :cond_2f

    .line 1495
    invoke-virtual {p2, v0}, Landroid/net/wifi/SecurityParams;->setRequirePmf(Z)V

    :cond_2f
    return-void
.end method


# virtual methods
.method public enableVerboseLogging(Z)V
    .registers 2

    .line 231
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public getCandidatesForUserSelection(Landroid/net/wifi/WifiConfiguration;Ljava/util/List;)Ljava/util/List;
    .registers 19

    move-object/from16 v0, p0

    move-object/from16 v3, p1

    .line 1365
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_17

    .line 1366
    iget-boolean v1, v0, Lcom/android/server/wifi/WifiNetworkSelector;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_17

    .line 1367
    const-string v0, "WifiNetworkSelector"

    const-string v1, "No scan result for the user selected network."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return-object v0

    .line 1372
    :cond_17
    iget-object v1, v0, Lcom/android/server/wifi/WifiNetworkSelector;->mConnectableNetworks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 1373
    new-instance v1, Lcom/android/server/wifi/WifiCandidates;

    iget-object v2, v0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    iget-object v4, v0, Lcom/android/server/wifi/WifiNetworkSelector;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2, v4}, Lcom/android/server/wifi/WifiCandidates;-><init>(Lcom/android/server/wifi/WifiScoreCard;Landroid/content/Context;)V

    .line 1374
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_29
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7b

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v15, v2

    check-cast v15, Lcom/android/server/wifi/ScanDetail;

    .line 1375
    invoke-virtual {v1, v15, v3}, Lcom/android/server/wifi/WifiCandidates;->keyFromScanDetailAndConfig(Lcom/android/server/wifi/ScanDetail;Landroid/net/wifi/WifiConfiguration;)Lcom/android/server/wifi/WifiCandidates$Key;

    move-result-object v2

    if-nez v2, :cond_3d

    goto :goto_29

    .line 1381
    :cond_3d
    invoke-virtual {v15}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v4

    iget v5, v4, Landroid/net/wifi/ScanResult;->level:I

    .line 1382
    invoke-virtual {v15}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v4

    iget v6, v4, Landroid/net/wifi/ScanResult;->frequency:I

    .line 1383
    invoke-virtual {v15}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v4

    iget v7, v4, Landroid/net/wifi/ScanResult;->channelWidth:I

    .line 1386
    invoke-static {v3}, Lcom/android/server/wifi/WifiNetworkSelector;->isFromCarrierOrPrivilegedApp(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v11

    .line 1387
    invoke-direct {v0, v15}, Lcom/android/server/wifi/WifiNetworkSelector;->predictThroughput(Lcom/android/server/wifi/ScanDetail;)I

    move-result v12

    invoke-virtual {v15}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/wifi/ScanResult;->getApMldMacAddress()Landroid/net/MacAddress;

    move-result-object v13

    const/4 v4, 0x5

    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    .line 1379
    invoke-virtual/range {v1 .. v13}, Lcom/android/server/wifi/WifiCandidates;->add(Lcom/android/server/wifi/WifiCandidates$Key;Landroid/net/wifi/WifiConfiguration;IIIIDZZILandroid/net/MacAddress;)Z

    move-result v2

    if-nez v2, :cond_6a

    goto :goto_29

    .line 1390
    :cond_6a
    iget-object v2, v0, Lcom/android/server/wifi/WifiNetworkSelector;->mConnectableNetworks:Ljava/util/List;

    invoke-static {v15, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1391
    iget-object v2, v0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v4, v3, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v2, v4, v15}, Lcom/android/server/wifi/WifiConfigManager;->updateScanDetailForNetwork(ILcom/android/server/wifi/ScanDetail;)V

    goto :goto_29

    .line 1394
    :cond_7b
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiCandidates;->getCandidates()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getCandidatesFromScan(Ljava/util/List;Ljava/util/Set;Ljava/util/List;ZZZLjava/util/Set;ZI)Ljava/util/List;
    .registers 29

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v4, p3

    .line 1107
    iget-object v2, v1, Lcom/android/server/wifi/WifiNetworkSelector;->mFilteredNetworks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 1108
    iget-object v2, v1, Lcom/android/server/wifi/WifiNetworkSelector;->mConnectableNetworks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 1109
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_1d

    .line 1110
    const-string v0, "Empty connectivity scan result"

    invoke-direct {v1, v0}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    return-object v3

    .line 1115
    :cond_1d
    invoke-direct/range {p0 .. p1}, Lcom/android/server/wifi/WifiNetworkSelector;->updateScanDetailCache(Ljava/util/List;)V

    .line 1118
    iget-object v2, v1, Lcom/android/server/wifi/WifiNetworkSelector;->mNominators:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_26
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_36

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator;

    .line 1119
    invoke-interface {v5, v0}, Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator;->update(Ljava/util/List;)V

    goto :goto_26

    :cond_36
    move-object/from16 v5, p2

    move/from16 v6, p9

    .line 1123
    invoke-direct {v1, v0, v5, v4, v6}, Lcom/android/server/wifi/WifiNetworkSelector;->filterScanResults(Ljava/util/List;Ljava/util/Set;Ljava/util/List;I)Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/android/server/wifi/WifiNetworkSelector;->mFilteredNetworks:Ljava/util/List;

    .line 1125
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_47

    return-object v3

    .line 1130
    :cond_47
    iget-object v0, v1, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getPasspointNetworkNominateHelper()Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;

    move-result-object v0

    iget-object v2, v1, Lcom/android/server/wifi/WifiNetworkSelector;->mFilteredNetworks:Ljava/util/List;

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->updatePasspointConfig(Ljava/util/List;)V

    if-nez p8, :cond_73

    .line 1133
    invoke-direct {v1, v4}, Lcom/android/server/wifi/WifiNetworkSelector;->isNetworkSelectionNeeded(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_5b

    goto :goto_73

    .line 1136
    :cond_5b
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiNetworkSelector;->isAssociatedNetworkSelectionEnabled()Z

    move-result v0

    if-nez v0, :cond_62

    return-object v3

    .line 1141
    :cond_62
    invoke-direct {v1, v4}, Lcom/android/server/wifi/WifiNetworkSelector;->getConnectChoiceKey(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_69

    return-object v3

    .line 1146
    :cond_69
    const-string v2, "Current network is sufficient. Continue network selection only considering current network and user connect choice: "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    goto :goto_74

    :cond_73
    :goto_73
    move-object v0, v3

    .line 1153
    :goto_74
    new-instance v2, Lcom/android/server/wifi/WifiCandidates;

    iget-object v5, v1, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    iget-object v6, v1, Lcom/android/server/wifi/WifiNetworkSelector;->mContext:Landroid/content/Context;

    invoke-direct {v2, v5, v6}, Lcom/android/server/wifi/WifiCandidates;-><init>(Lcom/android/server/wifi/WifiScoreCard;Landroid/content/Context;)V

    .line 1154
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :cond_81
    :goto_81
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_118

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;

    .line 1157
    iget-object v6, v5, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->wifiInfo:Landroid/net/wifi/WifiInfo;

    invoke-virtual {v6}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v6

    .line 1158
    iget-object v7, v1, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object v8, v5, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->wifiInfo:Landroid/net/wifi/WifiInfo;

    .line 1159
    invoke-virtual {v8}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v8

    invoke-virtual {v7, v8}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v7

    if-eqz v7, :cond_81

    if-eqz v6, :cond_81

    .line 1161
    iget v8, v7, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v2, v8, v6}, Lcom/android/server/wifi/WifiCandidates;->setCurrent(ILjava/lang/String;)V

    .line 1166
    invoke-static {v6}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v8

    .line 1167
    invoke-virtual {v7}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v9

    .line 1168
    invoke-virtual {v9}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getLastUsedSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v9

    if-nez v9, :cond_bc

    .line 1170
    const-string v5, "No known candidate security params for current network."

    invoke-direct {v1, v5}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    goto :goto_81

    .line 1173
    :cond_bc
    new-instance v10, Lcom/android/server/wifi/WifiCandidates$Key;

    .line 1174
    invoke-static {v7}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object v11

    iget v12, v7, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 1176
    invoke-virtual {v9}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result v9

    invoke-direct {v10, v11, v8, v12, v9}, Lcom/android/server/wifi/WifiCandidates$Key;-><init>(Lcom/android/server/wifi/ScanResultMatchInfo;Landroid/net/MacAddress;II)V

    .line 1177
    iget-object v8, v1, Lcom/android/server/wifi/WifiNetworkSelector;->mFilteredNetworks:Ljava/util/List;

    invoke-direct {v1, v8, v6}, Lcom/android/server/wifi/WifiNetworkSelector;->findScanDetailForBssid(Ljava/util/List;Ljava/lang/String;)Lcom/android/server/wifi/ScanDetail;

    move-result-object v6

    if-nez v6, :cond_d7

    const/4 v8, 0x0

    :goto_d4
    move/from16 v16, v8

    goto :goto_dc

    .line 1179
    :cond_d7
    invoke-direct {v1, v6}, Lcom/android/server/wifi/WifiNetworkSelector;->predictThroughput(Lcom/android/server/wifi/ScanDetail;)I

    move-result v8

    goto :goto_d4

    .line 1180
    :goto_dc
    iget-object v8, v5, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->wifiInfo:Landroid/net/wifi/WifiInfo;

    .line 1182
    invoke-virtual {v8}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v9

    iget-object v8, v5, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->wifiInfo:Landroid/net/wifi/WifiInfo;

    .line 1183
    invoke-virtual {v8}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result v8

    iget v11, v7, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget-object v12, v5, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->wifiInfo:Landroid/net/wifi/WifiInfo;

    .line 1186
    invoke-static {v7, v12}, Landroid/net/wifi/WifiConfiguration;->isMetered(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiInfo;)Z

    move-result v12

    .line 1185
    invoke-direct {v1, v11, v12}, Lcom/android/server/wifi/WifiNetworkSelector;->calculateLastSelectionWeight(IZ)D

    move-result-wide v12

    iget-object v5, v5, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->wifiInfo:Landroid/net/wifi/WifiInfo;

    .line 1187
    invoke-static {v7, v5}, Landroid/net/wifi/WifiConfiguration;->isMetered(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiInfo;)Z

    move-result v14

    .line 1188
    invoke-static {v7}, Lcom/android/server/wifi/WifiNetworkSelector;->isFromCarrierOrPrivilegedApp(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v15

    if-eqz v6, :cond_10d

    .line 1190
    invoke-virtual {v6}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v5

    invoke-virtual {v5}, Landroid/net/wifi/ScanResult;->getApMldMacAddress()Landroid/net/MacAddress;

    move-result-object v5

    move-object/from16 v17, v5

    :goto_10a
    move-object v6, v10

    move v10, v8

    goto :goto_110

    :cond_10d
    move-object/from16 v17, v3

    goto :goto_10a

    :goto_110
    const/4 v8, 0x5

    const/4 v11, 0x0

    move-object v5, v2

    .line 1180
    invoke-virtual/range {v5 .. v17}, Lcom/android/server/wifi/WifiCandidates;->add(Lcom/android/server/wifi/WifiCandidates$Key;Landroid/net/wifi/WifiConfiguration;IIIIDZZILandroid/net/MacAddress;)Z

    goto/16 :goto_81

    .line 1196
    :cond_118
    invoke-direct {v1}, Lcom/android/server/wifi/WifiNetworkSelector;->updateConfiguredNetworks()V

    .line 1198
    iget-object v3, v1, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 1199
    invoke-virtual {v3}, Lcom/android/server/wifi/WifiInjector;->getPasspointNetworkNominateHelper()Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;

    move-result-object v3

    new-instance v5, Ljava/util/ArrayList;

    iget-object v6, v1, Lcom/android/server/wifi/WifiNetworkSelector;->mFilteredNetworks:Ljava/util/List;

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1200
    invoke-virtual {v3, v5}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->getPasspointNetworkCandidates(Ljava/util/List;)Ljava/util/List;

    move-result-object v9

    .line 1201
    iget-object v3, v1, Lcom/android/server/wifi/WifiNetworkSelector;->mNominators:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_132
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_177

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator;

    .line 1202
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "About to run "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v7}, Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " :"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    .line 1203
    new-instance v8, Ljava/util/ArrayList;

    iget-object v3, v1, Lcom/android/server/wifi/WifiNetworkSelector;->mFilteredNetworks:Ljava/util/List;

    invoke-direct {v8, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v14, Lcom/android/server/wifi/WifiNetworkSelector$$ExternalSyntheticLambda1;

    move-object v3, v0

    move-object v5, v7

    move-object v0, v14

    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/WifiNetworkSelector$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/WifiNetworkSelector;Lcom/android/server/wifi/WifiCandidates;Ljava/lang/String;Ljava/util/List;Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator;)V

    move/from16 v10, p4

    move/from16 v11, p5

    move/from16 v12, p6

    move-object/from16 v13, p7

    invoke-interface/range {v7 .. v14}, Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator;->nominateNetworks(Ljava/util/List;Ljava/util/List;ZZZLjava/util/Set;Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator$OnConnectableListener;)V

    move-object/from16 v4, p3

    move-object v0, v3

    goto :goto_132

    .line 1242
    :cond_177
    iget-object v0, v1, Lcom/android/server/wifi/WifiNetworkSelector;->mConnectableNetworks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {v2}, Lcom/android/server/wifi/WifiCandidates;->size()I

    move-result v3

    if-eq v0, v3, :cond_1a6

    .line 1243
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Connectable: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v1, Lcom/android/server/wifi/WifiNetworkSelector;->mConnectableNetworks:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " Candidates: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1244
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiCandidates;->size()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1243
    invoke-direct {v1, v0}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    .line 1248
    :cond_1a6
    invoke-direct {v1, v2}, Lcom/android/server/wifi/WifiNetworkSelector;->updateMultiLinkCandidatesThroughput(Lcom/android/server/wifi/WifiCandidates;)V

    .line 1250
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiCandidates;->getCandidates()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getConnectableScanDetails()Ljava/util/List;
    .registers 1

    .line 759
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mConnectableNetworks:Ljava/util/List;

    return-object p0
.end method

.method public getFilteredScanDetailsForOpenUnsavedNetworks()Ljava/util/List;
    .registers 7

    .line 727
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 728
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkSelector;->isEnhancedOpenSupported()Z

    move-result v1

    .line 729
    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mFilteredNetworks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/ScanDetail;

    .line 730
    invoke-virtual {v3}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v4

    .line 732
    invoke-static {v4}, Landroid/net/wifi/util/ScanResultUtil;->isScanResultForOpenNetwork(Landroid/net/wifi/ScanResult;)Z

    move-result v5

    if-nez v5, :cond_26

    goto :goto_f

    .line 737
    :cond_26
    invoke-static {v4}, Landroid/net/wifi/util/ScanResultUtil;->isScanResultForOweNetwork(Landroid/net/wifi/ScanResult;)Z

    move-result v4

    if-eqz v4, :cond_2f

    if-nez v1, :cond_2f

    goto :goto_f

    .line 743
    :cond_2f
    iget-object v4, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v4, v3}, Lcom/android/server/wifi/WifiConfigManager;->getSavedNetworkForScanDetailAndCache(Lcom/android/server/wifi/ScanDetail;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v4

    if-eqz v4, :cond_38

    goto :goto_f

    .line 747
    :cond_38
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_f

    :cond_3c
    return-object v0
.end method

.method public hasActiveStream(Landroid/net/wifi/WifiInfo;)Z
    .registers 6

    .line 253
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getSuccessfulTxPacketsPerSecond()D

    move-result-wide v0

    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    .line 254
    invoke-virtual {v2}, Lcom/android/server/wifi/ScoringParams;->getActiveTrafficPacketsPerSecond()I

    move-result v2

    int-to-double v2, v2

    cmpl-double v0, v0, v2

    if-gtz v0, :cond_21

    .line 255
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getSuccessfulRxPacketsPerSecond()D

    move-result-wide v0

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    .line 256
    invoke-virtual {p0}, Lcom/android/server/wifi/ScoringParams;->getActiveTrafficPacketsPerSecond()I

    move-result p0

    int-to-double p0, p0

    cmpl-double p0, v0, p0

    if-lez p0, :cond_1f

    goto :goto_21

    :cond_1f
    const/4 p0, 0x0

    return p0

    :cond_21
    :goto_21
    const/4 p0, 0x1

    return p0
.end method

.method public hasInternetOrExpectNoInternet(Landroid/net/wifi/WifiInfo;)Z
    .registers 3

    .line 263
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 264
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_e

    return p1

    .line 268
    :cond_e
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->hasNoInternetAccess()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->isNoInternetAccessExpected()Z

    move-result p0

    if-eqz p0, :cond_1b

    goto :goto_1c

    :cond_1b
    return p1

    :cond_1c
    :goto_1c
    const/4 p0, 0x1

    return p0
.end method

.method public hasSufficientLinkQuality(Landroid/net/wifi/WifiInfo;)Z
    .registers 4

    .line 241
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v0

    const/16 v1, -0x7f

    if-eq v0, v1, :cond_16

    .line 242
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    .line 243
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ScoringParams;->getSufficientRssi(I)I

    move-result p0

    if-lt v0, p0, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method public isAssociatedNetworkSelectionEnabled()Z
    .registers 2

    .line 379
    iget v0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mAssociatedNetworkSelectionOverride:I

    if-nez v0, :cond_12

    .line 380
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f020082

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    return p0

    :cond_12
    const/4 p0, 0x1

    if-ne v0, p0, :cond_16

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method public isNetworkSelectionNeededForCmm(Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;)Z
    .registers 9

    .line 391
    iget-boolean v0, p1, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->connected:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_8d

    .line 393
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiNetworkSelector;->isAssociatedNetworkSelectionEnabled()Z

    move-result v0

    if-nez v0, :cond_23

    .line 394
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p1, p1, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->ifaceName:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": Switching networks in connected state is not allowed. Skip network selection."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    return v2

    .line 400
    :cond_23
    iget-wide v3, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mLastNetworkSelectionTimeStamp:J

    const-wide/high16 v5, -0x8000000000000000L

    cmp-long v0, v3, v5

    if-eqz v0, :cond_59

    .line 401
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mLastNetworkSelectionTimeStamp:J

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x2710

    cmp-long v0, v3, v5

    if-gez v0, :cond_59

    .line 404
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p1, p1, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->ifaceName:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": Too short since last network selection: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " ms. Skip network selection."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    return v2

    .line 412
    :cond_59
    iget-object v0, p1, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->wifiInfo:Landroid/net/wifi/WifiInfo;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiNetworkSelector;->isNetworkSufficient(Landroid/net/wifi/WifiInfo;)Z

    move-result v0

    .line 418
    iget-object p1, p1, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->ifaceName:Ljava/lang/String;

    if-eqz v0, :cond_78

    .line 413
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": Current connected network already sufficient. Skip network selection."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    return v2

    .line 418
    :cond_78
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": Current connected network is not sufficient."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    return v1

    .line 421
    :cond_8d
    iget-boolean v0, p1, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->disconnected:Z

    if-nez v0, :cond_ad

    iget-boolean v0, p1, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->ipProvisioningTimedOut:Z

    if-eqz v0, :cond_96

    goto :goto_ad

    .line 426
    :cond_96
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p1, p1, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->ifaceName:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": ClientModeImpl is in neither CONNECTED nor DISCONNECTED state. Skip network selection."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    return v2

    :cond_ad
    :goto_ad
    return v1
.end method

.method public isNetworkSufficient(Landroid/net/wifi/WifiInfo;)Z
    .registers 11

    .line 281
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getSupplicantState()Landroid/net/wifi/SupplicantState;

    move-result-object v0

    sget-object v1, Landroid/net/wifi/SupplicantState;->COMPLETED:Landroid/net/wifi/SupplicantState;

    const/4 v2, 0x0

    if-eq v0, v1, :cond_a

    return v2

    .line 285
    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Current connected network: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    .line 287
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 288
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-nez v0, :cond_31

    .line 291
    const-string p1, "Current network was removed"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    return v2

    .line 298
    :cond_31
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiConfigManager;->getLastSelectedNetwork()I

    move-result v1

    iget v3, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    const/4 v4, 0x1

    if-ne v1, v3, :cond_61

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mClock:Lcom/android/server/wifi/Clock;

    .line 299
    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v5

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 300
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiConfigManager;->getLastSelectedTimeStamp()J

    move-result-wide v7

    sub-long/2addr v5, v7

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mContext:Landroid/content/Context;

    .line 301
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f050080

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    int-to-long v7, v1

    cmp-long v1, v5, v7

    if-gtz v1, :cond_61

    .line 303
    const-string p1, "Current network is recently user-selected"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    return v4

    .line 309
    :cond_61
    iget-boolean v1, v0, Landroid/net/wifi/WifiConfiguration;->osu:Z

    if-eqz v1, :cond_6b

    .line 310
    const-string p1, "Current connection is OSU"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    return v4

    .line 315
    :cond_6b
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->isUsable()Z

    move-result v1

    if-nez v1, :cond_77

    .line 316
    const-string p1, "Wifi is unusable according to external scorer."

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    return v2

    .line 322
    :cond_77
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiGlobals;->isUsingExternalScorer()Z

    move-result v1

    if-nez v1, :cond_99

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getScore()I

    move-result v1

    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 323
    invoke-virtual {v3}, Lcom/android/server/wifi/WifiGlobals;->getWifiLowConnectedScoreThresholdToTriggerScanForMbb()I

    move-result v3

    if-ge v1, v3, :cond_99

    .line 324
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    if-nez v1, :cond_92

    return v2

    .line 331
    :cond_92
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->isPrimary()Z

    move-result v1

    if-eqz v1, :cond_99

    return v2

    .line 337
    :cond_99
    iget-boolean v1, v0, Landroid/net/wifi/WifiConfiguration;->oemPaid:Z

    if-nez v1, :cond_106

    iget-boolean v1, v0, Landroid/net/wifi/WifiConfiguration;->oemPrivate:Z

    if-eqz v1, :cond_a2

    goto :goto_106

    .line 343
    :cond_a2
    invoke-static {v0, p1}, Landroid/net/wifi/WifiConfiguration;->isMetered(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiInfo;)Z

    move-result v1

    if-eqz v1, :cond_ae

    .line 344
    const-string p1, "Current network is metered"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    return v2

    .line 349
    :cond_ae
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNetworkSelector;->hasInternetOrExpectNoInternet(Landroid/net/wifi/WifiInfo;)Z

    move-result v1

    if-nez v1, :cond_cd

    .line 350
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Current network has ["

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, v0, Landroid/net/wifi/WifiConfiguration;->numNoInternetAccessReports:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "] no-internet access reports"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    return v2

    .line 355
    :cond_cd
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiNetworkSelector;->isSufficiencyCheckEnabled()Z

    move-result v1

    if-nez v1, :cond_e7

    .line 356
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Current network assumed as insufficient because sufficiency check is disabled. mScreenOn="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mScreenOn:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    return v2

    .line 361
    :cond_e7
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->isIpProvisioningTimedOut()Z

    move-result v0

    if-eqz v0, :cond_f3

    .line 362
    const-string p1, "Current network has no IPv4 provisioning and therefore insufficient"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    return v2

    .line 366
    :cond_f3
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNetworkSelector;->hasSufficientLinkQuality(Landroid/net/wifi/WifiInfo;)Z

    move-result v0

    if-nez v0, :cond_105

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNetworkSelector;->hasActiveStream(Landroid/net/wifi/WifiInfo;)Z

    move-result p1

    if-nez p1, :cond_105

    .line 367
    const-string p1, "Current network link quality is not sufficient and has low ongoing traffic"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    return v2

    :cond_105
    return v4

    .line 338
    :cond_106
    :goto_106
    const-string p1, "Current network is oem paid/private"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    return v2
.end method

.method public isSignalTooWeak(Landroid/net/wifi/ScanResult;)Z
    .registers 3

    .line 467
    iget v0, p1, Landroid/net/wifi/ScanResult;->level:I

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    iget p1, p1, Landroid/net/wifi/ScanResult;->frequency:I

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ScoringParams;->getEntryRssi(I)I

    move-result p0

    if-ge v0, p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public isSufficiencyCheckEnabled()Z
    .registers 2

    .line 1045
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mScreenOn:Z

    if-eqz v0, :cond_7

    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mSufficiencyCheckEnabledWhenScreenOn:Z

    return p0

    .line 1046
    :cond_7
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mSufficiencyCheckEnabledWhenScreenOff:Z

    return p0
.end method

.method public registerCandidateScorer(Lcom/android/server/wifi/WifiCandidates$CandidateScorer;)V
    .registers 3

    .line 1762
    invoke-static {p1}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiCandidates$CandidateScorer;

    invoke-interface {v0}, Lcom/android/server/wifi/WifiCandidates$CandidateScorer;->getIdentifier()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 1764
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mCandidateScorers:Ljava/util/Map;

    invoke-interface {p0, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_11
    return-void
.end method

.method public registerNetworkNominator(Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator;)V
    .registers 2

    .line 1753
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mNominators:Ljava/util/List;

    invoke-static {p1}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public resetOnDisable()V
    .registers 2

    .line 935
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiConfigManager;->clearLastSelectedNetwork()V

    .line 936
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mKnownMeteredNetworkIds:Landroid/util/ArraySet;

    invoke-virtual {p0}, Landroid/util/ArraySet;->clear()V

    return-void
.end method

.method public selectNetwork(Ljava/util/List;)Landroid/net/wifi/WifiConfiguration;
    .registers 3

    const/4 v0, 0x1

    .line 1534
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/WifiNetworkSelector;->selectNetwork(Ljava/util/List;Z)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    return-object p0
.end method

.method public selectNetwork(Ljava/util/List;Z)Landroid/net/wifi/WifiConfiguration;
    .registers 20

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    if-eqz v0, :cond_17b

    .line 1547
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_e

    goto/16 :goto_17b

    .line 1550
    :cond_e
    new-instance v2, Lcom/android/server/wifi/WifiCandidates;

    iget-object v3, v1, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    iget-object v4, v1, Lcom/android/server/wifi/WifiNetworkSelector;->mContext:Landroid/content/Context;

    invoke-direct {v2, v3, v4, v0}, Lcom/android/server/wifi/WifiCandidates;-><init>(Lcom/android/server/wifi/WifiScoreCard;Landroid/content/Context;Ljava/util/List;)V

    .line 1551
    invoke-direct {v1}, Lcom/android/server/wifi/WifiNetworkSelector;->getActiveCandidateScorer()Lcom/android/server/wifi/WifiCandidates$CandidateScorer;

    move-result-object v3

    .line 1555
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiCandidates;->getGroupedCandidates()Ljava/util/Collection;

    move-result-object v4

    .line 1556
    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_23
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_50

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Collection;

    .line 1557
    invoke-interface {v3, v5}, Lcom/android/server/wifi/WifiCandidates$CandidateScorer;->scoreCandidates(Ljava/util/Collection;)Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;

    move-result-object v5

    if-nez v5, :cond_36

    goto :goto_23

    .line 1559
    :cond_36
    iget-object v6, v5, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;->candidateKey:Lcom/android/server/wifi/WifiCandidates$Key;

    invoke-direct {v1, v6}, Lcom/android/server/wifi/WifiNetworkSelector;->getScanDetailForCandidateKey(Lcom/android/server/wifi/WifiCandidates$Key;)Lcom/android/server/wifi/ScanDetail;

    move-result-object v6

    if-nez v6, :cond_3f

    goto :goto_23

    .line 1561
    :cond_3f
    iget-object v7, v1, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object v5, v5, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;->candidateKey:Lcom/android/server/wifi/WifiCandidates$Key;

    iget v5, v5, Lcom/android/server/wifi/WifiCandidates$Key;->networkId:I

    .line 1562
    invoke-virtual {v7, v5}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v5

    if-nez v5, :cond_4c

    goto :goto_23

    .line 1564
    :cond_4c
    invoke-direct {v1, v5, v6}, Lcom/android/server/wifi/WifiNetworkSelector;->updateNetworkCandidateSecurityParams(Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/ScanDetail;)V

    goto :goto_23

    .line 1567
    :cond_50
    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_54
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_8f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Collection;

    .line 1568
    invoke-interface {v5}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v5

    new-instance v6, Lcom/android/server/wifi/WifiNetworkSelector$$ExternalSyntheticLambda0;

    invoke-direct {v6}, Lcom/android/server/wifi/WifiNetworkSelector$$ExternalSyntheticLambda0;-><init>()V

    .line 1569
    invoke-interface {v5, v6}, Ljava/util/stream/Stream;->sorted(Ljava/util/Comparator;)Ljava/util/stream/Stream;

    move-result-object v5

    .line 1570
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_7b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_54

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/wifi/WifiCandidates$Candidate;

    .line 1571
    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v1, v6}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    goto :goto_7b

    .line 1575
    :cond_8f
    new-instance v5, Landroid/util/ArrayMap;

    invoke-direct {v5}, Landroid/util/ArrayMap;-><init>()V

    .line 1581
    iget-object v0, v1, Lcom/android/server/wifi/WifiNetworkSelector;->mCandidateScorers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/4 v9, -0x1

    const/4 v10, 0x1

    :goto_a0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_11a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiCandidates$CandidateScorer;

    .line 1584
    :try_start_ac
    invoke-virtual {v2, v0}, Lcom/android/server/wifi/WifiCandidates;->choose(Lcom/android/server/wifi/WifiCandidates$CandidateScorer;)Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;

    move-result-object v11
    :try_end_b0
    .catch Ljava/lang/RuntimeException; {:try_start_ac .. :try_end_b0} :catch_111

    .line 1589
    iget-object v12, v11, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;->candidateKey:Lcom/android/server/wifi/WifiCandidates$Key;

    if-nez v12, :cond_b6

    const/4 v12, -0x1

    goto :goto_b8

    .line 1591
    :cond_b6
    iget v12, v12, Lcom/android/server/wifi/WifiCandidates$Key;->networkId:I

    :goto_b8
    if-ne v0, v3, :cond_c4

    .line 1595
    iget-boolean v9, v11, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;->userConnectChoiceOverride:Z

    .line 1597
    invoke-direct {v1, v11}, Lcom/android/server/wifi/WifiNetworkSelector;->updateChosenPasspointNetwork(Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;)V

    const-string v10, " chooses "

    move v13, v9

    move v9, v12

    goto :goto_cb

    .line 1593
    :cond_c4
    const-string v13, " would choose "

    move-object/from16 v16, v13

    move v13, v10

    move-object/from16 v10, v16

    .line 1599
    :goto_cb
    invoke-interface {v0}, Lcom/android/server/wifi/WifiCandidates$CandidateScorer;->getIdentifier()Ljava/lang/String;

    move-result-object v0

    .line 1600
    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkSelector;->experimentIdFromIdentifier(Ljava/lang/String;)I

    move-result v14

    .line 1601
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " score "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v7, v11, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;->value:D

    invoke-virtual {v15, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v0, "+/-"

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v7, v11, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;->err:D

    invoke-virtual {v15, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v0, " expid "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    .line 1604
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v5, v0, v7}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v10, v13

    goto :goto_a0

    :catch_111
    move-exception v0

    .line 1586
    const-string v7, "WifiNetworkSelector"

    const-string v8, "Exception running a CandidateScorer"

    invoke-static {v7, v8, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_a0

    .line 1608
    :cond_11a
    invoke-interface {v3}, Lcom/android/server/wifi/WifiCandidates$CandidateScorer;->getIdentifier()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkSelector;->experimentIdFromIdentifier(Ljava/lang/String;)I

    move-result v0

    .line 1610
    invoke-virtual {v5}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_12a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_15c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 1611
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-ne v5, v0, :cond_143

    goto :goto_12a

    .line 1613
    :cond_143
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 1614
    iget-object v6, v1, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    if-ne v9, v3, :cond_153

    const/4 v3, 0x1

    goto :goto_154

    :cond_153
    const/4 v3, 0x0

    .line 1616
    :goto_154
    invoke-interface {v4}, Ljava/util/Collection;->size()I

    move-result v7

    .line 1614
    invoke-virtual {v6, v5, v0, v3, v7}, Lcom/android/server/wifi/WifiMetrics;->logNetworkSelectionDecision(IIZI)V

    goto :goto_12a

    .line 1620
    :cond_15c
    iget-object v0, v1, Lcom/android/server/wifi/WifiNetworkSelector;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 1621
    invoke-virtual {v0, v9}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-eqz v0, :cond_170

    if-eqz v10, :cond_170

    if-eqz p2, :cond_170

    .line 1622
    iget-boolean v2, v1, Lcom/android/server/wifi/WifiNetworkSelector;->mUserConnectChoiceOverrideEnabled:Z

    if-eqz v2, :cond_170

    .line 1624
    invoke-direct {v1, v0}, Lcom/android/server/wifi/WifiNetworkSelector;->overrideCandidateWithUserConnectChoice(Landroid/net/wifi/WifiConfiguration;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    :cond_170
    if-eqz v0, :cond_17a

    .line 1627
    iget-object v2, v1, Lcom/android/server/wifi/WifiNetworkSelector;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/android/server/wifi/WifiNetworkSelector;->mLastNetworkSelectionTimeStamp:J

    :cond_17a
    return-object v0

    :cond_17b
    :goto_17b
    const/4 v0, 0x0

    return-object v0
.end method

.method public setAssociatedNetworkSelectionOverride(I)Z
    .registers 4

    const/4 v0, 0x1

    if-eqz p1, :cond_1b

    if-eq p1, v0, :cond_1b

    const/4 v1, 0x2

    if-eq p1, v1, :cond_1b

    .line 1033
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error in setting associated network selection override. Invalid value="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSelector;->localLog(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    .line 1037
    :cond_1b
    iput p1, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mAssociatedNetworkSelectionOverride:I

    return v0
.end method

.method public setLastSelectionWeightEnabled(Z)V
    .registers 2

    .line 1069
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mLastSelectionWeightEnabled:Z

    return-void
.end method

.method public setScreenState(Z)V
    .registers 2

    .line 1022
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mScreenOn:Z

    return-void
.end method

.method public setSufficiencyCheckEnabled(ZZ)V
    .registers 3

    .line 1054
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mSufficiencyCheckEnabledWhenScreenOff:Z

    .line 1055
    iput-boolean p2, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mSufficiencyCheckEnabledWhenScreenOn:Z

    return-void
.end method

.method public setUserConnectChoiceOverrideEnabled(Z)V
    .registers 2

    .line 1062
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiNetworkSelector;->mUserConnectChoiceOverrideEnabled:Z

    return-void
.end method
