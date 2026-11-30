.class public Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;
.super Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback$Stub;
.source "WifiNanIfaceCallbackAidlImpl.java"


# instance fields
.field private mVerboseLoggingEnabled:Z

.field private final mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;)V
    .registers 2

    .line 97
    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback$Stub;-><init>()V

    .line 98
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    return-void
.end method

.method private checkFrameworkCallback()Z
    .registers 3

    .line 888
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    const/4 v0, 0x0

    const-string v1, "WifiNanIfaceCallbackAidlImpl"

    if-nez p0, :cond_d

    .line 889
    const-string p0, "mWifiNanIface is null"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 891
    :cond_d
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    if-nez p0, :cond_19

    .line 892
    const-string p0, "Framework callback is null"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    :cond_19
    const/4 p0, 0x1

    return p0
.end method

.method private convertAidlBootstrappingResponseCodeToFramework(I)I
    .registers 3

    if-eqz p1, :cond_11

    const/4 p0, 0x1

    if-eq p1, p0, :cond_10

    const/4 p0, 0x2

    if-eq p1, p0, :cond_10

    .line 732
    const-string p0, "WifiNanIfaceCallbackAidlImpl"

    const-string v0, "unknown bootstrapping response code"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return p1

    :cond_10
    return p0

    :cond_11
    const/4 p0, 0x0

    return p0
.end method

.method private convertHalChannelInfo([Lcom/android/wifi/x/android/hardware/wifi/NanDataPathChannelInfo;)Ljava/util/List;
    .registers 8

    .line 875
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    if-nez p1, :cond_9

    const/4 p0, 0x0

    return-object p0

    .line 879
    :cond_9
    array-length v0, p1

    const/4 v1, 0x0

    :goto_b
    if-ge v1, v0, :cond_24

    aget-object v2, p1, v1

    .line 880
    new-instance v3, Landroid/net/wifi/aware/WifiAwareChannelInfo;

    iget v4, v2, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathChannelInfo;->channelFreq:I

    iget v5, v2, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathChannelInfo;->channelBandwidth:I

    .line 881
    invoke-static {v5}, Lcom/android/server/wifi/util/HalAidlUtil;->getChannelBandwidthFromHal(I)I

    move-result v5

    iget v2, v2, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathChannelInfo;->numSpatialStreams:I

    invoke-direct {v3, v4, v5, v2}, Landroid/net/wifi/aware/WifiAwareChannelInfo;-><init>(III)V

    .line 880
    invoke-interface {p0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    :cond_24
    return-object p0
.end method

.method private convertToFrameworkRangingResults([Lcom/android/wifi/x/android/hardware/wifi/RttResult;)Ljava/util/ArrayList;
    .registers 14

    .line 899
    const-string v0, "WifiNanIfaceCallbackAidlImpl"

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 900
    array-length v2, p1

    const/4 v3, 0x0

    move v4, v3

    :goto_a
    if-ge v4, v2, :cond_d5

    aget-object v5, p1, v4

    if-nez v5, :cond_12

    goto/16 :goto_d1

    .line 902
    :cond_12
    iget-object v6, v5, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->lci:Lcom/android/wifi/x/android/hardware/wifi/WifiInformationElement;

    iget-object v6, v6, Lcom/android/wifi/x/android/hardware/wifi/WifiInformationElement;->data:[B

    .line 903
    iget-object v7, v5, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->lcr:Lcom/android/wifi/x/android/hardware/wifi/WifiInformationElement;

    iget-object v7, v7, Lcom/android/wifi/x/android/hardware/wifi/WifiInformationElement;->data:[B

    const/4 v8, 0x0

    .line 906
    :try_start_1b
    new-instance v9, Landroid/net/wifi/rtt/ResponderLocation;

    invoke-direct {v9, v6, v7}, Landroid/net/wifi/rtt/ResponderLocation;-><init>([B[B)V

    .line 907
    invoke-virtual {v9}, Landroid/net/wifi/rtt/ResponderLocation;->isValid()Z

    move-result v6
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_24} :catch_29

    if-nez v6, :cond_27

    goto :goto_3b

    :cond_27
    move-object v8, v9

    goto :goto_3b

    :catch_29
    move-exception v6

    .line 912
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v9, "ResponderLocation: lci/lcr parser failed exception -- "

    invoke-direct {v7, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 914
    :goto_3b
    iget v6, v5, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->successNumber:I

    const/4 v7, 0x1

    if-gt v6, v7, :cond_5b

    iget v6, v5, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->distanceSdInMm:I

    if-eqz v6, :cond_5b

    .line 915
    iget-boolean v6, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v6, :cond_59

    .line 916
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v9, "postProcessResults: non-zero distance stdev with 0||1 num samples!? result="

    invoke-direct {v6, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 919
    :cond_59
    iput v3, v5, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->distanceSdInMm:I

    .line 921
    :cond_5b
    new-instance v6, Landroid/net/wifi/rtt/RangingResult$Builder;

    invoke-direct {v6}, Landroid/net/wifi/rtt/RangingResult$Builder;-><init>()V

    iget v9, v5, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->status:I

    .line 922
    invoke-static {v9}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->halToFrameworkRttStatus(I)I

    move-result v9

    invoke-virtual {v6, v9}, Landroid/net/wifi/rtt/RangingResult$Builder;->setStatus(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v6

    iget-object v9, v5, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->addr:[B

    .line 923
    invoke-static {v9}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v9

    invoke-virtual {v6, v9}, Landroid/net/wifi/rtt/RangingResult$Builder;->setMacAddress(Landroid/net/MacAddress;)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v6

    iget v9, v5, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->distanceInMm:I

    .line 924
    invoke-virtual {v6, v9}, Landroid/net/wifi/rtt/RangingResult$Builder;->setDistanceMm(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v6

    iget v9, v5, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->distanceSdInMm:I

    .line 925
    invoke-virtual {v6, v9}, Landroid/net/wifi/rtt/RangingResult$Builder;->setDistanceStdDevMm(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v6

    iget v9, v5, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->rssi:I

    div-int/lit8 v9, v9, -0x2

    .line 926
    invoke-virtual {v6, v9}, Landroid/net/wifi/rtt/RangingResult$Builder;->setRssi(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v6

    iget-byte v9, v5, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->numberPerBurstPeer:B

    .line 927
    invoke-virtual {v6, v9}, Landroid/net/wifi/rtt/RangingResult$Builder;->setNumAttemptedMeasurements(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v6

    iget v9, v5, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->successNumber:I

    .line 928
    invoke-virtual {v6, v9}, Landroid/net/wifi/rtt/RangingResult$Builder;->setNumSuccessfulMeasurements(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v6

    .line 929
    invoke-virtual {v6, v8}, Landroid/net/wifi/rtt/RangingResult$Builder;->setUnverifiedResponderLocation(Landroid/net/wifi/rtt/ResponderLocation;)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v6

    iget-wide v8, v5, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->timeStampInUs:J

    const-wide/16 v10, 0x3e8

    div-long/2addr v8, v10

    .line 930
    invoke-virtual {v6, v8, v9}, Landroid/net/wifi/rtt/RangingResult$Builder;->setRangingTimestampMillis(J)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v6

    iget v8, v5, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->type:I

    const/4 v9, 0x2

    if-ne v8, v9, :cond_a7

    goto :goto_a8

    :cond_a7
    move v7, v3

    .line 932
    :goto_a8
    invoke-virtual {v6, v7}, Landroid/net/wifi/rtt/RangingResult$Builder;->set80211mcMeasurement(Z)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v6

    .line 933
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v7

    if-eqz v7, :cond_c3

    invoke-static {v9}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->isServiceVersionAtLeast(I)Z

    move-result v7

    if-eqz v7, :cond_c3

    iget-object v7, v5, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    if-eqz v7, :cond_c3

    .line 936
    invoke-static {v7}, Lcom/android/server/wifi/util/HalAidlUtil;->halToFrameworkOuiKeyedDataList([Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;)Ljava/util/List;

    move-result-object v7

    .line 935
    invoke-virtual {v6, v7}, Landroid/net/wifi/rtt/RangingResult$Builder;->setVendorData(Ljava/util/List;)Landroid/net/wifi/rtt/RangingResult$Builder;

    .line 939
    :cond_c3
    iget-byte v5, v5, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->retryAfterDuration:B

    mul-int/lit16 v5, v5, 0x80

    invoke-virtual {v6, v5}, Landroid/net/wifi/rtt/RangingResult$Builder;->setRetryAfterDurationMillis(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    .line 940
    invoke-virtual {v6}, Landroid/net/wifi/rtt/RangingResult$Builder;->build()Landroid/net/wifi/rtt/RangingResult;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_d1
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_a

    :cond_d5
    return-object v1
.end method

.method private static createPairingSecurityAssociationInfo(Lcom/android/wifi/x/android/hardware/wifi/NpkSecurityAssociation;)Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;
    .registers 7

    .line 683
    new-instance v0, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;

    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NpkSecurityAssociation;->peerNanIdentityKey:[B

    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NpkSecurityAssociation;->localNanIdentityKey:[B

    iget-object v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NpkSecurityAssociation;->npk:[B

    iget v4, p0, Lcom/android/wifi/x/android/hardware/wifi/NpkSecurityAssociation;->akm:I

    .line 685
    invoke-static {v4}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->createPublicPairingAkm(I)I

    move-result v4

    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NpkSecurityAssociation;->cipherType:I

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->toPublicPairingCipherSuites(I)I

    move-result v5

    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;-><init>([B[B[BII)V

    return-object v0
.end method

.method private static createPublicPairingAkm(I)I
    .registers 3

    if-eqz p0, :cond_e

    const/4 v0, 0x1

    if-eq p0, v0, :cond_d

    .line 695
    const-string v0, "WifiNanIfaceCallbackAidlImpl"

    const-string v1, "unknown pairing AKM"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return p0

    :cond_d
    return v0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method private createPublicPairingConfig(Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfig;I)Landroid/net/wifi/aware/AwarePairingConfig;
    .registers 9

    .line 484
    new-instance v0, Landroid/net/wifi/aware/AwarePairingConfig;

    iget-boolean v1, p1, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfig;->enablePairingSetup:Z

    iget-boolean v2, p1, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfig;->enablePairingCache:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfig;->enablePairingVerification:Z

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfig;->supportedBootstrappingMethods:I

    .line 487
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->toBootStrappingMethods(I)I

    move-result v4

    .line 488
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->toPublicPairingCipherSuites(I)I

    move-result v5

    invoke-direct/range {v0 .. v5}, Landroid/net/wifi/aware/AwarePairingConfig;-><init>(ZZZII)V

    return-object v0
.end method

.method private static pairingRequestTypeFromAidl(I)I
    .registers 1

    .line 0
    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    const/4 p0, 0x1

    return p0
.end method

.method private static statusString(Lcom/android/wifi/x/android/hardware/wifi/NanStatus;)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_5

    .line 862
    const-string p0, "status=null"

    return-object p0

    .line 864
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 865
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->description:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 866
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private toBootStrappingMethods(I)I
    .registers 3

    .line 0
    and-int/lit8 p0, p1, 0x1

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    goto :goto_7

    :cond_6
    const/4 p0, 0x0

    :goto_7
    and-int/lit8 v0, p1, 0x2

    if-eqz v0, :cond_d

    or-int/lit8 p0, p0, 0x2

    :cond_d
    and-int/lit8 v0, p1, 0x4

    if-eqz v0, :cond_13

    or-int/lit8 p0, p0, 0x4

    :cond_13
    and-int/lit8 v0, p1, 0x8

    if-eqz v0, :cond_19

    or-int/lit8 p0, p0, 0x8

    :cond_19
    and-int/lit8 v0, p1, 0x10

    if-eqz v0, :cond_1f

    or-int/lit8 p0, p0, 0x10

    :cond_1f
    and-int/lit8 v0, p1, 0x20

    if-eqz v0, :cond_25

    or-int/lit8 p0, p0, 0x20

    :cond_25
    and-int/lit8 v0, p1, 0x40

    if-eqz v0, :cond_2b

    or-int/lit8 p0, p0, 0x40

    :cond_2b
    and-int/lit16 v0, p1, 0x80

    if-eqz v0, :cond_31

    or-int/lit16 p0, p0, 0x80

    :cond_31
    and-int/lit16 v0, p1, 0x100

    if-eqz v0, :cond_37

    or-int/lit16 p0, p0, 0x100

    :cond_37
    and-int/lit16 v0, p1, 0x4000

    if-eqz v0, :cond_3d

    or-int/lit16 p0, p0, 0x4000

    :cond_3d
    const v0, 0x8000

    and-int/2addr p1, v0

    if-eqz p1, :cond_44

    or-int/2addr p0, v0

    :cond_44
    return p0
.end method

.method private toFrameworkCapability(Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;)Lcom/android/server/wifi/aware/Capabilities;
    .registers 3

    .line 747
    new-instance p0, Lcom/android/server/wifi/aware/Capabilities;

    invoke-direct {p0}, Lcom/android/server/wifi/aware/Capabilities;-><init>()V

    .line 748
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxConcurrentClusters:I

    iput v0, p0, Lcom/android/server/wifi/aware/Capabilities;->maxConcurrentAwareClusters:I

    .line 749
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxPublishes:I

    iput v0, p0, Lcom/android/server/wifi/aware/Capabilities;->maxPublishes:I

    .line 750
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxSubscribes:I

    iput v0, p0, Lcom/android/server/wifi/aware/Capabilities;->maxSubscribes:I

    .line 751
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxServiceNameLen:I

    iput v0, p0, Lcom/android/server/wifi/aware/Capabilities;->maxServiceNameLen:I

    .line 752
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxMatchFilterLen:I

    iput v0, p0, Lcom/android/server/wifi/aware/Capabilities;->maxMatchFilterLen:I

    .line 753
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxTotalMatchFilterLen:I

    iput v0, p0, Lcom/android/server/wifi/aware/Capabilities;->maxTotalMatchFilterLen:I

    .line 754
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxServiceSpecificInfoLen:I

    iput v0, p0, Lcom/android/server/wifi/aware/Capabilities;->maxServiceSpecificInfoLen:I

    .line 756
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxExtendedServiceSpecificInfoLen:I

    iput v0, p0, Lcom/android/server/wifi/aware/Capabilities;->maxExtendedServiceSpecificInfoLen:I

    .line 758
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxNdiInterfaces:I

    iput v0, p0, Lcom/android/server/wifi/aware/Capabilities;->maxNdiInterfaces:I

    .line 759
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxNdpSessions:I

    iput v0, p0, Lcom/android/server/wifi/aware/Capabilities;->maxNdpSessions:I

    .line 760
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxAppInfoLen:I

    iput v0, p0, Lcom/android/server/wifi/aware/Capabilities;->maxAppInfoLen:I

    .line 761
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxQueuedTransmitFollowupMsgs:I

    iput v0, p0, Lcom/android/server/wifi/aware/Capabilities;->maxQueuedTransmitMessages:I

    .line 763
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxSubscribeInterfaceAddresses:I

    iput v0, p0, Lcom/android/server/wifi/aware/Capabilities;->maxSubscribeInterfaceAddresses:I

    .line 765
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->supportedCipherSuites:I

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->toPublicDataPathCipherSuites(I)I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/aware/Capabilities;->supportedDataPathCipherSuites:I

    .line 767
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->supportedCipherSuites:I

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->toPublicPairingCipherSuites(I)I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/aware/Capabilities;->supportedPairingCipherSuites:I

    .line 769
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->instantCommunicationModeSupportFlag:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/aware/Capabilities;->isInstantCommunicationModeSupported:Z

    .line 771
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->supportsPairing:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/aware/Capabilities;->isNanPairingSupported:Z

    .line 772
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->supportsSetClusterId:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/aware/Capabilities;->isSetClusterIdSupported:Z

    .line 773
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->supportsSuspension:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/aware/Capabilities;->isSuspensionSupported:Z

    .line 774
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->supports6g:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/aware/Capabilities;->is6gSupported:Z

    .line 775
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->supportsHe:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/aware/Capabilities;->isHeSupported:Z

    .line 776
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->supportsPeriodicRanging:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/aware/Capabilities;->isPeriodicRangingSupported:Z

    .line 777
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxSupportedBandwidth:I

    .line 778
    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->halToFrameworkChannelBandwidth(I)I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/aware/Capabilities;->maxSupportedRangingPktBandWidth:I

    .line 779
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxNumRxChainsSupported:I

    .line 780
    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->toFrameworkChainsSupported(I)I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/aware/Capabilities;->maxSupportedRxChains:I

    .line 781
    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->supportedPeriodicRangingIntervals:I

    .line 782
    invoke-static {p1}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->toFrameworkSupportedPeriodicRangingIntervals(I)I

    move-result p1

    iput p1, p0, Lcom/android/server/wifi/aware/Capabilities;->supportedPeriodicRangingIntervals:I

    return-object p0
.end method

.method private static toFrameworkChainsSupported(I)I
    .registers 2

    .line 0
    const/4 v0, 0x1

    if-eq p0, v0, :cond_e

    const/4 v0, 0x2

    if-eq p0, v0, :cond_e

    const/4 v0, 0x3

    if-eq p0, v0, :cond_e

    const/4 v0, 0x4

    if-eq p0, v0, :cond_e

    const/4 p0, 0x0

    return p0

    :cond_e
    return v0
.end method

.method private static toFrameworkSupportedPeriodicRangingIntervals(I)I
    .registers 3

    .line 0
    and-int/lit8 v0, p0, 0x1

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    and-int/lit8 v1, p0, 0x2

    if-eqz v1, :cond_d

    or-int/lit8 v0, v0, 0x2

    :cond_d
    and-int/lit8 v1, p0, 0x4

    if-eqz v1, :cond_13

    or-int/lit8 v0, v0, 0x4

    :cond_13
    and-int/lit8 v1, p0, 0x8

    if-eqz v1, :cond_19

    or-int/lit8 v0, v0, 0x8

    :cond_19
    and-int/lit8 v1, p0, 0x10

    if-eqz v1, :cond_1f

    or-int/lit8 v0, v0, 0x10

    :cond_1f
    and-int/lit8 v1, p0, 0x20

    if-eqz v1, :cond_25

    or-int/lit8 v0, v0, 0x20

    :cond_25
    and-int/lit8 p0, p0, 0x40

    if-eqz p0, :cond_2c

    or-int/lit8 p0, v0, 0x40

    return p0

    :cond_2c
    return v0
.end method

.method private static toPublicDataPathCipherSuites(I)I
    .registers 3

    .line 0
    and-int/lit8 v0, p0, 0x1

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    and-int/lit8 v1, p0, 0x2

    if-eqz v1, :cond_d

    or-int/lit8 v0, v0, 0x2

    :cond_d
    and-int/lit8 v1, p0, 0x4

    if-eqz v1, :cond_13

    or-int/lit8 v0, v0, 0x4

    :cond_13
    and-int/lit8 p0, p0, 0x8

    if-eqz p0, :cond_1a

    or-int/lit8 p0, v0, 0x8

    return p0

    :cond_1a
    return v0
.end method

.method private static toPublicPairingCipherSuites(I)I
    .registers 2

    .line 0
    and-int/lit8 v0, p0, 0x40

    if-eqz v0, :cond_7

    const/16 v0, 0x10

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    and-int/lit16 p0, p0, 0x80

    if-eqz p0, :cond_f

    or-int/lit8 p0, v0, 0x20

    return p0

    :cond_f
    return v0
.end method


# virtual methods
.method public enableVerboseLogging(Z)V
    .registers 2

    .line 105
    iput-boolean p1, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public eventBootstrappingConfirm(Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingConfirmInd;)V
    .registers 9

    .line 712
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 713
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_12

    .line 714
    const-string v0, "WifiNanIfaceCallbackAidlImpl"

    const-string v1, "eventBootstrappingConfirm:"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 716
    :cond_12
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object v1

    iget v2, p1, Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingConfirmInd;->bootstrappingInstanceId:I

    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingConfirmInd;->responseCode:I

    .line 718
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->convertAidlBootstrappingResponseCodeToFramework(I)I

    move-result v3

    iget-object p0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingConfirmInd;->reasonCode:Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    .line 719
    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromAidl(I)I

    move-result v4

    iget v5, p1, Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingConfirmInd;->comeBackDelay:I

    iget-object v6, p1, Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingConfirmInd;->cookie:[B

    .line 716
    invoke-interface/range {v1 .. v6}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventBootstrappingConfirm(IIII[B)V

    return-void
.end method

.method public eventBootstrappingRequest(Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingRequestInd;)V
    .registers 9

    .line 701
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 702
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_12

    .line 703
    const-string v0, "WifiNanIfaceCallbackAidlImpl"

    const-string v1, "eventBootstrappingRequest:"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 705
    :cond_12
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object v0

    iget-byte v1, p1, Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingRequestInd;->discoverySessionId:B

    iget v2, p1, Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingRequestInd;->peerId:I

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingRequestInd;->peerDiscMacAddr:[B

    iget v4, p1, Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingRequestInd;->bootstrappingInstanceId:I

    iget v5, p1, Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingRequestInd;->requestBootstrappingMethod:I

    iget-object v6, p1, Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingRequestInd;->serviceSpecificInfo:[B

    invoke-interface/range {v0 .. v6}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventBootstrappingRequest(II[BII[B)V

    return-void
.end method

.method public eventClusterEvent(Lcom/android/wifi/x/android/hardware/wifi/NanClusterEventInd;)V
    .registers 4

    .line 384
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 385
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_32

    .line 386
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "eventClusterEvent: eventType="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/NanClusterEventInd;->eventType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", addr="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/NanClusterEventInd;->addr:[B

    .line 387
    invoke-static {v1}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 386
    const-string v1, "WifiNanIfaceCallbackAidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 389
    :cond_32
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanClusterEventInd;->eventType:I

    .line 390
    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiNanIface$NanClusterEventType;->fromAidl(I)I

    move-result v0

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/NanClusterEventInd;->addr:[B

    .line 389
    invoke-interface {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventClusterEvent(I[B)V

    return-void
.end method

.method public eventDataPathConfirm(Lcom/android/wifi/x/android/hardware/wifi/NanDataPathConfirmInd;)V
    .registers 10

    .line 607
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 608
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_61

    .line 609
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "eventDataPathConfirm: ndpInstanceId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathConfirmInd;->ndpInstanceId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", peerNdiMacAddr="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathConfirmInd;->peerNdiMacAddr:[B

    .line 611
    invoke-static {v1}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v1

    .line 610
    invoke-static {v1}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", dataPathSetupSuccess="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathConfirmInd;->dataPathSetupSuccess:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathConfirmInd;->status:Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    iget v1, v1, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", appInfo.size()="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathConfirmInd;->appInfo:[B

    array-length v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", channelInfo"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathConfirmInd;->channelInfo:[Lcom/android/wifi/x/android/hardware/wifi/NanDataPathChannelInfo;

    .line 614
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 609
    const-string v1, "WifiNanIfaceCallbackAidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 616
    :cond_61
    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathConfirmInd;->channelInfo:[Lcom/android/wifi/x/android/hardware/wifi/NanDataPathChannelInfo;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->convertHalChannelInfo([Lcom/android/wifi/x/android/hardware/wifi/NanDataPathChannelInfo;)Ljava/util/List;

    move-result-object v7

    .line 617
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object v1

    iget-object p0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathConfirmInd;->status:Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    .line 618
    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromAidl(I)I

    move-result v2

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathConfirmInd;->ndpInstanceId:I

    iget-boolean v4, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathConfirmInd;->dataPathSetupSuccess:Z

    iget-object v5, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathConfirmInd;->peerNdiMacAddr:[B

    iget-object v6, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathConfirmInd;->appInfo:[B

    .line 617
    invoke-interface/range {v1 .. v7}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventDataPathConfirm(IIZ[B[BLjava/util/List;)V

    return-void
.end method

.method public eventDataPathRequest(Lcom/android/wifi/x/android/hardware/wifi/NanDataPathRequestInd;)V
    .registers 5

    .line 594
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 595
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_47

    .line 596
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "eventDataPathRequest: discoverySessionId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-byte v1, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathRequestInd;->discoverySessionId:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", peerDiscMacAddr="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathRequestInd;->peerDiscMacAddr:[B

    .line 598
    invoke-static {v1}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v1

    .line 597
    invoke-static {v1}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", ndpInstanceId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathRequestInd;->ndpInstanceId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", appInfo.size()="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathRequestInd;->appInfo:[B

    array-length v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 596
    const-string v1, "WifiNanIfaceCallbackAidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 601
    :cond_47
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    iget-byte v0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathRequestInd;->discoverySessionId:B

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathRequestInd;->peerDiscMacAddr:[B

    iget v2, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathRequestInd;->ndpInstanceId:I

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathRequestInd;->appInfo:[B

    invoke-interface {p0, v0, v1, v2, p1}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventDataPathRequest(B[BI[B)V

    return-void
.end method

.method public eventDataPathScheduleUpdate(Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd;)V
    .registers 8

    .line 625
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 626
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_40

    .line 627
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "eventDataPathScheduleUpdate: peerMac="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd;->peerDiscoveryAddress:[B

    .line 628
    invoke-static {v1}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", ndpIds="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd;->ndpInstanceIds:[I

    .line 629
    invoke-static {v1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", channelInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd;->channelInfo:[Lcom/android/wifi/x/android/hardware/wifi/NanDataPathChannelInfo;

    .line 630
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 627
    const-string v1, "WifiNanIfaceCallbackAidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 632
    :cond_40
    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd;->channelInfo:[Lcom/android/wifi/x/android/hardware/wifi/NanDataPathChannelInfo;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->convertHalChannelInfo([Lcom/android/wifi/x/android/hardware/wifi/NanDataPathChannelInfo;)Ljava/util/List;

    move-result-object v0

    .line 633
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 634
    iget-object v2, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd;->ndpInstanceIds:[I

    array-length v3, v2

    const/4 v4, 0x0

    :goto_4f
    if-ge v4, v3, :cond_5d

    aget v5, v2, v4

    .line 635
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_4f

    .line 637
    :cond_5d
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd;->peerDiscoveryAddress:[B

    invoke-interface {p0, p1, v1, v0}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventDataPathScheduleUpdate([BLjava/util/ArrayList;Ljava/util/List;)V

    return-void
.end method

.method public eventDataPathTerminated(I)V
    .registers 4

    .line 643
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 644
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_1e

    .line 645
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "eventDataPathTerminated: ndpInstanceId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNanIfaceCallbackAidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 647
    :cond_1e
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventDataPathTerminated(I)V

    return-void
.end method

.method public eventDisabled(Lcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
    .registers 4

    .line 395
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 396
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_22

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "eventDisabled: status="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/NanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNanIfaceCallbackAidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 397
    :cond_22
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    .line 398
    invoke-static {p1}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromAidl(I)I

    move-result p1

    .line 397
    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventDisabled(I)V

    return-void
.end method

.method public eventFollowupReceived(Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;)V
    .registers 7

    .line 543
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 544
    :cond_7
    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;->serviceSpecificInfo:[B

    const/4 v1, 0x0

    if-eqz v0, :cond_12

    .line 546
    array-length v2, v0

    if-nez v2, :cond_10

    goto :goto_12

    :cond_10
    move v2, v1

    goto :goto_15

    .line 547
    :cond_12
    :goto_12
    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;->extendedServiceSpecificInfo:[B

    const/4 v2, 0x1

    .line 551
    :goto_15
    iget-boolean v3, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v3, :cond_6c

    .line 552
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "eventFollowupReceived: discoverySessionId="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-byte v4, p1, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;->discoverySessionId:B

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", peerId="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p1, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;->peerId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", addr="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p1, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;->addr:[B

    .line 559
    invoke-static {v4}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", isExtendedServiceSpecificInfo="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", serviceSpecificInfo="

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;->serviceSpecificInfo:[B

    .line 563
    invoke-static {v2}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", ssi.size()="

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v0, :cond_5f

    goto :goto_60

    .line 565
    :cond_5f
    array-length v1, v0

    :goto_60
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 552
    const-string v2, "WifiNanIfaceCallbackAidlImpl"

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 567
    :cond_6c
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    .line 568
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    iget-byte v1, p1, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;->discoverySessionId:B

    iget v2, p1, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;->peerId:I

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;->addr:[B

    .line 569
    invoke-interface {p0, v1, v2, p1, v0}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventFollowupReceived(BI[B[B)V

    return-void
.end method

.method public eventMatch(Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;)V
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 425
    invoke-direct {v0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v2

    if-nez v2, :cond_b

    return-void

    .line 426
    :cond_b
    iget-object v2, v1, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->serviceSpecificInfo:[B

    const/4 v3, 0x0

    if-eqz v2, :cond_17

    .line 428
    array-length v4, v2

    if-nez v4, :cond_14

    goto :goto_17

    :cond_14
    move v4, v3

    :goto_15
    move-object v9, v2

    goto :goto_1b

    .line 429
    :cond_17
    :goto_17
    iget-object v2, v1, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->extendedServiceSpecificInfo:[B

    const/4 v4, 0x1

    goto :goto_15

    :goto_1b
    const/4 v2, 0x2

    .line 433
    invoke-static {v2}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->isServiceVersionAtLeast(I)Z

    move-result v2

    if-eqz v2, :cond_2d

    iget-object v2, v1, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    if-eqz v2, :cond_2d

    .line 434
    invoke-static {v2}, Lcom/android/server/wifi/util/HalAidlUtil;->halToFrameworkOuiKeyedDataList([Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;)Ljava/util/List;

    move-result-object v2

    :goto_2a
    move-object/from16 v18, v2

    goto :goto_2f

    :cond_2d
    const/4 v2, 0x0

    goto :goto_2a

    .line 436
    :goto_2f
    iget-boolean v2, v0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_c3

    .line 437
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "eventMatch: discoverySessionId="

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-byte v5, v1, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->discoverySessionId:B

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", peerId="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v1, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->peerId:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", addr="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->addr:[B

    .line 444
    invoke-static {v5}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", isExtendedServiceSpecificInfo="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", serviceSpecificInfo="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 448
    invoke-static {v9}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", ssi.size()="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v9, :cond_78

    move v4, v3

    goto :goto_79

    .line 450
    :cond_78
    array-length v4, v9

    :goto_79
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", matchFilter="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->matchFilter:[B

    .line 452
    invoke-static {v4}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", mf.size()="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 454
    iget-object v4, v1, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->matchFilter:[B

    if-nez v4, :cond_94

    goto :goto_95

    :cond_94
    array-length v3, v4

    :goto_95
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", rangingIndicationType="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v1, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->rangingIndicationType:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", rangingMeasurementInMm="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v1, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->rangingMeasurementInMm:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", scid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->scid:[B

    .line 461
    invoke-static {v3}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 437
    const-string v3, "WifiNanIfaceCallbackAidlImpl"

    invoke-static {v3, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 463
    :cond_c3
    iget-object v2, v0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    .line 464
    invoke-virtual {v2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object v5

    iget-byte v6, v1, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->discoverySessionId:B

    iget v7, v1, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->peerId:I

    iget-object v8, v1, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->addr:[B

    iget-object v10, v1, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->matchFilter:[B

    iget v2, v1, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->rangingIndicationType:I

    .line 471
    invoke-static {v2}, Lcom/android/server/wifi/hal/WifiNanIface$NanRangingIndication;->fromAidl(I)I

    move-result v11

    iget v12, v1, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->rangingMeasurementInMm:I

    iget-object v13, v1, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->scid:[B

    iget v2, v1, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->peerCipherType:I

    .line 474
    invoke-static {v2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->toPublicDataPathCipherSuites(I)I

    move-result v2

    iget v3, v1, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->peerCipherType:I

    .line 475
    invoke-static {v3}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->toPublicPairingCipherSuites(I)I

    move-result v3

    or-int v14, v2, v3

    iget-object v2, v1, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->peerNira:Lcom/android/wifi/x/android/hardware/wifi/NanIdentityResolutionAttribute;

    iget-object v15, v2, Lcom/android/wifi/x/android/hardware/wifi/NanIdentityResolutionAttribute;->nonce:[B

    iget-object v2, v2, Lcom/android/wifi/x/android/hardware/wifi/NanIdentityResolutionAttribute;->tag:[B

    iget-object v3, v1, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->peerPairingConfig:Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfig;

    iget v1, v1, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->peerCipherType:I

    .line 478
    invoke-direct {v0, v3, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->createPublicPairingConfig(Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfig;I)Landroid/net/wifi/aware/AwarePairingConfig;

    move-result-object v17

    move-object/from16 v16, v2

    .line 465
    invoke-interface/range {v5 .. v18}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventMatch(BI[B[B[BII[BI[B[BLandroid/net/wifi/aware/AwarePairingConfig;Ljava/util/List;)V

    return-void
.end method

.method public eventMatchExpired(BI)V
    .registers 5

    .line 533
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 534
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_26

    .line 535
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "eventMatchExpired: discoverySessionId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", peerId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNanIfaceCallbackAidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 538
    :cond_26
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventMatchExpired(BI)V

    return-void
.end method

.method public eventPairingConfirm(Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;)V
    .registers 9

    .line 671
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 672
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_12

    .line 673
    const-string v0, "WifiNanIfaceCallbackAidlImpl"

    const-string v1, "eventPairingConfirm: ndpInstanceId="

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 675
    :cond_12
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object v0

    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->pairingInstanceId:I

    iget-boolean v2, p1, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->pairingSuccess:Z

    iget-object p0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->status:Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    .line 676
    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromAidl(I)I

    move-result v3

    iget p0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->requestType:I

    .line 677
    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->pairingRequestTypeFromAidl(I)I

    move-result v4

    iget-boolean v5, p1, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->enablePairingCache:Z

    iget-object p0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->npksa:Lcom/android/wifi/x/android/hardware/wifi/NpkSecurityAssociation;

    .line 678
    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->createPairingSecurityAssociationInfo(Lcom/android/wifi/x/android/hardware/wifi/NpkSecurityAssociation;)Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;

    move-result-object v6

    .line 675
    invoke-interface/range {v0 .. v6}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventPairingConfirm(IZIIZLcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;)V

    return-void
.end method

.method public eventPairingRequest(Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;)V
    .registers 11

    .line 652
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 653
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_12

    .line 654
    const-string v0, "WifiNanIfaceCallbackAidlImpl"

    const-string v1, "eventPairingRequest:"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 656
    :cond_12
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object v0

    iget-byte v1, p1, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->discoverySessionId:B

    iget v2, p1, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->peerId:I

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->peerDiscMacAddr:[B

    iget v4, p1, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->pairingInstanceId:I

    iget p0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->requestType:I

    .line 658
    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->pairingRequestTypeFromAidl(I)I

    move-result v5

    iget-boolean v6, p1, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->enablePairingCache:Z

    iget-object p0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->peerNira:Lcom/android/wifi/x/android/hardware/wifi/NanIdentityResolutionAttribute;

    iget-object v7, p0, Lcom/android/wifi/x/android/hardware/wifi/NanIdentityResolutionAttribute;->nonce:[B

    iget-object v8, p0, Lcom/android/wifi/x/android/hardware/wifi/NanIdentityResolutionAttribute;->tag:[B

    .line 656
    invoke-interface/range {v0 .. v8}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventPairingRequest(II[BIIZ[B[B)V

    return-void
.end method

.method public eventPublishTerminated(BLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
    .registers 5

    .line 403
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 404
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2a

    .line 405
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "eventPublishTerminated: sessionId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 406
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/NanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 405
    const-string v1, "WifiNanIfaceCallbackAidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 408
    :cond_2a
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    .line 409
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromAidl(I)I

    move-result p2

    .line 408
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventPublishTerminated(BI)V

    return-void
.end method

.method public eventSubscribeTerminated(BLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
    .registers 5

    .line 414
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 415
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2a

    .line 416
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "eventSubscribeTerminated: sessionId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 417
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/NanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 416
    const-string v1, "WifiNanIfaceCallbackAidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 419
    :cond_2a
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    .line 420
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromAidl(I)I

    move-result p2

    .line 419
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventSubscribeTerminated(BI)V

    return-void
.end method

.method public eventSuspensionModeChanged(Lcom/android/wifi/x/android/hardware/wifi/NanSuspensionModeChangeInd;)V
    .registers 4

    .line 585
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 586
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_20

    .line 587
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "eventSuspensionModeChanged: isSuspended="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p1, Lcom/android/wifi/x/android/hardware/wifi/NanSuspensionModeChangeInd;->isSuspended:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNanIfaceCallbackAidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 589
    :cond_20
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    iget-boolean p1, p1, Lcom/android/wifi/x/android/hardware/wifi/NanSuspensionModeChangeInd;->isSuspended:Z

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventSuspensionModeChanged(Z)V

    return-void
.end method

.method public eventTransmitFollowup(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
    .registers 5

    .line 575
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 576
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2a

    .line 577
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "eventTransmitFollowup: id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/NanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNanIfaceCallbackAidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 579
    :cond_2a
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    int-to-short p1, p1

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    .line 580
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromAidl(I)I

    move-result p2

    .line 579
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventTransmitFollowup(SI)V

    return-void
.end method

.method public getInterfaceHash()Ljava/lang/String;
    .registers 1

    .line 738
    const-string p0, "3b3e31a62743eb034a5332d3bea9839eef301be1"

    return-object p0
.end method

.method public getInterfaceVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x3

    return p0
.end method

.method public notifyCapabilitiesResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;)V
    .registers 7

    .line 111
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 112
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiNanIfaceCallbackAidlImpl"

    if-eqz v0, :cond_32

    .line 113
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "notifyCapabilitiesResponse: id="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", status="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/NanStatus;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", capabilities="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 113
    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    :cond_32
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    if-nez v0, :cond_45

    .line 118
    invoke-direct {p0, p3}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->toFrameworkCapability(Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;)Lcom/android/server/wifi/aware/Capabilities;

    move-result-object p2

    .line 119
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    int-to-short p1, p1

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyCapabilitiesResponse(SLcom/android/server/wifi/aware/Capabilities;)V

    return-void

    .line 122
    :cond_45
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "notifyCapabilitiesResponse: error code="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " ("

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->description:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public notifyConfigResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
    .registers 5

    .line 143
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 144
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2a

    .line 145
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "notifyConfigResponse: id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/NanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNanIfaceCallbackAidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    :cond_2a
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    int-to-short p1, p1

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    .line 148
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromAidl(I)I

    move-result p2

    .line 147
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyConfigResponse(SI)V

    return-void
.end method

.method public notifyCreateDataInterfaceResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
    .registers 5

    .line 232
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 233
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2a

    .line 234
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "notifyCreateDataInterfaceResponse: id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 235
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/NanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 234
    const-string v1, "WifiNanIfaceCallbackAidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    :cond_2a
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    int-to-short p1, p1

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    .line 238
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromAidl(I)I

    move-result p2

    .line 237
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyCreateDataInterfaceResponse(SI)V

    return-void
.end method

.method public notifyDeleteDataInterfaceResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
    .registers 5

    .line 243
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 244
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2a

    .line 245
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "notifyDeleteDataInterfaceResponse: id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 246
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/NanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 245
    const-string v1, "WifiNanIfaceCallbackAidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 248
    :cond_2a
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    int-to-short p1, p1

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    .line 249
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromAidl(I)I

    move-result p2

    .line 248
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyDeleteDataInterfaceResponse(SI)V

    return-void
.end method

.method public notifyDisableResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
    .registers 6

    .line 153
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 154
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiNanIfaceCallbackAidlImpl"

    if-eqz v0, :cond_2a

    .line 155
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "notifyDisableResponse: id="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", status="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/NanStatus;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    :cond_2a
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    if-eqz v0, :cond_50

    .line 159
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "notifyDisableResponse: failure - code="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->description:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 162
    :cond_50
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    int-to-short p1, p1

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    .line 163
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromAidl(I)I

    move-result p2

    .line 162
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyDisableResponse(SI)V

    return-void
.end method

.method public notifyEnableResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
    .registers 7

    .line 129
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 130
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    const-string v1, "notifyEnableResponse: id="

    const-string v2, "WifiNanIfaceCallbackAidlImpl"

    if-eqz v0, :cond_2a

    .line 131
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v3, ", status="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/NanStatus;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    :cond_2a
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    const/16 v3, 0xa

    if-ne v0, v3, :cond_44

    .line 135
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", already enabled!?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    :cond_44
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    int-to-short p1, p1

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    .line 138
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromAidl(I)I

    move-result p2

    .line 137
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyEnableResponse(SI)V

    return-void
.end method

.method public notifyInitiateBootstrappingResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;I)V
    .registers 6

    .line 301
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 302
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2a

    .line 303
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "notifyInitiateBootstrappingResponse: id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 304
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/NanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 303
    const-string v1, "WifiNanIfaceCallbackAidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 306
    :cond_2a
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    int-to-short p1, p1

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    .line 307
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromAidl(I)I

    move-result p2

    .line 306
    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyInitiateBootstrappingResponse(SII)V

    return-void
.end method

.method public notifyInitiateDataPathResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;I)V
    .registers 6

    .line 255
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 256
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_32

    .line 257
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "notifyInitiateDataPathResponse: id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 258
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/NanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", ndpInstanceId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 257
    const-string v1, "WifiNanIfaceCallbackAidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 260
    :cond_32
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    int-to-short p1, p1

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    .line 261
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromAidl(I)I

    move-result p2

    .line 260
    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyInitiateDataPathResponse(SII)V

    return-void
.end method

.method public notifyInitiatePairingResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;I)V
    .registers 6

    .line 278
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 279
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2a

    .line 280
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "notifyInitiatePairingResponse: id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 281
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/NanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 280
    const-string v1, "WifiNanIfaceCallbackAidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 283
    :cond_2a
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    int-to-short p1, p1

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    .line 284
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromAidl(I)I

    move-result p2

    .line 283
    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyInitiatePairingResponse(SII)V

    return-void
.end method

.method public notifyRangingResults([Lcom/android/wifi/x/android/hardware/wifi/RttResult;B)V
    .registers 6

    .line 335
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 336
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2b

    if-eqz p1, :cond_f

    .line 337
    array-length v0, p1

    goto :goto_10

    :cond_f
    const/4 v0, -0x1

    .line 338
    :goto_10
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "notifyRangingResults: number of ranging results: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", session_id="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNanIfaceCallbackAidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 341
    :cond_2b
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->convertToFrameworkRangingResults([Lcom/android/wifi/x/android/hardware/wifi/RttResult;)Ljava/util/ArrayList;

    move-result-object p1

    .line 342
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyRangingResults(Ljava/util/ArrayList;B)V

    return-void
.end method

.method public notifyRespondToBootstrappingIndicationResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
    .registers 5

    .line 313
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 314
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2a

    .line 315
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "notifyRespondToBootstrappingIndicationResponse: id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 316
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/NanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 315
    const-string v1, "WifiNanIfaceCallbackAidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 318
    :cond_2a
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    int-to-short p1, p1

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    .line 319
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromAidl(I)I

    move-result p2

    .line 318
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyRespondToBootstrappingIndicationResponse(SI)V

    return-void
.end method

.method public notifyRespondToDataPathIndicationResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
    .registers 5

    .line 266
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 267
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2a

    .line 268
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "notifyRespondToDataPathIndicationResponse: id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 269
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/NanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 268
    const-string v1, "WifiNanIfaceCallbackAidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    :cond_2a
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    int-to-short p1, p1

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    .line 272
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromAidl(I)I

    move-result p2

    .line 271
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyRespondToDataPathIndicationResponse(SI)V

    return-void
.end method

.method public notifyRespondToPairingIndicationResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
    .registers 5

    .line 289
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 290
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2a

    .line 291
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "notifyRespondToPairingIndicationResponse: id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 292
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/NanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 291
    const-string v1, "WifiNanIfaceCallbackAidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    :cond_2a
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    int-to-short p1, p1

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    .line 295
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromAidl(I)I

    move-result p2

    .line 294
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyRespondToPairingIndicationResponse(SI)V

    return-void
.end method

.method public notifyResumeResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
    .registers 5

    .line 371
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 374
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2a

    .line 375
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "notifyResumeResponse: id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 376
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/NanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 375
    const-string v1, "WifiNanIfaceCallbackAidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 378
    :cond_2a
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    int-to-short p1, p1

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    .line 379
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromAidl(I)I

    move-result p2

    .line 378
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyResumeResponse(SI)V

    return-void
.end method

.method public notifyStartPublishResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;B)V
    .registers 6

    .line 168
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 169
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_32

    .line 170
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "notifyStartPublishResponse: id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/NanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", publishId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNanIfaceCallbackAidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    :cond_32
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    int-to-short p1, p1

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    .line 174
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromAidl(I)I

    move-result p2

    .line 173
    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyStartPublishResponse(SIB)V

    return-void
.end method

.method public notifyStartSubscribeResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;B)V
    .registers 6

    .line 194
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 195
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_32

    .line 196
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "notifyStartSubscribeResponse: id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/NanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", subscribeId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNanIfaceCallbackAidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    :cond_32
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    int-to-short p1, p1

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    .line 200
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromAidl(I)I

    move-result p2

    .line 199
    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyStartSubscribeResponse(SIB)V

    return-void
.end method

.method public notifyStopPublishResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
    .registers 5

    .line 179
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_2e

    .line 180
    :cond_7
    iget-boolean p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    const-string v0, "WifiNanIfaceCallbackAidlImpl"

    if-eqz p0, :cond_2a

    .line 181
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "notifyStopPublishResponse: id="

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string p1, ", status="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/NanStatus;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    :cond_2a
    iget p0, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    if-nez p0, :cond_2f

    :goto_2e
    return-void

    .line 187
    :cond_2f
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "notifyStopPublishResponse: failure - code="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " ("

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->description:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public notifyStopSubscribeResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
    .registers 5

    .line 205
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_2e

    .line 206
    :cond_7
    iget-boolean p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    const-string v0, "WifiNanIfaceCallbackAidlImpl"

    if-eqz p0, :cond_2a

    .line 207
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "notifyStopSubscribeResponse: id="

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string p1, ", status="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 208
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/NanStatus;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 207
    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 211
    :cond_2a
    iget p0, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    if-nez p0, :cond_2f

    :goto_2e
    return-void

    .line 214
    :cond_2f
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "notifyStopSubscribeResponse: failure - code="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " ("

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->description:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public notifySuspendResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
    .registers 5

    .line 358
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 361
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2a

    .line 362
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "notifySuspendResponse: id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 363
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/NanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 362
    const-string v1, "WifiNanIfaceCallbackAidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 365
    :cond_2a
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    int-to-short p1, p1

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    .line 366
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromAidl(I)I

    move-result p2

    .line 365
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifySuspendResponse(SI)V

    return-void
.end method

.method public notifyTerminateDataPathResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
    .registers 5

    .line 347
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 348
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2a

    .line 349
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "notifyTerminateDataPathResponse: id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 350
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/NanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 349
    const-string v1, "WifiNanIfaceCallbackAidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 352
    :cond_2a
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    int-to-short p1, p1

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    .line 353
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromAidl(I)I

    move-result p2

    .line 352
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyTerminateDataPathResponse(SI)V

    return-void
.end method

.method public notifyTerminatePairingResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
    .registers 5

    .line 324
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 325
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2a

    .line 326
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "notifyTerminatePairingResponse: id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 327
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/NanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 326
    const-string v1, "WifiNanIfaceCallbackAidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 329
    :cond_2a
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    int-to-short p1, p1

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    .line 330
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromAidl(I)I

    move-result p2

    .line 329
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyTerminatePairingResponse(SI)V

    return-void
.end method

.method public notifyTransmitFollowupResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
    .registers 5

    .line 221
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 222
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2a

    .line 223
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "notifyTransmitFollowupResponse: id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 224
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/NanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 223
    const-string v1, "WifiNanIfaceCallbackAidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 226
    :cond_2a
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    int-to-short p1, p1

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->status:I

    .line 227
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromAidl(I)I

    move-result p2

    .line 226
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyTransmitFollowupResponse(SI)V

    return-void
.end method
