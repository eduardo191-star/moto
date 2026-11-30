.class public Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;
.super Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiNanIfaceEventCallback$Stub;
.source "WifiNanIfaceCallbackHidlImpl.java"


# instance fields
.field private mVerboseLoggingEnabled:Z

.field private mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;)V
    .registers 2

    .line 57
    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiNanIfaceEventCallback$Stub;-><init>()V

    .line 58
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    return-void
.end method

.method private checkFrameworkCallback()Z
    .registers 3

    .line 669
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    const/4 v0, 0x0

    const-string v1, "WifiNanIfaceCallbackHidlImpl"

    if-nez p0, :cond_d

    .line 670
    const-string p0, "mWifiNanIface is null"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 672
    :cond_d
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    if-nez p0, :cond_19

    .line 673
    const-string p0, "Framework callback is null"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    :cond_19
    const/4 p0, 0x1

    return p0
.end method

.method private convertArrayListToNativeByteArray(Ljava/util/ArrayList;)[B
    .registers 4

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 598
    :cond_4
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p0

    new-array p0, p0, [B

    const/4 v0, 0x0

    .line 599
    :goto_b
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_20

    .line 600
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Byte;

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    aput-byte v1, p0, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    :cond_20
    return-object p0
.end method

.method private convertHalChannelInfo_1_2(Ljava/util/List;)Ljava/util/List;
    .registers 7

    .line 639
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-nez p1, :cond_9

    const/4 p0, 0x0

    return-object p0

    .line 643
    :cond_9
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathChannelInfo;

    .line 644
    new-instance v2, Landroid/net/wifi/aware/WifiAwareChannelInfo;

    iget v3, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathChannelInfo;->channelFreq:I

    iget v4, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathChannelInfo;->channelBandwidth:I

    .line 645
    invoke-direct {p0, v4}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->getChannelBandwidthFromHal(I)I

    move-result v4

    iget v1, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathChannelInfo;->numSpatialStreams:I

    invoke-direct {v2, v3, v4, v1}, Landroid/net/wifi/aware/WifiAwareChannelInfo;-><init>(III)V

    .line 644
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_2c
    return-object v0
.end method

.method private convertHalChannelInfo_1_6(Ljava/util/List;)Ljava/util/List;
    .registers 7

    .line 656
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-nez p1, :cond_9

    const/4 p0, 0x0

    return-object p0

    .line 660
    :cond_9
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathChannelInfo;

    .line 661
    new-instance v2, Landroid/net/wifi/aware/WifiAwareChannelInfo;

    iget v3, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathChannelInfo;->channelFreq:I

    iget v4, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathChannelInfo;->channelBandwidth:I

    .line 662
    invoke-direct {p0, v4}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->getChannelBandwidthFromHal(I)I

    move-result v4

    iget v1, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathChannelInfo;->numSpatialStreams:I

    invoke-direct {v2, v3, v4, v1}, Landroid/net/wifi/aware/WifiAwareChannelInfo;-><init>(III)V

    .line 661
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_2c
    return-object v0
.end method

.method private getChannelBandwidthFromHal(I)I
    .registers 2

    .line 0
    const/4 p0, 0x1

    if-eq p1, p0, :cond_12

    const/4 p0, 0x2

    if-eq p1, p0, :cond_12

    const/4 p0, 0x3

    if-eq p1, p0, :cond_12

    const/4 p0, 0x4

    if-eq p1, p0, :cond_12

    const/4 p0, 0x7

    if-eq p1, p0, :cond_11

    const/4 p0, 0x0

    return p0

    :cond_11
    const/4 p0, 0x5

    :cond_12
    return p0
.end method

.method private static statusString(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_5

    .line 607
    const-string p0, "status=null"

    return-object p0

    .line 609
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 610
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->description:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 611
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private toFrameworkCapability10(Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanCapabilities;)Lcom/android/server/wifi/aware/Capabilities;
    .registers 4

    .line 516
    new-instance v0, Lcom/android/server/wifi/aware/Capabilities;

    invoke-direct {v0}, Lcom/android/server/wifi/aware/Capabilities;-><init>()V

    .line 517
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanCapabilities;->maxConcurrentClusters:I

    iput v1, v0, Lcom/android/server/wifi/aware/Capabilities;->maxConcurrentAwareClusters:I

    .line 518
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanCapabilities;->maxPublishes:I

    iput v1, v0, Lcom/android/server/wifi/aware/Capabilities;->maxPublishes:I

    .line 519
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanCapabilities;->maxSubscribes:I

    iput v1, v0, Lcom/android/server/wifi/aware/Capabilities;->maxSubscribes:I

    .line 520
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanCapabilities;->maxServiceNameLen:I

    iput v1, v0, Lcom/android/server/wifi/aware/Capabilities;->maxServiceNameLen:I

    .line 521
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanCapabilities;->maxMatchFilterLen:I

    iput v1, v0, Lcom/android/server/wifi/aware/Capabilities;->maxMatchFilterLen:I

    .line 522
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanCapabilities;->maxTotalMatchFilterLen:I

    iput v1, v0, Lcom/android/server/wifi/aware/Capabilities;->maxTotalMatchFilterLen:I

    .line 523
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanCapabilities;->maxServiceSpecificInfoLen:I

    iput v1, v0, Lcom/android/server/wifi/aware/Capabilities;->maxServiceSpecificInfoLen:I

    .line 525
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanCapabilities;->maxExtendedServiceSpecificInfoLen:I

    iput v1, v0, Lcom/android/server/wifi/aware/Capabilities;->maxExtendedServiceSpecificInfoLen:I

    .line 527
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanCapabilities;->maxNdiInterfaces:I

    iput v1, v0, Lcom/android/server/wifi/aware/Capabilities;->maxNdiInterfaces:I

    .line 528
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanCapabilities;->maxNdpSessions:I

    iput v1, v0, Lcom/android/server/wifi/aware/Capabilities;->maxNdpSessions:I

    .line 529
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanCapabilities;->maxAppInfoLen:I

    iput v1, v0, Lcom/android/server/wifi/aware/Capabilities;->maxAppInfoLen:I

    .line 530
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanCapabilities;->maxQueuedTransmitFollowupMsgs:I

    iput v1, v0, Lcom/android/server/wifi/aware/Capabilities;->maxQueuedTransmitMessages:I

    .line 532
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanCapabilities;->maxSubscribeInterfaceAddresses:I

    iput v1, v0, Lcom/android/server/wifi/aware/Capabilities;->maxSubscribeInterfaceAddresses:I

    .line 534
    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanCapabilities;->supportedCipherSuites:I

    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->toPublicCipherSuites(I)I

    move-result p0

    iput p0, v0, Lcom/android/server/wifi/aware/Capabilities;->supportedDataPathCipherSuites:I

    const/4 p0, 0x0

    .line 536
    iput-boolean p0, v0, Lcom/android/server/wifi/aware/Capabilities;->isInstantCommunicationModeSupported:Z

    return-object v0
.end method

.method private toFrameworkCapability1_6(Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanCapabilities;)Lcom/android/server/wifi/aware/Capabilities;
    .registers 4

    .line 542
    new-instance v0, Lcom/android/server/wifi/aware/Capabilities;

    invoke-direct {v0}, Lcom/android/server/wifi/aware/Capabilities;-><init>()V

    .line 543
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanCapabilities;->maxConcurrentClusters:I

    iput v1, v0, Lcom/android/server/wifi/aware/Capabilities;->maxConcurrentAwareClusters:I

    .line 544
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanCapabilities;->maxPublishes:I

    iput v1, v0, Lcom/android/server/wifi/aware/Capabilities;->maxPublishes:I

    .line 545
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanCapabilities;->maxSubscribes:I

    iput v1, v0, Lcom/android/server/wifi/aware/Capabilities;->maxSubscribes:I

    .line 546
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanCapabilities;->maxServiceNameLen:I

    iput v1, v0, Lcom/android/server/wifi/aware/Capabilities;->maxServiceNameLen:I

    .line 547
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanCapabilities;->maxMatchFilterLen:I

    iput v1, v0, Lcom/android/server/wifi/aware/Capabilities;->maxMatchFilterLen:I

    .line 548
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanCapabilities;->maxTotalMatchFilterLen:I

    iput v1, v0, Lcom/android/server/wifi/aware/Capabilities;->maxTotalMatchFilterLen:I

    .line 549
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanCapabilities;->maxServiceSpecificInfoLen:I

    iput v1, v0, Lcom/android/server/wifi/aware/Capabilities;->maxServiceSpecificInfoLen:I

    .line 551
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanCapabilities;->maxExtendedServiceSpecificInfoLen:I

    iput v1, v0, Lcom/android/server/wifi/aware/Capabilities;->maxExtendedServiceSpecificInfoLen:I

    .line 553
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanCapabilities;->maxNdiInterfaces:I

    iput v1, v0, Lcom/android/server/wifi/aware/Capabilities;->maxNdiInterfaces:I

    .line 554
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanCapabilities;->maxNdpSessions:I

    iput v1, v0, Lcom/android/server/wifi/aware/Capabilities;->maxNdpSessions:I

    .line 555
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanCapabilities;->maxAppInfoLen:I

    iput v1, v0, Lcom/android/server/wifi/aware/Capabilities;->maxAppInfoLen:I

    .line 556
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanCapabilities;->maxQueuedTransmitFollowupMsgs:I

    iput v1, v0, Lcom/android/server/wifi/aware/Capabilities;->maxQueuedTransmitMessages:I

    .line 558
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanCapabilities;->maxSubscribeInterfaceAddresses:I

    iput v1, v0, Lcom/android/server/wifi/aware/Capabilities;->maxSubscribeInterfaceAddresses:I

    .line 560
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanCapabilities;->supportedCipherSuites:I

    invoke-direct {p0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->toPublicCipherSuites(I)I

    move-result p0

    iput p0, v0, Lcom/android/server/wifi/aware/Capabilities;->supportedDataPathCipherSuites:I

    .line 562
    iget-boolean p0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanCapabilities;->instantCommunicationModeSupportFlag:Z

    iput-boolean p0, v0, Lcom/android/server/wifi/aware/Capabilities;->isInstantCommunicationModeSupported:Z

    return-object v0
.end method

.method private toPublicCipherSuites(I)I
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
    and-int/lit8 p1, p1, 0x8

    if-eqz p1, :cond_19

    or-int/lit8 p0, p0, 0x8

    :cond_19
    return p0
.end method


# virtual methods
.method public enableVerboseLogging(Z)V
    .registers 2

    .line 65
    iput-boolean p1, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public eventClusterEvent(Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanClusterEventInd;)V
    .registers 4

    .line 288
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 289
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_32

    .line 290
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "eventClusterEvent: eventType="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanClusterEventInd;->eventType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", addr="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanClusterEventInd;->addr:[B

    .line 291
    invoke-static {v1}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 290
    const-string v1, "WifiNanIfaceCallbackHidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 293
    :cond_32
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanClusterEventInd;->eventType:I

    .line 294
    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiNanIface$NanClusterEventType;->fromHidl(I)I

    move-result v0

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanClusterEventInd;->addr:[B

    .line 293
    invoke-interface {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventClusterEvent(I[B)V

    return-void
.end method

.method public eventDataPathConfirm(Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;)V
    .registers 10

    .line 425
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 426
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_56

    .line 427
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onDataPathConfirm: ndpInstanceId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->ndpInstanceId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", peerNdiMacAddr="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->peerNdiMacAddr:[B

    .line 428
    invoke-static {v1}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", dataPathSetupSuccess="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->dataPathSetupSuccess:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->status:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;

    iget v1, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", appInfo.size()="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->appInfo:Ljava/util/ArrayList;

    .line 430
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 427
    const-string v1, "WifiNanIfaceCallbackHidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 432
    :cond_56
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object v1

    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->status:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;

    iget v0, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    .line 433
    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromHidl(I)I

    move-result v2

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->ndpInstanceId:I

    iget-boolean v4, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->dataPathSetupSuccess:Z

    iget-object v5, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->peerNdiMacAddr:[B

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->appInfo:Ljava/util/ArrayList;

    .line 435
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->convertArrayListToNativeByteArray(Ljava/util/ArrayList;)[B

    move-result-object v6

    const/4 v7, 0x0

    .line 432
    invoke-interface/range {v1 .. v7}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventDataPathConfirm(IIZ[B[BLjava/util/List;)V

    return-void
.end method

.method public eventDataPathConfirm_1_2(Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathConfirmInd;)V
    .registers 10

    .line 440
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 441
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_6a

    .line 442
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "eventDataPathConfirm_1_2: ndpInstanceId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathConfirmInd;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;

    iget v1, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->ndpInstanceId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", peerNdiMacAddr="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathConfirmInd;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;

    iget-object v1, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->peerNdiMacAddr:[B

    .line 444
    invoke-static {v1}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v1

    .line 443
    invoke-static {v1}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", dataPathSetupSuccess="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathConfirmInd;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;

    iget-boolean v1, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->dataPathSetupSuccess:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathConfirmInd;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;

    iget-object v1, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->status:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;

    iget v1, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", appInfo.size()="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathConfirmInd;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;

    iget-object v1, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->appInfo:Ljava/util/ArrayList;

    .line 446
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", channelInfo"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathConfirmInd;->channelInfo:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 442
    const-string v1, "WifiNanIfaceCallbackHidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 449
    :cond_6a
    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathConfirmInd;->channelInfo:Ljava/util/ArrayList;

    .line 450
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->convertHalChannelInfo_1_2(Ljava/util/List;)Ljava/util/List;

    move-result-object v7

    .line 451
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object v1

    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathConfirmInd;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;

    iget-object v0, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->status:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;

    iget v0, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    .line 452
    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromHidl(I)I

    move-result v2

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathConfirmInd;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->ndpInstanceId:I

    iget-boolean v4, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->dataPathSetupSuccess:Z

    iget-object v5, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->peerNdiMacAddr:[B

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->appInfo:Ljava/util/ArrayList;

    .line 454
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->convertArrayListToNativeByteArray(Ljava/util/ArrayList;)[B

    move-result-object v6

    .line 451
    invoke-interface/range {v1 .. v7}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventDataPathConfirm(IIZ[B[BLjava/util/List;)V

    return-void
.end method

.method public eventDataPathConfirm_1_6(Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathConfirmInd;)V
    .registers 10

    .line 459
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 460
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_6a

    .line 461
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "eventDataPathConfirm_1_6: ndpInstanceId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathConfirmInd;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;

    iget v1, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->ndpInstanceId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", peerNdiMacAddr="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathConfirmInd;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;

    iget-object v1, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->peerNdiMacAddr:[B

    .line 463
    invoke-static {v1}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v1

    .line 462
    invoke-static {v1}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", dataPathSetupSuccess="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathConfirmInd;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;

    iget-boolean v1, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->dataPathSetupSuccess:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathConfirmInd;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;

    iget-object v1, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->status:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;

    iget v1, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", appInfo.size()="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathConfirmInd;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;

    iget-object v1, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->appInfo:Ljava/util/ArrayList;

    .line 465
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", channelInfo"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathConfirmInd;->channelInfo:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 461
    const-string v1, "WifiNanIfaceCallbackHidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 468
    :cond_6a
    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathConfirmInd;->channelInfo:Ljava/util/ArrayList;

    .line 469
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->convertHalChannelInfo_1_6(Ljava/util/List;)Ljava/util/List;

    move-result-object v7

    .line 470
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object v1

    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathConfirmInd;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;

    iget-object v0, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->status:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;

    iget v0, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    .line 471
    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromHidl(I)I

    move-result v2

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathConfirmInd;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->ndpInstanceId:I

    iget-boolean v4, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->dataPathSetupSuccess:Z

    iget-object v5, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->peerNdiMacAddr:[B

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->appInfo:Ljava/util/ArrayList;

    .line 473
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->convertArrayListToNativeByteArray(Ljava/util/ArrayList;)[B

    move-result-object v6

    .line 470
    invoke-interface/range {v1 .. v7}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventDataPathConfirm(IIZ[B[BLjava/util/List;)V

    return-void
.end method

.method public eventDataPathRequest(Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;)V
    .registers 6

    .line 411
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 412
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_4a

    .line 413
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "eventDataPathRequest: discoverySessionId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-byte v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->discoverySessionId:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", peerDiscMacAddr="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->peerDiscMacAddr:[B

    .line 415
    invoke-static {v1}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v1

    .line 414
    invoke-static {v1}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", ndpInstanceId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->ndpInstanceId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", appInfo.size()="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->appInfo:Ljava/util/ArrayList;

    .line 416
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 413
    const-string v1, "WifiNanIfaceCallbackHidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 418
    :cond_4a
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object v0

    iget-byte v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->discoverySessionId:B

    iget-object v2, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->peerDiscMacAddr:[B

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->ndpInstanceId:I

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->appInfo:Ljava/util/ArrayList;

    .line 420
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->convertArrayListToNativeByteArray(Ljava/util/ArrayList;)[B

    move-result-object p0

    .line 418
    invoke-interface {v0, v1, v2, v3, p0}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventDataPathRequest(B[BI[B)V

    return-void
.end method

.method public eventDataPathScheduleUpdate(Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathScheduleUpdateInd;)V
    .registers 4

    .line 478
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 479
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_38

    .line 480
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "eventDataPathScheduleUpdate: peerMac="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathScheduleUpdateInd;->peerDiscoveryAddress:[B

    .line 481
    invoke-static {v1}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", ndpIds="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathScheduleUpdateInd;->ndpInstanceIds:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", channelInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathScheduleUpdateInd;->channelInfo:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 480
    const-string v1, "WifiNanIfaceCallbackHidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 484
    :cond_38
    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathScheduleUpdateInd;->channelInfo:Ljava/util/ArrayList;

    .line 485
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->convertHalChannelInfo_1_2(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 486
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathScheduleUpdateInd;->peerDiscoveryAddress:[B

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathScheduleUpdateInd;->ndpInstanceIds:Ljava/util/ArrayList;

    invoke-interface {p0, v1, p1, v0}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventDataPathScheduleUpdate([BLjava/util/ArrayList;Ljava/util/List;)V

    return-void
.end method

.method public eventDataPathScheduleUpdate_1_6(Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathScheduleUpdateInd;)V
    .registers 4

    .line 493
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 494
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_38

    .line 495
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "eventDataPathScheduleUpdate_1_6: peerMac="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathScheduleUpdateInd;->peerDiscoveryAddress:[B

    .line 496
    invoke-static {v1}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", ndpIds="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathScheduleUpdateInd;->ndpInstanceIds:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", channelInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathScheduleUpdateInd;->channelInfo:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 495
    const-string v1, "WifiNanIfaceCallbackHidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 499
    :cond_38
    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathScheduleUpdateInd;->channelInfo:Ljava/util/ArrayList;

    .line 500
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->convertHalChannelInfo_1_6(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 501
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathScheduleUpdateInd;->peerDiscoveryAddress:[B

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathScheduleUpdateInd;->ndpInstanceIds:Ljava/util/ArrayList;

    invoke-interface {p0, v1, p1, v0}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventDataPathScheduleUpdate([BLjava/util/ArrayList;Ljava/util/List;)V

    return-void
.end method

.method public eventDataPathTerminated(I)V
    .registers 4

    .line 507
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 508
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_1e

    .line 509
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "eventDataPathTerminated: ndpInstanceId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNanIfaceCallbackHidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 511
    :cond_1e
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventDataPathTerminated(I)V

    return-void
.end method

.method public eventDisabled(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)V
    .registers 4

    .line 299
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 300
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_22

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "eventDisabled: status="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNanIfaceCallbackHidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 301
    :cond_22
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    .line 302
    invoke-static {p1}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromHidl(I)I

    move-result p1

    .line 301
    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventDisabled(I)V

    return-void
.end method

.method public eventFollowupReceived(Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;)V
    .registers 6

    .line 386
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 387
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_60

    .line 388
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "eventFollowupReceived: discoverySessionId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-byte v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->discoverySessionId:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", peerId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->peerId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", addr="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->addr:[B

    .line 390
    invoke-static {v1}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v1

    .line 389
    invoke-static {v1}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", serviceSpecificInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->serviceSpecificInfo:Ljava/util/ArrayList;

    .line 391
    invoke-direct {p0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->convertArrayListToNativeByteArray(Ljava/util/ArrayList;)[B

    move-result-object v1

    .line 390
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", ssi.size()="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 392
    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->serviceSpecificInfo:Ljava/util/ArrayList;

    if-nez v1, :cond_50

    const/4 v1, 0x0

    goto :goto_54

    :cond_50
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    :goto_54
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 388
    const-string v1, "WifiNanIfaceCallbackHidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 394
    :cond_60
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object v0

    iget-byte v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->discoverySessionId:B

    iget v2, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->peerId:I

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->addr:[B

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->serviceSpecificInfo:Ljava/util/ArrayList;

    .line 396
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->convertArrayListToNativeByteArray(Ljava/util/ArrayList;)[B

    move-result-object p0

    .line 394
    invoke-interface {v0, v1, v2, v3, p0}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventFollowupReceived(BI[B[B)V

    return-void
.end method

.method public eventMatch(Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanMatchInd;)V
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 329
    invoke-direct {v0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->checkFrameworkCallback()Z

    move-result v2

    if-nez v2, :cond_b

    return-void

    .line 330
    :cond_b
    iget-boolean v2, v0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_9d

    .line 331
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "eventMatch: discoverySessionId="

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-byte v4, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanMatchInd;->discoverySessionId:B

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", peerId="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanMatchInd;->peerId:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", addr="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanMatchInd;->addr:[B

    .line 332
    invoke-static {v4}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", serviceSpecificInfo="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanMatchInd;->serviceSpecificInfo:Ljava/util/ArrayList;

    .line 334
    invoke-direct {v0, v4}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->convertArrayListToNativeByteArray(Ljava/util/ArrayList;)[B

    move-result-object v4

    .line 333
    invoke-static {v4}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", ssi.size()="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 335
    iget-object v4, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanMatchInd;->serviceSpecificInfo:Ljava/util/ArrayList;

    if-nez v4, :cond_55

    move v4, v3

    goto :goto_59

    :cond_55
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    :goto_59
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", matchFilter="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanMatchInd;->matchFilter:Ljava/util/ArrayList;

    .line 337
    invoke-direct {v0, v4}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->convertArrayListToNativeByteArray(Ljava/util/ArrayList;)[B

    move-result-object v4

    .line 336
    invoke-static {v4}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", mf.size()="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 338
    iget-object v4, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanMatchInd;->matchFilter:Ljava/util/ArrayList;

    if-nez v4, :cond_79

    move v4, v3

    goto :goto_7d

    :cond_79
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    :goto_7d
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", rangingIndicationType="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanMatchInd;->rangingIndicationType:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", rangingMeasurementInCm="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanMatchInd;->rangingMeasurementInCm:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 331
    const-string v4, "WifiNanIfaceCallbackHidlImpl"

    invoke-static {v4, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 342
    :cond_9d
    iget-object v2, v0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    invoke-virtual {v2}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object v4

    iget-byte v5, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanMatchInd;->discoverySessionId:B

    iget v6, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanMatchInd;->peerId:I

    iget-object v7, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanMatchInd;->addr:[B

    iget-object v2, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanMatchInd;->serviceSpecificInfo:Ljava/util/ArrayList;

    .line 343
    invoke-direct {v0, v2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->convertArrayListToNativeByteArray(Ljava/util/ArrayList;)[B

    move-result-object v8

    iget-object v2, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanMatchInd;->matchFilter:Ljava/util/ArrayList;

    .line 344
    invoke-direct {v0, v2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->convertArrayListToNativeByteArray(Ljava/util/ArrayList;)[B

    move-result-object v9

    iget v0, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanMatchInd;->rangingIndicationType:I

    .line 345
    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiNanIface$NanRangingIndication;->fromHidl(I)I

    move-result v10

    iget v0, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanMatchInd;->rangingMeasurementInCm:I

    mul-int/lit8 v11, v0, 0xa

    new-array v12, v3, [B

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    .line 342
    invoke-interface/range {v4 .. v17}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventMatch(BI[B[B[BII[BI[B[BLandroid/net/wifi/aware/AwarePairingConfig;Ljava/util/List;)V

    return-void
.end method

.method public eventMatchExpired(BI)V
    .registers 5

    .line 376
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 377
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_26

    .line 378
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "eventMatchExpired: discoverySessionId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", peerId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNanIfaceCallbackHidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 381
    :cond_26
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventMatchExpired(BI)V

    return-void
.end method

.method public eventMatch_1_6(Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;)V
    .registers 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 351
    invoke-direct {v0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->checkFrameworkCallback()Z

    move-result v2

    if-nez v2, :cond_b

    return-void

    .line 352
    :cond_b
    iget-boolean v2, v0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_ae

    .line 353
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "eventMatch_1_6: discoverySessionId="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-byte v3, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->discoverySessionId:B

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", peerId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->peerId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", addr="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->addr:[B

    .line 355
    invoke-static {v3}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", serviceSpecificInfo="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->serviceSpecificInfo:Ljava/util/ArrayList;

    .line 357
    invoke-direct {v0, v3}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->convertArrayListToNativeByteArray(Ljava/util/ArrayList;)[B

    move-result-object v3

    .line 356
    invoke-static {v3}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", ssi.size()="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 358
    iget-object v3, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->serviceSpecificInfo:Ljava/util/ArrayList;

    const/4 v4, 0x0

    if-nez v3, :cond_55

    move v3, v4

    goto :goto_59

    :cond_55
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    :goto_59
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", matchFilter="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->matchFilter:Ljava/util/ArrayList;

    .line 360
    invoke-direct {v0, v3}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->convertArrayListToNativeByteArray(Ljava/util/ArrayList;)[B

    move-result-object v3

    .line 359
    invoke-static {v3}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", mf.size()="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 361
    iget-object v3, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->matchFilter:Ljava/util/ArrayList;

    if-nez v3, :cond_78

    goto :goto_7c

    :cond_78
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    :goto_7c
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", rangingIndicationType="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->rangingIndicationType:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", rangingMeasurementInCm="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->rangingMeasurementInMm:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", scid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->scid:Ljava/util/ArrayList;

    .line 364
    invoke-direct {v0, v3}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->convertArrayListToNativeByteArray(Ljava/util/ArrayList;)[B

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 353
    const-string v3, "WifiNanIfaceCallbackHidlImpl"

    invoke-static {v3, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 366
    :cond_ae
    iget-object v2, v0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    invoke-virtual {v2}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object v3

    iget-byte v4, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->discoverySessionId:B

    iget v5, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->peerId:I

    iget-object v6, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->addr:[B

    iget-object v2, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->serviceSpecificInfo:Ljava/util/ArrayList;

    .line 367
    invoke-direct {v0, v2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->convertArrayListToNativeByteArray(Ljava/util/ArrayList;)[B

    move-result-object v7

    iget-object v2, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->matchFilter:Ljava/util/ArrayList;

    .line 368
    invoke-direct {v0, v2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->convertArrayListToNativeByteArray(Ljava/util/ArrayList;)[B

    move-result-object v8

    iget v2, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->rangingIndicationType:I

    .line 369
    invoke-static {v2}, Lcom/android/server/wifi/hal/WifiNanIface$NanRangingIndication;->fromHidl(I)I

    move-result v9

    iget v10, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->rangingMeasurementInMm:I

    iget-object v2, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->scid:Ljava/util/ArrayList;

    .line 370
    invoke-direct {v0, v2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->convertArrayListToNativeByteArray(Ljava/util/ArrayList;)[B

    move-result-object v11

    iget v1, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->peerCipherType:I

    .line 371
    invoke-direct {v0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->toPublicCipherSuites(I)I

    move-result v12

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    .line 366
    invoke-interface/range {v3 .. v16}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventMatch(BI[B[B[BII[BI[B[BLandroid/net/wifi/aware/AwarePairingConfig;Ljava/util/List;)V

    return-void
.end method

.method public eventPublishTerminated(BLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)V
    .registers 5

    .line 307
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 308
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2a

    .line 309
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "eventPublishTerminated: sessionId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 310
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 309
    const-string v1, "WifiNanIfaceCallbackHidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 312
    :cond_2a
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    .line 313
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromHidl(I)I

    move-result p2

    .line 312
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventPublishTerminated(BI)V

    return-void
.end method

.method public eventSubscribeTerminated(BLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)V
    .registers 5

    .line 318
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 319
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2a

    .line 320
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "eventSubscribeTerminated: sessionId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 321
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 320
    const-string v1, "WifiNanIfaceCallbackHidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 323
    :cond_2a
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    .line 324
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromHidl(I)I

    move-result p2

    .line 323
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventSubscribeTerminated(BI)V

    return-void
.end method

.method public eventTransmitFollowup(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)V
    .registers 5

    .line 401
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 402
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2a

    .line 403
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "eventTransmitFollowup: id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNanIfaceCallbackHidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 405
    :cond_2a
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    .line 406
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromHidl(I)I

    move-result p2

    .line 405
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->eventTransmitFollowup(SI)V

    return-void
.end method

.method public notifyCapabilitiesResponse(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanCapabilities;)V
    .registers 7

    .line 71
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 72
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiNanIfaceCallbackHidlImpl"

    if-eqz v0, :cond_32

    .line 73
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "notifyCapabilitiesResponse: id="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", status="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", capabilities="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    :cond_32
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    if-nez v0, :cond_44

    .line 78
    invoke-direct {p0, p3}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->toFrameworkCapability10(Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanCapabilities;)Lcom/android/server/wifi/aware/Capabilities;

    move-result-object p2

    .line 79
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyCapabilitiesResponse(SLcom/android/server/wifi/aware/Capabilities;)V

    return-void

    .line 82
    :cond_44
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "notifyCapabilitiesResponse: error code="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " ("

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->description:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public notifyCapabilitiesResponse_1_5(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_5/NanCapabilities;)V
    .registers 7

    .line 90
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 91
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiNanIfaceCallbackHidlImpl"

    if-eqz v0, :cond_32

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "notifyCapabilitiesResponse_1_5: id="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", status="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 93
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", capabilities="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 92
    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    :cond_32
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    if-nez v0, :cond_4a

    .line 97
    iget-object p2, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_5/NanCapabilities;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanCapabilities;

    invoke-direct {p0, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->toFrameworkCapability10(Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanCapabilities;)Lcom/android/server/wifi/aware/Capabilities;

    move-result-object p2

    .line 98
    iget-boolean p3, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_5/NanCapabilities;->instantCommunicationModeSupportFlag:Z

    iput-boolean p3, p2, Lcom/android/server/wifi/aware/Capabilities;->isInstantCommunicationModeSupported:Z

    .line 100
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyCapabilitiesResponse(SLcom/android/server/wifi/aware/Capabilities;)V

    return-void

    .line 103
    :cond_4a
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "notifyCapabilitiesResponse_1_5: error code="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " ("

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->description:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public notifyCapabilitiesResponse_1_6(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanCapabilities;)V
    .registers 7

    .line 111
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 112
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiNanIfaceCallbackHidlImpl"

    if-eqz v0, :cond_32

    .line 113
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "notifyCapabilitiesResponse_1_6: id="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", status="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)Ljava/lang/String;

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
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    if-nez v0, :cond_44

    .line 118
    invoke-direct {p0, p3}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->toFrameworkCapability1_6(Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanCapabilities;)Lcom/android/server/wifi/aware/Capabilities;

    move-result-object p2

    .line 119
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyCapabilitiesResponse(SLcom/android/server/wifi/aware/Capabilities;)V

    return-void

    .line 122
    :cond_44
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "notifyCapabilitiesResponse_1_6: error code="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " ("

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->description:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public notifyConfigResponse(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)V
    .registers 5

    .line 143
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 144
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2a

    .line 145
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "notifyConfigResponse: id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNanIfaceCallbackHidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    :cond_2a
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    .line 148
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromHidl(I)I

    move-result p2

    .line 147
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyConfigResponse(SI)V

    return-void
.end method

.method public notifyCreateDataInterfaceResponse(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)V
    .registers 5

    .line 232
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 233
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2a

    .line 234
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "notifyCreateDataInterfaceResponse: id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 235
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 234
    const-string v1, "WifiNanIfaceCallbackHidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    :cond_2a
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    .line 238
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromHidl(I)I

    move-result p2

    .line 237
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyCreateDataInterfaceResponse(SI)V

    return-void
.end method

.method public notifyDeleteDataInterfaceResponse(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)V
    .registers 5

    .line 243
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 244
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2a

    .line 245
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "notifyDeleteDataInterfaceResponse: id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 246
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 245
    const-string v1, "WifiNanIfaceCallbackHidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 248
    :cond_2a
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    .line 249
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromHidl(I)I

    move-result p2

    .line 248
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyDeleteDataInterfaceResponse(SI)V

    return-void
.end method

.method public notifyDisableResponse(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)V
    .registers 6

    .line 153
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 154
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiNanIfaceCallbackHidlImpl"

    if-eqz v0, :cond_2a

    .line 155
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "notifyDisableResponse: id="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", status="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    :cond_2a
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    if-eqz v0, :cond_50

    .line 159
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "notifyDisableResponse: failure - code="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->description:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 162
    :cond_50
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    .line 163
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromHidl(I)I

    move-result p2

    .line 162
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyDisableResponse(SI)V

    return-void
.end method

.method public notifyEnableResponse(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)V
    .registers 7

    .line 129
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 130
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    const-string v1, "notifyEnableResponse: id="

    const-string v2, "WifiNanIfaceCallbackHidlImpl"

    if-eqz v0, :cond_2a

    .line 131
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", status="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    :cond_2a
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    const/16 v3, 0xa

    if-ne v0, v3, :cond_44

    .line 135
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", already enabled!?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    :cond_44
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    .line 138
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromHidl(I)I

    move-result p2

    .line 137
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyEnableResponse(SI)V

    return-void
.end method

.method public notifyInitiateDataPathResponse(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;I)V
    .registers 6

    .line 255
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 256
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_32

    .line 257
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "notifyInitiateDataPathResponse: id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 258
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", ndpInstanceId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 257
    const-string v1, "WifiNanIfaceCallbackHidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 260
    :cond_32
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    .line 261
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromHidl(I)I

    move-result p2

    .line 260
    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyInitiateDataPathResponse(SII)V

    return-void
.end method

.method public notifyRespondToDataPathIndicationResponse(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)V
    .registers 5

    .line 266
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 267
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2a

    .line 268
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "notifyRespondToDataPathIndicationResponse: id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 269
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 268
    const-string v1, "WifiNanIfaceCallbackHidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    :cond_2a
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    .line 272
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromHidl(I)I

    move-result p2

    .line 271
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyRespondToDataPathIndicationResponse(SI)V

    return-void
.end method

.method public notifyStartPublishResponse(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;B)V
    .registers 6

    .line 168
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 169
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_32

    .line 170
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "notifyStartPublishResponse: id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", publishId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNanIfaceCallbackHidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    :cond_32
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    .line 174
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromHidl(I)I

    move-result p2

    .line 173
    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyStartPublishResponse(SIB)V

    return-void
.end method

.method public notifyStartSubscribeResponse(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;B)V
    .registers 6

    .line 194
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 195
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_32

    .line 196
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "notifyStartSubscribeResponse: id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", subscribeId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNanIfaceCallbackHidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    :cond_32
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    .line 200
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromHidl(I)I

    move-result p2

    .line 199
    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyStartSubscribeResponse(SIB)V

    return-void
.end method

.method public notifyStopPublishResponse(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)V
    .registers 5

    .line 179
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_2e

    .line 180
    :cond_7
    iget-boolean p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    const-string v0, "WifiNanIfaceCallbackHidlImpl"

    if-eqz p0, :cond_2a

    .line 181
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "notifyStopPublishResponse: id="

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", status="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    :cond_2a
    iget p0, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    if-nez p0, :cond_2f

    :goto_2e
    return-void

    .line 187
    :cond_2f
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "notifyStopPublishResponse: failure - code="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " ("

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->description:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public notifyStopSubscribeResponse(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)V
    .registers 5

    .line 205
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_2e

    .line 206
    :cond_7
    iget-boolean p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    const-string v0, "WifiNanIfaceCallbackHidlImpl"

    if-eqz p0, :cond_2a

    .line 207
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "notifyStopSubscribeResponse: id="

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", status="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 208
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 207
    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 211
    :cond_2a
    iget p0, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    if-nez p0, :cond_2f

    :goto_2e
    return-void

    .line 214
    :cond_2f
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "notifyStopSubscribeResponse: failure - code="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " ("

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->description:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public notifyTerminateDataPathResponse(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)V
    .registers 5

    .line 277
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 278
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2a

    .line 279
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "notifyTerminateDataPathResponse: id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 280
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 279
    const-string v1, "WifiNanIfaceCallbackHidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 282
    :cond_2a
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    .line 283
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromHidl(I)I

    move-result p2

    .line 282
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyTerminateDataPathResponse(SI)V

    return-void
.end method

.method public notifyTransmitFollowupResponse(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)V
    .registers 5

    .line 221
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->checkFrameworkCallback()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 222
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2a

    .line 223
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "notifyTransmitFollowupResponse: id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 224
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->statusString(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 223
    const-string v1, "WifiNanIfaceCallbackHidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 226
    :cond_2a
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackHidlImpl;->mWifiNanIface:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    move-result-object p0

    iget p2, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->status:I

    .line 227
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiNanIface$NanStatusCode;->fromHidl(I)I

    move-result p2

    .line 226
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$Callback;->notifyTransmitFollowupResponse(SI)V

    return-void
.end method
