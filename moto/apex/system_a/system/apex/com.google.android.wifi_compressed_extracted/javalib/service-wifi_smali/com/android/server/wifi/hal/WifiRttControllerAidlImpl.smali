.class public Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;
.super Ljava/lang/Object;
.source "WifiRttControllerAidlImpl.java"

# interfaces
.implements Lcom/android/server/wifi/hal/IWifiRttController;


# instance fields
.field private mHalCallback:Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl$WifiRttControllerEventCallback;

.field private final mLock:Ljava/lang/Object;

.field private mRangingResultsCallbacks:Ljava/util/Set;

.field private mRttCapabilities:Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

.field private mVerboseLoggingEnabled:Z

.field private mWifiRttController:Lcom/android/wifi/x/android/hardware/wifi/IWifiRttController;


# direct methods
.method static bridge synthetic -$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$mdispatchOnRangingResults(Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;ILjava/util/List;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->dispatchOnRangingResults(ILjava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhalToFrameworkRangingResults(Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;[Lcom/android/wifi/x/android/hardware/wifi/RttResult;)Ljava/util/ArrayList;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->halToFrameworkRangingResults([Lcom/android/wifi/x/android/hardware/wifi/RttResult;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lcom/android/wifi/x/android/hardware/wifi/IWifiRttController;)V
    .registers 3

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 63
    iput-boolean v0, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mVerboseLoggingEnabled:Z

    .line 70
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mRangingResultsCallbacks:Ljava/util/Set;

    .line 72
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mLock:Ljava/lang/Object;

    .line 76
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mWifiRttController:Lcom/android/wifi/x/android/hardware/wifi/IWifiRttController;

    .line 77
    new-instance p1, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl$WifiRttControllerEventCallback;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl$WifiRttControllerEventCallback;-><init>(Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl-IA;)V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mHalCallback:Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl$WifiRttControllerEventCallback;

    return-void
.end method

.method private checkIfaceAndLogFailure(Ljava/lang/String;)Z
    .registers 3

    .line 820
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mWifiRttController:Lcom/android/wifi/x/android/hardware/wifi/IWifiRttController;

    if-nez p0, :cond_1e

    .line 821
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Unable to call "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " because iface is null."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiRttControllerAidl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_1e
    const/4 p0, 0x1

    return p0
.end method

.method private static convertRangingRequestToRttConfigs(Landroid/net/wifi/rtt/RangingRequest;Lcom/android/server/wifi/hal/WifiRttController$Capabilities;)[Lcom/android/wifi/x/android/hardware/wifi/RttConfig;
    .registers 16

    .line 419
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 423
    iget-object v1, p0, Landroid/net/wifi/rtt/RangingRequest;->mRttPeers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_163

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/rtt/ResponderConfig;

    .line 424
    new-instance v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;

    invoke-direct {v4}, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;-><init>()V

    .line 425
    iget-object v5, v2, Landroid/net/wifi/rtt/ResponderConfig;->macAddress:Landroid/net/MacAddress;

    invoke-virtual {v5}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object v5

    iput-object v5, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->addr:[B

    .line 428
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v5

    if-eqz v5, :cond_44

    invoke-virtual {p0}, Landroid/net/wifi/rtt/RangingRequest;->getVendorData()Ljava/util/List;

    move-result-object v5

    if-eqz v5, :cond_44

    .line 429
    invoke-virtual {p0}, Landroid/net/wifi/rtt/RangingRequest;->getVendorData()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_44

    .line 430
    invoke-virtual {p0}, Landroid/net/wifi/rtt/RangingRequest;->getVendorData()Ljava/util/List;

    move-result-object v5

    invoke-static {v5}, Lcom/android/server/wifi/util/HalAidlUtil;->frameworkToHalOuiKeyedDataList(Ljava/util/List;)[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    move-result-object v5

    goto :goto_45

    :cond_44
    const/4 v5, 0x0

    .line 434
    :goto_45
    const-string v6, "WifiRttControllerAidl"

    const/4 v7, 0x2

    const/4 v8, 0x3

    const/4 v9, 0x1

    if-eqz p1, :cond_6e

    .line 435
    :try_start_4c
    iget-boolean v10, v2, Landroid/net/wifi/rtt/ResponderConfig;->supports80211azNtb:Z

    if-eqz v10, :cond_5a

    iget-boolean v10, p1, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->ntbInitiatorSupported:Z

    if-eqz v10, :cond_5a

    .line 436
    iput v8, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->type:I

    goto :goto_77

    :catch_57
    move-exception v2

    goto/16 :goto_14c

    .line 437
    :cond_5a
    iget-boolean v10, v2, Landroid/net/wifi/rtt/ResponderConfig;->supports80211mc:Z

    if-eqz v10, :cond_61

    .line 439
    iput v7, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->type:I

    goto :goto_77

    .line 440
    :cond_61
    iget-boolean v10, p1, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->oneSidedRttSupported:Z

    if-eqz v10, :cond_68

    .line 441
    iput v9, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->type:I

    goto :goto_77

    .line 443
    :cond_68
    const-string v2, "Device does not support one-sided RTT"

    invoke-static {v6, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_b

    .line 447
    :cond_6e
    iget-boolean v10, v2, Landroid/net/wifi/rtt/ResponderConfig;->supports80211mc:Z

    if-eqz v10, :cond_75

    .line 449
    iput v7, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->type:I

    goto :goto_77

    .line 451
    :cond_75
    iput v9, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->type:I

    .line 455
    :goto_77
    iget v10, v2, Landroid/net/wifi/rtt/ResponderConfig;->responderType:I

    invoke-static {v10}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->frameworkToHalRttPeerType(I)I

    move-result v10

    iput v10, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->peer:I

    .line 456
    new-instance v10, Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;

    invoke-direct {v10}, Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;-><init>()V

    iput-object v10, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->channel:Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;

    .line 457
    iget v11, v2, Landroid/net/wifi/rtt/ResponderConfig;->channelWidth:I

    invoke-static {v11}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->frameworkToHalChannelWidth(I)I

    move-result v11

    iput v11, v10, Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;->width:I

    .line 459
    iget-object v10, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->channel:Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;

    iget v11, v2, Landroid/net/wifi/rtt/ResponderConfig;->frequency:I

    iput v11, v10, Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;->centerFreq:I

    .line 460
    iget v11, v2, Landroid/net/wifi/rtt/ResponderConfig;->centerFreq0:I

    iput v11, v10, Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;->centerFreq0:I

    .line 461
    iget v11, v2, Landroid/net/wifi/rtt/ResponderConfig;->centerFreq1:I

    iput v11, v10, Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;->centerFreq1:I

    .line 462
    iget v10, v2, Landroid/net/wifi/rtt/ResponderConfig;->channelWidth:I

    invoke-static {v10}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->frameworkToHalChannelBandwidth(I)I

    move-result v10

    iput v10, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->bw:I

    .line 463
    iget v10, v2, Landroid/net/wifi/rtt/ResponderConfig;->preamble:I

    invoke-static {v10}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->frameworkToHalResponderPreamble(I)I

    move-result v10

    iput v10, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->preamble:I

    .line 464
    invoke-static {v7}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->isServiceVersionAtLeast(I)Z

    move-result v10

    if-eqz v10, :cond_b6

    if-eqz v5, :cond_b6

    .line 465
    iput-object v5, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    .line 467
    :cond_b6
    iget v5, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->bw:I

    iget v10, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->preamble:I

    invoke-static {v5, v10}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->validateBwAndPreambleCombination(II)V

    .line 469
    invoke-virtual {v2}, Landroid/net/wifi/rtt/ResponderConfig;->getNtbMaxTimeBetweenMeasurementsMicros()J

    move-result-wide v10

    const-wide/16 v12, 0x2710

    div-long/2addr v10, v12

    iput-wide v10, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->ntbMaxMeasurementTime:J

    .line 472
    invoke-virtual {v2}, Landroid/net/wifi/rtt/ResponderConfig;->getNtbMinTimeBetweenMeasurementsMicros()J

    move-result-wide v10

    const-wide/16 v12, 0x64

    div-long/2addr v10, v12

    iput-wide v10, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->ntbMinMeasurementTime:J

    .line 475
    iget v5, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->peer:I

    const/4 v10, 0x5

    if-ne v5, v10, :cond_ed

    .line 476
    iput-boolean v3, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->mustRequestLci:Z

    .line 477
    iput-boolean v3, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->mustRequestLcr:Z

    .line 478
    iput v3, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->burstPeriod:I

    .line 479
    iput v3, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->numBurst:I

    .line 480
    iget v2, p0, Landroid/net/wifi/rtt/RangingRequest;->mRttBurstSize:I

    iput v2, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->numFramesPerBurst:I

    .line 481
    iput v3, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->numRetriesPerRttFrame:I

    .line 482
    iput v8, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->numRetriesPerFtmr:I

    .line 483
    iget v2, p0, Landroid/net/wifi/rtt/RangingRequest;->mRttBurstSize:I

    invoke-static {v2}, Lcom/android/server/wifi/hal/WifiRttController;->getOptimumBurstDuration(I)I

    move-result v2

    iput v2, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->burstDuration:I

    goto :goto_147

    .line 486
    :cond_ed
    iput-boolean v9, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->mustRequestLci:Z

    .line 487
    iput-boolean v9, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->mustRequestLcr:Z

    .line 488
    iput v3, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->burstPeriod:I

    .line 489
    iput v3, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->numBurst:I

    .line 490
    iget v5, p0, Landroid/net/wifi/rtt/RangingRequest;->mRttBurstSize:I

    iput v5, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->numFramesPerBurst:I

    .line 491
    iget v5, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->type:I

    if-ne v5, v7, :cond_ff

    move v5, v3

    goto :goto_100

    :cond_ff
    move v5, v8

    :goto_100
    iput v5, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->numRetriesPerRttFrame:I

    .line 492
    iput v8, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->numRetriesPerFtmr:I

    .line 493
    iget v5, p0, Landroid/net/wifi/rtt/RangingRequest;->mRttBurstSize:I

    invoke-static {v5}, Lcom/android/server/wifi/hal/WifiRttController;->getOptimumBurstDuration(I)I

    move-result v5

    iput v5, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->burstDuration:I

    if-eqz p1, :cond_13c

    .line 497
    iget-boolean v5, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->mustRequestLci:Z

    if-eqz v5, :cond_118

    iget-boolean v5, p1, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->lciSupported:Z

    if-eqz v5, :cond_118

    move v5, v9

    goto :goto_119

    :cond_118
    move v5, v3

    :goto_119
    iput-boolean v5, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->mustRequestLci:Z

    .line 498
    iget-boolean v5, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->mustRequestLcr:Z

    if-eqz v5, :cond_124

    iget-boolean v5, p1, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->lcrSupported:Z

    if-eqz v5, :cond_124

    move v3, v9

    :cond_124
    iput-boolean v3, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->mustRequestLcr:Z

    .line 499
    iget v3, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->bw:I

    iget v5, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->type:I

    invoke-static {v3, p1, v5}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->halRttChannelBandwidthCapabilityLimiter(ILcom/android/server/wifi/hal/WifiRttController$Capabilities;I)I

    move-result v3

    iput v3, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->bw:I

    .line 501
    iget v3, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->preamble:I

    iget v5, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->type:I

    iget v7, v2, Landroid/net/wifi/rtt/ResponderConfig;->frequency:I

    invoke-static {v3, p1, v5, v7}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->halRttPreambleCapabilityLimiter(ILcom/android/server/wifi/hal/WifiRttController$Capabilities;II)I

    move-result v3

    iput v3, v4, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->preamble:I

    .line 506
    :cond_13c
    invoke-virtual {v2}, Landroid/net/wifi/rtt/ResponderConfig;->getSecureRangingConfig()Landroid/net/wifi/rtt/SecureRangingConfig;

    move-result-object v2

    .line 507
    invoke-virtual {p0}, Landroid/net/wifi/rtt/RangingRequest;->getSecurityMode()I

    move-result v3

    .line 506
    invoke-static {v4, v2, p1, v3}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->upgradeTo80211AzNtbSecureRanging(Lcom/android/wifi/x/android/hardware/wifi/RttConfig;Landroid/net/wifi/rtt/SecureRangingConfig;Lcom/android/server/wifi/hal/WifiRttController$Capabilities;I)V
    :try_end_147
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4c .. :try_end_147} :catch_57

    .line 514
    :goto_147
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_b

    .line 510
    :goto_14c
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Invalid configuration: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_b

    .line 517
    :cond_163
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    new-array p0, p0, [Lcom/android/wifi/x/android/hardware/wifi/RttConfig;

    .line 518
    :goto_169
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ge v3, p1, :cond_17a

    .line 519
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;

    aput-object p1, p0, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_169

    :cond_17a
    return-object p0
.end method

.method private dispatchOnRangingResults(ILjava/util/List;)V
    .registers 4

    .line 814
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mRangingResultsCallbacks:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/hal/WifiRttController$RttControllerRangingResultsCallback;

    .line 815
    invoke-interface {v0, p1, p2}, Lcom/android/server/wifi/hal/WifiRttController$RttControllerRangingResultsCallback;->onRangingResults(ILjava/util/List;)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method private static frameworkToHalChannelBandwidth(I)I
    .registers 3

    const/4 v0, 0x4

    if-eqz p0, :cond_24

    const/4 v1, 0x1

    if-eq p0, v1, :cond_21

    const/4 v1, 0x2

    if-eq p0, v1, :cond_1e

    const/4 v1, 0x3

    if-eq p0, v1, :cond_1b

    if-eq p0, v0, :cond_1b

    const/4 v0, 0x5

    if-ne p0, v0, :cond_14

    const/16 p0, 0x40

    return p0

    .line 715
    :cond_14
    const-string v0, "halRttChannelBandwidthFromHalBandwidth: bad "

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    :cond_1b
    const/16 p0, 0x20

    return p0

    :cond_1e
    const/16 p0, 0x10

    return p0

    :cond_21
    const/16 p0, 0x8

    return p0

    :cond_24
    return v0
.end method

.method public static frameworkToHalChannelWidth(I)I
    .registers 2

    if-eqz p0, :cond_1b

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1a

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1a

    const/4 v0, 0x3

    if-eq p0, v0, :cond_1a

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1a

    const/4 v0, 0x5

    if-ne p0, v0, :cond_13

    const/4 p0, 0x7

    return p0

    .line 695
    :cond_13
    const-string v0, "frameworkToHalChannelWidth: bad "

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    :cond_1a
    return v0

    :cond_1b
    const/4 p0, 0x0

    return p0
.end method

.method public static frameworkToHalResponderPreamble(I)I
    .registers 3

    const/4 v0, 0x1

    if-eqz p0, :cond_1d

    const/4 v1, 0x2

    if-eq p0, v0, :cond_1c

    const/4 v0, 0x4

    if-eq p0, v1, :cond_1b

    const/4 v1, 0x3

    if-eq p0, v1, :cond_18

    if-ne p0, v0, :cond_11

    const/16 p0, 0x10

    return p0

    .line 737
    :cond_11
    const-string v0, "frameworkToHalResponderPreamble: bad "

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    :cond_18
    const/16 p0, 0x8

    return p0

    :cond_1b
    return v0

    :cond_1c
    return v1

    :cond_1d
    return v0
.end method

.method private static frameworkToHalRttPeerType(I)I
    .registers 3

    const/4 v0, 0x1

    if-eqz p0, :cond_1a

    const/4 v1, 0x2

    if-eq p0, v0, :cond_19

    const/4 v0, 0x3

    if-eq p0, v1, :cond_18

    const/4 v1, 0x4

    if-eq p0, v0, :cond_17

    if-ne p0, v1, :cond_10

    const/4 p0, 0x5

    return p0

    .line 671
    :cond_10
    const-string v0, "frameworkToHalRttPeerType: bad "

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    :cond_17
    return v1

    :cond_18
    return v0

    :cond_19
    return v1

    :cond_1a
    return v0
.end method

.method private static getBestBaseAkm(II)I
    .registers 2

    .line 0
    and-int/2addr p0, p1

    and-int/lit8 p1, p0, 0x10

    if-eqz p1, :cond_8

    const/16 p0, 0x10

    return p0

    :cond_8
    and-int/lit16 p1, p0, 0x80

    if-eqz p1, :cond_f

    const/16 p0, 0x80

    return p0

    :cond_f
    and-int/lit8 p1, p0, 0x40

    if-eqz p1, :cond_16

    const/16 p0, 0x40

    return p0

    :cond_16
    and-int/lit8 p1, p0, 0x4

    if-eqz p1, :cond_1c

    const/4 p0, 0x4

    return p0

    :cond_1c
    and-int/lit8 p1, p0, 0x20

    if-eqz p1, :cond_23

    const/16 p0, 0x20

    return p0

    :cond_23
    and-int/lit8 p1, p0, 0x8

    if-eqz p1, :cond_2a

    const/16 p0, 0x8

    return p0

    :cond_2a
    and-int/lit8 p1, p0, 0x2

    if-eqz p1, :cond_30

    const/4 p0, 0x2

    return p0

    :cond_30
    const/4 p1, 0x1

    and-int/2addr p0, p1

    if-eqz p0, :cond_35

    return p1

    :cond_35
    const/4 p0, 0x0

    return p0
.end method

.method private static getBestCipherSuite(II)I
    .registers 2

    .line 0
    and-int/2addr p0, p1

    and-int/lit8 p1, p0, 0x8

    if-eqz p1, :cond_8

    const/16 p0, 0x8

    return p0

    :cond_8
    and-int/lit8 p1, p0, 0x4

    if-eqz p1, :cond_e

    const/4 p0, 0x4

    return p0

    :cond_e
    and-int/lit8 p1, p0, 0x2

    if-eqz p1, :cond_14

    const/4 p0, 0x2

    return p0

    :cond_14
    const/4 p1, 0x1

    and-int/2addr p0, p1

    if-eqz p0, :cond_19

    return p1

    :cond_19
    const/4 p0, 0x0

    return p0
.end method

.method private static halRttChannelBandwidthCapabilityLimiter(ILcom/android/server/wifi/hal/WifiRttController$Capabilities;I)I
    .registers 5

    const/4 v0, 0x3

    if-ne p2, v0, :cond_6

    .line 755
    iget p2, p1, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->azBwSupported:I

    goto :goto_8

    :cond_6
    iget p2, p1, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->bwSupported:I

    :goto_8
    move v0, p0

    :goto_9
    if-eqz v0, :cond_12

    and-int v1, v0, p2

    if-nez v1, :cond_12

    shr-int/lit8 v0, v0, 0x1

    goto :goto_9

    :cond_12
    if-eqz v0, :cond_15

    return v0

    .line 764
    :cond_15
    const-string p2, "RTT BW="

    invoke-static {p2, p0, p1}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    const/4 p0, 0x0

    return p0
.end method

.method private static halRttPreambleCapabilityLimiter(ILcom/android/server/wifi/hal/WifiRttController$Capabilities;II)I
    .registers 5

    const/4 v0, 0x2

    if-gt p2, v0, :cond_f

    .line 791
    invoke-static {p3}, Landroid/net/wifi/ScanResult;->is6GHz(I)Z

    move-result p3

    if-nez p3, :cond_f

    const/16 p3, 0x8

    if-lt p0, p3, :cond_f

    const/4 p3, 0x4

    goto :goto_10

    :cond_f
    move p3, p0

    :goto_10
    const/4 v0, 0x3

    if-ne p2, v0, :cond_16

    .line 797
    iget p2, p1, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->azPreambleSupported:I

    goto :goto_18

    .line 798
    :cond_16
    iget p2, p1, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->preambleSupported:I

    :goto_18
    if-eqz p3, :cond_21

    and-int v0, p3, p2

    if-nez v0, :cond_21

    shr-int/lit8 p3, p3, 0x1

    goto :goto_18

    :cond_21
    if-eqz p3, :cond_24

    return p3

    .line 807
    :cond_24
    const-string p2, "RTT Preamble="

    invoke-static {p2, p0, p1}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static halToFrameworkChannelBandwidth(I)I
    .registers 2

    .line 0
    const/4 v0, 0x4

    if-eq p0, v0, :cond_1d

    const/16 v0, 0x8

    if-eq p0, v0, :cond_1b

    const/16 v0, 0x10

    if-eq p0, v0, :cond_19

    const/16 v0, 0x20

    if-eq p0, v0, :cond_17

    const/16 v0, 0x40

    if-eq p0, v0, :cond_15

    const/4 p0, -0x1

    return p0

    :cond_15
    const/4 p0, 0x5

    return p0

    :cond_17
    const/4 p0, 0x3

    return p0

    :cond_19
    const/4 p0, 0x2

    return p0

    :cond_1b
    const/4 p0, 0x1

    return p0

    :cond_1d
    const/4 p0, 0x0

    return p0
.end method

.method private halToFrameworkRangingResults([Lcom/android/wifi/x/android/hardware/wifi/RttResult;)Ljava/util/ArrayList;
    .registers 19

    move-object/from16 v1, p1

    .line 263
    const-string v2, "WifiRttControllerAidl"

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 264
    array-length v4, v1

    const/4 v5, 0x0

    move v6, v5

    :goto_c
    if-ge v6, v4, :cond_162

    aget-object v7, v1, v6

    if-nez v7, :cond_16

    move-object/from16 v12, p0

    goto/16 :goto_15e

    .line 266
    :cond_16
    iget-object v0, v7, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->lci:Lcom/android/wifi/x/android/hardware/wifi/WifiInformationElement;

    iget-object v8, v0, Lcom/android/wifi/x/android/hardware/wifi/WifiInformationElement;->data:[B

    .line 267
    iget-object v0, v7, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->lcr:Lcom/android/wifi/x/android/hardware/wifi/WifiInformationElement;

    iget-object v9, v0, Lcom/android/wifi/x/android/hardware/wifi/WifiInformationElement;->data:[B

    const/4 v10, 0x0

    .line 270
    :try_start_1f
    new-instance v0, Landroid/net/wifi/rtt/ResponderLocation;

    invoke-direct {v0, v8, v9}, Landroid/net/wifi/rtt/ResponderLocation;-><init>([B[B)V

    .line 271
    invoke-virtual {v0}, Landroid/net/wifi/rtt/ResponderLocation;->isValid()Z

    move-result v11
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_28} :catch_2d

    if-nez v11, :cond_2b

    goto :goto_3f

    :cond_2b
    move-object v10, v0

    goto :goto_3f

    :catch_2d
    move-exception v0

    .line 276
    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "ResponderLocation: lci/lcr parser failed exception -- "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 278
    :goto_3f
    iget v0, v7, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->successNumber:I

    const/4 v11, 0x1

    if-gt v0, v11, :cond_62

    iget v0, v7, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->distanceSdInMm:I

    if-eqz v0, :cond_62

    move-object/from16 v12, p0

    .line 279
    iget-boolean v0, v12, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_5f

    .line 280
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v13, "postProcessResults: non-zero distance stdev with 0||1 num samples!? result="

    invoke-direct {v0, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 283
    :cond_5f
    iput v5, v7, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->distanceSdInMm:I

    goto :goto_64

    :cond_62
    move-object/from16 v12, p0

    .line 285
    :goto_64
    new-instance v0, Landroid/net/wifi/rtt/RangingResult$Builder;

    invoke-direct {v0}, Landroid/net/wifi/rtt/RangingResult$Builder;-><init>()V

    iget v13, v7, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->status:I

    .line 286
    invoke-static {v13}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->halToFrameworkRttStatus(I)I

    move-result v13

    invoke-virtual {v0, v13}, Landroid/net/wifi/rtt/RangingResult$Builder;->setStatus(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    iget-object v13, v7, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->addr:[B

    .line 287
    invoke-static {v13}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v13

    invoke-virtual {v0, v13}, Landroid/net/wifi/rtt/RangingResult$Builder;->setMacAddress(Landroid/net/MacAddress;)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    iget v13, v7, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->distanceInMm:I

    .line 288
    invoke-virtual {v0, v13}, Landroid/net/wifi/rtt/RangingResult$Builder;->setDistanceMm(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    iget v13, v7, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->distanceSdInMm:I

    .line 289
    invoke-virtual {v0, v13}, Landroid/net/wifi/rtt/RangingResult$Builder;->setDistanceStdDevMm(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    iget v13, v7, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->rssi:I

    div-int/lit8 v13, v13, -0x2

    .line 290
    invoke-virtual {v0, v13}, Landroid/net/wifi/rtt/RangingResult$Builder;->setRssi(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    iget-byte v13, v7, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->numberPerBurstPeer:B

    .line 291
    invoke-virtual {v0, v13}, Landroid/net/wifi/rtt/RangingResult$Builder;->setNumAttemptedMeasurements(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    iget v13, v7, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->successNumber:I

    .line 292
    invoke-virtual {v0, v13}, Landroid/net/wifi/rtt/RangingResult$Builder;->setNumSuccessfulMeasurements(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    .line 293
    invoke-virtual {v0, v8}, Landroid/net/wifi/rtt/RangingResult$Builder;->setLci([B)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    .line 294
    invoke-virtual {v0, v9}, Landroid/net/wifi/rtt/RangingResult$Builder;->setLcr([B)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    .line 295
    invoke-virtual {v0, v10}, Landroid/net/wifi/rtt/RangingResult$Builder;->setUnverifiedResponderLocation(Landroid/net/wifi/rtt/ResponderLocation;)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    iget-wide v8, v7, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->timeStampInUs:J

    const-wide/16 v13, 0x3e8

    div-long/2addr v8, v13

    .line 296
    invoke-virtual {v0, v8, v9}, Landroid/net/wifi/rtt/RangingResult$Builder;->setRangingTimestampMillis(J)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    iget-byte v8, v7, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->retryAfterDuration:B

    mul-int/lit16 v8, v8, 0x80

    .line 298
    invoke-virtual {v0, v8}, Landroid/net/wifi/rtt/RangingResult$Builder;->setRetryAfterDurationMillis(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    iget v8, v7, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->type:I

    const/4 v9, 0x2

    if-ne v8, v9, :cond_c1

    move v8, v11

    goto :goto_c2

    :cond_c1
    move v8, v5

    .line 299
    :goto_c2
    invoke-virtual {v0, v8}, Landroid/net/wifi/rtt/RangingResult$Builder;->set80211mcMeasurement(Z)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    iget v8, v7, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->channelFreqMHz:I

    .line 300
    invoke-virtual {v0, v8}, Landroid/net/wifi/rtt/RangingResult$Builder;->setMeasurementChannelFrequencyMHz(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    iget v8, v7, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->packetBw:I

    .line 301
    invoke-static {v8}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->halToFrameworkChannelBandwidth(I)I

    move-result v8

    invoke-virtual {v0, v8}, Landroid/net/wifi/rtt/RangingResult$Builder;->setMeasurementBandwidth(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    iget v8, v7, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->type:I

    const/4 v10, 0x3

    if-eq v8, v10, :cond_e1

    const/4 v10, 0x4

    if-ne v8, v10, :cond_df

    goto :goto_e1

    :cond_df
    move v8, v5

    goto :goto_e2

    :cond_e1
    :goto_e1
    move v8, v11

    .line 302
    :goto_e2
    invoke-virtual {v0, v8}, Landroid/net/wifi/rtt/RangingResult$Builder;->set80211azNtbMeasurement(Z)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    iget-wide v13, v7, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->ntbMinMeasurementTime:J

    const-wide/16 v15, 0x64

    mul-long/2addr v13, v15

    .line 304
    invoke-virtual {v0, v13, v14}, Landroid/net/wifi/rtt/RangingResult$Builder;->setMinTimeBetweenNtbMeasurementsMicros(J)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    iget-wide v13, v7, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->ntbMaxMeasurementTime:J

    const-wide/16 v15, 0x2710

    mul-long/2addr v13, v15

    .line 306
    invoke-virtual {v0, v13, v14}, Landroid/net/wifi/rtt/RangingResult$Builder;->setMaxTimeBetweenNtbMeasurementsMicros(J)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    iget-byte v8, v7, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->i2rTxLtfRepetitionCount:B

    .line 308
    invoke-virtual {v0, v8}, Landroid/net/wifi/rtt/RangingResult$Builder;->set80211azInitiatorTxLtfRepetitionsCount(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    iget-byte v8, v7, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->r2iTxLtfRepetitionCount:B

    .line 309
    invoke-virtual {v0, v8}, Landroid/net/wifi/rtt/RangingResult$Builder;->set80211azResponderTxLtfRepetitionsCount(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    iget-byte v8, v7, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->numTxSpatialStreams:B

    .line 310
    invoke-virtual {v0, v8}, Landroid/net/wifi/rtt/RangingResult$Builder;->set80211azNumberOfTxSpatialStreams(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    iget-byte v8, v7, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->numRxSpatialStreams:B

    .line 311
    invoke-virtual {v0, v8}, Landroid/net/wifi/rtt/RangingResult$Builder;->set80211azNumberOfRxSpatialStreams(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    iget-wide v13, v7, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->pasnComebackAfterMillis:J

    .line 312
    invoke-virtual {v0, v13, v14}, Landroid/net/wifi/rtt/RangingResult$Builder;->setPasnComebackAfterMillis(J)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    iget-wide v13, v7, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->baseAkm:J

    const-wide/16 v15, -0x2

    and-long/2addr v13, v15

    const-wide/16 v15, 0x0

    cmp-long v8, v13, v15

    if-eqz v8, :cond_122

    goto :goto_123

    :cond_122
    move v11, v5

    .line 313
    :goto_123
    invoke-virtual {v0, v11}, Landroid/net/wifi/rtt/RangingResult$Builder;->setRangingAuthenticated(Z)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    iget-boolean v8, v7, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->isRangingFrameProtectionEnabled:Z

    .line 314
    invoke-virtual {v0, v8}, Landroid/net/wifi/rtt/RangingResult$Builder;->setRangingFrameProtected(Z)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    iget-boolean v8, v7, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->isSecureLtfEnabled:Z

    .line 315
    invoke-virtual {v0, v8}, Landroid/net/wifi/rtt/RangingResult$Builder;->setSecureHeLtfEnabled(Z)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    iget v8, v7, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->secureHeLtfProtocolVersion:I

    .line 316
    invoke-virtual {v0, v8}, Landroid/net/wifi/rtt/RangingResult$Builder;->setSecureHeLtfProtocolVersion(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v0

    .line 318
    iget-object v8, v7, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->pasnComebackCookie:[B

    if-eqz v8, :cond_140

    .line 319
    invoke-virtual {v0, v8}, Landroid/net/wifi/rtt/RangingResult$Builder;->setPasnComebackCookie([B)Landroid/net/wifi/rtt/RangingResult$Builder;

    .line 322
    :cond_140
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v8

    if-eqz v8, :cond_157

    invoke-static {v9}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->isServiceVersionAtLeast(I)Z

    move-result v8

    if-eqz v8, :cond_157

    iget-object v7, v7, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    if-eqz v7, :cond_157

    .line 325
    invoke-static {v7}, Lcom/android/server/wifi/util/HalAidlUtil;->halToFrameworkOuiKeyedDataList([Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;)Ljava/util/List;

    move-result-object v7

    .line 324
    invoke-virtual {v0, v7}, Landroid/net/wifi/rtt/RangingResult$Builder;->setVendorData(Ljava/util/List;)Landroid/net/wifi/rtt/RangingResult$Builder;

    .line 327
    :cond_157
    invoke-virtual {v0}, Landroid/net/wifi/rtt/RangingResult$Builder;->build()Landroid/net/wifi/rtt/RangingResult;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_15e
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_c

    :cond_162
    return-object v3
.end method

.method public static halToFrameworkRttStatus(I)I
    .registers 3

    packed-switch p0, :pswitch_data_40

    .line 392
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unrecognized RttStatus: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiRttControllerAidl"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :pswitch_18
    const/16 p0, 0xf

    return p0

    :pswitch_1b
    const/16 p0, 0xe

    return p0

    :pswitch_1e
    const/16 p0, 0xd

    return p0

    :pswitch_21
    const/16 p0, 0xc

    return p0

    :pswitch_24
    const/16 p0, 0xb

    return p0

    :pswitch_27
    const/16 p0, 0xa

    return p0

    :pswitch_2a
    const/16 p0, 0x9

    return p0

    :pswitch_2d
    const/16 p0, 0x8

    return p0

    :pswitch_30
    const/4 p0, 0x7

    return p0

    :pswitch_32
    const/4 p0, 0x6

    return p0

    :pswitch_34
    const/4 p0, 0x5

    return p0

    :pswitch_36
    const/4 p0, 0x4

    return p0

    :pswitch_38
    const/4 p0, 0x3

    return p0

    :pswitch_3a
    const/4 p0, 0x2

    return p0

    :pswitch_3c
    const/4 p0, 0x1

    return p0

    :pswitch_3e
    const/4 p0, 0x0

    return p0

    :pswitch_data_40
    .packed-switch 0x0
        :pswitch_3e
        :pswitch_3c
        :pswitch_3a
        :pswitch_38
        :pswitch_36
        :pswitch_34
        :pswitch_32
        :pswitch_30
        :pswitch_2d
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
    .end packed-switch
.end method

.method private handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x0

    .line 828
    iput-object v0, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mWifiRttController:Lcom/android/wifi/x/android/hardware/wifi/IWifiRttController;

    .line 829
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with remote exception: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiRttControllerAidl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V
    .registers 3

    .line 833
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with service-specific exception: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiRttControllerAidl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private updateRttCapabilities()V
    .registers 5

    .line 399
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mRttCapabilities:Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    if-eqz v0, :cond_5

    goto :goto_36

    .line 400
    :cond_5
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiRttControllerAidl"

    const-string v2, "updateRttCapabilities"

    if-eqz v0, :cond_10

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 403
    :cond_10
    :try_start_10
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mWifiRttController:Lcom/android/wifi/x/android/hardware/wifi/IWifiRttController;

    invoke-interface {v0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiRttController;->getCapabilities()Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;

    move-result-object v0

    .line 404
    new-instance v3, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    invoke-direct {v3, v0}, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;-><init>(Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;)V

    iput-object v3, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mRttCapabilities:Lcom/android/server/wifi/hal/WifiRttController$Capabilities;
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1d} :catch_20
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_1d} :catch_1e

    goto :goto_29

    :catch_1e
    move-exception v0

    goto :goto_22

    :catch_20
    move-exception v0

    goto :goto_26

    .line 408
    :goto_22
    invoke-direct {p0, v0, v2}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_29

    .line 406
    :goto_26
    invoke-direct {p0, v0, v2}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 411
    :goto_29
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mRttCapabilities:Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    if-eqz p0, :cond_36

    iget-boolean p0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->rttFtmSupported:Z

    if-nez p0, :cond_36

    .line 412
    const-string p0, "Firmware indicates RTT is not supported - but device supports RTT - ignored!?"

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    :cond_36
    :goto_36
    return-void
.end method

.method private static upgradeTo80211AzNtbSecureRanging(Lcom/android/wifi/x/android/hardware/wifi/RttConfig;Landroid/net/wifi/rtt/SecureRangingConfig;Lcom/android/server/wifi/hal/WifiRttController$Capabilities;I)V
    .registers 11

    if-eqz p0, :cond_a3

    if-eqz p1, :cond_a3

    if-nez p2, :cond_8

    goto/16 :goto_a3

    .line 534
    :cond_8
    iget-boolean v0, p2, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->ntbInitiatorSupported:Z

    if-nez v0, :cond_e

    goto/16 :goto_a3

    .line 538
    :cond_e
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->type:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_15

    goto/16 :goto_a3

    :cond_15
    if-nez p3, :cond_19

    goto/16 :goto_a3

    .line 546
    :cond_19
    iget-boolean v0, p2, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->rangingFrameProtectionSupported:Z

    if-nez v0, :cond_23

    iget-boolean v0, p2, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->secureHeLtfSupported:Z

    if-nez v0, :cond_23

    goto/16 :goto_a3

    .line 550
    :cond_23
    invoke-virtual {p1}, Landroid/net/wifi/rtt/SecureRangingConfig;->getPasnConfig()Landroid/net/wifi/rtt/PasnConfig;

    move-result-object v0

    .line 551
    invoke-virtual {v0}, Landroid/net/wifi/rtt/PasnConfig;->getBaseAkms()I

    move-result v1

    iget v2, p2, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->akmsSupported:I

    invoke-static {v1, v2}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->getBestBaseAkm(II)I

    move-result v1

    .line 553
    invoke-virtual {v0}, Landroid/net/wifi/rtt/PasnConfig;->getCiphers()I

    move-result v2

    iget v3, p2, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->cipherSuitesSupported:I

    invoke-static {v2, v3}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->getBestCipherSuite(II)I

    move-result v2

    if-eqz v1, :cond_9c

    if-nez v2, :cond_40

    goto :goto_9c

    .line 560
    :cond_40
    new-instance v3, Lcom/android/wifi/x/android/hardware/wifi/RttSecureConfig;

    invoke-direct {v3}, Lcom/android/wifi/x/android/hardware/wifi/RttSecureConfig;-><init>()V

    iput-object v3, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->secureConfig:Lcom/android/wifi/x/android/hardware/wifi/RttSecureConfig;

    .line 562
    invoke-virtual {p1}, Landroid/net/wifi/rtt/SecureRangingConfig;->isSecureHeLtfEnabled()Z

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_55

    iget-boolean v4, p2, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->secureHeLtfSupported:Z

    if-eqz v4, :cond_55

    move v4, v6

    goto :goto_56

    :cond_55
    move v4, v5

    :goto_56
    iput-boolean v4, v3, Lcom/android/wifi/x/android/hardware/wifi/RttSecureConfig;->enableSecureHeLtf:Z

    .line 563
    iget-object v3, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->secureConfig:Lcom/android/wifi/x/android/hardware/wifi/RttSecureConfig;

    .line 564
    invoke-virtual {p1}, Landroid/net/wifi/rtt/SecureRangingConfig;->isRangingFrameProtectionEnabled()Z

    move-result p1

    if-eqz p1, :cond_65

    iget-boolean p1, p2, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->rangingFrameProtectionSupported:Z

    if-eqz p1, :cond_65

    move v5, v6

    :cond_65
    iput-boolean v5, v3, Lcom/android/wifi/x/android/hardware/wifi/RttSecureConfig;->enableRangingFrameProtection:Z

    .line 566
    iget-object p1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->secureConfig:Lcom/android/wifi/x/android/hardware/wifi/RttSecureConfig;

    new-instance p2, Lcom/android/wifi/x/android/hardware/wifi/PasnConfig;

    invoke-direct {p2}, Lcom/android/wifi/x/android/hardware/wifi/PasnConfig;-><init>()V

    iput-object p2, p1, Lcom/android/wifi/x/android/hardware/wifi/RttSecureConfig;->pasnConfig:Lcom/android/wifi/x/android/hardware/wifi/PasnConfig;

    .line 567
    invoke-virtual {v0}, Landroid/net/wifi/rtt/PasnConfig;->getPassword()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_83

    .line 569
    iget-object p2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->secureConfig:Lcom/android/wifi/x/android/hardware/wifi/RttSecureConfig;

    iget-object p2, p2, Lcom/android/wifi/x/android/hardware/wifi/RttSecureConfig;->pasnConfig:Lcom/android/wifi/x/android/hardware/wifi/PasnConfig;

    sget-object p3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    iput-object p1, p2, Lcom/android/wifi/x/android/hardware/wifi/PasnConfig;->passphrase:[B

    goto :goto_88

    :cond_83
    if-ne p3, v6, :cond_88

    if-eq v1, v6, :cond_88

    move v1, v6

    .line 577
    :cond_88
    :goto_88
    iget-object p1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->secureConfig:Lcom/android/wifi/x/android/hardware/wifi/RttSecureConfig;

    iget-object p2, p1, Lcom/android/wifi/x/android/hardware/wifi/RttSecureConfig;->pasnConfig:Lcom/android/wifi/x/android/hardware/wifi/PasnConfig;

    int-to-long v3, v1

    iput-wide v3, p2, Lcom/android/wifi/x/android/hardware/wifi/PasnConfig;->baseAkm:J

    int-to-long v1, v2

    .line 578
    iput-wide v1, p2, Lcom/android/wifi/x/android/hardware/wifi/PasnConfig;->cipherSuite:J

    .line 579
    invoke-virtual {v0}, Landroid/net/wifi/rtt/PasnConfig;->getPasnComebackCookie()[B

    move-result-object p2

    iput-object p2, p1, Lcom/android/wifi/x/android/hardware/wifi/RttSecureConfig;->pasnComebackCookie:[B

    const/4 p1, 0x4

    .line 581
    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->type:I

    return-void

    .line 557
    :cond_9c
    :goto_9c
    const-string p0, "WifiRttControllerAidl"

    const-string p1, "AKM/CIPHERS not compatible, skip secure ranging"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a3
    :goto_a3
    return-void
.end method

.method private static validateBwAndPreambleCombination(II)V
    .registers 5

    const/4 v0, 0x4

    if-gt p0, v0, :cond_4

    goto :goto_1b

    :cond_4
    const/16 v1, 0x8

    if-ne p0, v1, :cond_c

    const/4 v1, 0x2

    if-lt p1, v1, :cond_c

    goto :goto_1b

    :cond_c
    const/16 v1, 0x10

    const/16 v2, 0x40

    if-ne p0, v2, :cond_15

    if-ne p1, v1, :cond_15

    goto :goto_1b

    :cond_15
    if-lt p0, v1, :cond_1c

    if-ge p0, v2, :cond_1c

    if-lt p1, v0, :cond_1c

    :goto_1b
    return-void

    .line 653
    :cond_1c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "bw and preamble combination is invalid, bw: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " preamble: "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public dump(Ljava/io/PrintWriter;)V
    .registers 4

    .line 226
    const-string v0, "WifiRttController:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 227
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mIWifiRttController: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mWifiRttController:Lcom/android/wifi/x/android/hardware/wifi/IWifiRttController;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 228
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mRttCapabilities: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mRttCapabilities:Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 3

    .line 106
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 107
    :try_start_3
    iput-boolean p1, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mVerboseLoggingEnabled:Z

    .line 108
    monitor-exit v0

    return-void

    :catchall_7
    move-exception p0

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public getRttCapabilities()Lcom/android/server/wifi/hal/WifiRttController$Capabilities;
    .registers 2

    .line 152
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 153
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mRttCapabilities:Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    monitor-exit v0

    return-object p0

    :catchall_7
    move-exception p0

    .line 154
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public rangeCancel(ILjava/util/List;)Z
    .registers 9

    .line 199
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 200
    :try_start_3
    const-string v1, "rangeCancel"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_4c

    .line 203
    :cond_10
    :try_start_10
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Lcom/android/wifi/x/android/hardware/wifi/MacAddress;

    move v3, v2

    .line 204
    :goto_17
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_37

    .line 205
    new-instance v4, Lcom/android/wifi/x/android/hardware/wifi/MacAddress;

    invoke-direct {v4}, Lcom/android/wifi/x/android/hardware/wifi/MacAddress;-><init>()V

    .line 207
    invoke-interface {p2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/MacAddress;

    invoke-virtual {v5}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object v5

    iput-object v5, v4, Lcom/android/wifi/x/android/hardware/wifi/MacAddress;->data:[B

    .line 208
    aput-object v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    :catch_33
    move-exception p1

    goto :goto_3f

    :catch_35
    move-exception p1

    goto :goto_45

    .line 210
    :cond_37
    iget-object p2, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mWifiRttController:Lcom/android/wifi/x/android/hardware/wifi/IWifiRttController;

    invoke-interface {p2, p1, v1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiRttController;->rangeCancel(I[Lcom/android/wifi/x/android/hardware/wifi/MacAddress;)V
    :try_end_3c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_3c} :catch_35
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_3c} :catch_33
    .catchall {:try_start_10 .. :try_end_3c} :catchall_e

    const/4 p0, 0x1

    .line 211
    :try_start_3d
    monitor-exit v0

    return p0

    .line 215
    :goto_3f
    const-string p2, "rangeCancel"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_4a

    .line 213
    :goto_45
    const-string p2, "rangeCancel"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 217
    :goto_4a
    monitor-exit v0

    return v2

    .line 218
    :goto_4c
    monitor-exit v0
    :try_end_4d
    .catchall {:try_start_3d .. :try_end_4d} :catchall_e

    throw p0
.end method

.method public rangeRequest(ILandroid/net/wifi/rtt/RangingRequest;)Z
    .registers 8

    .line 162
    const-string v0, "rangeRequest: cmdId="

    .line 163
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 164
    :try_start_5
    const-string v2, "rangeRequest"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_12

    monitor-exit v1

    return v3

    :catchall_10
    move-exception p0

    goto :goto_7e

    .line 165
    :cond_12
    iget-boolean v2, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_3d

    .line 166
    const-string v2, "WifiRttControllerAidl"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", # of requests="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p2, Landroid/net/wifi/rtt/RangingRequest;->mRttPeers:Ljava/util/List;

    .line 167
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", request="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 166
    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 170
    :cond_3d
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->updateRttCapabilities()V
    :try_end_40
    .catchall {:try_start_5 .. :try_end_40} :catchall_10

    .line 172
    :try_start_40
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mRttCapabilities:Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    .line 173
    invoke-static {p2, v0}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->convertRangingRequestToRttConfigs(Landroid/net/wifi/rtt/RangingRequest;Lcom/android/server/wifi/hal/WifiRttController$Capabilities;)[Lcom/android/wifi/x/android/hardware/wifi/RttConfig;

    move-result-object p2

    if-nez p2, :cond_55

    .line 175
    const-string p1, "WifiRttControllerAidl"

    const-string p2, "rangeRequest received invalid request parameters"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4f
    .catch Landroid/os/RemoteException; {:try_start_40 .. :try_end_4f} :catch_53
    .catch Landroid/os/ServiceSpecificException; {:try_start_40 .. :try_end_4f} :catch_51
    .catchall {:try_start_40 .. :try_end_4f} :catchall_10

    .line 176
    :try_start_4f
    monitor-exit v1
    :try_end_50
    .catchall {:try_start_4f .. :try_end_50} :catchall_10

    return v3

    :catch_51
    move-exception p1

    goto :goto_71

    :catch_53
    move-exception p1

    goto :goto_77

    .line 177
    :cond_55
    :try_start_55
    array-length v0, p2

    const/4 v2, 0x1

    if-nez v0, :cond_6a

    .line 178
    const-string p2, "WifiRttControllerAidl"

    const-string v0, "rangeRequest invalidated all requests"

    invoke-static {p2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->dispatchOnRangingResults(ILjava/util/List;)V
    :try_end_68
    .catch Landroid/os/RemoteException; {:try_start_55 .. :try_end_68} :catch_53
    .catch Landroid/os/ServiceSpecificException; {:try_start_55 .. :try_end_68} :catch_51
    .catchall {:try_start_55 .. :try_end_68} :catchall_10

    .line 180
    :try_start_68
    monitor-exit v1
    :try_end_69
    .catchall {:try_start_68 .. :try_end_69} :catchall_10

    return v2

    .line 182
    :cond_6a
    :try_start_6a
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mWifiRttController:Lcom/android/wifi/x/android/hardware/wifi/IWifiRttController;

    invoke-interface {v0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiRttController;->rangeRequest(I[Lcom/android/wifi/x/android/hardware/wifi/RttConfig;)V
    :try_end_6f
    .catch Landroid/os/RemoteException; {:try_start_6a .. :try_end_6f} :catch_53
    .catch Landroid/os/ServiceSpecificException; {:try_start_6a .. :try_end_6f} :catch_51
    .catchall {:try_start_6a .. :try_end_6f} :catchall_10

    .line 183
    :try_start_6f
    monitor-exit v1

    return v2

    .line 187
    :goto_71
    const-string p2, "rangeRequest"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_7c

    .line 185
    :goto_77
    const-string p2, "rangeRequest"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 189
    :goto_7c
    monitor-exit v1

    return v3

    .line 190
    :goto_7e
    monitor-exit v1
    :try_end_7f
    .catchall {:try_start_6f .. :try_end_7f} :catchall_10

    throw p0
.end method

.method public registerRangingResultsCallback(Lcom/android/server/wifi/hal/WifiRttController$RttControllerRangingResultsCallback;)V
    .registers 3

    .line 118
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 119
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mRangingResultsCallbacks:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_15

    .line 120
    const-string p0, "WifiRttControllerAidl"

    const-string p1, "Ranging results callback was already registered"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_15

    :catchall_13
    move-exception p0

    goto :goto_17

    .line 122
    :cond_15
    :goto_15
    monitor-exit v0

    return-void

    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_13

    throw p0
.end method

.method public setup()Z
    .registers 5

    .line 86
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 87
    :try_start_3
    const-string v1, "setup"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_2e

    .line 89
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mWifiRttController:Lcom/android/wifi/x/android/hardware/wifi/IWifiRttController;

    iget-object v3, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mHalCallback:Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl$WifiRttControllerEventCallback;

    invoke-interface {v1, v3}, Lcom/android/wifi/x/android/hardware/wifi/IWifiRttController;->registerEventCallback(Lcom/android/wifi/x/android/hardware/wifi/IWifiRttControllerEventCallback;)V
    :try_end_17
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_17} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_17} :catch_18
    .catchall {:try_start_10 .. :try_end_17} :catchall_e

    goto :goto_21

    :catch_18
    move-exception v1

    goto :goto_1c

    :catch_1a
    move-exception v1

    goto :goto_27

    .line 94
    :goto_1c
    :try_start_1c
    const-string v2, "setup"

    invoke-direct {p0, v1, v2}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    .line 96
    :goto_21
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->updateRttCapabilities()V

    .line 97
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    .line 91
    :goto_27
    const-string v3, "setup"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 92
    monitor-exit v0

    return v2

    .line 98
    :goto_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_1c .. :try_end_2f} :catchall_e

    throw p0
.end method

.method public validate()Z
    .registers 5

    .line 131
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 132
    :try_start_3
    const-string v1, "validate"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 135
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->mWifiRttController:Lcom/android/wifi/x/android/hardware/wifi/IWifiRttController;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiRttController;->getBoundIface()Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 136
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception v1

    goto :goto_1c

    :catch_1a
    move-exception v1

    goto :goto_22

    .line 140
    :goto_1c
    const-string v3, "validate"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 138
    :goto_22
    const-string v3, "validate"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 142
    :goto_27
    monitor-exit v0

    return v2

    .line 143
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method
