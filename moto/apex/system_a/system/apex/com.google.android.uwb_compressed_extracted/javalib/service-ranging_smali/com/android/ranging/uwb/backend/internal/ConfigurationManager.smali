.class public abstract Lcom/android/ranging/uwb/backend/internal/ConfigurationManager;
.super Ljava/lang/Object;
.source "ConfigurationManager.java"


# static fields
.field private static final sConfigs:Ljava/util/Map;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 65
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Lcom/android/ranging/uwb/backend/internal/ConfigurationManager;->sConfigs:Ljava/util/Map;

    const/4 v1, 0x1

    .line 70
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lcom/android/ranging/uwb/backend/internal/ConfigurationManager$1;

    invoke-direct {v2}, Lcom/android/ranging/uwb/backend/internal/ConfigurationManager$1;-><init>()V

    .line 69
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x2

    .line 106
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lcom/android/ranging/uwb/backend/internal/ConfigurationManager$2;

    invoke-direct {v2}, Lcom/android/ranging/uwb/backend/internal/ConfigurationManager$2;-><init>()V

    .line 105
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x3

    .line 142
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lcom/android/ranging/uwb/backend/internal/ConfigurationManager$3;

    invoke-direct {v2}, Lcom/android/ranging/uwb/backend/internal/ConfigurationManager$3;-><init>()V

    .line 141
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x4

    .line 178
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lcom/android/ranging/uwb/backend/internal/ConfigurationManager$4;

    invoke-direct {v2}, Lcom/android/ranging/uwb/backend/internal/ConfigurationManager$4;-><init>()V

    .line 177
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x5

    .line 214
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lcom/android/ranging/uwb/backend/internal/ConfigurationManager$5;

    invoke-direct {v2}, Lcom/android/ranging/uwb/backend/internal/ConfigurationManager$5;-><init>()V

    .line 213
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x6

    .line 250
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lcom/android/ranging/uwb/backend/internal/ConfigurationManager$6;

    invoke-direct {v2}, Lcom/android/ranging/uwb/backend/internal/ConfigurationManager$6;-><init>()V

    .line 249
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static createControleeParams(II[Lcom/android/ranging/uwb/backend/internal/UwbAddress;[I[BLcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams;
    .registers 7

    .line 444
    sget-object v0, Lcom/android/ranging/uwb/backend/internal/ConfigurationManager;->sConfigs:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/ranging/uwb/backend/internal/UwbConfiguration;

    .line 445
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;

    invoke-direct {v0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;-><init>()V

    .line 446
    invoke-virtual {v0, p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;->setAction(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;

    .line 449
    invoke-virtual {p5}, Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;->isReversedByteOrderFiraParams()Z

    move-result p1

    .line 448
    invoke-static {p2, p1}, Lcom/android/ranging/uwb/backend/internal/Conversions;->convertUwbAddressList([Lcom/android/ranging/uwb/backend/internal/UwbAddress;Z)Ljava/util/List;

    move-result-object p1

    const/4 p2, 0x0

    new-array p2, p2, [Landroid/uwb/UwbAddress;

    .line 450
    invoke-interface {p1, p2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/uwb/UwbAddress;

    .line 447
    invoke-virtual {v0, p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;->setAddressList([Landroid/uwb/UwbAddress;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;

    .line 451
    invoke-interface {p0}, Lcom/android/ranging/uwb/backend/internal/UwbConfiguration;->getStsConfig()I

    move-result p0

    const/4 p1, 0x2

    if-ne p0, p1, :cond_36

    .line 453
    invoke-virtual {v0, p3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;->setSubSessionIdList([I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;

    move-result-object p0

    invoke-virtual {p0, p4}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;->setSubSessionKeyList([B)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;

    .line 455
    :cond_36
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;->build()Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams;

    move-result-object p0

    return-object p0
.end method

.method private static createDtTagOpenSessionParams(ILcom/android/ranging/uwb/backend/internal/UwbAddress;Lcom/android/ranging/uwb/backend/internal/DtTagParameters;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;
    .registers 8

    .line 493
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    invoke-direct {v0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;-><init>()V

    sget-object v1, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams;->PROTOCOL_VERSION_1_1:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 495
    invoke-virtual {v0, v1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setProtocolVersion(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const/4 v1, 0x5

    .line 496
    invoke-virtual {v0, v1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangingRoundUsage(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 497
    invoke-virtual {v0, v1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setMultiNodeMode(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const/4 v2, 0x0

    .line 498
    invoke-virtual {v0, v2}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setMacAddressMode(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    .line 499
    invoke-virtual {v0, p0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDeviceType(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    const/16 v0, 0x8

    .line 500
    invoke-virtual {p0, v0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDeviceRole(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 501
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getSessionId()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSessionId(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 502
    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->toBytes()[B

    move-result-object p1

    invoke-static {p1}, Landroid/uwb/UwbAddress;->fromBytes([B)Landroid/uwb/UwbAddress;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDeviceAddress(Landroid/uwb/UwbAddress;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 503
    invoke-virtual {p0, v2}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setAoaResultRequest(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 504
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getComplexChannel()Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;->getChannel()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setChannelNumber(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 506
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getComplexChannel()Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;->getPreambleIndex()I

    move-result p1

    .line 505
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setPreambleCodeIndex(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 508
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getSlotDuration()I

    move-result p1

    invoke-static {p1}, Lcom/android/ranging/uwb/backend/internal/Utils;->convertMsToRstu(I)I

    move-result p1

    .line 507
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSlotDurationRstu(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 509
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/DtTagParameters;->getSlotsPerRangingRound()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSlotsPerRangingRound(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 510
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/DtTagParameters;->getRangingIntervalMs()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangingIntervalMs(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    const/4 p1, 0x3

    .line 511
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setInBandTerminationAttemptCount(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 512
    invoke-virtual {p0, v2}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setStsConfig(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    const-wide/16 v3, 0x2710

    .line 513
    invoke-virtual {p0, v3, v4}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangingErrorStreakTimeoutMs(J)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 514
    invoke-virtual {p0, v2}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setFilterType(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 516
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getUwbRangeLimitsConfig()Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;

    move-result-object p1

    .line 517
    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;->getRangeMaxNumberOfMeasurements()I

    move-result p1

    .line 515
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setMaxNumberOfMeasurements(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 519
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getUwbRangeLimitsConfig()Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;

    move-result-object p1

    .line 520
    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;->getRangeMaxRangingRoundRetries()I

    move-result p1

    .line 518
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setMaxRangingRoundRetries(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 524
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getSessionKeyInfo()[B

    move-result-object p1

    const/4 v2, 0x2

    .line 523
    invoke-static {p1, v2, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    .line 528
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getSessionKeyInfo()[B

    move-result-object v0

    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    .line 527
    invoke-virtual {p0, v0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setVendorId([B)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    .line 529
    invoke-virtual {v0, p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setStaticStsIV([B)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    .line 531
    invoke-virtual {p0, v1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRframeConfig(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    .line 534
    sget-object p1, Lcom/android/ranging/uwb/backend/internal/Utils;->SUPPORTED_HPRF_PREAMBLE_INDEX:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    .line 535
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getComplexChannel()Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;->getPreambleIndex()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 534
    invoke-virtual {p1, p2}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_cd

    .line 536
    invoke-virtual {p0, v1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setPrfMode(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    .line 539
    :cond_cd
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->build()Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;

    move-result-object p0

    return-object p0
.end method

.method public static createOpenSessionParams(ILcom/android/ranging/uwb/backend/internal/UwbAddress;Lcom/android/ranging/uwb/backend/internal/RangingParameters;Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;
    .registers 11

    .line 295
    instance-of v0, p2, Lcom/android/ranging/uwb/backend/internal/DtTagParameters;

    if-eqz v0, :cond_b

    .line 296
    check-cast p2, Lcom/android/ranging/uwb/backend/internal/DtTagParameters;

    invoke-static {p0, p1, p2}, Lcom/android/ranging/uwb/backend/internal/ConfigurationManager;->createDtTagOpenSessionParams(ILcom/android/ranging/uwb/backend/internal/UwbAddress;Lcom/android/ranging/uwb/backend/internal/DtTagParameters;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;

    move-result-object p0

    return-object p0

    .line 301
    :cond_b
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getUwbConfigId()I

    move-result v0

    invoke-static {v0}, Lcom/android/ranging/uwb/backend/internal/Utils;->getRangingTimingParams(I)Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;

    move-result-object v0

    .line 302
    sget-object v1, Lcom/android/ranging/uwb/backend/internal/ConfigurationManager;->sConfigs:Ljava/util/Map;

    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getUwbConfigId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/ranging/uwb/backend/internal/UwbConfiguration;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p0, :cond_30

    if-eq p0, v2, :cond_2b

    move v4, v3

    goto :goto_35

    .line 307
    :cond_2b
    invoke-interface {v1}, Lcom/android/ranging/uwb/backend/internal/UwbConfiguration;->isControllerTheInitiator()Z

    move-result v4

    goto :goto_35

    .line 313
    :cond_30
    invoke-interface {v1}, Lcom/android/ranging/uwb/backend/internal/UwbConfiguration;->isControllerTheInitiator()Z

    move-result v4

    xor-int/2addr v4, v2

    .line 322
    :goto_35
    new-instance v5, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    invoke-direct {v5}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;-><init>()V

    sget-object v6, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams;->PROTOCOL_VERSION_1_1:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 324
    invoke-virtual {v5, v6}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setProtocolVersion(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v5

    .line 325
    invoke-interface {v1}, Lcom/android/ranging/uwb/backend/internal/UwbConfiguration;->getRangingRoundUsage()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangingRoundUsage(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v5

    .line 326
    invoke-interface {v1}, Lcom/android/ranging/uwb/backend/internal/UwbConfiguration;->getMultiNodeMode()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setMultiNodeMode(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v5

    .line 327
    invoke-virtual {v5, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setMacAddressMode(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v5

    .line 328
    invoke-virtual {v5, p0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDeviceType(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 329
    invoke-virtual {p0, v4}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDeviceRole(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 330
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getSessionId()I

    move-result v4

    invoke-virtual {p0, v4}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSessionId(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 332
    invoke-virtual {p3}, Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;->isReversedByteOrderFiraParams()Z

    move-result v4

    .line 331
    invoke-static {p1, v4}, Lcom/android/ranging/uwb/backend/internal/Conversions;->convertUwbAddress(Lcom/android/ranging/uwb/backend/internal/UwbAddress;Z)Landroid/uwb/UwbAddress;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDeviceAddress(Landroid/uwb/UwbAddress;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 333
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->isAoaDisabled()Z

    move-result p1

    if-eqz p1, :cond_78

    move p1, v3

    goto :goto_7c

    .line 335
    :cond_78
    invoke-interface {v1}, Lcom/android/ranging/uwb/backend/internal/UwbConfiguration;->getAoaResultRequestMode()I

    move-result p1

    .line 333
    :goto_7c
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setAoaResultRequest(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 336
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getComplexChannel()Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;->getChannel()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setChannelNumber(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 338
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getComplexChannel()Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;->getPreambleIndex()I

    move-result p1

    .line 337
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setPreambleCodeIndex(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 339
    invoke-virtual {v0}, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;->getInitiationTimeMs()I

    move-result p1

    int-to-long v4, p1

    invoke-virtual {p0, v4, v5}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setInitiationTime(J)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 341
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getSlotDuration()I

    move-result p1

    invoke-static {p1}, Lcom/android/ranging/uwb/backend/internal/Utils;->convertMsToRstu(I)I

    move-result p1

    .line 340
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSlotDurationRstu(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 342
    invoke-virtual {v0}, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;->getSlotPerRangingRound()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSlotsPerRangingRound(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 345
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getRangingUpdateRate()I

    move-result p1

    .line 344
    invoke-virtual {v0, p1}, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;->getRangingInterval(I)I

    move-result p1

    .line 343
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangingIntervalMs(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 349
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getUwbRangeDataNtfConfig()Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;

    move-result-object p1

    .line 350
    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;->getRangeDataNtfConfigType()I

    move-result p1

    .line 347
    invoke-static {p1}, Lcom/android/ranging/uwb/backend/internal/Utils;->convertToFiraNtfConfig(I)I

    move-result p1

    .line 346
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangeDataNtfConfig(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 352
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getUwbRangeDataNtfConfig()Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;->getNtfProximityNear()I

    move-result p1

    .line 351
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangeDataNtfProximityNear(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 354
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getUwbRangeDataNtfConfig()Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;->getNtfProximityFar()I

    move-result p1

    .line 353
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangeDataNtfProximityFar(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    const/4 p1, 0x3

    .line 355
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setInBandTerminationAttemptCount(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 356
    invoke-interface {v1}, Lcom/android/ranging/uwb/backend/internal/UwbConfiguration;->getStsConfig()I

    move-result v4

    invoke-virtual {p0, v4}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setStsConfig(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    const-wide/16 v4, 0x2710

    .line 357
    invoke-virtual {p0, v4, v5}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangingErrorStreakTimeoutMs(J)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 358
    invoke-virtual {p0, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setFilterType(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 360
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getUwbRangeLimitsConfig()Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;->getRangeMaxNumberOfMeasurements()I

    move-result v4

    .line 359
    invoke-virtual {p0, v4}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setMaxNumberOfMeasurements(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 362
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getUwbRangeLimitsConfig()Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;->getRangeMaxRangingRoundRetries()I

    move-result v4

    .line 361
    invoke-virtual {p0, v4}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setMaxRangingRoundRetries(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 365
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getUwbRangeDataNtfConfig()Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;

    move-result-object v4

    .line 366
    invoke-virtual {v4}, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;->getRangeDataNtfConfigType()I

    move-result v4

    if-nez v4, :cond_125

    .line 367
    invoke-virtual {p0, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setHasRangingResultReportMessage(Z)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    .line 370
    :cond_125
    invoke-interface {v1}, Lcom/android/ranging/uwb/backend/internal/UwbConfiguration;->getStsConfig()I

    move-result v4

    if-nez v4, :cond_159

    .line 373
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getSessionKeyInfo()[B

    move-result-object p1

    const/16 v1, 0x8

    const/4 v4, 0x2

    .line 372
    invoke-static {p1, v4, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    .line 377
    invoke-virtual {p3}, Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;->isReversedByteOrderFiraParams()Z

    move-result v1

    if-eqz v1, :cond_149

    .line 379
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getSessionKeyInfo()[B

    move-result-object v1

    invoke-static {v1, v4}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v1

    .line 378
    invoke-static {v1}, Lcom/android/ranging/uwb/backend/internal/Conversions;->getReverseBytes([B)[B

    move-result-object v1

    goto :goto_151

    .line 381
    :cond_149
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getSessionKeyInfo()[B

    move-result-object v1

    invoke-static {v1, v4}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v1

    .line 376
    :goto_151
    invoke-virtual {p0, v1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setVendorId([B)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v1

    .line 383
    invoke-virtual {v1, p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setStaticStsIV([B)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto :goto_18d

    .line 385
    :cond_159
    invoke-interface {v1}, Lcom/android/ranging/uwb/backend/internal/UwbConfiguration;->getStsConfig()I

    move-result v4

    if-ne v4, p1, :cond_16f

    .line 386
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getSessionKeyInfo()[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSessionKey([B)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p1

    .line 387
    invoke-virtual {p1, v2}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setIsKeyRotationEnabled(Z)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p1

    .line 388
    invoke-virtual {p1, v3}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setKeyRotationRate(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto :goto_18d

    .line 390
    :cond_16f
    invoke-interface {v1}, Lcom/android/ranging/uwb/backend/internal/UwbConfiguration;->getStsConfig()I

    move-result p1

    const/4 v1, 0x4

    if-ne p1, v1, :cond_18d

    .line 392
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getSessionKeyInfo()[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSessionKey([B)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p1

    .line 393
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getSubSessionId()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSubSessionId(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p1

    .line 394
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getSubSessionKeyInfo()[B

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSubsessionKey([B)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    .line 397
    :cond_18d
    :goto_18d
    invoke-virtual {v0}, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;->isHoppingEnabled()Z

    move-result p1

    if-eqz p1, :cond_196

    .line 398
    invoke-virtual {p0, v2}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setHoppingMode(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    .line 402
    :cond_196
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getPeerAddresses()Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    move-result-object p1

    new-array v0, v3, [Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    invoke-virtual {p1, v0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    .line 403
    invoke-virtual {p3}, Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;->isReversedByteOrderFiraParams()Z

    move-result p3

    .line 401
    invoke-static {p1, p3}, Lcom/android/ranging/uwb/backend/internal/Conversions;->convertUwbAddressList([Lcom/android/ranging/uwb/backend/internal/UwbAddress;Z)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDestAddressList(Ljava/util/List;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    .line 405
    sget-object p1, Lcom/android/ranging/uwb/backend/internal/Utils;->SUPPORTED_HPRF_PREAMBLE_INDEX:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getComplexChannel()Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;

    move-result-object p2

    .line 406
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;->getPreambleIndex()I

    move-result p2

    .line 405
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1c4

    .line 407
    invoke-virtual {p0, v2}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setPrfMode(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    .line 410
    :cond_1c4
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->build()Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;

    move-result-object p0

    return-object p0
.end method

.method public static createReconfigureParamsBlockStriding(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;
    .registers 2

    .line 461
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    invoke-direct {v0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;-><init>()V

    .line 462
    invoke-virtual {v0, p0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setBlockStrideLength(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    move-result-object p0

    .line 463
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->build()Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;

    move-result-object p0

    return-object p0
.end method

.method public static createReconfigureParamsRangeDataNtf(Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;
    .registers 4

    .line 470
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;->getRangeDataNtfConfigType()I

    move-result v0

    .line 469
    invoke-static {v0}, Lcom/android/ranging/uwb/backend/internal/Utils;->convertToFiraNtfConfig(I)I

    move-result v0

    .line 471
    new-instance v1, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    invoke-direct {v1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;-><init>()V

    .line 472
    invoke-virtual {v1, v0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setRangeDataNtfConfig(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    move-result-object v1

    const/4 v2, 0x2

    if-eq v0, v2, :cond_17

    const/4 v2, 0x5

    if-ne v0, v2, :cond_26

    .line 477
    :cond_17
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;->getNtfProximityNear()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setRangeDataProximityNear(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    move-result-object v0

    .line 478
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;->getNtfProximityFar()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setRangeDataProximityFar(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    .line 480
    :cond_26
    invoke-virtual {v1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->build()Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;

    move-result-object p0

    return-object p0
.end method

.method public static isUnicast(I)Z
    .registers 2

    .line 485
    sget-object v0, Lcom/android/ranging/uwb/backend/internal/ConfigurationManager;->sConfigs:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/ranging/uwb/backend/internal/UwbConfiguration;

    invoke-interface {p0}, Lcom/android/ranging/uwb/backend/internal/UwbConfiguration;->getMultiNodeMode()I

    move-result p0

    if-nez p0, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method
